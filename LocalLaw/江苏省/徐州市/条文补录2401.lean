import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第十三条（节选）　市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构、市人民政府各部门提出立法规划项目建议的，应当报送项目建议书，
报告报送要求
-/
def check_c2deb917b3d7_13 : Rule := ⟨"市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构、市人民政府各部门提出立法规划项目建议的，", none, "", none, .report, "报送", "项目建议书"⟩
theorem rule_c2deb917b3d7_13 (e : Evidence) :
    review check_c2deb917b3d7_13 e = .missing ↔ gap check_c2deb917b3d7_13 e :=
  gap_iff check_c2deb917b3d7_13 e
example : tests check_c2deb917b3d7_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第四十六条（节选）　法制委员会、有关专门委员会、常务委员会工作机构对法规草案的重要问题意见不一致时，应当向主任会议报告，
报告报送要求
-/
def check_c2deb917b3d7_46 : Rule := ⟨"法制委员会、有关专门委员会、常务委员会工作机构对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_c2deb917b3d7_46 (e : Evidence) :
    review check_c2deb917b3d7_46 e = .missing ↔ gap check_c2deb917b3d7_46 e :=
  gap_iff check_c2deb917b3d7_46 e
example : tests check_c2deb917b3d7_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第六十九条（节选）　延长授权期限应当向省人民代表大会常务委员会报告。
报告报送要求
-/
def check_c2deb917b3d7_69 : Rule := ⟨"延长授权期限", none, "向省人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_c2deb917b3d7_69 (e : Evidence) :
    review check_c2deb917b3d7_69 e = .missing ↔ gap check_c2deb917b3d7_69 e :=
  gap_iff check_c2deb917b3d7_69 e
example : tests check_c2deb917b3d7_69 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第二十六条（节选）　本市实行房屋安全鉴定单位目录管理制度，在本市从事房屋安全鉴定的单位应当向市房屋安全行政主管部门备案，
登记备案要求
-/
def check_63d14417e4a3_26 : Rule := ⟨"本市实行房屋安全鉴定单位目录管理制度，在本市从事房屋安全鉴定的单位", none, "向市房屋安全行政主管部门", none, .register, "备案", ""⟩
theorem rule_63d14417e4a3_26 (e : Evidence) :
    review check_63d14417e4a3_26 e = .missing ↔ gap check_63d14417e4a3_26 e :=
  gap_iff check_63d14417e4a3_26 e
example : tests check_63d14417e4a3_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第三十六条（节选）　行政处罚裁量基准应当向社会公布。
公示公开要求
-/
def check_daf7360b461e_36 : Rule := ⟨"行政处罚裁量基准", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_daf7360b461e_36 (e : Evidence) :
    review check_daf7360b461e_36 e = .missing ↔ gap check_daf7360b461e_36 e :=
  gap_iff check_daf7360b461e_36 e
example : tests check_daf7360b461e_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第十二条（节选）　重点工程项目的建设单位，应当将项目的基本概况向同级档案主管部门备案，
登记备案要求
-/
def check_e55ba3290d47_12 : Rule := ⟨"重点工程项目的建设单位，", none, "将项目的基本概况向同级档案主管部门", none, .register, "备案", ""⟩
theorem rule_e55ba3290d47_12 (e : Evidence) :
    review check_e55ba3290d47_12 e = .missing ↔ gap check_e55ba3290d47_12 e :=
  gap_iff check_e55ba3290d47_12 e
example : tests check_e55ba3290d47_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第十一条（节选）　总河长和河长湖长名单应当向社会公布，
公示公开要求
-/
def check_1e49854159e3_11 : Rule := ⟨"总河长和河长湖长名单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_1e49854159e3_11 (e : Evidence) :
    review check_1e49854159e3_11 e = .missing ↔ gap check_1e49854159e3_11 e :=
  gap_iff check_1e49854159e3_11 e
example : tests check_1e49854159e3_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第十三条（节选）　《河道采砂许可证》、《采矿许可证》应当载明年度采砂方案和采砂权出让方案的相关内容。
登记备案要求
-/
def check_0080b88d8c11_13 : Rule := ⟨"《河道采砂许可证》、《采矿许可证》", none, "", none, .register, "载明", "年度采砂方案和采砂权出让方案的相关内容"⟩
theorem rule_0080b88d8c11_13 (e : Evidence) :
    review check_0080b88d8c11_13 e = .missing ↔ gap check_0080b88d8c11_13 e :=
  gap_iff check_0080b88d8c11_13 e
example : tests check_0080b88d8c11_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第八条（节选）　市、县（市、区）人民政府及其所属工作部门制定的规范性文件，应当通过媒体及时公开发布。
公示公开要求
-/
def check_e3947e19bafc_8 : Rule := ⟨"市、县（市、区）人民政府及其所属工作部门制定的规范性文件，", none, "通过媒体及时公开", none, .publish, "发布", ""⟩
theorem rule_e3947e19bafc_8 (e : Evidence) :
    review check_e3947e19bafc_8 e = .missing ↔ gap check_e3947e19bafc_8 e :=
  gap_iff check_e3947e19bafc_8 e
example : tests check_e3947e19bafc_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
