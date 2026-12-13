import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第十七条（节选）　鼓励社会力量资助继续教育事业。
工作措施与目标分列核对
-/
def check_01d800fe30f9_17 : Rule :=
  ⟨"", ["鼓励"], "社会力量资助继续教育事业"⟩
theorem rule_01d800fe30f9_17 (e : Evidence) (f : String → Fact) :
    ((review check_01d800fe30f9_17 e).1 = .recorded ↔
      check_01d800fe30f9_17.verbs ≠ [] ∧ e.scope check_01d800fe30f9_17.context = .yes ∧
      e.sameSubject check_01d800fe30f9_17.subject = .yes ∧
      ∀ v ∈ check_01d800fe30f9_17.verbs, e.measure v check_01d800fe30f9_17.subject = .yes) ∧
    review check_01d800fe30f9_17 {e with outcome := f} = ((review check_01d800fe30f9_17 e).1, f check_01d800fe30f9_17.subject) :=
  ⟨recorded_iff check_01d800fe30f9_17 e, outcome_independent check_01d800fe30f9_17 e f⟩
example : tests check_01d800fe30f9_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第十二条（节选）　县级以上人民政府有关部门鼓励将高价值发明专利的数量和应用价值，作为财政资金支持的研究开发、技术改造、高新技术产业化等项目立项、核准、验收及认定科技企业孵化器、高新技术企业的重要指标。
工作措施与目标分列核对
-/
def check_a8fc664d59d5_12 : Rule :=
  ⟨"县级以上人民政府有关部门", ["鼓励"], "将高价值发明专利的数量和应用价值，作为财政资金支持的研究开发、技术改造、高新技术产业化等项目立项、核准、验收及认定科技企业孵化器、高新技术企业的重要指标"⟩
theorem rule_a8fc664d59d5_12 (e : Evidence) (f : String → Fact) :
    ((review check_a8fc664d59d5_12 e).1 = .recorded ↔
      check_a8fc664d59d5_12.verbs ≠ [] ∧ e.scope check_a8fc664d59d5_12.context = .yes ∧
      e.sameSubject check_a8fc664d59d5_12.subject = .yes ∧
      ∀ v ∈ check_a8fc664d59d5_12.verbs, e.measure v check_a8fc664d59d5_12.subject = .yes) ∧
    review check_a8fc664d59d5_12 {e with outcome := f} = ((review check_a8fc664d59d5_12 e).1, f check_a8fc664d59d5_12.subject) :=
  ⟨recorded_iff check_a8fc664d59d5_12 e, outcome_independent check_a8fc664d59d5_12 e f⟩
example : tests check_a8fc664d59d5_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第十七条（节选）　鼓励各类金融机构开展专利权质押融资业务，对发展潜力大、市场前景良好的专利技术实施项目，优先给予信贷支持。
工作措施与目标分列核对
-/
def check_a8fc664d59d5_17 : Rule :=
  ⟨"", ["鼓励"], "各类金融机构开展专利权质押融资业务，对发展潜力大、市场前景良好的专利技术实施项目，优先给予信贷支持"⟩
theorem rule_a8fc664d59d5_17 (e : Evidence) (f : String → Fact) :
    ((review check_a8fc664d59d5_17 e).1 = .recorded ↔
      check_a8fc664d59d5_17.verbs ≠ [] ∧ e.scope check_a8fc664d59d5_17.context = .yes ∧
      e.sameSubject check_a8fc664d59d5_17.subject = .yes ∧
      ∀ v ∈ check_a8fc664d59d5_17.verbs, e.measure v check_a8fc664d59d5_17.subject = .yes) ∧
    review check_a8fc664d59d5_17 {e with outcome := f} = ((review check_a8fc664d59d5_17 e).1, f check_a8fc664d59d5_17.subject) :=
  ⟨recorded_iff check_a8fc664d59d5_17 e, outcome_independent check_a8fc664d59d5_17 e f⟩
example : tests check_a8fc664d59d5_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第五十七条（节选）　鼓励运用多层次资本市场融资，多渠道推动涉农企业股权融资，规范债券市场，创新投融资工具和产品，鼓励证券、期货、信托、租赁以及保险资金等金融资源服务乡村振兴。
工作措施与目标分列核对
-/
def check_27fb002d2d23_57 : Rule :=
  ⟨"", ["鼓励"], "运用多层次资本市场融资，多渠道推动涉农企业股权融资，规范债券市场，创新投融资工具和产品，鼓励证券、期货、信托、租赁以及保险资金等金融资源服务乡村振兴"⟩
