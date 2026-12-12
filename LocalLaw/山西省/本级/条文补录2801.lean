import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第四十条（节选）　县级以上人民政府应当推动符合条件的农业转移人口在社会保险、住房保障、随迁子女义务教育等方面与迁入地户籍人口享有同等权利，
推动职责核对
-/
def check_49e682f66b74_40 : Rule := ⟨"县级以上人民政府", .promotion, "推动", "符合条件的农业转移人口在社会保险、住房保障、随迁子女义务教育等方面与迁入地户籍人口享有同等权利"⟩
theorem rule_49e682f66b74_40 (e : Evidence) :
    review check_49e682f66b74_40 e = .met ↔ fulfilled check_49e682f66b74_40 e :=
  met_iff check_49e682f66b74_40 e
example : tests check_49e682f66b74_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第二十三条（节选）　乡镇人民代表大会举行投票选举前，主席团应当组织主席、副主席，
组织职责核对
-/
def check_adb3eff7335a_23 : Rule := ⟨"乡镇人民代表大会举行投票选举前，主席团", .coordination, "组织", "主席、副主席"⟩
theorem rule_adb3eff7335a_23 (e : Evidence) :
    review check_adb3eff7335a_23 e = .met ↔ fulfilled check_adb3eff7335a_23 e :=
  met_iff check_adb3eff7335a_23 e
example : tests check_adb3eff7335a_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第四十八条（节选）　代表应当参加乡镇人民代表大会主席团组织的学习，
参加职责核对
-/
def check_adb3eff7335a_48 : Rule := ⟨"代表", .procedure, "参加", "乡镇人民代表大会主席团组织的学习"⟩
theorem rule_adb3eff7335a_48 (e : Evidence) :
    review check_adb3eff7335a_48 e = .met ↔ fulfilled check_adb3eff7335a_48 e :=
  met_iff check_adb3eff7335a_48 e
example : tests check_adb3eff7335a_48 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第七条（节选）　广播、电视、报刊、互联网等媒体应当加强五台山文化景观保护的公益宣传，
加强工作力度核对
-/
def check_92055c2e7f47_7 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .strengthen, "加强", "五台山文化景观保护的公益宣传"⟩
theorem rule_92055c2e7f47_7 (e : Evidence) :
    review check_92055c2e7f47_7 e = .met ↔ fulfilled check_92055c2e7f47_7 e :=
  met_iff check_92055c2e7f47_7 e
example : tests check_92055c2e7f47_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第七条（节选）　人才中介服务机构的设置，应当统筹规划、合理布局，
统筹职责核对
-/
def check_e0cc60f4ad96_7 : Rule := ⟨"人才中介服务机构的设置，", .coordination, "统筹", "规划、合理布局"⟩
theorem rule_e0cc60f4ad96_7 (e : Evidence) :
    review check_e0cc60f4ad96_7 e = .met ↔ fulfilled check_e0cc60f4ad96_7 e :=
  met_iff check_e0cc60f4ad96_7 e
example : tests check_e0cc60f4ad96_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第三十二条（节选）　被约见的有关国家机关负责人应当听取常务委员会组成人员的建议、批评和意见。
听取职责核对
-/
def check_091aa65d4696_32 : Rule := ⟨"被约见的有关国家机关负责人", .procedure, "听取", "常务委员会组成人员的建议、批评和意见"⟩
theorem rule_091aa65d4696_32 (e : Evidence) :
    review check_091aa65d4696_32 e = .met ↔ fulfilled check_091aa65d4696_32 e :=
  met_iff check_091aa65d4696_32 e
example : tests check_091aa65d4696_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第三十三条（节选）　省人民代表大会财政经济委员会进行初步审查时，应当邀请有关专门委员会、常务委员会有关工作机构和有关方面的代表列席会议并发表意见，
邀请职责核对
-/
def check_0e2a86c0d302_33 : Rule := ⟨"省人民代表大会财政经济委员会进行初步审查时，", .procedure, "邀请", "有关专门委员会、常务委员会有关工作机构和有关方面的代表列席会议并发表意见"⟩
theorem rule_0e2a86c0d302_33 (e : Evidence) :
    review check_0e2a86c0d302_33 e = .met ↔ fulfilled check_0e2a86c0d302_33 e :=
  met_iff check_0e2a86c0d302_33 e
