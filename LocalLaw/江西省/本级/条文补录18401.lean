import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第十一条（节选）　以监督抽查方式进行产品质量监督检查时，不得向被检查者收取检验费用，
首项明确行为的禁止行为
-/
def check_4fa737f7272e_11 : Rule :=
  ⟨"以监督抽查方式进行产品质量监督检查时，", "本分句依上下文确定的适用主体", "", "向被检查者收取检验费用", .ban⟩
theorem rule_4fa737f7272e_11 (e : Evidence) :
    review check_4fa737f7272e_11 e = outcome check_4fa737f7272e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fa737f7272e_11.context = .yes ∧ e.party check_4fa737f7272e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fa737f7272e_11.action = .yes ∧ qualification check_4fa737f7272e_11 e = .yes :=
  review_iff check_4fa737f7272e_11 e
example : tests check_4fa737f7272e_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第五十条（节选）　省人民代表大会主席团，或者十分之一以上的省人民代表大会代表联名可以书面提出对本省选出的全国人民代表大会代表的罢免案，
首项明确行为的选择办理
-/
def check_c00bf9c04d49_50 : Rule :=
  ⟨"省人民代表大会主席团，或者十分之一以上的省人民代表大会代表联名", "本分句依上下文确定的适用主体", "书面", "提出对本省选出的全国人民代表大会代表的罢免案", .choice⟩
theorem rule_c00bf9c04d49_50 (e : Evidence) :
    review check_c00bf9c04d49_50 e = outcome check_c00bf9c04d49_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_c00bf9c04d49_50.context = .yes ∧ e.party check_c00bf9c04d49_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c00bf9c04d49_50.action = .yes ∧ qualification check_c00bf9c04d49_50 e = .yes :=
  review_iff check_c00bf9c04d49_50 e
example : tests check_c00bf9c04d49_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第二十三条（节选）　行政机关依法对企业实施行政许可、行政处罚、行政强制以及监督检查等行为，应当将处理结果的有关情况予以记录，
首项明确行为的履行义务
-/
def check_0b1dfaaef8bd_23 : Rule :=
  ⟨"行政机关依法对企业实施行政许可、行政处罚、行政强制以及监督检查等行为，", "本分句依上下文确定的适用主体", "", "将处理结果的有关情况予以记录", .duty⟩
theorem rule_0b1dfaaef8bd_23 (e : Evidence) :
    review check_0b1dfaaef8bd_23 e = outcome check_0b1dfaaef8bd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b1dfaaef8bd_23.context = .yes ∧ e.party check_0b1dfaaef8bd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b1dfaaef8bd_23.action = .yes ∧ qualification check_0b1dfaaef8bd_23 e = .yes :=
  review_iff check_0b1dfaaef8bd_23 e
example : tests check_0b1dfaaef8bd_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第五十六条（节选）　县级以上人民政府及有关部门应当依托国家统一建立的在线监管系统，
首项明确行为的履行义务
-/
def check_abfeea60a4d5_56 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及有关部门", "", "依托国家统一建立的在线监管系统", .duty⟩
theorem rule_abfeea60a4d5_56 (e : Evidence) :
    review check_abfeea60a4d5_56 e = outcome check_abfeea60a4d5_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_abfeea60a4d5_56.context = .yes ∧ e.party check_abfeea60a4d5_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abfeea60a4d5_56.action = .yes ∧ qualification check_abfeea60a4d5_56 e = .yes :=
  review_iff check_abfeea60a4d5_56 e
example : tests check_abfeea60a4d5_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第二十八条（节选）　依法向人民法院提起诉讼的，人民法院应当优先立案、审理和执行，
首项明确行为的履行义务
-/
def check_e2edd1c806f3_28 : Rule :=
  ⟨"依法向人民法院提起诉讼的", "人民法院", "优先", "立案、审理和执行", .duty⟩
theorem rule_e2edd1c806f3_28 (e : Evidence) :
    review check_e2edd1c806f3_28 e = outcome check_e2edd1c806f3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2edd1c806f3_28.context = .yes ∧ e.party check_e2edd1c806f3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2edd1c806f3_28.action = .yes ∧ qualification check_e2edd1c806f3_28 e = .yes :=
  review_iff check_e2edd1c806f3_28 e
