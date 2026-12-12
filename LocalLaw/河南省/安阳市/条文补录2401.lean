import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第八条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_69e1f0ff1adc_8 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_69e1f0ff1adc_8 (e : Evidence) :
    review check_69e1f0ff1adc_8 e = .missing ↔ gap check_69e1f0ff1adc_8 e :=
  gap_iff check_69e1f0ff1adc_8 e
example : tests check_69e1f0ff1adc_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第十九条（节选）　供水、供电、供气、供热、排水、污水处理、通信、邮政等公用企事业单位，应当公开服务范围、标准、收费、流程、办理时限等信息，
公示公开要求
-/
def check_d835a1b409e5_19 : Rule := ⟨"供水、供电、供气、供热、排水、污水处理、通信、邮政等公用企事业单位，", none, "", none, .publish, "公开", "服务范围、标准、收费、流程、办理时限等信息"⟩
theorem rule_d835a1b409e5_19 (e : Evidence) :
    review check_d835a1b409e5_19 e = .missing ↔ gap check_d835a1b409e5_19 e :=
  gap_iff check_d835a1b409e5_19 e
example : tests check_d835a1b409e5_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第二十四条（节选）　政务服务有关部门应当公开容缺受理的事项、缺项材料、办理条件等。
公示公开要求
-/
def check_d835a1b409e5_24 : Rule := ⟨"政务服务有关部门", none, "", none, .publish, "公开", "容缺受理的事项、缺项材料、办理条件等"⟩
theorem rule_d835a1b409e5_24 (e : Evidence) :
    review check_d835a1b409e5_24 e = .missing ↔ gap check_d835a1b409e5_24 e :=
  gap_iff check_d835a1b409e5_24 e
example : tests check_d835a1b409e5_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
