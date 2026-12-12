import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府可以利用乡（镇）人民政府、街道办事处的综合（便民）服务等场所，配备代办员，开展行政审批的便民服务。
许可条件与完整事项
-/
def check_674456536423_12 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .none, "利用乡（镇）人民政府、街道办事处的综合（便民）服务等场所，配备代办员，开展行政审批的便民服务"⟩
theorem rule_674456536423_12 (e : Evidence) :
    review check_674456536423_12 e = .allowed ↔ established check_674456536423_12 e :=
  established_iff check_674456536423_12 e
example : tests check_674456536423_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第六条（节选）　县级以上人民政府及其有关部门可以通过资金资助、贷款贴息以及引进风险投资等方式支持专利的运用，促进专利技术产业化。
许可条件与完整事项
-/
def check_917fbf72c0e2_6 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", .none, "通过资金资助、贷款贴息以及引进风险投资等方式支持专利的运用，促进专利技术产业化"⟩
theorem rule_917fbf72c0e2_6 (e : Evidence) :
    review check_917fbf72c0e2_6 e = .allowed ↔ established check_917fbf72c0e2_6 e :=
  established_iff check_917fbf72c0e2_6 e
example : tests check_917fbf72c0e2_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第二十七条（节选）　乡镇人民代表大会有权罢免主席、副主席，乡长、副乡长，镇长、副镇长。
行使条件与完整事项
-/
def check_adb3eff7335a_27 : Rule := ⟨.right, none, some "乡镇人民代表大会", .none, "罢免主席、副主席，乡长、副乡长，镇长、副镇长"⟩
theorem rule_adb3eff7335a_27 (e : Evidence) :
    review check_adb3eff7335a_27 e = .entitled ↔ established check_adb3eff7335a_27 e :=
  established_iff check_adb3eff7335a_27 e
example : tests check_adb3eff7335a_27 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第八条（节选）　县级以上人民政府可以通过政府购买服务、财政补贴等方式，支持经营性人力资源服务机构提供公益性人力资源服务。
许可条件与方式
-/
def check_39fb2ca919f5_8 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过政府购买服务、财政补贴等方式", "支持经营性人力资源服务机构提供公益性人力资源服务"⟩
theorem rule_39fb2ca919f5_8 (e : Evidence) :
    review check_39fb2ca919f5_8 e = .allowed ↔ established check_39fb2ca919f5_8 e :=
  established_iff check_39fb2ca919f5_8 e
example : tests check_39fb2ca919f5_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第十条（节选）　设区的市、县（市、区）人民政府可以根据当地气候、气象灾害特点、地理条件、人口密度、农业生产、交通通讯等情况，提出布设人工影响天气作业站点需求，报省气象主管机构确定。
许可条件与依据
-/
def check_996a88de39fe_10 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .basis "根据当地气候、气象灾害特点、地理条件、人口密度、农业生产、交通通讯等情况", "提出布设人工影响天气作业站点需求，报省气象主管机构确定"⟩
theorem rule_996a88de39fe_10 (e : Evidence) :
    review check_996a88de39fe_10 e = .allowed ↔ established check_996a88de39fe_10 e :=
  established_iff check_996a88de39fe_10 e
example : tests check_996a88de39fe_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第四十五条（节选）　省人民代表大会常务委员会可以确定部分承办单位，向省人民代表大会常务委员会会议报告代表建议、批评和意见办理情况；
许可条件与完整事项
-/
def check_3cdd77cc9c63_45 : Rule := ⟨.may, none, some "省人民代表大会常务委员会", .none, "确定部分承办单位，向省人民代表大会常务委员会会议报告代表建议、批评和意见办理情况"⟩
theorem rule_3cdd77cc9c63_45 (e : Evidence) :
    review check_3cdd77cc9c63_45 e = .allowed ↔ established check_3cdd77cc9c63_45 e :=
  established_iff check_3cdd77cc9c63_45 e
example : tests check_3cdd77cc9c63_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第十九条（节选）　提出议案的代表三分之二以上对议案审查报告有异议的，可以在主席团最后一次会议召开四个小时前，向主席团书面提出复议要求；
许可条件与完整事项
-/
def check_fdab52b8d9b8_19 : Rule := ⟨.may, some "提出议案的代表三分之二以上对议案审查报告有异议的", none, .none, "在主席团最后一次会议召开四个小时前，向主席团书面提出复议要求"⟩
theorem rule_fdab52b8d9b8_19 (e : Evidence) :
    review check_fdab52b8d9b8_19 e = .allowed ↔ established check_fdab52b8d9b8_19 e :=
  established_iff check_fdab52b8d9b8_19 e
example : tests check_fdab52b8d9b8_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第十条（节选）　省人民代表大会有关专门委员会、常务委员会有关工作机构可以对讨论、决定重大事项的工作提前参与，并开展专题调研、视察等活动。
许可条件与完整事项
-/
def check_d67a9f2765f5_10 : Rule := ⟨.may, none, some "省人民代表大会有关专门委员会、常务委员会有关工作机构", .none, "对讨论、决定重大事项的工作提前参与，并开展专题调研、视察等活动"⟩
theorem rule_d67a9f2765f5_10 (e : Evidence) :
    review check_d67a9f2765f5_10 e = .allowed ↔ established check_d67a9f2765f5_10 e :=
  established_iff check_d67a9f2765f5_10 e
example : tests check_d67a9f2765f5_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第四十二条（节选）　秘书长会议根据需要，可以邀请专门委员会、工作委员会、办公厅、研究室、信访局负责人参加。
许可条件与完整事项
-/
def check_091aa65d4696_42 : Rule := ⟨.may, some "秘书长会议根据需要", none, .none, "邀请专门委员会、工作委员会、办公厅、研究室、信访局负责人参加"⟩
theorem rule_091aa65d4696_42 (e : Evidence) :
    review check_091aa65d4696_42 e = .allowed ↔ established check_091aa65d4696_42 e :=
  established_iff check_091aa65d4696_42 e
