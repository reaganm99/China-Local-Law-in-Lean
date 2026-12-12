import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第五条（节选）　片区应当根据功能划分和产业发展规划，建立协商联络机制，
依明示要求办理
-/
def check_d2f6b02d9abf_5 : Rule := ⟨"片区", .instruction, "根据功能划分和产业发展规划", "建立协商联络机制"⟩
theorem rule_d2f6b02d9abf_5 (e : Evidence) :
    review check_d2f6b02d9abf_5 e = .missing ↔ gap check_d2f6b02d9abf_5 e :=
  gap_iff check_d2f6b02d9abf_5 e
example : tests check_d2f6b02d9abf_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第二十二条（节选）　省人民政府生态环境、发展改革、商务、自然资源、住房和城乡建设、交通运输、农业农村、林业、水利、市场监督、文化和旅游等有关行政管理部门，应当按照各自职责，做好东江湖水环境保护工作。
依明示要求办理
-/
def check_1194d1dd4b28_22 : Rule := ⟨"省人民政府生态环境、发展改革、商务、自然资源、住房和城乡建设、交通运输、农业农村、林业、水利、市场监督、文化和旅游等有关行政管理部门，", .instruction, "按照各自职责", "做好东江湖水环境保护工作"⟩
theorem rule_1194d1dd4b28_22 (e : Evidence) :
    review check_1194d1dd4b28_22 e = .missing ↔ gap check_1194d1dd4b28_22 e :=
  gap_iff check_1194d1dd4b28_22 e
example : tests check_1194d1dd4b28_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第三条（节选）　价格监督管理应当依照法律、法规的规定，遵循公开、公平、公正的原则，
依明示要求办理
-/
def check_44b241a4025d_3 : Rule := ⟨"价格监督管理", .instruction, "依照法律、法规的规定", "遵循公开、公平、公正的原则"⟩
theorem rule_44b241a4025d_3 (e : Evidence) :
    review check_44b241a4025d_3 e = .missing ↔ gap check_44b241a4025d_3 e :=
  gap_iff check_44b241a4025d_3 e
example : tests check_44b241a4025d_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省促进中小学生体育锻炼若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed83a542f4292
原文节选
第十三条（节选）　特殊教育学校、专门学校应当根据学生身心特点，制定适配的体育锻炼方案，
根据实际情况办理
-/
def check_62cbda9d1911_13 : Rule := ⟨"特殊教育学校、专门学校", .circumstance, "根据学生身心特点", "制定适配的体育锻炼方案"⟩
theorem rule_62cbda9d1911_13 (e : Evidence) :
    review check_62cbda9d1911_13 e = .missing ↔ gap check_62cbda9d1911_13 e :=
  gap_iff check_62cbda9d1911_13 e
example : tests check_62cbda9d1911_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第十四条（节选）　县级以上人民政府应当根据全民健身实施计划，加大对全民健身设施的投入，
依明示要求办理
-/
def check_b53a8b4113ec_14 : Rule := ⟨"县级以上人民政府", .instruction, "根据全民健身实施计划", "加大对全民健身设施的投入"⟩
theorem rule_b53a8b4113ec_14 (e : Evidence) :
    review check_b53a8b4113ec_14 e = .missing ↔ gap check_b53a8b4113ec_14 e :=
  gap_iff check_b53a8b4113ec_14 e
example : tests check_b53a8b4113ec_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第二十条（节选）　新建、改建、扩建学校，应当按照国家、省规定的标准，进行体育场地的规划、设计和建设，
依明示要求办理
-/
def check_b53a8b4113ec_20 : Rule := ⟨"新建、改建、扩建学校，", .instruction, "按照国家、省规定的标准", "进行体育场地的规划、设计和建设"⟩
theorem rule_b53a8b4113ec_20 (e : Evidence) :
    review check_b53a8b4113ec_20 e = .missing ↔ gap check_b53a8b4113ec_20 e :=
  gap_iff check_b53a8b4113ec_20 e