example : tests check_e2edd1c806f3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第三十条（节选）　在地处边远和交通不便的农村地区，可以根据实际需要设置仅限于向本地市场供应生猪产品的小型生猪屠宰点，
首项明确行为的选择办理
-/
def check_e318118f0e45_30 : Rule :=
  ⟨"在地处边远和交通不便的农村地区，", "本分句依上下文确定的适用主体", "", "根据实际需要设置仅限于向本地市场供应生猪产品的小型生猪屠宰点", .choice⟩
theorem rule_e318118f0e45_30 (e : Evidence) :
    review check_e318118f0e45_30 e = outcome check_e318118f0e45_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e318118f0e45_30.context = .yes ∧ e.party check_e318118f0e45_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e318118f0e45_30.action = .yes ∧ qualification check_e318118f0e45_30 e = .yes :=
  review_iff check_e318118f0e45_30 e
example : tests check_e318118f0e45_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第二十一条（节选）　人力资源和社会保障主管部门依法实施劳动保障监察时，有关单位和个人应当予以配合，
首项明确行为的履行义务
-/
def check_03cd4416a7de_21 : Rule :=
  ⟨"人力资源和社会保障主管部门依法实施劳动保障监察时", "有关单位和个人", "", "予以配合", .duty⟩
theorem rule_03cd4416a7de_21 (e : Evidence) :
    review check_03cd4416a7de_21 e = outcome check_03cd4416a7de_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_03cd4416a7de_21.context = .yes ∧ e.party check_03cd4416a7de_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03cd4416a7de_21.action = .yes ∧ qualification check_03cd4416a7de_21 e = .yes :=
  review_iff check_03cd4416a7de_21 e
example : tests check_03cd4416a7de_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第十五条（节选）　任何组织和个人对违反本条例的行为都有权向县级以上人民政府国有资产监督管理、工业和信息化、人力资源和社会保障等部门以及监察机关举报和控告，
首项明确行为的行使权利
-/
def check_414b86f3c3b1_15 : Rule :=
  ⟨"任何组织和个人对违反本条例的行为都", "本分句依上下文确定的适用主体", "", "向县级以上人民政府国有资产监督管理、工业和信息化、人力资源和社会保障等部门以及监察机关举报和控告", .right⟩
theorem rule_414b86f3c3b1_15 (e : Evidence) :
    review check_414b86f3c3b1_15 e = outcome check_414b86f3c3b1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_414b86f3c3b1_15.context = .yes ∧ e.party check_414b86f3c3b1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_414b86f3c3b1_15.action = .yes ∧ qualification check_414b86f3c3b1_15 e = .yes :=
  review_iff check_414b86f3c3b1_15 e
example : tests check_414b86f3c3b1_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第五条（节选）　省、设区的市人民政府应当科学制定司法鉴定行业发展规划，
首项明确行为的履行义务
-/
def check_f31bf9506cb9_5 : Rule :=
  ⟨"本条适用范围与共同条件", "省、设区的市人民政府", "", "科学制定司法鉴定行业发展规划", .duty⟩
theorem rule_f31bf9506cb9_5 (e : Evidence) :
    review check_f31bf9506cb9_5 e = outcome check_f31bf9506cb9_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f31bf9506cb9_5.context = .yes ∧ e.party check_f31bf9506cb9_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f31bf9506cb9_5.action = .yes ∧ qualification check_f31bf9506cb9_5 e = .yes :=
  review_iff check_f31bf9506cb9_5 e
example : tests check_f31bf9506cb9_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第六十条（节选）　县级的人民代表大会代表可以向本级人民代表大会常务委员会书面提出辞职，
首项明确行为的选择办理
-/
def check_a29e12877af3_60 : Rule :=
  ⟨"本条适用范围与共同条件", "县级的人民代表大会代表", "", "向本级人民代表大会常务委员会书面提出辞职", .choice⟩
theorem rule_a29e12877af3_60 (e : Evidence) :
    review check_a29e12877af3_60 e = outcome check_a29e12877af3_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29e12877af3_60.context = .yes ∧ e.party check_a29e12877af3_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29e12877af3_60.action = .yes ∧ qualification check_a29e12877af3_60 e = .yes :=
  review_iff check_a29e12877af3_60 e
