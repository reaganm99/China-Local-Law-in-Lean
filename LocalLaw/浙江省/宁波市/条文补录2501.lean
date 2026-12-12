import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第十六条（节选）　度假区内的建设项目，应当依法执行环境影响评价制度。
行动合法性核对
-/
def check_12f93dcd5b03_16 : Rule := ⟨"度假区内的建设项目，", .lawful, "依法", "执行环境影响评价制度"⟩
theorem rule_12f93dcd5b03_16 (e : Evidence) :
    review check_12f93dcd5b03_16 e = .met ↔ fulfilled check_12f93dcd5b03_16 e :=
  met_iff check_12f93dcd5b03_16 e
example : tests check_12f93dcd5b03_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第十一条（节选）　在保税区设立内资企业，具备条件的，工商行政管理部门应当依法予以登记。
行动合法性核对
-/
def check_c92b2b524862_11 : Rule := ⟨"在保税区设立内资企业，具备条件的，工商行政管理部门", .lawful, "依法", "予以登记"⟩
theorem rule_c92b2b524862_11 (e : Evidence) :
    review check_c92b2b524862_11 e = .met ↔ fulfilled check_c92b2b524862_11 e :=
  met_iff check_c92b2b524862_11 e
example : tests check_c92b2b524862_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第二十一条（节选）　新建、改建、扩建向余姚江排放污染物的各类建设项目应当严格执行环境影响评价制度。
办理程度核对
-/
def check_9ffaadf3ac04_21 : Rule := ⟨"新建、改建、扩建向余姚江排放污染物的各类建设项目", .quality, "严格", "执行环境影响评价制度"⟩
theorem rule_9ffaadf3ac04_21 (e : Evidence) :
    review check_9ffaadf3ac04_21 e = .met ↔ fulfilled check_9ffaadf3ac04_21 e :=
  met_iff check_9ffaadf3ac04_21 e
example : tests check_9ffaadf3ac04_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第九条（节选）　设置无线通信基站应当依法实行环境影响评价。
行动合法性核对
-/
def check_ee8ab006d478_9 : Rule := ⟨"设置无线通信基站", .lawful, "依法", "实行环境影响评价"⟩
theorem rule_ee8ab006d478_9 (e : Evidence) :
    review check_ee8ab006d478_9 e = .met ↔ fulfilled check_ee8ab006d478_9 e :=
  met_iff check_ee8ab006d478_9 e
example : tests check_ee8ab006d478_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第十五条（节选）　建设全民健身设施，应当充分考虑未成年人、老年人、残疾人等群体的特殊要求，
办理程度核对
-/
def check_9278970dc434_15 : Rule := ⟨"建设全民健身设施，", .quality, "充分", "考虑未成年人、老年人、残疾人等群体的特殊要求"⟩
theorem rule_9278970dc434_15 (e : Evidence) :
    review check_9278970dc434_15 e = .met ↔ fulfilled check_9278970dc434_15 e :=
  met_iff check_9278970dc434_15 e
example : tests check_9278970dc434_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第十三条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与地方性法规草案起草工作。
行动时效性核对
-/
def check_ff1c158752a9_13 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与地方性法规草案起草工作"⟩
theorem rule_ff1c158752a9_13 (e : Evidence) :
    review check_ff1c158752a9_13 e = .met ↔ fulfilled check_ff1c158752a9_13 e :=
  met_iff check_ff1c158752a9_13 e
example : tests check_ff1c158752a9_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第二十四条（节选）　镇（乡）人民政府、街道办事处应当按照职责做好免费健康体检的组织协调等工作。
行动与明示依据核对
-/
def check_13ec7d6d111d_24 : Rule := ⟨"镇（乡）人民政府、街道办事处", .reference, "按照职责", "做好免费健康体检的组织协调等工作"⟩
theorem rule_13ec7d6d111d_24 (e : Evidence) :
    review check_13ec7d6d111d_24 e = .met ↔ fulfilled check_13ec7d6d111d_24 e :=
  met_iff check_13ec7d6d111d_24 e
