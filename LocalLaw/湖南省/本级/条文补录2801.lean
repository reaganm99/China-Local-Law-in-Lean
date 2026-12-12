import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第六条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处应当组织开展水上交通安全法律、法规以及水上交通安全知识的宣传和教育，
组织开展职责核对
-/
def check_2916068213cd_6 : Rule := ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处", .combined, "组织开展", "水上交通安全法律、法规以及水上交通安全知识的宣传和教育"⟩
theorem rule_2916068213cd_6 (e : Evidence) :
    review check_2916068213cd_6 e = .met ↔ fulfilled check_2916068213cd_6 e :=
  met_iff check_2916068213cd_6 e
example : tests check_2916068213cd_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第十四条（节选）　县级以上人民政府应当支持乡村政务平台建设与政务公开，
支持职责核对
-/
def check_6454d1955f5a_14 : Rule := ⟨"县级以上人民政府", .assistance, "支持", "乡村政务平台建设与政务公开"⟩
theorem rule_6454d1955f5a_14 (e : Evidence) :
    review check_6454d1955f5a_14 e = .met ↔ fulfilled check_6454d1955f5a_14 e :=
  met_iff check_6454d1955f5a_14 e
example : tests check_6454d1955f5a_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第九条（节选）　乡镇人民代表大会举行会议审查预算草案前，主席团应当组织本级人民代表大会代表听取选民和社会各界的意见。
组织职责核对
-/
def check_42ec4a660a56_9 : Rule := ⟨"乡镇人民代表大会举行会议审查预算草案前，主席团", .coordination, "组织", "本级人民代表大会代表听取选民和社会各界的意见"⟩
theorem rule_42ec4a660a56_9 (e : Evidence) :
    review check_42ec4a660a56_9 e = .met ↔ fulfilled check_42ec4a660a56_9 e :=
  met_iff check_42ec4a660a56_9 e
example : tests check_42ec4a660a56_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第二十三条（节选）　由乡镇人民代表大会会议选举、补选的本级国家机关领导人员和通过的代表资格审查委员会组成人员，主席团应当组织其在当次会议上进行宪法宣誓。
组织职责核对
-/
def check_42ec4a660a56_23 : Rule := ⟨"由乡镇人民代表大会会议选举、补选的本级国家机关领导人员和通过的代表资格审查委员会组成人员，主席团", .coordination, "组织", "其在当次会议上进行宪法宣誓"⟩
theorem rule_42ec4a660a56_23 (e : Evidence) :
    review check_42ec4a660a56_23 e = .met ↔ fulfilled check_42ec4a660a56_23 e :=
  met_iff check_42ec4a660a56_23 e
example : tests check_42ec4a660a56_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第十八条（节选）　有关单位和人员应当配合质安监管机构依法实施监督检查。
配合职责核对
-/
def check_402b560b7c07_18 : Rule := ⟨"有关单位和人员", .assistance, "配合", "质安监管机构依法实施监督检查"⟩
theorem rule_402b560b7c07_18 (e : Evidence) :
    review check_402b560b7c07_18 e = .met ↔ fulfilled check_402b560b7c07_18 e :=
  met_iff check_402b560b7c07_18 e
example : tests check_402b560b7c07_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第十一条（节选）　省人大常委会讨论、决定重大事项，应当加强调查研究，
加强工作力度核对
-/
def check_89b11d5aa2ba_11 : Rule := ⟨"省人大常委会讨论、决定重大事项，", .strengthen, "加强", "调查研究"⟩
theorem rule_89b11d5aa2ba_11 (e : Evidence) :
    review check_89b11d5aa2ba_11 e = .met ↔ fulfilled check_89b11d5aa2ba_11 e :=
  met_iff check_89b11d5aa2ba_11 e
