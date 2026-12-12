import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第七条（节选）　个体工商户和私营企业从事生产经营活动，必须遵守国家法律、法规和政策；
遵守执行核对
-/
def check_2b3f3302ce0d_7 : Rule := ⟨"个体工商户和私营企业从事生产经营活动，", none, .observe, "国家法律、法规和政策",
    "国家法律、法规和政策", [], none⟩
theorem rule_2b3f3302ce0d_7 (e : Evidence) :
    review check_2b3f3302ce0d_7 e = .unmet ↔ gap check_2b3f3302ce0d_7 e :=
  gap_iff check_2b3f3302ce0d_7 e
example : tests check_2b3f3302ce0d_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第十七条（节选）　个体工商户和私营企业必须按照规定的保管期限保管账簿、记账凭证、完税凭证及其他有关资料；
依规办理核对
-/
def check_2b3f3302ce0d_17 : Rule := ⟨"个体工商户和私营企业", none, .applyRule, "规定的保管期限",
    "规定的保管期限", [], some "保管账簿、记账凭证、完税凭证及其他有关资料"⟩
theorem rule_2b3f3302ce0d_17 (e : Evidence) :
    review check_2b3f3302ce0d_17 e = .unmet ↔ gap check_2b3f3302ce0d_17 e :=
  gap_iff check_2b3f3302ce0d_17 e
example : tests check_2b3f3302ce0d_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第三条（节选）　公路发展应当遵循全面规划、合理布局、确保质量、安全畅通、保护环境、规范经营、建设改造与养护并重的原则。
原则适用核对
-/
def check_d932bb9df816_3 : Rule := ⟨"公路发展", none, .principle, "全面规划、合理布局、确保质量、安全畅通、保护环境、规范经营、建设改造与养护并重的原则",
    "全面规划、合理布局、确保质量、安全畅通、保护环境、规范经营、建设改造与养护并重的原则", [], none⟩
theorem rule_d932bb9df816_3 (e : Evidence) :
    review check_d932bb9df816_3 e = .unmet ↔ gap check_d932bb9df816_3 e :=
  gap_iff check_d932bb9df816_3 e
example : tests check_d932bb9df816_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第二条（节选）　在本省行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，必须遵守《中华人民共和国城乡规划法》和本条例。
遵守执行核对
-/
def check_ec7ce2025d74_2 : Rule := ⟨"在本省行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，", some "本省行政区域内", .observe, "《中华人民共和国城乡规划法》和本条例",
    "《中华人民共和国城乡规划法》和本条例", [], none⟩
theorem rule_ec7ce2025d74_2 (e : Evidence) :
    review check_ec7ce2025d74_2 e = .unmet ↔ gap check_ec7ce2025d74_2 e :=
  gap_iff check_ec7ce2025d74_2 e
example : tests check_ec7ce2025d74_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第三十五条（节选）　新建、改建住宅区，开发建设单位应当按照规划要求配套建设公共厕所、密闭式垃圾收集站和其他环境卫生设施。
依规办理核对
-/
def check_2e08932e9c88_35 : Rule := ⟨"新建、改建住宅区，开发建设单位", none, .applyRule, "规划要求",
    "规划要求", [], some "配套建设公共厕所、密闭式垃圾收集站和其他环境卫生设施"⟩
theorem rule_2e08932e9c88_35 (e : Evidence) :
    review check_2e08932e9c88_35 e = .unmet ↔ gap check_2e08932e9c88_35 e :=
  gap_iff check_2e08932e9c88_35 e
example : tests check_2e08932e9c88_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第二条（节选）　在本省城市规划区国有土地范围内进行房地产开发、转让、抵押和房屋租赁、房地产中介服务活动，实施房地产市场管理，必须遵守本条例。
遵守执行核对
-/
def check_08a127f5685d_2 : Rule := ⟨"在本省城市规划区国有土地范围内进行房地产开发、转让、抵押和房屋租赁、房地产中介服务活动，实施房地产市场管理，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_08a127f5685d_2 (e : Evidence) :
    review check_08a127f5685d_2 e = .unmet ↔ gap check_08a127f5685d_2 e :=
  gap_iff check_08a127f5685d_2 e
example : tests check_08a127f5685d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第三条（节选）　天然林保护修复应当坚持全面保护、突出重点、科学修复、严格监管、社会参与的原则。
原则适用核对
-/
def check_06f6b2a2872b_3 : Rule := ⟨"天然林保护修复", none, .principle, "全面保护、突出重点、科学修复、严格监管、社会参与的原则",
    "全面保护、突出重点、科学修复、严格监管、社会参与的原则", [], none⟩
theorem rule_06f6b2a2872b_3 (e : Evidence) :
    review check_06f6b2a2872b_3 e = .unmet ↔ gap check_06f6b2a2872b_3 e :=
  gap_iff check_06f6b2a2872b_3 e
