import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第三十三条（节选）　公民有权对不文明行为予以劝阻，可以通过12345政务服务热线等方式投诉、举报。
同句分段核对权利与可选行为
-/
def check_f5baf8e9b95c_33 : Rule :=
  ⟨⟨"公民", .right, "对不文明行为予以劝阻"⟩, ⟨"", .option, "通过12345政务服务热线等方式投诉、举报"⟩⟩
theorem rule_f5baf8e9b95c_33 (a b : Evidence) :
    review check_f5baf8e9b95c_33 a b =
      (interpret check_f5baf8e9b95c_33.first.mode .yes, interpret check_f5baf8e9b95c_33.second.mode .yes) ↔
      (a.applies check_f5baf8e9b95c_33.first = .yes ∧ a.occurrence check_f5baf8e9b95c_33.first = .yes) ∧
      (b.applies check_f5baf8e9b95c_33.second = .yes ∧ b.occurrence check_f5baf8e9b95c_33.second = .yes) :=
  review_iff check_f5baf8e9b95c_33 a b
example : tests check_f5baf8e9b95c_33 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

end LocalLaw.Supplement
