import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第十三条（节选）　列入立法计划的立法项目，有关的专门委员会和常务委员会法制工作委员会应当开展立法调研，
同一记录办理事项核对
-/
def check_fdd75db03942_13 : Rule :=
  ⟨"列入立法计划的立法项目，有关的专门委员会和常务委员会法制工作委员会应当", false, .actCarryOut, "立法调研"⟩
theorem rule_fdd75db03942_13 (e : Evidence) :
    review check_fdd75db03942_13 e = .matched ↔ backed check_fdd75db03942_13 e :=
  matched_iff check_fdd75db03942_13 e
example : tests check_fdd75db03942_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第十六条（节选）　闲置用地、待建用地、装饰装修场地应当设置符合城市容貌标准的围挡。
同一记录办理事项核对
-/
def check_ce749d8b58c7_16 : Rule :=
  ⟨"闲置用地、待建用地、装饰装修场地应当", false, .actSetUp, "符合城市容貌标准的围挡"⟩
theorem rule_ce749d8b58c7_16 (e : Evidence) :
    review check_ce749d8b58c7_16 e = .matched ↔ backed check_ce749d8b58c7_16 e :=
  matched_iff check_ce749d8b58c7_16 e
example : tests check_ce749d8b58c7_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第三十五条（节选）　装载砂石、砖块、渣土、水泥、沥青、混凝土等散装物品以及液体、生活垃圾、粪便的车辆应当采取密闭、覆盖等措施，
同一记录办理事项核对
-/
def check_ce749d8b58c7_35 : Rule :=
  ⟨"装载砂石、砖块、渣土、水泥、沥青、混凝土等散装物品以及液体、生活垃圾、粪便的车辆应当", false, .actTake, "密闭、覆盖等措施"⟩
theorem rule_ce749d8b58c7_35 (e : Evidence) :
    review check_ce749d8b58c7_35 e = .matched ↔ backed check_ce749d8b58c7_35 e :=
  matched_iff check_ce749d8b58c7_35 e
example : tests check_ce749d8b58c7_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第十条（节选）　从事城市公交、道路运输、船舶运输、环卫、邮政、快递、出租车以及非道路移动机械经营业务的企业事业单位和其他生产经营者，应当建立机动车船和非道路移动机械排气污染防治责任制度，
同一记录办理事项核对
-/
def check_8c644459e7ab_10 : Rule :=
  ⟨"从事城市公交、道路运输、船舶运输、环卫、邮政、快递、出租车以及非道路移动机械经营业务的企业事业单位和其他生产经营者，应当", false, .actBuild, "机动车船和非道路移动机械排气污染防治责任制度"⟩
theorem rule_8c644459e7ab_10 (e : Evidence) :
    review check_8c644459e7ab_10 e = .matched ↔ backed check_8c644459e7ab_10 e :=
  matched_iff check_8c644459e7ab_10 e
example : tests check_8c644459e7ab_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、规划引领、统筹推进、因地制宜、政府引导、社会参与的原则，
同一记录办理事项核对
-/
def check_a67b02c10b18_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态为本、规划引领、统筹推进、因地制宜、政府引导、社会参与的原则"⟩
theorem rule_a67b02c10b18_3 (e : Evidence) :
    review check_a67b02c10b18_3 e = .matched ↔ backed check_a67b02c10b18_3 e :=
  matched_iff check_a67b02c10b18_3 e
example : tests check_a67b02c10b18_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第二十条（节选）　石刻的复制、拓印，应当遵守不对石刻造成损害的原则，
同一记录办理事项核对
-/
def check_3054a57c1cae_20 : Rule :=
  ⟨"石刻的复制、拓印，应当", false, .actObserve, "不对石刻造成损害的原则"⟩
theorem rule_3054a57c1cae_20 (e : Evidence) :
    review check_3054a57c1cae_20 e = .matched ↔ backed check_3054a57c1cae_20 e :=
  matched_iff check_3054a57c1cae_20 e
example : tests check_3054a57c1cae_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第二十七条（节选）　市、县级人民政府的石刻保护工作应当接受同级人民代表大会常务委员会的监督。
同一记录办理事项核对
-/
def check_3054a57c1cae_27 : Rule :=
  ⟨"市、县级人民政府的石刻保护工作应当", false, .actUndergo, "同级人民代表大会常务委员会的监督"⟩
theorem rule_3054a57c1cae_27 (e : Evidence) :
    review check_3054a57c1cae_27 e = .matched ↔ backed check_3054a57c1cae_27 e :=
  matched_iff check_3054a57c1cae_27 e
example : tests check_3054a57c1cae_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第十一条（节选）　对纳入名录管理的可移动红军长征湘江战役红色资源，应当设置档案，
同一记录办理事项核对
-/
def check_dc4a1faa0598_11 : Rule :=
  ⟨"对纳入名录管理的可移动红军长征湘江战役红色资源，应当", false, .actSetUp, "档案"⟩
theorem rule_dc4a1faa0598_11 (e : Evidence) :
    review check_dc4a1faa0598_11 e = .matched ↔ backed check_dc4a1faa0598_11 e :=
  matched_iff check_dc4a1faa0598_11 e
example : tests check_dc4a1faa0598_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文节选
第五条（节选）　市、县级人民政府应当建立违法建设防控和查处协调联动机制，
同一记录办理事项核对
-/
def check_7dd1fb7a5705_5 : Rule :=
  ⟨"市、县级人民政府应当", false, .actBuild, "违法建设防控和查处协调联动机制"⟩
theorem rule_7dd1fb7a5705_5 (e : Evidence) :
    review check_7dd1fb7a5705_5 e = .matched ↔ backed check_7dd1fb7a5705_5 e :=
  matched_iff check_7dd1fb7a5705_5 e
example : tests check_7dd1fb7a5705_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
