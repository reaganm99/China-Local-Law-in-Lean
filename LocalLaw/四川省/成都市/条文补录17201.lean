import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第十四条（节选）　生产水产种苗的单位和个人，应当向县级以上渔业行政主管部门提出申请，经批准并发给水产种苗生产许可证后准予生产。
明确要求的主语或事项与履行记录
-/
def check_10943c2a2fd2_14 : Rule :=
  ⟨"生产水产种苗的单位和个人，", .subject, "应当向县级以上渔业行政主管部门提出申请，经批准并发给水产种苗生产许可证后准予生产"⟩
theorem rule_10943c2a2fd2_14 (e : Evidence) :
    review check_10943c2a2fd2_14 e = .supports ↔ e.scope check_10943c2a2fd2_14.lead = .yes ∧
      e.subject check_10943c2a2fd2_14.lead = .yes ∧ frameMatches check_10943c2a2fd2_14 e = .yes ∧ e.excepted = .no ∧
      found check_10943c2a2fd2_14 e true = true ∧ found check_10943c2a2fd2_14 e false = false :=
  support_iff check_10943c2a2fd2_14 e
example : tests check_10943c2a2fd2_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第二十一条（节选）　临街物业的隔离设施，应当选用透景围墙或者绿篱、花坛、花池、栅栏作为分界，并保持整洁。
明确要求的主语或事项与履行记录
-/
def check_20990d653258_21 : Rule :=
  ⟨"临街物业的隔离设施，", .subject, "应当选用透景围墙或者绿篱、花坛、花池、栅栏作为分界，并保持整洁"⟩
theorem rule_20990d653258_21 (e : Evidence) :
    review check_20990d653258_21 e = .supports ↔ e.scope check_20990d653258_21.lead = .yes ∧
      e.subject check_20990d653258_21.lead = .yes ∧ frameMatches check_20990d653258_21 e = .yes ∧ e.excepted = .no ∧
      found check_20990d653258_21 e true = true ∧ found check_20990d653258_21 e false = false :=
  support_iff check_20990d653258_21 e
example : tests check_20990d653258_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第五十二条（节选）　游乐设施以及其他可能危及未成年人安全设施的经营管理单位或者个人，应当在设施附近的显著位置标明适宜年龄范围、警示标识等安全注意事项。
明确要求的主语或事项与履行记录
-/
def check_999769ae7558_52 : Rule :=
  ⟨"游乐设施以及其他可能危及未成年人安全设施的经营管理单位或者个人，", .subject, "应当在设施附近的显著位置标明适宜年龄范围、警示标识等安全注意事项"⟩
theorem rule_999769ae7558_52 (e : Evidence) :
    review check_999769ae7558_52 e = .supports ↔ e.scope check_999769ae7558_52.lead = .yes ∧
      e.subject check_999769ae7558_52.lead = .yes ∧ frameMatches check_999769ae7558_52 e = .yes ∧ e.excepted = .no ∧
      found check_999769ae7558_52 e true = true ∧ found check_999769ae7558_52 e false = false :=
  support_iff check_999769ae7558_52 e
example : tests check_999769ae7558_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第五十二条（节选）　物业服务人应当执行政府依法实施的应急处置措施和其他管理措施，积极配合开展相关工作。
明确要求的主语或事项与履行记录
-/
def check_82d30cd49249_52 : Rule :=
  ⟨"物业服务人", .subject, "应当执行政府依法实施的应急处置措施和其他管理措施，积极配合开展相关工作"⟩
theorem rule_82d30cd49249_52 (e : Evidence) :
    review check_82d30cd49249_52 e = .supports ↔ e.scope check_82d30cd49249_52.lead = .yes ∧
      e.subject check_82d30cd49249_52.lead = .yes ∧ frameMatches check_82d30cd49249_52 e = .yes ∧ e.excepted = .no ∧
      found check_82d30cd49249_52 e true = true ∧ found check_82d30cd49249_52 e false = false :=
  support_iff check_82d30cd49249_52 e
example : tests check_82d30cd49249_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第十四条（节选）　社会急救医疗指挥机构的调度员应当熟悉急救医疗知识和社会急救医疗机构的基本情况，具备专业的指挥调度能力和水平。
明确要求的主语或事项与履行记录
-/
def check_584a32c36a02_14 : Rule :=
  ⟨"社会急救医疗指挥机构的调度员", .subject, "应当熟悉急救医疗知识和社会急救医疗机构的基本情况，具备专业的指挥调度能力和水平"⟩
theorem rule_584a32c36a02_14 (e : Evidence) :
    review check_584a32c36a02_14 e = .supports ↔ e.scope check_584a32c36a02_14.lead = .yes ∧
      e.subject check_584a32c36a02_14.lead = .yes ∧ frameMatches check_584a32c36a02_14 e = .yes ∧ e.excepted = .no ∧
      found check_584a32c36a02_14 e true = true ∧ found check_584a32c36a02_14 e false = false :=
  support_iff check_584a32c36a02_14 e
