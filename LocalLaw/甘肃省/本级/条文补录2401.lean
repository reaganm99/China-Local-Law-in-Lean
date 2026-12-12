import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第二十四条（节选）　涉及面广、处理难度大的建议、批评和意见，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_1c91a4cc3275_24 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_1c91a4cc3275_24 (e : Evidence) :
    review check_1c91a4cc3275_24 e = .missing ↔ gap check_1c91a4cc3275_24 e :=
  gap_iff check_1c91a4cc3275_24 e
example : tests check_1c91a4cc3275_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第二十七条（节选）　本行政区域关系人民群众切身利益、社会普遍关注的重要工作的推进情况、重大突发事件的处置情况，乡镇人民政府应当向本级人民代表大会及其主席团报告。
报告报送要求
-/
def check_1c91a4cc3275_27 : Rule := ⟨"本行政区域关系人民群众切身利益、社会普遍关注的重要工作的推进情况、重大突发事件的处置情况，乡镇人民政府", none, "向本级人民代表大会及其主席团", none, .report, "报告", ""⟩
theorem rule_1c91a4cc3275_27 (e : Evidence) :
    review check_1c91a4cc3275_27 e = .missing ↔ gap check_1c91a4cc3275_27 e :=
  gap_iff check_1c91a4cc3275_27 e
example : tests check_1c91a4cc3275_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第八条（节选）　常务委员会办公厅应当在听证会举行二十日前发布听证公告，
公示公开要求
-/
def check_a407cbedce81_8 : Rule := ⟨"常务委员会办公厅", none, "在听证会举行二十日前发布听证", none, .publish, "公告", ""⟩
theorem rule_a407cbedce81_8 (e : Evidence) :
    review check_a407cbedce81_8 e = .missing ↔ gap check_a407cbedce81_8 e :=
  gap_iff check_a407cbedce81_8 e
example : tests check_a407cbedce81_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第十三条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_12b985e4e692_13 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_12b985e4e692_13 (e : Evidence) :
    review check_12b985e4e692_13 e = .missing ↔ gap check_12b985e4e692_13 e :=
  gap_iff check_12b985e4e692_13 e
example : tests check_12b985e4e692_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第四十六条（节选）　对本省出席全国人民代表大会代表的罢免案，经省人民代表大会通过后，罢免的决议应当报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_12b985e4e692_46 : Rule := ⟨"对本省出席全国人民代表大会代表的罢免案，经省人民代表大会通过后，罢免的决议", none, "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_12b985e4e692_46 (e : Evidence) :
    review check_12b985e4e692_46 e = .missing ↔ gap check_12b985e4e692_46 e :=
  gap_iff check_12b985e4e692_46 e
example : tests check_12b985e4e692_46 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第十条（节选）　需经职工（代表）大会审议、通过、决定的事项，应当于会议召开7日前予以公示。
公示公开要求
-/
def check_f0ab8200a442_10 : Rule := ⟨"需经职工（代表）大会审议、通过、决定的事项，", none, "于会议召开7日前", some "予以", .publish, "公示", ""⟩
theorem rule_f0ab8200a442_10 (e : Evidence) :
    review check_f0ab8200a442_10 e = .missing ↔ gap check_f0ab8200a442_10 e :=
  gap_iff check_f0ab8200a442_10 e
example : tests check_f0ab8200a442_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第七条（节选）　县级以上各级人大常委会应当将听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支审计查出问题整改情况的报告，
报告报送要求
-/
def check_703e67c27460_7 : Rule := ⟨"县级以上各级人大常委会", none, "将听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支审计查出问题整改情况的", none, .report, "报告", ""⟩
theorem rule_703e67c27460_7 (e : Evidence) :
    review check_703e67c27460_7 e = .missing ↔ gap check_703e67c27460_7 e :=
  gap_iff check_703e67c27460_7 e
example : tests check_703e67c27460_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第八条（节选）　店堂告示、通知、声明等还应当在醒目位置张贴公布。
公示公开要求
-/
def check_997b5354c23e_8 : Rule := ⟨"店堂告示、通知、声明等还", none, "在醒目位置张贴", none, .publish, "公布", ""⟩
theorem rule_997b5354c23e_8 (e : Evidence) :
    review check_997b5354c23e_8 e = .missing ↔ gap check_997b5354c23e_8 e :=
  gap_iff check_997b5354c23e_8 e
