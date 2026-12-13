import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第三十九条（节选）　市和区、县（市）人民政府应当建立健全涉老政策落实跟踪制度，明确催办督办、组织协调、情况反馈、问题整改等机制，必要时可以对涉老政策落实情况开展第三方评估。
同句分段核对义务与可选行为
-/
def check_c8036594617d_39 : Rule :=
  ⟨⟨"市和区、县（市）人民政府", .duty, "建立健全涉老政策落实跟踪制度，明确催办督办、组织协调、情况反馈、问题整改等机制"⟩, ⟨"必要时", .option, "对涉老政策落实情况开展第三方评估"⟩⟩
theorem rule_c8036594617d_39 (a b : Evidence) :
    review check_c8036594617d_39 a b =
      (interpret check_c8036594617d_39.first.mode .yes, interpret check_c8036594617d_39.second.mode .yes) ↔
      (a.applies check_c8036594617d_39.first = .yes ∧ a.occurrence check_c8036594617d_39.first = .yes) ∧
      (b.applies check_c8036594617d_39.second = .yes ∧ b.occurrence check_c8036594617d_39.second = .yes) :=
  review_iff check_c8036594617d_39 a b
example : tests check_c8036594617d_39 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第三十四条（节选）　公民有权对不文明行为进行劝阻，劝阻时应当注意举止文明。
同句分段核对权利与义务
-/
def check_6f77528500ac_34 : Rule :=
  ⟨⟨"公民", .right, "对不文明行为进行劝阻"⟩, ⟨"劝阻时", .duty, "注意举止文明"⟩⟩
theorem rule_6f77528500ac_34 (a b : Evidence) :
    review check_6f77528500ac_34 a b =
      (interpret check_6f77528500ac_34.first.mode .yes, interpret check_6f77528500ac_34.second.mode .yes) ↔
      (a.applies check_6f77528500ac_34.first = .yes ∧ a.occurrence check_6f77528500ac_34.first = .yes) ∧
      (b.applies check_6f77528500ac_34.second = .yes ∧ b.occurrence check_6f77528500ac_34.second = .yes) :=
  review_iff check_6f77528500ac_34 a b
example : tests check_6f77528500ac_34 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
