import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第五十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_463c8cd5aa99_59 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_463c8cd5aa99_59 (e : Evidence) :
    review check_463c8cd5aa99_59 e = .missing ↔ gap check_463c8cd5aa99_59 e :=
  gap_iff check_463c8cd5aa99_59 e
example : tests check_463c8cd5aa99_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第十六条（节选）　因空气质量达标规划、重污染天气应急等对排污许可有更严格要求的，应当在排污许可证中载明，
登记备案要求
-/
def check_575e05332953_16 : Rule := ⟨"因空气质量达标规划、重污染天气应急等对排污许可有更严格要求的，", none, "在排污许可证中", none, .register, "载明", ""⟩
theorem rule_575e05332953_16 (e : Evidence) :
    review check_575e05332953_16 e = .missing ↔ gap check_575e05332953_16 e :=
  gap_iff check_575e05332953_16 e
example : tests check_575e05332953_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第八条（节选）　选用的村级河湖长应当报县级河长制办公室备案。
登记备案要求
-/
def check_5ac08cec1af6_8 : Rule := ⟨"选用的村级河湖长", none, "报县级河长制办公室", none, .register, "备案", ""⟩
theorem rule_5ac08cec1af6_8 (e : Evidence) :
    review check_5ac08cec1af6_8 e = .missing ↔ gap check_5ac08cec1af6_8 e :=
  gap_iff check_5ac08cec1af6_8 e
example : tests check_5ac08cec1af6_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