example : tests check_997b5354c23e_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第二十一条（节选）　商品房预售广告应当载明商品房预售许可证的批准文号。
登记备案要求
-/
def check_bd49e22160c2_21 : Rule := ⟨"商品房预售广告", none, "", none, .register, "载明", "商品房预售许可证的批准文号"⟩
theorem rule_bd49e22160c2_21 (e : Evidence) :
    review check_bd49e22160c2_21 e = .missing ↔ gap check_bd49e22160c2_21 e :=
  gap_iff check_bd49e22160c2_21 e
example : tests check_bd49e22160c2_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第五十条（节选）　宗教团体、宗教院校、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_4bc68c1b298e_50 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_4bc68c1b298e_50 (e : Evidence) :
    review check_4bc68c1b298e_50 e = .missing ↔ gap check_4bc68c1b298e_50 e :=
  gap_iff check_4bc68c1b298e_50 e
example : tests check_4bc68c1b298e_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第十五条（节选）　调查委员会应当向本级人民代表大会提出调查报告。
报告报送要求
-/
def check_261e897a005c_15 : Rule := ⟨"调查委员会", none, "向本级人民代表大会提出调查", none, .report, "报告", ""⟩
theorem rule_261e897a005c_15 (e : Evidence) :
    review check_261e897a005c_15 e = .missing ↔ gap check_261e897a005c_15 e :=
  gap_iff check_261e897a005c_15 e
example : tests check_261e897a005c_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第二十六条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当在三个月之内向代表反馈。
通知告知要求
-/
def check_261e897a005c_26 : Rule := ⟨"有关机关、组织对报告中提出的意见和建议的研究处理情况", none, "在三个月之内向代表", none, .notify, "反馈", ""⟩
theorem rule_261e897a005c_26 (e : Evidence) :
    review check_261e897a005c_26 e = .missing ↔ gap check_261e897a005c_26 e :=
  gap_iff check_261e897a005c_26 e
example : tests check_261e897a005c_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第十条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，
报告报送要求
-/
def check_e774851a4655_10 : Rule := ⟨"常务委员会行使监督职权的情况，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_e774851a4655_10 (e : Evidence) :
    review check_e774851a4655_10 e = .missing ↔ gap check_e774851a4655_10 e :=
  gap_iff check_e774851a4655_10 e
example : tests check_e774851a4655_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第五十四条（节选）　本省各级人民代表大会和县级以上人民代表大会常务委员会，人民政府、监察委员会、人民法院、人民检察院制定的规范性文件，应当按照规定报送备案。
登记备案要求
-/
def check_e774851a4655_54 : Rule := ⟨"本省各级人民代表大会和县级以上人民代表大会常务委员会，人民政府、监察委员会、人民法院、人民检察院制定的规范性文件，", none, "按照规定报送", none, .register, "备案", ""⟩
theorem rule_e774851a4655_54 (e : Evidence) :
    review check_e774851a4655_54 e = .missing ↔ gap check_e774851a4655_54 e :=
  gap_iff check_e774851a4655_54 e
example : tests check_e774851a4655_54 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第四十七条（节选）　申请采伐许可证，应当提交有关采伐的地点、林种、树种、面积、蓄积、方式、更新措施和林木权属等内容的材料。
报告报送要求
-/
def check_f705b04fed9c_47 : Rule := ⟨"申请采伐许可证，", none, "", none, .report, "提交", "有关采伐的地点、林种、树种、面积、蓄积、方式、更新措施和林木权属等内容的材料"⟩
theorem rule_f705b04fed9c_47 (e : Evidence) :
    review check_f705b04fed9c_47 e = .missing ↔ gap check_f705b04fed9c_47 e :=
  gap_iff check_f705b04fed9c_47 e
example : tests check_f705b04fed9c_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第十四条（节选）　从事渔业活动的船舶应当经县级以上人民政府渔业行政主管部门登记，
登记备案要求
-/
def check_390c586843c6_14 : Rule := ⟨"从事渔业活动的船舶", none, "经县级以上人民政府渔业行政主管部门", none, .register, "登记", ""⟩
theorem rule_390c586843c6_14 (e : Evidence) :
    review check_390c586843c6_14 e = .missing ↔ gap check_390c586843c6_14 e :=
  gap_iff check_390c586843c6_14 e
