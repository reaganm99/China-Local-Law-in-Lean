import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第二十七条（节选）　向常务委员会全体会议作专项工作报告、执法检查报告和其他工作报告，时间一般不超过十分钟。
报告一般时长
-/
-- 报告一般时长。限向常委会全体会议作列明工作报告，按秒核对通常要求，不将超时直接认作违法。
def reportLength_fa0928595963_27 (plenary listedReport : Bool) (seconds : Nat) : Bool :=
  plenary && listedReport && decide (seconds ≤ 600)
theorem rule_fa0928595963_27 : reportLength_fa0928595963_27 true true 600 = true ∧ reportLength_fa0928595963_27 true true 601 = false := by decide
example : reportLength_fa0928595963_27 true true 600 = true := by decide
example : reportLength_fa0928595963_27 true true 601 = false := by decide
example : reportLength_fa0928595963_27 false true 600 = false := by decide

end LocalLaw.Supplement
