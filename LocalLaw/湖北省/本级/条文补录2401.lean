import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第十条（节选）　专门委员会应当向省人民代表大会报告年度工作和下一年度工作计划；
报告报送要求
-/
def check_d82efa15a255_10 : Rule := ⟨"专门委员会", none, "向省人民代表大会", none, .report, "报告", "年度工作和下一年度工作计划"⟩
theorem rule_d82efa15a255_10 (e : Evidence) :
    review check_d82efa15a255_10 e = .missing ↔ gap check_d82efa15a255_10 e :=
  gap_iff check_d82efa15a255_10 e
example : tests check_d82efa15a255_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第四十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_52bf21deac90_42 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_52bf21deac90_42 (e : Evidence) :
    review check_52bf21deac90_42 e = .missing ↔ gap check_52bf21deac90_42 e :=
  gap_iff check_52bf21deac90_42 e
example : tests check_52bf21deac90_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第七十七条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_52bf21deac90_77 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_52bf21deac90_77 (e : Evidence) :
    review check_52bf21deac90_77 e = .missing ↔ gap check_52bf21deac90_77 e :=
  gap_iff check_52bf21deac90_77 e
example : tests check_52bf21deac90_77 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第三十条（节选）　有关专门委员会应当在闭会后六个月内提出审议结果的报告，
报告报送要求
-/
def check_84590a6880d3_30 : Rule := ⟨"有关专门委员会", none, "在闭会后六个月内提出审议结果的", none, .report, "报告", ""⟩
theorem rule_84590a6880d3_30 (e : Evidence) :
    review check_84590a6880d3_30 e = .missing ↔ gap check_84590a6880d3_30 e :=
  gap_iff check_84590a6880d3_30 e
example : tests check_84590a6880d3_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第五十五条（节选）　常务委员会决定接受辞职，应当报省人民代表大会备案。
登记备案要求
-/
def check_84590a6880d3_55 : Rule := ⟨"常务委员会决定接受辞职，", none, "报省人民代表大会", none, .register, "备案", ""⟩
theorem rule_84590a6880d3_55 (e : Evidence) :
    review check_84590a6880d3_55 e = .missing ↔ gap check_84590a6880d3_55 e :=
  gap_iff check_84590a6880d3_55 e
example : tests check_84590a6880d3_55 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第五十六条（节选）　罢免由本省选举的全国人民代表大会代表，应当报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_84590a6880d3_56 : Rule := ⟨"罢免由本省选举的全国人民代表大会代表，", none, "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_84590a6880d3_56 (e : Evidence) :
    review check_84590a6880d3_56 e = .missing ↔ gap check_84590a6880d3_56 e :=
  gap_iff check_84590a6880d3_56 e
example : tests check_84590a6880d3_56 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第十九条（节选）　商业银行等金融机构应当公开收费目录及标准，
公示公开要求
-/
def check_fccf89162cd6_19 : Rule := ⟨"商业银行等金融机构", none, "", none, .publish, "公开", "收费目录及标准"⟩
theorem rule_fccf89162cd6_19 (e : Evidence) :
    review check_fccf89162cd6_19 e = .missing ↔ gap check_fccf89162cd6_19 e :=
  gap_iff check_fccf89162cd6_19 e
example : tests check_fccf89162cd6_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第十三条（节选）　资格预审公告、招标公告应当在国家规定的媒体和省综合监督管理机构建立的招标投标公共服务平台上发布。
公示公开要求
-/
def check_f89ec83c9176_13 : Rule := ⟨"资格预审公告、招标公告", none, "在国家规定的媒体和省综合监督管理机构建立的招标投标公共服务平台上", none, .publish, "发布", ""⟩
theorem rule_f89ec83c9176_13 (e : Evidence) :
    review check_f89ec83c9176_13 e = .missing ↔ gap check_f89ec83c9176_13 e :=
  gap_iff check_f89ec83c9176_13 e
example : tests check_f89ec83c9176_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第十三条（节选）　村道建设项目的施工应当报乡（镇）人民政府备案。
登记备案要求
-/
def check_d1ff492bedb4_13 : Rule := ⟨"村道建设项目的施工", none, "报乡（镇）人民政府", none, .register, "备案", ""⟩
theorem rule_d1ff492bedb4_13 (e : Evidence) :
    review check_d1ff492bedb4_13 e = .missing ↔ gap check_d1ff492bedb4_13 e :=
  gap_iff check_d1ff492bedb4_13 e