example : tests check_390c586843c6_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第十四条（节选）　应急预案应当按照有关规定及时向社会公布。
公示公开要求
-/
def check_3d2631f4608e_14 : Rule := ⟨"应急预案", none, "按照有关规定及时", some "向社会", .publish, "公布", ""⟩
theorem rule_3d2631f4608e_14 (e : Evidence) :
    review check_3d2631f4608e_14 e = .missing ↔ gap check_3d2631f4608e_14 e :=
  gap_iff check_3d2631f4608e_14 e
example : tests check_3d2631f4608e_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第二十一条（节选）　执法机构查处的重大违法案件，应当报上级行政主管部门备案。
登记备案要求
-/
def check_92de523f6f46_21 : Rule := ⟨"执法机构查处的重大违法案件，", none, "报上级行政主管部门", none, .register, "备案", ""⟩
theorem rule_92de523f6f46_21 (e : Evidence) :
    review check_92de523f6f46_21 e = .missing ↔ gap check_92de523f6f46_21 e :=
  gap_iff check_92de523f6f46_21 e
example : tests check_92de523f6f46_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第二十八条（节选）　企业执行自行制定的企业标准的，还应当公开产品、服务的功能指标和产品的性能指标。
公示公开要求
-/
def check_b3cc62ac21d0_28 : Rule := ⟨"企业执行自行制定的企业标准的，还", none, "", none, .publish, "公开", "产品、服务的功能指标和产品的性能指标"⟩
theorem rule_b3cc62ac21d0_28 (e : Evidence) :
    review check_b3cc62ac21d0_28 e = .missing ↔ gap check_b3cc62ac21d0_28 e :=
  gap_iff check_b3cc62ac21d0_28 e
example : tests check_b3cc62ac21d0_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第四十六条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当向同级档案主管部门报送本单位年度档案工作情况。
报告报送要求
-/
def check_bc9a48e43f00_46 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", none, "向同级档案主管部门", none, .report, "报送", "本单位年度档案工作情况"⟩
theorem rule_bc9a48e43f00_46 (e : Evidence) :
    review check_bc9a48e43f00_46 e = .missing ↔ gap check_bc9a48e43f00_46 e :=
  gap_iff check_bc9a48e43f00_46 e
example : tests check_bc9a48e43f00_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第二十六条（节选）　设立经营性养老机构，应当在市场监督管理部门办理登记。
登记备案要求
-/
def check_7f384622ee36_26 : Rule := ⟨"设立经营性养老机构，", none, "在市场监督管理部门办理", none, .register, "登记", ""⟩
theorem rule_7f384622ee36_26 (e : Evidence) :
    review check_7f384622ee36_26 e = .missing ↔ gap check_7f384622ee36_26 e :=
  gap_iff check_7f384622ee36_26 e
example : tests check_7f384622ee36_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第十五条（节选）　新颁布的法律、法规和规章施行一年后，负责组织实施的行政主管部门应当向本级人民政府法制工作机构和本系统上一级行政主管部门报告执行情况。
报告报送要求
-/
def check_36cd3de60d74_15 : Rule := ⟨"新颁布的法律、法规和规章施行一年后，负责组织实施的行政主管部门", none, "向本级人民政府法制工作机构和本系统上一级行政主管部门", none, .report, "报告", "执行情况"⟩
theorem rule_36cd3de60d74_15 (e : Evidence) :
    review check_36cd3de60d74_15 e = .missing ↔ gap check_36cd3de60d74_15 e :=
  gap_iff check_36cd3de60d74_15 e
example : tests check_36cd3de60d74_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第十条（节选）　省人民政府文物主管部门应当将公布的长城保护范围和建设控制地带报国务院文物主管部门备案。
登记备案要求
-/
def check_3652e865cf0c_10 : Rule := ⟨"省人民政府文物主管部门", none, "将公布的长城保护范围和建设控制地带报国务院文物主管部门", none, .register, "备案", ""⟩
theorem rule_3652e865cf0c_10 (e : Evidence) :
    review check_3652e865cf0c_10 e = .missing ↔ gap check_3652e865cf0c_10 e :=
  gap_iff check_3652e865cf0c_10 e
