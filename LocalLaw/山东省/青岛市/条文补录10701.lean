import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第四十二条（节选）　有条件的区（市）、功能区应当设立惠企政策综合服务窗口，对惠企政策申请实行一窗受理、集成服务。
主语或事项与履行记录
-/
def check_b9ee649dd88f_42 : Rule :=
  ⟨"有条件的区（市）、功能区", .subject, "应当设立惠企政策综合服务窗口，对惠企政策申请实行一窗受理、集成服务"⟩
theorem rule_b9ee649dd88f_42 (e : Evidence) :
    review check_b9ee649dd88f_42 e = .supports ↔ e.scope check_b9ee649dd88f_42.lead = .yes ∧
      e.subject check_b9ee649dd88f_42.lead = .yes ∧ frameMatches check_b9ee649dd88f_42 e = .yes ∧ e.excepted = .no ∧
      found check_b9ee649dd88f_42 e true = true ∧ found check_b9ee649dd88f_42 e false = false :=
  support_iff check_b9ee649dd88f_42 e
example : tests check_b9ee649dd88f_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第三十六条（节选）　申请停止用热或者恢复用热，应当以户为单位提出。
主语或事项与履行记录
-/
def check_9ebeece0cf03_36 : Rule :=
  ⟨"申请停止用热或者恢复用热，", .subject, "应当以户为单位提出"⟩
theorem rule_9ebeece0cf03_36 (e : Evidence) :
    review check_9ebeece0cf03_36 e = .supports ↔ e.scope check_9ebeece0cf03_36.lead = .yes ∧
      e.subject check_9ebeece0cf03_36.lead = .yes ∧ frameMatches check_9ebeece0cf03_36 e = .yes ∧ e.excepted = .no ∧
      found check_9ebeece0cf03_36 e true = true ∧ found check_9ebeece0cf03_36 e false = false :=
  support_iff check_9ebeece0cf03_36 e
example : tests check_9ebeece0cf03_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第三十三条（节选）　市、区（市）保护主管部门应当对历史建筑和传统风貌建筑的保护落实情况进行监管。
主语或事项与履行记录
-/
def check_be1e75f810e4_33 : Rule :=
  ⟨"市、区（市）保护主管部门", .subject, "应当对历史建筑和传统风貌建筑的保护落实情况进行监管"⟩
theorem rule_be1e75f810e4_33 (e : Evidence) :
    review check_be1e75f810e4_33 e = .supports ↔ e.scope check_be1e75f810e4_33.lead = .yes ∧
      e.subject check_be1e75f810e4_33.lead = .yes ∧ frameMatches check_be1e75f810e4_33 e = .yes ∧ e.excepted = .no ∧
      found check_be1e75f810e4_33 e true = true ∧ found check_be1e75f810e4_33 e false = false :=
  support_iff check_be1e75f810e4_33 e
example : tests check_be1e75f810e4_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文节选
第六条（节选）　集体或个人所有的古树名木出卖或者以其他方式转让给他人的,应当向古树名木的主管机关备案;捐献给国家的,给予适当奖励。
主语或事项与履行记录
-/
def check_1a04b8594d5d_6 : Rule :=
  ⟨"集体或个人所有的古树名木出卖或者以其他方式转让给他人的,", .subject, "应当向古树名木的主管机关备案;捐献给国家的,给予适当奖励"⟩
theorem rule_1a04b8594d5d_6 (e : Evidence) :
    review check_1a04b8594d5d_6 e = .supports ↔ e.scope check_1a04b8594d5d_6.lead = .yes ∧
      e.subject check_1a04b8594d5d_6.lead = .yes ∧ frameMatches check_1a04b8594d5d_6 e = .yes ∧ e.excepted = .no ∧
      found check_1a04b8594d5d_6 e true = true ∧ found check_1a04b8594d5d_6 e false = false :=
  support_iff check_1a04b8594d5d_6 e