example : tests check_0e2a86c0d302_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第四十六条（节选）　代表大会举行投票选举前，主席团应当组织常务委员会主任、副主任，
组织职责核对
-/
def check_0e2a86c0d302_46 : Rule := ⟨"代表大会举行投票选举前，主席团", .coordination, "组织", "常务委员会主任、副主任"⟩
theorem rule_0e2a86c0d302_46 (e : Evidence) :
    review check_0e2a86c0d302_46 e = .met ↔ fulfilled check_0e2a86c0d302_46 e :=
  met_iff check_0e2a86c0d302_46 e
example : tests check_0e2a86c0d302_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第三十九条（节选）　因保护不当造成传统村落严重破坏的，省人民政府住房和城乡建设主管部门应当会同有关部门约谈传统村落所在地县（市、区）人民政府的主要负责人，
会同职责核对
-/
def check_21c924dc56f4_39 : Rule := ⟨"因保护不当造成传统村落严重破坏的，省人民政府住房和城乡建设主管部门", .coordination, "会同有关部门", "约谈传统村落所在地县（市、区）人民政府的主要负责人"⟩
theorem rule_21c924dc56f4_39 (e : Evidence) :
    review check_21c924dc56f4_39 e = .met ↔ fulfilled check_21c924dc56f4_39 e :=
  met_iff check_21c924dc56f4_39 e
example : tests check_21c924dc56f4_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第九条（节选）　广播、电视、报刊、互联网等媒体应当加强体育文化宣传，
加强工作力度核对
-/
def check_87760d182a8a_9 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .strengthen, "加强", "体育文化宣传"⟩
theorem rule_87760d182a8a_9 (e : Evidence) :
    review check_87760d182a8a_9 e = .met ↔ fulfilled check_87760d182a8a_9 e :=
  met_iff check_87760d182a8a_9 e
example : tests check_87760d182a8a_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第九条（节选）　体育设施的规划和建设应当统筹安排、合理布局、规范实用、安全美观、方便公众，
统筹职责核对
-/
def check_abbdf6758f1d_9 : Rule := ⟨"体育设施的规划和建设", .coordination, "统筹", "安排、合理布局、规范实用、安全美观、方便公众"⟩
theorem rule_abbdf6758f1d_9 (e : Evidence) :
    review check_abbdf6758f1d_9 e = .met ↔ fulfilled check_abbdf6758f1d_9 e :=
  met_iff check_abbdf6758f1d_9 e
example : tests check_abbdf6758f1d_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第十四条（节选）　县级医疗集团应当加强偏远乡镇卫生院急救服务体系建设，
加强工作力度核对
-/
def check_1f56b77b9fd0_14 : Rule := ⟨"县级医疗集团", .strengthen, "加强", "偏远乡镇卫生院急救服务体系建设"⟩
theorem rule_1f56b77b9fd0_14 (e : Evidence) :
    review check_1f56b77b9fd0_14 e = .met ↔ fulfilled check_1f56b77b9fd0_14 e :=
  met_iff check_1f56b77b9fd0_14 e
example : tests check_1f56b77b9fd0_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第十七条（节选）　县级医疗集团应当加强内部信息互联互通，
加强工作力度核对
-/
def check_1f56b77b9fd0_17 : Rule := ⟨"县级医疗集团", .strengthen, "加强", "内部信息互联互通"⟩
theorem rule_1f56b77b9fd0_17 (e : Evidence) :
    review check_1f56b77b9fd0_17 e = .met ↔ fulfilled check_1f56b77b9fd0_17 e :=
  met_iff check_1f56b77b9fd0_17 e
example : tests check_1f56b77b9fd0_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第八条（节选）　广播、电视、报刊、互联网等媒体应当加强公共图书馆的公益宣传，
加强工作力度核对
-/
def check_64d1420e8d2b_8 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .strengthen, "加强", "公共图书馆的公益宣传"⟩
theorem rule_64d1420e8d2b_8 (e : Evidence) :
    review check_64d1420e8d2b_8 e = .met ↔ fulfilled check_64d1420e8d2b_8 e :=
  met_iff check_64d1420e8d2b_8 e
example : tests check_64d1420e8d2b_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第十一条（节选）　县（市、区）人民政府应当统筹推进以县级文化馆、图书馆为总馆，
统筹推进职责核对
-/
def check_e37694a748cb_11 : Rule := ⟨"县（市、区）人民政府", .combined, "统筹推进", "以县级文化馆、图书馆为总馆"⟩
theorem rule_e37694a748cb_11 (e : Evidence) :
    review check_e37694a748cb_11 e = .met ↔ fulfilled check_e37694a748cb_11 e :=
  met_iff check_e37694a748cb_11 e