example : tests check_091aa65d4696_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第二十二条（节选）　主任会议根据工作需要，可以委托专门委员会、常务委员会工作机构、办事机构起草议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_b7c33371cae0_22 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托专门委员会、常务委员会工作机构、办事机构起草议案草案，并向常务委员会会议作说明"⟩
theorem rule_b7c33371cae0_22 (e : Evidence) :
    review check_b7c33371cae0_22 e = .allowed ↔ established check_b7c33371cae0_22 e :=
  established_iff check_b7c33371cae0_22 e
example : tests check_b7c33371cae0_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第十二条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_0e2a86c0d302_12 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_0e2a86c0d302_12 (e : Evidence) :
    review check_0e2a86c0d302_12 e = .allowed ↔ established check_0e2a86c0d302_12 e :=
  established_iff check_0e2a86c0d302_12 e
example : tests check_0e2a86c0d302_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第二十一条（节选）　根据需要，代表大会会议可以举行新闻发布会、记者会。
许可条件与完整事项
-/
def check_0e2a86c0d302_21 : Rule := ⟨.may, some "根据需要", some "代表大会会议", .none, "举行新闻发布会、记者会"⟩
theorem rule_0e2a86c0d302_21 (e : Evidence) :
    review check_0e2a86c0d302_21 e = .allowed ↔ established check_0e2a86c0d302_21 e :=
  established_iff check_0e2a86c0d302_21 e
example : tests check_0e2a86c0d302_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第六十条（节选）　经主持人同意，可以适当延长发言时间。
许可条件与完整事项
-/
def check_0e2a86c0d302_60 : Rule := ⟨.may, some "经主持人同意", none, .none, "适当延长发言时间"⟩
theorem rule_0e2a86c0d302_60 (e : Evidence) :
    review check_0e2a86c0d302_60 e = .allowed ↔ established check_0e2a86c0d302_60 e :=
  established_iff check_0e2a86c0d302_60 e
example : tests check_0e2a86c0d302_60 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第三十三条（节选）　集体合同双方的上级组织可以对集体合同履行情况进行监督，对发现的问题可向劳动行政部门提出处理建议。
许可条件与完整事项
-/
def check_ba35a0ef2261_33 : Rule := ⟨.may, none, some "集体合同双方的上级组织", .none, "对集体合同履行情况进行监督，对发现的问题可向劳动行政部门提出处理建议"⟩
theorem rule_ba35a0ef2261_33 (e : Evidence) :
    review check_ba35a0ef2261_33 e = .allowed ↔ established check_ba35a0ef2261_33 e :=
  established_iff check_ba35a0ef2261_33 e
example : tests check_ba35a0ef2261_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第四十五条（节选）　县级以上人民政府可以通过盘活城市空闲土地、用好公益性用地、倡导土地复合利用、支持租赁用地等方式，保障公共体育场地设施用地。
许可条件与方式
-/
def check_87760d182a8a_45 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过盘活城市空闲土地、用好公益性用地、倡导土地复合利用、支持租赁用地等方式", "保障公共体育场地设施用地"⟩
theorem rule_87760d182a8a_45 (e : Evidence) :
    review check_87760d182a8a_45 e = .allowed ↔ established check_87760d182a8a_45 e :=
  established_iff check_87760d182a8a_45 e
example : tests check_87760d182a8a_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第二十七条（节选）　设区的市、县级人民政府可以结合实际建立供热补贴制度，为集中供热设施改造、政策性原因导致的供热成本与价格倒挂亏损等给予补贴。
许可条件与完整事项
-/
def check_e238e6cd1021_27 : Rule := ⟨.may, none, some "设区的市、县级人民政府", .none, "结合实际建立供热补贴制度，为集中供热设施改造、政策性原因导致的供热成本与价格倒挂亏损等给予补贴"⟩
theorem rule_e238e6cd1021_27 (e : Evidence) :
    review check_e238e6cd1021_27 e = .allowed ↔ established check_e238e6cd1021_27 e :=
  established_iff check_e238e6cd1021_27 e
example : tests check_e238e6cd1021_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第十条（节选）　县级以上人民政府可以通过政府首购、订购等政策措施，采购新技术、新工艺、新材料、新产品、新品种、新服务等，支持科技成果转化。
许可条件与方式
-/
def check_fdba6997c789_10 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过政府首购、订购等政策措施", "采购新技术、新工艺、新材料、新产品、新品种、新服务等，支持科技成果转化"⟩
theorem rule_fdba6997c789_10 (e : Evidence) :
    review check_fdba6997c789_10 e = .allowed ↔ established check_fdba6997c789_10 e :=
  established_iff check_fdba6997c789_10 e
example : tests check_fdba6997c789_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第六条（节选）　省、设区的市人民政府可以组织城市三级医院，对医疗服务能力薄弱的县级医疗集团进行托管，派驻管理团队和专家团队，提升县级医疗集团的管理和医疗服务能力。
许可条件与完整事项
-/
def check_1f56b77b9fd0_6 : Rule := ⟨.may, none, some "省、设区的市人民政府", .none, "组织城市三级医院，对医疗服务能力薄弱的县级医疗集团进行托管，派驻管理团队和专家团队，提升县级医疗集团的管理和医疗服务能力"⟩
theorem rule_1f56b77b9fd0_6 (e : Evidence) :
    review check_1f56b77b9fd0_6 e = .allowed ↔ established check_1f56b77b9fd0_6 e :=
  established_iff check_1f56b77b9fd0_6 e
example : tests check_1f56b77b9fd0_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第二十六条（节选）　公民、法人和其他组织可以依法申请成立为社会公众提供阅读服务的阅读志愿服务组织，为阅读障碍者、未成年人和老年人提供助读、伴读服务。
许可条件与完整事项
-/
def check_62cb0aeb1fbb_26 : Rule := ⟨.may, none, some "公民、法人和其他组织", .none, "依法申请成立为社会公众提供阅读服务的阅读志愿服务组织，为阅读障碍者、未成年人和老年人提供助读、伴读服务"⟩
theorem rule_62cb0aeb1fbb_26 (e : Evidence) :
    review check_62cb0aeb1fbb_26 e = .allowed ↔ established check_62cb0aeb1fbb_26 e :=
  established_iff check_62cb0aeb1fbb_26 e