example : tests check_b53a8b4113ec_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第十条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_fc8a9b27dd84_10 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_fc8a9b27dd84_10 (e : Evidence) :
    review check_fc8a9b27dd84_10 e = .missing ↔ gap check_fc8a9b27dd84_10 e :=
  gap_iff check_fc8a9b27dd84_10 e
example : tests check_fc8a9b27dd84_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第七条（节选）　镇人民政府、街道办事处应当结合实际，协调有关部门采取扩充车位、引导分流停车、潮汐停车等管理措施，
结合特定情况办理
-/
def check_7d0b331d56b6_7 : Rule := ⟨"镇人民政府、街道办事处", .consider, "结合实际", "协调有关部门采取扩充车位、引导分流停车、潮汐停车等管理措施"⟩
theorem rule_7d0b331d56b6_7 (e : Evidence) :
    review check_7d0b331d56b6_7 e = .missing ↔ gap check_7d0b331d56b6_7 e :=
  gap_iff check_7d0b331d56b6_7 e
example : tests check_7d0b331d56b6_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第十条（节选）　发包方、乡镇人民政府、街道办事处、县级人民政府农村土地承包及承包合同管理机构应当按照职责分工，确定专人负责承包合同、土地承包经营权证和林权证等证书的登记、建档、保管、查询等工作。
依明示要求办理
-/
def check_48c22238d545_10 : Rule := ⟨"发包方、乡镇人民政府、街道办事处、县级人民政府农村土地承包及承包合同管理机构", .instruction, "按照职责分工", "确定专人负责承包合同、土地承包经营权证和林权证等证书的登记、建档、保管、查询等工作"⟩
theorem rule_48c22238d545_10 (e : Evidence) :
    review check_48c22238d545_10 e = .missing ↔ gap check_48c22238d545_10 e :=
  gap_iff check_48c22238d545_10 e
example : tests check_48c22238d545_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第十二条（节选）　城市、县人民政府城乡规划主管部门应当依据总体规划以及专项规划，组织编制控制性详细规划，
依明示要求办理
-/
def check_b1c5fb2e22f5_12 : Rule := ⟨"城市、县人民政府城乡规划主管部门", .instruction, "依据总体规划以及专项规划", "组织编制控制性详细规划"⟩
theorem rule_b1c5fb2e22f5_12 (e : Evidence) :
    review check_b1c5fb2e22f5_12 e = .missing ↔ gap check_b1c5fb2e22f5_12 e :=
  gap_iff check_b1c5fb2e22f5_12 e
example : tests check_b1c5fb2e22f5_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第十九条（节选）　家庭暴力案件的首接部门应当按照职责分工，开展家庭暴力风险评估，
依明示要求办理
-/
def check_e1ec24e0b964_19 : Rule := ⟨"家庭暴力案件的首接部门", .instruction, "按照职责分工", "开展家庭暴力风险评估"⟩
theorem rule_e1ec24e0b964_19 (e : Evidence) :
    review check_e1ec24e0b964_19 e = .missing ↔ gap check_e1ec24e0b964_19 e :=
  gap_iff check_e1ec24e0b964_19 e
example : tests check_e1ec24e0b964_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第十二条（节选）　各级气象主管机构所属的气象台站应当根据社会经济发展和人民生产生活的需要，发布城市环境气象预报、火险气象等级预报、生活指数预报等各种专业预报。
根据实际情况办理
-/
def check_33a8cb61dc35_12 : Rule := ⟨"各级气象主管机构所属的气象台站", .circumstance, "根据社会经济发展和人民生产生活的需要", "发布城市环境气象预报、火险气象等级预报、生活指数预报等各种专业预报"⟩
theorem rule_33a8cb61dc35_12 (e : Evidence) :
    review check_33a8cb61dc35_12 e = .missing ↔ gap check_33a8cb61dc35_12 e :=
  gap_iff check_33a8cb61dc35_12 e