example : tests check_a29e12877af3_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第八条（节选）　拟提请常务委员会审议的重大事项，一般应当在每年年初提出议题，
首项明确行为的履行义务
-/
def check_fb2e093ab1c9_8 : Rule :=
  ⟨"拟提请常务委员会审议的重大事项，一般", "本分句依上下文确定的适用主体", "", "在每年年初提出议题", .duty⟩
theorem rule_fb2e093ab1c9_8 (e : Evidence) :
    review check_fb2e093ab1c9_8 e = outcome check_fb2e093ab1c9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb2e093ab1c9_8.context = .yes ∧ e.party check_fb2e093ab1c9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb2e093ab1c9_8.action = .yes ∧ qualification check_fb2e093ab1c9_8 e = .yes :=
  review_iff check_fb2e093ab1c9_8 e
example : tests check_fb2e093ab1c9_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第十一条（节选）　市场开办者应当负责市场内服务设施和安全卫生设施的建设和维修，
首项明确行为的履行义务
-/
def check_7380a93e5b7d_11 : Rule :=
  ⟨"市场开办者", "本分句依上下文确定的适用主体", "", "负责市场内服务设施和安全卫生设施的建设和维修", .duty⟩
theorem rule_7380a93e5b7d_11 (e : Evidence) :
    review check_7380a93e5b7d_11 e = outcome check_7380a93e5b7d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7380a93e5b7d_11.context = .yes ∧ e.party check_7380a93e5b7d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7380a93e5b7d_11.action = .yes ∧ qualification check_7380a93e5b7d_11 e = .yes :=
  review_iff check_7380a93e5b7d_11 e
example : tests check_7380a93e5b7d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第十一条（节选）　发展改革、住房和城乡建设、城市管理、交通运输、国土资源、环境保护、文化、水利、工商、质量技术监督、安全生产监督等部门，应当按照各自职责加强对学校及其周边地区建设、生产经营活动的监督管理，
首项明确行为的履行义务
-/
def check_16bc05201aec_11 : Rule :=
  ⟨"发展改革、住房和城乡建设、城市管理、交通运输、国土资源、环境保护、文化、水利、工商、质量技术监督、安全生产监督等部门，", "本分句依上下文确定的适用主体", "", "按照各自职责加强对学校及其周边地区建设、生产经营活动的监督管理", .duty⟩
theorem rule_16bc05201aec_11 (e : Evidence) :
    review check_16bc05201aec_11 e = outcome check_16bc05201aec_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_16bc05201aec_11.context = .yes ∧ e.party check_16bc05201aec_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16bc05201aec_11.action = .yes ∧ qualification check_16bc05201aec_11 e = .yes :=
  review_iff check_16bc05201aec_11 e
example : tests check_16bc05201aec_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第十三条（节选）　学校应当将学生安全纳入日常管理和教育教学活动，
首项明确行为的履行义务
-/
def check_16bc05201aec_13 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "将学生安全纳入日常管理和教育教学活动", .duty⟩
theorem rule_16bc05201aec_13 (e : Evidence) :
    review check_16bc05201aec_13 e = outcome check_16bc05201aec_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_16bc05201aec_13.context = .yes ∧ e.party check_16bc05201aec_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16bc05201aec_13.action = .yes ∧ qualification check_16bc05201aec_13 e = .yes :=
  review_iff check_16bc05201aec_13 e
example : tests check_16bc05201aec_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第五十一条（节选）　女性未成年人遭受犯罪行为侵害的，人民法院、人民检察院、公安机关应当协调民政、教育、卫生健康和妇女联合会等有关部门，
首项明确行为的履行义务
-/
def check_59500a935225_51 : Rule :=
  ⟨"女性未成年人遭受犯罪行为侵害的", "人民法院、人民检察院、公安机关", "", "协调民政、教育、卫生健康和妇女联合会等有关部门", .duty⟩
theorem rule_59500a935225_51 (e : Evidence) :
    review check_59500a935225_51 e = outcome check_59500a935225_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_59500a935225_51.context = .yes ∧ e.party check_59500a935225_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59500a935225_51.action = .yes ∧ qualification check_59500a935225_51 e = .yes :=
  review_iff check_59500a935225_51 e
