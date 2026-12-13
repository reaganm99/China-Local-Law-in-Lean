import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文节选
第五条（节选）　市、县（区）人民政府应当加强对辖区内“门前三包”责任制管理工作的领导，建立协调机制，保障经费投入，完善设施建设，提高“门前三包”责任制管理服务水平。
同一义务下的连续要求记录
-/
def check_fc4cb7b49f83_5 : Rule :=
  ⟨"市、县（区）人民政府", ["加强对辖区内“门前三包”责任制管理工作的领导", "建立协调机制", "保障经费投入", "完善设施建设", "提高“门前三包”责任制管理服务水平"]⟩
theorem rule_fc4cb7b49f83_5 (e : Evidence) :
    complete check_fc4cb7b49f83_5 e = true ↔ e.sameCase = true ∧ e.context check_fc4cb7b49f83_5.subject = .yes ∧
      (∃ a ∈ check_fc4cb7b49f83_5.actions, documented check_fc4cb7b49f83_5 e a = true) ∧
      ∀ a ∈ check_fc4cb7b49f83_5.actions, e.applicable a = .no ∨ documented check_fc4cb7b49f83_5 e a = true :=
  complete_iff check_fc4cb7b49f83_5 e
set_option maxRecDepth 4096 in
example : tests check_fc4cb7b49f83_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
