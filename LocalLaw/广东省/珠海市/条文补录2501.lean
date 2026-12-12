import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第八条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_4bf95396d49a_8 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_4bf95396d49a_8 (e : Evidence) :
    review check_4bf95396d49a_8 e = .met ↔ fulfilled check_4bf95396d49a_8 e :=
  met_iff check_4bf95396d49a_8 e
example : tests check_4bf95396d49a_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第十五条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_4bf95396d49a_15 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_4bf95396d49a_15 (e : Evidence) :
    review check_4bf95396d49a_15 e = .met ↔ fulfilled check_4bf95396d49a_15 e :=
  met_iff check_4bf95396d49a_15 e
example : tests check_4bf95396d49a_15 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第九条（节选）　律师完成委托事项应当充分维护委托人的合法权益。
办理程度核对
-/
def check_13467acd212a_9 : Rule := ⟨"律师完成委托事项", .quality, "充分", "维护委托人的合法权益"⟩
theorem rule_13467acd212a_9 (e : Evidence) :
    review check_13467acd212a_9 e = .met ↔ fulfilled check_13467acd212a_9 e :=
  met_iff check_13467acd212a_9 e
example : tests check_13467acd212a_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第四十条（节选）　码头、水上装卸设施、散装液体货物过驳作业经营人应当按照要求配备相应的防污染应急设备和器材。
行动与明示依据核对
-/
def check_0624062ffdf0_40 : Rule := ⟨"码头、水上装卸设施、散装液体货物过驳作业经营人", .reference, "按照要求", "配备相应的防污染应急设备和器材"⟩
theorem rule_0624062ffdf0_40 (e : Evidence) :
    review check_0624062ffdf0_40 e = .met ↔ fulfilled check_0624062ffdf0_40 e :=
  met_iff check_0624062ffdf0_40 e
example : tests check_0624062ffdf0_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