example : tests check_62cb0aeb1fbb_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第二十九条（节选）　各级人民政府以及有关部门可以通过政府购买服务等方式，支持社会力量开展公益性阅读推广活动，提供公益性阅读服务。
许可条件与方式
-/
def check_62cb0aeb1fbb_29 : Rule := ⟨.may, none, some "各级人民政府以及有关部门", .method "通过政府购买服务等方式", "支持社会力量开展公益性阅读推广活动，提供公益性阅读服务"⟩
theorem rule_62cb0aeb1fbb_29 (e : Evidence) :
    review check_62cb0aeb1fbb_29 e = .allowed ↔ established check_62cb0aeb1fbb_29 e :=
  established_iff check_62cb0aeb1fbb_29 e
example : tests check_62cb0aeb1fbb_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第二十条（节选）　公共文化设施管理单位可以开展文化创意产品开发，取得的收入用于加强公共文化服务、继续投入文化创意产品开发等。
许可条件与完整事项
-/
def check_e37694a748cb_20 : Rule := ⟨.may, none, some "公共文化设施管理单位", .none, "开展文化创意产品开发，取得的收入用于加强公共文化服务、继续投入文化创意产品开发等"⟩
theorem rule_e37694a748cb_20 (e : Evidence) :
    review check_e37694a748cb_20 e = .allowed ↔ established check_e37694a748cb_20 e :=
  established_iff check_e37694a748cb_20 e
example : tests check_e37694a748cb_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第十四条（节选）　省主管农业机械化工作的部门可以组织对在用的特定种类农业机械产品的适用性、安全性、可靠性和售后服务状况进行调查，并向社会公布调查结果。
许可条件与完整事项
-/
def check_b56e1dea9421_14 : Rule := ⟨.may, none, some "省主管农业机械化工作的部门", .none, "组织对在用的特定种类农业机械产品的适用性、安全性、可靠性和售后服务状况进行调查，并向社会公布调查结果"⟩
theorem rule_b56e1dea9421_14 (e : Evidence) :
    review check_b56e1dea9421_14 e = .allowed ↔ established check_b56e1dea9421_14 e :=
  established_iff check_b56e1dea9421_14 e
example : tests check_b56e1dea9421_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第三十二条（节选）　县级以上人民政府可以采用贴息方式，支持金融机构向农机户和农业机械服务组织及从事农业机械科研开发、制造、销售、技术服务等企业提供贷款。
许可条件与方式
-/
def check_b56e1dea9421_32 : Rule := ⟨.may, none, some "县级以上人民政府", .method "采用贴息方式", "支持金融机构向农机户和农业机械服务组织及从事农业机械科研开发、制造、销售、技术服务等企业提供贷款"⟩
theorem rule_b56e1dea9421_32 (e : Evidence) :
    review check_b56e1dea9421_32 e = .allowed ↔ established check_b56e1dea9421_32 e :=
  established_iff check_b56e1dea9421_32 e
example : tests check_b56e1dea9421_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第十三条（节选）　省属高等院校、研究开发机构可以先行自主融资开展科研活动，省人民政府财政部门按照银行同期贷款利率对自主融资科研项目给予全额贴息。
许可条件与完整事项
-/
def check_2a89dd8dc4c4_13 : Rule := ⟨.may, none, some "省属高等院校、研究开发机构", .none, "先行自主融资开展科研活动，省人民政府财政部门按照银行同期贷款利率对自主融资科研项目给予全额贴息"⟩
theorem rule_2a89dd8dc4c4_13 (e : Evidence) :
    review check_2a89dd8dc4c4_13 e = .allowed ↔ established check_2a89dd8dc4c4_13 e :=
  established_iff check_2a89dd8dc4c4_13 e
example : tests check_2a89dd8dc4c4_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第二十三条（节选）　用人单位与劳动者协商一致，可以中止履行劳动合同。
许可条件与完整事项
-/
def check_7eb5d47f2ead_23 : Rule := ⟨.may, some "用人单位与劳动者协商一致", none, .none, "中止履行劳动合同"⟩
theorem rule_7eb5d47f2ead_23 (e : Evidence) :
    review check_7eb5d47f2ead_23 e = .allowed ↔ established check_7eb5d47f2ead_23 e :=
  established_iff check_7eb5d47f2ead_23 e
example : tests check_7eb5d47f2ead_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第二十二条（节选）　历史文化名城、名镇、街区因保护利用需要，可以根据实际情况增加城镇建设用地规模；
许可条件与完整事项
-/
def check_19d203796cb7_22 : Rule := ⟨.may, some "历史文化名城、名镇、街区因保护利用需要", none, .none, "根据实际情况增加城镇建设用地规模"⟩
theorem rule_19d203796cb7_22 (e : Evidence) :
    review check_19d203796cb7_22 e = .allowed ↔ established check_19d203796cb7_22 e :=
  established_iff check_19d203796cb7_22 e
example : tests check_19d203796cb7_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省各级人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2
原文节选
第四条（节选）　主任会议根据工作需要，可以调整专题询问议题。
许可条件与完整事项
-/
def check_a3aa5fcbd6a6_4 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "调整专题询问议题"⟩
theorem rule_a3aa5fcbd6a6_4 (e : Evidence) :
    review check_a3aa5fcbd6a6_4 e = .allowed ↔ established check_a3aa5fcbd6a6_4 e :=
  established_iff check_a3aa5fcbd6a6_4 e