example : tests check_13ec7d6d111d_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第二十六条（节选）　乡镇卫生院应当按照规定提供住院服务，
行动与明示依据核对
-/
def check_13ec7d6d111d_26 : Rule := ⟨"乡镇卫生院", .reference, "按照规定", "提供住院服务"⟩
theorem rule_13ec7d6d111d_26 (e : Evidence) :
    review check_13ec7d6d111d_26 e = .met ↔ fulfilled check_13ec7d6d111d_26 e :=
  met_iff check_13ec7d6d111d_26 e
example : tests check_13ec7d6d111d_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第二十七条（节选）　市经济和信息化、发展和改革、城乡规划、国土资源和环境保护等主管部门应当逐步优化产业布局，
办理程度核对
-/
def check_32273f68a95a_27 : Rule := ⟨"市经济和信息化、发展和改革、城乡规划、国土资源和环境保护等主管部门", .quality, "逐步", "优化产业布局"⟩
theorem rule_32273f68a95a_27 (e : Evidence) :
    review check_32273f68a95a_27 e = .met ↔ fulfilled check_32273f68a95a_27 e :=
  met_iff check_32273f68a95a_27 e
example : tests check_32273f68a95a_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第三十五条（节选）　已建成码头应当逐步实施岸基供电设施改造。
办理程度核对
-/
def check_32273f68a95a_35 : Rule := ⟨"已建成码头", .quality, "逐步", "实施岸基供电设施改造"⟩
theorem rule_32273f68a95a_35 (e : Evidence) :
    review check_32273f68a95a_35 e = .met ↔ fulfilled check_32273f68a95a_35 e :=
  met_iff check_32273f68a95a_35 e
example : tests check_32273f68a95a_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第二十条（节选）　市政设施养护和维修经费应当依法纳入地方财政预算。
行动合法性核对
-/
def check_d9814042bbfa_20 : Rule := ⟨"市政设施养护和维修经费", .lawful, "依法", "纳入地方财政预算"⟩
theorem rule_d9814042bbfa_20 (e : Evidence) :
    review check_d9814042bbfa_20 e = .met ↔ fulfilled check_d9814042bbfa_20 e :=
  met_iff check_d9814042bbfa_20 e
example : tests check_d9814042bbfa_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第二十六条（节选）　对获得最低生活保障的家庭和其他符合规定条件的家庭，其有线电视基本服务费应当按照规定予以减免。
行动与明示依据核对
-/
def check_645e77e2a964_26 : Rule := ⟨"对获得最低生活保障的家庭和其他符合规定条件的家庭，其有线电视基本服务费", .reference, "按照规定", "予以减免"⟩
theorem rule_645e77e2a964_26 (e : Evidence) :
    review check_645e77e2a964_26 e = .met ↔ fulfilled check_645e77e2a964_26 e :=
  met_iff check_645e77e2a964_26 e
example : tests check_645e77e2a964_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第六条（节选）　市和江北区规划、建设、文物、城市管理、环境保护、国土资源等主管部门及慈城镇人民政府，应当按照各自职责做好慈城古县城的保护和监督管理工作。
行动与明示依据核对
-/
def check_8d7238f19493_6 : Rule := ⟨"市和江北区规划、建设、文物、城市管理、环境保护、国土资源等主管部门及慈城镇人民政府，", .reference, "按照各自职责", "做好慈城古县城的保护和监督管理工作"⟩
theorem rule_8d7238f19493_6 (e : Evidence) :
    review check_8d7238f19493_6 e = .met ↔ fulfilled check_8d7238f19493_6 e :=
  met_iff check_8d7238f19493_6 e
example : tests check_8d7238f19493_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第十九条（节选）　对原有的通讯、电力、有线电视等空中管线，有关单位应当逐步改造、入地埋设。
办理程度核对
-/
def check_8d7238f19493_19 : Rule := ⟨"对原有的通讯、电力、有线电视等空中管线，有关单位", .quality, "逐步", "改造、入地埋设"⟩
theorem rule_8d7238f19493_19 (e : Evidence) :
    review check_8d7238f19493_19 e = .met ↔ fulfilled check_8d7238f19493_19 e :=
  met_iff check_8d7238f19493_19 e
