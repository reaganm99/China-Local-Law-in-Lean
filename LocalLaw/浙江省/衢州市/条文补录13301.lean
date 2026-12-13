import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第七条（节选）　市、县（市、区）人民政府在海绵城市建设中应当以钱塘江上游城市水生态保护、水安全保障、水环境改善、水资源涵养、韧性宜居建设为重点，加强区域流域生态治理，保护和修复江河、湖库、湿地、坑塘等自然生态，实现城市水体自然循环。
同一义务下的连续要求记录
-/
def check_bf81089d071e_7 : Rule :=
  ⟨"市、县（市、区）人民政府在海绵城市建设中", ["以钱塘江上游城市水生态保护、水安全保障、水环境改善、水资源涵养、韧性宜居建设为重点", "加强区域流域生态治理", "保护和修复江河、湖库、湿地、坑塘等自然生态", "实现城市水体自然循环"]⟩
theorem rule_bf81089d071e_7 (e : Evidence) :
    complete check_bf81089d071e_7 e = true ↔ e.sameCase = true ∧ e.context check_bf81089d071e_7.subject = .yes ∧
      (∃ a ∈ check_bf81089d071e_7.actions, documented check_bf81089d071e_7 e a = true) ∧
      ∀ a ∈ check_bf81089d071e_7.actions, e.applicable a = .no ∨ documented check_bf81089d071e_7 e a = true :=
  complete_iff check_bf81089d071e_7 e
set_option maxRecDepth 4096 in
example : tests check_bf81089d071e_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