example : tests check_1a04b8594d5d_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第二十五条（节选）　补偿的房屋由原房屋承租人承租，被征收人应当与原房屋承租人订立房屋租赁合同。
主语或事项与履行记录
-/
def check_a5073362bb07_25 : Rule :=
  ⟨"补偿的房屋由原房屋承租人承租，被征收人", .subject, "应当与原房屋承租人订立房屋租赁合同"⟩
theorem rule_a5073362bb07_25 (e : Evidence) :
    review check_a5073362bb07_25 e = .supports ↔ e.scope check_a5073362bb07_25.lead = .yes ∧
      e.subject check_a5073362bb07_25.lead = .yes ∧ frameMatches check_a5073362bb07_25 e = .yes ∧ e.excepted = .no ∧
      found check_a5073362bb07_25 e true = true ∧ found check_a5073362bb07_25 e false = false :=
  support_iff check_a5073362bb07_25 e
example : tests check_a5073362bb07_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第二十八条（节选）　分层设立的地下建设用地使用权，应当在宗地图上注明层次和标高范围。
主语或事项与履行记录
-/
def check_6ec6308781b3_28 : Rule :=
  ⟨"分层设立的地下建设用地使用权，", .subject, "应当在宗地图上注明层次和标高范围"⟩
theorem rule_6ec6308781b3_28 (e : Evidence) :
    review check_6ec6308781b3_28 e = .supports ↔ e.scope check_6ec6308781b3_28.lead = .yes ∧
      e.subject check_6ec6308781b3_28.lead = .yes ∧ frameMatches check_6ec6308781b3_28 e = .yes ∧ e.excepted = .no ∧
      found check_6ec6308781b3_28 e true = true ∧ found check_6ec6308781b3_28 e false = false :=
  support_iff check_6ec6308781b3_28 e
example : tests check_6ec6308781b3_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第八条（节选）　地名命名应当与规划或者建设同步进行。
主语或事项与履行记录
-/
def check_757790bf5f3e_8 : Rule :=
  ⟨"地名命名", .subject, "应当与规划或者建设同步进行"⟩
theorem rule_757790bf5f3e_8 (e : Evidence) :
    review check_757790bf5f3e_8 e = .supports ↔ e.scope check_757790bf5f3e_8.lead = .yes ∧
      e.subject check_757790bf5f3e_8.lead = .yes ∧ frameMatches check_757790bf5f3e_8 e = .yes ∧ e.excepted = .no ∧
      found check_757790bf5f3e_8 e true = true ∧ found check_757790bf5f3e_8 e false = false :=
  support_iff check_757790bf5f3e_8 e
example : tests check_757790bf5f3e_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第四十六条（节选）　经依法批准建设的建筑物、构筑物和其他设施需要拆除的，应当经城乡规划主管部门批准。
前件与履行记录
-/
def check_01de1bcc0d36_46 : Rule :=
  ⟨"经依法批准建设的建筑物、构筑物和其他设施需要拆除的，", .condition, "应当经城乡规划主管部门批准"⟩
theorem rule_01de1bcc0d36_46 (e : Evidence) :
    review check_01de1bcc0d36_46 e = .supports ↔ e.scope check_01de1bcc0d36_46.lead = .yes ∧
      e.subject check_01de1bcc0d36_46.lead = .yes ∧ frameMatches check_01de1bcc0d36_46 e = .yes ∧ e.excepted = .no ∧
      found check_01de1bcc0d36_46 e true = true ∧ found check_01de1bcc0d36_46 e false = false :=
  support_iff check_01de1bcc0d36_46 e
example : tests check_01de1bcc0d36_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第五十一条（节选）　对环境风貌的保护，应当按照法律、法规和海岸带、海湾、海岛、湿地、山体等特定区域规划的要求，严格控制开发建设行为，保持自然风貌特色。
主语或事项与履行记录
-/
def check_01de1bcc0d36_51 : Rule :=
  ⟨"对环境风貌的保护，", .subject, "应当按照法律、法规和海岸带、海湾、海岛、湿地、山体等特定区域规划的要求，严格控制开发建设行为，保持自然风貌特色"⟩
