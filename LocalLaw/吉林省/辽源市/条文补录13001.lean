import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第三十三条（节选）　有关行政管理部门在查处违法的不文明行为时，有权要求当事人提供姓名、地址及联络电话号码等信息，当事人应当予以配合。
同句分段核对权利与义务
-/
def check_4bd7faafca9d_33 : Rule :=
  ⟨⟨"有关行政管理部门在查处违法的不文明行为时，", .right, "要求当事人提供姓名、地址及联络电话号码等信息"⟩, ⟨"当事人", .duty, "予以配合"⟩⟩
theorem rule_4bd7faafca9d_33 (a b : Evidence) :
    review check_4bd7faafca9d_33 a b =
      (interpret check_4bd7faafca9d_33.first.mode .yes, interpret check_4bd7faafca9d_33.second.mode .yes) ↔
      (a.applies check_4bd7faafca9d_33.first = .yes ∧ a.occurrence check_4bd7faafca9d_33.first = .yes) ∧
      (b.applies check_4bd7faafca9d_33.second = .yes ∧ b.occurrence check_4bd7faafca9d_33.second = .yes) :=
  review_iff check_4bd7faafca9d_33 a b
example : tests check_4bd7faafca9d_33 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
