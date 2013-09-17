
DB.DBA.XML_SET_NS_DECL ('xsd', 'http://www.w3.org/2001/XMLSchema#', 2)
;
DB.DBA.XML_SET_NS_DECL ('owl', 'http://www.w3.org/2002/07/owl#', 2)
;
DB.DBA.XML_SET_NS_DECL ('quest', 'http://obda.org/quest#', 2)
;
DB.DBA.XML_SET_NS_DECL ('', 'http://fishdelish.cs.man.ac.uk/rdf/vocab/resource/', 2)
;
DB.DBA.XML_SET_NS_DECL ('rdf', 'http://www.w3.org/1999/02/22-rdf-syntax-ns#', 2)
;
DB.DBA.XML_SET_NS_DECL ('rdfs', 'http://www.w3.org/2000/01/rdf-schema#', 2)
;

sparql drop quad map :SingleGraphView
;

sparql drop iri class :species-iri;
sparql drop iri class :picturesmain-iri;
sparql drop iri class :families-iri;
sparql drop iri class :country-iri;
sparql drop iri class :comnames-iri;
sparql drop iri class :countref-iri;
sparql drop iri class :refrens-iri;
sparql drop iri class :collaborators-iri;
sparql drop iri class :morphdat-iri;


sparql create iri class :species-iri "http://fishdelish.cs.man.ac.uk/rdf/vocab/resource/species/%s/%s" (in Genus varchar not null, in Species varchar not null)
;
sparql create iri class :picturesmain-iri "http://fishdelish.cs.man.ac.uk/rdf/vocab/resource/picturesmain/%d" (in autoctr integer not null)
;
sparql create iri class :families-iri "http://fishdelish.cs.man.ac.uk/rdf/vocab/resource/families/%s" (in Family varchar not null)
;
sparql create iri class :country-iri "http://fishdelish.cs.man.ac.uk/rdf/vocab/resource/country/%d/%s" (in Stockcode integer not null, in CCode varchar not null)
;
sparql create iri class :comnames-iri "http://fishdelish.cs.man.ac.uk/rdf/vocab/resource/comnames/%d/%s/%d/%s/%s/%s" (in autoctr integer not null, in ComName varchar not null, in StockCode integer not null, in CCode varchar not null, in Language varchar, in NameType varchar not null)
;
sparql create iri class :countref-iri "http://fishdelish.cs.man.ac.uk/rdf/vocab/resource/countref/%s" (in CCode varchar not null)
;
sparql create iri class :refrens-iri "http://fishdelish.cs.man.ac.uk/rdf/vocab/resource/refrens/%d" (in autoctr integer not null)
;
sparql create iri class :collaborators-iri "http://fishdelish.cs.man.ac.uk/rdf/vocab/resource/collaborators/%s_%s" (in Surname varchar not null, in Prename varchar not null)
;
sparql create iri class :morphdat-iri "http://fishdelish.cs.man.ac.uk/rdf/vocab/resource/morphdat/%d" (in StockCode integer not null)
;

