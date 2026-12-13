import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第十六条（节选）　人民检察院审查后认为其理由不能成立的，应当通知公安机关依法立案，公安机关应当予以立案。
并列分句核对义务与义务
-/
def check_2efcf87bd8c9_16 : Rule :=
  ⟨⟨"人民检察院审查后认为其理由不能成立的，", .duty, "通知公安机关依法立案"⟩, ⟨"公安机关", .duty, "予以立案"⟩⟩
theorem rule_2efcf87bd8c9_16 (a b : Evidence) :
    review check_2efcf87bd8c9_16 a b =
      (interpret check_2efcf87bd8c9_16.first.mode .yes, interpret check_2efcf87bd8c9_16.second.mode .yes) ↔
      (a.applies check_2efcf87bd8c9_16.first = .yes ∧ a.occurrence check_2efcf87bd8c9_16.first = .yes) ∧
      (b.applies check_2efcf87bd8c9_16.second = .yes ∧ b.occurrence check_2efcf87bd8c9_16.second = .yes) :=
  review_iff check_2efcf87bd8c9_16 a b
example : tests check_2efcf87bd8c9_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
