import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第二十条（节选）　丽江古城内应当采用清洁燃料、能源，不得直接燃烧原煤。
同案履行及禁止核对
-/
def check_94c6a4fb732b_20 : Rule :=
  ⟨"丽江古城内应当", "采用清洁燃料、能源", "不得", "直接燃烧原煤", .mustNot⟩
theorem rule_94c6a4fb732b_20 (e : Evidence) :
    review check_94c6a4fb732b_20 e = .met ↔ complete check_94c6a4fb732b_20 e :=
  met_iff check_94c6a4fb732b_20 e
example : tests check_94c6a4fb732b_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第四十八条（节选）　常务委员会或者有关委员会应当建立健全立法专家顾问制度，完善立法专家结构和管理办法。
并列行动分别核对
-/
def check_97c3cc85b930_48 : Rule :=
  ⟨"常务委员会或者有关委员会应当", "建立健全立法专家顾问制度", "", "完善立法专家结构和管理办法", .must⟩
theorem rule_97c3cc85b930_48 (e : Evidence) :
    review check_97c3cc85b930_48 e = .met ↔ complete check_97c3cc85b930_48 e :=
  met_iff check_97c3cc85b930_48 e
example : tests check_97c3cc85b930_48 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第十一条（节选）　依法确需实施前述行政强制措施的，应当限定在所必需的范围内，不得超标的、超范围实施。
同案履行及禁止核对
-/
def check_dbcf27b4b922_11 : Rule :=
  ⟨"依法确需实施前述行政强制措施的，应当", "限定在所必需的范围内", "不得", "超标的、超范围实施", .mustNot⟩
theorem rule_dbcf27b4b922_11 (e : Evidence) :
    review check_dbcf27b4b922_11 e = .met ↔ complete check_dbcf27b4b922_11 e :=
  met_iff check_dbcf27b4b922_11 e
example : tests check_dbcf27b4b922_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第五十二条（节选）　对在新产品开发和科技成果申报、鉴定中弄虚作假、损害国家和集体利益的，经政府授权部门核准，取消已享受的优惠待遇和奖励，对已经减免的税金，应当责令补缴，并追究有关主管人员和直接责任人员的责任。
同案两步履行核对
-/
def check_7a5747c9611a_52 : Rule :=
  ⟨"对在新产品开发和科技成果申报、鉴定中弄虚作假、损害国家和集体利益的，经政府授权部门核准，取消已享受的优惠待遇和奖励，对已经减免的税金，应当", "责令补缴", "并", "追究有关主管人员和直接责任人员的责任", .must⟩
theorem rule_7a5747c9611a_52 (e : Evidence) :
    review check_7a5747c9611a_52 e = .met ↔ complete check_7a5747c9611a_52 e :=
  met_iff check_7a5747c9611a_52 e
example : tests check_7a5747c9611a_52 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第二十三条（节选）　造成公路及其附属设施损坏的，责任者应当向公路路政管理机构报告，并按不低于原有技术标准恢复原状或者依法予以赔偿。
同案两步履行核对
-/
def check_cf49fd4f3a54_23 : Rule :=
  ⟨"造成公路及其附属设施损坏的，责任者应当", "向公路路政管理机构报告", "并", "按不低于原有技术标准恢复原状或者依法予以赔偿", .must⟩
theorem rule_cf49fd4f3a54_23 (e : Evidence) :
    review check_cf49fd4f3a54_23 e = .met ↔ complete check_cf49fd4f3a54_23 e :=
  met_iff check_cf49fd4f3a54_23 e
example : tests check_cf49fd4f3a54_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第二十七条（节选）　经检测超限且不能提供超限运输车辆通行证，或者使用伪造、变造超限运输车辆通行证的，公路经营企业应当拒绝其通行，并及时通知公路路政管理机构依法处理。
同案两步履行核对
-/
def check_cf49fd4f3a54_27 : Rule :=
  ⟨"经检测超限且不能提供超限运输车辆通行证，或者使用伪造、变造超限运输车辆通行证的，公路经营企业应当", "拒绝其通行", "并", "及时通知公路路政管理机构依法处理", .must⟩