example : tests check_89b11d5aa2ba_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第九条（节选）　秸秆资源丰富的地区，当地人民政府及其有关部门应当加强对秸秆综合利用的指导，
加强工作力度核对
-/
def check_3c4cde2b26c8_9 : Rule := ⟨"秸秆资源丰富的地区，当地人民政府及其有关部门", .strengthen, "加强", "对秸秆综合利用的指导"⟩
theorem rule_3c4cde2b26c8_9 (e : Evidence) :
    review check_3c4cde2b26c8_9 e = .met ↔ fulfilled check_3c4cde2b26c8_9 e :=
  met_iff check_3c4cde2b26c8_9 e
example : tests check_3c4cde2b26c8_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第二十九条（节选）　新闻媒体应当加强慈善事业宣传，
加强工作力度核对
-/
def check_34028403cd11_29 : Rule := ⟨"新闻媒体", .strengthen, "加强", "慈善事业宣传"⟩
theorem rule_34028403cd11_29 (e : Evidence) :
    review check_34028403cd11_29 e = .met ↔ fulfilled check_34028403cd11_29 e :=
  met_iff check_34028403cd11_29 e
example : tests check_34028403cd11_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文节选
第十一条（节选）　人大街道工委应当加强自身建设，
加强工作力度核对
-/
def check_40e638a27259_11 : Rule := ⟨"人大街道工委", .strengthen, "加强", "自身建设"⟩
theorem rule_40e638a27259_11 (e : Evidence) :
    review check_40e638a27259_11 e = .met ↔ fulfilled check_40e638a27259_11 e :=
  met_iff check_40e638a27259_11 e
example : tests check_40e638a27259_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第十三条（节选）　县级以上人民政府应当督促所属土地管理部门依法履行土地监察职责，
督促职责核对
-/
def check_5139f0d95453_13 : Rule := ⟨"县级以上人民政府", .procedure, "督促", "所属土地管理部门依法履行土地监察职责"⟩
theorem rule_5139f0d95453_13 (e : Evidence) :
    review check_5139f0d95453_13 e = .met ↔ fulfilled check_5139f0d95453_13 e :=
  met_iff check_5139f0d95453_13 e
example : tests check_5139f0d95453_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第九条（节选）　专门委员会和常务委员会工作机构进行立法调研，应当邀请有关的省人民代表大会代表参加。
邀请职责核对
-/
def check_fc8a9b27dd84_9 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", .procedure, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_fc8a9b27dd84_9 (e : Evidence) :
    review check_fc8a9b27dd84_9 e = .met ↔ fulfilled check_fc8a9b27dd84_9 e :=
  met_iff check_fc8a9b27dd84_9 e
example : tests check_fc8a9b27dd84_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第二十二条（节选）　常务委员会审议地方性法规案时，提案人应当派人到会听取审议意见，
派员职责核对
-/
def check_fc8a9b27dd84_22 : Rule := ⟨"常务委员会审议地方性法规案时，提案人", .delegation, "派人", "到会听取审议意见"⟩
theorem rule_fc8a9b27dd84_22 (e : Evidence) :
    review check_fc8a9b27dd84_22 e = .met ↔ fulfilled check_fc8a9b27dd84_22 e :=
  met_iff check_fc8a9b27dd84_22 e
example : tests check_fc8a9b27dd84_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当协助上级人民政府地质环境主管部门做好本辖区内的地质环境保护工作；
协助职责核对
-/
def check_d18d4c4b1a83_7 : Rule := ⟨"乡（镇）人民政府、街道办事处", .assistance, "协助", "上级人民政府地质环境主管部门做好本辖区内的地质环境保护工作"⟩
theorem rule_d18d4c4b1a83_7 (e : Evidence) :
    review check_d18d4c4b1a83_7 e = .met ↔ fulfilled check_d18d4c4b1a83_7 e :=
  met_iff check_d18d4c4b1a83_7 e
example : tests check_d18d4c4b1a83_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第七条（节选）　县级以上人民政府及其负有土壤污染防治监督管理职责的部门，应当加强发展规划和建设项目布局论证，
加强工作力度核对
-/
def check_08778ddacb4f_7 : Rule := ⟨"县级以上人民政府及其负有土壤污染防治监督管理职责的部门，", .strengthen, "加强", "发展规划和建设项目布局论证"⟩
theorem rule_08778ddacb4f_7 (e : Evidence) :
    review check_08778ddacb4f_7 e = .met ↔ fulfilled check_08778ddacb4f_7 e :=
  met_iff check_08778ddacb4f_7 e