example : tests check_584a32c36a02_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第十七条（节选）　120是社会急救医疗的特殊标识，社会急救医疗指挥机构和社会急救医疗机构应当规范使用，并统一社会急救医疗人员服装。
明确要求的主语或事项与履行记录
-/
def check_584a32c36a02_17 : Rule :=
  ⟨"120是社会急救医疗的特殊标识，社会急救医疗指挥机构和社会急救医疗机构", .subject, "应当规范使用，并统一社会急救医疗人员服装"⟩
theorem rule_584a32c36a02_17 (e : Evidence) :
    review check_584a32c36a02_17 e = .supports ↔ e.scope check_584a32c36a02_17.lead = .yes ∧
      e.subject check_584a32c36a02_17.lead = .yes ∧ frameMatches check_584a32c36a02_17 e = .yes ∧ e.excepted = .no ∧
      found check_584a32c36a02_17 e true = true ∧ found check_584a32c36a02_17 e false = false :=
  support_iff check_584a32c36a02_17 e
example : tests check_584a32c36a02_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第二十条（节选）　社会急救医疗指挥机构调度员接到急救呼叫电话后，应当记录患者的病情、地址以及呼叫人的联系方式等信息并初步评估，根据评估情况按规定及时向社会急救医疗机构发出调度指令。
明确要求的办理场合与履行记录
-/
def check_584a32c36a02_20 : Rule :=
  ⟨"社会急救医疗指挥机构调度员接到急救呼叫电话后，", .event, "应当记录患者的病情、地址以及呼叫人的联系方式等信息并初步评估，根据评估情况按规定及时向社会急救医疗机构发出调度指令"⟩
theorem rule_584a32c36a02_20 (e : Evidence) :
    review check_584a32c36a02_20 e = .supports ↔ e.scope check_584a32c36a02_20.lead = .yes ∧
      e.subject check_584a32c36a02_20.lead = .yes ∧ frameMatches check_584a32c36a02_20 e = .yes ∧ e.excepted = .no ∧
      found check_584a32c36a02_20 e true = true ∧ found check_584a32c36a02_20 e false = false :=
  support_iff check_584a32c36a02_20 e
example : tests check_584a32c36a02_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第二十九条（节选）　学校、车站、机场、轨道交通站点、旅游景区（点）、大型商场、大型体育场馆等人员密集场所的管理单位，应当建立专业性或者群众性救护组织，制定社会急救医疗应急预案，按照国家要求配置必要急救药品、器械和设施，有条件的配备自动体外除颤仪等急救互救设施，并组织相关人员接受医疗急救技能培训。
明确要求的主语或事项与履行记录
-/
def check_584a32c36a02_29 : Rule :=
  ⟨"学校、车站、机场、轨道交通站点、旅游景区（点）、大型商场、大型体育场馆等人员密集场所的管理单位，", .subject, "应当建立专业性或者群众性救护组织，制定社会急救医疗应急预案，按照国家要求配置必要急救药品、器械和设施，有条件的配备自动体外除颤仪等急救互救设施，并组织相关人员接受医疗急救技能培训"⟩
theorem rule_584a32c36a02_29 (e : Evidence) :
    review check_584a32c36a02_29 e = .supports ↔ e.scope check_584a32c36a02_29.lead = .yes ∧
      e.subject check_584a32c36a02_29.lead = .yes ∧ frameMatches check_584a32c36a02_29 e = .yes ∧ e.excepted = .no ∧
      found check_584a32c36a02_29 e true = true ∧ found check_584a32c36a02_29 e false = false :=
  support_iff check_584a32c36a02_29 e
example : tests check_584a32c36a02_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第三十五条（节选）　社会急救医疗指挥机构和社会急救医疗机构的专业人员参加专业技术职务评审、考核和聘任时，与其他岗位医务人员同等条件的，评审考核聘任机构应当优先评定。
明确要求的前件与履行记录
-/
def check_584a32c36a02_35 : Rule :=
  ⟨"社会急救医疗指挥机构和社会急救医疗机构的专业人员参加专业技术职务评审、考核和聘任时，与其他岗位医务人员同等条件的，评审考核聘任机构", .condition, "应当优先评定"⟩
theorem rule_584a32c36a02_35 (e : Evidence) :
    review check_584a32c36a02_35 e = .supports ↔ e.scope check_584a32c36a02_35.lead = .yes ∧
      e.subject check_584a32c36a02_35.lead = .yes ∧ frameMatches check_584a32c36a02_35 e = .yes ∧ e.excepted = .no ∧
      found check_584a32c36a02_35 e true = true ∧ found check_584a32c36a02_35 e false = false :=
  support_iff check_584a32c36a02_35 e
example : tests check_584a32c36a02_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
