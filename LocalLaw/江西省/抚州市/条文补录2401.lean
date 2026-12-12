import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第十七条（节选）　业主大会会议表决结果应当向全体业主公示。
公示公开要求
-/
def check_2b54dc849111_17 : Rule := ⟨"业主大会会议表决结果", none, "向全体业主", none, .publish, "公示", ""⟩
theorem rule_2b54dc849111_17 (e : Evidence) :
    review check_2b54dc849111_17 e = .missing ↔ gap check_2b54dc849111_17 e :=
  gap_iff check_2b54dc849111_17 e
example : tests check_2b54dc849111_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第十六条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_69034bfeb53f_16 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_69034bfeb53f_16 (e : Evidence) :
    review check_69034bfeb53f_16 e = .missing ↔ gap check_69034bfeb53f_16 e :=
  gap_iff check_69034bfeb53f_16 e
example : tests check_69034bfeb53f_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第五十三条（节选）　法规标题的题注应当载明通过机关、批准机关、通过日期和批准日期。
登记备案要求
-/
def check_69034bfeb53f_53 : Rule := ⟨"法规标题的题注", none, "", none, .register, "载明", "通过机关、批准机关、通过日期和批准日期"⟩
theorem rule_69034bfeb53f_53 (e : Evidence) :
    review check_69034bfeb53f_53 e = .missing ↔ gap check_69034bfeb53f_53 e :=
  gap_iff check_69034bfeb53f_53 e
example : tests check_69034bfeb53f_53 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
