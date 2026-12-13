import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第三条（节选）　本市校外实践教育应当全面贯彻党的教育方针，
正向行为及其限定核对
-/
def check_528fa7c693c3_3 : Rule :=
  ⟨"本市校外实践教育", .duty, (some "全面"), "贯彻", "党的教育方针"⟩
theorem rule_528fa7c693c3_3 (e : Evidence) :
    review check_528fa7c693c3_3 e = .fulfilled ∨ review check_528fa7c693c3_3 e = .exercised ∨
      review check_528fa7c693c3_3 e = .prohibited ↔ occurred check_528fa7c693c3_3 e :=
  event_iff check_528fa7c693c3_3 e
example : tests check_528fa7c693c3_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第二十条（节选）　组织展销会或者为销售者提供场地、设施的单位或者个人，在展销会结束或者场地、设施租赁期满后，应当依法承担瑕疵、缺陷产品的质量责任，
正向行为及其限定核对
-/
def check_2515c7d45b79_20 : Rule :=
  ⟨"组织展销会或者为销售者提供场地、设施的单位或者个人，在展销会结束或者场地、设施租赁期满后，", .duty, (some "依法"), "承担", "瑕疵、缺陷产品的质量责任"⟩
theorem rule_2515c7d45b79_20 (e : Evidence) :
    review check_2515c7d45b79_20 e = .fulfilled ∨ review check_2515c7d45b79_20 e = .exercised ∨
      review check_2515c7d45b79_20 e = .prohibited ↔ occurred check_2515c7d45b79_20 e :=
  event_iff check_2515c7d45b79_20 e
example : tests check_2515c7d45b79_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第六条（节选）　专门委员会分党组应当贯彻落实好中央、市委的决策部署和市人大常委会党组的要求，
正向行为及其限定核对
-/
def check_67e45eb19923_6 : Rule :=
  ⟨"专门委员会分党组", .duty, none, "贯彻", "落实好中央、市委的决策部署和市人大常委会党组的要求"⟩
theorem rule_67e45eb19923_6 (e : Evidence) :
    review check_67e45eb19923_6 e = .fulfilled ∨ review check_67e45eb19923_6 e = .exercised ∨
      review check_67e45eb19923_6 e = .prohibited ↔ occurred check_67e45eb19923_6 e :=
  event_iff check_67e45eb19923_6 e
example : tests check_67e45eb19923_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第十九条（节选）　区人民代表大会及其常务委员会和乡镇人民代表大会应当加强全口径预算、决算审查和监督，
正向行为及其限定核对
-/
def check_e21a86e8a194_19 : Rule :=
  ⟨"区人民代表大会及其常务委员会和乡镇人民代表大会", .duty, none, "加强", "全口径预算、决算审查和监督"⟩
theorem rule_e21a86e8a194_19 (e : Evidence) :
    review check_e21a86e8a194_19 e = .fulfilled ∨ review check_e21a86e8a194_19 e = .exercised ∨
      review check_e21a86e8a194_19 e = .prohibited ↔ occurred check_e21a86e8a194_19 e :=
  event_iff check_e21a86e8a194_19 e
example : tests check_e21a86e8a194_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第二十四条（节选）　代表各项活动的必需经费应当列入本级财政预算。
正向行为及其限定核对
-/
def check_e21a86e8a194_24 : Rule :=
  ⟨"代表各项活动的必需经费", .duty, none, "列入", "本级财政预算"⟩
theorem rule_e21a86e8a194_24 (e : Evidence) :
    review check_e21a86e8a194_24 e = .fulfilled ∨ review check_e21a86e8a194_24 e = .exercised ∨
      review check_e21a86e8a194_24 e = .prohibited ↔ occurred check_e21a86e8a194_24 e :=
  event_iff check_e21a86e8a194_24 e
example : tests check_e21a86e8a194_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第九条（节选）　备案审查工作应当贯彻全过程人民民主理念，
正向行为及其限定核对
-/
def check_5b5b877011dc_9 : Rule :=
  ⟨"备案审查工作", .duty, none, "贯彻", "全过程人民民主理念"⟩
theorem rule_5b5b877011dc_9 (e : Evidence) :
    review check_5b5b877011dc_9 e = .fulfilled ∨ review check_5b5b877011dc_9 e = .exercised ∨
      review check_5b5b877011dc_9 e = .prohibited ↔ occurred check_5b5b877011dc_9 e :=
  event_iff check_5b5b877011dc_9 e
example : tests check_5b5b877011dc_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第十二条（节选）　列席会议可以采用在会议现场或者通过网络视频等方式。
可选行为及其限定核对
-/
def check_38835c5162f5_12 : Rule :=
  ⟨"列席会议", .option, none, "采用", "在会议现场或者通过网络视频等方式"⟩
theorem rule_38835c5162f5_12 (e : Evidence) :
    review check_38835c5162f5_12 e = .fulfilled ∨ review check_38835c5162f5_12 e = .exercised ∨
      review check_38835c5162f5_12 e = .prohibited ↔ occurred check_38835c5162f5_12 e :=
  event_iff check_38835c5162f5_12 e
example : tests check_38835c5162f5_12 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第六十二条（节选）　代表提出质询案，必须使用专用纸，
正向行为及其限定核对
-/
def check_7de648ef3620_62 : Rule :=
  ⟨"代表提出质询案，", .duty, none, "使用", "专用纸"⟩
theorem rule_7de648ef3620_62 (e : Evidence) :
    review check_7de648ef3620_62 e = .fulfilled ∨ review check_7de648ef3620_62 e = .exercised ∨
      review check_7de648ef3620_62 e = .prohibited ↔ occurred check_7de648ef3620_62 e :=
  event_iff check_7de648ef3620_62 e
example : tests check_7de648ef3620_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第十八条（节选）　行业协会或者行业价格协调组织应当依法开展行业内的价格管理、协调工作，
正向行为及其限定核对
-/
def check_af5ba4684db7_18 : Rule :=
  ⟨"行业协会或者行业价格协调组织", .duty, (some "依法"), "开展", "行业内的价格管理、协调工作"⟩
theorem rule_af5ba4684db7_18 (e : Evidence) :
    review check_af5ba4684db7_18 e = .fulfilled ∨ review check_af5ba4684db7_18 e = .exercised ∨
      review check_af5ba4684db7_18 e = .prohibited ↔ occurred check_af5ba4684db7_18 e :=
  event_iff check_af5ba4684db7_18 e
example : tests check_af5ba4684db7_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第二十三条（节选）　海关应当优化会展活动展品的通关手续和监管流程，
正向行为及其限定核对
-/
def check_56181f5cf451_23 : Rule :=
  ⟨"海关", .duty, none, "优化", "会展活动展品的通关手续和监管流程"⟩
theorem rule_56181f5cf451_23 (e : Evidence) :
    review check_56181f5cf451_23 e = .fulfilled ∨ review check_56181f5cf451_23 e = .exercised ∨
      review check_56181f5cf451_23 e = .prohibited ↔ occurred check_56181f5cf451_23 e :=
  event_iff check_56181f5cf451_23 e
example : tests check_56181f5cf451_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第三十条（节选）　场馆单位、举办单位等不得滥用市场支配地位，
禁止行为与对象同案核对
-/
def check_56181f5cf451_30 : Rule :=
  ⟨"场馆单位、举办单位等", .ban, none, "滥用", "市场支配地位"⟩
theorem rule_56181f5cf451_30 (e : Evidence) :
    review check_56181f5cf451_30 e = .fulfilled ∨ review check_56181f5cf451_30 e = .exercised ∨
      review check_56181f5cf451_30 e = .prohibited ↔ occurred check_56181f5cf451_30 e :=
  event_iff check_56181f5cf451_30 e
example : tests check_56181f5cf451_30 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第五十三条（节选）　对非营利性展示活动的促进、服务和规范，可以参照适用本条例。
可选行为及其限定核对
-/
def check_56181f5cf451_53 : Rule :=
  ⟨"对非营利性展示活动的促进、服务和规范，", .option, none, "参照", "适用本条例"⟩