theorem rule_01de1bcc0d36_51 (e : Evidence) :
    review check_01de1bcc0d36_51 e = .supports ↔ e.scope check_01de1bcc0d36_51.lead = .yes ∧
      e.subject check_01de1bcc0d36_51.lead = .yes ∧ frameMatches check_01de1bcc0d36_51 e = .yes ∧ e.excepted = .no ∧
      found check_01de1bcc0d36_51 e true = true ∧ found check_01de1bcc0d36_51 e false = false :=
  support_iff check_01de1bcc0d36_51 e
example : tests check_01de1bcc0d36_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第五十三条（节选）　历史城区应当整体保护，保持其传统的空间尺度、道路线形、自然风貌和建筑环境，严格控制历史城区内的建设强度，合理控制人口密度，完善基础设施。
主语或事项与履行记录
-/
def check_01de1bcc0d36_53 : Rule :=
  ⟨"历史城区", .subject, "应当整体保护，保持其传统的空间尺度、道路线形、自然风貌和建筑环境，严格控制历史城区内的建设强度，合理控制人口密度，完善基础设施"⟩
theorem rule_01de1bcc0d36_53 (e : Evidence) :
    review check_01de1bcc0d36_53 e = .supports ↔ e.scope check_01de1bcc0d36_53.lead = .yes ∧
      e.subject check_01de1bcc0d36_53.lead = .yes ∧ frameMatches check_01de1bcc0d36_53 e = .yes ∧ e.excepted = .no ∧
      found check_01de1bcc0d36_53 e true = true ∧ found check_01de1bcc0d36_53 e false = false :=
  support_iff check_01de1bcc0d36_53 e
example : tests check_01de1bcc0d36_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第二十九条（节选）　公有房屋的翻建、拆除和改造，必须服从城市统一规划。
主语或事项与履行记录
-/
def check_4b8f453a6c21_29 : Rule :=
  ⟨"公有房屋的翻建、拆除和改造，", .subject, "必须服从城市统一规划"⟩
theorem rule_4b8f453a6c21_29 (e : Evidence) :
    review check_4b8f453a6c21_29 e = .supports ↔ e.scope check_4b8f453a6c21_29.lead = .yes ∧
      e.subject check_4b8f453a6c21_29.lead = .yes ∧ frameMatches check_4b8f453a6c21_29 e = .yes ∧ e.excepted = .no ∧
      found check_4b8f453a6c21_29 e true = true ∧ found check_4b8f453a6c21_29 e false = false :=
  support_iff check_4b8f453a6c21_29 e
example : tests check_4b8f453a6c21_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第二十三条（节选）　敷设非金属管线的地下管线工程，应当同步布设示踪装置、金属标识、电子标签等辅助探测装置。
主语或事项与履行记录
-/
def check_73108cbece54_23 : Rule :=
  ⟨"敷设非金属管线的地下管线工程，", .subject, "应当同步布设示踪装置、金属标识、电子标签等辅助探测装置"⟩
theorem rule_73108cbece54_23 (e : Evidence) :
    review check_73108cbece54_23 e = .supports ↔ e.scope check_73108cbece54_23.lead = .yes ∧
      e.subject check_73108cbece54_23.lead = .yes ∧ frameMatches check_73108cbece54_23 e = .yes ∧ e.excepted = .no ∧
      found check_73108cbece54_23 e true = true ∧ found check_73108cbece54_23 e false = false :=
  support_iff check_73108cbece54_23 e
example : tests check_73108cbece54_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第四十五条（节选）　在建有综合管廊的区域，各类地下管线应当全部纳入综合管廊。
主语或事项与履行记录
-/
def check_73108cbece54_45 : Rule :=
  ⟨"在建有综合管廊的区域，各类地下管线", .subject, "应当全部纳入综合管廊"⟩
