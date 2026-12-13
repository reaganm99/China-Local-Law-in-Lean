import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第十四条（节选）　州、县（市）人民政府、大柴旦行委应当坚持以铸牢中华民族共同体意识为主线、以昆仑文化为重点，加强诺木洪文化、吐蕃吐谷浑文化、农垦文化、石油工业文化等文化资源的保护、传承、发掘与利用，积极融入长江和黄河国家文化公园建设，推进德都蒙古文化省级（海西）生态保护实验区高质量发展，加快藏羌彝文化产业走廊和丝绸之路文化产业带海西片区建设。
同一义务下的连续要求记录
-/
def check_4c63a627c2ee_14 : Rule :=
  ⟨"州、县（市）人民政府、大柴旦行委", ["坚持以铸牢中华民族共同体意识为主线、以昆仑文化为重点", "加强诺木洪文化、吐蕃吐谷浑文化、农垦文化、石油工业文化等文化资源的保护、传承、发掘与利用", "积极融入长江和黄河国家文化公园建设", "推进德都蒙古文化省级（海西）生态保护实验区高质量发展", "加快藏羌彝文化产业走廊和丝绸之路文化产业带海西片区建设"]⟩
theorem rule_4c63a627c2ee_14 (e : Evidence) :
    complete check_4c63a627c2ee_14 e = true ↔ e.sameCase = true ∧ e.context check_4c63a627c2ee_14.subject = .yes ∧
      (∃ a ∈ check_4c63a627c2ee_14.actions, documented check_4c63a627c2ee_14 e a = true) ∧
      ∀ a ∈ check_4c63a627c2ee_14.actions, e.applicable a = .no ∨ documented check_4c63a627c2ee_14 e a = true :=
  complete_iff check_4c63a627c2ee_14 e
set_option maxRecDepth 4096 in
example : tests check_4c63a627c2ee_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
