import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第十三条（节选）　物业管理用房的位置和面积，开发建设单位应当在房屋预售时予以公布。
公示公开要求
-/
def check_a7d2d527fada_13 : Rule := ⟨"物业管理用房的位置和面积，开发建设单位", none, "在房屋预售时", some "予以", .publish, "公布", ""⟩
theorem rule_a7d2d527fada_13 (e : Evidence) :
    review check_a7d2d527fada_13 e = .missing ↔ gap check_a7d2d527fada_13 e :=
  gap_iff check_a7d2d527fada_13 e
example : tests check_a7d2d527fada_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第二十八条（节选）　业主大会会议表决结果应当向全体业主公示。
公示公开要求
-/
def check_a7d2d527fada_28 : Rule := ⟨"业主大会会议表决结果", none, "向全体业主", none, .publish, "公示", ""⟩
theorem rule_a7d2d527fada_28 (e : Evidence) :
    review check_a7d2d527fada_28 e = .missing ↔ gap check_a7d2d527fada_28 e :=
  gap_iff check_a7d2d527fada_28 e
example : tests check_a7d2d527fada_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第十二条（节选）　修正法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_c51bdda93d44_12 : Rule := ⟨"修正法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_c51bdda93d44_12 (e : Evidence) :
    review check_c51bdda93d44_12 e = .missing ↔ gap check_c51bdda93d44_12 e :=
  gap_iff check_c51bdda93d44_12 e
example : tests check_c51bdda93d44_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第三十四条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_c51bdda93d44_34 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_c51bdda93d44_34 (e : Evidence) :
    review check_c51bdda93d44_34 e = .missing ↔ gap check_c51bdda93d44_34 e :=
  gap_iff check_c51bdda93d44_34 e
example : tests check_c51bdda93d44_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