theorem rule_73108cbece54_45 (e : Evidence) :
    review check_73108cbece54_45 e = .supports ↔ e.scope check_73108cbece54_45.lead = .yes ∧
      e.subject check_73108cbece54_45.lead = .yes ∧ frameMatches check_73108cbece54_45 e = .yes ∧ e.excepted = .no ∧
      found check_73108cbece54_45 e true = true ∧ found check_73108cbece54_45 e false = false :=
  support_iff check_73108cbece54_45 e
example : tests check_73108cbece54_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第四十六条（节选）　对历史文化名镇、名村，区（市）人民政府应当按照有关法律、法规，参照本条例有关历史城区、历史文化街区的保护规定，组织编制保护规划，落实保护措施。
主语或事项与履行记录
-/
def check_f8e0212388ad_46 : Rule :=
  ⟨"对历史文化名镇、名村，区（市）人民政府", .subject, "应当按照有关法律、法规，参照本条例有关历史城区、历史文化街区的保护规定，组织编制保护规划，落实保护措施"⟩
theorem rule_f8e0212388ad_46 (e : Evidence) :
    review check_f8e0212388ad_46 e = .supports ↔ e.scope check_f8e0212388ad_46.lead = .yes ∧
      e.subject check_f8e0212388ad_46.lead = .yes ∧ frameMatches check_f8e0212388ad_46 e = .yes ∧ e.excepted = .no ∧
      found check_f8e0212388ad_46 e true = true ∧ found check_f8e0212388ad_46 e false = false :=
  support_iff check_f8e0212388ad_46 e
example : tests check_f8e0212388ad_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第十条（节选）　城市建设应当统筹规划，合理布局，发展城市集中供热（制冷）。
主语或事项与履行记录
-/
def check_1f8d1c09cb9c_10 : Rule :=
  ⟨"城市建设", .subject, "应当统筹规划，合理布局，发展城市集中供热（制冷）"⟩
theorem rule_1f8d1c09cb9c_10 (e : Evidence) :
    review check_1f8d1c09cb9c_10 e = .supports ↔ e.scope check_1f8d1c09cb9c_10.lead = .yes ∧
      e.subject check_1f8d1c09cb9c_10.lead = .yes ∧ frameMatches check_1f8d1c09cb9c_10 e = .yes ∧ e.excepted = .no ∧
      found check_1f8d1c09cb9c_10 e true = true ∧ found check_1f8d1c09cb9c_10 e false = false :=
  support_iff check_1f8d1c09cb9c_10 e
example : tests check_1f8d1c09cb9c_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第八条（节选）　妇女应当遵守法律法规，尊重社会公德，履行法律法规规定的义务，依法维护自身合法权益，依靠对社会的贡献提高社会地位。
主语或事项与履行记录
-/
def check_aecad8dee743_8 : Rule :=
  ⟨"妇女", .subject, "应当遵守法律法规，尊重社会公德，履行法律法规规定的义务，依法维护自身合法权益，依靠对社会的贡献提高社会地位"⟩
theorem rule_aecad8dee743_8 (e : Evidence) :
    review check_aecad8dee743_8 e = .supports ↔ e.scope check_aecad8dee743_8.lead = .yes ∧
      e.subject check_aecad8dee743_8.lead = .yes ∧ frameMatches check_aecad8dee743_8 e = .yes ∧ e.excepted = .no ∧
      found check_aecad8dee743_8 e true = true ∧ found check_aecad8dee743_8 e false = false :=
  support_iff check_aecad8dee743_8 e
example : tests check_aecad8dee743_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第四条（节选）　审计机关履行职责所需的经费应当予以保障。
主语或事项与履行记录
-/
def check_f4da8b1917eb_4 : Rule :=
  ⟨"审计机关履行职责所需的经费", .subject, "应当予以保障"⟩