example : tests check_a3aa5fcbd6a6_4 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第十二条（节选）　常务委员会可以组织人大代表旁听人民法院依法公开审理的刑事、民事、行政和减刑假释案件，以及有关案件的听证会。
许可条件与完整事项
-/
def check_2645c4bd67ee_12 : Rule := ⟨.may, none, some "常务委员会", .none, "组织人大代表旁听人民法院依法公开审理的刑事、民事、行政和减刑假释案件，以及有关案件的听证会"⟩
theorem rule_2645c4bd67ee_12 (e : Evidence) :
    review check_2645c4bd67ee_12 e = .allowed ↔ established check_2645c4bd67ee_12 e :=
  established_iff check_2645c4bd67ee_12 e
example : tests check_2645c4bd67ee_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第十六条（节选）　常务委员会根据监督工作需要，可以组织从事司法工作的人大代表以及对司法工作熟悉的人大代表组建司法工作代表小组，参与监督司法工作的有关活动，收集司法工作突出问题的信息，提出监督司法工作的建议和意见。
许可条件与完整事项
-/
def check_2645c4bd67ee_16 : Rule := ⟨.may, some "常务委员会根据监督工作需要", none, .none, "组织从事司法工作的人大代表以及对司法工作熟悉的人大代表组建司法工作代表小组，参与监督司法工作的有关活动，收集司法工作突出问题的信息，提出监督司法工作的建议和意见"⟩
theorem rule_2645c4bd67ee_16 (e : Evidence) :
    review check_2645c4bd67ee_16 e = .allowed ↔ established check_2645c4bd67ee_16 e :=
  established_iff check_2645c4bd67ee_16 e
example : tests check_2645c4bd67ee_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第十七条（节选）　常务委员会可以组建法律专家咨询小组，对司法活动中的突出问题开展理论研究，对监督司法工作的重大事项向常务委员会提出决策建议。
许可条件与完整事项
-/
def check_2645c4bd67ee_17 : Rule := ⟨.may, none, some "常务委员会", .none, "组建法律专家咨询小组，对司法活动中的突出问题开展理论研究，对监督司法工作的重大事项向常务委员会提出决策建议"⟩
theorem rule_2645c4bd67ee_17 (e : Evidence) :
    review check_2645c4bd67ee_17 e = .allowed ↔ established check_2645c4bd67ee_17 e :=
  established_iff check_2645c4bd67ee_17 e
example : tests check_2645c4bd67ee_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第十五条（节选）　村民委员会、居民委员会可以利用文化活动室、农家书屋等公共文化设施，通过设立科普橱窗和宣传栏、文艺演出、流动宣讲等形式，开展哲学社会科学普及活动。
许可条件与完整事项
-/
def check_2ea40d7bdc68_15 : Rule := ⟨.may, none, some "村民委员会、居民委员会", .none, "利用文化活动室、农家书屋等公共文化设施，通过设立科普橱窗和宣传栏、文艺演出、流动宣讲等形式，开展哲学社会科学普及活动"⟩
theorem rule_2ea40d7bdc68_15 (e : Evidence) :
    review check_2ea40d7bdc68_15 e = .allowed ↔ established check_2ea40d7bdc68_15 e :=
  established_iff check_2ea40d7bdc68_15 e
example : tests check_2ea40d7bdc68_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第七条（节选）　省人民政府生态环境主管部门可以会同有关部门，根据本省土壤环境实际情况，在国家土壤环境监测站（点）基础上，补充设置省级土壤环境监测站（点）。
许可条件与完整事项
-/
def check_a3f3f8843a0e_7 : Rule := ⟨.may, none, some "省人民政府生态环境主管部门", .none, "会同有关部门，根据本省土壤环境实际情况，在国家土壤环境监测站（点）基础上，补充设置省级土壤环境监测站（点）"⟩
theorem rule_a3f3f8843a0e_7 (e : Evidence) :
    review check_a3f3f8843a0e_7 e = .allowed ↔ established check_a3f3f8843a0e_7 e :=
  established_iff check_a3f3f8843a0e_7 e
example : tests check_a3f3f8843a0e_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第八条（节选）　省、设区的市人民政府可以组织生态环境、农业农村、自然资源以及其他有关部门以农用地、重点行业企业用地等为重点，开展土壤污染状况详查。
许可条件与完整事项
-/
def check_a3f3f8843a0e_8 : Rule := ⟨.may, none, some "省、设区的市人民政府", .none, "组织生态环境、农业农村、自然资源以及其他有关部门以农用地、重点行业企业用地等为重点，开展土壤污染状况详查"⟩
theorem rule_a3f3f8843a0e_8 (e : Evidence) :
    review check_a3f3f8843a0e_8 e = .allowed ↔ established check_a3f3f8843a0e_8 e :=
  established_iff check_a3f3f8843a0e_8 e
example : tests check_a3f3f8843a0e_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第十四条（节选）　根据区域协调发展的需要，设区的市的人民代表大会及其常务委员会可以协同制定地方性法规。
许可条件与完整事项
-/
def check_5801dd930fe3_14 : Rule := ⟨.may, some "根据区域协调发展的需要", some "设区的市的人民代表大会及其常务委员会", .none, "协同制定地方性法规"⟩
theorem rule_5801dd930fe3_14 (e : Evidence) :
    review check_5801dd930fe3_14 e = .allowed ↔ established check_5801dd930fe3_14 e :=
  established_iff check_5801dd930fe3_14 e
example : tests check_5801dd930fe3_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第二十三条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_5801dd930fe3_23 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_5801dd930fe3_23 (e : Evidence) :
    review check_5801dd930fe3_23 e = .allowed ↔ established check_5801dd930fe3_23 e :=
  established_iff check_5801dd930fe3_23 e
example : tests check_5801dd930fe3_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第六十六条（节选）　法制委员会审议时，可以邀请其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议，发表意见。
许可条件与完整事项
-/
def check_5801dd930fe3_66 : Rule := ⟨.may, some "法制委员会审议时", none, .none, "邀请其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议，发表意见"⟩
theorem rule_5801dd930fe3_66 (e : Evidence) :
    review check_5801dd930fe3_66 e = .allowed ↔ established check_5801dd930fe3_66 e :=
  established_iff check_5801dd930fe3_66 e