example : tests check_e37694a748cb_11 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第二十九条（节选）　县级以上人民政府应当加大对创新产品和服务的政府采购力度，
加强工作力度核对
-/
def check_2a89dd8dc4c4_29 : Rule := ⟨"县级以上人民政府", .strengthen, "加大", "对创新产品和服务的政府采购力度"⟩
theorem rule_2a89dd8dc4c4_29 (e : Evidence) :
    review check_2a89dd8dc4c4_29 e = .met ↔ fulfilled check_2a89dd8dc4c4_29 e :=
  met_iff check_2a89dd8dc4c4_29 e
example : tests check_2a89dd8dc4c4_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第三十三条（节选）　省、设区的市人民政府及其有关部门应当支持企业、高等院校、研究开发机构、社会组织建立新型人才培养机制，
支持职责核对
-/
def check_2a89dd8dc4c4_33 : Rule := ⟨"省、设区的市人民政府及其有关部门", .assistance, "支持", "企业、高等院校、研究开发机构、社会组织建立新型人才培养机制"⟩
theorem rule_2a89dd8dc4c4_33 (e : Evidence) :
    review check_2a89dd8dc4c4_33 e = .met ↔ fulfilled check_2a89dd8dc4c4_33 e :=
  met_iff check_2a89dd8dc4c4_33 e
example : tests check_2a89dd8dc4c4_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第二十八条（节选）　县级以上人民政府设立的投资基金应当支持制造业高质量发展。
支持职责核对
-/
def check_f217ee8a4972_28 : Rule := ⟨"县级以上人民政府设立的投资基金", .assistance, "支持", "制造业高质量发展"⟩
theorem rule_f217ee8a4972_28 (e : Evidence) :
    review check_f217ee8a4972_28 e = .met ↔ fulfilled check_f217ee8a4972_28 e :=
  met_iff check_f217ee8a4972_28 e
example : tests check_f217ee8a4972_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第四十一条（节选）　历史文化名城、名镇、名村和街区的开发利用，应当加强非物质文化遗产代表性项目直接关联的遗址、遗迹及其附属物的保护。
加强工作力度核对
-/
def check_19d203796cb7_41 : Rule := ⟨"历史文化名城、名镇、名村和街区的开发利用，", .strengthen, "加强", "非物质文化遗产代表性项目直接关联的遗址、遗迹及其附属物的保护"⟩
theorem rule_19d203796cb7_41 (e : Evidence) :
    review check_19d203796cb7_41 e = .met ↔ fulfilled check_19d203796cb7_41 e :=
  met_iff check_19d203796cb7_41 e
example : tests check_19d203796cb7_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第五条（节选）　开展备案审查工作，应当听取制定机关说明情况、反馈意见，
听取职责核对
-/
def check_53cb005f1437_5 : Rule := ⟨"开展备案审查工作，", .procedure, "听取", "制定机关说明情况、反馈意见"⟩
theorem rule_53cb005f1437_5 (e : Evidence) :
    review check_53cb005f1437_5 e = .met ↔ fulfilled check_53cb005f1437_5 e :=
  met_iff check_53cb005f1437_5 e
example : tests check_53cb005f1437_5 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第三十四条（节选）　对规范性文件进行审查，备案审查工作机构、相关委员会应当加强调查研究，
加强工作力度核对
-/
def check_53cb005f1437_34 : Rule := ⟨"对规范性文件进行审查，备案审查工作机构、相关委员会", .strengthen, "加强", "调查研究"⟩
theorem rule_53cb005f1437_34 (e : Evidence) :
    review check_53cb005f1437_34 e = .met ↔ fulfilled check_53cb005f1437_34 e :=
  met_iff check_53cb005f1437_34 e
example : tests check_53cb005f1437_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第十七条（节选）　城乡建设涉及古城、古迹利用和开发的，有关部门和单位应当征求同级人民政府负责地方志工作机构的意见，
征求职责核对
-/
def check_9b2b97be4d2e_17 : Rule := ⟨"城乡建设涉及古城、古迹利用和开发的，有关部门和单位", .procedure, "征求", "同级人民政府负责地方志工作机构的意见"⟩
theorem rule_9b2b97be4d2e_17 (e : Evidence) :
    review check_9b2b97be4d2e_17 e = .met ↔ fulfilled check_9b2b97be4d2e_17 e :=
  met_iff check_9b2b97be4d2e_17 e
