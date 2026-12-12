import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第十二条（节选）　三苏遗址遗迹保护管理机构应当对保护对象进行调查登记，
登记备案要求
-/
def check_75ab04cb9e41_12 : Rule := ⟨"三苏遗址遗迹保护管理机构", none, "对保护对象进行调查", none, .register, "登记", ""⟩
theorem rule_75ab04cb9e41_12 (e : Evidence) :
    review check_75ab04cb9e41_12 e = .missing ↔ gap check_75ab04cb9e41_12 e :=
  gap_iff check_75ab04cb9e41_12 e
example : tests check_75ab04cb9e41_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第十三条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_6fd0924362eb_13 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_6fd0924362eb_13 (e : Evidence) :
    review check_6fd0924362eb_13 e = .missing ↔ gap check_6fd0924362eb_13 e :=
  gap_iff check_6fd0924362eb_13 e
example : tests check_6fd0924362eb_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第三十一条（节选）　地方性法规案在报请常务委员会主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会报送法规草案文本及相关资料。
报告报送要求
-/
def check_6fd0924362eb_31 : Rule := ⟨"地方性法规案在报请常务委员会主任会议决定列入常务委员会会议议程一个月前，起草单位", none, "向有关的专门委员会", none, .report, "报送", "法规草案文本及相关资料"⟩
theorem rule_6fd0924362eb_31 (e : Evidence) :
    review check_6fd0924362eb_31 e = .missing ↔ gap check_6fd0924362eb_31 e :=
  gap_iff check_6fd0924362eb_31 e
example : tests check_6fd0924362eb_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第四十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_6fd0924362eb_42 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_6fd0924362eb_42 (e : Evidence) :
    review check_6fd0924362eb_42 e = .missing ↔ gap check_6fd0924362eb_42 e :=
  gap_iff check_6fd0924362eb_42 e
example : tests check_6fd0924362eb_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第五十三条（节选）　市人民代表大会常务委员会公布的地方性法规公告，应当载明该地方性法规的制定机关、通过日期、批准机关、批准日期和施行日期，
登记备案要求
-/
def check_6fd0924362eb_53 : Rule := ⟨"市人民代表大会常务委员会公布的地方性法规公告，", none, "", none, .register, "载明", "该地方性法规的制定机关、通过日期、批准机关、批准日期和施行日期"⟩
theorem rule_6fd0924362eb_53 (e : Evidence) :
    review check_6fd0924362eb_53 e = .missing ↔ gap check_6fd0924362eb_53 e :=
  gap_iff check_6fd0924362eb_53 e
example : tests check_6fd0924362eb_53 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第十五条（节选）　按照大气环境质量限期达标规划、重污染天气应急预案等对排污许可有更严格要求的，应当在排污许可证中载明，
登记备案要求
-/
def check_5ab7482024a3_15 : Rule := ⟨"按照大气环境质量限期达标规划、重污染天气应急预案等对排污许可有更严格要求的，", none, "在排污许可证中", none, .register, "载明", ""⟩
theorem rule_5ab7482024a3_15 (e : Evidence) :
    review check_5ab7482024a3_15 e = .missing ↔ gap check_5ab7482024a3_15 e :=
  gap_iff check_5ab7482024a3_15 e
example : tests check_5ab7482024a3_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第十二条（节选）　区县人民政府应当公布辖区内集中式饮用水水源保护区、备用饮用水水源保护区的名称及范围。
公示公开要求
-/
def check_004236776583_12 : Rule := ⟨"区县人民政府", none, "", none, .publish, "公布", "辖区内集中式饮用水水源保护区、备用饮用水水源保护区的名称及范围"⟩
theorem rule_004236776583_12 (e : Evidence) :
    review check_004236776583_12 e = .missing ↔ gap check_004236776583_12 e :=
  gap_iff check_004236776583_12 e
example : tests check_004236776583_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
