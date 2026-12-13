import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第十条（节选）　工业固体废物、医疗废物、农业固体废物、病死及死因不明的动物应当按照国家规定单独收集、贮存、运输、处置，不得混入生活垃圾分类投放、分类收集、分类运输、分类处置环节当中。
并列分句核对义务与禁止
-/
def check_89320eefb500_10 : Rule :=
  ⟨⟨"工业固体废物、医疗废物、农业固体废物、病死及死因不明的动物", .duty, "按照国家规定单独收集、贮存、运输、处置"⟩, ⟨"", .ban, "混入生活垃圾分类投放、分类收集、分类运输、分类处置环节当中"⟩⟩
theorem rule_89320eefb500_10 (a b : Evidence) :
    review check_89320eefb500_10 a b =
      (interpret check_89320eefb500_10.first.mode .yes, interpret check_89320eefb500_10.second.mode .yes) ↔
      (a.applies check_89320eefb500_10.first = .yes ∧ a.occurrence check_89320eefb500_10.first = .yes) ∧
      (b.applies check_89320eefb500_10.second = .yes ∧ b.occurrence check_89320eefb500_10.second = .yes) :=
  review_iff check_89320eefb500_10 a b
example : tests check_89320eefb500_10 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