example : tests check_9b2b97be4d2e_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第二十七条（节选）　各代表团审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_5801dd930fe3_27 : Rule := ⟨"各代表团审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5801dd930fe3_27 (e : Evidence) :
    review check_5801dd930fe3_27 e = .met ↔ fulfilled check_5801dd930fe3_27 e :=
  met_iff check_5801dd930fe3_27 e
example : tests check_5801dd930fe3_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第四十九条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5801dd930fe3_49 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5801dd930fe3_49 (e : Evidence) :
    review check_5801dd930fe3_49 e = .met ↔ fulfilled check_5801dd930fe3_49 e :=
  met_iff check_5801dd930fe3_49 e
example : tests check_5801dd930fe3_49 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第二十八条（节选）　外商投资企业工会应当组织职工学习科学文化技术和管理知识，
组织职责核对
-/
def check_0fb94d727ff2_28 : Rule := ⟨"外商投资企业工会", .coordination, "组织", "职工学习科学文化技术和管理知识"⟩
theorem rule_0fb94d727ff2_28 (e : Evidence) :
    review check_0fb94d727ff2_28 e = .met ↔ fulfilled check_0fb94d727ff2_28 e :=
  met_iff check_0fb94d727ff2_28 e
example : tests check_0fb94d727ff2_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第三十条（节选）　外商投资企业工会应当支持企业依法进行管理活动。
支持职责核对
-/
def check_0fb94d727ff2_30 : Rule := ⟨"外商投资企业工会", .assistance, "支持", "企业依法进行管理活动"⟩
theorem rule_0fb94d727ff2_30 (e : Evidence) :
    review check_0fb94d727ff2_30 e = .met ↔ fulfilled check_0fb94d727ff2_30 e :=
  met_iff check_0fb94d727ff2_30 e
example : tests check_0fb94d727ff2_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第八条（节选）　机关、社会团体、学校、新闻媒体、基层群众性自治组织等，应当加强大气环境保护宣传和教育，
加强工作力度核对
-/
def check_224eedd27f0b_8 : Rule := ⟨"机关、社会团体、学校、新闻媒体、基层群众性自治组织等，", .strengthen, "加强", "大气环境保护宣传和教育"⟩
theorem rule_224eedd27f0b_8 (e : Evidence) :
    review check_224eedd27f0b_8 e = .met ↔ fulfilled check_224eedd27f0b_8 e :=
  met_iff check_224eedd27f0b_8 e
example : tests check_224eedd27f0b_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第五十二条（节选）　省、设区的市人民政府生态环境主管部门应当会同同级气象主管机构等有关部门建立重污染天气监测预警、会商、信息通报和数据共享等机制，
会同职责核对
-/
def check_224eedd27f0b_52 : Rule := ⟨"省、设区的市人民政府生态环境主管部门", .coordination, "会同", "同级气象主管机构等有关部门建立重污染天气监测预警、会商、信息通报和数据共享等机制"⟩
theorem rule_224eedd27f0b_52 (e : Evidence) :
    review check_224eedd27f0b_52 e = .met ↔ fulfilled check_224eedd27f0b_52 e :=
  met_iff check_224eedd27f0b_52 e
example : tests check_224eedd27f0b_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第二十八条（节选）　煤矿办矿主体应当加强对所属煤矿的安全管理，
加强工作力度核对
-/
def check_d5ea0dcba52e_28 : Rule := ⟨"煤矿办矿主体", .strengthen, "加强", "对所属煤矿的安全管理"⟩
theorem rule_d5ea0dcba52e_28 (e : Evidence) :
    review check_d5ea0dcba52e_28 e = .met ↔ fulfilled check_d5ea0dcba52e_28 e :=
  met_iff check_d5ea0dcba52e_28 e
example : tests check_d5ea0dcba52e_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第二十二条（节选）　国家机关、学校、新闻媒体和公共服务行业应当组织相关人员进行规范汉字的培训，
组织职责核对
-/
def check_9d43749ef6bb_22 : Rule := ⟨"国家机关、学校、新闻媒体和公共服务行业", .coordination, "组织", "相关人员进行规范汉字的培训"⟩
theorem rule_9d43749ef6bb_22 (e : Evidence) :
    review check_9d43749ef6bb_22 e = .met ↔ fulfilled check_9d43749ef6bb_22 e :=
  met_iff check_9d43749ef6bb_22 e