example : tests check_3652e865cf0c_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第十四条（节选）　县级以上人大财政经济委员会的初步审查意见以及本级人民政府财政部门反馈的处理情况报告，应当印发本级人大代表。
文件送达要求
-/
def check_82d8b8c1f167_14 : Rule := ⟨"县级以上人大财政经济委员会的初步审查意见以及本级人民政府财政部门反馈的处理情况报告，", none, "", none, .deliver, "印发", "本级人大代表"⟩
theorem rule_82d8b8c1f167_14 (e : Evidence) :
    review check_82d8b8c1f167_14 e = .missing ↔ gap check_82d8b8c1f167_14 e :=
  gap_iff check_82d8b8c1f167_14 e
example : tests check_82d8b8c1f167_14 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第二十四条（节选）　预算调整方案报告，应当报告政府举借债务的必要性和合法性，
报告报送要求
-/
def check_82d8b8c1f167_24 : Rule := ⟨"预算调整方案报告，", none, "", none, .report, "报告", "政府举借债务的必要性和合法性"⟩
theorem rule_82d8b8c1f167_24 (e : Evidence) :
    review check_82d8b8c1f167_24 e = .missing ↔ gap check_82d8b8c1f167_24 e :=
  gap_iff check_82d8b8c1f167_24 e
example : tests check_82d8b8c1f167_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第三十九条（节选）　县级以上人民政府每年第三季度应当向本级人大常委会报告上半年预算执行情况。
报告报送要求
-/
def check_82d8b8c1f167_39 : Rule := ⟨"县级以上人民政府每年第三季度", none, "向本级人大常委会", none, .report, "报告", "上半年预算执行情况"⟩
theorem rule_82d8b8c1f167_39 (e : Evidence) :
    review check_82d8b8c1f167_39 e = .missing ↔ gap check_82d8b8c1f167_39 e :=
  gap_iff check_82d8b8c1f167_39 e
example : tests check_82d8b8c1f167_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第四十八条（节选）　在预算执行中，对上级人民政府增加的不属于预算调整范围的专项转移支付，县级以上人民政府应当向本级人大常委会报告有关情况。
报告报送要求
-/
def check_82d8b8c1f167_48 : Rule := ⟨"在预算执行中，对上级人民政府增加的不属于预算调整范围的专项转移支付，县级以上人民政府", none, "向本级人大常委会", none, .report, "报告", "有关情况"⟩
theorem rule_82d8b8c1f167_48 (e : Evidence) :
    review check_82d8b8c1f167_48 e = .missing ↔ gap check_82d8b8c1f167_48 e :=
  gap_iff check_82d8b8c1f167_48 e
example : tests check_82d8b8c1f167_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第五十二条（节选）　对预算执行和其他财政收支的审计工作报告应当向社会公开。
公示公开要求
-/
def check_82d8b8c1f167_52 : Rule := ⟨"对预算执行和其他财政收支的审计工作报告", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_82d8b8c1f167_52 (e : Evidence) :
    review check_82d8b8c1f167_52 e = .missing ↔ gap check_82d8b8c1f167_52 e :=
  gap_iff check_82d8b8c1f167_52 e
example : tests check_82d8b8c1f167_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第七条（节选）　食品小作坊、小经营店和小摊点办理食品生产经营登记证（卡）应当提交申请书和从业人员健康证明；
报告报送要求
-/
def check_7331dedaea1a_7 : Rule := ⟨"食品小作坊、小经营店和小摊点办理食品生产经营登记证（卡）", none, "", none, .report, "提交", "申请书和从业人员健康证明"⟩
theorem rule_7331dedaea1a_7 (e : Evidence) :
    review check_7331dedaea1a_7 e = .missing ↔ gap check_7331dedaea1a_7 e :=
  gap_iff check_7331dedaea1a_7 e
example : tests check_7331dedaea1a_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第八十九条（节选）　约谈和整改情况应当向社会公布。
公示公开要求
-/
def check_480693c61ae8_89 : Rule := ⟨"约谈和整改情况", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_480693c61ae8_89 (e : Evidence) :
    review check_480693c61ae8_89 e = .missing ↔ gap check_480693c61ae8_89 e :=
  gap_iff check_480693c61ae8_89 e
example : tests check_480693c61ae8_89 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