example : tests check_33a8cb61dc35_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第五条（节选）　工会、共青团、妇联应当结合各自工作对象的特点，组织开展禁毒相关工作。
结合特定情况办理
-/
def check_796b1feae33f_5 : Rule := ⟨"工会、共青团、妇联", .consider, "结合各自工作对象的特点", "组织开展禁毒相关工作"⟩
theorem rule_796b1feae33f_5 (e : Evidence) :
    review check_796b1feae33f_5 e = .missing ↔ gap check_796b1feae33f_5 e :=
  gap_iff check_796b1feae33f_5 e
example : tests check_796b1feae33f_5 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第十四条（节选）　车站、港口、码头、机场、公园等公共场所的经营者、管理者以及公路、水路、铁路、城市轨道交通、航空等交通运输经营单位，应当根据禁毒工作需要，采取广播、设置警示标语标牌等措施，
根据实际情况办理
-/
def check_796b1feae33f_14 : Rule := ⟨"车站、港口、码头、机场、公园等公共场所的经营者、管理者以及公路、水路、铁路、城市轨道交通、航空等交通运输经营单位，", .circumstance, "根据禁毒工作需要", "采取广播、设置警示标语标牌等措施"⟩
theorem rule_796b1feae33f_14 (e : Evidence) :
    review check_796b1feae33f_14 e = .missing ↔ gap check_796b1feae33f_14 e :=
  gap_iff check_796b1feae33f_14 e
example : tests check_796b1feae33f_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第二十八条（节选）　乡镇人民政府、城市街道办事处应当根据工作需要，成立社区禁毒工作领导小组，
根据实际情况办理
-/
def check_796b1feae33f_28 : Rule := ⟨"乡镇人民政府、城市街道办事处", .circumstance, "根据工作需要", "成立社区禁毒工作领导小组"⟩
theorem rule_796b1feae33f_28 (e : Evidence) :
    review check_796b1feae33f_28 e = .missing ↔ gap check_796b1feae33f_28 e :=
  gap_iff check_796b1feae33f_28 e
example : tests check_796b1feae33f_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、村(居)民委员会和企业事业单位应当结合实际情况，开展应急知识宣传普及活动。
结合特定情况办理
-/
def check_29affa43c86a_23 : Rule := ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、村(居)民委员会和企业事业单位", .consider, "结合实际情况", "开展应急知识宣传普及活动"⟩
theorem rule_29affa43c86a_23 (e : Evidence) :
    review check_29affa43c86a_23 e = .missing ↔ gap check_29affa43c86a_23 e :=
  gap_iff check_29affa43c86a_23 e
example : tests check_29affa43c86a_23 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189fbe203782b4d
原文节选
第四条（节选）　铁路、民航、邮政等单位应当按照国家有关规定，支持红十字会开展造血干细胞、遗体和人体器官（组织）转运等工作。
依明示要求办理
-/
def check_d16895b023b7_4 : Rule := ⟨"铁路、民航、邮政等单位", .instruction, "按照国家有关规定", "支持红十字会开展造血干细胞、遗体和人体器官（组织）转运等工作"⟩
theorem rule_d16895b023b7_4 (e : Evidence) :
    review check_d16895b023b7_4 e = .missing ↔ gap check_d16895b023b7_4 e :=
  gap_iff check_d16895b023b7_4 e
example : tests check_d16895b023b7_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第三条（节选）　设区的市、自治州人民政府应当根据省人民政府的规定，支持本行政区域内高等学校及其他高等教育机构的改革和发展。
依明示要求办理
-/
def check_d743c0f69e36_3 : Rule := ⟨"设区的市、自治州人民政府", .instruction, "根据省人民政府的规定", "支持本行政区域内高等学校及其他高等教育机构的改革和发展"⟩
theorem rule_d743c0f69e36_3 (e : Evidence) :
    review check_d743c0f69e36_3 e = .missing ↔ gap check_d743c0f69e36_3 e :=
  gap_iff check_d743c0f69e36_3 e
