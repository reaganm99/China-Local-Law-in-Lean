import Std

/- 《河北省大气污染防治条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
-/

namespace LocalLaw.«河北省».«本级».«河北省大气污染防治条例»

/- 原文
第十八条　鼓励和支持社会资本投入大气环境治理领域，推行大气污染第三方治理，提高治理专业化水平和治理效果。
排污单位承担大气污染治理的主体责任，可以委托具有相应资质的第三方，代其运营大气污染防治设施或者实施大气污染治理。接受委托的第三方，违反规定，对造成的大气污染等负有责任的，除依照有关法律法规的规定予以处罚外，还应当与造成大气污染的委托人承担连带责任。
-/

/- 第二款第三方运营或治理的委托资格。排污单位可委托具有相应资质的第三方运营大气污染防治设施或实施大气污染治理。 -/
inductive EntrustedTask where
  | operateControlFacility | carryOutAirPollutionControl | other
  deriving DecidableEq

def authorizedEntrustment (polluter qualified : Bool) (task : EntrustedTask) : Prop :=
  polluter = true ∧ qualified = true ∧
    (task = .operateControlFacility ∨ task = .carryOutAirPollutionControl)

theorem entrustment_iff (polluter qualified : Bool) (task : EntrustedTask) :
    authorizedEntrustment polluter qualified task ↔
      (polluter = true ∧ qualified = true ∧ task = .operateControlFacility) ∨
      (polluter = true ∧ qualified = true ∧ task = .carryOutAirPollutionControl) := by
  constructor
  · rintro ⟨hp, hq, ht | ht⟩
    · exact Or.inl ⟨hp, hq, ht⟩
    · exact Or.inr ⟨hp, hq, ht⟩
  · rintro (⟨hp, hq, ht⟩ | ⟨hp, hq, ht⟩)
    · exact ⟨hp, hq, Or.inl ht⟩
    · exact ⟨hp, hq, Or.inr ht⟩

example : authorizedEntrustment true true .carryOutAirPollutionControl := by
  unfold authorizedEntrustment
  decide

example : ¬ authorizedEntrustment true false .operateControlFacility := by
  unfold authorizedEntrustment
  decide

example : ¬ authorizedEntrustment true true .other := by
  unfold authorizedEntrustment
  decide

/- 原文
第十九条　对超过国家或者本省重点大气污染物排放总量控制指标、未完成国家或者本省确定的大气环境质量目标的地区，省人民政府生态环境主管部门应当暂停审批新增重点大气污染物排放总量的建设项目环境影响评价文件。
-/

/- 新增重点大气污染物排放项目的环评暂停审批。所在地区超过国家或本省排放总量控制指标，或未完成国家或本省大气环境质量目标时，省生态环境主管部门应暂停审批新增重点大气污染物排放总量建设项目的环评文件。 -/
def mustSuspendReview
    (exceedsNationalCap exceedsProvincialCap missesNationalGoal missesProvincialGoal
      increasesKeyEmissions : Bool) : Bool :=
  increasesKeyEmissions &&
    (exceedsNationalCap || exceedsProvincialCap || missesNationalGoal || missesProvincialGoal)

theorem no_suspension_without_increase (nc pc ng pg : Bool) :
    mustSuspendReview nc pc ng pg false = false := rfl

example : mustSuspendReview false true false false true = true := by decide
example : mustSuspendReview false false true false true = true := by decide
example : mustSuspendReview true true true true false = false := by decide
example : mustSuspendReview false false false false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省大气污染防治条例»