example : tests check_08778ddacb4f_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第十二条（节选）　已经建成的，应当督促责任人采用新技术、新工艺，
督促职责核对
-/
def check_08778ddacb4f_12 : Rule := ⟨"已经建成的，", .procedure, "督促", "责任人采用新技术、新工艺"⟩
theorem rule_08778ddacb4f_12 (e : Evidence) :
    review check_08778ddacb4f_12 e = .met ↔ fulfilled check_08778ddacb4f_12 e :=
  met_iff check_08778ddacb4f_12 e
example : tests check_08778ddacb4f_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第三条（节选）　企业、事业单位、机关应当支持工会依法开展工作。
支持职责核对
-/
def check_5b42be4ab311_3 : Rule := ⟨"企业、事业单位、机关", .assistance, "支持", "工会依法开展工作"⟩
theorem rule_5b42be4ab311_3 (e : Evidence) :
    review check_5b42be4ab311_3 e = .met ↔ fulfilled check_5b42be4ab311_3 e :=
  met_iff check_5b42be4ab311_3 e
example : tests check_5b42be4ab311_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第六条（节选）　省、辖有自治县的市的人民政府（以下简称上级人民政府）在制订国民经济和社会发展中长期规划时，应当听取民族自治地方和民族工作部门的意见，
听取职责核对
-/
def check_643b93908dd5_6 : Rule := ⟨"省、辖有自治县的市的人民政府（以下简称上级人民政府）在制订国民经济和社会发展中长期规划时，", .procedure, "听取", "民族自治地方和民族工作部门的意见"⟩
theorem rule_643b93908dd5_6 (e : Evidence) :
    review check_643b93908dd5_6 e = .met ↔ fulfilled check_643b93908dd5_6 e :=
  met_iff check_643b93908dd5_6 e
example : tests check_643b93908dd5_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第十四条（节选）　省通信管理部门应当协调电信业务经营者做好公益性法治宣传教育工作。
协调职责核对
-/
def check_2eaf0377d442_14 : Rule := ⟨"省通信管理部门", .coordination, "协调", "电信业务经营者做好公益性法治宣传教育工作"⟩
theorem rule_2eaf0377d442_14 (e : Evidence) :
    review check_2eaf0377d442_14 e = .met ↔ fulfilled check_2eaf0377d442_14 e :=
  met_iff check_2eaf0377d442_14 e
example : tests check_2eaf0377d442_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第十六条（节选）　文化和旅游、新闻出版、广播电视、电影、网信等部门应当推动法治文化与中华优秀传统文化、红色文化融合发展。
推动职责核对
-/
def check_2eaf0377d442_16 : Rule := ⟨"文化和旅游、新闻出版、广播电视、电影、网信等部门", .promotion, "推动", "法治文化与中华优秀传统文化、红色文化融合发展"⟩
theorem rule_2eaf0377d442_16 (e : Evidence) :
    review check_2eaf0377d442_16 e = .met ↔ fulfilled check_2eaf0377d442_16 e :=
  met_iff check_2eaf0377d442_16 e
example : tests check_2eaf0377d442_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第十四条（节选）　各级妇联应当加强对家庭教育指导服务中心、站点建立、运行、发展等工作的指导，
加强工作力度核对
-/
def check_1a7c0d9fe3ff_14 : Rule := ⟨"各级妇联", .strengthen, "加强", "对家庭教育指导服务中心、站点建立、运行、发展等工作的指导"⟩
theorem rule_1a7c0d9fe3ff_14 (e : Evidence) :
    review check_1a7c0d9fe3ff_14 e = .met ↔ fulfilled check_1a7c0d9fe3ff_14 e :=
  met_iff check_1a7c0d9fe3ff_14 e