example : tests check_d743c0f69e36_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第八条（节选）　编制小型农田水利规划，应当根据农业生产发展的需要，统筹兼顾、因地制宜，
根据实际情况办理
-/
def check_1dfa1eef3b32_8 : Rule := ⟨"编制小型农田水利规划，", .circumstance, "根据农业生产发展的需要", "统筹兼顾、因地制宜"⟩
theorem rule_1dfa1eef3b32_8 (e : Evidence) :
    review check_1dfa1eef3b32_8 e = .missing ↔ gap check_1dfa1eef3b32_8 e :=
  gap_iff check_1dfa1eef3b32_8 e
example : tests check_1dfa1eef3b32_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第二十二条（节选）　工程项目勘察、设计、施工发包承包，应当依照法律、法规的规定，使用国家和省规定的标准文本签订书面合同。
依明示要求办理
-/
def check_67368b9b6757_22 : Rule := ⟨"工程项目勘察、设计、施工发包承包，", .instruction, "依照法律、法规的规定", "使用国家和省规定的标准文本签订书面合同"⟩
theorem rule_67368b9b6757_22 (e : Evidence) :
    review check_67368b9b6757_22 e = .missing ↔ gap check_67368b9b6757_22 e :=
  gap_iff check_67368b9b6757_22 e
example : tests check_67368b9b6757_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第二十八条（节选）　县级以上人民政府征兵办公室、接兵部队和交通、铁路、公安等部门，应当按照新兵运输计划，做好新兵运送工作。
依明示要求办理
-/
def check_aee67845f267_28 : Rule := ⟨"县级以上人民政府征兵办公室、接兵部队和交通、铁路、公安等部门，", .instruction, "按照新兵运输计划", "做好新兵运送工作"⟩
theorem rule_aee67845f267_28 (e : Evidence) :
    review check_aee67845f267_28 e = .missing ↔ gap check_aee67845f267_28 e :=
  gap_iff check_aee67845f267_28 e
example : tests check_aee67845f267_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第十一条（节选）　革命老区县（市、区）人民政府应当按照规划引导、集中财力的原则，综合安排扶持革命老区、以工代赈和扶贫等扶持项目，
依明示要求办理
-/
def check_6e03cfe2ca23_11 : Rule := ⟨"革命老区县（市、区）人民政府", .instruction, "按照规划引导、集中财力的原则", "综合安排扶持革命老区、以工代赈和扶贫等扶持项目"⟩
theorem rule_6e03cfe2ca23_11 (e : Evidence) :
    review check_6e03cfe2ca23_11 e = .missing ↔ gap check_6e03cfe2ca23_11 e :=
  gap_iff check_6e03cfe2ca23_11 e
example : tests check_6e03cfe2ca23_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第二十六条（节选）　博物馆、纪念馆和其他文物收藏单位的文物库房和文物陈列展览区，应当按照国家有关规定，配备安全消防设施，
依明示要求办理
-/
def check_62f449e0197c_26 : Rule := ⟨"博物馆、纪念馆和其他文物收藏单位的文物库房和文物陈列展览区，", .instruction, "按照国家有关规定", "配备安全消防设施"⟩
theorem rule_62f449e0197c_26 (e : Evidence) :
    review check_62f449e0197c_26 e = .missing ↔ gap check_62f449e0197c_26 e :=
  gap_iff check_62f449e0197c_26 e