example : tests check_9d43749ef6bb_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第三十八条（节选）　县级以上人民政府及其卫生行政部门，应当加强平战结合的医疗卫生救护能力建设。
加强工作力度核对
-/
def check_c3ed34ecc74f_38 : Rule := ⟨"县级以上人民政府及其卫生行政部门，", .strengthen, "加强", "平战结合的医疗卫生救护能力建设"⟩
theorem rule_c3ed34ecc74f_38 (e : Evidence) :
    review check_c3ed34ecc74f_38 e = .met ↔ fulfilled check_c3ed34ecc74f_38 e :=
  met_iff check_c3ed34ecc74f_38 e
example : tests check_c3ed34ecc74f_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第五十六条（节选）　县级以上妇女联合会应当加强妇女维权公益服务热线的建设，
加强工作力度核对
-/
def check_fac3b17b4d69_56 : Rule := ⟨"县级以上妇女联合会", .strengthen, "加强", "妇女维权公益服务热线的建设"⟩
theorem rule_fac3b17b4d69_56 (e : Evidence) :
    review check_fac3b17b4d69_56 e = .met ↔ fulfilled check_fac3b17b4d69_56 e :=
  met_iff check_fac3b17b4d69_56 e
example : tests check_fac3b17b4d69_56 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第七条（节选）　县级以上人民政府及其有关部门成立涉及职工权益的社会性监督机构，应当听取同级工会的意见，
听取职责核对
-/
def check_d71271ee31c6_7 : Rule := ⟨"县级以上人民政府及其有关部门成立涉及职工权益的社会性监督机构，", .procedure, "听取", "同级工会的意见"⟩
theorem rule_d71271ee31c6_7 (e : Evidence) :
    review check_d71271ee31c6_7 e = .met ↔ fulfilled check_d71271ee31c6_7 e :=
  met_iff check_d71271ee31c6_7 e
example : tests check_d71271ee31c6_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第三十六条（节选）　工会应当推动健全完善劳动模范和先进生产（工作）者管理制度，
推动职责核对
-/
def check_d71271ee31c6_36 : Rule := ⟨"工会", .promotion, "推动", "健全完善劳动模范和先进生产（工作）者管理制度"⟩
theorem rule_d71271ee31c6_36 (e : Evidence) :
    review check_d71271ee31c6_36 e = .met ↔ fulfilled check_d71271ee31c6_36 e :=
  met_iff check_d71271ee31c6_36 e
example : tests check_d71271ee31c6_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第二十条（节选）　村民小组应当协助村民委员会开展工作。
协助职责核对
-/
def check_496b186005d9_20 : Rule := ⟨"村民小组", .assistance, "协助", "村民委员会开展工作"⟩
theorem rule_496b186005d9_20 (e : Evidence) :
    review check_496b186005d9_20 e = .met ↔ fulfilled check_496b186005d9_20 e :=
  met_iff check_496b186005d9_20 e
example : tests check_496b186005d9_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第二十八条（节选）　国家机关、企业事业单位、社会团体、村（居）民委员会应当引导职工、村（居）民重视对子女的家庭教育，
引导职责核对
-/
def check_0ca0daf1bf8e_28 : Rule := ⟨"国家机关、企业事业单位、社会团体、村（居）民委员会", .promotion, "引导", "职工、村（居）民重视对子女的家庭教育"⟩
theorem rule_0ca0daf1bf8e_28 (e : Evidence) :
    review check_0ca0daf1bf8e_28 e = .met ↔ fulfilled check_0ca0daf1bf8e_28 e :=
  met_iff check_0ca0daf1bf8e_28 e
example : tests check_0ca0daf1bf8e_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第三十三条（节选）　从事家庭教育服务的机构应当加强行业自律，
加强工作力度核对
-/
def check_0ca0daf1bf8e_33 : Rule := ⟨"从事家庭教育服务的机构", .strengthen, "加强", "行业自律"⟩
theorem rule_0ca0daf1bf8e_33 (e : Evidence) :
    review check_0ca0daf1bf8e_33 e = .met ↔ fulfilled check_0ca0daf1bf8e_33 e :=
  met_iff check_0ca0daf1bf8e_33 e