example : tests check_06f6b2a2872b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，应当遵守本办法。
遵守执行核对
-/
def check_14f4b20b85f3_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_14f4b20b85f3_2 (e : Evidence) :
    review check_14f4b20b85f3_2 e = .unmet ↔ gap check_14f4b20b85f3_2 e :=
  gap_iff check_14f4b20b85f3_2 e
example : tests check_14f4b20b85f3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第三十五条（节选）　农村集体经济组织、村民委员会、居民委员会对涉及农村集体经济组织成员身份确认、土地或者山林承包经营、集体经济组织收益和股权分配、土地征收补偿安置或者征用补偿、宅基地使用等重大财产权益的决定和决议，应当按照相关规定听取妇女代表的意见。
依规办理核对
-/
def check_14f4b20b85f3_35 : Rule := ⟨"农村集体经济组织、村民委员会、居民委员会对涉及农村集体经济组织成员身份确认、土地或者山林承包经营、集体经济组织收益和股权分配、土地征收补偿安置或者征用补偿、宅基地使用等重大财产权益的决定和决议，", none, .applyRule, "相关规定",
    "相关规定", [], some "听取妇女代表的意见"⟩
theorem rule_14f4b20b85f3_35 (e : Evidence) :
    review check_14f4b20b85f3_35 e = .unmet ↔ gap check_14f4b20b85f3_35 e :=
  gap_iff check_14f4b20b85f3_35 e
example : tests check_14f4b20b85f3_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第二条（节选）　在本省行政区域内的车辆驾驶人、行人、乘车人，以及与道路交通活动有关的单位和个人，应当遵守本办法。
遵守执行核对
-/
def check_d4eb0b0ee6bd_2 : Rule := ⟨"在本省行政区域内的车辆驾驶人、行人、乘车人，以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_d4eb0b0ee6bd_2 (e : Evidence) :
    review check_d4eb0b0ee6bd_2 e = .unmet ↔ gap check_d4eb0b0ee6bd_2 e :=
  gap_iff check_d4eb0b0ee6bd_2 e
example : tests check_d4eb0b0ee6bd_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第三十三条（节选）　机关、团体、企业事业单位应当按照规划和标准建设停车场或者配置专门的场地停放车辆。
依规办理核对
-/
def check_d4eb0b0ee6bd_33 : Rule := ⟨"机关、团体、企业事业单位", none, .applyRule, "规划和标准",
    "规划和标准", [], some "建设停车场或者配置专门的场地停放车辆"⟩
theorem rule_d4eb0b0ee6bd_33 (e : Evidence) :
    review check_d4eb0b0ee6bd_33 e = .unmet ↔ gap check_d4eb0b0ee6bd_33 e :=
  gap_iff check_d4eb0b0ee6bd_33 e
example : tests check_d4eb0b0ee6bd_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第二条（节选）　在本省行政区域内从事防洪以及与防洪有关的活动，必须遵守《防洪法》和本办法。
遵守执行核对
-/
def check_0fe6b905fee2_2 : Rule := ⟨"在本省行政区域内从事防洪以及与防洪有关的活动，", some "本省行政区域内", .observe, "《防洪法》和本办法",
    "《防洪法》和本办法", [], none⟩
theorem rule_0fe6b905fee2_2 (e : Evidence) :
    review check_0fe6b905fee2_2 e = .unmet ↔ gap check_0fe6b905fee2_2 e :=
  gap_iff check_0fe6b905fee2_2 e
example : tests check_0fe6b905fee2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第三条（节选）　工会劳动法律监督应当遵循依法规范、客观公正、依靠职工、协调配合的原则。
原则适用核对
-/
def check_30978083a6d0_3 : Rule := ⟨"工会劳动法律监督", none, .principle, "依法规范、客观公正、依靠职工、协调配合的原则",
    "依法规范、客观公正、依靠职工、协调配合的原则", [], none⟩
theorem rule_30978083a6d0_3 (e : Evidence) :
    review check_30978083a6d0_3 e = .unmet ↔ gap check_30978083a6d0_3 e :=
  gap_iff check_30978083a6d0_3 e
example : tests check_30978083a6d0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第二条（节选）　在本省行政区域内从事建设工程的新建、扩建、改建和拆除等有关活动以及实施对建设工程质量和安全生产的监督管理，应当遵守本条例。
遵守执行核对
-/
def check_942a65b11222_2 : Rule := ⟨"在本省行政区域内从事建设工程的新建、扩建、改建和拆除等有关活动以及实施对建设工程质量和安全生产的监督管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_942a65b11222_2 (e : Evidence) :
    review check_942a65b11222_2 e = .unmet ↔ gap check_942a65b11222_2 e :=
  gap_iff check_942a65b11222_2 e
example : tests check_942a65b11222_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第四十条（节选）　取得采伐许可证采伐林木的单位和个人应当按照有关规定完成更新造林任务。
依规办理核对
-/
def check_d5a3e04a9e1a_40 : Rule := ⟨"取得采伐许可证采伐林木的单位和个人", none, .applyRule, "有关规定",
    "有关规定", [], some "完成更新造林任务"⟩