example : tests check_1a7c0d9fe3ff_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第九条（节选）　县级人民政府水行政主管部门编制小型农田水利规划，应当听取相关乡镇人民政府、村民委员会、村民小组和村民的意见。
听取职责核对
-/
def check_1dfa1eef3b32_9 : Rule := ⟨"县级人民政府水行政主管部门编制小型农田水利规划，", .procedure, "听取", "相关乡镇人民政府、村民委员会、村民小组和村民的意见"⟩
theorem rule_1dfa1eef3b32_9 (e : Evidence) :
    review check_1dfa1eef3b32_9 e = .met ↔ fulfilled check_1dfa1eef3b32_9 e :=
  met_iff check_1dfa1eef3b32_9 e
example : tests check_1dfa1eef3b32_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省政府投资建设工程造价管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c82301900679b9256bc6
原文节选
第二条（节选）　县级以上人民政府应当加强对本行政区域内政府投资建设工程造价管理工作的领导；
加强工作力度核对
-/
def check_e135cb7ebf43_2 : Rule := ⟨"县级以上人民政府", .strengthen, "加强", "对本行政区域内政府投资建设工程造价管理工作的领导"⟩
theorem rule_e135cb7ebf43_2 (e : Evidence) :
    review check_e135cb7ebf43_2 e = .met ↔ fulfilled check_e135cb7ebf43_2 e :=
  met_iff check_e135cb7ebf43_2 e
example : tests check_e135cb7ebf43_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第十三条（节选）　县级以上人民政府应当鼓励教师、医务人员、科技人员到民族乡和少数民族人口较多的乡、镇工作；
鼓励职责核对
-/
def check_1f3a8252a692_13 : Rule := ⟨"县级以上人民政府", .promotion, "鼓励", "教师、医务人员、科技人员到民族乡和少数民族人口较多的乡、镇工作"⟩
theorem rule_1f3a8252a692_13 (e : Evidence) :
    review check_1f3a8252a692_13 e = .met ↔ fulfilled check_1f3a8252a692_13 e :=
  met_iff check_1f3a8252a692_13 e
example : tests check_1f3a8252a692_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
原文节选
第十一条（节选）　省人民政府及其有关部门应当统筹规划全省数字产业化发展，
统筹职责核对
-/
def check_c2d46740049a_11 : Rule := ⟨"省人民政府及其有关部门", .coordination, "统筹", "规划全省数字产业化发展"⟩
theorem rule_c2d46740049a_11 (e : Evidence) :
    review check_c2d46740049a_11 e = .met ↔ fulfilled check_c2d46740049a_11 e :=
  met_iff check_c2d46740049a_11 e
example : tests check_c2d46740049a_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
原文节选
第十六条（节选）　县级以上人民政府及其有关部门应当鼓励企业平台化发展、平台企业化运作；
鼓励职责核对
-/
def check_c2d46740049a_16 : Rule := ⟨"县级以上人民政府及其有关部门", .promotion, "鼓励", "企业平台化发展、平台企业化运作"⟩
theorem rule_c2d46740049a_16 (e : Evidence) :
    review check_c2d46740049a_16 e = .met ↔ fulfilled check_c2d46740049a_16 e :=
  met_iff check_c2d46740049a_16 e
example : tests check_c2d46740049a_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省植物园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939ff72e1863
原文节选
第六条（节选）　县级人民政府收到相关材料后，应当组织有关部门和专家学者进行论证，
组织职责核对
-/
def check_40bd4deff2af_6 : Rule := ⟨"县级人民政府收到相关材料后，", .coordination, "组织", "有关部门和专家学者进行论证"⟩
theorem rule_40bd4deff2af_6 (e : Evidence) :
    review check_40bd4deff2af_6 e = .met ↔ fulfilled check_40bd4deff2af_6 e :=
  met_iff check_40bd4deff2af_6 e
example : tests check_40bd4deff2af_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第十九条（节选）　市、区人民政府应当加强武陵源世界自然遗产保护范围内溶洞资源的保护。
加强工作力度核对
-/
def check_74947b0dd3d5_19 : Rule := ⟨"市、区人民政府", .strengthen, "加强", "武陵源世界自然遗产保护范围内溶洞资源的保护"⟩
theorem rule_74947b0dd3d5_19 (e : Evidence) :
    review check_74947b0dd3d5_19 e = .met ↔ fulfilled check_74947b0dd3d5_19 e :=
  met_iff check_74947b0dd3d5_19 e