theorem rule_56181f5cf451_53 (e : Evidence) :
    review check_56181f5cf451_53 e = .fulfilled ∨ review check_56181f5cf451_53 e = .exercised ∨
      review check_56181f5cf451_53 e = .prohibited ↔ occurred check_56181f5cf451_53 e :=
  event_iff check_56181f5cf451_53 e
example : tests check_56181f5cf451_53 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第六十条（节选）　供水、供电、供气等专业单位应当承担分户计量表和分户计量表前管线、设施设备的维修养护责任。
正向行为及其限定核对
-/
def check_8951bc663b8b_60 : Rule :=
  ⟨"供水、供电、供气等专业单位", .duty, none, "承担", "分户计量表和分户计量表前管线、设施设备的维修养护责任"⟩
theorem rule_8951bc663b8b_60 (e : Evidence) :
    review check_8951bc663b8b_60 e = .fulfilled ∨ review check_8951bc663b8b_60 e = .exercised ∨
      review check_8951bc663b8b_60 e = .prohibited ↔ occurred check_8951bc663b8b_60 e :=
  event_iff check_8951bc663b8b_60 e
example : tests check_8951bc663b8b_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第六十七条（节选）　业主大会、业主委员会应当委托有资质的中介机构对专项维修资金、公共收益的收支情况以及业主委员会工作经费进行年度财务审计和换届财务审计。
正向行为及其限定核对
-/
def check_8951bc663b8b_67 : Rule :=
  ⟨"业主大会、业主委员会", .duty, none, "委托", "有资质的中介机构对专项维修资金、公共收益的收支情况以及业主委员会工作经费进行年度财务审计和换届财务审计"⟩
theorem rule_8951bc663b8b_67 (e : Evidence) :
    review check_8951bc663b8b_67 e = .fulfilled ∨ review check_8951bc663b8b_67 e = .exercised ∨
      review check_8951bc663b8b_67 e = .prohibited ↔ occurred check_8951bc663b8b_67 e :=
  event_iff check_8951bc663b8b_67 e
example : tests check_8951bc663b8b_67 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第五十条（节选）　人民法院在登记立案前应当引导当事人优先通过非诉讼争议解决中心或者多元化解矛盾纠纷信息化平台选择调解组织先行调解，
正向行为及其限定核对
-/
def check_6fc2556db1f8_50 : Rule :=
  ⟨"人民法院在登记立案前", .duty, none, "引导", "当事人优先通过非诉讼争议解决中心或者多元化解矛盾纠纷信息化平台选择调解组织先行调解"⟩
theorem rule_6fc2556db1f8_50 (e : Evidence) :
    review check_6fc2556db1f8_50 e = .fulfilled ∨ review check_6fc2556db1f8_50 e = .exercised ∨
      review check_6fc2556db1f8_50 e = .prohibited ↔ occurred check_6fc2556db1f8_50 e :=
  event_iff check_6fc2556db1f8_50 e
example : tests check_6fc2556db1f8_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第十一条（节选）　旅游线路应当纳入线网规划。
正向行为及其限定核对
-/
def check_af824487afce_11 : Rule :=
  ⟨"旅游线路", .duty, none, "纳入", "线网规划"⟩
theorem rule_af824487afce_11 (e : Evidence) :
    review check_af824487afce_11 e = .fulfilled ∨ review check_af824487afce_11 e = .exercised ∨
      review check_af824487afce_11 e = .prohibited ↔ occurred check_af824487afce_11 e :=
  event_iff check_af824487afce_11 e
example : tests check_af824487afce_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第八条（节选）　本市公路规划、建设、养护和管理应当贯彻绿色发展理念，
正向行为及其限定核对
-/
def check_a738fb39af4d_8 : Rule :=
  ⟨"本市公路规划、建设、养护和管理", .duty, none, "贯彻", "绿色发展理念"⟩
theorem rule_a738fb39af4d_8 (e : Evidence) :
    review check_a738fb39af4d_8 e = .fulfilled ∨ review check_a738fb39af4d_8 e = .exercised ∨
      review check_a738fb39af4d_8 e = .prohibited ↔ occurred check_a738fb39af4d_8 e :=
  event_iff check_a738fb39af4d_8 e
example : tests check_a738fb39af4d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第三十条（节选）　养犬人应当遵守公约或者规约。
正向行为及其限定核对
-/
def check_bd4abe27c286_30 : Rule :=
  ⟨"养犬人", .duty, none, "遵守", "公约或者规约"⟩
theorem rule_bd4abe27c286_30 (e : Evidence) :
    review check_bd4abe27c286_30 e = .fulfilled ∨ review check_bd4abe27c286_30 e = .exercised ∨
      review check_bd4abe27c286_30 e = .prohibited ↔ occurred check_bd4abe27c286_30 e :=
  event_iff check_bd4abe27c286_30 e
example : tests check_bd4abe27c286_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当委托居民委员会、村民委员会，
正向行为及其限定核对
-/
def check_47edc0560861_24 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .duty, none, "委托", "居民委员会、村民委员会"⟩
theorem rule_47edc0560861_24 (e : Evidence) :
    review check_47edc0560861_24 e = .fulfilled ∨ review check_47edc0560861_24 e = .exercised ∨
      review check_47edc0560861_24 e = .prohibited ↔ occurred check_47edc0560861_24 e :=
  event_iff check_47edc0560861_24 e
example : tests check_47edc0560861_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第二十五条（节选）　年度收益分配方案应当符合国家和本市有关规定，
正向行为及其限定核对
-/
def check_9bb66f7a66d1_25 : Rule :=
  ⟨"年度收益分配方案", .duty, none, "符合", "国家和本市有关规定"⟩
theorem rule_9bb66f7a66d1_25 (e : Evidence) :
    review check_9bb66f7a66d1_25 e = .fulfilled ∨ review check_9bb66f7a66d1_25 e = .exercised ∨
      review check_9bb66f7a66d1_25 e = .prohibited ↔ occurred check_9bb66f7a66d1_25 e :=
  event_iff check_9bb66f7a66d1_25 e
example : tests check_9bb66f7a66d1_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第十二条（节选）　从事车辆租赁服务的经营者，必须符合第九条第（一）、（二）、（四）项的规定。
正向行为及其限定核对
-/
def check_b73823c17155_12 : Rule :=
  ⟨"从事车辆租赁服务的经营者，", .duty, none, "符合", "第九条第（一）、（二）、（四）项的规定"⟩
theorem rule_b73823c17155_12 (e : Evidence) :
    review check_b73823c17155_12 e = .fulfilled ∨ review check_b73823c17155_12 e = .exercised ∨
      review check_b73823c17155_12 e = .prohibited ↔ occurred check_b73823c17155_12 e :=
  event_iff check_b73823c17155_12 e
example : tests check_b73823c17155_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第十八条（节选）　遇有抢险救灾、主要客运集散点供车严重不足、重大活动等特殊情况时，经营者应当服从市运输管理处或者区运输管理机构的统一指挥。
正向行为及其限定核对
-/
def check_b73823c17155_18 : Rule :=
  ⟨"遇有抢险救灾、主要客运集散点供车严重不足、重大活动等特殊情况时，经营者", .duty, none, "服从", "市运输管理处或者区运输管理机构的统一指挥"⟩
theorem rule_b73823c17155_18 (e : Evidence) :
    review check_b73823c17155_18 e = .fulfilled ∨ review check_b73823c17155_18 e = .exercised ∨
      review check_b73823c17155_18 e = .prohibited ↔ occurred check_b73823c17155_18 e :=
  event_iff check_b73823c17155_18 e
example : tests check_b73823c17155_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第三十四条（节选）　用户承租车辆，应当提交有关证明或者证件。
正向行为及其限定核对
-/
def check_b73823c17155_34 : Rule :=
  ⟨"用户承租车辆，", .duty, none, "提交", "有关证明或者证件"⟩
