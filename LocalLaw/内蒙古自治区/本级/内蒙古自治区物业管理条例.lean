import Std

/- 《内蒙古自治区物业管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区物业管理条例»

/- 原文
第三十条　业主委员会会议应当有过半数委员出席，作出决定应当经出席的委员过半数同意。
业主委员会的决定应当以书面形式在物业管理区域内及时公告。
业主委员会未按照法定程序作出决定造成损失的，由同意作出决定的委员共同承担责任。
-/

/- 业主委员会会议的出席与表决门槛。出席人数应超过委员总数的一半，同意人数应超过出席人数的一半。输入为实际计数。 -/
def meetsVotingThresholds (members present inFavor : Nat) : Prop :=
  members < 2 * present ∧ present < 2 * inFavor

theorem exactly_half_approval_insufficient (members present inFavor : Nat)
    (half : present = 2 * inFavor) :
    ¬ meetsVotingThresholds members present inFavor := by
  intro accepted
  exact (Nat.ne_of_lt accepted.2) half

example : meetsVotingThresholds 7 4 3 := by unfold meetsVotingThresholds; decide
example : ¬ meetsVotingThresholds 7 4 2 := by unfold meetsVotingThresholds; decide
example : ¬ meetsVotingThresholds 7 3 3 := by unfold meetsVotingThresholds; decide

/- 原文
第六十一条　物业管理区域内的供水、供电、供气、供热、通信、有线电视等单位应当向最终用户收取有关费用，但不得因部分最终用户未履行交费义务而停止已交费用户和共用部位的服务。
任何单位不得强制物业服务人代收前款费用，也不得因物业服务人拒绝代收前款费用而停止提供服务。
物业服务人接受委托代收本条第一款费用的，不得向业主收取手续费等额外费用。
-/

/- 部分最终用户欠费时的服务保护。不得因部分最终用户未交费而停止已交费用户和共用部位的服务。 -/
def protectedFromArrearsCutoff (cutoffDueToPartialArrears paidUser commonArea : Bool) : Bool :=
  cutoffDueToPartialArrears && (paidUser || commonArea)

theorem common_area_protected_during_arrears (paidUser : Bool) :
    protectedFromArrearsCutoff true paidUser true = true := by
  cases paidUser <;> rfl

example : protectedFromArrearsCutoff true true false = true := by decide
example : protectedFromArrearsCutoff true false false = false := by decide
example : protectedFromArrearsCutoff false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区物业管理条例»
