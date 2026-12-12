import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第十五条（节选）　建设项目相关责任单位应当按照下列要求落实海绵城市建设责任：（一）建设单位在项目建议书、可行性研究报告、初步设计和施工图设计等文件中应当按照海绵城市规划条件明确海绵城市建设要求，按照施工技术规范，科学合理统筹施工，并将海绵城市建设内容纳入工程竣工联合验收；（二）设计单位开展规划方案设计、初步设计和施工图设计应当符合海绵城市建设技术规范和标准，编制海绵城市建设专篇；
列举前两项分别核对
-/
def check_91f45789c93e_15 : Rule :=
  ⟨"建设项目相关责任单位应当按照下列要求落实海绵城市建设责任", .must, "建设单位在项目建议书、可行性研究报告、初步设计和施工图设计等文件中应当按照海绵城市规划条件明确海绵城市建设要求，按照施工技术规范，科学合理统筹施工，并将海绵城市建设内容纳入工程竣工联合验收", "设计单位开展规划方案设计、初步设计和施工图设计应当符合海绵城市建设技术规范和标准，编制海绵城市建设专篇"⟩
theorem rule_91f45789c93e_15 (e : Evidence) (i : Position) :
    review check_91f45789c93e_15 e i = .fulfilled ↔
    e.applies check_91f45789c93e_15 i (words check_91f45789c93e_15 i) = .yes ∧
    e.fact check_91f45789c93e_15 i (words check_91f45789c93e_15 i) = .yes :=
  positive_iff check_91f45789c93e_15 e i
example : tests check_91f45789c93e_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