theorem rule_b73823c17155_34 (e : Evidence) :
    review check_b73823c17155_34 e = .fulfilled ∨ review check_b73823c17155_34 e = .exercised ∨
      review check_b73823c17155_34 e = .prohibited ↔ occurred check_b73823c17155_34 e :=
  event_iff check_b73823c17155_34 e
example : tests check_b73823c17155_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_46784262d050_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_46784262d050_4 (e : Evidence) :
    review check_46784262d050_4 e = .fulfilled ∨ review check_46784262d050_4 e = .exercised ∨
      review check_46784262d050_4 e = .prohibited ↔ occurred check_46784262d050_4 e :=
  event_iff check_46784262d050_4 e
example : tests check_46784262d050_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第五条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_46784262d050_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_46784262d050_5 (e : Evidence) :
    review check_46784262d050_5 e = .fulfilled ∨ review check_46784262d050_5 e = .exercised ∨
      review check_46784262d050_5 e = .prohibited ↔ occurred check_46784262d050_5 e :=
  event_iff check_46784262d050_5 e
example : tests check_46784262d050_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第八条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_46784262d050_8 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_46784262d050_8 (e : Evidence) :
    review check_46784262d050_8 e = .fulfilled ∨ review check_46784262d050_8 e = .exercised ∨
      review check_46784262d050_8 e = .prohibited ↔ occurred check_46784262d050_8 e :=
  event_iff check_46784262d050_8 e
example : tests check_46784262d050_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第八十八条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_46784262d050_88 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_46784262d050_88 (e : Evidence) :
    review check_46784262d050_88 e = .fulfilled ∨ review check_46784262d050_88 e = .exercised ∨
      review check_46784262d050_88 e = .prohibited ↔ occurred check_46784262d050_88 e :=
  event_iff check_46784262d050_88 e
example : tests check_46784262d050_88 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第四十一条（节选）　劳动合同解除或者终止，用人单位应当出具解除或者终止劳动合同关系的有效证明。
正向行为及其限定核对
-/
def check_0c5515efa38c_41 : Rule :=
  ⟨"劳动合同解除或者终止，用人单位", .duty, none, "出具", "解除或者终止劳动合同关系的有效证明"⟩
theorem rule_0c5515efa38c_41 (e : Evidence) :
    review check_0c5515efa38c_41 e = .fulfilled ∨ review check_0c5515efa38c_41 e = .exercised ∨
      review check_0c5515efa38c_41 e = .prohibited ↔ occurred check_0c5515efa38c_41 e :=
  event_iff check_0c5515efa38c_41 e
example : tests check_0c5515efa38c_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第十九条（节选）　人大街道工委的工作经费应当纳入街道部门预算，
正向行为及其限定核对
-/
def check_6922a75821e5_19 : Rule :=
  ⟨"人大街道工委的工作经费", .duty, none, "纳入", "街道部门预算"⟩
theorem rule_6922a75821e5_19 (e : Evidence) :
    review check_6922a75821e5_19 e = .fulfilled ∨ review check_6922a75821e5_19 e = .exercised ∨
      review check_6922a75821e5_19 e = .prohibited ↔ occurred check_6922a75821e5_19 e :=
  event_iff check_6922a75821e5_19 e
example : tests check_6922a75821e5_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第六条（节选）　区和乡镇人民代表大会的代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_c4eb1675a11e_6 : Rule :=
  ⟨"区和乡镇人民代表大会的代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_c4eb1675a11e_6 (e : Evidence) :
    review check_c4eb1675a11e_6 e = .fulfilled ∨ review check_c4eb1675a11e_6 e = .exercised ∨
      review check_c4eb1675a11e_6 e = .prohibited ↔ occurred check_c4eb1675a11e_6 e :=
  event_iff check_c4eb1675a11e_6 e
example : tests check_c4eb1675a11e_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第六条（节选）　本市各级归国华侨联合会应当宣传贯彻法律法规和侨务政策，
正向行为及其限定核对
-/
def check_16b1c498444e_6 : Rule :=
  ⟨"本市各级归国华侨联合会", .duty, none, "宣传", "贯彻法律法规和侨务政策"⟩
theorem rule_16b1c498444e_6 (e : Evidence) :
    review check_16b1c498444e_6 e = .fulfilled ∨ review check_16b1c498444e_6 e = .exercised ∨
      review check_16b1c498444e_6 e = .prohibited ↔ occurred check_16b1c498444e_6 e :=
  event_iff check_16b1c498444e_6 e
example : tests check_16b1c498444e_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第六条（节选）　台湾同胞投资企业应当依法开展生产经营活动，
正向行为及其限定核对
-/
def check_be7c0a20b66a_6 : Rule :=
  ⟨"台湾同胞投资企业", .duty, (some "依法"), "开展", "生产经营活动"⟩
theorem rule_be7c0a20b66a_6 (e : Evidence) :
    review check_be7c0a20b66a_6 e = .fulfilled ∨ review check_be7c0a20b66a_6 e = .exercised ∨
      review check_be7c0a20b66a_6 e = .prohibited ↔ occurred check_be7c0a20b66a_6 e :=
  event_iff check_be7c0a20b66a_6 e
example : tests check_be7c0a20b66a_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第三十六条（节选）　地名标志的设置人应当保持地名标志的清晰和完好，
正向行为及其限定核对
-/
def check_ca0bdcdcb82c_36 : Rule :=
  ⟨"地名标志的设置人", .duty, none, "保持", "地名标志的清晰和完好"⟩
theorem rule_ca0bdcdcb82c_36 (e : Evidence) :
    review check_ca0bdcdcb82c_36 e = .fulfilled ∨ review check_ca0bdcdcb82c_36 e = .exercised ∨
      review check_ca0bdcdcb82c_36 e = .prohibited ↔ occurred check_ca0bdcdcb82c_36 e :=
  event_iff check_ca0bdcdcb82c_36 e
example : tests check_ca0bdcdcb82c_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第三十二条（节选）　在线监测设备作为环境污染治理设施的组成部分，应当保持正常运行。
正向行为及其限定核对
-/
def check_8cf39f0bccc5_32 : Rule :=
  ⟨"在线监测设备作为环境污染治理设施的组成部分，", .duty, none, "保持", "正常运行"⟩
theorem rule_8cf39f0bccc5_32 (e : Evidence) :
    review check_8cf39f0bccc5_32 e = .fulfilled ∨ review check_8cf39f0bccc5_32 e = .exercised ∨
      review check_8cf39f0bccc5_32 e = .prohibited ↔ occurred check_8cf39f0bccc5_32 e :=
  event_iff check_8cf39f0bccc5_32 e
example : tests check_8cf39f0bccc5_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第五十六条（节选）　装卸、运输易产生扬尘污染的物料的车辆，应当采用密闭化措施。
正向行为及其限定核对
-/
def check_8cf39f0bccc5_56 : Rule :=
  ⟨"装卸、运输易产生扬尘污染的物料的车辆，", .duty, none, "采用", "密闭化措施"⟩
theorem rule_8cf39f0bccc5_56 (e : Evidence) :
    review check_8cf39f0bccc5_56 e = .fulfilled ∨ review check_8cf39f0bccc5_56 e = .exercised ∨
      review check_8cf39f0bccc5_56 e = .prohibited ↔ occurred check_8cf39f0bccc5_56 e :=
  event_iff check_8cf39f0bccc5_56 e
example : tests check_8cf39f0bccc5_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第十八条（节选）　妇女联合会应当积极参与涉及妇女权益的地方性法规、政府规章和其他规范性文件的制定或者修改。
正向行为及其限定核对
-/
def check_60170d42a2fb_18 : Rule :=
  ⟨"妇女联合会", .duty, (some "积极"), "参与", "涉及妇女权益的地方性法规、政府规章和其他规范性文件的制定或者修改"⟩
theorem rule_60170d42a2fb_18 (e : Evidence) :
    review check_60170d42a2fb_18 e = .fulfilled ∨ review check_60170d42a2fb_18 e = .exercised ∨
      review check_60170d42a2fb_18 e = .prohibited ↔ occurred check_60170d42a2fb_18 e :=
  event_iff check_60170d42a2fb_18 e