theorem rule_27fb002d2d23_57 (e : Evidence) (f : String → Fact) :
    ((review check_27fb002d2d23_57 e).1 = .recorded ↔
      check_27fb002d2d23_57.verbs ≠ [] ∧ e.scope check_27fb002d2d23_57.context = .yes ∧
      e.sameSubject check_27fb002d2d23_57.subject = .yes ∧
      ∀ v ∈ check_27fb002d2d23_57.verbs, e.measure v check_27fb002d2d23_57.subject = .yes) ∧
    review check_27fb002d2d23_57 {e with outcome := f} = ((review check_27fb002d2d23_57 e).1, f check_27fb002d2d23_57.subject) :=
  ⟨recorded_iff check_27fb002d2d23_57 e, outcome_independent check_27fb002d2d23_57 e f⟩
example : tests check_27fb002d2d23_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第十九条（节选）　省人民政府及有关部门建立和完善中小企业信用信息与融资对接机制，鼓励金融机构根据中小企业纳税、社保、公用事业缴费、仓储物流等信用信息给予信贷支持。
两项措施逐项核对
-/
def check_8feb23118829_19 : Rule :=
  ⟨"省人民政府及有关部门", ["建立", "完善"], "中小企业信用信息与融资对接机制，鼓励金融机构根据中小企业纳税、社保、公用事业缴费、仓储物流等信用信息给予信贷支持"⟩
theorem rule_8feb23118829_19 (e : Evidence) (f : String → Fact) :
    ((review check_8feb23118829_19 e).1 = .recorded ↔
      check_8feb23118829_19.verbs ≠ [] ∧ e.scope check_8feb23118829_19.context = .yes ∧
      e.sameSubject check_8feb23118829_19.subject = .yes ∧
      ∀ v ∈ check_8feb23118829_19.verbs, e.measure v check_8feb23118829_19.subject = .yes) ∧
    review check_8feb23118829_19 {e with outcome := f} = ((review check_8feb23118829_19 e).1, f check_8feb23118829_19.subject) :=
  ⟨recorded_iff check_8feb23118829_19 e, outcome_independent check_8feb23118829_19 e f⟩
example : tests check_8feb23118829_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第二十四条（节选）　省人民政府有关部门和兰州市、白银市人民政府有关部门支持各类金融机构和创业投资机构在兰白自创区注册或者设立分支机构，支持在科技金融产品、服务模式等方面的创新。
工作措施与目标分列核对
-/
def check_32685eeb93e6_24 : Rule :=
  ⟨"省人民政府有关部门和兰州市、白银市人民政府有关部门", ["支持"], "各类金融机构和创业投资机构在兰白自创区注册或者设立分支机构，支持在科技金融产品、服务模式等方面的创新"⟩
theorem rule_32685eeb93e6_24 (e : Evidence) (f : String → Fact) :
    ((review check_32685eeb93e6_24 e).1 = .recorded ↔
      check_32685eeb93e6_24.verbs ≠ [] ∧ e.scope check_32685eeb93e6_24.context = .yes ∧
      e.sameSubject check_32685eeb93e6_24.subject = .yes ∧
      ∀ v ∈ check_32685eeb93e6_24.verbs, e.measure v check_32685eeb93e6_24.subject = .yes) ∧
    review check_32685eeb93e6_24 {e with outcome := f} = ((review check_32685eeb93e6_24 e).1, f check_32685eeb93e6_24.subject) :=
  ⟨recorded_iff check_32685eeb93e6_24 e, outcome_independent check_32685eeb93e6_24 e f⟩
example : tests check_32685eeb93e6_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第三十七条（节选）　鼓励兰白自创区内企业、行业协会以及其他组织和个人设立科技奖励资金，对关键共性技术、前沿引领技术、现代工程技术、颠覆性技术创新项目，以及在科学研究、技术开发、科技成果推广应用、高新技术产业化、科学技术普及等方面作出突出贡献的单位和个人予以奖励。
工作措施与目标分列核对
-/
def check_32685eeb93e6_37 : Rule :=
  ⟨"", ["鼓励"], "兰白自创区内企业、行业协会以及其他组织和个人设立科技奖励资金，对关键共性技术、前沿引领技术、现代工程技术、颠覆性技术创新项目，以及在科学研究、技术开发、科技成果推广应用、高新技术产业化、科学技术普及等方面作出突出贡献的单位和个人予以奖励"⟩
theorem rule_32685eeb93e6_37 (e : Evidence) (f : String → Fact) :
    ((review check_32685eeb93e6_37 e).1 = .recorded ↔
      check_32685eeb93e6_37.verbs ≠ [] ∧ e.scope check_32685eeb93e6_37.context = .yes ∧
      e.sameSubject check_32685eeb93e6_37.subject = .yes ∧
      ∀ v ∈ check_32685eeb93e6_37.verbs, e.measure v check_32685eeb93e6_37.subject = .yes) ∧
    review check_32685eeb93e6_37 {e with outcome := f} = ((review check_32685eeb93e6_37 e).1, f check_32685eeb93e6_37.subject) :=
  ⟨recorded_iff check_32685eeb93e6_37 e, outcome_independent check_32685eeb93e6_37 e f⟩
