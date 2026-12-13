import Std

/- 《中山市市容和环境卫生管理条例》
中山市人民代表大会常务委员会 · 索引公布日 2020-08-10，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
-/

namespace LocalLaw.«广东省».«中山市».«中山市市容和环境卫生管理条例»

/- 原文
第三十一条　清疏沟渠、下水道的，作业单位应当用容器装载清理物，当天运送至指定地点，作业完成应当将现场冲洗干净。
-/

/- 沟渠和下水道清疏的作业要求。清理物须用容器装载并于当天运至指定地点，完工后须冲洗现场 -/
def dredgingRequirementsMet
    (loadedInContainer deliveredSameDay deliveredToDesignatedSite siteRinsed : Bool) : Prop :=
  loadedInContainer = true ∧ deliveredSameDay = true ∧
    deliveredToDesignatedSite = true ∧ siteRinsed = true

theorem dredgingRequiresSameDayDelivery (loaded sameDay designated rinsed : Bool)
    (h : dredgingRequirementsMet loaded sameDay designated rinsed) :
    sameDay = true ∧ designated = true :=
  ⟨h.2.1, h.2.2.1⟩

example : dredgingRequirementsMet true true true true := by
  unfold dredgingRequirementsMet
  decide
example : ¬ dredgingRequirementsMet true false true true := by
  unfold dredgingRequirementsMet
  decide

end LocalLaw.«广东省».«中山市».«中山市市容和环境卫生管理条例»


/- 《中山市市容和环境卫生管理条例》
中山市人民代表大会常务委员会 · 索引公布日 2020-08-10，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
-/

namespace LocalLaw.«广东省».«中山市».«中山市市容和环境卫生管理条例».Extra42

/- 原文
第四十二条　火炬开发区管理委员会、翠亨新区管理委员会比照镇人民政府、街道办事处的有关规定执行本条例。
-/

/- 两处开发区或新区管理委员会。火炬开发区管理委员会和翠亨新区管理委员会比照镇人民政府、街道办事处的有关规定执行。 -/
inductive MunicipalBody where
  | torchDevelopmentZoneCommittee | cuihengNewAreaCommittee | other
  deriving DecidableEq

def mustApplyByAnalogy (body : MunicipalBody) (correspondingRule : Bool) : Bool :=
  match body with
  | .torchDevelopmentZoneCommittee | .cuihengNewAreaCommittee => correspondingRule
  | .other => false

theorem bothCommitteesApplyCorrespondingRules (correspondingRule : Bool)
    (h : correspondingRule = true) :
    mustApplyByAnalogy .torchDevelopmentZoneCommittee correspondingRule = true ∧
    mustApplyByAnalogy .cuihengNewAreaCommittee correspondingRule = true := by
  simp [mustApplyByAnalogy, h]

example : mustApplyByAnalogy .cuihengNewAreaCommittee true = true := by decide
example : mustApplyByAnalogy .torchDevelopmentZoneCommittee false = false := by decide
example : mustApplyByAnalogy .other true = false := by decide

end LocalLaw.«广东省».«中山市».«中山市市容和环境卫生管理条例».Extra42
