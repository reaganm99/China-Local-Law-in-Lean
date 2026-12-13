import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第二十七条（节选）　工业固体废弃物、医疗废弃物以及其他有毒有害废弃物应当单独收集、贮存、运输和处置，不得混入生活垃圾、建筑垃圾或者随意丢弃。
相邻行为分别核对义务与禁止
-/
def check_7b42560fa6aa_27 : Rule :=
  ⟨⟨"工业固体废弃物、医疗废弃物以及其他有毒有害废弃物", .duty, "单独收集、贮存、运输和处置"⟩, ⟨"", .ban, "混入生活垃圾、建筑垃圾或者随意丢弃"⟩⟩
theorem rule_7b42560fa6aa_27 (a b : Evidence) :
    review check_7b42560fa6aa_27 a b =
      (interpret check_7b42560fa6aa_27.first.mode .yes, interpret check_7b42560fa6aa_27.second.mode .yes) ↔
      (a.applies check_7b42560fa6aa_27.first = .yes ∧ a.occurrence check_7b42560fa6aa_27.first = .yes) ∧
      (b.applies check_7b42560fa6aa_27.second = .yes ∧ b.occurrence check_7b42560fa6aa_27.second = .yes) :=
  review_iff check_7b42560fa6aa_27 a b
example : tests check_7b42560fa6aa_27 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