example : tests check_32685eeb93e6_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第六条（节选）　鼓励支持公民、法人和其他组织以各种形式提供、参与或者支持养老服务。
工作措施与目标分列核对
-/
def check_cc23b9ca1c1b_6 : Rule :=
  ⟨"", ["鼓励"], "支持公民、法人和其他组织以各种形式提供、参与或者支持养老服务"⟩
theorem rule_cc23b9ca1c1b_6 (e : Evidence) (f : String → Fact) :
    ((review check_cc23b9ca1c1b_6 e).1 = .recorded ↔
      check_cc23b9ca1c1b_6.verbs ≠ [] ∧ e.scope check_cc23b9ca1c1b_6.context = .yes ∧
      e.sameSubject check_cc23b9ca1c1b_6.subject = .yes ∧
      ∀ v ∈ check_cc23b9ca1c1b_6.verbs, e.measure v check_cc23b9ca1c1b_6.subject = .yes) ∧
    review check_cc23b9ca1c1b_6 {e with outcome := f} = ((review check_cc23b9ca1c1b_6 e).1, f check_cc23b9ca1c1b_6.subject) :=
  ⟨recorded_iff check_cc23b9ca1c1b_6 e, outcome_independent check_cc23b9ca1c1b_6 e f⟩
example : tests check_cc23b9ca1c1b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第二十二条（节选）　鼓励邻里互助养老和老年人之间的互助服务，鼓励低龄健康老年人为高龄、独居、空巢老年人服务。
工作措施与目标分列核对
-/
def check_cc23b9ca1c1b_22 : Rule :=
  ⟨"", ["鼓励"], "邻里互助养老和老年人之间的互助服务，鼓励低龄健康老年人为高龄、独居、空巢老年人服务"⟩
theorem rule_cc23b9ca1c1b_22 (e : Evidence) (f : String → Fact) :
    ((review check_cc23b9ca1c1b_22 e).1 = .recorded ↔
      check_cc23b9ca1c1b_22.verbs ≠ [] ∧ e.scope check_cc23b9ca1c1b_22.context = .yes ∧
      e.sameSubject check_cc23b9ca1c1b_22.subject = .yes ∧
      ∀ v ∈ check_cc23b9ca1c1b_22.verbs, e.measure v check_cc23b9ca1c1b_22.subject = .yes) ∧
    review check_cc23b9ca1c1b_22 {e with outcome := f} = ((review check_cc23b9ca1c1b_22 e).1, f check_cc23b9ca1c1b_22.subject) :=
  ⟨recorded_iff check_cc23b9ca1c1b_22 e, outcome_independent check_cc23b9ca1c1b_22 e f⟩
example : tests check_cc23b9ca1c1b_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第二十二条（节选）　鼓励其他农产品生产者建立农产品生产档案。
工作措施与目标分列核对
-/
def check_f553e5b81196_22 : Rule :=
  ⟨"", ["鼓励"], "其他农产品生产者建立农产品生产档案"⟩
theorem rule_f553e5b81196_22 (e : Evidence) (f : String → Fact) :
    ((review check_f553e5b81196_22 e).1 = .recorded ↔
      check_f553e5b81196_22.verbs ≠ [] ∧ e.scope check_f553e5b81196_22.context = .yes ∧
      e.sameSubject check_f553e5b81196_22.subject = .yes ∧
      ∀ v ∈ check_f553e5b81196_22.verbs, e.measure v check_f553e5b81196_22.subject = .yes) ∧
    review check_f553e5b81196_22 {e with outcome := f} = ((review check_f553e5b81196_22 e).1, f check_f553e5b81196_22.subject) :=
  ⟨recorded_iff check_f553e5b81196_22 e, outcome_independent check_f553e5b81196_22 e f⟩
example : tests check_f553e5b81196_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第四十九条（节选）　省人民代表大会常务委员会统一建立贯穿规范性文件备案、审查、处理等全过程的信息系统，逐步健全在线提出审查要求和审查建议、电子备案、在线审查等系统功能，推进大数据、人工智能等新技术的运用，逐步实现备案审查工作数字化、智能化，加强对规范性文件的监督和管理。
工作措施与目标分列核对
-/
def check_d8449a05defa_49 : Rule :=
  ⟨"省人民代表大会常务委员会统一", ["建立"], "贯穿规范性文件备案、审查、处理等全过程的信息系统，逐步健全在线提出审查要求和审查建议、电子备案、在线审查等系统功能，推进大数据、人工智能等新技术的运用，逐步实现备案审查工作数字化、智能化，加强对规范性文件的监督和管理"⟩