example : tests check_74947b0dd3d5_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第四条（节选）　省人民政府和辖有民族自治地方的市人民政府，应当组织所属有关部门和民族自治地方以外的地区带项目、技术、资金到民族自治地方进行对口支援，
组织职责核对
-/
def check_704c6151e89b_4 : Rule := ⟨"省人民政府和辖有民族自治地方的市人民政府，", .coordination, "组织", "所属有关部门和民族自治地方以外的地区带项目、技术、资金到民族自治地方进行对口支援"⟩
theorem rule_704c6151e89b_4 (e : Evidence) :
    review check_704c6151e89b_4 e = .met ↔ fulfilled check_704c6151e89b_4 e :=
  met_iff check_704c6151e89b_4 e
example : tests check_704c6151e89b_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第七条（节选）　编制水能资源开发利用规划，应当征求有关单位、专家和公众的意见，
征求职责核对
-/
def check_f565fc4ebdf5_7 : Rule := ⟨"编制水能资源开发利用规划，", .procedure, "征求", "有关单位、专家和公众的意见"⟩
theorem rule_f565fc4ebdf5_7 (e : Evidence) :
    review check_f565fc4ebdf5_7 e = .met ↔ fulfilled check_f565fc4ebdf5_7 e :=
  met_iff check_f565fc4ebdf5_7 e
example : tests check_f565fc4ebdf5_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第十四条（节选）　河道采砂规划批准后，县级人民政府应当组织水行政、自然资源、交通运输、生态环境、农业农村等主管部门按照有关规定，
组织职责核对
-/
def check_21f949f58c39_14 : Rule := ⟨"河道采砂规划批准后，县级人民政府", .coordination, "组织", "水行政、自然资源、交通运输、生态环境、农业农村等主管部门按照有关规定"⟩
theorem rule_21f949f58c39_14 (e : Evidence) :
    review check_21f949f58c39_14 e = .met ↔ fulfilled check_21f949f58c39_14 e :=
  met_iff check_21f949f58c39_14 e
example : tests check_21f949f58c39_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第三十四条（节选）　县级人民政府水行政、自然资源、农业农村、交通运输、林业和生态环境等主管部门应当组织进行现场查验。
组织职责核对
-/
def check_21f949f58c39_34 : Rule := ⟨"县级人民政府水行政、自然资源、农业农村、交通运输、林业和生态环境等主管部门", .coordination, "组织", "进行现场查验"⟩
theorem rule_21f949f58c39_34 (e : Evidence) :
    review check_21f949f58c39_34 e = .met ↔ fulfilled check_21f949f58c39_34 e :=
  met_iff check_21f949f58c39_34 e
example : tests check_21f949f58c39_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第二十二条（节选）　使用财政资金的测绘地理信息项目和涉及测绘地理信息的其他使用财政资金的项目，有关部门在批准立项、安排预算前应当征求本级人民政府自然资源主管部门的意见；
征求职责核对
-/
def check_9f50402cc913_22 : Rule := ⟨"使用财政资金的测绘地理信息项目和涉及测绘地理信息的其他使用财政资金的项目，有关部门在批准立项、安排预算前", .procedure, "征求", "本级人民政府自然资源主管部门的意见"⟩
theorem rule_9f50402cc913_22 (e : Evidence) :
    review check_9f50402cc913_22 e = .met ↔ fulfilled check_9f50402cc913_22 e :=
  met_iff check_9f50402cc913_22 e
example : tests check_9f50402cc913_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第五条（节选）　大众传播媒介应当加强保护消费者合法权益的宣传，
加强工作力度核对
-/
def check_9719d3949c56_5 : Rule := ⟨"大众传播媒介", .strengthen, "加强", "保护消费者合法权益的宣传"⟩
theorem rule_9719d3949c56_5 (e : Evidence) :
    review check_9719d3949c56_5 e = .met ↔ fulfilled check_9719d3949c56_5 e :=
  met_iff check_9719d3949c56_5 e