example : tests check_62f449e0197c_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第三十一条（节选）　湖区市、县（市、区）人民政府应当按照国家和省制定的河湖连通修复方案，建设河湖连通工程以及水系综合整治工程，
依明示要求办理
-/
def check_d5d34d1941fb_31 : Rule := ⟨"湖区市、县（市、区）人民政府", .instruction, "按照国家和省制定的河湖连通修复方案", "建设河湖连通工程以及水系综合整治工程"⟩
theorem rule_d5d34d1941fb_31 (e : Evidence) :
    review check_d5d34d1941fb_31 e = .missing ↔ gap check_d5d34d1941fb_31 e :=
  gap_iff check_d5d34d1941fb_31 e
example : tests check_d5d34d1941fb_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第八条（节选）　省、洞庭湖区设区的市和县（市、区）人民政府水行政主管部门应当根据水功能区的要求，优化水资源配置，
依明示要求办理
-/
def check_ef5783cf724e_8 : Rule := ⟨"省、洞庭湖区设区的市和县（市、区）人民政府水行政主管部门", .instruction, "根据水功能区的要求", "优化水资源配置"⟩
theorem rule_ef5783cf724e_8 (e : Evidence) :
    review check_ef5783cf724e_8 e = .missing ↔ gap check_ef5783cf724e_8 e :=
  gap_iff check_ef5783cf724e_8 e
example : tests check_ef5783cf724e_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第十八条（节选）　省、洞庭湖区设区的市和县（市、区）人民政府水行政主管部门应当按照《湖南省实施〈中华人民共和国水法〉办法》的规定，分别划定水工程的管理范围和保护范围。
依明示要求办理
-/
def check_ef5783cf724e_18 : Rule := ⟨"省、洞庭湖区设区的市和县（市、区）人民政府水行政主管部门", .instruction, "按照《湖南省实施〈中华人民共和国水法〉办法》的规定", "分别划定水工程的管理范围和保护范围"⟩
theorem rule_ef5783cf724e_18 (e : Evidence) :
    review check_ef5783cf724e_18 e = .missing ↔ gap check_ef5783cf724e_18 e :=
  gap_iff check_ef5783cf724e_18 e
example : tests check_ef5783cf724e_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第二十七条（节选）　省、洞庭湖区设区的市和县（市、区）人民政府应当按照省蓄洪区安全与建设规划，组织建设安全区、安全台、安全转移的道路和桥梁等设施，
依明示要求办理
-/
def check_ef5783cf724e_27 : Rule := ⟨"省、洞庭湖区设区的市和县（市、区）人民政府", .instruction, "按照省蓄洪区安全与建设规划", "组织建设安全区、安全台、安全转移的道路和桥梁等设施"⟩
theorem rule_ef5783cf724e_27 (e : Evidence) :
    review check_ef5783cf724e_27 e = .missing ↔ gap check_ef5783cf724e_27 e :=
  gap_iff check_ef5783cf724e_27 e
example : tests check_ef5783cf724e_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第八条（节选）　公安、生态环境、市场监督管理、卫生健康、水利、交通运输等部门，应当根据各自的职责，配合渔业渔政主管部门及其所属渔政监督管理机构，
依明示要求办理
-/
def check_120c656d809b_8 : Rule := ⟨"公安、生态环境、市场监督管理、卫生健康、水利、交通运输等部门，", .instruction, "根据各自的职责", "配合渔业渔政主管部门及其所属渔政监督管理机构"⟩
theorem rule_120c656d809b_8 (e : Evidence) :
    review check_120c656d809b_8 e = .missing ↔ gap check_120c656d809b_8 e :=
  gap_iff check_120c656d809b_8 e
example : tests check_120c656d809b_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第三十二条（节选）　省人民政府应当根据湘江流域水环境容量和环境保护目标，制定重点水污染物排放总量控制计划，
根据实际情况办理
-/
def check_e44140fc931c_32 : Rule := ⟨"省人民政府", .circumstance, "根据湘江流域水环境容量和环境保护目标", "制定重点水污染物排放总量控制计划"⟩
theorem rule_e44140fc931c_32 (e : Evidence) :
    review check_e44140fc931c_32 e = .missing ↔ gap check_e44140fc931c_32 e :=
  gap_iff check_e44140fc931c_32 e