theorem rule_d8449a05defa_49 (e : Evidence) (f : String → Fact) :
    ((review check_d8449a05defa_49 e).1 = .recorded ↔
      check_d8449a05defa_49.verbs ≠ [] ∧ e.scope check_d8449a05defa_49.context = .yes ∧
      e.sameSubject check_d8449a05defa_49.subject = .yes ∧
      ∀ v ∈ check_d8449a05defa_49.verbs, e.measure v check_d8449a05defa_49.subject = .yes) ∧
    review check_d8449a05defa_49 {e with outcome := f} = ((review check_d8449a05defa_49 e).1, f check_d8449a05defa_49.subject) :=
  ⟨recorded_iff check_d8449a05defa_49 e, outcome_independent check_d8449a05defa_49 e f⟩
example : tests check_d8449a05defa_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第三十三条（节选）　鼓励和提倡婚嫁文明，自觉抵制高额彩礼，遵守公序良俗和村规民约、居民公约，推进移风易俗。
两项措施逐项核对
-/
def check_572ccde5d809_33 : Rule :=
  ⟨"", ["鼓励", "提倡"], "婚嫁文明，自觉抵制高额彩礼，遵守公序良俗和村规民约、居民公约，推进移风易俗"⟩
theorem rule_572ccde5d809_33 (e : Evidence) (f : String → Fact) :
    ((review check_572ccde5d809_33 e).1 = .recorded ↔
      check_572ccde5d809_33.verbs ≠ [] ∧ e.scope check_572ccde5d809_33.context = .yes ∧
      e.sameSubject check_572ccde5d809_33.subject = .yes ∧
      ∀ v ∈ check_572ccde5d809_33.verbs, e.measure v check_572ccde5d809_33.subject = .yes) ∧
    review check_572ccde5d809_33 {e with outcome := f} = ((review check_572ccde5d809_33 e).1, f check_572ccde5d809_33.subject) :=
  ⟨recorded_iff check_572ccde5d809_33 e, outcome_independent check_572ccde5d809_33 e f⟩
example : tests check_572ccde5d809_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第五十七条（节选）　省人民代表大会常务委员会统一建立贯穿规范性文件备案、审查、处理等全过程的信息系统，逐步健全在线提出审查要求和审查建议、电子备案、在线审查等系统功能，推进大数据、人工智能等新技术的运用，逐步实现备案审查工作数字化、智能化，加强对规范性文件的监督和管理。
工作措施与目标分列核对
-/
def check_e774851a4655_57 : Rule :=
  ⟨"省人民代表大会常务委员会统一", ["建立"], "贯穿规范性文件备案、审查、处理等全过程的信息系统，逐步健全在线提出审查要求和审查建议、电子备案、在线审查等系统功能，推进大数据、人工智能等新技术的运用，逐步实现备案审查工作数字化、智能化，加强对规范性文件的监督和管理"⟩
theorem rule_e774851a4655_57 (e : Evidence) (f : String → Fact) :
    ((review check_e774851a4655_57 e).1 = .recorded ↔
      check_e774851a4655_57.verbs ≠ [] ∧ e.scope check_e774851a4655_57.context = .yes ∧
      e.sameSubject check_e774851a4655_57.subject = .yes ∧
      ∀ v ∈ check_e774851a4655_57.verbs, e.measure v check_e774851a4655_57.subject = .yes) ∧
    review check_e774851a4655_57 {e with outcome := f} = ((review check_e774851a4655_57 e).1, f check_e774851a4655_57.subject) :=
  ⟨recorded_iff check_e774851a4655_57 e, outcome_independent check_e774851a4655_57 e f⟩
example : tests check_e774851a4655_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第十五条（节选）　各级人民政府和教育行政主管部门鼓励各类学校特别是师范院校毕业生、教师到少数民族地区和边远贫困地区学校任教，并在待遇上给予优惠。
工作措施与目标分列核对
-/
def check_3ffcf0a7a46a_15 : Rule :=
  ⟨"各级人民政府和教育行政主管部门", ["鼓励"], "各类学校特别是师范院校毕业生、教师到少数民族地区和边远贫困地区学校任教，并在待遇上给予优惠"⟩
theorem rule_3ffcf0a7a46a_15 (e : Evidence) (f : String → Fact) :
    ((review check_3ffcf0a7a46a_15 e).1 = .recorded ↔
      check_3ffcf0a7a46a_15.verbs ≠ [] ∧ e.scope check_3ffcf0a7a46a_15.context = .yes ∧
      e.sameSubject check_3ffcf0a7a46a_15.subject = .yes ∧
      ∀ v ∈ check_3ffcf0a7a46a_15.verbs, e.measure v check_3ffcf0a7a46a_15.subject = .yes) ∧
    review check_3ffcf0a7a46a_15 {e with outcome := f} = ((review check_3ffcf0a7a46a_15 e).1, f check_3ffcf0a7a46a_15.subject) :=
  ⟨recorded_iff check_3ffcf0a7a46a_15 e, outcome_independent check_3ffcf0a7a46a_15 e f⟩