theorem rule_cf49fd4f3a54_27 (e : Evidence) :
    review check_cf49fd4f3a54_27 e = .met ↔ complete check_cf49fd4f3a54_27 e :=
  met_iff check_cf49fd4f3a54_27 e
example : tests check_cf49fd4f3a54_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第十九条（节选）　农业机械产品生产者应当对其生产的产品质量负责，不得生产国家明令淘汰的和伪劣的农业机械产品。
同案履行及禁止核对
-/
def check_98bcad48424e_19 : Rule :=
  ⟨"农业机械产品生产者应当", "对其生产的产品质量负责", "不得", "生产国家明令淘汰的和伪劣的农业机械产品", .mustNot⟩
theorem rule_98bcad48424e_19 (e : Evidence) :
    review check_98bcad48424e_19 e = .met ↔ complete check_98bcad48424e_19 e :=
  met_iff check_98bcad48424e_19 e
example : tests check_98bcad48424e_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第二十五条（节选）　出售、串换的种子应当质量合格、品种真实，不得弄虚作假。
同案履行及禁止核对
-/
def check_013ccef456ad_25 : Rule :=
  ⟨"出售、串换的种子应当", "质量合格、品种真实", "不得", "弄虚作假", .mustNot⟩
theorem rule_013ccef456ad_25 (e : Evidence) :
    review check_013ccef456ad_25 e = .met ↔ complete check_013ccef456ad_25 e :=
  met_iff check_013ccef456ad_25 e
example : tests check_013ccef456ad_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第十条（节选）　农村客运站（场）、渡口、码头等设施应当与农村公路统一规划，并按照国家和本省的有关标准进行建设。
同案两步履行核对
-/
def check_d68e3d3cfcfe_10 : Rule :=
  ⟨"农村客运站（场）、渡口、码头等设施应当", "与农村公路统一规划", "并", "按照国家和本省的有关标准进行建设", .must⟩
theorem rule_d68e3d3cfcfe_10 (e : Evidence) :
    review check_d68e3d3cfcfe_10 e = .met ↔ complete check_d68e3d3cfcfe_10 e :=
  met_iff check_d68e3d3cfcfe_10 e
example : tests check_d68e3d3cfcfe_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第十三条（节选）　已批准公布的历史文化名城、名镇、名村、名街，因保护不力或者不可抗力原因导致其不再符合本条例第九条规定条件的，批准机关应当将其列入濒危名单予以公布，并责令所在地人民政府限期采取补救措施；
同案两步履行核对
-/
def check_de6d0d43c97f_13 : Rule :=
  ⟨"已批准公布的历史文化名城、名镇、名村、名街，因保护不力或者不可抗力原因导致其不再符合本条例第九条规定条件的，批准机关应当", "将其列入濒危名单予以公布", "并", "责令所在地人民政府限期采取补救措施", .must⟩
theorem rule_de6d0d43c97f_13 (e : Evidence) :
    review check_de6d0d43c97f_13 e = .met ↔ complete check_de6d0d43c97f_13 e :=
  met_iff check_de6d0d43c97f_13 e
example : tests check_de6d0d43c97f_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第五十条（节选）　选举结束，选区应当向选民报告或者张榜公布选举结果，同时填写代表登记表报选举委员会。
同案两步履行核对
-/
def check_dbd3652ddcc7_50 : Rule :=
  ⟨"选举结束，选区应当", "向选民报告或者张榜公布选举结果", "同时", "填写代表登记表报选举委员会", .must⟩
theorem rule_dbd3652ddcc7_50 (e : Evidence) :
    review check_dbd3652ddcc7_50 e = .met ↔ complete check_dbd3652ddcc7_50 e :=
  met_iff check_dbd3652ddcc7_50 e
example : tests check_dbd3652ddcc7_50 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第五十五条（节选）　在召开原选区选民会议表决罢免代表的7日以前，原选区应当对选民名单进行核对，并将选民变动情况在选民名单中补正后予以公布。
同案两步履行核对
-/
def check_dbd3652ddcc7_55 : Rule :=
  ⟨"在召开原选区选民会议表决罢免代表的7日以前，原选区应当", "对选民名单进行核对", "并", "将选民变动情况在选民名单中补正后予以公布", .must⟩