example : tests check_59500a935225_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第八条（节选）　医疗、保健机构应当按照国务院卫生健康主管部门制定的技术标准和规范，
首项明确行为的履行义务
-/
def check_930992925cd6_8 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗、保健机构", "", "按照国务院卫生健康主管部门制定的技术标准和规范", .duty⟩
theorem rule_930992925cd6_8 (e : Evidence) :
    review check_930992925cd6_8 e = outcome check_930992925cd6_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_930992925cd6_8.context = .yes ∧ e.party check_930992925cd6_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930992925cd6_8.action = .yes ∧ qualification check_930992925cd6_8 e = .yes :=
  review_iff check_930992925cd6_8 e
example : tests check_930992925cd6_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第二十四条（节选）　县级以上人民政府水行政主管部门应当对生产建设项目水土保持方案的实施情况进行跟踪检查，
首项明确行为的履行义务
-/
def check_9635c3aa9001_24 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府水行政主管部门", "", "对生产建设项目水土保持方案的实施情况进行跟踪检查", .duty⟩
theorem rule_9635c3aa9001_24 (e : Evidence) :
    review check_9635c3aa9001_24 e = outcome check_9635c3aa9001_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9635c3aa9001_24.context = .yes ∧ e.party check_9635c3aa9001_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9635c3aa9001_24.action = .yes ∧ qualification check_9635c3aa9001_24 e = .yes :=
  review_iff check_9635c3aa9001_24 e
example : tests check_9635c3aa9001_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第四十九条（节选）　市场监督管理及其他有关部门应当加强与司法机关的沟通联系，
首项明确行为的履行义务
-/
def check_35382b1984c0_49 : Rule :=
  ⟨"本条适用范围与共同条件", "市场监督管理及其他有关部门", "", "加强与司法机关的沟通联系", .duty⟩
theorem rule_35382b1984c0_49 (e : Evidence) :
    review check_35382b1984c0_49 e = outcome check_35382b1984c0_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_35382b1984c0_49.context = .yes ∧ e.party check_35382b1984c0_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35382b1984c0_49.action = .yes ∧ qualification check_35382b1984c0_49 e = .yes :=
  review_iff check_35382b1984c0_49 e
example : tests check_35382b1984c0_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第十五条（节选）　瓦斯检验工、采煤机司机等特种作业人员应当经煤矿安全生产监督管理部门考核合格，
首项明确行为的履行义务
-/
def check_837e4969f6ce_15 : Rule :=
  ⟨"本条适用范围与共同条件", "瓦斯检验工、采煤机司机等特种作业人员", "", "经煤矿安全生产监督管理部门考核合格", .duty⟩
theorem rule_837e4969f6ce_15 (e : Evidence) :
    review check_837e4969f6ce_15 e = outcome check_837e4969f6ce_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_837e4969f6ce_15.context = .yes ∧ e.party check_837e4969f6ce_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_837e4969f6ce_15.action = .yes ∧ qualification check_837e4969f6ce_15 e = .yes :=
  review_iff check_837e4969f6ce_15 e
example : tests check_837e4969f6ce_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第十条（节选）　矿山企业必须加强职业病防治工作，
首项明确行为的履行义务
-/
def check_ff68e9000a86_10 : Rule :=
  ⟨"本条适用范围与共同条件", "矿山企业", "", "加强职业病防治工作", .duty⟩
theorem rule_ff68e9000a86_10 (e : Evidence) :
    review check_ff68e9000a86_10 e = outcome check_ff68e9000a86_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff68e9000a86_10.context = .yes ∧ e.party check_ff68e9000a86_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff68e9000a86_10.action = .yes ∧ qualification check_ff68e9000a86_10 e = .yes :=
  review_iff check_ff68e9000a86_10 e
example : tests check_ff68e9000a86_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第十一条（节选）　机关、企业事业单位、社会团体和其他组织，应当建立健全内部交通安全责任制，
首项明确行为的履行义务
-/
def check_618dfc6ecd17_11 : Rule :=
  ⟨"机关、企业事业单位、社会团体和其他组织，", "本分句依上下文确定的适用主体", "", "建立健全内部交通安全责任制", .duty⟩
theorem rule_618dfc6ecd17_11 (e : Evidence) :
    review check_618dfc6ecd17_11 e = outcome check_618dfc6ecd17_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_11.context = .yes ∧ e.party check_618dfc6ecd17_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_11.action = .yes ∧ qualification check_618dfc6ecd17_11 e = .yes :=
  review_iff check_618dfc6ecd17_11 e