example : tests check_5801dd930fe3_66 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第三十八条（节选）　乡（镇）人民政府、村民委员会可以利用闲置村舍房屋，建立再生资源服务站点，采取现金回馈、积分奖励、实物兑换等方式，鼓励村民参与生活垃圾分类。
许可条件与完整事项
-/
def check_87fdbc05e6f0_38 : Rule := ⟨.may, none, some "乡（镇）人民政府、村民委员会", .none, "利用闲置村舍房屋，建立再生资源服务站点，采取现金回馈、积分奖励、实物兑换等方式，鼓励村民参与生活垃圾分类"⟩
theorem rule_87fdbc05e6f0_38 (e : Evidence) :
    review check_87fdbc05e6f0_38 e = .allowed ↔ established check_87fdbc05e6f0_38 e :=
  established_iff check_87fdbc05e6f0_38 e
example : tests check_87fdbc05e6f0_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第三十一条（节选）　县级以上人民政府可以采取资金奖补、信贷支持等方式，鼓励产权所有人自主更新老旧小区、老旧商业楼宇、老旧厂房等空间。
许可条件与方式
-/
def check_4f5332f62436_31 : Rule := ⟨.may, none, some "县级以上人民政府", .method "采取资金奖补、信贷支持等方式", "鼓励产权所有人自主更新老旧小区、老旧商业楼宇、老旧厂房等空间"⟩
theorem rule_4f5332f62436_31 (e : Evidence) :
    review check_4f5332f62436_31 e = .allowed ↔ established check_4f5332f62436_31 e :=
  established_iff check_4f5332f62436_31 e
example : tests check_4f5332f62436_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第二十二条（节选）　中外合资经营企业工会、中外合作经营企业工会可以通过职工代表大会（职工大会）或其他形式，组织和代表职工参与企业的民主管理。
许可条件与方式
-/
def check_0fb94d727ff2_22 : Rule := ⟨.may, none, some "中外合资经营企业工会、中外合作经营企业工会", .method "通过职工代表大会（职工大会）或其他形式", "组织和代表职工参与企业的民主管理"⟩
theorem rule_0fb94d727ff2_22 (e : Evidence) :
    review check_0fb94d727ff2_22 e = .allowed ↔ established check_0fb94d727ff2_22 e :=
  established_iff check_0fb94d727ff2_22 e
example : tests check_0fb94d727ff2_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第二十五条（节选）　县级以上人民政府可以通过购买服务、以租代建、政府与社会资本合作等方式，鼓励大数据产业发展。
许可条件与方式
-/
def check_353f3def5c6e_25 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过购买服务、以租代建、政府与社会资本合作等方式", "鼓励大数据产业发展"⟩
theorem rule_353f3def5c6e_25 (e : Evidence) :
    review check_353f3def5c6e_25 e = .allowed ↔ established check_353f3def5c6e_25 e :=
  established_iff check_353f3def5c6e_25 e
example : tests check_353f3def5c6e_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第二十七条（节选）　政府有关部门可以依法组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计，发现问题及时督促整改。
许可条件与完整事项
-/
def check_3db002981768_27 : Rule := ⟨.may, none, some "政府有关部门", .none, "依法组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计，发现问题及时督促整改"⟩
theorem rule_3db002981768_27 (e : Evidence) :
    review check_3db002981768_27 e = .allowed ↔ established check_3db002981768_27 e :=
  established_iff check_3db002981768_27 e
example : tests check_3db002981768_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第十四条（节选）　提出质询案的代表有权参加答复会议，发表意见。
行使条件与完整事项
-/
def check_7c3410b654ad_14 : Rule := ⟨.right, none, some "提出质询案的代表", .none, "参加答复会议，发表意见"⟩
theorem rule_7c3410b654ad_14 (e : Evidence) :
    review check_7c3410b654ad_14 e = .entitled ↔ established check_7c3410b654ad_14 e :=
  established_iff check_7c3410b654ad_14 e
example : tests check_7c3410b654ad_14 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第十一条（节选）　农民技术人员经考核符合条件的，可以按照有关规定授予相应的技术职称，并发给职称证书。
许可条件与完整事项
-/
def check_fee73ff7866d_11 : Rule := ⟨.may, some "农民技术人员经考核符合条件的", none, .none, "按照有关规定授予相应的技术职称，并发给职称证书"⟩
theorem rule_fee73ff7866d_11 (e : Evidence) :
    review check_fee73ff7866d_11 e = .allowed ↔ established check_fee73ff7866d_11 e :=
  established_iff check_fee73ff7866d_11 e
example : tests check_fee73ff7866d_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第二十五条（节选）　省人民代表大会常务委员会根据需要，可以委托设区的市人民代表大会常务委员会对有关法律、法规在本行政区域内的实施情况进行检查。
许可条件与完整事项
-/
def check_3b4db355cb08_25 : Rule := ⟨.may, some "省人民代表大会常务委员会根据需要", none, .none, "委托设区的市人民代表大会常务委员会对有关法律、法规在本行政区域内的实施情况进行检查"⟩
theorem rule_3b4db355cb08_25 (e : Evidence) :
    review check_3b4db355cb08_25 e = .allowed ↔ established check_3b4db355cb08_25 e :=
  established_iff check_3b4db355cb08_25 e
example : tests check_3b4db355cb08_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第三十三条（节选）　主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
许可条件与完整事项
-/
def check_3b4db355cb08_33 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议"⟩
theorem rule_3b4db355cb08_33 (e : Evidence) :
    review check_3b4db355cb08_33 e = .allowed ↔ established check_3b4db355cb08_33 e :=
  established_iff check_3b4db355cb08_33 e
