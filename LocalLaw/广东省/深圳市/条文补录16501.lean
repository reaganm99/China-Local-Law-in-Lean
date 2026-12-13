import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第十八条（节选）　学校位于交通事故易发路段或者交通繁忙路段，公安机关交通管理部门应当在学生上学和放学时段安排警力，维护学校出入口道路交通秩序，学校应当予以协助。
并列分句核对义务与义务
-/
def check_63f3a9233628_18 : Rule :=
  ⟨⟨"学校位于交通事故易发路段或者交通繁忙路段，公安机关交通管理部门", .duty, "在学生上学和放学时段安排警力，维护学校出入口道路交通秩序"⟩, ⟨"学校", .duty, "予以协助"⟩⟩
theorem rule_63f3a9233628_18 (a b : Evidence) :
    review check_63f3a9233628_18 a b =
      (interpret check_63f3a9233628_18.first.mode .yes, interpret check_63f3a9233628_18.second.mode .yes) ↔
      (a.applies check_63f3a9233628_18.first = .yes ∧ a.occurrence check_63f3a9233628_18.first = .yes) ∧
      (b.applies check_63f3a9233628_18.second = .yes ∧ b.occurrence check_63f3a9233628_18.second = .yes) :=
  review_iff check_63f3a9233628_18 a b
example : tests check_63f3a9233628_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第十六条（节选）　工会以外的其他任何组织和个人，不得以工会名义开展活动，不得以其他组织形式替代工会开展活动。
并列分句核对禁止与禁止
-/
def check_9e380eab44db_16 : Rule :=
  ⟨⟨"工会以外的其他任何组织和个人，", .ban, "以工会名义开展活动"⟩, ⟨"", .ban, "以其他组织形式替代工会开展活动"⟩⟩
theorem rule_9e380eab44db_16 (a b : Evidence) :
    review check_9e380eab44db_16 a b =
      (interpret check_9e380eab44db_16.first.mode .yes, interpret check_9e380eab44db_16.second.mode .yes) ↔
      (a.applies check_9e380eab44db_16.first = .yes ∧ a.occurrence check_9e380eab44db_16.first = .yes) ∧
      (b.applies check_9e380eab44db_16.second = .yes ∧ b.occurrence check_9e380eab44db_16.second = .yes) :=
  review_iff check_9e380eab44db_16 a b
example : tests check_9e380eab44db_16 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