theorem rule_dbd3652ddcc7_55 (e : Evidence) :
    review check_dbd3652ddcc7_55 e = .met ↔ complete check_dbd3652ddcc7_55 e :=
  met_iff check_dbd3652ddcc7_55 e
example : tests check_dbd3652ddcc7_55 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第四十四条（节选）　装饰装修过程中产生的建筑垃圾应当与生活垃圾分别收集、定点堆放，并按照有关规定及时清运、利用或者处置。
同案两步履行核对
-/
def check_88f520676101_44 : Rule :=
  ⟨"装饰装修过程中产生的建筑垃圾应当", "与生活垃圾分别收集、定点堆放", "并", "按照有关规定及时清运、利用或者处置", .must⟩
theorem rule_88f520676101_44 (e : Evidence) :
    review check_88f520676101_44 e = .met ↔ complete check_88f520676101_44 e :=
  met_iff check_88f520676101_44 e
example : tests check_88f520676101_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第三十二条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线和时间行驶。
同案两步履行核对
-/
def check_7174976d2d29_32 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线和时间行驶", .must⟩
theorem rule_7174976d2d29_32 (e : Evidence) :
    review check_7174976d2d29_32 e = .met ↔ complete check_7174976d2d29_32 e :=
  met_iff check_7174976d2d29_32 e
example : tests check_7174976d2d29_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第二条（节选）　本省行政区域内的企业事业单位及其职工，社会团体及其专职人员，民办非企业单位及其职工，有雇工的城镇个体工商户及其雇工，国家机关和与之建立劳动合同关系的工人（以下统称用人单位和职工）应当参加失业保险，缴纳失业保险费。
并列行动分别核对
-/
def check_5613db692789_2 : Rule :=
  ⟨"本省行政区域内的企业事业单位及其职工，社会团体及其专职人员，民办非企业单位及其职工，有雇工的城镇个体工商户及其雇工，国家机关和与之建立劳动合同关系的工人（以下统称用人单位和职工）应当", "参加失业保险", "", "缴纳失业保险费", .must⟩
theorem rule_5613db692789_2 (e : Evidence) :
    review check_5613db692789_2 e = .met ↔ complete check_5613db692789_2 e :=
  met_iff check_5613db692789_2 e
example : tests check_5613db692789_2 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第十二条（节选）　学龄前儿童的父母或者其他监护人应当学习、运用科学的保育和教育知识与方法，并送适龄儿童入园接受保育和教育。
同案两步履行核对
-/
def check_f8a63c1ff232_12 : Rule :=
  ⟨"学龄前儿童的父母或者其他监护人应当", "学习、运用科学的保育和教育知识与方法", "并", "送适龄儿童入园接受保育和教育", .must⟩
theorem rule_f8a63c1ff232_12 (e : Evidence) :
    review check_f8a63c1ff232_12 e = .met ↔ complete check_f8a63c1ff232_12 e :=
  met_iff check_f8a63c1ff232_12 e
example : tests check_f8a63c1ff232_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第九条（节选）　各级人民政府以及有关部门、新闻媒体应当开展学校安全知识宣传教育，引导全社会共同关注和支持学校安全工作。
并列行动分别核对
-/
def check_97b28c9ae061_9 : Rule :=
  ⟨"各级人民政府以及有关部门、新闻媒体应当", "开展学校安全知识宣传教育", "", "引导全社会共同关注和支持学校安全工作", .must⟩
theorem rule_97b28c9ae061_9 (e : Evidence) :
    review check_97b28c9ae061_9 e = .met ↔ complete check_97b28c9ae061_9 e :=
  met_iff check_97b28c9ae061_9 e
