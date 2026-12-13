import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第六条（节选）　市人大常委会开展执法检查，法律、法规实施机关应当配合，县（区）人民代表大会常务委员会（以下简称“县（区）人大常委会”）应当协助。
同句分段核对义务与义务
-/
def check_a497df2b440f_6 : Rule :=
  ⟨⟨"市人大常委会开展执法检查，法律、法规实施机关", .duty, "配合"⟩, ⟨"县（区）人民代表大会常务委员会（以下简称“县（区）人大常委会”）", .duty, "协助"⟩⟩
theorem rule_a497df2b440f_6 (a b : Evidence) :
    review check_a497df2b440f_6 a b =
      (interpret check_a497df2b440f_6.first.mode .yes, interpret check_a497df2b440f_6.second.mode .yes) ↔
      (a.applies check_a497df2b440f_6.first = .yes ∧ a.occurrence check_a497df2b440f_6.first = .yes) ∧
      (b.applies check_a497df2b440f_6.second = .yes ∧ b.occurrence check_a497df2b440f_6.second = .yes) :=
  review_iff check_a497df2b440f_6 a b
example : tests check_a497df2b440f_6 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