example : tests check_9719d3949c56_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第四十八条（节选）　各级国家机关制定有关消费者权益的地方性法规、规章、标准和政策，应当听取消费者和消费者权益保护委员会等组织的意见。
听取职责核对
-/
def check_9719d3949c56_48 : Rule := ⟨"各级国家机关制定有关消费者权益的地方性法规、规章、标准和政策，", .procedure, "听取", "消费者和消费者权益保护委员会等组织的意见"⟩
theorem rule_9719d3949c56_48 (e : Evidence) :
    review check_9719d3949c56_48 e = .met ↔ fulfilled check_9719d3949c56_48 e :=
  met_iff check_9719d3949c56_48 e
example : tests check_9719d3949c56_48 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第三十二条（节选）　被检查者应当配合检查，
配合职责核对
-/
def check_42e9a6b7bb1e_32 : Rule := ⟨"被检查者", .assistance, "配合", "检查"⟩
theorem rule_42e9a6b7bb1e_32 (e : Evidence) :
    review check_42e9a6b7bb1e_32 e = .met ↔ fulfilled check_42e9a6b7bb1e_32 e :=
  met_iff check_42e9a6b7bb1e_32 e
example : tests check_42e9a6b7bb1e_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第三条（节选）　依法成立的屠宰行业协会应当加强行业自律，
加强工作力度核对
-/
def check_05bbd60d7081_3 : Rule := ⟨"依法成立的屠宰行业协会", .strengthen, "加强", "行业自律"⟩
theorem rule_05bbd60d7081_3 (e : Evidence) :
    review check_05bbd60d7081_3 e = .met ↔ fulfilled check_05bbd60d7081_3 e :=
  met_iff check_05bbd60d7081_3 e
example : tests check_05bbd60d7081_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第十五条（节选）　司法行政部门应当会同行业主管部门、行业协会和有关单位制定调解员选拔、考核、奖惩制度，
会同职责核对
-/
def check_5972eb4140d5_15 : Rule := ⟨"司法行政部门", .coordination, "会同", "行业主管部门、行业协会和有关单位制定调解员选拔、考核、奖惩制度"⟩
theorem rule_5972eb4140d5_15 (e : Evidence) :
    review check_5972eb4140d5_15 e = .met ↔ fulfilled check_5972eb4140d5_15 e :=
  met_iff check_5972eb4140d5_15 e
example : tests check_5972eb4140d5_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省社区治理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8346aab170f
原文节选
第六条（节选）　社区应当加强精神文明建设，
加强工作力度核对
-/
def check_e4aae208fec7_6 : Rule := ⟨"社区", .strengthen, "加强", "精神文明建设"⟩
theorem rule_e4aae208fec7_6 (e : Evidence) :
    review check_e4aae208fec7_6 e = .met ↔ fulfilled check_e4aae208fec7_6 e :=
  met_iff check_e4aae208fec7_6 e
example : tests check_e4aae208fec7_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第十四条（节选）　科学技术工作者的合法权益受到侵犯时，科协应当协助当事人要求有关部门依法处理。
协助职责核对
-/
def check_fd3023166bb4_14 : Rule := ⟨"科学技术工作者的合法权益受到侵犯时，科协", .assistance, "协助", "当事人要求有关部门依法处理"⟩
theorem rule_fd3023166bb4_14 (e : Evidence) :
    review check_fd3023166bb4_14 e = .met ↔ fulfilled check_fd3023166bb4_14 e :=
  met_iff check_fd3023166bb4_14 e
example : tests check_fd3023166bb4_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第五条（节选）　科学技术奖励应当加大产业贡献类项目的比例，
加强工作力度核对
-/
def check_93489db5f353_5 : Rule := ⟨"科学技术奖励", .strengthen, "加大", "产业贡献类项目的比例"⟩
theorem rule_93489db5f353_5 (e : Evidence) :
    review check_93489db5f353_5 e = .met ↔ fulfilled check_93489db5f353_5 e :=
  met_iff check_93489db5f353_5 e