example : tests check_e44140fc931c_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第九条（节选）　城市市区和县城所在地的镇应当按照卫生城市、卫生县城的建设标准，完善卫生基础设施，
依明示要求办理
-/
def check_e37cac71110d_9 : Rule := ⟨"城市市区和县城所在地的镇", .instruction, "按照卫生城市、卫生县城的建设标准", "完善卫生基础设施"⟩
theorem rule_e37cac71110d_9 (e : Evidence) :
    review check_e37cac71110d_9 e = .missing ↔ gap check_e37cac71110d_9 e :=
  gap_iff check_e37cac71110d_9 e
example : tests check_e37cac71110d_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第五十九条（节选）　县级人民政府发展和改革、城乡规划、住房和城乡建设、城市管理、公安、环境保护、卫生和计生、园林等部门应当依照职责分工，加强物业管理区域内物业服务收费、房屋使用、治安秩序、消防、环境卫生、园林绿化等方面的监督管理，
依明示要求办理
-/
def check_f6cb45b649f8_59 : Rule := ⟨"县级人民政府发展和改革、城乡规划、住房和城乡建设、城市管理、公安、环境保护、卫生和计生、园林等部门", .instruction, "依照职责分工", "加强物业管理区域内物业服务收费、房屋使用、治安秩序、消防、环境卫生、园林绿化等方面的监督管理"⟩
theorem rule_f6cb45b649f8_59 (e : Evidence) :
    review check_f6cb45b649f8_59 e = .missing ↔ gap check_f6cb45b649f8_59 e :=
  gap_iff check_f6cb45b649f8_59 e
example : tests check_f6cb45b649f8_59 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第十二条（节选）　工会、共青团、妇联、残联、法学会、贸促会、工商联、侨联等群团组织、社会团体、企业事业单位应当按照各自职责，做好矛盾纠纷多元预防化解工作，
依明示要求办理
-/
def check_5972eb4140d5_12 : Rule := ⟨"工会、共青团、妇联、残联、法学会、贸促会、工商联、侨联等群团组织、社会团体、企业事业单位", .instruction, "按照各自职责", "做好矛盾纠纷多元预防化解工作"⟩
theorem rule_5972eb4140d5_12 (e : Evidence) :
    review check_5972eb4140d5_12 e = .missing ↔ gap check_5972eb4140d5_12 e :=
  gap_iff check_5972eb4140d5_12 e
example : tests check_5972eb4140d5_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第七条（节选）　县级以上人民政府应当根据产业发展、人口变化、就业需求和教育发展等实际情况，统筹规划职业学校设置和技术技能人才培养层次规模，
根据实际情况办理
-/
def check_387dd6040a52_7 : Rule := ⟨"县级以上人民政府", .circumstance, "根据产业发展、人口变化、就业需求和教育发展等实际情况", "统筹规划职业学校设置和技术技能人才培养层次规模"⟩
theorem rule_387dd6040a52_7 (e : Evidence) :
    review check_387dd6040a52_7 e = .missing ↔ gap check_387dd6040a52_7 e :=
  gap_iff check_387dd6040a52_7 e
example : tests check_387dd6040a52_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第十条（节选）　省人民政府教育、人力资源社会保障行政部门应当根据职责，做好职业学校课程和教材建设的统筹指导、规划建设和监督管理，
依明示要求办理
-/
def check_387dd6040a52_10 : Rule := ⟨"省人民政府教育、人力资源社会保障行政部门", .instruction, "根据职责", "做好职业学校课程和教材建设的统筹指导、规划建设和监督管理"⟩
theorem rule_387dd6040a52_10 (e : Evidence) :
    review check_387dd6040a52_10 e = .missing ↔ gap check_387dd6040a52_10 e :=
  gap_iff check_387dd6040a52_10 e