example : tests check_d1ff492bedb4_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第三十条（节选）　正式代表候选人名单及其基本情况应当在选举日的七日以前公布。
公示公开要求
-/
def check_1baae04b3e56_30 : Rule := ⟨"正式代表候选人名单及其基本情况", none, "在选举日的七日以前", none, .publish, "公布", ""⟩
theorem rule_1baae04b3e56_30 (e : Evidence) :
    review check_1baae04b3e56_30 e = .missing ↔ gap check_1baae04b3e56_30 e :=
  gap_iff check_1baae04b3e56_30 e
example : tests check_1baae04b3e56_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第三十条（节选）　记录应当载明主要的鉴定方法和过程，
登记备案要求
-/
def check_8d9affa2c75a_30 : Rule := ⟨"记录", none, "", none, .register, "载明", "主要的鉴定方法和过程"⟩
theorem rule_8d9affa2c75a_30 (e : Evidence) :
    review check_8d9affa2c75a_30 e = .missing ↔ gap check_8d9affa2c75a_30 e :=
  gap_iff check_8d9affa2c75a_30 e
example : tests check_8d9affa2c75a_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第三十一条（节选）　考试成绩应当向人大常委会报告，
报告报送要求
-/
def check_6d0701d9bc1f_31 : Rule := ⟨"考试成绩", none, "向人大常委会", none, .report, "报告", ""⟩
theorem rule_6d0701d9bc1f_31 (e : Evidence) :
    review check_6d0701d9bc1f_31 e = .missing ↔ gap check_6d0701d9bc1f_31 e :=
  gap_iff check_6d0701d9bc1f_31 e
example : tests check_6d0701d9bc1f_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第六条（节选）　其合同示范文本，应当报市场监督管理部门备案。
登记备案要求
-/
def check_9334f90994ee_6 : Rule := ⟨"其合同示范文本，", none, "报市场监督管理部门", none, .register, "备案", ""⟩
theorem rule_9334f90994ee_6 (e : Evidence) :
    review check_9334f90994ee_6 e = .missing ↔ gap check_9334f90994ee_6 e :=
  gap_iff check_9334f90994ee_6 e
example : tests check_9334f90994ee_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第十一条（节选）　土地利用总体规划的编制机关根据国民经济和社会发展需要，提出对土地利用总体规划进行修改，应当向原批准机关提交修改报告书，
报告报送要求
-/
def check_4631bcea6ac5_11 : Rule := ⟨"土地利用总体规划的编制机关根据国民经济和社会发展需要，提出对土地利用总体规划进行修改，", none, "向原批准机关", none, .report, "提交", "修改报告书"⟩
theorem rule_4631bcea6ac5_11 (e : Evidence) :
    review check_4631bcea6ac5_11 e = .missing ↔ gap check_4631bcea6ac5_11 e :=
  gap_iff check_4631bcea6ac5_11 e
example : tests check_4631bcea6ac5_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第十三条（节选）　评估结果应当向社会公布，
公示公开要求
-/
def check_a4ed74d30762_13 : Rule := ⟨"评估结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_a4ed74d30762_13 (e : Evidence) :
    review check_a4ed74d30762_13 e = .missing ↔ gap check_a4ed74d30762_13 e :=
  gap_iff check_a4ed74d30762_13 e
example : tests check_a4ed74d30762_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第二十条（节选）　生产经营单位应当按照国家规定将本单位重大危险源及相应的安全措施、应急措施报所在地应急管理部门和有关部门备案；
登记备案要求
-/
def check_aada10e7d458_20 : Rule := ⟨"生产经营单位", none, "按照国家规定将本单位重大危险源及相应的安全措施、应急措施报所在地应急管理部门和有关部门", none, .register, "备案", ""⟩
theorem rule_aada10e7d458_20 (e : Evidence) :
    review check_aada10e7d458_20 e = .missing ↔ gap check_aada10e7d458_20 e :=
  gap_iff check_aada10e7d458_20 e
example : tests check_aada10e7d458_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第五十五条（节选）　重点督办工作情况应当向主任会议报告。
报告报送要求
-/
def check_8ce4bcdbcd26_55 : Rule := ⟨"重点督办工作情况", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_8ce4bcdbcd26_55 (e : Evidence) :
    review check_8ce4bcdbcd26_55 e = .missing ↔ gap check_8ce4bcdbcd26_55 e :=
  gap_iff check_8ce4bcdbcd26_55 e