example : tests check_97b28c9ae061_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第三十一条（节选）　本省宗教教职人员应邀到省外或者邀请省外宗教教职人员到本省主持宗教活动，应当经全省性宗教团体同意，并报省人民政府宗教事务部门备案。
同案两步履行核对
-/
def check_e4e4c62831a2_31 : Rule :=
  ⟨"本省宗教教职人员应邀到省外或者邀请省外宗教教职人员到本省主持宗教活动，应当", "经全省性宗教团体同意", "并", "报省人民政府宗教事务部门备案", .must⟩
theorem rule_e4e4c62831a2_31 (e : Evidence) :
    review check_e4e4c62831a2_31 e = .met ↔ complete check_e4e4c62831a2_31 e :=
  met_iff check_e4e4c62831a2_31 e
example : tests check_e4e4c62831a2_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第十五条（节选）　推广农业技术，应当签订农业技术推广责任书或者农业技术转让、业务、承包等合同，并按照责任书规定或合同约定承担责任。
同案两步履行核对
-/
def check_793b1d32662b_15 : Rule :=
  ⟨"推广农业技术，应当", "签订农业技术推广责任书或者农业技术转让、业务、承包等合同", "并", "按照责任书规定或合同约定承担责任", .must⟩
theorem rule_793b1d32662b_15 (e : Evidence) :
    review check_793b1d32662b_15 e = .met ↔ complete check_793b1d32662b_15 e :=
  met_iff check_793b1d32662b_15 e
example : tests check_793b1d32662b_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第二十四条（节选）　用人单位在晋职、晋级、评聘专业技术职务、享受福利待遇等方面，应当坚持男女平等的原则，不得歧视妇女。
同案履行及禁止核对
-/
def check_8db231baf677_24 : Rule :=
  ⟨"用人单位在晋职、晋级、评聘专业技术职务、享受福利待遇等方面，应当", "坚持男女平等的原则", "不得", "歧视妇女", .mustNot⟩
theorem rule_8db231baf677_24 (e : Evidence) :
    review check_8db231baf677_24 e = .met ↔ complete check_8db231baf677_24 e :=
  met_iff check_8db231baf677_24 e
example : tests check_8db231baf677_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第四条（节选）　任何组织或者个人对待归侨、侨眷应当一视同仁，不得歧视。
同案履行及禁止核对
-/
def check_e50a3e8d0d6a_4 : Rule :=
  ⟨"任何组织或者个人对待归侨、侨眷应当", "一视同仁", "不得", "歧视", .mustNot⟩
theorem rule_e50a3e8d0d6a_4 (e : Evidence) :
    review check_e50a3e8d0d6a_4 e = .met ↔ complete check_e50a3e8d0d6a_4 e :=
  met_iff check_e50a3e8d0d6a_4 e
example : tests check_e50a3e8d0d6a_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第二十条（节选）　义务教育阶段寄宿制民族中小学的生均公用经费应当高于普通学校，并根据国家标准逐步提高；
同案两步履行核对
-/
def check_e0f5dbee46f3_20 : Rule :=
  ⟨"义务教育阶段寄宿制民族中小学的生均公用经费应当", "高于普通学校", "并", "根据国家标准逐步提高", .must⟩
theorem rule_e0f5dbee46f3_20 (e : Evidence) :
    review check_e0f5dbee46f3_20 e = .met ↔ complete check_e0f5dbee46f3_20 e :=
  met_iff check_e0f5dbee46f3_20 e
example : tests check_e0f5dbee46f3_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第三十六条（节选）　本条例生效前，已经建成的大中型和涉及公共安全的建设项目，建设单位应当在规定的期限内补充建立电子图文档案，并报住房城乡建设行政主管部门或者其他有关部门备案。
同案两步履行核对
-/
def check_15849bb47fa9_36 : Rule :=
  ⟨"本条例生效前，已经建成的大中型和涉及公共安全的建设项目，建设单位应当", "在规定的期限内补充建立电子图文档案", "并", "报住房城乡建设行政主管部门或者其他有关部门备案", .must⟩
theorem rule_15849bb47fa9_36 (e : Evidence) :
    review check_15849bb47fa9_36 e = .met ↔ complete check_15849bb47fa9_36 e :=
  met_iff check_15849bb47fa9_36 e