example : tests check_3b4db355cb08_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第三十五条（节选）　企业、行业协会、工会可以就保障新就业形态女性劳动者权益开展集体协商，依法合理确定劳动和休息时间、劳动报酬、社会保险、健康体检等待遇标准。
许可条件与完整事项
-/
def check_fac3b17b4d69_35 : Rule := ⟨.may, none, some "企业、行业协会、工会", .none, "就保障新就业形态女性劳动者权益开展集体协商，依法合理确定劳动和休息时间、劳动报酬、社会保险、健康体检等待遇标准"⟩
theorem rule_fac3b17b4d69_35 (e : Evidence) :
    review check_fac3b17b4d69_35 e = .allowed ↔ established check_fac3b17b4d69_35 e :=
  established_iff check_fac3b17b4d69_35 e
example : tests check_fac3b17b4d69_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第六十一条（节选）　用人单位侵害女职工劳动和社会保障权益的，人力资源和社会保障部门可以联合工会、妇女联合会约谈用人单位，依法监督并要求其限期纠正。
许可条件与完整事项
-/
def check_fac3b17b4d69_61 : Rule := ⟨.may, some "用人单位侵害女职工劳动和社会保障权益的", some "人力资源和社会保障部门", .none, "联合工会、妇女联合会约谈用人单位，依法监督并要求其限期纠正"⟩
theorem rule_fac3b17b4d69_61 (e : Evidence) :
    review check_fac3b17b4d69_61 e = .allowed ↔ established check_fac3b17b4d69_61 e :=
  established_iff check_fac3b17b4d69_61 e
example : tests check_fac3b17b4d69_61 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第十八条（节选）　建设工程单位可以聘请具有相应资质的建设工程勘察、设计单位，对承包单位提交的建设工程勘察、设计文件进行咨询。
许可条件与完整事项
-/
def check_b38087747f40_18 : Rule := ⟨.may, none, some "建设工程单位", .none, "聘请具有相应资质的建设工程勘察、设计单位，对承包单位提交的建设工程勘察、设计文件进行咨询"⟩
theorem rule_b38087747f40_18 (e : Evidence) :
    review check_b38087747f40_18 e = .allowed ↔ established check_b38087747f40_18 e :=
  established_iff check_b38087747f40_18 e
example : tests check_b38087747f40_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第十二条（节选）　县级以上人民政府及其有关部门可以采取人员培训、项目指导、提供办公场地、资金支持等方式，支持初创期慈善组织的发展。
许可条件与方式
-/
def check_62dfd32adbe0_12 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", .method "采取人员培训、项目指导、提供办公场地、资金支持等方式", "支持初创期慈善组织的发展"⟩
theorem rule_62dfd32adbe0_12 (e : Evidence) :
    review check_62dfd32adbe0_12 e = .allowed ↔ established check_62dfd32adbe0_12 e :=
  established_iff check_62dfd32adbe0_12 e
example : tests check_62dfd32adbe0_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第二十三条（节选）　县级以上机关事务管理部门可以根据当地实际，会同财政部门建立公物仓，对本级机关闲置、待处置、超标准配置和临时机构的资产等实行统一管理，加强修复性使用和调剂共享。
许可条件与依据
-/
def check_4f43aa8b1966_23 : Rule := ⟨.may, none, some "县级以上机关事务管理部门", .basis "根据当地实际", "会同财政部门建立公物仓，对本级机关闲置、待处置、超标准配置和临时机构的资产等实行统一管理，加强修复性使用和调剂共享"⟩
theorem rule_4f43aa8b1966_23 (e : Evidence) :
    review check_4f43aa8b1966_23 e = .allowed ↔ established check_4f43aa8b1966_23 e :=
  established_iff check_4f43aa8b1966_23 e
example : tests check_4f43aa8b1966_23 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第二十二条（节选）　社会团体可以通过自律公约等方式，推动团体标准的应用与推广。
许可条件与方式
-/
def check_53ed42c2849c_22 : Rule := ⟨.may, none, some "社会团体", .method "通过自律公约等方式", "推动团体标准的应用与推广"⟩
theorem rule_53ed42c2849c_22 (e : Evidence) :
    review check_53ed42c2849c_22 e = .allowed ↔ established check_53ed42c2849c_22 e :=
  established_iff check_53ed42c2849c_22 e
example : tests check_53ed42c2849c_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第二十五条（节选）　省、设区的市人民政府标准化行政主管部门可以委托有资质的第三方机构，开展地方标准实施效果评估。
许可条件与完整事项
-/
def check_53ed42c2849c_25 : Rule := ⟨.may, none, some "省、设区的市人民政府标准化行政主管部门", .none, "委托有资质的第三方机构，开展地方标准实施效果评估"⟩
theorem rule_53ed42c2849c_25 (e : Evidence) :
    review check_53ed42c2849c_25 e = .allowed ↔ established check_53ed42c2849c_25 e :=
  established_iff check_53ed42c2849c_25 e
example : tests check_53ed42c2849c_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第十三条（节选）　省人民政府有关部门经省档案主管部门同意，可以制定本系统专业档案的具体管理制度和办法。
许可条件与完整事项
-/
def check_41982529919a_13 : Rule := ⟨.may, some "省人民政府有关部门经省档案主管部门同意", none, .none, "制定本系统专业档案的具体管理制度和办法"⟩
theorem rule_41982529919a_13 (e : Evidence) :
    review check_41982529919a_13 e = .allowed ↔ established check_41982529919a_13 e :=
  established_iff check_41982529919a_13 e
example : tests check_41982529919a_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第八条（节选）　省人民政府建设主管部门可以根据国家制定、公布的民用建筑节能技术、工艺、材料、设备推广使用目录和本省实际，制定本省推广使用的补充目录。
许可条件与依据
-/
def check_fe8bf1208709_8 : Rule := ⟨.may, none, some "省人民政府建设主管部门", .basis "根据国家制定、公布的民用建筑节能技术、工艺、材料、设备推广使用目录和本省实际", "制定本省推广使用的补充目录"⟩
theorem rule_fe8bf1208709_8 (e : Evidence) :
    review check_fe8bf1208709_8 e = .allowed ↔ established check_fe8bf1208709_8 e :=
  established_iff check_fe8bf1208709_8 e
