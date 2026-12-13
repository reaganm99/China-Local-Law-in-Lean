import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第二十九条（节选）　农业机械作业时发生事故，当事人及有关人员应当抢救伤者，保护现场，并及时报告当地农业机械安全监督管理机构或者公安机关交通管理部门，不得伪造、破坏现场或者逃逸。
并列分句核对义务与禁止
-/
def check_1da674b2f354_29 : Rule :=
  ⟨⟨"农业机械作业时发生事故，当事人及有关人员", .duty, "抢救伤者，保护现场，并及时报告当地农业机械安全监督管理机构或者公安机关交通管理部门"⟩, ⟨"", .ban, "伪造、破坏现场或者逃逸"⟩⟩
theorem rule_1da674b2f354_29 (a b : Evidence) :
    review check_1da674b2f354_29 a b =
      (interpret check_1da674b2f354_29.first.mode .yes, interpret check_1da674b2f354_29.second.mode .yes) ↔
      (a.applies check_1da674b2f354_29.first = .yes ∧ a.occurrence check_1da674b2f354_29.first = .yes) ∧
      (b.applies check_1da674b2f354_29.second = .yes ∧ b.occurrence check_1da674b2f354_29.second = .yes) :=
  review_iff check_1da674b2f354_29 a b
example : tests check_1da674b2f354_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第十三条（节选）　产品质量检验机构应当对其检验结果负责，公正地出具产品质量检验结果，不得泄露被检查者提供的保密技术资料。
并列分句核对义务与禁止
-/
def check_21f017c20b8f_13 : Rule :=
  ⟨⟨"产品质量检验机构", .duty, "对其检验结果负责，公正地出具产品质量检验结果"⟩, ⟨"", .ban, "泄露被检查者提供的保密技术资料"⟩⟩
theorem rule_21f017c20b8f_13 (a b : Evidence) :
    review check_21f017c20b8f_13 a b =
      (interpret check_21f017c20b8f_13.first.mode .yes, interpret check_21f017c20b8f_13.second.mode .yes) ↔
      (a.applies check_21f017c20b8f_13.first = .yes ∧ a.occurrence check_21f017c20b8f_13.first = .yes) ∧
      (b.applies check_21f017c20b8f_13.second = .yes ∧ b.occurrence check_21f017c20b8f_13.second = .yes) :=
  review_iff check_21f017c20b8f_13 a b
example : tests check_21f017c20b8f_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第三十六条（节选）　户籍所在地与现居住地不一致的，可以由现居住地公安机关负责动态管控，户籍所在地公安机关应当予以配合。
并列分句核对可选行为与义务
-/
def check_dc3f6704bba5_36 : Rule :=
  ⟨⟨"户籍所在地与现居住地不一致的，", .option, "由现居住地公安机关负责动态管控"⟩, ⟨"户籍所在地公安机关", .duty, "予以配合"⟩⟩
theorem rule_dc3f6704bba5_36 (a b : Evidence) :
    review check_dc3f6704bba5_36 a b =
      (interpret check_dc3f6704bba5_36.first.mode .yes, interpret check_dc3f6704bba5_36.second.mode .yes) ↔
      (a.applies check_dc3f6704bba5_36.first = .yes ∧ a.occurrence check_dc3f6704bba5_36.first = .yes) ∧
      (b.applies check_dc3f6704bba5_36.second = .yes ∧ b.occurrence check_dc3f6704bba5_36.second = .yes) :=
  review_iff check_dc3f6704bba5_36 a b
example : tests check_dc3f6704bba5_36 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