theorem rule_d5a3e04a9e1a_40 (e : Evidence) :
    review check_d5a3e04a9e1a_40 e = .unmet ↔ gap check_d5a3e04a9e1a_40 e :=
  gap_iff check_d5a3e04a9e1a_40 e
example : tests check_d5a3e04a9e1a_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第三十条（节选）　实行物业管理的建筑，物业服务人应当按照规定和约定承担运行、维护管理责任。
依规办理核对
-/
def check_60dc079f50f2_30 : Rule := ⟨"实行物业管理的建筑，物业服务人", none, .applyRule, "规定和约定",
    "规定和约定", [], some "承担运行、维护管理责任"⟩
theorem rule_60dc079f50f2_30 (e : Evidence) :
    review check_60dc079f50f2_30 e = .unmet ↔ gap check_60dc079f50f2_30 e :=
  gap_iff check_60dc079f50f2_30 e
example : tests check_60dc079f50f2_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第二条（节选）　本省行政区域内从事水土保持活动或者从事可能造成水土流失的自然资源开发利用、生产建设等活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_882d21ad74e2_2 : Rule := ⟨"本省行政区域内从事水土保持活动或者从事可能造成水土流失的自然资源开发利用、生产建设等活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_882d21ad74e2_2 (e : Evidence) :
    review check_882d21ad74e2_2 e = .unmet ↔ gap check_882d21ad74e2_2 e :=
  gap_iff check_882d21ad74e2_2 e
example : tests check_882d21ad74e2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第三条（节选）　治理货物运输车辆超限超载应当坚持政府领导、部门联动、源头管控与通行监管相结合的原则。
原则适用核对
-/
def check_11747e6df200_3 : Rule := ⟨"治理货物运输车辆超限超载", none, .principle, "政府领导、部门联动、源头管控与通行监管相结合的原则",
    "政府领导、部门联动、源头管控与通行监管相结合的原则", [], none⟩
theorem rule_11747e6df200_3 (e : Evidence) :
    review check_11747e6df200_3 e = .unmet ↔ gap check_11747e6df200_3 e :=
  gap_iff check_11747e6df200_3 e
example : tests check_11747e6df200_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位、其他组织和公民，都应当遵守本条例。
遵守执行核对
-/
def check_c5a4f7aee71e_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位、其他组织和公民，都", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c5a4f7aee71e_2 (e : Evidence) :
    review check_c5a4f7aee71e_2 e = .unmet ↔ gap check_c5a4f7aee71e_2 e :=
  gap_iff check_c5a4f7aee71e_2 e
example : tests check_c5a4f7aee71e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第二十六条（节选）　测绘成果质量应当符合国家标准、行业标准、地方标准或者合同约定的标准。
符合要求核对
-/
def check_089c427b2d2f_26 : Rule := ⟨"测绘成果质量", none, .matchRule, "国家标准、行业标准、地方标准或者合同约定的标准",
    "国家标准、行业标准、地方标准或者合同约定的标准", [], none⟩
theorem rule_089c427b2d2f_26 (e : Evidence) :
    review check_089c427b2d2f_26 e = .unmet ↔ gap check_089c427b2d2f_26 e :=
  gap_iff check_089c427b2d2f_26 e
example : tests check_089c427b2d2f_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第二条（节选）　在本省行政区域内勘查、开采和管理矿产资源，必须遵守本条例。
遵守执行核对
-/
def check_eca64a133a9b_2 : Rule := ⟨"在本省行政区域内勘查、开采和管理矿产资源，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_eca64a133a9b_2 (e : Evidence) :
    review check_eca64a133a9b_2 e = .unmet ↔ gap check_eca64a133a9b_2 e :=
  gap_iff check_eca64a133a9b_2 e
example : tests check_eca64a133a9b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第二条（节选）　在本省行政区域内从事计量活动及其监督管理，必须遵守本条例。
遵守执行核对
-/
def check_8f2b8b2069c3_2 : Rule := ⟨"在本省行政区域内从事计量活动及其监督管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8f2b8b2069c3_2 (e : Evidence) :
    review check_8f2b8b2069c3_2 e = .unmet ↔ gap check_8f2b8b2069c3_2 e :=
  gap_iff check_8f2b8b2069c3_2 e
example : tests check_8f2b8b2069c3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第三条（节选）　在本省行政区域内从事质量检验以及进行监督管理的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_de5a51cdc7f9_3 : Rule := ⟨"在本省行政区域内从事质量检验以及进行监督管理的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_de5a51cdc7f9_3 (e : Evidence) :
    review check_de5a51cdc7f9_3 e = .unmet ↔ gap check_de5a51cdc7f9_3 e :=
  gap_iff check_de5a51cdc7f9_3 e
example : tests check_de5a51cdc7f9_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