example : tests check_15849bb47fa9_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第十二条（节选）　投标报价应当根据建设工程标准定额和招标文件，并结合企业的技术条件、管理水平自主确定。
同案两步履行核对
-/
def check_1822cd00a144_12 : Rule :=
  ⟨"投标报价应当", "根据建设工程标准定额和招标文件", "并", "结合企业的技术条件、管理水平自主确定", .must⟩
theorem rule_1822cd00a144_12 (e : Evidence) :
    review check_1822cd00a144_12 e = .met ↔ complete check_1822cd00a144_12 e :=
  met_iff check_1822cd00a144_12 e
example : tests check_1822cd00a144_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第十六条（节选）　设计单位应当按照本条例的规定编制投资估算、初步设计概算，不得擅自提高或者降低定额标准进行编制。
同案履行及禁止核对
-/
def check_1822cd00a144_16 : Rule :=
  ⟨"设计单位应当", "按照本条例的规定编制投资估算、初步设计概算", "不得", "擅自提高或者降低定额标准进行编制", .mustNot⟩
theorem rule_1822cd00a144_16 (e : Evidence) :
    review check_1822cd00a144_16 e = .met ↔ complete check_1822cd00a144_16 e :=
  met_iff check_1822cd00a144_16 e
example : tests check_1822cd00a144_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第十一条（节选）　指定媒介发布依法必须进行招标的项目的境内资格预审公告、招标公告，不得收取费用。
同案履行及禁止核对
-/
def check_9f542fa7761f_11 : Rule :=
  ⟨"指定媒介发布依法必须", "进行招标的项目的境内资格预审公告、招标公告", "不得", "收取费用", .mustNot⟩
theorem rule_9f542fa7761f_11 (e : Evidence) :
    review check_9f542fa7761f_11 e = .met ↔ complete check_9f542fa7761f_11 e :=
  met_iff check_9f542fa7761f_11 e
example : tests check_9f542fa7761f_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第二十九条（节选）　无线电台（站）设置数量较多、覆盖面广的行业和系统，应当建立健全内部管理制度和措施，加强对本行业、本系统电磁环境保护工作的管理、指导、监督。
并列行动分别核对
-/
def check_7de1530649c5_29 : Rule :=
  ⟨"无线电台（站）设置数量较多、覆盖面广的行业和系统，应当", "建立健全内部管理制度和措施", "", "加强对本行业、本系统电磁环境保护工作的管理、指导、监督", .must⟩
theorem rule_7de1530649c5_29 (e : Evidence) :
    review check_7de1530649c5_29 e = .met ↔ complete check_7de1530649c5_29 e :=
  met_iff check_7de1530649c5_29 e
example : tests check_7de1530649c5_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第九条（节选）　新建、改建、扩建的建设工程项目应当按照规定配建道路、管线、停车场（库、泊位）、消防、绿化、供排水、环境卫生、太阳能供热、无障碍等设施，并与主体工程同步设计、同步施工、同步交付使用。
同案两步履行核对
-/
def check_9374027db797_9 : Rule :=
  ⟨"新建、改建、扩建的建设工程项目应当", "按照规定配建道路、管线、停车场（库、泊位）、消防、绿化、供排水、环境卫生、太阳能供热、无障碍等设施", "并", "与主体工程同步设计、同步施工、同步交付使用", .must⟩
theorem rule_9374027db797_9 (e : Evidence) :
    review check_9374027db797_9 e = .met ↔ complete check_9374027db797_9 e :=
  met_iff check_9374027db797_9 e
example : tests check_9374027db797_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第四十四条（节选）　在城市排水管网及其附属设施覆盖范围内，排水户应当将污水、废水排入城市排水管网及其附属设施，不得直接排放。
同案履行及禁止核对
-/
def check_9374027db797_44 : Rule :=
  ⟨"在城市排水管网及其附属设施覆盖范围内，排水户应当", "将污水、废水排入城市排水管网及其附属设施", "不得", "直接排放", .mustNot⟩
theorem rule_9374027db797_44 (e : Evidence) :
    review check_9374027db797_44 e = .met ↔ complete check_9374027db797_44 e :=
  met_iff check_9374027db797_44 e