example : tests check_93489db5f353_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第二十条（节选）　县级以上人民政府应当加强以企业为主体、以市场为导向、企业同高等学校、科学技术研究开发机构紧密合作的技术创新体系建设，
加强工作力度核对
-/
def check_93489db5f353_20 : Rule := ⟨"县级以上人民政府", .strengthen, "加强", "以企业为主体、以市场为导向、企业同高等学校、科学技术研究开发机构紧密合作的技术创新体系建设"⟩
theorem rule_93489db5f353_20 (e : Evidence) :
    review check_93489db5f353_20 e = .met ↔ fulfilled check_93489db5f353_20 e :=
  met_iff check_93489db5f353_20 e
example : tests check_93489db5f353_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第二十七条（节选）　县级以上文化和旅游、文物、档案等部门和社科研究、高校等机构，应当组织开展红色资源理论研究，
组织开展职责核对
-/
def check_01b09441d620_27 : Rule := ⟨"县级以上文化和旅游、文物、档案等部门和社科研究、高校等机构，", .combined, "组织开展", "红色资源理论研究"⟩
theorem rule_01b09441d620_27 (e : Evidence) :
    review check_01b09441d620_27 e = .met ↔ fulfilled check_01b09441d620_27 e :=
  met_iff check_01b09441d620_27 e
example : tests check_01b09441d620_27 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第三十六条（节选）　红色资源管理部门应当加强指导和监督。
加强工作力度核对
-/
def check_01b09441d620_36 : Rule := ⟨"红色资源管理部门", .strengthen, "加强", "指导和监督"⟩
theorem rule_01b09441d620_36 (e : Evidence) :
    review check_01b09441d620_36 e = .met ↔ fulfilled check_01b09441d620_36 e :=
  met_iff check_01b09441d620_36 e
example : tests check_01b09441d620_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第二十五条（节选）　县级以上人民政府教育行政部门应当鼓励普通中小学校，
鼓励职责核对
-/
def check_387dd6040a52_25 : Rule := ⟨"县级以上人民政府教育行政部门", .promotion, "鼓励", "普通中小学校"⟩
theorem rule_387dd6040a52_25 (e : Evidence) :
    review check_387dd6040a52_25 e = .met ↔ fulfilled check_387dd6040a52_25 e :=
  met_iff check_387dd6040a52_25 e
example : tests check_387dd6040a52_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第十二条（节选）　凡涉及农民负担的行政事业性收费，省发展和改革、省财政行政管理部门必须会同省农民负担监督管理部门共同审核。
会同职责核对
-/
def check_0e36a742b807_12 : Rule := ⟨"凡涉及农民负担的行政事业性收费，省发展和改革、省财政行政管理部门", .coordination, "会同", "省农民负担监督管理部门共同审核"⟩
theorem rule_0e36a742b807_12 (e : Evidence) :
    review check_0e36a742b807_12 e = .met ↔ fulfilled check_0e36a742b807_12 e :=
  met_iff check_0e36a742b807_12 e
example : tests check_0e36a742b807_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第三条（节选）　上级人民政府财政部门应当加强对下级人民政府财政部门监督工作的指导。
加强工作力度核对
-/
def check_08176057a61a_3 : Rule := ⟨"上级人民政府财政部门", .strengthen, "加强", "对下级人民政府财政部门监督工作的指导"⟩
theorem rule_08176057a61a_3 (e : Evidence) :
    review check_08176057a61a_3 e = .met ↔ fulfilled check_08176057a61a_3 e :=
  met_iff check_08176057a61a_3 e
example : tests check_08176057a61a_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第三十四条（节选）　省、设区的市（自治州）、有条件的县（市、区）人民政府应当加大对通用航空产业的财政扶持力度，
加强工作力度核对
-/
def check_32d2c9be3bea_34 : Rule := ⟨"省、设区的市（自治州）、有条件的县（市、区）人民政府", .strengthen, "加大", "对通用航空产业的财政扶持力度"⟩
theorem rule_32d2c9be3bea_34 (e : Evidence) :
    review check_32d2c9be3bea_34 e = .met ↔ fulfilled check_32d2c9be3bea_34 e :=
  met_iff check_32d2c9be3bea_34 e