example : tests check_60170d42a2fb_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第五十条（节选）　在夫妻共同财产、家庭共有财产关系中，不得侵害妇女依法享有的权益。
禁止行为与对象同案核对
-/
def check_60170d42a2fb_50 : Rule :=
  ⟨"在夫妻共同财产、家庭共有财产关系中，", .ban, none, "侵害", "妇女依法享有的权益"⟩
theorem rule_60170d42a2fb_50 (e : Evidence) :
    review check_60170d42a2fb_50 e = .fulfilled ∨ review check_60170d42a2fb_50 e = .exercised ∨
      review check_60170d42a2fb_50 e = .prohibited ↔ occurred check_60170d42a2fb_50 e :=
  event_iff check_60170d42a2fb_50 e
example : tests check_60170d42a2fb_50 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第六十六条（节选）　国家机关、社会团体、企业事业单位对侵害妇女权益的行为，可以支持受侵害的妇女向人民法院起诉。
可选行为及其限定核对
-/
def check_60170d42a2fb_66 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位对侵害妇女权益的行为，", .option, none, "支持", "受侵害的妇女向人民法院起诉"⟩
theorem rule_60170d42a2fb_66 (e : Evidence) :
    review check_60170d42a2fb_66 e = .fulfilled ∨ review check_60170d42a2fb_66 e = .exercised ∨
      review check_60170d42a2fb_66 e = .prohibited ↔ occurred check_60170d42a2fb_66 e :=
  event_iff check_60170d42a2fb_66 e
example : tests check_60170d42a2fb_66 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第七条（节选）　父母或者其他监护人应当依法履行抚养与教育儿童的责任，
正向行为及其限定核对
-/
def check_c1af9d7fab8a_7 : Rule :=
  ⟨"父母或者其他监护人", .duty, (some "依法"), "履行", "抚养与教育儿童的责任"⟩
theorem rule_c1af9d7fab8a_7 (e : Evidence) :
    review check_c1af9d7fab8a_7 e = .fulfilled ∨ review check_c1af9d7fab8a_7 e = .exercised ∨
      review check_c1af9d7fab8a_7 e = .prohibited ↔ occurred check_c1af9d7fab8a_7 e :=
  event_iff check_c1af9d7fab8a_7 e
example : tests check_c1af9d7fab8a_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第五十四条（节选）　任何组织在对外进行经贸、文化、教育、卫生、体育，以及其他交往活动中，不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_d24e8c610dab_54 : Rule :=
  ⟨"任何组织在对外进行经贸、文化、教育、卫生、体育，以及其他交往活动中，", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_d24e8c610dab_54 (e : Evidence) :
    review check_d24e8c610dab_54 e = .fulfilled ∨ review check_d24e8c610dab_54 e = .exercised ∨
      review check_d24e8c610dab_54 e = .prohibited ↔ occurred check_d24e8c610dab_54 e :=
  event_iff check_d24e8c610dab_54 e
example : tests check_d24e8c610dab_54 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第五十六条（节选）　宗教事务部门应当予以协助配合。
正向行为及其限定核对
-/
def check_d24e8c610dab_56 : Rule :=
  ⟨"宗教事务部门", .duty, none, "予以", "协助配合"⟩
theorem rule_d24e8c610dab_56 (e : Evidence) :
    review check_d24e8c610dab_56 e = .fulfilled ∨ review check_d24e8c610dab_56 e = .exercised ∨
      review check_d24e8c610dab_56 e = .prohibited ↔ occurred check_d24e8c610dab_56 e :=
  event_iff check_d24e8c610dab_56 e
example : tests check_d24e8c610dab_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第三十八条（节选）　实施素质教育应当符合教育教学规律，
正向行为及其限定核对
-/
def check_3cfef4b3db1f_38 : Rule :=
  ⟨"实施素质教育", .duty, none, "符合", "教育教学规律"⟩
theorem rule_3cfef4b3db1f_38 (e : Evidence) :
    review check_3cfef4b3db1f_38 e = .fulfilled ∨ review check_3cfef4b3db1f_38 e = .exercised ∨
      review check_3cfef4b3db1f_38 e = .prohibited ↔ occurred check_3cfef4b3db1f_38 e :=
  event_iff check_3cfef4b3db1f_38 e
example : tests check_3cfef4b3db1f_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第四十四条（节选）　代表依法执行代表职务，代表所在单位必须给予时间保障，
正向行为及其限定核对
-/
def check_862463fa6200_44 : Rule :=
  ⟨"代表依法执行代表职务，代表所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_862463fa6200_44 (e : Evidence) :
    review check_862463fa6200_44 e = .fulfilled ∨ review check_862463fa6200_44 e = .exercised ∨
      review check_862463fa6200_44 e = .prohibited ↔ occurred check_862463fa6200_44 e :=
  event_iff check_862463fa6200_44 e
example : tests check_862463fa6200_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第五十二条（节选）　市、区人民代表大会常务委员会，乡、镇人民代表大会主席团应当建立代表联系原选区选民或者原选举单位和人民群众的制度。
正向行为及其限定核对
-/
def check_862463fa6200_52 : Rule :=
  ⟨"市、区人民代表大会常务委员会，乡、镇人民代表大会主席团", .duty, none, "建立", "代表联系原选区选民或者原选举单位和人民群众的制度"⟩
theorem rule_862463fa6200_52 (e : Evidence) :
    review check_862463fa6200_52 e = .fulfilled ∨ review check_862463fa6200_52 e = .exercised ∨
      review check_862463fa6200_52 e = .prohibited ↔ occurred check_862463fa6200_52 e :=
  event_iff check_862463fa6200_52 e
example : tests check_862463fa6200_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第六十三条（节选）　代表执行代表职务的活动，不得接受企业事业单位、社会团体和个人出资赞助。
禁止行为与对象同案核对
-/
def check_862463fa6200_63 : Rule :=
  ⟨"代表执行代表职务的活动，", .ban, none, "接受", "企业事业单位、社会团体和个人出资赞助"⟩
theorem rule_862463fa6200_63 (e : Evidence) :
    review check_862463fa6200_63 e = .fulfilled ∨ review check_862463fa6200_63 e = .exercised ∨
      review check_862463fa6200_63 e = .prohibited ↔ occurred check_862463fa6200_63 e :=
  event_iff check_862463fa6200_63 e
example : tests check_862463fa6200_63 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第十六条（节选）　农业技术推广计划中的重点项目应当列入市和区、县的科技发展计划，
正向行为及其限定核对
-/
def check_ddc7d9b8d56c_16 : Rule :=
  ⟨"农业技术推广计划中的重点项目", .duty, none, "列入", "市和区、县的科技发展计划"⟩
theorem rule_ddc7d9b8d56c_16 (e : Evidence) :
    review check_ddc7d9b8d56c_16 e = .fulfilled ∨ review check_ddc7d9b8d56c_16 e = .exercised ∨
      review check_ddc7d9b8d56c_16 e = .prohibited ↔ occurred check_ddc7d9b8d56c_16 e :=
  event_iff check_ddc7d9b8d56c_16 e
example : tests check_ddc7d9b8d56c_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第二十二条（节选）　农民专业合作社应当依法建立农产品生产记录或者质量安全台账，
正向行为及其限定核对
-/
def check_e04cbaf9dbe2_22 : Rule :=
  ⟨"农民专业合作社", .duty, (some "依法"), "建立", "农产品生产记录或者质量安全台账"⟩
theorem rule_e04cbaf9dbe2_22 (e : Evidence) :
    review check_e04cbaf9dbe2_22 e = .fulfilled ∨ review check_e04cbaf9dbe2_22 e = .exercised ∨
      review check_e04cbaf9dbe2_22 e = .prohibited ↔ occurred check_e04cbaf9dbe2_22 e :=
  event_iff check_e04cbaf9dbe2_22 e
