import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第五十七条（节选）　县级以上人民政府有关部门对中小企业实施监督检查应当有法律、法规依据，严格按照法定程序进行。
同一义务下的连续要求记录
-/
def check_8feb23118829_57 : Rule :=
  ⟨"县级以上人民政府有关部门对中小企业实施监督检查", ["有法律、法规依据", "严格按照法定程序进行"]⟩
theorem rule_8feb23118829_57 (e : Evidence) :
    complete check_8feb23118829_57 e = true ↔ e.sameCase = true ∧ e.context check_8feb23118829_57.subject = .yes ∧
      (∃ a ∈ check_8feb23118829_57.actions, documented check_8feb23118829_57 e a = true) ∧
      ∀ a ∈ check_8feb23118829_57.actions, e.applicable a = .no ∨ documented check_8feb23118829_57 e a = true :=
  complete_iff check_8feb23118829_57 e
set_option maxRecDepth 4096 in
example : tests check_8feb23118829_57 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第二十九条（节选）　见义勇为基金会（协会）应当适时走访慰问见义勇为人员及其家属，对生活困难的发放慰问金、救助金。
同一义务下的连续要求记录
-/
def check_17d1838a5481_29 : Rule :=
  ⟨"见义勇为基金会（协会）", ["适时走访慰问见义勇为人员及其家属", "对生活困难的发放慰问金、救助金"]⟩
theorem rule_17d1838a5481_29 (e : Evidence) :
    complete check_17d1838a5481_29 e = true ↔ e.sameCase = true ∧ e.context check_17d1838a5481_29.subject = .yes ∧
      (∃ a ∈ check_17d1838a5481_29.actions, documented check_17d1838a5481_29 e a = true) ∧
      ∀ a ∈ check_17d1838a5481_29.actions, e.applicable a = .no ∨ documented check_17d1838a5481_29 e a = true :=
  complete_iff check_17d1838a5481_29 e
set_option maxRecDepth 4096 in
example : tests check_17d1838a5481_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第三十二条（节选）　婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作。
同一义务下的连续要求记录
-/
def check_48f5db816f89_32 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等", ["参照本章有关规定", "根据不同年龄阶段未成年人的成长特点和规律", "做好未成年人保护工作"]⟩
theorem rule_48f5db816f89_32 (e : Evidence) :
    complete check_48f5db816f89_32 e = true ↔ e.sameCase = true ∧ e.context check_48f5db816f89_32.subject = .yes ∧
      (∃ a ∈ check_48f5db816f89_32.actions, documented check_48f5db816f89_32 e a = true) ∧
      ∀ a ∈ check_48f5db816f89_32.actions, e.applicable a = .no ∨ documented check_48f5db816f89_32 e a = true :=
  complete_iff check_48f5db816f89_32 e
set_option maxRecDepth 4096 in
example : tests check_48f5db816f89_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