example : tests check_618dfc6ecd17_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第四十条（节选）　审计机关就审计事项的有关问题向有关单位和个人进行调查，有关单位和个人应当支持、协助审计机关工作，
首项明确行为的履行义务
-/
def check_b27ad4300a79_40 : Rule :=
  ⟨"审计机关就审计事项的有关问题向有关单位和个人进行调查", "有关单位和个人", "", "支持、协助审计机关工作", .duty⟩
theorem rule_b27ad4300a79_40 (e : Evidence) :
    review check_b27ad4300a79_40 e = outcome check_b27ad4300a79_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_b27ad4300a79_40.context = .yes ∧ e.party check_b27ad4300a79_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b27ad4300a79_40.action = .yes ∧ qualification check_b27ad4300a79_40 e = .yes :=
  review_iff check_b27ad4300a79_40 e
example : tests check_b27ad4300a79_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第十条（节选）　家畜定点屠宰企业的选址，应当符合国土空间规划和生态环境分区管控要求，
首项明确行为的履行义务
-/
def check_8049c53ef6ec_10 : Rule :=
  ⟨"家畜定点屠宰企业的选址，", "本分句依上下文确定的适用主体", "", "符合国土空间规划和生态环境分区管控要求", .duty⟩
theorem rule_8049c53ef6ec_10 (e : Evidence) :
    review check_8049c53ef6ec_10 e = outcome check_8049c53ef6ec_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8049c53ef6ec_10.context = .yes ∧ e.party check_8049c53ef6ec_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8049c53ef6ec_10.action = .yes ∧ qualification check_8049c53ef6ec_10 e = .yes :=
  review_iff check_8049c53ef6ec_10 e
example : tests check_8049c53ef6ec_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第三十二条（节选）　发生干旱灾害，县级以上人民政府卫生主管部门应当做好干旱灾害发生地区疾病预防控制、医疗救护和卫生监督执法工作，
首项明确行为的履行义务
-/
def check_71cb889bf1d7_32 : Rule :=
  ⟨"发生干旱灾害", "县级以上人民政府卫生主管部门", "", "做好干旱灾害发生地区疾病预防控制、医疗救护和卫生监督执法工作", .duty⟩
theorem rule_71cb889bf1d7_32 (e : Evidence) :
    review check_71cb889bf1d7_32 e = outcome check_71cb889bf1d7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_71cb889bf1d7_32.context = .yes ∧ e.party check_71cb889bf1d7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71cb889bf1d7_32.action = .yes ∧ qualification check_71cb889bf1d7_32 e = .yes :=
  review_iff check_71cb889bf1d7_32 e
example : tests check_71cb889bf1d7_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第二十六条（节选）　销售的林木种子应当符合国家标准或者行业标准，
首项明确行为的履行义务
-/
def check_061885a49bbc_26 : Rule :=
  ⟨"销售的林木种子", "本分句依上下文确定的适用主体", "", "符合国家标准或者行业标准", .duty⟩
theorem rule_061885a49bbc_26 (e : Evidence) :
    review check_061885a49bbc_26 e = outcome check_061885a49bbc_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_061885a49bbc_26.context = .yes ∧ e.party check_061885a49bbc_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_061885a49bbc_26.action = .yes ∧ qualification check_061885a49bbc_26 e = .yes :=
  review_iff check_061885a49bbc_26 e
example : tests check_061885a49bbc_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第十条（节选）　农业农村部门所属的植物保护机构配备的专职监测预报技术人员应当具有植物保护专业或者相关专业大专以上学历，
首项明确行为的履行义务
-/
def check_57b3eac4a48f_10 : Rule :=
  ⟨"本条适用范围与共同条件", "农业农村部门所属的植物保护机构配备的专职监测预报技术人员", "", "具有植物保护专业或者相关专业大专以上学历", .duty⟩
theorem rule_57b3eac4a48f_10 (e : Evidence) :
    review check_57b3eac4a48f_10 e = outcome check_57b3eac4a48f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_57b3eac4a48f_10.context = .yes ∧ e.party check_57b3eac4a48f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57b3eac4a48f_10.action = .yes ∧ qualification check_57b3eac4a48f_10 e = .yes :=
  review_iff check_57b3eac4a48f_10 e