example : tests check_8ce4bcdbcd26_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第三条（节选）　对于自治机关的报告，上级国家机关从收到之日起应当在六十日以内做出答复。
通知告知要求
-/
def check_b8a9cbb76102_3 : Rule := ⟨"对于自治机关的报告，上级国家机关从收到之日起", none, "在六十日以内做出", none, .notify, "答复", ""⟩
theorem rule_b8a9cbb76102_3 (e : Evidence) :
    review check_b8a9cbb76102_3 e = .missing ↔ gap check_b8a9cbb76102_3 e :=
  gap_iff check_b8a9cbb76102_3 e
example : tests check_b8a9cbb76102_3 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第十四条（节选）　各级气象主管机构所属的气象台站应当将暴雨（雪）、大风、雷电、干旱、寒潮、低温连阴雨等灾害性天气情报和预报及时向本级人民政府报告，
报告报送要求
-/
def check_cb57d4479c58_14 : Rule := ⟨"各级气象主管机构所属的气象台站", none, "将暴雨（雪）、大风、雷电、干旱、寒潮、低温连阴雨等灾害性天气情报和预报及时向本级人民政府", none, .report, "报告", ""⟩
theorem rule_cb57d4479c58_14 (e : Evidence) :
    review check_cb57d4479c58_14 e = .missing ↔ gap check_cb57d4479c58_14 e :=
  gap_iff check_cb57d4479c58_14 e
example : tests check_cb57d4479c58_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第十九条（节选）　以上水库调度运用方案应当报省防汛指挥机构备案。
登记备案要求
-/
def check_b04108c9d107_19 : Rule := ⟨"以上水库调度运用方案", none, "报省防汛指挥机构", none, .register, "备案", ""⟩
theorem rule_b04108c9d107_19 (e : Evidence) :
    review check_b04108c9d107_19 e = .missing ↔ gap check_b04108c9d107_19 e :=
  gap_iff check_b04108c9d107_19 e
example : tests check_b04108c9d107_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第十六条（节选）　志愿服务组织招募志愿者，应当公告志愿服务项目、服务内容、志愿者的条件和数量等信息，
公示公开要求
-/
def check_2ea001829bc1_16 : Rule := ⟨"志愿服务组织招募志愿者，", none, "", none, .publish, "公告", "志愿服务项目、服务内容、志愿者的条件和数量等信息"⟩
theorem rule_2ea001829bc1_16 (e : Evidence) :
    review check_2ea001829bc1_16 e = .missing ↔ gap check_2ea001829bc1_16 e :=
  gap_iff check_2ea001829bc1_16 e
example : tests check_2ea001829bc1_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第十四条（节选）　确有必要在其登记的民政部门管辖区域外进行的，还应当按照规定报其开展公开募捐活动所在地的民政部门备案。
登记备案要求
-/
def check_43035e93b678_14 : Rule := ⟨"确有必要在其登记的民政部门管辖区域外进行的，还", none, "按照规定报其开展公开募捐活动所在地的民政部门", none, .register, "备案", ""⟩
theorem rule_43035e93b678_14 (e : Evidence) :
    review check_43035e93b678_14 e = .missing ↔ gap check_43035e93b678_14 e :=
  gap_iff check_43035e93b678_14 e
example : tests check_43035e93b678_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第四十三条（节选）　下级档案主管部门应当向上级档案主管部门报送本行政区域年度档案工作情况。
报告报送要求
-/
def check_068a878dedaa_43 : Rule := ⟨"下级档案主管部门", none, "向上级档案主管部门", none, .report, "报送", "本行政区域年度档案工作情况"⟩
theorem rule_068a878dedaa_43 (e : Evidence) :
    review check_068a878dedaa_43 e = .missing ↔ gap check_068a878dedaa_43 e :=
  gap_iff check_068a878dedaa_43 e
example : tests check_068a878dedaa_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第十四条（节选）　基干民兵和预备役部队人员外出，应当向所在民兵组织、预备役部队报告，
报告报送要求
-/
def check_0a42eeb04ecb_14 : Rule := ⟨"基干民兵和预备役部队人员外出，", none, "向所在民兵组织、预备役部队", none, .report, "报告", ""⟩
theorem rule_0a42eeb04ecb_14 (e : Evidence) :
    review check_0a42eeb04ecb_14 e = .missing ↔ gap check_0a42eeb04ecb_14 e :=
  gap_iff check_0a42eeb04ecb_14 e