example : tests check_fe8bf1208709_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第十一条（节选）　水工程管理单位可以利用本工程管理范围内的水土资源和设备、技术力量，开展综合经营。
许可条件与完整事项
-/
def check_3de1d05ccfc0_11 : Rule := ⟨.may, none, some "水工程管理单位", .none, "利用本工程管理范围内的水土资源和设备、技术力量，开展综合经营"⟩
theorem rule_3de1d05ccfc0_11 (e : Evidence) :
    review check_3de1d05ccfc0_11 e = .allowed ↔ established check_3de1d05ccfc0_11 e :=
  established_iff check_3de1d05ccfc0_11 e
example : tests check_3de1d05ccfc0_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第十六条（节选）　设区的市人民政府根据本行政区域实际情况，可以调整申请法律援助的经济困难标准，扩大受援人范围。
许可条件与完整事项
-/
def check_5b0efa5aada2_16 : Rule := ⟨.may, some "设区的市人民政府根据本行政区域实际情况", none, .none, "调整申请法律援助的经济困难标准，扩大受援人范围"⟩
theorem rule_5b0efa5aada2_16 (e : Evidence) :
    review check_5b0efa5aada2_16 e = .allowed ↔ established check_5b0efa5aada2_16 e :=
  established_iff check_5b0efa5aada2_16 e
example : tests check_5b0efa5aada2_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第八条（节选）　消费者有权对侵犯消费者合法权益的行为进行投诉、举报，对消费者权益保护工作提出意见和建议。
行使条件与完整事项
-/
def check_1e40c6ff9d63_8 : Rule := ⟨.right, none, some "消费者", .none, "对侵犯消费者合法权益的行为进行投诉、举报，对消费者权益保护工作提出意见和建议"⟩
theorem rule_1e40c6ff9d63_8 (e : Evidence) :
    review check_1e40c6ff9d63_8 e = .entitled ↔ established check_1e40c6ff9d63_8 e :=
  established_iff check_1e40c6ff9d63_8 e
example : tests check_1e40c6ff9d63_8 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第三十九条（节选）　各级人民政府及有关部门可以依法通过政府购买服务的方式，委托符合条件的物业服务企业开展社区治理、公共事务和居（村）民服务等。
许可条件与完整事项
-/
def check_17b1f4937134_39 : Rule := ⟨.may, none, some "各级人民政府及有关部门", .none, "依法通过政府购买服务的方式，委托符合条件的物业服务企业开展社区治理、公共事务和居（村）民服务等"⟩
theorem rule_17b1f4937134_39 (e : Evidence) :
    review check_17b1f4937134_39 e = .allowed ↔ established check_17b1f4937134_39 e :=
  established_iff check_17b1f4937134_39 e
example : tests check_17b1f4937134_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第二十五条（节选）　县级以上人民政府可以按照国家有关规定制定守信激励措施清单，并定期更新。
许可条件与完整事项
-/
def check_6a9c7b1d79ed_25 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "按照国家有关规定制定守信激励措施清单，并定期更新"⟩
theorem rule_6a9c7b1d79ed_25 (e : Evidence) :
    review check_6a9c7b1d79ed_25 e = .allowed ↔ established check_6a9c7b1d79ed_25 e :=
  established_iff check_6a9c7b1d79ed_25 e
example : tests check_6a9c7b1d79ed_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第十一条（节选）　县（市、区）人民政府可以通过改建、扩建、置换等方式，将农村闲置的办公用房、校舍等，用于建设社区居家养老服务设施。
许可条件与方式
-/
def check_c63211af4537_11 : Rule := ⟨.may, none, some "县（市、区）人民政府", .method "通过改建、扩建、置换等方式", "将农村闲置的办公用房、校舍等，用于建设社区居家养老服务设施"⟩
theorem rule_c63211af4537_11 (e : Evidence) :
    review check_c63211af4537_11 e = .allowed ↔ established check_c63211af4537_11 e :=
  established_iff check_c63211af4537_11 e
example : tests check_c63211af4537_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第十五条（节选）　高等学校可以整合校内资源，建设科技产业培育和实施科技成果转化的各类基地，并提供专业技术指导和企业孵化服务。
许可条件与完整事项
-/
def check_e0be0ffad8fe_15 : Rule := ⟨.may, none, some "高等学校", .none, "整合校内资源，建设科技产业培育和实施科技成果转化的各类基地，并提供专业技术指导和企业孵化服务"⟩
theorem rule_e0be0ffad8fe_15 (e : Evidence) :
    review check_e0be0ffad8fe_15 e = .allowed ↔ established check_e0be0ffad8fe_15 e :=
  established_iff check_e0be0ffad8fe_15 e
example : tests check_e0be0ffad8fe_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第二十六条（节选）　县级以上人民政府可以设立经济林发展引导基金，利用市场融资功能，支持经济林发展。
许可条件与完整事项
-/
def check_9ec36233b1da_26 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "设立经济林发展引导基金，利用市场融资功能，支持经济林发展"⟩
theorem rule_9ec36233b1da_26 (e : Evidence) :
    review check_9ec36233b1da_26 e = .allowed ↔ established check_9ec36233b1da_26 e :=
  established_iff check_9ec36233b1da_26 e
example : tests check_9ec36233b1da_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第八条（节选）　国家级开发区根据统计任务需要，可以设置统计机构，配备与统计任务相适应的统计人员，负责开发区统计工作。
许可条件与完整事项
-/
def check_53e5fc70fc1e_8 : Rule := ⟨.may, some "国家级开发区根据统计任务需要", none, .none, "设置统计机构，配备与统计任务相适应的统计人员，负责开发区统计工作"⟩
theorem rule_53e5fc70fc1e_8 (e : Evidence) :
    review check_53e5fc70fc1e_8 e = .allowed ↔ established check_53e5fc70fc1e_8 e :=
  established_iff check_53e5fc70fc1e_8 e
