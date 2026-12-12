import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第十四条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_2b25cd94db11_14 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_2b25cd94db11_14 (e : Evidence) :
    review check_2b25cd94db11_14 e = .missing ↔ gap check_2b25cd94db11_14 e :=
  gap_iff check_2b25cd94db11_14 e
example : tests check_2b25cd94db11_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第四十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_2b25cd94db11_42 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_2b25cd94db11_42 (e : Evidence) :
    review check_2b25cd94db11_42 e = .missing ↔ gap check_2b25cd94db11_42 e :=
  gap_iff check_2b25cd94db11_42 e
example : tests check_2b25cd94db11_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第四十四条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构收集整理分组审议的意见和各方面提出的意见以及其他有关资料，应当分送法制委员会和有关的专门委员会，
文件送达要求
-/
def check_2b25cd94db11_44 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构收集整理分组审议的意见和各方面提出的意见以及其他有关资料，", none, "", none, .deliver, "分送", "法制委员会和有关的专门委员会"⟩
theorem rule_2b25cd94db11_44 (e : Evidence) :
    review check_2b25cd94db11_44 e = .missing ↔ gap check_2b25cd94db11_44 e :=
  gap_iff check_2b25cd94db11_44 e
example : tests check_2b25cd94db11_44 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