example : tests check_8d7238f19493_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第四条（节选）　市和区（县、市）人民政府及其行政管理部门、镇（乡）人民政府、街道办事处应当按照各自职责做好文明行为促进工作。
行动与明示依据核对
-/
def check_c76c2ac3b521_4 : Rule := ⟨"市和区（县、市）人民政府及其行政管理部门、镇（乡）人民政府、街道办事处", .reference, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_c76c2ac3b521_4 (e : Evidence) :
    review check_c76c2ac3b521_4 e = .met ↔ fulfilled check_c76c2ac3b521_4 e :=
  met_iff check_c76c2ac3b521_4 e
example : tests check_c76c2ac3b521_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第二十二条（节选）　无居民海岛利用人应当按国家、省有关规定采取措施，
行动与明示依据核对
-/
def check_f9bcf2b6665a_22 : Rule := ⟨"无居民海岛利用人", .reference, "按国家、省有关规定", "采取措施"⟩
theorem rule_f9bcf2b6665a_22 (e : Evidence) :
    review check_f9bcf2b6665a_22 e = .met ↔ fulfilled check_f9bcf2b6665a_22 e :=
  met_iff check_f9bcf2b6665a_22 e
example : tests check_f9bcf2b6665a_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第二十五条（节选）　教育行政部门、劳动和社会保障行政部门应当按照各自职责加强对民办学校的日常监督，
行动与明示依据核对
-/
def check_3ee3c60b51c1_25 : Rule := ⟨"教育行政部门、劳动和社会保障行政部门", .reference, "按照各自职责", "加强对民办学校的日常监督"⟩
theorem rule_3ee3c60b51c1_25 (e : Evidence) :
    review check_3ee3c60b51c1_25 e = .met ↔ fulfilled check_3ee3c60b51c1_25 e :=
  met_iff check_3ee3c60b51c1_25 e
example : tests check_3ee3c60b51c1_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第二十七条（节选）　城市规划和建设应当合理利用大气污染物扩散气象条件，
办理程度核对
-/
def check_ef22c24a3374_27 : Rule := ⟨"城市规划和建设", .quality, "合理", "利用大气污染物扩散气象条件"⟩
theorem rule_ef22c24a3374_27 (e : Evidence) :
    review check_ef22c24a3374_27 e = .met ↔ fulfilled check_ef22c24a3374_27 e :=
  met_iff check_ef22c24a3374_27 e
example : tests check_ef22c24a3374_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第十条（节选）　有接受教育能力的公民应当积极参加法制宣传教育活动，
办理程度核对
-/
def check_ad434c1bc0a2_10 : Rule := ⟨"有接受教育能力的公民", .quality, "积极", "参加法制宣传教育活动"⟩
theorem rule_ad434c1bc0a2_10 (e : Evidence) :
    review check_ad434c1bc0a2_10 e = .met ↔ fulfilled check_ad434c1bc0a2_10 e :=
  met_iff check_ad434c1bc0a2_10 e
example : tests check_ad434c1bc0a2_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第十五条（节选）　村应当依法设立村务监督委员会，
行动合法性核对
-/
def check_baaeaea0ec70_15 : Rule := ⟨"村", .lawful, "依法", "设立村务监督委员会"⟩
theorem rule_baaeaea0ec70_15 (e : Evidence) :
    review check_baaeaea0ec70_15 e = .met ↔ fulfilled check_baaeaea0ec70_15 e :=
  met_iff check_baaeaea0ec70_15 e