example : tests check_387dd6040a52_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第二十七条（节选）　县级以上人民政府教育行政部门应当根据职责，推动中等职业学校与普通高中、高等职业学校与普通本科院校开展课程互选、学分互认、资源共享、基地共建；
依明示要求办理
-/
def check_387dd6040a52_27 : Rule := ⟨"县级以上人民政府教育行政部门", .instruction, "根据职责", "推动中等职业学校与普通高中、高等职业学校与普通本科院校开展课程互选、学分互认、资源共享、基地共建"⟩
theorem rule_387dd6040a52_27 (e : Evidence) :
    review check_387dd6040a52_27 e = .missing ↔ gap check_387dd6040a52_27 e :=
  gap_iff check_387dd6040a52_27 e
example : tests check_387dd6040a52_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第三条（节选）　县级以上人大常委会应当按照有件必备、有备必审、有错必纠的原则，依法开展规范性文件备案审查工作；
依明示要求办理
-/
def check_2c926628545b_3 : Rule := ⟨"县级以上人大常委会", .instruction, "按照有件必备、有备必审、有错必纠的原则", "依法开展规范性文件备案审查工作"⟩
theorem rule_2c926628545b_3 (e : Evidence) :
    review check_2c926628545b_3 e = .missing ↔ gap check_2c926628545b_3 e :=
  gap_iff check_2c926628545b_3 e
example : tests check_2c926628545b_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第四条（节选）　实施财政监督应当按照法律、法规、规章的规定，遵循客观、公开、公正的原则，
依明示要求办理
-/
def check_08176057a61a_4 : Rule := ⟨"实施财政监督", .instruction, "按照法律、法规、规章的规定", "遵循客观、公开、公正的原则"⟩
theorem rule_08176057a61a_4 (e : Evidence) :
    review check_08176057a61a_4 e = .missing ↔ gap check_08176057a61a_4 e :=
  gap_iff check_08176057a61a_4 e
example : tests check_08176057a61a_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第五条（节选）　设区的市（自治州）、县（市、区）人民政府应当结合本行政区域实际，建立通用航空管理协调机制，
结合特定情况办理
-/
def check_32d2c9be3bea_5 : Rule := ⟨"设区的市（自治州）、县（市、区）人民政府", .consider, "结合本行政区域实际", "建立通用航空管理协调机制"⟩
theorem rule_32d2c9be3bea_5 (e : Evidence) :
    review check_32d2c9be3bea_5 e = .missing ↔ gap check_32d2c9be3bea_5 e :=
  gap_iff check_32d2c9be3bea_5 e
example : tests check_32d2c9be3bea_5 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第十二条（节选）　韶山风景名胜区内文物保护单位的管理单位，应当按照文物保护的相应要求，加强文物的保护和管理。
依明示要求办理
-/
def check_0810c7e216df_12 : Rule := ⟨"韶山风景名胜区内文物保护单位的管理单位，", .instruction, "按照文物保护的相应要求", "加强文物的保护和管理"⟩
theorem rule_0810c7e216df_12 (e : Evidence) :
    review check_0810c7e216df_12 e = .missing ↔ gap check_0810c7e216df_12 e :=
  gap_iff check_0810c7e216df_12 e
example : tests check_0810c7e216df_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第二十六条（节选）　韶山市人民政府应当根据韶山风景名胜区规划，科学组织景区交通，
依明示要求办理
-/
def check_0810c7e216df_26 : Rule := ⟨"韶山市人民政府", .instruction, "根据韶山风景名胜区规划", "科学组织景区交通"⟩
theorem rule_0810c7e216df_26 (e : Evidence) :
    review check_0810c7e216df_26 e = .missing ↔ gap check_0810c7e216df_26 e :=
  gap_iff check_0810c7e216df_26 e
example : tests check_0810c7e216df_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