example : tests check_0ca0daf1bf8e_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第二十六条（节选）　县级以上人民政府在新兵起运前，应当组织欢送新兵活动，
组织职责核对
-/
def check_a825328a09d5_26 : Rule := ⟨"县级以上人民政府在新兵起运前，", .coordination, "组织", "欢送新兵活动"⟩
theorem rule_a825328a09d5_26 (e : Evidence) :
    review check_a825328a09d5_26 e = .met ↔ fulfilled check_a825328a09d5_26 e :=
  met_iff check_a825328a09d5_26 e
example : tests check_a825328a09d5_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第七条（节选）　律师应当加强品德和职业修养，
加强工作力度核对
-/
def check_772230c88c82_7 : Rule := ⟨"律师", .strengthen, "加强", "品德和职业修养"⟩
theorem rule_772230c88c82_7 (e : Evidence) :
    review check_772230c88c82_7 e = .met ↔ fulfilled check_772230c88c82_7 e :=
  met_iff check_772230c88c82_7 e
example : tests check_772230c88c82_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第五条（节选）　精神文明建设指导机构、民政部门应当组织国家机关、团体、企业事业单位和其他组织做好志愿服务宣传工作。
组织职责核对
-/
def check_ff656b7e3f30_5 : Rule := ⟨"精神文明建设指导机构、民政部门", .coordination, "组织", "国家机关、团体、企业事业单位和其他组织做好志愿服务宣传工作"⟩
theorem rule_ff656b7e3f30_5 (e : Evidence) :
    review check_ff656b7e3f30_5 e = .met ↔ fulfilled check_ff656b7e3f30_5 e :=
  met_iff check_ff656b7e3f30_5 e
example : tests check_ff656b7e3f30_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第十九条（节选）　县级以上人民政府应当推动信创产业基地建设，
推动职责核对
-/
def check_a5742c337488_19 : Rule := ⟨"县级以上人民政府", .promotion, "推动", "信创产业基地建设"⟩
theorem rule_a5742c337488_19 (e : Evidence) :
    review check_a5742c337488_19 e = .met ↔ fulfilled check_a5742c337488_19 e :=
  met_iff check_a5742c337488_19 e
example : tests check_a5742c337488_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第十五条（节选）　整沟治理应当加大沟域地区农村基础设施建设，
加强工作力度核对
-/
def check_7fc4d16f0a1f_15 : Rule := ⟨"整沟治理", .strengthen, "加大", "沟域地区农村基础设施建设"⟩
theorem rule_7fc4d16f0a1f_15 (e : Evidence) :
    review check_7fc4d16f0a1f_15 e = .met ↔ fulfilled check_7fc4d16f0a1f_15 e :=
  met_iff check_7fc4d16f0a1f_15 e
example : tests check_7fc4d16f0a1f_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第十四条（节选）　县级以上人民政府制定、修改城乡规划，安排建设项目可能影响大型无线电台（站）功能发挥的，应当征求所在地无线电管理机构的意见。
征求职责核对
-/
def check_86d81edf253f_14 : Rule := ⟨"县级以上人民政府制定、修改城乡规划，安排建设项目可能影响大型无线电台（站）功能发挥的，", .procedure, "征求", "所在地无线电管理机构的意见"⟩
theorem rule_86d81edf253f_14 (e : Evidence) :
    review check_86d81edf253f_14 e = .met ↔ fulfilled check_86d81edf253f_14 e :=
  met_iff check_86d81edf253f_14 e
example : tests check_86d81edf253f_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第五条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，应当协助各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作，
协助职责核对
-/
def check_cb49d8ffcad8_5 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，", .assistance, "协助", "各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作"⟩
theorem rule_cb49d8ffcad8_5 (e : Evidence) :
    review check_cb49d8ffcad8_5 e = .met ↔ fulfilled check_cb49d8ffcad8_5 e :=
  met_iff check_cb49d8ffcad8_5 e
example : tests check_cb49d8ffcad8_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第九条（节选）　各级人民代表大会和县级以上人民代表大会常务委员会，应当加强对村民委员会换届选举工作的监督检查，
加强工作力度核对
-/
def check_f0dd1ae32a6b_9 : Rule := ⟨"各级人民代表大会和县级以上人民代表大会常务委员会，", .strengthen, "加强", "对村民委员会换届选举工作的监督检查"⟩
theorem rule_f0dd1ae32a6b_9 (e : Evidence) :
    review check_f0dd1ae32a6b_9 e = .met ↔ fulfilled check_f0dd1ae32a6b_9 e :=
  met_iff check_f0dd1ae32a6b_9 e
