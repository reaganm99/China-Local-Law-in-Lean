import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第二十七条（节选）　劳动合同期满的终止时间，以劳动合同期限最后一天的24时为准。
劳动合同期满终止时点
-/
-- 劳动合同期满终止时点。日期按日序号处理，二十四时沿用原条记法。
def lastHour_7eb5d47f2ead_27 (termExpires : Bool) (lastDay recordedDay hour : Nat) : Bool :=
  termExpires && lastDay == recordedDay && hour == 24
theorem rule_7eb5d47f2ead_27 : lastHour_7eb5d47f2ead_27 true 3 3 24 = true ∧ lastHour_7eb5d47f2ead_27 true 3 3 23 = false := by decide
example : lastHour_7eb5d47f2ead_27 true 3 3 24 = true := by decide
example : lastHour_7eb5d47f2ead_27 true 3 3 23 = false := by decide
example : lastHour_7eb5d47f2ead_27 true 3 4 24 = false := by decide
example : lastHour_7eb5d47f2ead_27 false 3 3 24 = false := by decide

end LocalLaw.Supplement