example : tests check_e04cbaf9dbe2_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第十三条（节选）　国家机关工作人员、教师、普通高等学校学生、编辑记者、中文字幕制作人员、校对人员以及誊印、牌匾、广告制作业文案工作人员等的汉字应用水平，应当分别达到国家规定的要求。
正向行为及其限定核对
-/
def check_073535fbf1cb_13 : Rule :=
  ⟨"国家机关工作人员、教师、普通高等学校学生、编辑记者、中文字幕制作人员、校对人员以及誊印、牌匾、广告制作业文案工作人员等的汉字应用水平，", .duty, (some "分别"), "达到", "国家规定的要求"⟩
theorem rule_073535fbf1cb_13 (e : Evidence) :
    review check_073535fbf1cb_13 e = .fulfilled ∨ review check_073535fbf1cb_13 e = .exercised ∨
      review check_073535fbf1cb_13 e = .prohibited ↔ occurred check_073535fbf1cb_13 e :=
  event_iff check_073535fbf1cb_13 e
example : tests check_073535fbf1cb_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第六条（节选）　战略预留区内的土地资源应当予以严格管控。
正向行为及其限定核对
-/
def check_0a5e96b40015_6 : Rule :=
  ⟨"战略预留区内的土地资源", .duty, none, "予以", "严格管控"⟩
theorem rule_0a5e96b40015_6 (e : Evidence) :
    review check_0a5e96b40015_6 e = .fulfilled ∨ review check_0a5e96b40015_6 e = .exercised ∨
      review check_0a5e96b40015_6 e = .prohibited ↔ occurred check_0a5e96b40015_6 e :=
  event_iff check_0a5e96b40015_6 e
example : tests check_0a5e96b40015_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第二十条（节选）　本市公共图书馆、科技馆、博物馆、纪念馆等社会公共文化设施，应当给予教师优待。
正向行为及其限定核对
-/
def check_338df1f281c2_20 : Rule :=
  ⟨"本市公共图书馆、科技馆、博物馆、纪念馆等社会公共文化设施，", .duty, none, "给予", "教师优待"⟩
theorem rule_338df1f281c2_20 (e : Evidence) :
    review check_338df1f281c2_20 e = .fulfilled ∨ review check_338df1f281c2_20 e = .exercised ∨
      review check_338df1f281c2_20 e = .prohibited ↔ occurred check_338df1f281c2_20 e :=
  event_iff check_338df1f281c2_20 e
example : tests check_338df1f281c2_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第二十七条（节选）　村民委员会应当自觉接受村民的监督，
正向行为及其限定核对
-/
def check_0fb7a48fcc14_27 : Rule :=
  ⟨"村民委员会", .duty, (some "自觉"), "接受", "村民的监督"⟩
theorem rule_0fb7a48fcc14_27 (e : Evidence) :
    review check_0fb7a48fcc14_27 e = .fulfilled ∨ review check_0fb7a48fcc14_27 e = .exercised ∨
      review check_0fb7a48fcc14_27 e = .prohibited ↔ occurred check_0fb7a48fcc14_27 e :=
  event_iff check_0fb7a48fcc14_27 e
example : tests check_0fb7a48fcc14_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第十六条（节选）　集会、游行、示威的负责人应当保证集会、游行、示威按照主管机关许可的事项进行，
正向行为及其限定核对
-/
def check_eb353d980f9d_16 : Rule :=
  ⟨"集会、游行、示威的负责人", .duty, none, "保证", "集会、游行、示威按照主管机关许可的事项进行"⟩
theorem rule_eb353d980f9d_16 (e : Evidence) :
    review check_eb353d980f9d_16 e = .fulfilled ∨ review check_eb353d980f9d_16 e = .exercised ∨
      review check_eb353d980f9d_16 e = .prohibited ↔ occurred check_eb353d980f9d_16 e :=
  event_iff check_eb353d980f9d_16 e
example : tests check_eb353d980f9d_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第二十三条（节选）　有关机关或者单位应当予以协助和配合。
正向行为及其限定核对
-/
def check_6bc15019d46f_23 : Rule :=
  ⟨"有关机关或者单位", .duty, none, "予以", "协助和配合"⟩
theorem rule_6bc15019d46f_23 (e : Evidence) :
    review check_6bc15019d46f_23 e = .fulfilled ∨ review check_6bc15019d46f_23 e = .exercised ∨
      review check_6bc15019d46f_23 e = .prohibited ↔ occurred check_6bc15019d46f_23 e :=
  event_iff check_6bc15019d46f_23 e
example : tests check_6bc15019d46f_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第三十八条（节选）　审计机关履行职责所必需的经费，应当列入财政预算，
正向行为及其限定核对
-/
def check_6bc15019d46f_38 : Rule :=
  ⟨"审计机关履行职责所必需的经费，", .duty, none, "列入", "财政预算"⟩
theorem rule_6bc15019d46f_38 (e : Evidence) :
    review check_6bc15019d46f_38 e = .fulfilled ∨ review check_6bc15019d46f_38 e = .exercised ∨
      review check_6bc15019d46f_38 e = .prohibited ↔ occurred check_6bc15019d46f_38 e :=
  event_iff check_6bc15019d46f_38 e
example : tests check_6bc15019d46f_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第十二条（节选）　任何单位和个人不得阻挠职工依法组建工会，
禁止行为与对象同案核对
-/
def check_104aa92e6ec7_12 : Rule :=
  ⟨"任何单位和个人", .ban, none, "阻挠", "职工依法组建工会"⟩
theorem rule_104aa92e6ec7_12 (e : Evidence) :
    review check_104aa92e6ec7_12 e = .fulfilled ∨ review check_104aa92e6ec7_12 e = .exercised ∨
      review check_104aa92e6ec7_12 e = .prohibited ↔ occurred check_104aa92e6ec7_12 e :=
  event_iff check_104aa92e6ec7_12 e
example : tests check_104aa92e6ec7_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第十六条（节选）　广播电台、电视台、报刊、互联网站等媒体应当宣传科学、文明、健康的体育健身项目和方法，
正向行为及其限定核对
-/
def check_35b03af98b37_16 : Rule :=
  ⟨"广播电台、电视台、报刊、互联网站等媒体", .duty, none, "宣传", "科学、文明、健康的体育健身项目和方法"⟩
theorem rule_35b03af98b37_16 (e : Evidence) :
    review check_35b03af98b37_16 e = .fulfilled ∨ review check_35b03af98b37_16 e = .exercised ∨
      review check_35b03af98b37_16 e = .prohibited ↔ occurred check_35b03af98b37_16 e :=
  event_iff check_35b03af98b37_16 e
example : tests check_35b03af98b37_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第九条（节选）　实行监理的建设工程，其所用的建设工程材料的质量和使用情况，应当纳入建设工程的监理范围。
正向行为及其限定核对
-/
def check_c911e051243c_9 : Rule :=
  ⟨"实行监理的建设工程，其所用的建设工程材料的质量和使用情况，", .duty, none, "纳入", "建设工程的监理范围"⟩
theorem rule_c911e051243c_9 (e : Evidence) :
    review check_c911e051243c_9 e = .fulfilled ∨ review check_c911e051243c_9 e = .exercised ∨
      review check_c911e051243c_9 e = .prohibited ↔ occurred check_c911e051243c_9 e :=
  event_iff check_c911e051243c_9 e
example : tests check_c911e051243c_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第六条（节选）　征兵工作人员在办理征兵工作时，应当严格执行征兵命令以及其他有关规定，
正向行为及其限定核对
-/
def check_881baf7c18cf_6 : Rule :=
  ⟨"征兵工作人员在办理征兵工作时，", .duty, (some "严格"), "执行", "征兵命令以及其他有关规定"⟩
theorem rule_881baf7c18cf_6 (e : Evidence) :
    review check_881baf7c18cf_6 e = .fulfilled ∨ review check_881baf7c18cf_6 e = .exercised ∨
      review check_881baf7c18cf_6 e = .prohibited ↔ occurred check_881baf7c18cf_6 e :=
  event_iff check_881baf7c18cf_6 e
example : tests check_881baf7c18cf_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第十四条（节选）　慈善组织的负责人和工作人员应当依法开展慈善活动，
正向行为及其限定核对
-/
def check_c72788648042_14 : Rule :=
  ⟨"慈善组织的负责人和工作人员", .duty, (some "依法"), "开展", "慈善活动"⟩