example : tests check_57b3eac4a48f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第三十三条（节选）　武夷山国家公园管理机构根据保护需要，经省人民政府或者其授权部门依法批准，可以在武夷山国家公园的主要路口和重要路段设立检查站或者检查哨卡，
首项明确行为的选择办理
-/
def check_48e7f3ed55fa_33 : Rule :=
  ⟨"武夷山国家公园管理机构根据保护需要，经省人民政府或者其授权部门依法批准，", "本分句依上下文确定的适用主体", "", "在武夷山国家公园的主要路口和重要路段设立检查站或者检查哨卡", .choice⟩
theorem rule_48e7f3ed55fa_33 (e : Evidence) :
    review check_48e7f3ed55fa_33 e = outcome check_48e7f3ed55fa_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e7f3ed55fa_33.context = .yes ∧ e.party check_48e7f3ed55fa_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e7f3ed55fa_33.action = .yes ∧ qualification check_48e7f3ed55fa_33 e = .yes :=
  review_iff check_48e7f3ed55fa_33 e
example : tests check_48e7f3ed55fa_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第三条（节选）　排污单位是污染源自动监测的责任主体，应当依法安装、使用、维护自动监测设备，
首项明确行为的履行义务
-/
def check_323badb83ed1_3 : Rule :=
  ⟨"排污单位是污染源自动监测的责任主体，", "本分句依上下文确定的适用主体", "依法", "安装、使用、维护自动监测设备", .duty⟩
theorem rule_323badb83ed1_3 (e : Evidence) :
    review check_323badb83ed1_3 e = outcome check_323badb83ed1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_323badb83ed1_3.context = .yes ∧ e.party check_323badb83ed1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_323badb83ed1_3.action = .yes ∧ qualification check_323badb83ed1_3 e = .yes :=
  review_iff check_323badb83ed1_3 e
example : tests check_323badb83ed1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第四十四条（节选）　需要动用明火作业的，应当事先按照有关规定办理审批手续，
首项明确行为的履行义务
-/
def check_af7a4912421b_44 : Rule :=
  ⟨"需要动用明火作业的，", "本分句依上下文确定的适用主体", "事先", "按照有关规定办理审批手续", .duty⟩
theorem rule_af7a4912421b_44 (e : Evidence) :
    review check_af7a4912421b_44 e = outcome check_af7a4912421b_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_af7a4912421b_44.context = .yes ∧ e.party check_af7a4912421b_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af7a4912421b_44.action = .yes ∧ qualification check_af7a4912421b_44 e = .yes :=
  review_iff check_af7a4912421b_44 e
example : tests check_af7a4912421b_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第二十八条（节选）　县级以上人民政府应当组织水行政、生态环境、林业、农业农村、住房和城乡建设等有关部门，
首项明确行为的履行义务
-/
def check_9fd83f97aa05_28 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "组织水行政、生态环境、林业、农业农村、住房和城乡建设等有关部门", .duty⟩
theorem rule_9fd83f97aa05_28 (e : Evidence) :
    review check_9fd83f97aa05_28 e = outcome check_9fd83f97aa05_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fd83f97aa05_28.context = .yes ∧ e.party check_9fd83f97aa05_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fd83f97aa05_28.action = .yes ∧ qualification check_9fd83f97aa05_28 e = .yes :=
  review_iff check_9fd83f97aa05_28 e
example : tests check_9fd83f97aa05_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第二十七条（节选）　邮政、交通运输、铁路、民航等管理部门应当建立健全工作机制，
首项明确行为的履行义务
-/
def check_e7b1b9dea823_27 : Rule :=
  ⟨"本条适用范围与共同条件", "邮政、交通运输、铁路、民航等管理部门", "", "建立健全工作机制", .duty⟩
theorem rule_e7b1b9dea823_27 (e : Evidence) :
    review check_e7b1b9dea823_27 e = outcome check_e7b1b9dea823_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7b1b9dea823_27.context = .yes ∧ e.party check_e7b1b9dea823_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7b1b9dea823_27.action = .yes ∧ qualification check_e7b1b9dea823_27 e = .yes :=
  review_iff check_e7b1b9dea823_27 e