example : tests check_baaeaea0ec70_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第五十二条（节选）　不及时消除隐患可能严重威胁公共安全的，燃气主管部门、其他有关部门应当依法采取措施，
行动合法性核对
-/
def check_96e9ff15fea7_52 : Rule := ⟨"不及时消除隐患可能严重威胁公共安全的，燃气主管部门、其他有关部门", .lawful, "依法", "采取措施"⟩
theorem rule_96e9ff15fea7_52 (e : Evidence) :
    review check_96e9ff15fea7_52 e = .met ↔ fulfilled check_96e9ff15fea7_52 e :=
  met_iff check_96e9ff15fea7_52 e
example : tests check_96e9ff15fea7_52 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第十三条（节选）　企业事业单位和其他生产经营者需要新增生产设施、设备并排放污染物，已取得排污许可证的，应当按照规定申请变更。
行动与明示依据核对
-/
def check_2acdb610d04e_13 : Rule := ⟨"企业事业单位和其他生产经营者需要新增生产设施、设备并排放污染物，已取得排污许可证的，", .reference, "按照规定", "申请变更"⟩
theorem rule_2acdb610d04e_13 (e : Evidence) :
    review check_2acdb610d04e_13 e = .met ↔ fulfilled check_2acdb610d04e_13 e :=
  met_iff check_2acdb610d04e_13 e
example : tests check_2acdb610d04e_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第五条（节选）　其他有关部门应当按照各自职责做好矛盾纠纷多元化解工作，
行动与明示依据核对
-/
def check_0e4e72e7324c_5 : Rule := ⟨"其他有关部门", .reference, "按照各自职责", "做好矛盾纠纷多元化解工作"⟩
theorem rule_0e4e72e7324c_5 (e : Evidence) :
    review check_0e4e72e7324c_5 e = .met ↔ fulfilled check_0e4e72e7324c_5 e :=
  met_iff check_0e4e72e7324c_5 e
example : tests check_0e4e72e7324c_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第六条（节选）　发展和改革、财政、文化广电新闻出版、教育、卫生计生、市场监督管理、农业、林业、海洋渔业、气象、交通运输、旅游、人力资源和社会保障等主管部门和镇（乡）人民政府、街道办事处应当按照各自职责做好科普工作。
行动与明示依据核对
-/
def check_60c958db5407_6 : Rule := ⟨"发展和改革、财政、文化广电新闻出版、教育、卫生计生、市场监督管理、农业、林业、海洋渔业、气象、交通运输、旅游、人力资源和社会保障等主管部门和镇（乡）人民政府、街道办事处", .reference, "按照各自职责", "做好科普工作"⟩
theorem rule_60c958db5407_6 (e : Evidence) :
    review check_60c958db5407_6 e = .met ↔ fulfilled check_60c958db5407_6 e :=
  met_iff check_60c958db5407_6 e
example : tests check_60c958db5407_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第七条（节选）　成人教育院校、社区教育学校、老年人学校、工人文化宫、青少年宫、妇女儿童活动中心等各类学校和教育培训机构应当充分发挥在终身教育实施中的作用。
办理程度核对
-/
def check_c6d7483ef278_7 : Rule := ⟨"成人教育院校、社区教育学校、老年人学校、工人文化宫、青少年宫、妇女儿童活动中心等各类学校和教育培训机构", .quality, "充分", "发挥在终身教育实施中的作用"⟩
theorem rule_c6d7483ef278_7 (e : Evidence) :
    review check_c6d7483ef278_7 e = .met ↔ fulfilled check_c6d7483ef278_7 e :=
  met_iff check_c6d7483ef278_7 e
example : tests check_c6d7483ef278_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第二十五条（节选）　建筑工程应当按照规定使用新型墙体材料，
行动与明示依据核对
-/
def check_1787aa1f89ec_25 : Rule := ⟨"建筑工程", .reference, "按照规定", "使用新型墙体材料"⟩
theorem rule_1787aa1f89ec_25 (e : Evidence) :
    review check_1787aa1f89ec_25 e = .met ↔ fulfilled check_1787aa1f89ec_25 e :=
  met_iff check_1787aa1f89ec_25 e