example : tests check_3ffcf0a7a46a_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第三十二条（节选）　鼓励、扶持广播电台、电视台将本台节目通过互联网等信息网络播放。
两项措施逐项核对
-/
def check_f2d1f22e0c42_32 : Rule :=
  ⟨"", ["鼓励", "扶持"], "广播电台、电视台将本台节目通过互联网等信息网络播放"⟩
theorem rule_f2d1f22e0c42_32 (e : Evidence) (f : String → Fact) :
    ((review check_f2d1f22e0c42_32 e).1 = .recorded ↔
      check_f2d1f22e0c42_32.verbs ≠ [] ∧ e.scope check_f2d1f22e0c42_32.context = .yes ∧
      e.sameSubject check_f2d1f22e0c42_32.subject = .yes ∧
      ∀ v ∈ check_f2d1f22e0c42_32.verbs, e.measure v check_f2d1f22e0c42_32.subject = .yes) ∧
    review check_f2d1f22e0c42_32 {e with outcome := f} = ((review check_f2d1f22e0c42_32 e).1, f check_f2d1f22e0c42_32.subject) :=
  ⟨recorded_iff check_f2d1f22e0c42_32 e, outcome_independent check_f2d1f22e0c42_32 e f⟩
example : tests check_f2d1f22e0c42_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第三条（节选）　废旧农膜回收利用实行政府扶持引导、企业市场运作、公众广泛参与、资源循环利用的原则。
工作措施与目标分列核对
-/
def check_ca489e241d4b_3 : Rule :=
  ⟨"废旧农膜回收利用实行政府", ["扶持"], "引导、企业市场运作、公众广泛参与、资源循环利用的原则"⟩
theorem rule_ca489e241d4b_3 (e : Evidence) (f : String → Fact) :
    ((review check_ca489e241d4b_3 e).1 = .recorded ↔
      check_ca489e241d4b_3.verbs ≠ [] ∧ e.scope check_ca489e241d4b_3.context = .yes ∧
      e.sameSubject check_ca489e241d4b_3.subject = .yes ∧
      ∀ v ∈ check_ca489e241d4b_3.verbs, e.measure v check_ca489e241d4b_3.subject = .yes) ∧
    review check_ca489e241d4b_3 {e with outcome := f} = ((review check_ca489e241d4b_3 e).1, f check_ca489e241d4b_3.subject) :=
  ⟨recorded_iff check_ca489e241d4b_3 e, outcome_independent check_ca489e241d4b_3 e f⟩
example : tests check_ca489e241d4b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第四十一条（节选）　鼓励建设工程采用工程质量担保、工程质量保险等方式对工程质量的保修进行保证。
工作措施与目标分列核对
-/
def check_40eb5e28222a_41 : Rule :=
  ⟨"", ["鼓励"], "建设工程采用工程质量担保、工程质量保险等方式对工程质量的保修进行保证"⟩
theorem rule_40eb5e28222a_41 (e : Evidence) (f : String → Fact) :
    ((review check_40eb5e28222a_41 e).1 = .recorded ↔
      check_40eb5e28222a_41.verbs ≠ [] ∧ e.scope check_40eb5e28222a_41.context = .yes ∧
      e.sameSubject check_40eb5e28222a_41.subject = .yes ∧
      ∀ v ∈ check_40eb5e28222a_41.verbs, e.measure v check_40eb5e28222a_41.subject = .yes) ∧
    review check_40eb5e28222a_41 {e with outcome := f} = ((review check_40eb5e28222a_41 e).1, f check_40eb5e28222a_41.subject) :=
  ⟨recorded_iff check_40eb5e28222a_41 e, outcome_independent check_40eb5e28222a_41 e f⟩
example : tests check_40eb5e28222a_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第八条（节选）　鼓励高等学校、科研院所、企业、行业协会以及相关部门和单位、相关领域的专家参与数据领域理论研究、技术研发与合作等工作，为数据工作提供专业意见和技术支持。
工作措施与目标分列核对
-/
def check_178da1c14f8d_8 : Rule :=
  ⟨"", ["鼓励"], "高等学校、科研院所、企业、行业协会以及相关部门和单位、相关领域的专家参与数据领域理论研究、技术研发与合作等工作，为数据工作提供专业意见和技术支持"⟩
