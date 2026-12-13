import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第十条（节选）　任何单位和个人都应当依法履行节能的义务，有权举报浪费能源的行为和节能管理中的违法行为。
同句分段核对义务与权利
-/
def check_9c5d8ecfc70d_10 : Rule :=
  ⟨⟨"任何单位和个人都", .duty, "依法履行节能的义务"⟩, ⟨"", .right, "举报浪费能源的行为和节能管理中的违法行为"⟩⟩
theorem rule_9c5d8ecfc70d_10 (a b : Evidence) :
    review check_9c5d8ecfc70d_10 a b =
      (interpret check_9c5d8ecfc70d_10.first.mode .yes, interpret check_9c5d8ecfc70d_10.second.mode .yes) ↔
      (a.applies check_9c5d8ecfc70d_10.first = .yes ∧ a.occurrence check_9c5d8ecfc70d_10.first = .yes) ∧
      (b.applies check_9c5d8ecfc70d_10.second = .yes ∧ b.occurrence check_9c5d8ecfc70d_10.second = .yes) :=
  review_iff check_9c5d8ecfc70d_10 a b
example : tests check_9c5d8ecfc70d_10 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第八条（节选）　任何组织和个人应当爱护国（边）界标志和边防设施；发现异常情况，及时向当地人民政府外事部门等有关单位报告，不得擅自处理。
同句分段核对义务与禁止
-/
def check_a83d2f297a4a_8 : Rule :=
  ⟨⟨"任何组织和个人", .duty, "爱护国（边）界标志和边防设施"⟩, ⟨"发现异常情况，及时向当地人民政府外事部门等有关单位报告，", .ban, "擅自处理"⟩⟩
theorem rule_a83d2f297a4a_8 (a b : Evidence) :
    review check_a83d2f297a4a_8 a b =
      (interpret check_a83d2f297a4a_8.first.mode .yes, interpret check_a83d2f297a4a_8.second.mode .yes) ↔
      (a.applies check_a83d2f297a4a_8.first = .yes ∧ a.occurrence check_a83d2f297a4a_8.first = .yes) ∧
      (b.applies check_a83d2f297a4a_8.second = .yes ∧ b.occurrence check_a83d2f297a4a_8.second = .yes) :=
  review_iff check_a83d2f297a4a_8 a b
example : tests check_a83d2f297a4a_8 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