example : tests check_f0dd1ae32a6b_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第七条（节选）　工商业联合会应当加强改革和建设，
加强工作力度核对
-/
def check_f5bc3fadea96_7 : Rule := ⟨"工商业联合会", .strengthen, "加强", "改革和建设"⟩
theorem rule_f5bc3fadea96_7 (e : Evidence) :
    review check_f5bc3fadea96_7 e = .met ↔ fulfilled check_f5bc3fadea96_7 e :=
  met_iff check_f5bc3fadea96_7 e
example : tests check_f5bc3fadea96_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第二十六条（节选）　气象灾害应急预案启动后，气象主管机构应当组织所属气象台（站）对灾害性天气进行跟踪监测，
组织职责核对
-/
def check_19e7972f0834_26 : Rule := ⟨"气象灾害应急预案启动后，气象主管机构", .coordination, "组织", "所属气象台（站）对灾害性天气进行跟踪监测"⟩
theorem rule_19e7972f0834_26 (e : Evidence) :
    review check_19e7972f0834_26 e = .met ↔ fulfilled check_19e7972f0834_26 e :=
  met_iff check_19e7972f0834_26 e
example : tests check_19e7972f0834_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第十条（节选）　开发、利用水资源应当统筹兼顾地表水、地下水和非常规水源，
统筹职责核对
-/
def check_1afa8a0a96d5_10 : Rule := ⟨"开发、利用水资源", .coordination, "统筹", "兼顾地表水、地下水和非常规水源"⟩
theorem rule_1afa8a0a96d5_10 (e : Evidence) :
    review check_1afa8a0a96d5_10 e = .met ↔ fulfilled check_1afa8a0a96d5_10 e :=
  met_iff check_1afa8a0a96d5_10 e
example : tests check_1afa8a0a96d5_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第二十四条（节选）　在水土流失严重的地区应当加大植树种草力度，
加强工作力度核对
-/
def check_900383ee45fc_24 : Rule := ⟨"在水土流失严重的地区", .strengthen, "加大", "植树种草力度"⟩
theorem rule_900383ee45fc_24 (e : Evidence) :
    review check_900383ee45fc_24 e = .met ↔ fulfilled check_900383ee45fc_24 e :=
  met_iff check_900383ee45fc_24 e
example : tests check_900383ee45fc_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第二十三条（节选）　网络直播营销平台应当加强直播间内链接、二维码等跳转服务的信息安全管理，
加强工作力度核对
-/
def check_1e40c6ff9d63_23 : Rule := ⟨"网络直播营销平台", .strengthen, "加强", "直播间内链接、二维码等跳转服务的信息安全管理"⟩
theorem rule_1e40c6ff9d63_23 (e : Evidence) :
    review check_1e40c6ff9d63_23 e = .met ↔ fulfilled check_1e40c6ff9d63_23 e :=
  met_iff check_1e40c6ff9d63_23 e
example : tests check_1e40c6ff9d63_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第三十四条（节选）　对利用电动自行车从事餐饮外卖、同城急送、商超配送等即时配送服务活动的经营企业，行业主管部门应当督促其加强对从业人员、车辆的监督管理，
督促职责核对
-/
def check_dadaa28b07cc_34 : Rule := ⟨"对利用电动自行车从事餐饮外卖、同城急送、商超配送等即时配送服务活动的经营企业，行业主管部门", .procedure, "督促", "其加强对从业人员、车辆的监督管理"⟩
theorem rule_dadaa28b07cc_34 (e : Evidence) :
    review check_dadaa28b07cc_34 e = .met ↔ fulfilled check_dadaa28b07cc_34 e :=
  met_iff check_dadaa28b07cc_34 e
example : tests check_dadaa28b07cc_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第三十八条（节选）　有关部门和单位以及信用服务机构、行业协会商会等，应当加强社会信用信息安全防护，
加强工作力度核对
-/
def check_6a9c7b1d79ed_38 : Rule := ⟨"有关部门和单位以及信用服务机构、行业协会商会等，", .strengthen, "加强", "社会信用信息安全防护"⟩
theorem rule_6a9c7b1d79ed_38 (e : Evidence) :
    review check_6a9c7b1d79ed_38 e = .met ↔ fulfilled check_6a9c7b1d79ed_38 e :=
  met_iff check_6a9c7b1d79ed_38 e