theorem rule_178da1c14f8d_8 (e : Evidence) (f : String → Fact) :
    ((review check_178da1c14f8d_8 e).1 = .recorded ↔
      check_178da1c14f8d_8.verbs ≠ [] ∧ e.scope check_178da1c14f8d_8.context = .yes ∧
      e.sameSubject check_178da1c14f8d_8.subject = .yes ∧
      ∀ v ∈ check_178da1c14f8d_8.verbs, e.measure v check_178da1c14f8d_8.subject = .yes) ∧
    review check_178da1c14f8d_8 {e with outcome := f} = ((review check_178da1c14f8d_8 e).1, f check_178da1c14f8d_8.subject) :=
  ⟨recorded_iff check_178da1c14f8d_8 e, outcome_independent check_178da1c14f8d_8 e f⟩
example : tests check_178da1c14f8d_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第五十二条（节选）　鼓励引导企业等经营主体依法成立数据相关行业自律组织，建立健全行业规范，引导从业者依法开展数据相关活动，主动接受相关行业主管部门的指导、监督，促进行业健康发展。
工作措施与目标分列核对
-/
def check_178da1c14f8d_52 : Rule :=
  ⟨"", ["鼓励"], "引导企业等经营主体依法成立数据相关行业自律组织，建立健全行业规范，引导从业者依法开展数据相关活动，主动接受相关行业主管部门的指导、监督，促进行业健康发展"⟩
theorem rule_178da1c14f8d_52 (e : Evidence) (f : String → Fact) :
    ((review check_178da1c14f8d_52 e).1 = .recorded ↔
      check_178da1c14f8d_52.verbs ≠ [] ∧ e.scope check_178da1c14f8d_52.context = .yes ∧
      e.sameSubject check_178da1c14f8d_52.subject = .yes ∧
      ∀ v ∈ check_178da1c14f8d_52.verbs, e.measure v check_178da1c14f8d_52.subject = .yes) ∧
    review check_178da1c14f8d_52 {e with outcome := f} = ((review check_178da1c14f8d_52 e).1, f check_178da1c14f8d_52.subject) :=
  ⟨recorded_iff check_178da1c14f8d_52 e, outcome_independent check_178da1c14f8d_52 e f⟩
example : tests check_178da1c14f8d_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第三十三条（节选）　鼓励在求职招聘、享受社会服务等方面，对在文明行为促进工作中受到表彰的组织和个人予以优待。
工作措施与目标分列核对
-/
def check_7b990d1ddba2_33 : Rule :=
  ⟨"", ["鼓励"], "在求职招聘、享受社会服务等方面，对在文明行为促进工作中受到表彰的组织和个人予以优待"⟩
theorem rule_7b990d1ddba2_33 (e : Evidence) (f : String → Fact) :
    ((review check_7b990d1ddba2_33 e).1 = .recorded ↔
      check_7b990d1ddba2_33.verbs ≠ [] ∧ e.scope check_7b990d1ddba2_33.context = .yes ∧
      e.sameSubject check_7b990d1ddba2_33.subject = .yes ∧
      ∀ v ∈ check_7b990d1ddba2_33.verbs, e.measure v check_7b990d1ddba2_33.subject = .yes) ∧
    review check_7b990d1ddba2_33 {e with outcome := f} = ((review check_7b990d1ddba2_33 e).1, f check_7b990d1ddba2_33.subject) :=
  ⟨recorded_iff check_7b990d1ddba2_33 e, outcome_independent check_7b990d1ddba2_33 e f⟩
example : tests check_7b990d1ddba2_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第二十四条（节选）　鼓励和扶持社会力量兴办各种形式的残疾人康复机构。
两项措施逐项核对
-/
def check_f9605f80d088_24 : Rule :=
  ⟨"", ["鼓励", "扶持"], "社会力量兴办各种形式的残疾人康复机构"⟩
theorem rule_f9605f80d088_24 (e : Evidence) (f : String → Fact) :
    ((review check_f9605f80d088_24 e).1 = .recorded ↔
      check_f9605f80d088_24.verbs ≠ [] ∧ e.scope check_f9605f80d088_24.context = .yes ∧
      e.sameSubject check_f9605f80d088_24.subject = .yes ∧
      ∀ v ∈ check_f9605f80d088_24.verbs, e.measure v check_f9605f80d088_24.subject = .yes) ∧
    review check_f9605f80d088_24 {e with outcome := f} = ((review check_f9605f80d088_24 e).1, f check_f9605f80d088_24.subject) :=
  ⟨recorded_iff check_f9605f80d088_24 e, outcome_independent check_f9605f80d088_24 e f⟩
example : tests check_f9605f80d088_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第二十六条（节选）　鼓励和引导当事人优先选择非诉讼途径解决矛盾纠纷。
两项措施逐项核对
-/
def check_0a64da2d4846_26 : Rule :=
  ⟨"", ["鼓励", "引导"], "当事人优先选择非诉讼途径解决矛盾纠纷"⟩