example : tests check_1787aa1f89ec_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第十六条（节选）　修船、造船企业及油库应当按照规定设置与其性质、规模相适应的残油、废油、含油废水、工业废水、工业和船舶垃圾接收处理设施及拦油、收油、消油设施。
行动与明示依据核对
-/
def check_28c97f0a803d_16 : Rule := ⟨"修船、造船企业及油库", .reference, "按照规定", "设置与其性质、规模相适应的残油、废油、含油废水、工业废水、工业和船舶垃圾接收处理设施及拦油、收油、消油设施"⟩
theorem rule_28c97f0a803d_16 (e : Evidence) :
    review check_28c97f0a803d_16 e = .met ↔ fulfilled check_28c97f0a803d_16 e :=
  met_iff check_28c97f0a803d_16 e
example : tests check_28c97f0a803d_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第三条（节选）　在确保防洪安全的基础上，应当充分发挥水资源的综合功能。
办理程度核对
-/
def check_80df588a594a_3 : Rule := ⟨"在确保防洪安全的基础上，", .quality, "充分", "发挥水资源的综合功能"⟩
theorem rule_80df588a594a_3 (e : Evidence) :
    review check_80df588a594a_3 e = .met ↔ fulfilled check_80df588a594a_3 e :=
  met_iff check_80df588a594a_3 e
example : tests check_80df588a594a_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第十七条（节选）　因整治河道、湖泊等所增加的可利用土地，应当优先安排河道、湖泊整治工程和防洪工程建设用地。
行动优先性核对
-/
def check_80df588a594a_17 : Rule := ⟨"因整治河道、湖泊等所增加的可利用土地，", .priority, "优先", "安排河道、湖泊整治工程和防洪工程建设用地"⟩
theorem rule_80df588a594a_17 (e : Evidence) :
    review check_80df588a594a_17 e = .met ↔ fulfilled check_80df588a594a_17 e :=
  met_iff check_80df588a594a_17 e
example : tests check_80df588a594a_17 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第二十九条（节选）　防汛物资应当按照分级负担、分级储备、分级使用、分级管理、统筹调度的原则进行储备、管理和调度。
行动与明示依据核对
-/
def check_80df588a594a_29 : Rule := ⟨"防汛物资", .reference, "按照分级负担、分级储备、分级使用、分级管理、统筹调度的原则", "进行储备、管理和调度"⟩
theorem rule_80df588a594a_29 (e : Evidence) :
    review check_80df588a594a_29 e = .met ↔ fulfilled check_80df588a594a_29 e :=
  met_iff check_80df588a594a_29 e
example : tests check_80df588a594a_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第六条（节选）　市和区县（市）发展和改革、经济和信息化、教育、民族宗教、财政、人力资源和社会保障、自然资源和规划、农业农村、商务、卫生健康、市场监督管理、体育等有关主管部门，应当按照各自职责做好非物质文化遗产保护有关工作。
行动与明示依据核对
-/
def check_518174251823_6 : Rule := ⟨"市和区县（市）发展和改革、经济和信息化、教育、民族宗教、财政、人力资源和社会保障、自然资源和规划、农业农村、商务、卫生健康、市场监督管理、体育等有关主管部门，", .reference, "按照各自职责", "做好非物质文化遗产保护有关工作"⟩
theorem rule_518174251823_6 (e : Evidence) :
    review check_518174251823_6 e = .met ↔ fulfilled check_518174251823_6 e :=
  met_iff check_518174251823_6 e
example : tests check_518174251823_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第十一条（节选）　新区的规划及开发建设应当依法实施环境影响评价。
行动合法性核对
-/
def check_434b2668630b_11 : Rule := ⟨"新区的规划及开发建设", .lawful, "依法", "实施环境影响评价"⟩
theorem rule_434b2668630b_11 (e : Evidence) :
    review check_434b2668630b_11 e = .met ↔ fulfilled check_434b2668630b_11 e :=
  met_iff check_434b2668630b_11 e
example : tests check_434b2668630b_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
