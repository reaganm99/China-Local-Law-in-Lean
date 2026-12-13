import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第二十六条（节选）　常务委员会会议认为必要时，可以对专项工作报告、工作报告作出决议、决定，交由有关机关执行，并将执行情况报告常务委员会。
选项中的两项关联记录
-/
def check_225dcff0277c_26 : Rule :=
  ⟨"常务委员会会议认为必要时，可以对专项工作报告、工作报告作出决议、决定，交由有关机关执行，并将执行情况报告常务委员会。", .option, "对专项工作报告、工作报告作出决议、决定，交由有关机关执行", "将执行情况报告常务委员会"⟩
theorem rule_225dcff0277c_26 (e : Evidence)
    (hs : e.scope check_225dcff0277c_26.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_225dcff0277c_26 e = .optionTaken ↔
      e.recorded check_225dcff0277c_26.first = .yes ∧ e.recorded check_225dcff0277c_26.second = .yes :=
  complete_iff check_225dcff0277c_26 e hs hm
example : tests check_225dcff0277c_26 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