theorem rule_0a64da2d4846_26 (e : Evidence) (f : String → Fact) :
    ((review check_0a64da2d4846_26 e).1 = .recorded ↔
      check_0a64da2d4846_26.verbs ≠ [] ∧ e.scope check_0a64da2d4846_26.context = .yes ∧
      e.sameSubject check_0a64da2d4846_26.subject = .yes ∧
      ∀ v ∈ check_0a64da2d4846_26.verbs, e.measure v check_0a64da2d4846_26.subject = .yes) ∧
    review check_0a64da2d4846_26 {e with outcome := f} = ((review check_0a64da2d4846_26 e).1, f check_0a64da2d4846_26.subject) :=
  ⟨recorded_iff check_0a64da2d4846_26 e, outcome_independent check_0a64da2d4846_26 e f⟩
example : tests check_0a64da2d4846_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第二十条（节选）　鼓励支持企业、高等院校、科研机构等建立以增加知识价值为导向的分配和激励机制，提升知识产权转移转化活力。
工作措施与目标分列核对
-/
def check_564b468649c5_20 : Rule :=
  ⟨"", ["鼓励"], "支持企业、高等院校、科研机构等建立以增加知识价值为导向的分配和激励机制，提升知识产权转移转化活力"⟩
theorem rule_564b468649c5_20 (e : Evidence) (f : String → Fact) :
    ((review check_564b468649c5_20 e).1 = .recorded ↔
      check_564b468649c5_20.verbs ≠ [] ∧ e.scope check_564b468649c5_20.context = .yes ∧
      e.sameSubject check_564b468649c5_20.subject = .yes ∧
      ∀ v ∈ check_564b468649c5_20.verbs, e.measure v check_564b468649c5_20.subject = .yes) ∧
    review check_564b468649c5_20 {e with outcome := f} = ((review check_564b468649c5_20 e).1, f check_564b468649c5_20.subject) :=
  ⟨recorded_iff check_564b468649c5_20 e, outcome_independent check_564b468649c5_20 e f⟩
example : tests check_564b468649c5_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第五条（节选）　县级以上人民政府民政部门统筹本行政区域内的社会救助体系建设。
工作措施与目标分列核对
-/
def check_341d47226214_5 : Rule :=
  ⟨"县级以上人民政府民政部门", ["统筹"], "本行政区域内的社会救助体系建设"⟩
theorem rule_341d47226214_5 (e : Evidence) (f : String → Fact) :
    ((review check_341d47226214_5 e).1 = .recorded ↔
      check_341d47226214_5.verbs ≠ [] ∧ e.scope check_341d47226214_5.context = .yes ∧
      e.sameSubject check_341d47226214_5.subject = .yes ∧
      ∀ v ∈ check_341d47226214_5.verbs, e.measure v check_341d47226214_5.subject = .yes) ∧
    review check_341d47226214_5 {e with outcome := f} = ((review check_341d47226214_5 e).1, f check_341d47226214_5.subject) :=
  ⟨recorded_iff check_341d47226214_5 e, outcome_independent check_341d47226214_5 e f⟩
example : tests check_341d47226214_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第二十三条（节选）　县级以上人民政府有关部门和工会组织按照职责分工承担相应的监督管理和保障责任。
工作措施与目标分列核对
-/
def check_8bdce6e75612_23 : Rule :=
  ⟨"县级以上人民政府有关部门和工会", ["组织"], "按照职责分工承担相应的监督管理和保障责任"⟩
theorem rule_8bdce6e75612_23 (e : Evidence) (f : String → Fact) :
    ((review check_8bdce6e75612_23 e).1 = .recorded ↔
      check_8bdce6e75612_23.verbs ≠ [] ∧ e.scope check_8bdce6e75612_23.context = .yes ∧
      e.sameSubject check_8bdce6e75612_23.subject = .yes ∧
      ∀ v ∈ check_8bdce6e75612_23.verbs, e.measure v check_8bdce6e75612_23.subject = .yes) ∧
    review check_8bdce6e75612_23 {e with outcome := f} = ((review check_8bdce6e75612_23 e).1, f check_8bdce6e75612_23.subject) :=
  ⟨recorded_iff check_8bdce6e75612_23 e, outcome_independent check_8bdce6e75612_23 e f⟩
example : tests check_8bdce6e75612_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第二十六条（节选）　鼓励邮政企业开放邮政网络，为快递、物流、电商和供销等企业提供服务支持，发挥网络公共服务作用，提升邮政网络资源使用效率，满足社会多重用邮需要。
工作措施与目标分列核对
-/
def check_8bdce6e75612_26 : Rule :=
  ⟨"", ["鼓励"], "邮政企业开放邮政网络，为快递、物流、电商和供销等企业提供服务支持，发挥网络公共服务作用，提升邮政网络资源使用效率，满足社会多重用邮需要"⟩