example : tests check_53e5fc70fc1e_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第九条（节选）　企业、事业单位和其他组织根据统计任务需要，可以设置统计机构，配备统计人员，负责本单位统计工作。
许可条件与完整事项
-/
def check_53e5fc70fc1e_9 : Rule := ⟨.may, some "企业、事业单位和其他组织根据统计任务需要", none, .none, "设置统计机构，配备统计人员，负责本单位统计工作"⟩
theorem rule_53e5fc70fc1e_9 (e : Evidence) :
    review check_53e5fc70fc1e_9 e = .allowed ↔ established check_53e5fc70fc1e_9 e :=
  established_iff check_53e5fc70fc1e_9 e
example : tests check_53e5fc70fc1e_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第二十七条（节选）　县级以上人民政府统计机构经同级人民政府同意，可以约谈未严格履行统计工作职责的下级人民政府负责人，并责令限期改正。
许可条件与完整事项
-/
def check_53e5fc70fc1e_27 : Rule := ⟨.may, some "县级以上人民政府统计机构经同级人民政府同意", none, .none, "约谈未严格履行统计工作职责的下级人民政府负责人，并责令限期改正"⟩
theorem rule_53e5fc70fc1e_27 (e : Evidence) :
    review check_53e5fc70fc1e_27 e = .allowed ↔ established check_53e5fc70fc1e_27 e :=
  established_iff check_53e5fc70fc1e_27 e
example : tests check_53e5fc70fc1e_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第三十五条（节选）　设区的市、县(市)人民政府可以依据本地实际情况制定其他扶持政策。
许可条件与完整事项
-/
def check_604cbc00275b_35 : Rule := ⟨.may, none, some "设区的市、县(市)人民政府", .none, "依据本地实际情况制定其他扶持政策"⟩
theorem rule_604cbc00275b_35 (e : Evidence) :
    review check_604cbc00275b_35 e = .allowed ↔ established check_604cbc00275b_35 e :=
  established_iff check_604cbc00275b_35 e
example : tests check_604cbc00275b_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第十二条（节选）　县级以上人民政府根据行政管理需要，可以组织相关行政执法机关联合执法并明确牵头单位。
许可条件与完整事项
-/
def check_c7eb78371378_12 : Rule := ⟨.may, some "县级以上人民政府根据行政管理需要", none, .none, "组织相关行政执法机关联合执法并明确牵头单位"⟩
theorem rule_c7eb78371378_12 (e : Evidence) :
    review check_c7eb78371378_12 e = .allowed ↔ established check_c7eb78371378_12 e :=
  established_iff check_c7eb78371378_12 e
example : tests check_c7eb78371378_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第十七条（节选）　省邮政管理机构可以根据本省实际，对省内邮件寄递的全程时限作出适当调整。
许可条件与依据
-/
def check_0a109722ec7b_17 : Rule := ⟨.may, none, some "省邮政管理机构", .basis "根据本省实际", "对省内邮件寄递的全程时限作出适当调整"⟩
theorem rule_0a109722ec7b_17 (e : Evidence) :
    review check_0a109722ec7b_17 e = .allowed ↔ established check_0a109722ec7b_17 e :=
  established_iff check_0a109722ec7b_17 e
example : tests check_0a109722ec7b_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第三十一条（节选）　居民委员会、村民委员会可以根据需要组织防灾救助志愿者队伍，发生地震时实施救援活动。
许可条件与完整事项
-/
def check_b45f786b6136_31 : Rule := ⟨.may, none, some "居民委员会、村民委员会", .none, "根据需要组织防灾救助志愿者队伍，发生地震时实施救援活动"⟩
theorem rule_b45f786b6136_31 (e : Evidence) :
    review check_b45f786b6136_31 e = .allowed ↔ established check_b45f786b6136_31 e :=
  established_iff check_b45f786b6136_31 e
example : tests check_b45f786b6136_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第十二条（节选）　县级以上人民代表大会有关专门委员会、常务委员会有关工作机构可以组织本级人大代表、专家，对本级预算编制工作情况进行调研。
许可条件与完整事项
-/
def check_b4b156ea0d40_12 : Rule := ⟨.may, none, some "县级以上人民代表大会有关专门委员会、常务委员会有关工作机构", .none, "组织本级人大代表、专家，对本级预算编制工作情况进行调研"⟩
theorem rule_b4b156ea0d40_12 (e : Evidence) :
    review check_b4b156ea0d40_12 e = .allowed ↔ established check_b4b156ea0d40_12 e :=
  established_iff check_b4b156ea0d40_12 e
example : tests check_b4b156ea0d40_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第二十七条（节选）　县级以上人民代表大会常务委员会可以通过听取专项工作报告、开展专题调研、组织人大代表视察、专题询问等方式，跟踪监督政府债券的发行和资金使用情况。
许可条件与方式
-/
def check_b4b156ea0d40_27 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .method "通过听取专项工作报告、开展专题调研、组织人大代表视察、专题询问等方式", "跟踪监督政府债券的发行和资金使用情况"⟩
theorem rule_b4b156ea0d40_27 (e : Evidence) :
    review check_b4b156ea0d40_27 e = .allowed ↔ established check_b4b156ea0d40_27 e :=
  established_iff check_b4b156ea0d40_27 e
example : tests check_b4b156ea0d40_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第九条（节选）　县级以上人民政府可以按照省人民政府批准的《山西省风景名胜区体系规划》，组织对本行政区域内尚未纳入风景名胜区管理的风景名胜资源进行调查，并根据具体情况，做好申请设立风景名胜区的工作。
许可条件与完整事项
-/
def check_3b799e172a21_9 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "按照省人民政府批准的《山西省风景名胜区体系规划》，组织对本行政区域内尚未纳入风景名胜区管理的风景名胜资源进行调查，并根据具体情况，做好申请设立风景名胜区的工作"⟩
theorem rule_3b799e172a21_9 (e : Evidence) :
    review check_3b799e172a21_9 e = .allowed ↔ established check_3b799e172a21_9 e :=
  established_iff check_3b799e172a21_9 e
example : tests check_3b799e172a21_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