example : tests check_0a42eeb04ecb_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第五十九条（节选）　跨行政区域的，还应当通报有关县级以上人民政府。
通知告知要求
-/
def check_11584eabb1f8_59 : Rule := ⟨"跨行政区域的，还", none, "", none, .notify, "通报", "有关县级以上人民政府"⟩
theorem rule_11584eabb1f8_59 (e : Evidence) :
    review check_11584eabb1f8_59 e = .missing ↔ gap check_11584eabb1f8_59 e :=
  gap_iff check_11584eabb1f8_59 e
example : tests check_11584eabb1f8_59 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第二十六条（节选）　任何单位和个人发现没有进行无害化处理的病死畜禽，应当向当地政府报告。
报告报送要求
-/
def check_84aaa05e14de_26 : Rule := ⟨"任何单位和个人发现没有进行无害化处理的病死畜禽，", none, "向当地政府", none, .report, "报告", ""⟩
theorem rule_84aaa05e14de_26 (e : Evidence) :
    review check_84aaa05e14de_26 e = .missing ↔ gap check_84aaa05e14de_26 e :=
  gap_iff check_84aaa05e14de_26 e
example : tests check_84aaa05e14de_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第三十二条（节选）　有休药期规定的兽药用于畜禽时，畜禽养殖者应当向畜禽购买者提供准确、真实的用药记录；
登记备案要求
-/
def check_84aaa05e14de_32 : Rule := ⟨"有休药期规定的兽药用于畜禽时，畜禽养殖者", none, "向畜禽购买者提供准确、真实的用药", none, .register, "记录", ""⟩
theorem rule_84aaa05e14de_32 (e : Evidence) :
    review check_84aaa05e14de_32 e = .missing ↔ gap check_84aaa05e14de_32 e :=
  gap_iff check_84aaa05e14de_32 e
example : tests check_84aaa05e14de_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第三十七条（节选）　县级以上人民政府制定的规范性文件，应当报本级人民代表大会常务委员会和上一级人民政府备案；
登记备案要求
-/
def check_5c25e84629db_37 : Rule := ⟨"县级以上人民政府制定的规范性文件，", none, "报本级人民代表大会常务委员会和上一级人民政府", none, .register, "备案", ""⟩
theorem rule_5c25e84629db_37 (e : Evidence) :
    review check_5c25e84629db_37 e = .missing ↔ gap check_5c25e84629db_37 e :=
  gap_iff check_5c25e84629db_37 e
example : tests check_5c25e84629db_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第三十二条（节选）　岸电设施主要技术参数、位置等信息应当向社会公开。
公示公开要求
-/
def check_5dcb054b2bcb_32 : Rule := ⟨"岸电设施主要技术参数、位置等信息", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_5dcb054b2bcb_32 (e : Evidence) :
    review check_5dcb054b2bcb_32 e = .missing ↔ gap check_5dcb054b2bcb_32 e :=
  gap_iff check_5dcb054b2bcb_32 e
example : tests check_5dcb054b2bcb_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第三十五条（节选）　食品生产加工小作坊生产许可证应当载明食品生产加工小作坊名称、经营者姓名、许可证编号、生产加工地址、生产加工范围等信息。
登记备案要求
-/
def check_73230c315ebb_35 : Rule := ⟨"食品生产加工小作坊生产许可证", none, "", none, .register, "载明", "食品生产加工小作坊名称、经营者姓名、许可证编号、生产加工地址、生产加工范围等信息"⟩
theorem rule_73230c315ebb_35 (e : Evidence) :
    review check_73230c315ebb_35 e = .missing ↔ gap check_73230c315ebb_35 e :=
  gap_iff check_73230c315ebb_35 e
example : tests check_73230c315ebb_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第四十二条（节选）　小餐饮经营许可证应当载明小餐饮服务单位名称、经营者姓名、许可证编号、经营地址、经营范围等信息。
登记备案要求
-/
def check_73230c315ebb_42 : Rule := ⟨"小餐饮经营许可证", none, "", none, .register, "载明", "小餐饮服务单位名称、经营者姓名、许可证编号、经营地址、经营范围等信息"⟩
theorem rule_73230c315ebb_42 (e : Evidence) :
    review check_73230c315ebb_42 e = .missing ↔ gap check_73230c315ebb_42 e :=
  gap_iff check_73230c315ebb_42 e
example : tests check_73230c315ebb_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
