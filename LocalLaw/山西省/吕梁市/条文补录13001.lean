import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第八条（节选）　任何单位和个人有权对损毁停车设施和违法停车行为予以劝阻、举报，有关部门接到举报后应当依照权限及时处理。
同句分段核对权利与义务
-/
def check_c0ab153d938a_8 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对损毁停车设施和违法停车行为予以劝阻、举报"⟩, ⟨"有关部门接到举报后", .duty, "依照权限及时处理"⟩⟩
theorem rule_c0ab153d938a_8 (a b : Evidence) :
    review check_c0ab153d938a_8 a b =
      (interpret check_c0ab153d938a_8.first.mode .yes, interpret check_c0ab153d938a_8.second.mode .yes) ↔
      (a.applies check_c0ab153d938a_8.first = .yes ∧ a.occurrence check_c0ab153d938a_8.first = .yes) ∧
      (b.applies check_c0ab153d938a_8.second = .yes ∧ b.occurrence check_c0ab153d938a_8.second = .yes) :=
  review_iff check_c0ab153d938a_8 a b
example : tests check_c0ab153d938a_8 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