example : tests check_9374027db797_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第四十五条（节选）　公路客运车辆应当在城市建成区指定的客运站点上下旅客，不得沿街揽客。
同案履行及禁止核对
-/
def check_1b5e79f708cb_45 : Rule :=
  ⟨"公路客运车辆应当", "在城市建成区指定的客运站点上下旅客", "不得", "沿街揽客", .mustNot⟩
theorem rule_1b5e79f708cb_45 (e : Evidence) :
    review check_1b5e79f708cb_45 e = .met ↔ complete check_1b5e79f708cb_45 e :=
  met_iff check_1b5e79f708cb_45 e
example : tests check_1b5e79f708cb_45 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第三十四条（节选）　罢免村民委员会成员的村民会议，应当有登记参加选举的村民过半数投票，并经参加投票的村民过半数通过。
同案两步履行核对
-/
def check_b17795a7fa49_34 : Rule :=
  ⟨"罢免村民委员会成员的村民会议，应当", "有登记参加选举的村民过半数投票", "并", "经参加投票的村民过半数通过", .must⟩
theorem rule_b17795a7fa49_34 (e : Evidence) :
    review check_b17795a7fa49_34 e = .met ↔ complete check_b17795a7fa49_34 e :=
  met_iff check_b17795a7fa49_34 e
example : tests check_b17795a7fa49_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第二十条（节选）　森林防火期内，在森林防火区进行计划烧除、炼山造林、勘察、开采矿藏和各项建设工程确需野外用火的，应当经县级人民政府林业行政主管部门批准，并符合森林防火的相关规定。
同案两步履行核对
-/
def check_329dec0875f5_20 : Rule :=
  ⟨"森林防火期内，在森林防火区进行计划烧除、炼山造林、勘察、开采矿藏和各项建设工程确需野外用火的，应当", "经县级人民政府林业行政主管部门批准", "并", "符合森林防火的相关规定", .must⟩
theorem rule_329dec0875f5_20 (e : Evidence) :
    review check_329dec0875f5_20 e = .met ↔ complete check_329dec0875f5_20 e :=
  met_iff check_329dec0875f5_20 e
example : tests check_329dec0875f5_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第四十条（节选）　扑救森林火灾应当以专业扑救队伍为主要力量，不得组织残疾人、孕妇和未成年人以及其他不适宜人员参加森林火灾扑救。
同案履行及禁止核对
-/
def check_329dec0875f5_40 : Rule :=
  ⟨"扑救森林火灾应当", "以专业扑救队伍为主要力量", "不得", "组织残疾人、孕妇和未成年人以及其他不适宜人员参加森林火灾扑救", .mustNot⟩
theorem rule_329dec0875f5_40 (e : Evidence) :
    review check_329dec0875f5_40 e = .met ↔ complete check_329dec0875f5_40 e :=
  met_iff check_329dec0875f5_40 e
example : tests check_329dec0875f5_40 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第二十三条（节选）　有录用、任免国家工作人员职能的机关，应当对拟录用、任命的国家工作人员进行必要的法律知识考试，并将考试成绩作为录用、任命的重要依据之一。
同案两步履行核对
-/
def check_1b19e59470e3_23 : Rule :=
  ⟨"有录用、任免国家工作人员职能的机关，应当", "对拟录用、任命的国家工作人员进行必要的法律知识考试", "并", "将考试成绩作为录用、任命的重要依据之一", .must⟩
theorem rule_1b19e59470e3_23 (e : Evidence) :
    review check_1b19e59470e3_23 e = .met ↔ complete check_1b19e59470e3_23 e :=
  met_iff check_1b19e59470e3_23 e
example : tests check_1b19e59470e3_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第三十四条（节选）　从事家政、清洗、洗涤等服务的经营者，应当依法经营，并按约定提供服务。
同案两步履行核对
-/
def check_213c6e873c81_34 : Rule :=
  ⟨"从事家政、清洗、洗涤等服务的经营者，应当", "依法经营", "并", "按约定提供服务", .must⟩
