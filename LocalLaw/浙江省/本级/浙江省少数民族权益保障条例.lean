import Std

/- 《浙江省少数民族权益保障条例》
浙江省人民代表大会常务委员会 · 索引公布日 2016-05-27
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
-/

namespace LocalLaw.«浙江省».«本级».«浙江省少数民族权益保障条例»

/- 原文
第十一条　少数民族人口较多的设区的市、县（市、区）人民代表大会常务委员会组成人员的候选人和县（市、区）、乡（镇）人民政府领导人员的候选人中，应当有少数民族公民。
少数民族人口较多的设区的市人民政府组成人员中，应当配备少数民族干部。
-/

/- 少数民族人口较多的地区。以条例规定的地域及职位区分候选人中应有少数民族公民的情形。 -/
inductive AdminLevel11 where
  | city | county | township
  deriving DecidableEq

inductive CandidateOffice11 where
  | standingCommittee | governmentLeadership
  deriving DecidableEq

def minorityCandidateRequired
    (largerMinorityPopulation : Bool) (level : AdminLevel11)
    (office : CandidateOffice11) : Bool :=
  largerMinorityPopulation && (match office with
    | .standingCommittee => level == .city || level == .county
    | .governmentLeadership => level == .county || level == .township)

theorem countyGovernmentCandidateInclusion :
    minorityCandidateRequired true .county .governmentLeadership = true := by decide

example : minorityCandidateRequired true .city .standingCommittee = true := by decide
example : minorityCandidateRequired true .city .governmentLeadership = false := by decide
example : minorityCandidateRequired false .county .governmentLeadership = false := by decide

/- 原文
第十六条　民族乡财政收入的超收部分应当由民族乡自主安排使用；民族乡所在地的县（市、区）人民政府在编制财政预算、安排财力时，对民族乡财政转移支付的增幅应当高于平均增长水平。
对低于所在地县（市、区）农村居民人均可支配收入水平的民族村，所在地设区的市、县（市、区）人民政府应当给予重点帮助和扶持。
对低收入少数民族家庭，所在地设区的市、县（市、区）人民政府应当通过产业开发、就业创业促进、易地搬迁等措施给予帮助和扶持。
-/

/- 民族村重点帮扶。比较民族村与所在地县级农村居民的人均可支配收入，等于基准时不触发本款条件。 -/
def priorityVillageSupport (ethnicVillage : Bool) (villageIncome localRuralIncome : Nat) : Prop :=
  ethnicVillage = true ∧ villageIncome < localRuralIncome

theorem villageSupportRequiresLowerIncome {ethnicVillage : Bool} {villageIncome localRuralIncome : Nat}
    (h : priorityVillageSupport ethnicVillage villageIncome localRuralIncome) :
    villageIncome < localRuralIncome := h.2

example : priorityVillageSupport true 80 100 := by
  unfold priorityVillageSupport
  decide

example : ¬ priorityVillageSupport true 100 100 := by
  unfold priorityVillageSupport
  decide

end LocalLaw.«浙江省».«本级».«浙江省少数民族权益保障条例»
