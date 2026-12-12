import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第十八条（节选）　向常务委员会提出议案，应当报送议案文本和说明。
报告报送要求
-/
def check_a5cd4a92aa86_18 : Rule := ⟨"向常务委员会提出议案，", none, "", none, .report, "报送", "议案文本和说明"⟩
theorem rule_a5cd4a92aa86_18 (e : Evidence) :
    review check_a5cd4a92aa86_18 e = .missing ↔ gap check_a5cd4a92aa86_18 e :=
  gap_iff check_a5cd4a92aa86_18 e
example : tests check_a5cd4a92aa86_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第四十四条（节选）　常务委员会会议通过的决议、决定、人事任免事项等和自治区人大常务委员会批准的地方性法规，应当在本市相关媒体和网络以及《那曲报》上公布，
公示公开要求
-/
def check_a5cd4a92aa86_44 : Rule := ⟨"常务委员会会议通过的决议、决定、人事任免事项等和自治区人大常务委员会批准的地方性法规，", none, "在本市相关媒体和网络以及《那曲报》上", none, .publish, "公布", ""⟩
theorem rule_a5cd4a92aa86_44 (e : Evidence) :
    review check_a5cd4a92aa86_44 e = .missing ↔ gap check_a5cd4a92aa86_44 e :=
  gap_iff check_a5cd4a92aa86_44 e
example : tests check_a5cd4a92aa86_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第四十五条（节选）　论证情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_ad4a4313dbf9_45 : Rule := ⟨"论证情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_ad4a4313dbf9_45 (e : Evidence) :
    review check_ad4a4313dbf9_45 e = .missing ↔ gap check_ad4a4313dbf9_45 e :=
  gap_iff check_ad4a4313dbf9_45 e
example : tests check_ad4a4313dbf9_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第五十七条（节选）　自治区人民代表大会常务委员会附修改意见予以批准的地方性法规，市人民代表大会常务委员会应当依照修改意见进行修改后发布公告，
公示公开要求
-/
def check_ad4a4313dbf9_57 : Rule := ⟨"自治区人民代表大会常务委员会附修改意见予以批准的地方性法规，市人民代表大会常务委员会", none, "依照修改意见进行修改后发布", none, .publish, "公告", ""⟩
theorem rule_ad4a4313dbf9_57 (e : Evidence) :
    review check_ad4a4313dbf9_57 e = .missing ↔ gap check_ad4a4313dbf9_57 e :=
  gap_iff check_ad4a4313dbf9_57 e
example : tests check_ad4a4313dbf9_57 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第七十条（节选）　地方性法规标题的题注应当载明通过机关、通过日期和批准机关、批准日期。
登记备案要求
-/
def check_ad4a4313dbf9_70 : Rule := ⟨"地方性法规标题的题注", none, "", none, .register, "载明", "通过机关、通过日期和批准机关、批准日期"⟩
theorem rule_ad4a4313dbf9_70 (e : Evidence) :
    review check_ad4a4313dbf9_70 e = .missing ↔ gap check_ad4a4313dbf9_70 e :=
  gap_iff check_ad4a4313dbf9_70 e
example : tests check_ad4a4313dbf9_70 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