theorem rule_213c6e873c81_34 (e : Evidence) :
    review check_213c6e873c81_34 e = .met ↔ complete check_213c6e873c81_34 e :=
  met_iff check_213c6e873c81_34 e
example : tests check_213c6e873c81_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第二十五条（节选）　从事垂钓活动应当遵守相关规定，保护渔业资源。
并列行动分别核对
-/
def check_2d2efe5c1d31_25 : Rule :=
  ⟨"从事垂钓活动应当", "遵守相关规定", "", "保护渔业资源", .must⟩
theorem rule_2d2efe5c1d31_25 (e : Evidence) :
    review check_2d2efe5c1d31_25 e = .met ↔ complete check_2d2efe5c1d31_25 e :=
  met_iff check_2d2efe5c1d31_25 e
example : tests check_2d2efe5c1d31_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第十六条（节选）　从事燃气经营活动的企业，应当依法取得燃气经营许可证，并依照许可的经营类别、区域和时限等从事燃气经营活动。
同案两步履行核对
-/
def check_945afbc0a546_16 : Rule :=
  ⟨"从事燃气经营活动的企业，应当", "依法取得燃气经营许可证", "并", "依照许可的经营类别、区域和时限等从事燃气经营活动", .must⟩
theorem rule_945afbc0a546_16 (e : Evidence) :
    review check_945afbc0a546_16 e = .met ↔ complete check_945afbc0a546_16 e :=
  met_iff check_945afbc0a546_16 e
example : tests check_945afbc0a546_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第十七条（节选）　运送垃圾、渣土、砂石和粉状（矿产）物等散体物料，应当使用密闭车辆或者采取标准篷布包裹、袋装等其他密闭措施，不得沿途抛洒、泄漏。
同案履行及禁止核对
-/
def check_b9e686adc1df_17 : Rule :=
  ⟨"运送垃圾、渣土、砂石和粉状（矿产）物等散体物料，应当", "使用密闭车辆或者采取标准篷布包裹、袋装等其他密闭措施", "不得", "沿途抛洒、泄漏", .mustNot⟩
theorem rule_b9e686adc1df_17 (e : Evidence) :
    review check_b9e686adc1df_17 e = .met ↔ complete check_b9e686adc1df_17 e :=
  met_iff check_b9e686adc1df_17 e
example : tests check_b9e686adc1df_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第三十七条（节选）　新建、改建或者扩建电力设施，需要损害农作物，砍伐树木、竹子，或者拆迁建筑物及其他设施的，电力建设企业应当依法办理相关手续，并按照国家有关规定给予一次性补偿。
同案两步履行核对
-/
def check_b5cedd6ce132_37 : Rule :=
  ⟨"新建、改建或者扩建电力设施，需要损害农作物，砍伐树木、竹子，或者拆迁建筑物及其他设施的，电力建设企业应当", "依法办理相关手续", "并", "按照国家有关规定给予一次性补偿", .must⟩
theorem rule_b5cedd6ce132_37 (e : Evidence) :
    review check_b5cedd6ce132_37 e = .met ↔ complete check_b5cedd6ce132_37 e :=
  met_iff check_b5cedd6ce132_37 e
example : tests check_b5cedd6ce132_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第三十七条（节选）　在社会信用信息披露期限内，信用主体向社会信用信息提供单位或者公共信用信息机构申请撤销公示其表彰奖励、志愿服务和慈善捐赠等信息的，社会信用信息提供单位或者公共信用信息机构应当撤销公示，不得进行披露。
同案履行及禁止核对
-/
def check_646339c1cae0_37 : Rule :=
  ⟨"在社会信用信息披露期限内，信用主体向社会信用信息提供单位或者公共信用信息机构申请撤销公示其表彰奖励、志愿服务和慈善捐赠等信息的，社会信用信息提供单位或者公共信用信息机构应当", "撤销公示", "不得", "进行披露", .mustNot⟩
theorem rule_646339c1cae0_37 (e : Evidence) :
    review check_646339c1cae0_37 e = .met ↔ complete check_646339c1cae0_37 e :=
  met_iff check_646339c1cae0_37 e