theorem rule_c72788648042_14 (e : Evidence) :
    review check_c72788648042_14 e = .fulfilled ∨ review check_c72788648042_14 e = .exercised ∨
      review check_c72788648042_14 e = .prohibited ↔ occurred check_c72788648042_14 e :=
  event_iff check_c72788648042_14 e
example : tests check_c72788648042_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第八条（节选）　市商务、统计等部门应当优化货物贸易、服务贸易、数字贸易等统计监测方法，
正向行为及其限定核对
-/
def check_3fad0a1087d9_8 : Rule :=
  ⟨"市商务、统计等部门", .duty, none, "优化", "货物贸易、服务贸易、数字贸易等统计监测方法"⟩
theorem rule_3fad0a1087d9_8 (e : Evidence) :
    review check_3fad0a1087d9_8 e = .fulfilled ∨ review check_3fad0a1087d9_8 e = .exercised ∨
      review check_3fad0a1087d9_8 e = .prohibited ↔ occurred check_3fad0a1087d9_8 e :=
  event_iff check_3fad0a1087d9_8 e
example : tests check_3fad0a1087d9_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第二十二条（节选）　营业性文化娱乐场所应当使用经国家批准的音像出版单位出版、发行的激光视盘和其他音像制品。
正向行为及其限定核对
-/
def check_108575d75441_22 : Rule :=
  ⟨"营业性文化娱乐场所", .duty, none, "使用", "经国家批准的音像出版单位出版、发行的激光视盘和其他音像制品"⟩
theorem rule_108575d75441_22 (e : Evidence) :
    review check_108575d75441_22 e = .fulfilled ∨ review check_108575d75441_22 e = .exercised ∨
      review check_108575d75441_22 e = .prohibited ↔ occurred check_108575d75441_22 e :=
  event_iff check_108575d75441_22 e
example : tests check_108575d75441_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第三十二条（节选）　稽查人员在执行公务时应当出示稽查证件。
正向行为及其限定核对
-/
def check_108575d75441_32 : Rule :=
  ⟨"稽查人员在执行公务时", .duty, none, "出示", "稽查证件"⟩
theorem rule_108575d75441_32 (e : Evidence) :
    review check_108575d75441_32 e = .fulfilled ∨ review check_108575d75441_32 e = .exercised ∨
      review check_108575d75441_32 e = .prohibited ↔ occurred check_108575d75441_32 e :=
  event_iff check_108575d75441_32 e
example : tests check_108575d75441_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第三十一条（节选）　对黄浦江、苏州河等水系景观的旅游开发，以及区与区之间相邻的旅游资源的开发，应当实行统筹协调。
正向行为及其限定核对
-/
def check_e522a675232f_31 : Rule :=
  ⟨"对黄浦江、苏州河等水系景观的旅游开发，以及区与区之间相邻的旅游资源的开发，", .duty, none, "实行", "统筹协调"⟩
theorem rule_e522a675232f_31 (e : Evidence) :
    review check_e522a675232f_31 e = .fulfilled ∨ review check_e522a675232f_31 e = .exercised ∨
      review check_e522a675232f_31 e = .prohibited ↔ occurred check_e522a675232f_31 e :=
  event_iff check_e522a675232f_31 e
example : tests check_e522a675232f_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第六十七条（节选）　无障碍设施应当纳入城市网格化管理。
正向行为及其限定核对
-/
def check_8ffd735b1987_67 : Rule :=
  ⟨"无障碍设施", .duty, none, "纳入", "城市网格化管理"⟩
theorem rule_8ffd735b1987_67 (e : Evidence) :
    review check_8ffd735b1987_67 e = .fulfilled ∨ review check_8ffd735b1987_67 e = .exercised ∨
      review check_8ffd735b1987_67 e = .prohibited ↔ occurred check_8ffd735b1987_67 e :=
  event_iff check_8ffd735b1987_67 e
example : tests check_8ffd735b1987_67 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第二十一条（节选）　教职员工应当尊重未成年人人格尊严，
正向行为及其限定核对
-/
def check_c997d5bb5253_21 : Rule :=
  ⟨"教职员工", .duty, none, "尊重", "未成年人人格尊严"⟩
theorem rule_c997d5bb5253_21 (e : Evidence) :
    review check_c997d5bb5253_21 e = .fulfilled ∨ review check_c997d5bb5253_21 e = .exercised ∨
      review check_c997d5bb5253_21 e = .prohibited ↔ occurred check_c997d5bb5253_21 e :=
  event_iff check_c997d5bb5253_21 e
example : tests check_c997d5bb5253_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第五十五条（节选）　乡镇人民政府和街道办事处应当设立未成年人保护工作站或者指定专门人员，
正向行为及其限定核对
-/
def check_c997d5bb5253_55 : Rule :=
  ⟨"乡镇人民政府和街道办事处", .duty, none, "设立", "未成年人保护工作站或者指定专门人员"⟩
theorem rule_c997d5bb5253_55 (e : Evidence) :
    review check_c997d5bb5253_55 e = .fulfilled ∨ review check_c997d5bb5253_55 e = .exercised ∨
      review check_c997d5bb5253_55 e = .prohibited ↔ occurred check_c997d5bb5253_55 e :=
  event_iff check_c997d5bb5253_55 e
example : tests check_c997d5bb5253_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第二十四条（节选）　任何单位和个人向社会公布检验检测数据、结果的，应当保证检验检测数据、结果的真实、完整，
正向行为及其限定核对
-/
def check_7efc45a17005_24 : Rule :=
  ⟨"任何单位和个人向社会公布检验检测数据、结果的，", .duty, none, "保证", "检验检测数据、结果的真实、完整"⟩
theorem rule_7efc45a17005_24 (e : Evidence) :
    review check_7efc45a17005_24 e = .fulfilled ∨ review check_7efc45a17005_24 e = .exercised ∨
      review check_7efc45a17005_24 e = .prohibited ↔ occurred check_7efc45a17005_24 e :=
  event_iff check_7efc45a17005_24 e
example : tests check_7efc45a17005_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第二十五条（节选）　丧事承办人举行殡殓等丧事活动，不得扰乱公共秩序和危害公共卫生，
禁止行为与对象同案核对
-/
def check_39929d89fc2b_25 : Rule :=
  ⟨"丧事承办人举行殡殓等丧事活动，", .ban, none, "扰乱", "公共秩序和危害公共卫生"⟩
theorem rule_39929d89fc2b_25 (e : Evidence) :
    review check_39929d89fc2b_25 e = .fulfilled ∨ review check_39929d89fc2b_25 e = .exercised ∨
      review check_39929d89fc2b_25 e = .prohibited ↔ occurred check_39929d89fc2b_25 e :=
  event_iff check_39929d89fc2b_25 e
example : tests check_39929d89fc2b_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第十三条（节选）　进入机场控制区的人员、车辆，应当出示有效的机场控制区通行证件，
正向行为及其限定核对
-/
def check_a263785f8cf4_13 : Rule :=
  ⟨"进入机场控制区的人员、车辆，", .duty, none, "出示", "有效的机场控制区通行证件"⟩
theorem rule_a263785f8cf4_13 (e : Evidence) :
    review check_a263785f8cf4_13 e = .fulfilled ∨ review check_a263785f8cf4_13 e = .exercised ∨
      review check_a263785f8cf4_13 e = .prohibited ↔ occurred check_a263785f8cf4_13 e :=
  event_iff check_a263785f8cf4_13 e
example : tests check_a263785f8cf4_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第十九条（节选）　测绘单位不得使用未经计量检定或者经计量检定不合格的仪器设备进行测绘。
禁止行为与对象同案核对
-/
def check_8babb139263a_19 : Rule :=
  ⟨"测绘单位", .ban, none, "使用", "未经计量检定或者经计量检定不合格的仪器设备进行测绘"⟩
