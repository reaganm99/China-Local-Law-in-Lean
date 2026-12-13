import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第二十条（节选）　企业和企业工会通过平等协商建立集体合同监督检查机构，负责对集体合同的履行情况进行监督检查。
工资协商与集体合同的适用分支
-/
-- 核对企业与企业工会平等协商设立的机构及其履行监督职责。
def contractOversight_400fe869816a_20 (enterprise union equalConsultation bodyCreated monitorsPerformance : Bool) : Bool :=
  enterprise && union && equalConsultation && bodyCreated && monitorsPerformance
theorem rule_400fe869816a_20 : contractOversight_400fe869816a_20 true true true true true = true ∧ contractOversight_400fe869816a_20 true false true true true = false := by decide
example : contractOversight_400fe869816a_20 true true true true true = true := by decide
example : contractOversight_400fe869816a_20 true false true true true = false := by decide
example : contractOversight_400fe869816a_20 true true true true false = false := by decide

end LocalLaw.Supplement