example : tests check_646339c1cae0_37 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第五十四条（节选）　绿色发展区应当开展农业高效节水示范区建设，实施节水技术改造。
并列行动分别核对
-/
def check_aa0082819e1f_54 : Rule :=
  ⟨"绿色发展区应当", "开展农业高效节水示范区建设", "", "实施节水技术改造", .must⟩
theorem rule_aa0082819e1f_54 (e : Evidence) :
    review check_aa0082819e1f_54 e = .met ↔ complete check_aa0082819e1f_54 e :=
  met_iff check_aa0082819e1f_54 e
example : tests check_aa0082819e1f_54 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第二十九条（节选）　突发事件的应急处置应当首先救助受突发事件危害的人员，并注意保障应急救援人员的生命安全。
同案两步履行核对
-/
def check_52075afc5d6d_29 : Rule :=
  ⟨"突发事件的应急处置应当", "首先救助受突发事件危害的人员", "并", "注意保障应急救援人员的生命安全", .must⟩
theorem rule_52075afc5d6d_29 (e : Evidence) :
    review check_52075afc5d6d_29 e = .met ↔ complete check_52075afc5d6d_29 e :=
  met_iff check_52075afc5d6d_29 e
example : tests check_52075afc5d6d_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第十三条（节选）　赡养人应当为老年人提供安全、适居的住房并负责维修，不得强迫老年人居住在有安全隐患或者条件低劣的房屋。
同案履行及禁止核对
-/
def check_7f478852bd49_13 : Rule :=
  ⟨"赡养人应当", "为老年人提供安全、适居的住房并负责维修", "不得", "强迫老年人居住在有安全隐患或者条件低劣的房屋", .mustNot⟩
theorem rule_7f478852bd49_13 (e : Evidence) :
    review check_7f478852bd49_13 e = .met ↔ complete check_7f478852bd49_13 e :=
  met_iff check_7f478852bd49_13 e
example : tests check_7f478852bd49_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第二十条（节选）　非物质文化遗产项目代表性传承人应当开展传承活动，培养后继人才；
并列行动分别核对
-/
def check_f5ea3bef7e3b_20 : Rule :=
  ⟨"非物质文化遗产项目代表性传承人应当", "开展传承活动", "", "培养后继人才", .must⟩
theorem rule_f5ea3bef7e3b_20 (e : Evidence) :
    review check_f5ea3bef7e3b_20 e = .met ↔ complete check_f5ea3bef7e3b_20 e :=
  met_iff check_f5ea3bef7e3b_20 e
example : tests check_f5ea3bef7e3b_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第三条（节选）　开展预防未成年人犯罪工作，应当尊重未成年人人格尊严，保护未成年人的名誉权、隐私权和个人信息等合法权益。
并列行动分别核对
-/
def check_ad2cf94bfbcd_3 : Rule :=
  ⟨"开展预防未成年人犯罪工作，应当", "尊重未成年人人格尊严", "", "保护未成年人的名誉权、隐私权和个人信息等合法权益", .must⟩
theorem rule_ad2cf94bfbcd_3 (e : Evidence) :
    review check_ad2cf94bfbcd_3 e = .met ↔ complete check_ad2cf94bfbcd_3 e :=
  met_iff check_ad2cf94bfbcd_3 e
example : tests check_ad2cf94bfbcd_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第四十四条（节选）　对正在监管场所服刑的未成年人，其父母或者其他监护人应当定期探视，并配合执行机关对其进行教育矫治。
同案两步履行核对
-/
def check_ad2cf94bfbcd_44 : Rule :=
  ⟨"对正在监管场所服刑的未成年人，其父母或者其他监护人应当", "定期探视", "并", "配合执行机关对其进行教育矫治", .must⟩
theorem rule_ad2cf94bfbcd_44 (e : Evidence) :
    review check_ad2cf94bfbcd_44 e = .met ↔ complete check_ad2cf94bfbcd_44 e :=
  met_iff check_ad2cf94bfbcd_44 e
example : tests check_ad2cf94bfbcd_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
