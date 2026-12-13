import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第三十一条（节选）　市、县（区）人民政府应当推进政务服务“跨域通办”，加强政务服务网“跨域通办”专区和政务服务中心大厅通办等各类政务服务窗口建设，通过全程网办、异地代收代办、多地联办等方式满足市场主体异地办理政务服务事项需求。
同一义务下的连续要求记录
-/
def check_3d593e3ad18e_31 : Rule :=
  ⟨"市、县（区）人民政府", ["推进政务服务“跨域通办”", "加强政务服务网“跨域通办”专区和政务服务中心大厅通办等各类政务服务窗口建设", "通过全程网办、异地代收代办、多地联办等方式满足市场主体异地办理政务服务事项需求"]⟩
theorem rule_3d593e3ad18e_31 (e : Evidence) :
    complete check_3d593e3ad18e_31 e = true ↔ e.sameCase = true ∧ e.context check_3d593e3ad18e_31.subject = .yes ∧
      (∃ a ∈ check_3d593e3ad18e_31.actions, documented check_3d593e3ad18e_31 e a = true) ∧
      ∀ a ∈ check_3d593e3ad18e_31.actions, e.applicable a = .no ∨ documented check_3d593e3ad18e_31 e a = true :=
  complete_iff check_3d593e3ad18e_31 e
set_option maxRecDepth 4096 in
example : tests check_3d593e3ad18e_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
