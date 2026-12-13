import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第八条（节选）　物业服务人应当在街道办事处、镇人民政府指导下积极配合居民委员会开展工作，依法落实应急处置措施和其他管理措施。
明确要求的主语或事项与履行记录
-/
def check_a19fcb1ab656_8 : Rule :=
  ⟨"物业服务人", .subject, "应当在街道办事处、镇人民政府指导下积极配合居民委员会开展工作，依法落实应急处置措施和其他管理措施"⟩
theorem rule_a19fcb1ab656_8 (e : Evidence) :
    review check_a19fcb1ab656_8 e = .supports ↔ e.scope check_a19fcb1ab656_8.lead = .yes ∧
      e.subject check_a19fcb1ab656_8.lead = .yes ∧ frameMatches check_a19fcb1ab656_8 e = .yes ∧ e.excepted = .no ∧
      found check_a19fcb1ab656_8 e true = true ∧ found check_a19fcb1ab656_8 e false = false :=
  support_iff check_a19fcb1ab656_8 e
example : tests check_a19fcb1ab656_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第三条（节选）　凡需屠宰的生猪必须到定点屠宰厂（场）进行屠宰。
明确要求的主语或事项与履行记录
-/
def check_6c90f1998add_3 : Rule :=
  ⟨"凡需屠宰的生猪", .subject, "必须到定点屠宰厂（场）进行屠宰"⟩
theorem rule_6c90f1998add_3 (e : Evidence) :
    review check_6c90f1998add_3 e = .supports ↔ e.scope check_6c90f1998add_3.lead = .yes ∧
      e.subject check_6c90f1998add_3.lead = .yes ∧ frameMatches check_6c90f1998add_3 e = .yes ∧ e.excepted = .no ∧
      found check_6c90f1998add_3 e true = true ∧ found check_6c90f1998add_3 e false = false :=
  support_iff check_6c90f1998add_3 e
example : tests check_6c90f1998add_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第十二条（节选）　定点屠宰厂（场）应当严格执行国家发布的肉品卫生检验规定。
明确要求的主语或事项与履行记录
-/
def check_6c90f1998add_12 : Rule :=
  ⟨"定点屠宰厂（场）", .subject, "应当严格执行国家发布的肉品卫生检验规定"⟩
theorem rule_6c90f1998add_12 (e : Evidence) :
    review check_6c90f1998add_12 e = .supports ↔ e.scope check_6c90f1998add_12.lead = .yes ∧
      e.subject check_6c90f1998add_12.lead = .yes ∧ frameMatches check_6c90f1998add_12 e = .yes ∧ e.excepted = .no ∧
      found check_6c90f1998add_12 e true = true ∧ found check_6c90f1998add_12 e false = false :=
  support_iff check_6c90f1998add_12 e
example : tests check_6c90f1998add_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第四十七条（节选）　电梯造成人身伤害，投保电梯安全责任保险并在保险责任范围内的，保险机构应当按照约定先行垫付抢救治疗费用。
明确要求的前件与履行记录
-/
def check_67190466cbb5_47 : Rule :=
  ⟨"电梯造成人身伤害，投保电梯安全责任保险并在保险责任范围内的，保险机构", .condition, "应当按照约定先行垫付抢救治疗费用"⟩
theorem rule_67190466cbb5_47 (e : Evidence) :
    review check_67190466cbb5_47 e = .supports ↔ e.scope check_67190466cbb5_47.lead = .yes ∧
      e.subject check_67190466cbb5_47.lead = .yes ∧ frameMatches check_67190466cbb5_47 e = .yes ∧ e.excepted = .no ∧
      found check_67190466cbb5_47 e true = true ∧ found check_67190466cbb5_47 e false = false :=
  support_iff check_67190466cbb5_47 e
example : tests check_67190466cbb5_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第十五条（节选）　从事院前医疗急救的医师、护士应当具备法定资格；
明确要求的主语或事项与履行记录
-/
def check_a3808cc90842_15 : Rule :=
  ⟨"从事院前医疗急救的医师、护士", .subject, "应当具备法定资格"⟩
theorem rule_a3808cc90842_15 (e : Evidence) :
    review check_a3808cc90842_15 e = .supports ↔ e.scope check_a3808cc90842_15.lead = .yes ∧
      e.subject check_a3808cc90842_15.lead = .yes ∧ frameMatches check_a3808cc90842_15 e = .yes ∧ e.excepted = .no ∧
      found check_a3808cc90842_15 e true = true ∧ found check_a3808cc90842_15 e false = false :=
  support_iff check_a3808cc90842_15 e
example : tests check_a3808cc90842_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第二十五条（节选）　到达急救现场前，急救人员应当与呼救者保持经常联系，指导自救并进一步确认候车地点。
明确要求的办理场合与履行记录
-/
def check_a3808cc90842_25 : Rule :=
  ⟨"到达急救现场前，急救人员", .event, "应当与呼救者保持经常联系，指导自救并进一步确认候车地点"⟩
theorem rule_a3808cc90842_25 (e : Evidence) :
    review check_a3808cc90842_25 e = .supports ↔ e.scope check_a3808cc90842_25.lead = .yes ∧
      e.subject check_a3808cc90842_25.lead = .yes ∧ frameMatches check_a3808cc90842_25 e = .yes ∧ e.excepted = .no ∧
      found check_a3808cc90842_25 e true = true ∧ found check_a3808cc90842_25 e false = false :=
  support_iff check_a3808cc90842_25 e
example : tests check_a3808cc90842_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第三十七条（节选）　火车站、长途汽车站、体育场馆、会展场馆、酒店宾馆、大型购物和文化娱乐场所、旅游景区、学校等人员密集场所的经营管理单位，建筑施工、矿山、交通运输、危险品生产经营、大型企业、居民委员会、村民委员会以及其他容易发生灾害事故的单位，应当建立专业性或者群众性救护组织，配置必要的急救药品和器械，组织人员接受急救知识和技能培训，在灾害事故发生时协助院前医疗急救人员进行现场救治。
明确要求的主语或事项与履行记录
-/
def check_a3808cc90842_37 : Rule :=
  ⟨"火车站、长途汽车站、体育场馆、会展场馆、酒店宾馆、大型购物和文化娱乐场所、旅游景区、学校等人员密集场所的经营管理单位，建筑施工、矿山、交通运输、危险品生产经营、大型企业、居民委员会、村民委员会以及其他容易发生灾害事故的单位，", .subject, "应当建立专业性或者群众性救护组织，配置必要的急救药品和器械，组织人员接受急救知识和技能培训，在灾害事故发生时协助院前医疗急救人员进行现场救治"⟩
theorem rule_a3808cc90842_37 (e : Evidence) :
    review check_a3808cc90842_37 e = .supports ↔ e.scope check_a3808cc90842_37.lead = .yes ∧
      e.subject check_a3808cc90842_37.lead = .yes ∧ frameMatches check_a3808cc90842_37 e = .yes ∧ e.excepted = .no ∧
      found check_a3808cc90842_37 e true = true ∧ found check_a3808cc90842_37 e false = false :=
  support_iff check_a3808cc90842_37 e
example : tests check_a3808cc90842_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