theorem rule_f4da8b1917eb_4 (e : Evidence) :
    review check_f4da8b1917eb_4 e = .supports ↔ e.scope check_f4da8b1917eb_4.lead = .yes ∧
      e.subject check_f4da8b1917eb_4.lead = .yes ∧ frameMatches check_f4da8b1917eb_4 e = .yes ∧ e.excepted = .no ∧
      found check_f4da8b1917eb_4 e true = true ∧ found check_f4da8b1917eb_4 e false = false :=
  support_iff check_f4da8b1917eb_4 e
example : tests check_f4da8b1917eb_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第五十条（节选）　居民生活产生的大件废弃物和装饰装修产生的废弃物应当投放到居（村）民委员会或者物业服务企业指定的集中堆放点。
主语或事项与履行记录
-/
def check_eabe4aa2086b_50 : Rule :=
  ⟨"居民生活产生的大件废弃物和装饰装修产生的废弃物", .subject, "应当投放到居（村）民委员会或者物业服务企业指定的集中堆放点"⟩
theorem rule_eabe4aa2086b_50 (e : Evidence) :
    review check_eabe4aa2086b_50 e = .supports ↔ e.scope check_eabe4aa2086b_50.lead = .yes ∧
      e.subject check_eabe4aa2086b_50.lead = .yes ∧ frameMatches check_eabe4aa2086b_50 e = .yes ∧ e.excepted = .no ∧
      found check_eabe4aa2086b_50 e true = true ∧ found check_eabe4aa2086b_50 e false = false :=
  support_iff check_eabe4aa2086b_50 e
example : tests check_eabe4aa2086b_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第二十九条（节选）　建筑照明工程应当选用节能型产品，在保证照明质量的前提下，合理选择照度标准、照明方式、控制方式，并充分利用自然光，降低照明电耗。
主语或事项与履行记录
-/
def check_f571ba7bf12b_29 : Rule :=
  ⟨"建筑照明工程", .subject, "应当选用节能型产品，在保证照明质量的前提下，合理选择照度标准、照明方式、控制方式，并充分利用自然光，降低照明电耗"⟩
theorem rule_f571ba7bf12b_29 (e : Evidence) :
    review check_f571ba7bf12b_29 e = .supports ↔ e.scope check_f571ba7bf12b_29.lead = .yes ∧
      e.subject check_f571ba7bf12b_29.lead = .yes ∧ frameMatches check_f571ba7bf12b_29 e = .yes ∧ e.excepted = .no ∧
      found check_f571ba7bf12b_29 e true = true ∧ found check_f571ba7bf12b_29 e false = false :=
  support_iff check_f571ba7bf12b_29 e
example : tests check_f571ba7bf12b_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第四十六条（节选）　相关区（市）河道主管机关之间、市和区（市）河道主管机关之间应当互相通报采砂许可有关情况，共同加强采砂管理和监督检查。
主语或事项与履行记录
-/
def check_a4849ce809c9_46 : Rule :=
  ⟨"相关区（市）河道主管机关之间、市和区（市）河道主管机关之间", .subject, "应当互相通报采砂许可有关情况，共同加强采砂管理和监督检查"⟩
theorem rule_a4849ce809c9_46 (e : Evidence) :
    review check_a4849ce809c9_46 e = .supports ↔ e.scope check_a4849ce809c9_46.lead = .yes ∧
      e.subject check_a4849ce809c9_46.lead = .yes ∧ frameMatches check_a4849ce809c9_46 e = .yes ∧ e.excepted = .no ∧
      found check_a4849ce809c9_46 e true = true ∧ found check_a4849ce809c9_46 e false = false :=
  support_iff check_a4849ce809c9_46 e
example : tests check_a4849ce809c9_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第三十四条（节选）　海岸带整治修复应当重点安排沙滩修复养护、近岸构筑物清理与清淤疏浚、滨海湿地植被种植与恢复、海岸生态廊道建设等工程。
主语或事项与履行记录
-/
def check_c4af96de9cfd_34 : Rule :=
  ⟨"海岸带整治修复", .subject, "应当重点安排沙滩修复养护、近岸构筑物清理与清淤疏浚、滨海湿地植被种植与恢复、海岸生态廊道建设等工程"⟩
