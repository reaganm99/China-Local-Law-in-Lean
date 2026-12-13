import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第二十七条（节选）　常务委员会主任、副主任、秘书长组成主任会议，处理常务委员会的重要日常工作。主任会议由主任召集或者由主任委托副主任召集并主持。
主任会议的召集主体
-/
-- 核对两条召集路径。后一项须由主任委托，同一副主任召集并主持。
def callMeeting_07c7abefa00e_27 (chairCalls delegated deputyCalls deputyPresides : Bool) : Bool :=
  chairCalls || (delegated && deputyCalls && deputyPresides)
theorem rule_07c7abefa00e_27 : callMeeting_07c7abefa00e_27 true false false false = true ∧ callMeeting_07c7abefa00e_27 false false true true = false := by decide
example : callMeeting_07c7abefa00e_27 true false false false = true := by decide
example : callMeeting_07c7abefa00e_27 false true true true = true := by decide
example : callMeeting_07c7abefa00e_27 false false true true = false := by decide
example : callMeeting_07c7abefa00e_27 false true true false = false := by decide

end LocalLaw.Supplement
