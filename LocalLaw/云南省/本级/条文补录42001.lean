import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第三十七条（节选）　从业人员上岗作业前应当进行本岗位安全检查，确认安全后方可进行操作。
上岗操作前的必要条件
-/
-- 上岗操作前的必要条件。以从业人员上岗作业前为判断时点，限首句本岗位已检查且确认安全。
def beforeWork_2f23ad7f1a9c_37 (checkedOwnPost confirmedSafe : Bool)  : Bool :=
  checkedOwnPost && confirmedSafe
theorem rule_2f23ad7f1a9c_37 : beforeWork_2f23ad7f1a9c_37 true true = true ∧ beforeWork_2f23ad7f1a9c_37 true false = false := by decide
example : beforeWork_2f23ad7f1a9c_37 true true = true := by decide
example : beforeWork_2f23ad7f1a9c_37 true false = false := by decide
example : beforeWork_2f23ad7f1a9c_37 false true = false := by decide

end LocalLaw.Supplement