theorem rule_8babb139263a_19 (e : Evidence) :
    review check_8babb139263a_19 e = .fulfilled ∨ review check_8babb139263a_19 e = .exercised ∨
      review check_8babb139263a_19 e = .prohibited ↔ occurred check_8babb139263a_19 e :=
  event_iff check_8babb139263a_19 e
example : tests check_8babb139263a_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第三十七条（节选）　经营者不得强迫消费者购买商品或者接受服务，
禁止行为与对象同案核对
-/
def check_f4f5dee5a30b_37 : Rule :=
  ⟨"经营者", .ban, none, "强迫", "消费者购买商品或者接受服务"⟩
theorem rule_f4f5dee5a30b_37 (e : Evidence) :
    review check_f4f5dee5a30b_37 e = .fulfilled ∨ review check_f4f5dee5a30b_37 e = .exercised ∨
      review check_f4f5dee5a30b_37 e = .prohibited ↔ occurred check_f4f5dee5a30b_37 e :=
  event_iff check_f4f5dee5a30b_37 e
example : tests check_f4f5dee5a30b_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第六十六条（节选）　任何组织和个人不得捏造事实诬陷他人、实施敲诈勒索，
禁止行为与对象同案核对
-/
def check_f4f5dee5a30b_66 : Rule :=
  ⟨"任何组织和个人", .ban, none, "捏造", "事实诬陷他人、实施敲诈勒索"⟩
theorem rule_f4f5dee5a30b_66 (e : Evidence) :
    review check_f4f5dee5a30b_66 e = .fulfilled ∨ review check_f4f5dee5a30b_66 e = .exercised ∨
      review check_f4f5dee5a30b_66 e = .prohibited ↔ occurred check_f4f5dee5a30b_66 e :=
  event_iff check_f4f5dee5a30b_66 e
example : tests check_f4f5dee5a30b_66 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第十九条（节选）　生产、经营清真食品的，其字号、招牌以及食品的名称、包装和宣传广告，不得含有食用清真食品少数民族禁忌的语言、文字或者图像。
禁止行为与对象同案核对
-/
def check_75d74e810280_19 : Rule :=
  ⟨"生产、经营清真食品的，其字号、招牌以及食品的名称、包装和宣传广告，", .ban, none, "含有", "食用清真食品少数民族禁忌的语言、文字或者图像"⟩
theorem rule_75d74e810280_19 (e : Evidence) :
    review check_75d74e810280_19 e = .fulfilled ∨ review check_75d74e810280_19 e = .exercised ∨
      review check_75d74e810280_19 e = .prohibited ↔ occurred check_75d74e810280_19 e :=
  event_iff check_75d74e810280_19 e
example : tests check_75d74e810280_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第七条（节选）　个人应当自觉遵守市民健康公约，
正向行为及其限定核对
-/
def check_998b11a0c8b4_7 : Rule :=
  ⟨"个人", .duty, (some "自觉"), "遵守", "市民健康公约"⟩
theorem rule_998b11a0c8b4_7 (e : Evidence) :
    review check_998b11a0c8b4_7 e = .fulfilled ∨ review check_998b11a0c8b4_7 e = .exercised ∨
      review check_998b11a0c8b4_7 e = .prohibited ↔ occurred check_998b11a0c8b4_7 e :=
  event_iff check_998b11a0c8b4_7 e
example : tests check_998b11a0c8b4_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第三十一条（节选）　宾馆、商场、餐饮、沐浴等服务性企业应当采用有利于资源循环利用和环境保护的产品，
正向行为及其限定核对
-/
def check_5065a928fc91_31 : Rule :=
  ⟨"宾馆、商场、餐饮、沐浴等服务性企业", .duty, none, "采用", "有利于资源循环利用和环境保护的产品"⟩
theorem rule_5065a928fc91_31 (e : Evidence) :
    review check_5065a928fc91_31 e = .fulfilled ∨ review check_5065a928fc91_31 e = .exercised ∨
      review check_5065a928fc91_31 e = .prohibited ↔ occurred check_5065a928fc91_31 e :=
  event_iff check_5065a928fc91_31 e
example : tests check_5065a928fc91_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第十七条（节选）　社区公共文化设施应当适应科技进步和社会发展，
正向行为及其限定核对
-/
def check_4634fbdddd88_17 : Rule :=
  ⟨"社区公共文化设施", .duty, none, "适应", "科技进步和社会发展"⟩
theorem rule_4634fbdddd88_17 (e : Evidence) :
    review check_4634fbdddd88_17 e = .fulfilled ∨ review check_4634fbdddd88_17 e = .exercised ∨
      review check_4634fbdddd88_17 e = .prohibited ↔ occurred check_4634fbdddd88_17 e :=
  event_iff check_4634fbdddd88_17 e
example : tests check_4634fbdddd88_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第二十九条（节选）　任何组织和个人不得阻碍红十字会工作人员依法履行职责，
禁止行为与对象同案核对
-/
def check_ed8919f13dc8_29 : Rule :=
  ⟨"任何组织和个人", .ban, none, "阻碍", "红十字会工作人员依法履行职责"⟩
theorem rule_ed8919f13dc8_29 (e : Evidence) :
    review check_ed8919f13dc8_29 e = .fulfilled ∨ review check_ed8919f13dc8_29 e = .exercised ∨
      review check_ed8919f13dc8_29 e = .prohibited ↔ occurred check_ed8919f13dc8_29 e :=
  event_iff check_ed8919f13dc8_29 e
example : tests check_ed8919f13dc8_29 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第二十三条（节选）　市人民政府有关部门、区人民政府统计机构及有关部门应当加强统计调查项目管理，
正向行为及其限定核对
-/
def check_09241ef1afe9_23 : Rule :=
  ⟨"市人民政府有关部门、区人民政府统计机构及有关部门", .duty, none, "加强", "统计调查项目管理"⟩
theorem rule_09241ef1afe9_23 (e : Evidence) :
    review check_09241ef1afe9_23 e = .fulfilled ∨ review check_09241ef1afe9_23 e = .exercised ∨
      review check_09241ef1afe9_23 e = .prohibited ↔ occurred check_09241ef1afe9_23 e :=
  event_iff check_09241ef1afe9_23 e
example : tests check_09241ef1afe9_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第三十九条（节选）　从事绿色建筑相关咨询、评估、检测、审计等活动的机构，应当具备相应的资质或者专业能力，
正向行为及其限定核对
-/
def check_83b95ecc25f1_39 : Rule :=
  ⟨"从事绿色建筑相关咨询、评估、检测、审计等活动的机构，", .duty, none, "具备", "相应的资质或者专业能力"⟩
theorem rule_83b95ecc25f1_39 (e : Evidence) :
    review check_83b95ecc25f1_39 e = .fulfilled ∨ review check_83b95ecc25f1_39 e = .exercised ∨
      review check_83b95ecc25f1_39 e = .prohibited ↔ occurred check_83b95ecc25f1_39 e :=
  event_iff check_83b95ecc25f1_39 e
example : tests check_83b95ecc25f1_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第十六条（节选）　补选乡镇人民代表大会代表，乡镇人民代表大会主席应当事先报告区人民代表大会常务委员会。
正向行为及其限定核对
-/
def check_a0cea540447a_16 : Rule :=
  ⟨"补选乡镇人民代表大会代表，乡镇人民代表大会主席", .duty, (some "事先"), "报告", "区人民代表大会常务委员会"⟩
theorem rule_a0cea540447a_16 (e : Evidence) :
    review check_a0cea540447a_16 e = .fulfilled ∨ review check_a0cea540447a_16 e = .exercised ∨
      review check_a0cea540447a_16 e = .prohibited ↔ occurred check_a0cea540447a_16 e :=
  event_iff check_a0cea540447a_16 e
example : tests check_a0cea540447a_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第三条（节选）　职业教育应当贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_e2b9ecad8a81_3 : Rule :=
  ⟨"职业教育", .duty, none, "贯彻", "国家的教育方针"⟩