example : tests check_e7b1b9dea823_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第五十一条（节选）　县级以上人民政府应当将重大科技基础设施、重大科技工程等建设纳入国土空间规划和公共投资计划，
首项明确行为的履行义务
-/
def check_c0971a342a03_51 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "将重大科技基础设施、重大科技工程等建设纳入国土空间规划和公共投资计划", .duty⟩
theorem rule_c0971a342a03_51 (e : Evidence) :
    review check_c0971a342a03_51 e = outcome check_c0971a342a03_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0971a342a03_51.context = .yes ∧ e.party check_c0971a342a03_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0971a342a03_51.action = .yes ∧ qualification check_c0971a342a03_51 e = .yes :=
  review_iff check_c0971a342a03_51 e
example : tests check_c0971a342a03_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第十八条（节选）　血防区县级以上人民政府应当组织卫生健康、交通运输、农业农村、水利等部门按照职责分工开展对水上作业人员的血吸虫病的检查、治疗和健康咨询，
首项明确行为的履行义务
-/
def check_aa4bd11ffd86_18 : Rule :=
  ⟨"本条适用范围与共同条件", "血防区县级以上人民政府", "", "组织卫生健康、交通运输、农业农村、水利等部门按照职责分工开展对水上作业人员的血吸虫病的检查、治疗和健康咨询", .duty⟩
theorem rule_aa4bd11ffd86_18 (e : Evidence) :
    review check_aa4bd11ffd86_18 e = outcome check_aa4bd11ffd86_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa4bd11ffd86_18.context = .yes ∧ e.party check_aa4bd11ffd86_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa4bd11ffd86_18.action = .yes ∧ qualification check_aa4bd11ffd86_18 e = .yes :=
  review_iff check_aa4bd11ffd86_18 e
example : tests check_aa4bd11ffd86_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第二十四条（节选）　从事遗体捐献宣传、登记、见证、缅怀纪念、救助工作的人员，应当接受相关法律和专业知识培训，
首项明确行为的履行义务
-/
def check_81daaf1c6ef2_24 : Rule :=
  ⟨"从事遗体捐献宣传、登记、见证、缅怀纪念、救助工作的人员，", "本分句依上下文确定的适用主体", "", "接受相关法律和专业知识培训", .duty⟩
theorem rule_81daaf1c6ef2_24 (e : Evidence) :
    review check_81daaf1c6ef2_24 e = outcome check_81daaf1c6ef2_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_81daaf1c6ef2_24.context = .yes ∧ e.party check_81daaf1c6ef2_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81daaf1c6ef2_24.action = .yes ∧ qualification check_81daaf1c6ef2_24 e = .yes :=
  review_iff check_81daaf1c6ef2_24 e
example : tests check_81daaf1c6ef2_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第三十一条（节选）　人力资源和社会保障主管部门协调、处理签订集体合同发生的争议，应当自受理之日起在三十日内处理完毕，
首项明确行为的履行义务
-/
def check_a9f5c93d8fb4_31 : Rule :=
  ⟨"人力资源和社会保障主管部门协调、处理签订集体合同发生的争议，", "本分句依上下文确定的适用主体", "", "自受理之日起在三十日内处理完毕", .duty⟩
theorem rule_a9f5c93d8fb4_31 (e : Evidence) :
    review check_a9f5c93d8fb4_31 e = outcome check_a9f5c93d8fb4_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9f5c93d8fb4_31.context = .yes ∧ e.party check_a9f5c93d8fb4_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9f5c93d8fb4_31.action = .yes ∧ qualification check_a9f5c93d8fb4_31 e = .yes :=
  review_iff check_a9f5c93d8fb4_31 e
example : tests check_a9f5c93d8fb4_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第二十二条（节选）　设区的市、县级人民政府可以根据食品安全监督抽检结果、食品安全风险评估结果，
首项明确行为的选择办理
-/
def check_b335a1bc4d0c_22 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市、县级人民政府", "", "根据食品安全监督抽检结果、食品安全风险评估结果", .choice⟩
theorem rule_b335a1bc4d0c_22 (e : Evidence) :
    review check_b335a1bc4d0c_22 e = outcome check_b335a1bc4d0c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b335a1bc4d0c_22.context = .yes ∧ e.party check_b335a1bc4d0c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b335a1bc4d0c_22.action = .yes ∧ qualification check_b335a1bc4d0c_22 e = .yes :=
  review_iff check_b335a1bc4d0c_22 e
example : tests check_b335a1bc4d0c_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
