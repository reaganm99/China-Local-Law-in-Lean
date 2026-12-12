import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第三十二条（节选）　市人民代表大会全体会议根据本条例第三十条规定交市人大常委会审议的地方性法规案，由主任会议决定列入市人大常委会会议议程。
明示承办与办理环节
-/
def check_79d7e9ae22cb_32 : Rule :=
  ⟨"市人民代表大会全体会议根据本条例第三十条规定交市人大常委会审议的地方性法规案，", false, .meeting, "主任会议", .decision, "决定列入市人大常委会会议议程"⟩
theorem rule_79d7e9ae22cb_32 (e : Evidence) :
    review check_79d7e9ae22cb_32 e = .matched ↔ confirmed check_79d7e9ae22cb_32 e :=
  matched_iff check_79d7e9ae22cb_32 e
example : tests check_79d7e9ae22cb_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第六十五条（节选）　书面专门答复的，由有关委员会提出初步答复意见，
明示承办与办理环节
-/
def check_79d7e9ae22cb_65 : Rule :=
  ⟨"书面专门答复的，", false, .committee, "有关委员会", .drafting, "提出初步答复意见"⟩
theorem rule_79d7e9ae22cb_65 (e : Evidence) :
    review check_79d7e9ae22cb_65 e = .matched ↔ confirmed check_79d7e9ae22cb_65 e :=
  matched_iff check_79d7e9ae22cb_65 e
example : tests check_79d7e9ae22cb_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第七十三条（节选）　修改或者废止地方性法规的意见和建议，由法制工作委员会组织研究，
明示承办与办理环节
-/
def check_79d7e9ae22cb_73 : Rule :=
  ⟨"修改或者废止地方性法规的意见和建议，", false, .committee, "法制工作委员会", .operation, "组织研究"⟩
theorem rule_79d7e9ae22cb_73 (e : Evidence) :
    review check_79d7e9ae22cb_73 e = .matched ↔ confirmed check_79d7e9ae22cb_73 e :=
  matched_iff check_79d7e9ae22cb_73 e
example : tests check_79d7e9ae22cb_73 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第二十一条（节选）　所有权人、使用人按照名城保护规划和批准方案对历史建筑进行修缮的，会泽县人民政府给予适当资金补助，名城保护委员会应当给予技术支持，具体办法由会泽县人民政府制定。
明示承办与办理环节
-/
def check_0fee583408cd_21 : Rule :=
  ⟨"所有权人、使用人按照名城保护规划和批准方案对历史建筑进行修缮的，会泽县人民政府给予适当资金补助，名城保护委员会应当给予技术支持，具体办法", false, .government, "会泽县人民政府", .drafting, "制定"⟩
theorem rule_0fee583408cd_21 (e : Evidence) :
    review check_0fee583408cd_21 e = .matched ↔ confirmed check_0fee583408cd_21 e :=
  matched_iff check_0fee583408cd_21 e
example : tests check_0fee583408cd_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第四十八条（节选）　违反本条例第九条第三款规定，由民政部门责令限期改正；
明示承办与办理环节
-/
def check_05e5cb713eb2_48 : Rule :=
  ⟨"违反本条例第九条第三款规定，", false, .department, "民政部门", .order, "责令限期改正"⟩
theorem rule_05e5cb713eb2_48 (e : Evidence) :
    review check_05e5cb713eb2_48 e = .matched ↔ confirmed check_05e5cb713eb2_48 e :=
  matched_iff check_05e5cb713eb2_48 e
example : tests check_05e5cb713eb2_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
