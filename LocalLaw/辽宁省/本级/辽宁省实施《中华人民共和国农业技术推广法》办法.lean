import Std

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128673f792600
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国农业技术推广法》办法»

/- 原文
第二十三条　县以上农业技术推广行政主管部门和农业技术推广机构，应当有计划地组织农业技术推广的科技人员，每年应当保证至少有15天的脱产时间，按专业进行技术培训，更新知识，提高业务水平。
-/

/- 推广人员年度专业培训。县以上推广主管部门和推广机构须组织计划培训并保证年度脱产时间不少于十五天 -/
def annualTrainingCompliant (planned bySpecialty : Bool) (releaseDays : Nat) : Prop :=
  planned = true ∧ bySpecialty = true ∧ 15 ≤ releaseDays

theorem training_requires_fifteen_days (planned bySpecialty : Bool) (releaseDays : Nat)
    (h : annualTrainingCompliant planned bySpecialty releaseDays) : 15 ≤ releaseDays :=
  h.2.2

example : annualTrainingCompliant true true 15 := by
  unfold annualTrainingCompliant
  decide

example : ¬ annualTrainingCompliant true true 14 := by
  unfold annualTrainingCompliant
  decide

/- 原文
第三十条　完成县以上农业技术推广计划项目，在验收鉴定后，经主管部门批准可按项目结余经费的20％---30％的比例提取奖酬金，用于奖励直接承担项目的科技人员。
在乡、村从事关于农业技术推广的技术开发、技术转让、技术咨询、技术服务的科技人员，对其奖酬金的提取比例实行优惠。
-/

/- 县以上计划项目一般奖酬金提取。县以上计划项目完成、验收鉴定并获主管部门批准后，可按结余的百分之二十至三十提取奖酬金，奖励直接承担项目的科技人员 -/
def ordinaryRewardAllowed (countyOrAbove completed reviewed approved directContributor : Bool)
    (percentage : Nat) : Prop :=
  countyOrAbove = true ∧ completed = true ∧ reviewed = true ∧ approved = true ∧
    directContributor = true ∧ 20 ≤ percentage ∧ percentage ≤ 30

theorem ordinary_reward_rate_at_most_thirty (level completed reviewed approved direct : Bool)
    (percentage : Nat) (h : ordinaryRewardAllowed level completed reviewed approved direct percentage) :
    percentage ≤ 30 :=
  h.2.2.2.2.2.2

example : ordinaryRewardAllowed true true true true true 30 := by
  unfold ordinaryRewardAllowed
  decide

example : ¬ ordinaryRewardAllowed true true true true true 31 := by
  unfold ordinaryRewardAllowed
  decide

example : ¬ ordinaryRewardAllowed true true true false true 25 := by
  unfold ordinaryRewardAllowed
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国农业技术推广法》办法»
