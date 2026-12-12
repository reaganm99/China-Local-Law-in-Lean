import Std

/- 《浙江省河湖长制规定》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
-/

namespace LocalLaw.«浙江省».«本级».«浙江省河湖长制规定»

/- 原文
第二条　本规定所称河湖长制，是指按照行政区域设立总河长，在具体河湖设立相应河长、湖长（以下统称河湖长），由总河长对本行政区域内的河湖保护治理负总责，河湖长负责相应河湖保护治理的监督、协调和督促，相关主管部门履行法定职责，共同解决河湖保护治理问题的体制和机制。
本规定所称河湖，包括江河、溪流、人工水道、湖泊、水库、山塘，以及列入河湖名录的池塘、塘坝等水体。
-/

/- 河湖名录与水体范围。以列举的水体及需要列入名录的池塘、塘坝为分类。 -/
inductive WaterBody2 where
  | river | stream | artificialWaterway | lake | reservoir | hillsidePond
  | pond | damPond

def riverLakeScope (body : WaterBody2) (listed : Bool) : Bool :=
  match body with
  | .pond | .damPond => listed
  | _ => true

theorem unlistedPondOutsideScope : riverLakeScope .pond false = false := rfl

example : riverLakeScope .damPond true = true := rfl
example : riverLakeScope .damPond false = false := rfl
example : riverLakeScope .stream false = true := rfl

/- 原文
第四条　本省设立省级、设区的市级、县级、乡级、村级五级河湖长。
省级河道、跨设区的市重大引调水工程设立省级河长，太湖（浙江片）设立省级湖长。各河湖所在设区的市、县（市、区）、乡镇（街道）、村（社区）应当分级分段或者分级分区设立设区的市级、县级、乡级、村级河湖长。
乡级以上河湖长由本行政区域领导班子成员担任；村级河湖长由村（社区）领导班子成员担任。
-/

/- 省级河湖长设置。按省级河道、重大跨设区市引调水工程和太湖浙江片划分省级河湖长设置条件。 -/
inductive WaterUnit4 where
  | provincialChannel
  | diversion (major acrossPrefectureCities : Bool)
  | taiLakeZhejiang
  | other

inductive ProvincialChief4 where
  | river | lake | none
  deriving DecidableEq

def provincialChief (unit : WaterUnit4) : ProvincialChief4 :=
  match unit with
  | .provincialChannel => .river
  | .diversion major acrossCities => if major && acrossCities then .river else .none
  | .taiLakeZhejiang => .lake
  | .other => .none

theorem majorCrossCityDiversionRequiresRiverChief :
    provincialChief (.diversion true true) = .river := rfl

example : provincialChief .taiLakeZhejiang = .lake := rfl
example : provincialChief (.diversion true false) = .none := rfl
example : provincialChief (.diversion false true) = .none := rfl

end LocalLaw.«浙江省».«本级».«浙江省河湖长制规定»