theorem rule_e2b9ecad8a81_3 (e : Evidence) :
    review check_e2b9ecad8a81_3 e = .fulfilled ∨ review check_e2b9ecad8a81_3 e = .exercised ∨
      review check_e2b9ecad8a81_3 e = .prohibited ↔ occurred check_e2b9ecad8a81_3 e :=
  event_iff check_e2b9ecad8a81_3 e
example : tests check_e2b9ecad8a81_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第二十条（节选）　经营者经营商品或者提供服务，应当保证商品量或者服务计量的准确，
正向行为及其限定核对
-/
def check_65e3201e740e_20 : Rule :=
  ⟨"经营者经营商品或者提供服务，", .duty, none, "保证", "商品量或者服务计量的准确"⟩
theorem rule_65e3201e740e_20 (e : Evidence) :
    review check_65e3201e740e_20 e = .fulfilled ∨ review check_65e3201e740e_20 e = .exercised ∨
      review check_65e3201e740e_20 e = .prohibited ↔ occurred check_65e3201e740e_20 e :=
  event_iff check_65e3201e740e_20 e
example : tests check_65e3201e740e_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第二十三条（节选）　以营利为目的的社会服务性机构出具计量数据和检测涉及人身安全、健康的商品，应当使用合格的计量器具，
正向行为及其限定核对
-/
def check_65e3201e740e_23 : Rule :=
  ⟨"以营利为目的的社会服务性机构出具计量数据和检测涉及人身安全、健康的商品，", .duty, none, "使用", "合格的计量器具"⟩
theorem rule_65e3201e740e_23 (e : Evidence) :
    review check_65e3201e740e_23 e = .fulfilled ∨ review check_65e3201e740e_23 e = .exercised ∨
      review check_65e3201e740e_23 e = .prohibited ↔ occurred check_65e3201e740e_23 e :=
  event_iff check_65e3201e740e_23 e
example : tests check_65e3201e740e_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第十九条（节选）　上级工会应当指导职工一方与企业进行集体协商，
正向行为及其限定核对
-/
def check_1a6e6038a7bd_19 : Rule :=
  ⟨"上级工会", .duty, none, "指导", "职工一方与企业进行集体协商"⟩
theorem rule_1a6e6038a7bd_19 (e : Evidence) :
    review check_1a6e6038a7bd_19 e = .fulfilled ∨ review check_1a6e6038a7bd_19 e = .exercised ∨
      review check_1a6e6038a7bd_19 e = .prohibited ↔ occurred check_1a6e6038a7bd_19 e :=
  event_iff check_1a6e6038a7bd_19 e
example : tests check_1a6e6038a7bd_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第二十八条（节选）　行业性集体合同草案应当取得本行业企业法定代表人的认可。
正向行为及其限定核对
-/
def check_1a6e6038a7bd_28 : Rule :=
  ⟨"行业性集体合同草案", .duty, none, "取得", "本行业企业法定代表人的认可"⟩
theorem rule_1a6e6038a7bd_28 (e : Evidence) :
    review check_1a6e6038a7bd_28 e = .fulfilled ∨ review check_1a6e6038a7bd_28 e = .exercised ∨
      review check_1a6e6038a7bd_28 e = .prohibited ↔ occurred check_1a6e6038a7bd_28 e :=
  event_iff check_1a6e6038a7bd_28 e
example : tests check_1a6e6038a7bd_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第三十条（节选）　区域性集体合同草案应当取得本区域企业法定代表人的认可。
正向行为及其限定核对
-/
def check_1a6e6038a7bd_30 : Rule :=
  ⟨"区域性集体合同草案", .duty, none, "取得", "本区域企业法定代表人的认可"⟩
theorem rule_1a6e6038a7bd_30 (e : Evidence) :
    review check_1a6e6038a7bd_30 e = .fulfilled ∨ review check_1a6e6038a7bd_30 e = .exercised ∨
      review check_1a6e6038a7bd_30 e = .prohibited ↔ occurred check_1a6e6038a7bd_30 e :=
  event_iff check_1a6e6038a7bd_30 e
example : tests check_1a6e6038a7bd_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第四十六条（节选）　食品生产加工小作坊、食品摊贩从事食品生产经营活动，应当符合《食品安全法》和本条例规定的与其生产经营规模、条件相适应的食品安全要求，
正向行为及其限定核对
-/
def check_aabc3adf7d85_46 : Rule :=
  ⟨"食品生产加工小作坊、食品摊贩从事食品生产经营活动，", .duty, none, "符合", "《食品安全法》和本条例规定的与其生产经营规模、条件相适应的食品安全要求"⟩
theorem rule_aabc3adf7d85_46 (e : Evidence) :
    review check_aabc3adf7d85_46 e = .fulfilled ∨ review check_aabc3adf7d85_46 e = .exercised ∨
      review check_aabc3adf7d85_46 e = .prohibited ↔ occurred check_aabc3adf7d85_46 e :=
  event_iff check_aabc3adf7d85_46 e
example : tests check_aabc3adf7d85_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第二十一条（节选）　市和区生态环境部门应当加强对饮用水水源保护区范围内污染物排放情况的监督检查，
正向行为及其限定核对
-/
def check_7cffcf441d6c_21 : Rule :=
  ⟨"市和区生态环境部门", .duty, none, "加强", "对饮用水水源保护区范围内污染物排放情况的监督检查"⟩
theorem rule_7cffcf441d6c_21 (e : Evidence) :
    review check_7cffcf441d6c_21 e = .fulfilled ∨ review check_7cffcf441d6c_21 e = .exercised ∨
      review check_7cffcf441d6c_21 e = .prohibited ↔ occurred check_7cffcf441d6c_21 e :=
  event_iff check_7cffcf441d6c_21 e
example : tests check_7cffcf441d6c_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第二十一条（节选）　滨水公共空间内的设施应当符合规定的标准规范，
正向行为及其限定核对
-/
def check_4eb9d9312d05_21 : Rule :=
  ⟨"滨水公共空间内的设施", .duty, none, "符合", "规定的标准规范"⟩
theorem rule_4eb9d9312d05_21 (e : Evidence) :
    review check_4eb9d9312d05_21 e = .fulfilled ∨ review check_4eb9d9312d05_21 e = .exercised ∨
      review check_4eb9d9312d05_21 e = .prohibited ↔ occurred check_4eb9d9312d05_21 e :=
  event_iff check_4eb9d9312d05_21 e
example : tests check_4eb9d9312d05_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第二十二条（节选）　滨水公共空间内的设施应当符合无障碍环境建设要求，
正向行为及其限定核对
-/
def check_4eb9d9312d05_22 : Rule :=
  ⟨"滨水公共空间内的设施", .duty, none, "符合", "无障碍环境建设要求"⟩
theorem rule_4eb9d9312d05_22 (e : Evidence) :
    review check_4eb9d9312d05_22 e = .fulfilled ∨ review check_4eb9d9312d05_22 e = .exercised ∨
      review check_4eb9d9312d05_22 e = .prohibited ↔ occurred check_4eb9d9312d05_22 e :=
  event_iff check_4eb9d9312d05_22 e
example : tests check_4eb9d9312d05_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第二条（节选）　临港新片区应当建设成为集聚海内外人才开展国际创新协同的重要基地、统筹发展在岸业务和离岸业务的重要枢纽、企业走出去发展壮大的重要跳板、更好利用两个市场两种资源的重要通道、参与国际经济治理的重要试验田。
正向行为及其限定核对
-/
def check_cfdad18b2283_2 : Rule :=
  ⟨"临港新片区", .duty, none, "建设", "成为集聚海内外人才开展国际创新协同的重要基地、统筹发展在岸业务和离岸业务的重要枢纽、企业走出去发展壮大的重要跳板、更好利用两个市场两种资源的重要通道、参与国际经济治理的重要试验田"⟩
theorem rule_cfdad18b2283_2 (e : Evidence) :
    review check_cfdad18b2283_2 e = .fulfilled ∨ review check_cfdad18b2283_2 e = .exercised ∨
      review check_cfdad18b2283_2 e = .prohibited ↔ occurred check_cfdad18b2283_2 e :=
  event_iff check_cfdad18b2283_2 e
example : tests check_cfdad18b2283_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
