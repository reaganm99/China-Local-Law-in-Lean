import Std

/- 《黄石市市容和环境卫生管理条例》
黄石市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
-/

namespace LocalLaw.«湖北省».«黄石市».«黄石市市容和环境卫生管理条例»

/- 原文
第三条　市容和环境卫生工作遵循统一领导、属地管理、分区负责、社会参与的原则。
-/

/- 市容和环境卫生工作原则。模型检查统一领导、属地管理、分区负责和社会参与是否均得到体现。 -/
def principlesMet (unified territorial zoned participation : Bool) : Bool :=
  unified && territorial && zoned && participation

theorem principles_need_participation (unified territorial zoned : Bool) :
    principlesMet unified territorial zoned false = false := by
  simp [principlesMet]

example : principlesMet true true true true = true := rfl
example : principlesMet true true true false = false := rfl

/- 原文
第七条　市、县（市、区）发展改革、教育、经济和信息化、公安、财政、自然资源、生态环境、城乡建设、交通运输、水行政、文化和旅游、卫生健康、市场监督管理、政务服务和大数据管理等部门按照各自职责，共同做好市容和环境卫生管理工作。
-/

/- 列明部门协作。模型以市级或县（市、区）级的列明部门为对象，按本部门职责判定是否应协同管理。 -/
inductive ManagementLevel where
  | city | countyOrDistrict | township

def mustCooperate (level : ManagementLevel) (listed withinDuties : Bool) : Bool :=
  match level with
  | .city | .countyOrDistrict => listed && withinDuties
  | .township => false

theorem city_department_works_within_duties :
    mustCooperate .city true true = true := rfl

example : mustCooperate .countyOrDistrict true true = true := rfl
example : mustCooperate .city true false = false := rfl

/- 原文
第十三条　市容和环境卫生责任人对责任区内违反市容和环境卫生管理的行为，应当予以劝告、制止，并依据物业服务管理规约或者市容和环境卫生方面的公约等予以处理；对不听劝告、制止或者拒不接受处理的，及时向所在地街道办事处、乡镇人民政府或者城市管理部门报告。
-/

/- 责任区违规行为报告程序。在责任区内发生违规后，不听劝告、不服从制止或拒不接受处理任一情形触发及时报告。 -/
def reportRequired (violationInZone ignoresAdvice disregardsStop rejectsHandling : Bool) : Bool :=
  violationInZone && (ignoresAdvice || disregardsStop || rejectsHandling)

theorem rejected_handling_requires_report :
    reportRequired true false false true = true := rfl

example : reportRequired true true false false = true := rfl
example : reportRequired false true true true = false := rfl

/- 原文
第二十五条　城市管理、经济和信息化、公安、城乡建设、文化和旅游、市场监督管理等部门，应当依法履职、协调联动，对在公共场所、公共设施张贴、涂写、喷涂、刻画小广告以及在道路、公共场所散发小广告的行为进行整治，并依法查处违法行为。
-/

/- 小广告整治范围。模型区分张贴、涂写、喷涂、刻画和散发两类，并区分公共场所、公共设施和道路等地点。 -/
inductive AdLocation where
  | publicPlace | publicFacility | roadOnly | other

def smallAdWithinScope (distribution : Bool) (location : AdLocation) : Bool :=
  match location with
  | .publicPlace => true
  | .publicFacility => !distribution
  | .roadOnly => distribution
  | .other => false

theorem public_place_advertising_is_addressed (distribution : Bool) :
    smallAdWithinScope distribution .publicPlace = true := rfl

example : smallAdWithinScope true .roadOnly = true := rfl
example : smallAdWithinScope true .publicFacility = false := rfl

end LocalLaw.«湖北省».«黄石市».«黄石市市容和环境卫生管理条例»
