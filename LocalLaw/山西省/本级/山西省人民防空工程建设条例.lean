import Std

/- 《山西省人民防空工程建设条例》
山西省人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-09-30
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
-/

namespace LocalLaw.«山西省».«本级».«山西省人民防空工程建设条例»

/- 原文
第九条　鼓励和支持企业、事业单位、社会团体和个人以合资、合作、股份制、独资等多种形式投资建设人民防空工程。
人民防空工程建设项目（包括配套设施及附属工程）依法享受国防工程和社会公益性项目的有关优惠政策。
-/

/- 建设项目优惠政策的适用范围。依法适用的优惠政策涵盖主体项目、配套设施和附属工程，项目归属及其他法定条件作为判断前提。 -/
inductive ProjectComponent where
  | main | supporting | ancillary | unrelated

def projectPreference (component : ProjectComponent) (qualifyingProject lawful : Bool) : Bool :=
  match component with
  | .main | .supporting | .ancillary => qualifyingProject && lawful
  | .unrelated => false

theorem ancillaryProjectPreference (component : ProjectComponent)
    (h : component = .supporting ∨ component = .ancillary) (qualifyingProject lawful : Bool) :
    projectPreference component qualifyingProject lawful = (qualifyingProject && lawful) := by
  rcases h with rfl | rfl <;> rfl

example : projectPreference .supporting true true = true := rfl
example : projectPreference .ancillary false true = false := rfl
example : projectPreference .unrelated true true = false := rfl

/- 原文
第二十二条　县级以上人民政府和同级军事机关，对在人民防空工程建设和管理工作中做出显著成绩的组织和个人，给予表彰和奖励。
-/

/- 显著成绩的表彰和奖励。评定对象为组织或个人，适用条件为在本条规定的建设或管理工作范围内做出显著成绩。 -/
inductive AwardRecipient where
  | organization | individual | outsideScope

def awardRequired (recipient : AwardRecipient) (withinScope significant : Bool) : Bool :=
  match recipient with
  | .organization | .individual => withinScope && significant
  | .outsideScope => false

theorem noAwardWithoutSignificantAchievement (recipient : AwardRecipient) (withinScope : Bool) :
    awardRequired recipient withinScope false = false := by
  cases recipient <;> cases withinScope <;> rfl

example : awardRequired .individual true true = true := rfl
example : awardRequired .organization true false = false := rfl
example : awardRequired .individual false true = false := rfl

end LocalLaw.«山西省».«本级».«山西省人民防空工程建设条例»