example : tests check_6a9c7b1d79ed_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当加强公益宣传，
加强工作力度核对
-/
def check_9e62fb888857_7 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "公益宣传"⟩
theorem rule_9e62fb888857_7 (e : Evidence) :
    review check_9e62fb888857_7 e = .met ↔ fulfilled check_9e62fb888857_7 e :=
  met_iff check_9e62fb888857_7 e
example : tests check_9e62fb888857_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第十四条（节选）　私营企业工会应当协助企业组织职工开展劳动竞赛，
协助职责核对
-/
def check_8ebf19f43179_14 : Rule := ⟨"私营企业工会", .assistance, "协助", "企业组织职工开展劳动竞赛"⟩
theorem rule_8ebf19f43179_14 (e : Evidence) :
    review check_8ebf19f43179_14 e = .met ↔ fulfilled check_8ebf19f43179_14 e :=
  met_iff check_8ebf19f43179_14 e
example : tests check_8ebf19f43179_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第十五条（节选）　私营企业工会应当协助企业对职工进行职业技术培训，
协助职责核对
-/
def check_8ebf19f43179_15 : Rule := ⟨"私营企业工会", .assistance, "协助", "企业对职工进行职业技术培训"⟩
theorem rule_8ebf19f43179_15 (e : Evidence) :
    review check_8ebf19f43179_15 e = .met ↔ fulfilled check_8ebf19f43179_15 e :=
  met_iff check_8ebf19f43179_15 e
example : tests check_8ebf19f43179_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第二十一条（节选）　私营企业工会应当督促企业依照国家规定为职工交纳养老、医疗、工伤等社会保险费用。
督促职责核对
-/
def check_8ebf19f43179_21 : Rule := ⟨"私营企业工会", .procedure, "督促", "企业依照国家规定为职工交纳养老、医疗、工伤等社会保险费用"⟩
theorem rule_8ebf19f43179_21 (e : Evidence) :
    review check_8ebf19f43179_21 e = .met ↔ fulfilled check_8ebf19f43179_21 e :=
  met_iff check_8ebf19f43179_21 e
example : tests check_8ebf19f43179_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第四十一条（节选）　机关、企业事业单位应当支持红十字会开展公益宣传活动。
支持职责核对
-/
def check_ff18f64d3188_41 : Rule := ⟨"机关、企业事业单位", .assistance, "支持", "红十字会开展公益宣传活动"⟩
theorem rule_ff18f64d3188_41 (e : Evidence) :
    review check_ff18f64d3188_41 e = .met ↔ fulfilled check_ff18f64d3188_41 e :=
  met_iff check_ff18f64d3188_41 e
example : tests check_ff18f64d3188_41 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第二十八条（节选）　国有的博物馆、档案馆、纪念馆、展览馆等收藏研究机构，应当加强红色文化遗址相关资料、实物的征集、收购和研究。
加强工作力度核对
-/
def check_22c37e5f6dd7_28 : Rule := ⟨"国有的博物馆、档案馆、纪念馆、展览馆等收藏研究机构，", .strengthen, "加强", "红色文化遗址相关资料、实物的征集、收购和研究"⟩
theorem rule_22c37e5f6dd7_28 (e : Evidence) :
    review check_22c37e5f6dd7_28 e = .met ↔ fulfilled check_22c37e5f6dd7_28 e :=
  met_iff check_22c37e5f6dd7_28 e
example : tests check_22c37e5f6dd7_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第三十条（节选）　公共供水企业、自建用水管网设施单位和农村集中供水站应当加强供水设施的运行和维护管理，
加强工作力度核对
-/
def check_5aade6f0fe33_30 : Rule := ⟨"公共供水企业、自建用水管网设施单位和农村集中供水站", .strengthen, "加强", "供水设施的运行和维护管理"⟩
theorem rule_5aade6f0fe33_30 (e : Evidence) :
    review check_5aade6f0fe33_30 e = .met ↔ fulfilled check_5aade6f0fe33_30 e :=
  met_iff check_5aade6f0fe33_30 e
example : tests check_5aade6f0fe33_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第二十四条（节选）　县级以上人民政府以及有关部门应当加大对民间文学，
加强工作力度核对
-/
def check_44f8e6b58630_24 : Rule := ⟨"县级以上人民政府以及有关部门", .strengthen, "加大", "对民间文学"⟩
theorem rule_44f8e6b58630_24 (e : Evidence) :
    review check_44f8e6b58630_24 e = .met ↔ fulfilled check_44f8e6b58630_24 e :=
  met_iff check_44f8e6b58630_24 e
example : tests check_44f8e6b58630_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
