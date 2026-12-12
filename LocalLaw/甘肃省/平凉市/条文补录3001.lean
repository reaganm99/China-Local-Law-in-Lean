import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第五十四条（节选）　公告应当载明制定机关、通过日期、批准机关、批准日期和施行日期。
明示记载内容核对
-/
def check_3b295c1678ae_54 : Rule := ⟨"公告", .record, none, "载明", "制定机关、通过日期、批准机关、批准日期和施行日期", []⟩
theorem rule_3b295c1678ae_54 (e : Evidence) :
    review check_3b295c1678ae_54 e = .unmet ↔ deficient check_3b295c1678ae_54 e :=
  gap_iff check_3b295c1678ae_54 e
example : tests check_3b295c1678ae_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第十四条（节选）　建设项目可行性研究报告应当明确海绵城市建设内容和指标要求。
明确事项核对
-/
def check_472b7fc01d59_14 : Rule := ⟨"建设项目可行性研究报告", .specify, none, "明确", "海绵城市建设内容和指标要求", []⟩
theorem rule_472b7fc01d59_14 (e : Evidence) :
    review check_472b7fc01d59_14 e = .unmet ↔ deficient check_472b7fc01d59_14 e :=
  gap_iff check_472b7fc01d59_14 e
example : tests check_472b7fc01d59_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第二十二条（节选）　海绵城市设施应当明确运营维护责任主体。
明确事项核对
-/
def check_472b7fc01d59_22 : Rule := ⟨"海绵城市设施", .specify, none, "明确", "运营维护责任主体", []⟩
theorem rule_472b7fc01d59_22 (e : Evidence) :
    review check_472b7fc01d59_22 e = .unmet ↔ deficient check_472b7fc01d59_22 e :=
  gap_iff check_472b7fc01d59_22 e
example : tests check_472b7fc01d59_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