sparql
alter quad storage virtrdf:DefaultQuadStorage
from DB.DBA.species as species
from DB.DBA.picturesmain as picturesmain
from DB.DBA.families as families
from DB.DBA.country as country
from DB.DBA.comnames as comnames
from DB.DBA.countref as countref
from DB.DBA.refrens as refrens
from DB.DBA.collaborators as collaborators
from DB.DBA.morphdat as morphdat
  {
    create :SingleGraphView as graph <FISHDELISH> option (exclusive)
      {
	:species-iri (species.Genus, species.Species)
          a :species ;
	   :species_Genus species.Genus; 
	   :species_SpecCode species.SpecCode; 
	   :species_Species species.Species; 
	   :species_SpeciesRefNo species.SpeciesRefNo; 
	   :species_Author species.Author; 
	   :species_FBname species.FBname; 
	   :species_PicPreferredName species.PicPreferredName; 
	   :species_AnaCat species.AnaCat; 
	   :species_Comments species.Comments; 
	   :species_Dangerous species.Dangerous; 
	   :species_DemersPelag species.DemersPelag; 
	   :species_GameFish species.GameFish; 
	   :species_GameRef species.GameRef; 
	   :species_UsedforAquaculture species.UsedforAquaculture; 
	   :species_Aquarium species.Aquarium;
	   :species_FamCode :families-iri (families.Family)
		where (^{species.}^.FamCode = ^{families.}^.FamCode) . 
	
	:picturesmain-iri (picturesmain.autoctr)
	 a :picturesmain; 
	  :picturesmain_PicName picturesmain.PicName; 
	  :picturesmain_AuthName picturesmain.AuthName; 
	  :picturesmain_Entered picturesmain.Entered; 
	  :picturesmain_LifeStage picturesmain.LifeStage; 
	  :picturesmain_autoctr picturesmain.autoctr;
	  :picturesmain_SpecCode :species-iri (species.Genus, species.Species)
		where (^{picturesmain.}^.SpecCode = ^{species.}^.SpecCode) . 

	:families-iri (families.Family)
	  a :families; 
	   :families_FamiliesRefNo families.FamiliesRefNo; 
	   :families_Activity families.Activity; 
	   :families_Aquarium families.Aquarium; 
	   :families_Freshwater families.Freshwater; 
	   :families_Marine families.Marine; 
	   :families_Species families.Species; 
	   :families_Brackish families.Brackish; 
	   :families_Division families.Division; 
	   :families_Order families.Order; 
	   :families_Remark families.Remark; 
	   :families_Family families.Family; 
	   :families_Genera families.Genera; 
	   :families_Class families.Class; 
	   :families_SpeciesCount families.SpeciesCount; 
	   :families_ReprGuild families.ReprGuild . 


	:country-iri (country.Stockcode, country.C_Code)
	 a :country; 
	  :country_Aquaculture country.Aquaculture;
	  :country_Brackish country.Brackish; 
	  :country_Freshwater country.Freshwater;
	  :country_Importance country.Importance; 
	  :country_LiveExport country.LiveExport; 
	  :country_Saltwater country.Saltwater;
	  :country_Status country.Status; 
	  :country_Game country.Game;
	  :country_SpecCode :species-iri (species.Genus, species.Species)
		where (^{country.}^.SpecCode = ^{species.}^.SpecCode);
	  :country_C_Code :countref-iri (country.C_Code) .
		
	:comnames-iri (comnames.autoctr, comnames.ComName, comnames.StockCode, comnames.C_Code, comnames.Language, comnames.NameType)
	 a :comnames; 
	 :comnames_ComName comnames.ComName; 
	 :comnames_Language comnames.Language; 
	 :comnames_NameType comnames.NameType;
	 :comnames_SpecCode :species-iri (species.Genus, species.Species)
		where (^{comnames.}^.SpecCode = ^{species.}^.SpecCode);
	 :comnames_C_Code :countref-iri (comnames.C_Code) .
		
	:countref-iri (countref.C_Code)
	  a :countref; 
	  :countref_PAESE countref.PAESE; 
	  :countref_Factbook countref.Factbook .

	:refrens-iri (refrens.autoctr)
	  a :refrens; 
	  :refrens_RefNo refrens.RefNo; 
	  :refrens_Year refrens.Year;
	  :refrens_Author refrens.Author . 

	:collaborators-iri (collaborators.Surname, collaborators.Prename)
	   a :collaborators; 
	   :collaborators_City collaborators.City; 
	   :collaborators_Comments collaborators.Comments; 
	   :collaborators_Country collaborators.Country; 
	   :collaborators_E-mail collaborators."E-mail";
	   :collaborators_FAX collaborators.FAX; 
	   :collaborators_Institute collaborators.Institute; 
	   :collaborators_Keywords collaborators.Keywords; 
	   :collaborators_Personnel collaborators.Personnel; 
	   :collaborators_Prename collaborators.Prename; 
	   :collaborators_StaffPhoto collaborators.StaffPhoto; 
	   :collaborators_Street collaborators.Street; 
	   :collaborators_Surname collaborators.Surname; 
	   :collaborators_WebPage collaborators.WebPage;
	   :collaborators_Year collaborators.Year . 

	:morphdat-iri (morphdat.StockCode)
	   a :morphdat; 
	   :morphdat_AddChars morphdat.AddChars;
	   :morphdat_Speccode  :species-iri (species.Genus, species.Species)
		where (^{morphdat.}^.SpecCode = ^{species.}^.SpecCode) . 
    }
  }
;