theorem rule_8bdce6e75612_26 (e : Evidence) (f : String → Fact) :
    ((review check_8bdce6e75612_26 e).1 = .recorded ↔
      check_8bdce6e75612_26.verbs ≠ [] ∧ e.scope check_8bdce6e75612_26.context = .yes ∧
      e.sameSubject check_8bdce6e75612_26.subject = .yes ∧
      ∀ v ∈ check_8bdce6e75612_26.verbs, e.measure v check_8bdce6e75612_26.subject = .yes) ∧
    review check_8bdce6e75612_26 {e with outcome := f} = ((review check_8bdce6e75612_26 e).1, f check_8bdce6e75612_26.subject) :=
  ⟨recorded_iff check_8bdce6e75612_26 e, outcome_independent check_8bdce6e75612_26 e f⟩
example : tests check_8bdce6e75612_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第十七条（节选）　鼓励陇剧进校园，支持有条件的中小学校，通过成立陇剧社团、兴趣小组，与陇剧院团（演出团体）合作开展演出、讲座、研学等形式，宣传和推广陇剧。
工作措施与目标分列核对
-/
def check_41afca0ff24d_17 : Rule :=
  ⟨"", ["鼓励"], "陇剧进校园，支持有条件的中小学校，通过成立陇剧社团、兴趣小组，与陇剧院团（演出团体）合作开展演出、讲座、研学等形式，宣传和推广陇剧"⟩
theorem rule_41afca0ff24d_17 (e : Evidence) (f : String → Fact) :
    ((review check_41afca0ff24d_17 e).1 = .recorded ↔
      check_41afca0ff24d_17.verbs ≠ [] ∧ e.scope check_41afca0ff24d_17.context = .yes ∧
      e.sameSubject check_41afca0ff24d_17.subject = .yes ∧
      ∀ v ∈ check_41afca0ff24d_17.verbs, e.measure v check_41afca0ff24d_17.subject = .yes) ∧
    review check_41afca0ff24d_17 {e with outcome := f} = ((review check_41afca0ff24d_17 e).1, f check_41afca0ff24d_17.subject) :=
  ⟨recorded_iff check_41afca0ff24d_17 e, outcome_independent check_41afca0ff24d_17 e f⟩
example : tests check_41afca0ff24d_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第三十四条（节选）　黄河流域县级以上人民政府实行和组织实施水资源刚性约束制度，实施最严格水资源管理，加强取用水总量和消耗强度控制。
两项措施逐项核对
-/
def check_480693c61ae8_34 : Rule :=
  ⟨"黄河流域县级以上人民政府", ["实行", "组织"], "实施水资源刚性约束制度，实施最严格水资源管理，加强取用水总量和消耗强度控制"⟩
theorem rule_480693c61ae8_34 (e : Evidence) (f : String → Fact) :
    ((review check_480693c61ae8_34 e).1 = .recorded ↔
      check_480693c61ae8_34.verbs ≠ [] ∧ e.scope check_480693c61ae8_34.context = .yes ∧
      e.sameSubject check_480693c61ae8_34.subject = .yes ∧
      ∀ v ∈ check_480693c61ae8_34.verbs, e.measure v check_480693c61ae8_34.subject = .yes) ∧
    review check_480693c61ae8_34 {e with outcome := f} = ((review check_480693c61ae8_34 e).1, f check_480693c61ae8_34.subject) :=
  ⟨recorded_iff check_480693c61ae8_34 e, outcome_independent check_480693c61ae8_34 e f⟩
example : tests check_480693c61ae8_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第四十四条（节选）　省人民政府组织划定饮用水水源保护区，加强饮用水水源保护，保障饮用水安全。
工作措施与目标分列核对
-/
def check_480693c61ae8_44 : Rule :=
  ⟨"省人民政府", ["组织"], "划定饮用水水源保护区，加强饮用水水源保护，保障饮用水安全"⟩
theorem rule_480693c61ae8_44 (e : Evidence) (f : String → Fact) :
    ((review check_480693c61ae8_44 e).1 = .recorded ↔
      check_480693c61ae8_44.verbs ≠ [] ∧ e.scope check_480693c61ae8_44.context = .yes ∧
      e.sameSubject check_480693c61ae8_44.subject = .yes ∧
      ∀ v ∈ check_480693c61ae8_44.verbs, e.measure v check_480693c61ae8_44.subject = .yes) ∧
    review check_480693c61ae8_44 {e with outcome := f} = ((review check_480693c61ae8_44 e).1, f check_480693c61ae8_44.subject) :=
  ⟨recorded_iff check_480693c61ae8_44 e, outcome_independent check_480693c61ae8_44 e f⟩
example : tests check_480693c61ae8_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
