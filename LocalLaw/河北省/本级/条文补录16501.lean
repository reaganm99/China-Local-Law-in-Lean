import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第五十四条（节选）　公安机关应当依法查处人力资源市场的违法犯罪行为，人力资源社会保障主管部门应当予以配合。
并列分句核对义务与义务
-/
def check_5e84e09d7002_54 : Rule :=
  ⟨⟨"公安机关", .duty, "依法查处人力资源市场的违法犯罪行为"⟩, ⟨"人力资源社会保障主管部门", .duty, "予以配合"⟩⟩
theorem rule_5e84e09d7002_54 (a b : Evidence) :
    review check_5e84e09d7002_54 a b =
      (interpret check_5e84e09d7002_54.first.mode .yes, interpret check_5e84e09d7002_54.second.mode .yes) ↔
      (a.applies check_5e84e09d7002_54.first = .yes ∧ a.occurrence check_5e84e09d7002_54.first = .yes) ∧
      (b.applies check_5e84e09d7002_54.second = .yes ∧ b.occurrence check_5e84e09d7002_54.second = .yes) :=
  review_iff check_5e84e09d7002_54 a b
example : tests check_5e84e09d7002_54 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第四十条（节选）　实行承包、租赁或者委托经营、管理的，产权人应当提供符合消防安全要求的建筑物、场所，当事人应当书面约定各方的消防安全责任。
并列分句核对义务与义务
-/
def check_7f6d626aee9b_40 : Rule :=
  ⟨⟨"实行承包、租赁或者委托经营、管理的，产权人", .duty, "提供符合消防安全要求的建筑物、场所"⟩, ⟨"当事人", .duty, "书面约定各方的消防安全责任"⟩⟩
theorem rule_7f6d626aee9b_40 (a b : Evidence) :
    review check_7f6d626aee9b_40 a b =
      (interpret check_7f6d626aee9b_40.first.mode .yes, interpret check_7f6d626aee9b_40.second.mode .yes) ↔
      (a.applies check_7f6d626aee9b_40.first = .yes ∧ a.occurrence check_7f6d626aee9b_40.first = .yes) ∧
      (b.applies check_7f6d626aee9b_40.second = .yes ∧ b.occurrence check_7f6d626aee9b_40.second = .yes) :=
  review_iff check_7f6d626aee9b_40 a b
example : tests check_7f6d626aee9b_40 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