theorem rule_c4af96de9cfd_34 (e : Evidence) :
    review check_c4af96de9cfd_34 e = .supports ↔ e.scope check_c4af96de9cfd_34.lead = .yes ∧
      e.subject check_c4af96de9cfd_34.lead = .yes ∧ frameMatches check_c4af96de9cfd_34 e = .yes ∧ e.excepted = .no ∧
      found check_c4af96de9cfd_34 e true = true ∧ found check_c4af96de9cfd_34 e false = false :=
  support_iff check_c4af96de9cfd_34 e
example : tests check_c4af96de9cfd_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第三十九条（节选）　市、沿海区（市）人民政府及其有关部门应当集约利用海岸带资源，优化海岸带范围内的产业布局，构建资源配置集约高效、产业结构优化升级、创新引领集聚发展的海岸带开发利用格局。
主语或事项与履行记录
-/
def check_c4af96de9cfd_39 : Rule :=
  ⟨"市、沿海区（市）人民政府及其有关部门", .subject, "应当集约利用海岸带资源，优化海岸带范围内的产业布局，构建资源配置集约高效、产业结构优化升级、创新引领集聚发展的海岸带开发利用格局"⟩
theorem rule_c4af96de9cfd_39 (e : Evidence) :
    review check_c4af96de9cfd_39 e = .supports ↔ e.scope check_c4af96de9cfd_39.lead = .yes ∧
      e.subject check_c4af96de9cfd_39.lead = .yes ∧ frameMatches check_c4af96de9cfd_39 e = .yes ∧ e.excepted = .no ∧
      found check_c4af96de9cfd_39 e true = true ∧ found check_c4af96de9cfd_39 e false = false :=
  support_iff check_c4af96de9cfd_39 e
example : tests check_c4af96de9cfd_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第十八条（节选）　用海项目在技术可行和满足使用功能要求的情况下，应当采用透水构筑物、非实体坝等对海洋环境影响较小的工程模式。
主语或事项与履行记录
-/
def check_aaa49c3aa5b6_18 : Rule :=
  ⟨"用海项目在技术可行和满足使用功能要求的情况下，", .subject, "应当采用透水构筑物、非实体坝等对海洋环境影响较小的工程模式"⟩
theorem rule_aaa49c3aa5b6_18 (e : Evidence) :
    review check_aaa49c3aa5b6_18 e = .supports ↔ e.scope check_aaa49c3aa5b6_18.lead = .yes ∧
      e.subject check_aaa49c3aa5b6_18.lead = .yes ∧ frameMatches check_aaa49c3aa5b6_18 e = .yes ∧ e.excepted = .no ∧
      found check_aaa49c3aa5b6_18 e true = true ∧ found check_aaa49c3aa5b6_18 e false = false :=
  support_iff check_aaa49c3aa5b6_18 e
example : tests check_aaa49c3aa5b6_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第二十五条（节选）　海水淡化项目以及其他海水利用项目产生的浓盐水应当离岸达标排放至海水交换良好的海域或者进行稀释后近岸排放。
主语或事项与履行记录
-/
def check_d42550b1628a_25 : Rule :=
  ⟨"海水淡化项目以及其他海水利用项目产生的浓盐水", .subject, "应当离岸达标排放至海水交换良好的海域或者进行稀释后近岸排放"⟩
theorem rule_d42550b1628a_25 (e : Evidence) :
    review check_d42550b1628a_25 e = .supports ↔ e.scope check_d42550b1628a_25.lead = .yes ∧
      e.subject check_d42550b1628a_25.lead = .yes ∧ frameMatches check_d42550b1628a_25 e = .yes ∧ e.excepted = .no ∧
      found check_d42550b1628a_25 e true = true ∧ found check_d42550b1628a_25 e false = false :=
  support_iff check_d42550b1628a_25 e
