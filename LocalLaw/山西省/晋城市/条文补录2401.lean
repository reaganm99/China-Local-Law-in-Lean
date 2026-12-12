import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第六十九条（节选）　公布法规的公告，应当载明该法规的制定机关、通过和施行日期、批准机关和批准日期。
登记备案要求
-/
def check_a4984693d1e8_69 : Rule := ⟨"公布法规的公告，", none, "", none, .register, "载明", "该法规的制定机关、通过和施行日期、批准机关和批准日期"⟩
theorem rule_a4984693d1e8_69 (e : Evidence) :
    review check_a4984693d1e8_69 e = .missing ↔ gap check_a4984693d1e8_69 e :=
  gap_iff check_a4984693d1e8_69 e
example : tests check_a4984693d1e8_69 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第十三条（节选）　经批准的村庄规划应当在村庄公共场所公布。
公示公开要求
-/
def check_f1fafba5e8d3_13 : Rule := ⟨"经批准的村庄规划", none, "在村庄公共场所", none, .publish, "公布", ""⟩
theorem rule_f1fafba5e8d3_13 (e : Evidence) :
    review check_f1fafba5e8d3_13 e = .missing ↔ gap check_f1fafba5e8d3_13 e :=
  gap_iff check_f1fafba5e8d3_13 e
example : tests check_f1fafba5e8d3_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
