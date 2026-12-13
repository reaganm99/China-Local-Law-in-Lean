import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第七条（节选）　任何单位和个人应当爱护农村公路，有权劝阻、制止和举报破坏、损坏或者非法占用农村公路以及其他影响农村公路完好、安全和畅通的违法行为。
同句分段核对义务与权利
-/
def check_755d4a1cd18f_7 : Rule :=
  ⟨⟨"任何单位和个人", .duty, "爱护农村公路"⟩, ⟨"", .right, "劝阻、制止和举报破坏、损坏或者非法占用农村公路以及其他影响农村公路完好、安全和畅通的违法行为"⟩⟩
theorem rule_755d4a1cd18f_7 (a b : Evidence) :
    review check_755d4a1cd18f_7 a b =
      (interpret check_755d4a1cd18f_7.first.mode .yes, interpret check_755d4a1cd18f_7.second.mode .yes) ↔
      (a.applies check_755d4a1cd18f_7.first = .yes ∧ a.occurrence check_755d4a1cd18f_7.first = .yes) ∧
      (b.applies check_755d4a1cd18f_7.second = .yes ∧ b.occurrence check_755d4a1cd18f_7.second = .yes) :=
  review_iff check_755d4a1cd18f_7 a b
example : tests check_755d4a1cd18f_7 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第十一条（节选）　编制下一层次规划，不得违背和变更上一层次规划确定的强制性内容，并应当对上一层次规划确定的强制性内容作出具体安排。
同句分段核对禁止与义务
-/
def check_1e8de67a4b4a_11 : Rule :=
  ⟨⟨"编制下一层次规划，", .ban, "违背和变更上一层次规划确定的强制性内容"⟩, ⟨"并", .duty, "对上一层次规划确定的强制性内容作出具体安排"⟩⟩
theorem rule_1e8de67a4b4a_11 (a b : Evidence) :
    review check_1e8de67a4b4a_11 a b =
      (interpret check_1e8de67a4b4a_11.first.mode .yes, interpret check_1e8de67a4b4a_11.second.mode .yes) ↔
      (a.applies check_1e8de67a4b4a_11.first = .yes ∧ a.occurrence check_1e8de67a4b4a_11.first = .yes) ∧
      (b.applies check_1e8de67a4b4a_11.second = .yes ∧ b.occurrence check_1e8de67a4b4a_11.second = .yes) :=
  review_iff check_1e8de67a4b4a_11 a b
example : tests check_1e8de67a4b4a_11 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

end LocalLaw.Supplement