example : tests check_32d2c9be3bea_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第十一条（节选）　对在绿心内已经设立的采矿权，省人民政府自然资源主管部门应当组织有关部门依法清理并处置。
组织职责核对
-/
def check_a82c2c0dc2e1_11 : Rule := ⟨"对在绿心内已经设立的采矿权，省人民政府自然资源主管部门", .coordination, "组织", "有关部门依法清理并处置"⟩
theorem rule_a82c2c0dc2e1_11 (e : Evidence) :
    review check_a82c2c0dc2e1_11 e = .met ↔ fulfilled check_a82c2c0dc2e1_11 e :=
  met_iff check_a82c2c0dc2e1_11 e
example : tests check_a82c2c0dc2e1_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第十五条（节选）　涉及绿心的各级人民政府应当加大绿心公共基础设施的建设力度，
加强工作力度核对
-/
def check_a82c2c0dc2e1_15 : Rule := ⟨"涉及绿心的各级人民政府", .strengthen, "加大", "绿心公共基础设施的建设力度"⟩
theorem rule_a82c2c0dc2e1_15 (e : Evidence) :
    review check_a82c2c0dc2e1_15 e = .met ↔ fulfilled check_a82c2c0dc2e1_15 e :=
  met_iff check_a82c2c0dc2e1_15 e
example : tests check_a82c2c0dc2e1_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第三十三条（节选）　有关部门、单位和个人应当配合县级以上人民政府财政、审计、发展和改革、市场监督管理等部门的监督检查，
配合职责核对
-/
def check_a3755dbfc8d0_33 : Rule := ⟨"有关部门、单位和个人", .assistance, "配合", "县级以上人民政府财政、审计、发展和改革、市场监督管理等部门的监督检查"⟩
theorem rule_a3755dbfc8d0_33 (e : Evidence) :
    review check_a3755dbfc8d0_33 e = .met ↔ fulfilled check_a3755dbfc8d0_33 e :=
  met_iff check_a3755dbfc8d0_33 e
example : tests check_a3755dbfc8d0_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第二十三条（节选）　湘潭市、韶山市人民政府及其有关部门，应当加强韶山风景名胜区内供水、供电、污水和垃圾处理等市政公用设施的建设与管理，
加强工作力度核对
-/
def check_0810c7e216df_23 : Rule := ⟨"湘潭市、韶山市人民政府及其有关部门，", .strengthen, "加强", "韶山风景名胜区内供水、供电、污水和垃圾处理等市政公用设施的建设与管理"⟩
theorem rule_0810c7e216df_23 (e : Evidence) :
    review check_0810c7e216df_23 e = .met ↔ fulfilled check_0810c7e216df_23 e :=
  met_iff check_0810c7e216df_23 e
example : tests check_0810c7e216df_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第十七条（节选）　风景名胜区总体规划的规划期届满前二年，组织编制机关应当组织专家对规划进行评估，
组织职责核对
-/
def check_5c502569772d_17 : Rule := ⟨"风景名胜区总体规划的规划期届满前二年，组织编制机关", .coordination, "组织", "专家对规划进行评估"⟩
theorem rule_5c502569772d_17 (e : Evidence) :
    review check_5c502569772d_17 e = .met ↔ fulfilled check_5c502569772d_17 e :=
  met_iff check_5c502569772d_17 e
example : tests check_5c502569772d_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第三十七条（节选）　高速公路服务区经营者应当督促高速公路服务区经营商户规范经营，
督促职责核对
-/
def check_d85874de50f2_37 : Rule := ⟨"高速公路服务区经营者", .procedure, "督促", "高速公路服务区经营商户规范经营"⟩
theorem rule_d85874de50f2_37 (e : Evidence) :
    review check_d85874de50f2_37 e = .met ↔ fulfilled check_d85874de50f2_37 e :=
  met_iff check_d85874de50f2_37 e
example : tests check_d85874de50f2_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
