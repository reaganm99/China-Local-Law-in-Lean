import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第八条（节选）　乡、民族乡、镇人民代表大会每年第一次会议一般在第一季度举行，听取和审议乡、民族乡、镇人民政府工作报告、人民代表大会主席团工作报告，审查和批准本行政区域内的财政预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算，决定本行政区域内经济、文化事业和公共事业的建设计划和项目以及民政工作的实施计划，审议上一年代表意见建议办理情况的报告，进行选举等。
乡镇年度第一次会议通常时间
-/
-- 乡镇年度第一次会议通常时间。乡含民族乡，限第一季度的一般安排，不据此评价例外。
def firstQuarter_4e7888ee4e7a_8 (township firstMeeting : Bool) (month : Nat) : Bool :=
  township && firstMeeting && decide (1 ≤ month ∧ month ≤ 3)
theorem rule_4e7888ee4e7a_8 : firstQuarter_4e7888ee4e7a_8 true true 1 = true ∧ firstQuarter_4e7888ee4e7a_8 true true 4 = false := by decide
example : firstQuarter_4e7888ee4e7a_8 true true 1 = true := by decide
example : firstQuarter_4e7888ee4e7a_8 true true 3 = true := by decide
example : firstQuarter_4e7888ee4e7a_8 true true 4 = false := by decide
example : firstQuarter_4e7888ee4e7a_8 false true 3 = false := by decide
example : firstQuarter_4e7888ee4e7a_8 true false 3 = false := by decide

end LocalLaw.Supplement