example : tests check_d42550b1628a_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第十条（节选）　轨道交通规划的主要内容应当纳入城市总体规划和控制性详细规划。
主语或事项与履行记录
-/
def check_b80a31a8a63a_10 : Rule :=
  ⟨"轨道交通规划的主要内容", .subject, "应当纳入城市总体规划和控制性详细规划"⟩
theorem rule_b80a31a8a63a_10 (e : Evidence) :
    review check_b80a31a8a63a_10 e = .supports ↔ e.scope check_b80a31a8a63a_10.lead = .yes ∧
      e.subject check_b80a31a8a63a_10.lead = .yes ∧ frameMatches check_b80a31a8a63a_10 e = .yes ∧ e.excepted = .no ∧
      found check_b80a31a8a63a_10 e true = true ∧ found check_b80a31a8a63a_10 e false = false :=
  support_iff check_b80a31a8a63a_10 e
example : tests check_b80a31a8a63a_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第二十二条（节选）　轨道交通经营单位确定、调整首末班车行车时刻应当经市交通运输行政主管部门批准。
主语或事项与履行记录
-/
def check_b80a31a8a63a_22 : Rule :=
  ⟨"轨道交通经营单位确定、调整首末班车行车时刻", .subject, "应当经市交通运输行政主管部门批准"⟩
theorem rule_b80a31a8a63a_22 (e : Evidence) :
    review check_b80a31a8a63a_22 e = .supports ↔ e.scope check_b80a31a8a63a_22.lead = .yes ∧
      e.subject check_b80a31a8a63a_22.lead = .yes ∧ frameMatches check_b80a31a8a63a_22 e = .yes ∧ e.excepted = .no ∧
      found check_b80a31a8a63a_22 e true = true ∧ found check_b80a31a8a63a_22 e false = false :=
  support_iff check_b80a31a8a63a_22 e
example : tests check_b80a31a8a63a_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第二十七条（节选）　乘客应当遵守乘客守则，文明乘车，自觉维护正常的客运秩序。
主语或事项与履行记录
-/
def check_b80a31a8a63a_27 : Rule :=
  ⟨"乘客", .subject, "应当遵守乘客守则，文明乘车，自觉维护正常的客运秩序"⟩
theorem rule_b80a31a8a63a_27 (e : Evidence) :
    review check_b80a31a8a63a_27 e = .supports ↔ e.scope check_b80a31a8a63a_27.lead = .yes ∧
      e.subject check_b80a31a8a63a_27.lead = .yes ∧ frameMatches check_b80a31a8a63a_27 e = .yes ∧ e.excepted = .no ∧
      found check_b80a31a8a63a_27 e true = true ∧ found check_b80a31a8a63a_27 e false = false :=
  support_iff check_b80a31a8a63a_27 e
example : tests check_b80a31a8a63a_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第三十三条（节选）　在市人民代表大会批准的项目投资预算外，市人民政府当年拟投资新建的二亿元以上的固定资产投资项目，以及调增投资概算超过估算百分之十且绝对额超过三千万元的项目，应当向市人民代表大会常务委员会报告。
主语或事项与履行记录
-/
def check_b6efe121ab1a_33 : Rule :=
  ⟨"在市人民代表大会批准的项目投资预算外，市人民政府当年拟投资新建的二亿元以上的固定资产投资项目，以及调增投资概算超过估算百分之十且绝对额超过三千万元的项目，", .subject, "应当向市人民代表大会常务委员会报告"⟩
theorem rule_b6efe121ab1a_33 (e : Evidence) :
    review check_b6efe121ab1a_33 e = .supports ↔ e.scope check_b6efe121ab1a_33.lead = .yes ∧
      e.subject check_b6efe121ab1a_33.lead = .yes ∧ frameMatches check_b6efe121ab1a_33 e = .yes ∧ e.excepted = .no ∧
      found check_b6efe121ab1a_33 e true = true ∧ found check_b6efe121ab1a_33 e false = false :=
  support_iff check_b6efe121ab1a_33 e
example : tests check_b6efe121ab1a_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
