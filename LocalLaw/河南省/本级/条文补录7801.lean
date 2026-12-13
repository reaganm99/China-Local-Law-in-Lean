import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第十五条（节选）　接受辞职后，报省人民代表大会备案。
备案报送路径与载明机关
-/
def check_a3d9d05d8c08_15 : Rule :=
  ⟨"接受辞职后，报", "省人民代表大会", .assembly⟩
theorem rule_a3d9d05d8c08_15 (e : Evidence) :
    review check_a3d9d05d8c08_15 e = .matched ↔ confirmed check_a3d9d05d8c08_15 e :=
  matched_iff check_a3d9d05d8c08_15 e
example : tests check_a3d9d05d8c08_15 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第十九条（节选）　接受辞职后，报省人民代表大会备案。
备案报送路径与载明机关
-/
def check_a3d9d05d8c08_19 : Rule :=
  ⟨"接受辞职后，报", "省人民代表大会", .assembly⟩
theorem rule_a3d9d05d8c08_19 (e : Evidence) :
    review check_a3d9d05d8c08_19 e = .matched ↔ confirmed check_a3d9d05d8c08_19 e :=
  matched_iff check_a3d9d05d8c08_19 e
example : tests check_a3d9d05d8c08_19 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第二十三条（节选）　接受辞职后，报省人民代表大会备案。
备案报送路径与载明机关
-/
def check_a3d9d05d8c08_23 : Rule :=
  ⟨"接受辞职后，报", "省人民代表大会", .assembly⟩
theorem rule_a3d9d05d8c08_23 (e : Evidence) :
    review check_a3d9d05d8c08_23 e = .matched ↔ confirmed check_a3d9d05d8c08_23 e :=
  matched_iff check_a3d9d05d8c08_23 e
example : tests check_a3d9d05d8c08_23 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第五十七条（节选）　罢免本省选出的全国人民代表大会代表的决议，须报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_f58f26040028_57 : Rule :=
  ⟨"罢免本省选出的全国人民代表大会代表的决议，须报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_f58f26040028_57 (e : Evidence) :
    review check_f58f26040028_57 e = .matched ↔ confirmed check_f58f26040028_57 e :=
  matched_iff check_f58f26040028_57 e
example : tests check_f58f26040028_57 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第十条（节选）　非财政性资金投资建设的重大公共基础性信息化工程或信息安全工程，建设单位应当在依法办理建设相关手续后，报当地信息化主管部门备案。
备案报送路径与载明机关
-/
def check_87e005b3f4a7_10 : Rule :=
  ⟨"非财政性资金投资建设的重大公共基础性信息化工程或信息安全工程，建设单位应当在依法办理建设相关手续后，报", "当地信息化主管部门", .department⟩
theorem rule_87e005b3f4a7_10 (e : Evidence) :
    review check_87e005b3f4a7_10 e = .matched ↔ confirmed check_87e005b3f4a7_10 e :=
  matched_iff check_87e005b3f4a7_10 e
example : tests check_87e005b3f4a7_10 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第十六条（节选）　设区的市和县级人民代表大会代表的具体名额，由省人民代表大会常务委员会依照《选举法》确定，报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_e172c3ca7463_16 : Rule :=
  ⟨"设区的市和县级人民代表大会代表的具体名额，由省人民代表大会常务委员会依照《选举法》确定，报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_e172c3ca7463_16 (e : Evidence) :
    review check_e172c3ca7463_16 e = .matched ↔ confirmed check_e172c3ca7463_16 e :=
  matched_iff check_e172c3ca7463_16 e
example : tests check_e172c3ca7463_16 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第二十六条（节选）　依法必须招标的项目，招标人在发出招标文件五个工作日之前，应当将招标文件报有关行政监督部门备案。
备案报送路径与载明机关
-/
def check_25a91bd07b24_26 : Rule :=
  ⟨"依法必须招标的项目，招标人在发出招标文件五个工作日之前，应当将招标文件报", "有关行政监督部门", .department⟩
theorem rule_25a91bd07b24_26 (e : Evidence) :
    review check_25a91bd07b24_26 e = .matched ↔ confirmed check_25a91bd07b24_26 e :=
  matched_iff check_25a91bd07b24_26 e
example : tests check_25a91bd07b24_26 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第八条（节选）　实验区在上级机构编制管理部门核定的机构总数内，按照机构编制管理相关规定自主设立、调整工作机构，并报上级机构编制管理部门备案。
备案报送路径与载明机关
-/
def check_06a9b1e47c9b_8 : Rule :=
  ⟨"实验区在上级机构编制管理部门核定的机构总数内，按照机构编制管理相关规定自主设立、调整工作机构，并报", "上级机构编制管理部门", .department⟩
theorem rule_06a9b1e47c9b_8 (e : Evidence) :
    review check_06a9b1e47c9b_8 e = .matched ↔ confirmed check_06a9b1e47c9b_8 e :=
  matched_iff check_06a9b1e47c9b_8 e
example : tests check_06a9b1e47c9b_8 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第八条（节选）　管理委员会建立灵活高效的管理体制，在机构编制管理部门核定的机构总数内，自主设立、调整工作机构，并按程序报机构编制管理部门备案。
备案报送路径与载明机关
-/
def check_031ee4911312_8 : Rule :=
  ⟨"管理委员会建立灵活高效的管理体制，在机构编制管理部门核定的机构总数内，自主设立、调整工作机构，并按程序报", "机构编制管理部门", .department⟩
theorem rule_031ee4911312_8 (e : Evidence) :
    review check_031ee4911312_8 e = .matched ↔ confirmed check_031ee4911312_8 e :=
  matched_iff check_031ee4911312_8 e
example : tests check_031ee4911312_8 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
