import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第四十二条（节选）　经营者提供商品或者服务，造成消费者或者其他受害人人身损害的，应当赔偿医疗费、护理费、交通费、营养费、住院伙食补助费等为治疗和康复支出的合理费用，以及因误工减少的收入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7193f0a2cdcc_42 : Rule :=
  ⟨"经营者提供商品或者服务，造成消费者或者其他受害人人身损害的，", "本分句依上下文确定的适用主体", "", "赔偿医疗费、护理费、交通费、营养费、住院伙食补助费等为治疗和康复支出的合理费用，以及因误工减少的收入", .duty⟩
theorem rule_7193f0a2cdcc_42 (e : Evidence) :
    review check_7193f0a2cdcc_42 e = outcome check_7193f0a2cdcc_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_7193f0a2cdcc_42.context = .yes ∧ e.party check_7193f0a2cdcc_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7193f0a2cdcc_42.action = .yes ∧ qualification check_7193f0a2cdcc_42 e = .yes :=
  review_iff check_7193f0a2cdcc_42 e
example : tests check_7193f0a2cdcc_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第十三条（节选）　新建、改建、扩建机场、火车站、长途汽车站、轨道交通车站等客流集散的公共场所，文化、医疗、教育、体育、娱乐、商业、旅游等大型活动场所和大型住宅小区，需要配套建设公共汽车客运服务设施的，应当在规划条件中明确；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_deb1de553f84_13 : Rule :=
  ⟨"新建、改建、扩建机场、火车站、长途汽车站、轨道交通车站等客流集散的公共场所，文化、医疗、教育、体育、娱乐、商业、旅游等大型活动场所和大型住宅小区，需要配套建设公共汽车客运服务设施的，", "本分句依上下文确定的适用主体", "", "在规划条件中明确", .duty⟩
theorem rule_deb1de553f84_13 (e : Evidence) :
    review check_deb1de553f84_13 e = outcome check_deb1de553f84_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_deb1de553f84_13.context = .yes ∧ e.party check_deb1de553f84_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_deb1de553f84_13.action = .yes ∧ qualification check_deb1de553f84_13 e = .yes :=
  review_iff check_deb1de553f84_13 e
example : tests check_deb1de553f84_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第二十六条（节选）　交通运输主管部门应当根据规模经营、适度竞争的原则，综合考虑运力配置、社会公众需求等因素，通过服务质量招投标的方式选择运营企业，授予公共汽车线路运营权；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_deb1de553f84_26 : Rule :=
  ⟨"交通运输主管部门", "交通运输主管部门", "", "根据规模经营、适度竞争的原则，综合考虑运力配置、社会公众需求等因素，通过服务质量招投标的方式选择运营企业，授予公共汽车线路运营权", .duty⟩
theorem rule_deb1de553f84_26 (e : Evidence) :
    review check_deb1de553f84_26 e = outcome check_deb1de553f84_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_deb1de553f84_26.context = .yes ∧ e.party check_deb1de553f84_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_deb1de553f84_26.action = .yes ∧ qualification check_deb1de553f84_26 e = .yes :=
  review_iff check_deb1de553f84_26 e
example : tests check_deb1de553f84_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第四十条（节选）　运营企业应当将相关培训、考核情况建档，并报交通运输主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_deb1de553f84_40 : Rule :=
  ⟨"运营企业", "运营企业", "", "将相关培训、考核情况建档，并报交通运输主管部门备案", .duty⟩
theorem rule_deb1de553f84_40 (e : Evidence) :
    review check_deb1de553f84_40 e = outcome check_deb1de553f84_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_deb1de553f84_40.context = .yes ∧ e.party check_deb1de553f84_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_deb1de553f84_40.action = .yes ∧ qualification check_deb1de553f84_40 e = .yes :=
  review_iff check_deb1de553f84_40 e
example : tests check_deb1de553f84_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第三十一条（节选）　政府投资建设管理的公园绿化养护、保洁、安保等项目，可以采取招标等方式确定作业单位。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_429505fb179b_31 : Rule :=
  ⟨"政府投资建设管理的公园绿化养护、保洁、安保等项目，", "本分句依上下文确定的适用主体", "", "采取招标等方式确定作业单位", .choice⟩
theorem rule_429505fb179b_31 (e : Evidence) :
    review check_429505fb179b_31 e = outcome check_429505fb179b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_429505fb179b_31.context = .yes ∧ e.party check_429505fb179b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_429505fb179b_31.action = .yes ∧ qualification check_429505fb179b_31 e = .yes :=
  review_iff check_429505fb179b_31 e
example : tests check_429505fb179b_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第十七条（节选）　养老服务设施应当按照公共配套设施和老年人设施的建设标准、设计规范进行建设，符合环境保护、无障碍设施设置、消防安全等要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d9c457ca49c_17 : Rule :=
  ⟨"养老服务设施", "养老服务设施", "", "按照公共配套设施和老年人设施的建设标准、设计规范进行建设，符合环境保护、无障碍设施设置、消防安全等要求", .duty⟩
theorem rule_9d9c457ca49c_17 (e : Evidence) :
    review check_9d9c457ca49c_17 e = outcome check_9d9c457ca49c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d9c457ca49c_17.context = .yes ∧ e.party check_9d9c457ca49c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d9c457ca49c_17.action = .yes ∧ qualification check_9d9c457ca49c_17 e = .yes :=
  review_iff check_9d9c457ca49c_17 e
example : tests check_9d9c457ca49c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第十五条（节选）　建设工程的风格、色调和高度应当与遗址的历史风貌和周边的自然环境相协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae25c5f531da_15 : Rule :=
  ⟨"建设工程的风格、色调和高度", "本分句依上下文确定的适用主体", "", "与遗址的历史风貌和周边的自然环境相协调", .duty⟩
theorem rule_ae25c5f531da_15 (e : Evidence) :
    review check_ae25c5f531da_15 e = outcome check_ae25c5f531da_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae25c5f531da_15.context = .yes ∧ e.party check_ae25c5f531da_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae25c5f531da_15.action = .yes ∧ qualification check_ae25c5f531da_15 e = .yes :=
  review_iff check_ae25c5f531da_15 e
example : tests check_ae25c5f531da_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第三十二条（节选）　综合管廊运营单位应当派员同时到场。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_917b78c19c03_32 : Rule :=
  ⟨"综合管廊运营单位", "综合管廊运营单位", "", "派员同时到场", .duty⟩
theorem rule_917b78c19c03_32 (e : Evidence) :
    review check_917b78c19c03_32 e = outcome check_917b78c19c03_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_917b78c19c03_32.context = .yes ∧ e.party check_917b78c19c03_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_917b78c19c03_32.action = .yes ∧ qualification check_917b78c19c03_32 e = .yes :=
  review_iff check_917b78c19c03_32 e
example : tests check_917b78c19c03_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第二十条（节选）　因施工造成房屋损害的，施工单位应当予以治理、修复，并依法承担赔偿责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6308d9e71cf0_20 : Rule :=
  ⟨"因施工造成房屋损害的", "施工单位", "", "予以治理、修复，并依法承担赔偿责任", .duty⟩
theorem rule_6308d9e71cf0_20 (e : Evidence) :
    review check_6308d9e71cf0_20 e = outcome check_6308d9e71cf0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6308d9e71cf0_20.context = .yes ∧ e.party check_6308d9e71cf0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6308d9e71cf0_20.action = .yes ∧ qualification check_6308d9e71cf0_20 e = .yes :=
  review_iff check_6308d9e71cf0_20 e
example : tests check_6308d9e71cf0_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第二十六条（节选）　建设单位应当将鉴定结论书面告知房屋使用安全责任人，并报送区县房屋使用安全行政主管部门或者开发区管理委员会。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6308d9e71cf0_26 : Rule :=
  ⟨"建设单位", "建设单位", "", "将鉴定结论书面告知房屋使用安全责任人，并报送区县房屋使用安全行政主管部门或者开发区管理委员会", .duty⟩
theorem rule_6308d9e71cf0_26 (e : Evidence) :
    review check_6308d9e71cf0_26 e = outcome check_6308d9e71cf0_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6308d9e71cf0_26.context = .yes ∧ e.party check_6308d9e71cf0_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6308d9e71cf0_26.action = .yes ∧ qualification check_6308d9e71cf0_26 e = .yes :=
  review_iff check_6308d9e71cf0_26 e
example : tests check_6308d9e71cf0_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第三十五条（节选）　对采取第一款第二项治理措施的房屋在危险解除前，及采取第三项、第四项治理措施的房屋，房屋使用人应当及时迁出。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6308d9e71cf0_35 : Rule :=
  ⟨"对采取第一款第二项治理措施的房屋在危险解除前，及采取第三项、第四项治理措施的房屋，房屋使用人", "本分句依上下文确定的适用主体", "", "及时迁出", .duty⟩
theorem rule_6308d9e71cf0_35 (e : Evidence) :
    review check_6308d9e71cf0_35 e = outcome check_6308d9e71cf0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6308d9e71cf0_35.context = .yes ∧ e.party check_6308d9e71cf0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6308d9e71cf0_35.action = .yes ∧ qualification check_6308d9e71cf0_35 e = .yes :=
  review_iff check_6308d9e71cf0_35 e
example : tests check_6308d9e71cf0_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第十五条（节选）　企业召开有关工资制度、生活福利、安全生产、劳动保护和社会保障等会议，必须有企业工会代表参加。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c883f548e4a_15 : Rule :=
  ⟨"企业召开有关工资制度、生活福利、安全生产、劳动保护和社会保障等会议，", "本分句依上下文确定的适用主体", "", "有企业工会代表参加", .duty⟩
theorem rule_8c883f548e4a_15 (e : Evidence) :
    review check_8c883f548e4a_15 e = outcome check_8c883f548e4a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c883f548e4a_15.context = .yes ∧ e.party check_8c883f548e4a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c883f548e4a_15.action = .yes ∧ qualification check_8c883f548e4a_15 e = .yes :=
  review_iff check_8c883f548e4a_15 e
example : tests check_8c883f548e4a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第二十条（节选）　企业发生非法扣留职工合法证件以及对职工非法搜身、侮辱、虐待、体罚等侵害职工人身权利的情况时，企业工会应当予以制止，要求纠正；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c883f548e4a_20 : Rule :=
  ⟨"企业发生非法扣留职工合法证件以及对职工非法搜身、侮辱、虐待、体罚等侵害职工人身权利的情况时，企业工会", "本分句依上下文确定的适用主体", "", "予以制止，要求纠正", .duty⟩
theorem rule_8c883f548e4a_20 (e : Evidence) :
    review check_8c883f548e4a_20 e = outcome check_8c883f548e4a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c883f548e4a_20.context = .yes ∧ e.party check_8c883f548e4a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c883f548e4a_20.action = .yes ∧ qualification check_8c883f548e4a_20 e = .yes :=
  review_iff check_8c883f548e4a_20 e
example : tests check_8c883f548e4a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第六十一条（节选）　向大气排放恶臭气体的企业事业单位和其他生产经营者，应当科学选址，设置合理的防护距离，并安装净化装置或者采取其他措施，防止排放恶臭气体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb6296618fdc_61 : Rule :=
  ⟨"向大气排放恶臭气体的企业事业单位和其他生产经营者，", "本分句依上下文确定的适用主体", "", "科学选址，设置合理的防护距离，并安装净化装置或者采取其他措施，防止排放恶臭气体", .duty⟩
theorem rule_cb6296618fdc_61 (e : Evidence) :
    review check_cb6296618fdc_61 e = outcome check_cb6296618fdc_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb6296618fdc_61.context = .yes ∧ e.party check_cb6296618fdc_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb6296618fdc_61.action = .yes ∧ qualification check_cb6296618fdc_61 e = .yes :=
  review_iff check_cb6296618fdc_61 e
example : tests check_cb6296618fdc_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第三条（节选）　居民住宅区消防安全工作应当贯彻落实有关消防法律法规确定的方针和原则，坚持和完善政府负责、部门监管、社会协同、业主尽责的工作格局。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_077758eb21d3_3 : Rule :=
  ⟨"居民住宅区消防安全工作", "居民住宅区消防安全工作", "", "贯彻落实有关消防法律法规确定的方针和原则，坚持和完善政府负责、部门监管、社会协同、业主尽责的工作格局", .duty⟩
theorem rule_077758eb21d3_3 (e : Evidence) :
    review check_077758eb21d3_3 e = outcome check_077758eb21d3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_077758eb21d3_3.context = .yes ∧ e.party check_077758eb21d3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_077758eb21d3_3.action = .yes ∧ qualification check_077758eb21d3_3 e = .yes :=
  review_iff check_077758eb21d3_3 e
example : tests check_077758eb21d3_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第十二条（节选）　居民住宅区尚未选聘物业服务人且未成立业主大会的，村民委员会、居民委员会、物业管理委员会应当在镇人民政府、街道办事处指导、支持和帮助下，组织业主、物业使用人做好消防安全工作，落实消防安全责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_077758eb21d3_12 : Rule :=
  ⟨"居民住宅区尚未选聘物业服务人且未成立业主大会的", "村民委员会、居民委员会、物业管理委员会", "", "在镇人民政府、街道办事处指导、支持和帮助下，组织业主、物业使用人做好消防安全工作，落实消防安全责任", .duty⟩
theorem rule_077758eb21d3_12 (e : Evidence) :
    review check_077758eb21d3_12 e = outcome check_077758eb21d3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_077758eb21d3_12.context = .yes ∧ e.party check_077758eb21d3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_077758eb21d3_12.action = .yes ∧ qualification check_077758eb21d3_12 e = .yes :=
  review_iff check_077758eb21d3_12 e
example : tests check_077758eb21d3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第十八条（节选）　居民住宅用于合租居住、单位集体宿舍或者其他集体活动场所的，出租人应当配置必要的灭火器材，与承租人约定建立消防安全管理制度，确定消防安全管理人，落实消防安全管理责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_077758eb21d3_18 : Rule :=
  ⟨"居民住宅用于合租居住、单位集体宿舍或者其他集体活动场所的，出租人", "本分句依上下文确定的适用主体", "", "配置必要的灭火器材，与承租人约定建立消防安全管理制度，确定消防安全管理人，落实消防安全管理责任", .duty⟩
theorem rule_077758eb21d3_18 (e : Evidence) :
    review check_077758eb21d3_18 e = outcome check_077758eb21d3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_077758eb21d3_18.context = .yes ∧ e.party check_077758eb21d3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_077758eb21d3_18.action = .yes ∧ qualification check_077758eb21d3_18 e = .yes :=
  review_iff check_077758eb21d3_18 e
example : tests check_077758eb21d3_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第二十二条（节选）　居民住宅区按照国家相关标准和规范设有消防控制室的，应当实行二十四小时值班制度，每班不应少于二名值班人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_077758eb21d3_22 : Rule :=
  ⟨"居民住宅区按照国家相关标准和规范设有消防控制室的，", "本分句依上下文确定的适用主体", "", "实行二十四小时值班制度，每班不应少于二名值班人员", .duty⟩
theorem rule_077758eb21d3_22 (e : Evidence) :
    review check_077758eb21d3_22 e = outcome check_077758eb21d3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_077758eb21d3_22.context = .yes ∧ e.party check_077758eb21d3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_077758eb21d3_22.action = .yes ∧ qualification check_077758eb21d3_22 e = .yes :=
  review_iff check_077758eb21d3_22 e
example : tests check_077758eb21d3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第四十八条（节选）　在城市排水、防洪设施保护范围内修建各类管线及设施的，应当依法经资源规划主管部门和市政工程设施管理部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_138cc67b1861_48 : Rule :=
  ⟨"在城市排水、防洪设施保护范围内修建各类管线及设施的，", "本分句依上下文确定的适用主体", "依法", "经资源规划主管部门和市政工程设施管理部门批准", .duty⟩
theorem rule_138cc67b1861_48 (e : Evidence) :
    review check_138cc67b1861_48 e = outcome check_138cc67b1861_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_138cc67b1861_48.context = .yes ∧ e.party check_138cc67b1861_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_138cc67b1861_48.action = .yes ∧ qualification check_138cc67b1861_48 e = .yes :=
  review_iff check_138cc67b1861_48 e
example : tests check_138cc67b1861_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第二十六条（节选）　建设工程勘察活动中发现文物古迹的，应当按照《西安历史文化名城保护条例》和文物保护的有关规定立即停工，妥善保护现场，并及时向文物、公安部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_09679902a487_26 : Rule :=
  ⟨"建设工程勘察活动中发现文物古迹的，", "本分句依上下文确定的适用主体", "", "按照《西安历史文化名城保护条例》和文物保护的有关规定立即停工，妥善保护现场，并及时向文物、公安部门报告", .duty⟩
theorem rule_09679902a487_26 (e : Evidence) :
    review check_09679902a487_26 e = outcome check_09679902a487_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_09679902a487_26.context = .yes ∧ e.party check_09679902a487_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_09679902a487_26.action = .yes ∧ qualification check_09679902a487_26 e = .yes :=
  review_iff check_09679902a487_26 e
example : tests check_09679902a487_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第五十二条（节选）　互联网租赁自行车（共享单车）运营企业未落实车辆停放管理责任，造成乱停放问题严重的，由公安机关交通管理部门和城管执法部门责令其限期整改，交通行政管理部门可以根据企业整改落实情况依照规定控制其投放总量。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b941546247ee_52 : Rule :=
  ⟨"互联网租赁自行车（共享单车）运营企业未落实车辆停放管理责任，造成乱停放问题严重的，由公安机关交通管理部门和城管执法部门责令其限期整改", "交通行政管理部门", "", "根据企业整改落实情况依照规定控制其投放总量", .choice⟩
theorem rule_b941546247ee_52 (e : Evidence) :
    review check_b941546247ee_52 e = outcome check_b941546247ee_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_b941546247ee_52.context = .yes ∧ e.party check_b941546247ee_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b941546247ee_52.action = .yes ∧ qualification check_b941546247ee_52 e = .yes :=
  review_iff check_b941546247ee_52 e
example : tests check_b941546247ee_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第十七条（节选）　新建交通客运换乘场站、中小学校、医院及其他客流集中的公共场所，应当在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e298ba20766e_17 : Rule :=
  ⟨"新建交通客运换乘场站、中小学校、医院及其他客流集中的公共场所，", "本分句依上下文确定的适用主体", "", "在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用", .duty⟩
theorem rule_e298ba20766e_17 (e : Evidence) :
    review check_e298ba20766e_17 e = outcome check_e298ba20766e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e298ba20766e_17.context = .yes ∧ e.party check_e298ba20766e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e298ba20766e_17.action = .yes ∧ qualification check_e298ba20766e_17 e = .yes :=
  review_iff check_e298ba20766e_17 e
example : tests check_e298ba20766e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第四十条（节选）　非道路移动机械所有人或者使用人不得闲置、拆除、破坏、非法改装污染控制装置或者采取临时更换、加装污染控制装置等弄虚作假方式进行污染物排放检验，依法接受相关部门的监督管理。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae33cec9d551_40 : Rule :=
  ⟨"非道路移动机械所有人或者使用人", "本分句依上下文确定的适用主体", "", "闲置、拆除、破坏、非法改装污染控制装置或者采取临时更换、加装污染控制装置等弄虚作假方式进行污染物排放检验，依法接受相关部门的监督管理", .ban⟩
theorem rule_ae33cec9d551_40 (e : Evidence) :
    review check_ae33cec9d551_40 e = outcome check_ae33cec9d551_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae33cec9d551_40.context = .yes ∧ e.party check_ae33cec9d551_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae33cec9d551_40.action = .yes ∧ qualification check_ae33cec9d551_40 e = .yes :=
  review_iff check_ae33cec9d551_40 e
example : tests check_ae33cec9d551_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市查处摩托车和非机动车非法载客若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07
原文节选
第七条（节选）　公安机关交通管理部门在查处非法载客活动中，应当积极宣传相关法律法规，引导公众乘坐合法经营车辆。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_997c5f3dffac_7 : Rule :=
  ⟨"公安机关交通管理部门在查处非法载客活动中，", "本分句依上下文确定的适用主体", "", "积极宣传相关法律法规，引导公众乘坐合法经营车辆", .duty⟩
theorem rule_997c5f3dffac_7 (e : Evidence) :
    review check_997c5f3dffac_7 e = outcome check_997c5f3dffac_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_997c5f3dffac_7.context = .yes ∧ e.party check_997c5f3dffac_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_997c5f3dffac_7.action = .yes ∧ qualification check_997c5f3dffac_7 e = .yes :=
  review_iff check_997c5f3dffac_7 e
example : tests check_997c5f3dffac_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第二十六条（节选）　档案馆和档案机构应当对破损、褪色、霉变的档案及时进行抢救；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99e3e5a0c876_26 : Rule :=
  ⟨"档案馆和档案机构", "档案馆和档案机构", "", "对破损、褪色、霉变的档案及时进行抢救", .duty⟩
theorem rule_99e3e5a0c876_26 (e : Evidence) :
    review check_99e3e5a0c876_26 e = outcome check_99e3e5a0c876_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_99e3e5a0c876_26.context = .yes ∧ e.party check_99e3e5a0c876_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99e3e5a0c876_26.action = .yes ∧ qualification check_99e3e5a0c876_26 e = .yes :=
  review_iff check_99e3e5a0c876_26 e
example : tests check_99e3e5a0c876_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第二十六条（节选）　气象灾害发生时，市、区、县人民政府应当根据灾害范围和程度，及时启动或者终止气象灾害防御应急预案，同时报告上级人民政府，并及时向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d54a50f9525d_26 : Rule :=
  ⟨"气象灾害发生时", "市、区、县人民政府", "", "根据灾害范围和程度，及时启动或者终止气象灾害防御应急预案，同时报告上级人民政府，并及时向社会公布", .duty⟩
theorem rule_d54a50f9525d_26 (e : Evidence) :
    review check_d54a50f9525d_26 e = outcome check_d54a50f9525d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d54a50f9525d_26.context = .yes ∧ e.party check_d54a50f9525d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d54a50f9525d_26.action = .yes ∧ qualification check_d54a50f9525d_26 e = .yes :=
  review_iff check_d54a50f9525d_26 e
example : tests check_d54a50f9525d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第十三条（节选）　排放水污染物，不得超过国家或者本省规定的水污染物排放标准和重点水污染物排放总量控制指标。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13c7196527c7_13 : Rule :=
  ⟨"排放水污染物，", "本分句依上下文确定的适用主体", "", "超过国家或者本省规定的水污染物排放标准和重点水污染物排放总量控制指标", .ban⟩
theorem rule_13c7196527c7_13 (e : Evidence) :
    review check_13c7196527c7_13 e = outcome check_13c7196527c7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c7196527c7_13.context = .yes ∧ e.party check_13c7196527c7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c7196527c7_13.action = .yes ∧ qualification check_13c7196527c7_13 e = .yes :=
  review_iff check_13c7196527c7_13 e
example : tests check_13c7196527c7_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第五十五条（节选）　河流生态修复应当综合采用科学安全的工程措施、生物措施和管理措施，改善河流水质、保证生态基流，修复河流地貌、恢复生物群落多样性，实现水生态系统良性循环。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13c7196527c7_55 : Rule :=
  ⟨"河流生态修复", "本分句依上下文确定的适用主体", "", "综合采用科学安全的工程措施、生物措施和管理措施，改善河流水质、保证生态基流，修复河流地貌、恢复生物群落多样性，实现水生态系统良性循环", .duty⟩
theorem rule_13c7196527c7_55 (e : Evidence) :
    review check_13c7196527c7_55 e = outcome check_13c7196527c7_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c7196527c7_55.context = .yes ∧ e.party check_13c7196527c7_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c7196527c7_55.action = .yes ∧ qualification check_13c7196527c7_55 e = .yes :=
  review_iff check_13c7196527c7_55 e
example : tests check_13c7196527c7_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第五十一条（节选）　前期物业服务合同可以约定期限；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_299bd6a0a564_51 : Rule :=
  ⟨"前期物业服务合同", "前期物业服务合同", "", "约定期限", .choice⟩
theorem rule_299bd6a0a564_51 (e : Evidence) :
    review check_299bd6a0a564_51 e = outcome check_299bd6a0a564_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_299bd6a0a564_51.context = .yes ∧ e.party check_299bd6a0a564_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_299bd6a0a564_51.action = .yes ∧ qualification check_299bd6a0a564_51 e = .yes :=
  review_iff check_299bd6a0a564_51 e
example : tests check_299bd6a0a564_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第六十七条（节选）　物业服务企业应当登记进出物业管理区域的外来人员和车辆，并定时对物业管理区域进行巡逻。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_299bd6a0a564_67 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "登记进出物业管理区域的外来人员和车辆，并定时对物业管理区域进行巡逻", .duty⟩
theorem rule_299bd6a0a564_67 (e : Evidence) :
    review check_299bd6a0a564_67 e = outcome check_299bd6a0a564_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_299bd6a0a564_67.context = .yes ∧ e.party check_299bd6a0a564_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_299bd6a0a564_67.action = .yes ∧ qualification check_299bd6a0a564_67 e = .yes :=
  review_iff check_299bd6a0a564_67 e
example : tests check_299bd6a0a564_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第四十六条（节选）　公安、城管等有关部门应当在其门户网站上公开环境噪声污染违法行为查处情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ca721803c3d_46 : Rule :=
  ⟨"公安、城管等有关部门", "公安、城管等有关部门", "", "在其门户网站上公开环境噪声污染违法行为查处情况", .duty⟩
theorem rule_0ca721803c3d_46 (e : Evidence) :
    review check_0ca721803c3d_46 e = outcome check_0ca721803c3d_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ca721803c3d_46.context = .yes ∧ e.party check_0ca721803c3d_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ca721803c3d_46.action = .yes ∧ qualification check_0ca721803c3d_46 e = .yes :=
  review_iff check_0ca721803c3d_46 e
example : tests check_0ca721803c3d_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第三十六条（节选）　生活垃圾除应急情况外，不得直接填埋。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd90f033091b_36 : Rule :=
  ⟨"生活垃圾除应急情况外，", "本分句依上下文确定的适用主体", "", "直接填埋", .ban⟩
theorem rule_bd90f033091b_36 (e : Evidence) :
    review check_bd90f033091b_36 e = outcome check_bd90f033091b_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd90f033091b_36.context = .yes ∧ e.party check_bd90f033091b_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd90f033091b_36.action = .yes ∧ qualification check_bd90f033091b_36 e = .yes :=
  review_iff check_bd90f033091b_36 e
example : tests check_bd90f033091b_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第十六条（节选）　对保障社会安全、公共利益急需的科技项目，市、区县科学技术主管部门可以创新项目管理方式，布局多条技术路线，组织应急攻关。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_545fe7bb1520_16 : Rule :=
  ⟨"对保障社会安全、公共利益急需的科技项目", "市、区县科学技术主管部门", "", "创新项目管理方式，布局多条技术路线，组织应急攻关", .choice⟩
theorem rule_545fe7bb1520_16 (e : Evidence) :
    review check_545fe7bb1520_16 e = outcome check_545fe7bb1520_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_545fe7bb1520_16.context = .yes ∧ e.party check_545fe7bb1520_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_545fe7bb1520_16.action = .yes ∧ qualification check_545fe7bb1520_16 e = .yes :=
  review_iff check_545fe7bb1520_16 e
example : tests check_545fe7bb1520_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第三十条（节选）　对符合国家重点支持的高新技术领域目录的企业，市、区县人民政府可以对研究开发予以财政支持。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_545fe7bb1520_30 : Rule :=
  ⟨"对符合国家重点支持的高新技术领域目录的企业", "市、区县人民政府", "", "对研究开发予以财政支持", .choice⟩
theorem rule_545fe7bb1520_30 (e : Evidence) :
    review check_545fe7bb1520_30 e = outcome check_545fe7bb1520_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_545fe7bb1520_30.context = .yes ∧ e.party check_545fe7bb1520_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_545fe7bb1520_30.action = .yes ∧ qualification check_545fe7bb1520_30 e = .yes :=
  review_iff check_545fe7bb1520_30 e
example : tests check_545fe7bb1520_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第三十八条（节选）　重点保护区内，应当以植被、水源地和生物多样性保护为主，恢复植被、退耕还林还草。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3c2dd0ec7f5_38 : Rule :=
  ⟨"重点保护区内，", "本分句依上下文确定的适用主体", "", "以植被、水源地和生物多样性保护为主，恢复植被、退耕还林还草", .duty⟩
theorem rule_d3c2dd0ec7f5_38 (e : Evidence) :
    review check_d3c2dd0ec7f5_38 e = outcome check_d3c2dd0ec7f5_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3c2dd0ec7f5_38.context = .yes ∧ e.party check_d3c2dd0ec7f5_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3c2dd0ec7f5_38.action = .yes ∧ qualification check_d3c2dd0ec7f5_38 e = .yes :=
  review_iff check_d3c2dd0ec7f5_38 e
example : tests check_d3c2dd0ec7f5_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第二十七条（节选）　属于国家秘密的统计资料，必须依法保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96b0e35bfeda_27 : Rule :=
  ⟨"属于国家秘密的统计资料，", "本分句依上下文确定的适用主体", "", "依法保密", .duty⟩
theorem rule_96b0e35bfeda_27 (e : Evidence) :
    review check_96b0e35bfeda_27 e = outcome check_96b0e35bfeda_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_96b0e35bfeda_27.context = .yes ∧ e.party check_96b0e35bfeda_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96b0e35bfeda_27.action = .yes ∧ qualification check_96b0e35bfeda_27 e = .yes :=
  review_iff check_96b0e35bfeda_27 e
example : tests check_96b0e35bfeda_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第三十七条（节选）　股份合作制企业终止时，集体股分得的资产，作为该企业集体成员的社会保险补助基金，专款专用，不得挪作他用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76c98eb6d021_37 : Rule :=
  ⟨"股份合作制企业终止时，集体股分得的资产，作为该企业集体成员的社会保险补助基金，专款专用，", "本分句依上下文确定的适用主体", "", "挪作他用", .ban⟩
theorem rule_76c98eb6d021_37 (e : Evidence) :
    review check_76c98eb6d021_37 e = outcome check_76c98eb6d021_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_76c98eb6d021_37.context = .yes ∧ e.party check_76c98eb6d021_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76c98eb6d021_37.action = .yes ∧ qualification check_76c98eb6d021_37 e = .yes :=
  review_iff check_76c98eb6d021_37 e
example : tests check_76c98eb6d021_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第十七条（节选）　根据交通管理需要，公安机关交通管理部门可以在特定路段、时段限制特定车辆通行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a974c3dd5b4_17 : Rule :=
  ⟨"根据交通管理需要", "公安机关交通管理部门", "", "在特定路段、时段限制特定车辆通行", .choice⟩
theorem rule_7a974c3dd5b4_17 (e : Evidence) :
    review check_7a974c3dd5b4_17 e = outcome check_7a974c3dd5b4_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a974c3dd5b4_17.context = .yes ∧ e.party check_7a974c3dd5b4_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a974c3dd5b4_17.action = .yes ∧ qualification check_7a974c3dd5b4_17 e = .yes :=
  review_iff check_7a974c3dd5b4_17 e
example : tests check_7a974c3dd5b4_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第十八条（节选）　公安机关交通管理部门在实施道路交通重大管制性措施时，除紧急情况外，应当在五日前向社会公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a974c3dd5b4_18 : Rule :=
  ⟨"公安机关交通管理部门在实施道路交通重大管制性措施时，除紧急情况外，", "本分句依上下文确定的适用主体", "", "在五日前向社会公告", .duty⟩
theorem rule_7a974c3dd5b4_18 (e : Evidence) :
    review check_7a974c3dd5b4_18 e = outcome check_7a974c3dd5b4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a974c3dd5b4_18.context = .yes ∧ e.party check_7a974c3dd5b4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a974c3dd5b4_18.action = .yes ∧ qualification check_7a974c3dd5b4_18 e = .yes :=
  review_iff check_7a974c3dd5b4_18 e
example : tests check_7a974c3dd5b4_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第二十七条（节选）　火车站、长途客车站、公交枢纽站、大型物流配送中心、旅游景点和商场、医院、学校周边等容易引发道路交通拥堵的场所，经营单位和相关管理单位应当采取合理措施，积极配合公安机关交通管理部门治理交通拥堵。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a974c3dd5b4_27 : Rule :=
  ⟨"火车站、长途客车站、公交枢纽站、大型物流配送中心、旅游景点和商场、医院、学校周边等容易引发道路交通拥堵的场所", "经营单位和相关管理单位", "", "采取合理措施，积极配合公安机关交通管理部门治理交通拥堵", .duty⟩
theorem rule_7a974c3dd5b4_27 (e : Evidence) :
    review check_7a974c3dd5b4_27 e = outcome check_7a974c3dd5b4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a974c3dd5b4_27.context = .yes ∧ e.party check_7a974c3dd5b4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a974c3dd5b4_27.action = .yes ∧ qualification check_7a974c3dd5b4_27 e = .yes :=
  review_iff check_7a974c3dd5b4_27 e
example : tests check_7a974c3dd5b4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第四十八条（节选）　交通事故造成未知名者死亡的，责任方应当按照城镇人口标准依法进行人身损害赔偿，赔偿费应暂存道路交通事故社会救助基金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a974c3dd5b4_48 : Rule :=
  ⟨"交通事故造成未知名者死亡的，责任方", "本分句依上下文确定的适用主体", "", "按照城镇人口标准依法进行人身损害赔偿，赔偿费应暂存道路交通事故社会救助基金", .duty⟩
theorem rule_7a974c3dd5b4_48 (e : Evidence) :
    review check_7a974c3dd5b4_48 e = outcome check_7a974c3dd5b4_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a974c3dd5b4_48.context = .yes ∧ e.party check_7a974c3dd5b4_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a974c3dd5b4_48.action = .yes ∧ qualification check_7a974c3dd5b4_48 e = .yes :=
  review_iff check_7a974c3dd5b4_48 e
example : tests check_7a974c3dd5b4_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第五条（节选）　镇人民政府和街道办事处应当协助有关部门做好限制养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_763c0c26e42b_5 : Rule :=
  ⟨"镇人民政府和街道办事处", "镇人民政府和街道办事处", "", "协助有关部门做好限制养犬管理工作", .duty⟩
theorem rule_763c0c26e42b_5 (e : Evidence) :
    review check_763c0c26e42b_5 e = outcome check_763c0c26e42b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_763c0c26e42b_5.context = .yes ∧ e.party check_763c0c26e42b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_763c0c26e42b_5.action = .yes ∧ qualification check_763c0c26e42b_5 e = .yes :=
  review_iff check_763c0c26e42b_5 e
example : tests check_763c0c26e42b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第六条（节选）　公安、农业、卫生健康等部门及新闻媒体应当通过多种形式，加强养犬公德教育，开展依法文明养犬和预防狂犬病的宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_763c0c26e42b_6 : Rule :=
  ⟨"公安、农业、卫生健康等部门及新闻媒体", "本分句依上下文确定的适用主体", "", "通过多种形式，加强养犬公德教育，开展依法文明养犬和预防狂犬病的宣传", .duty⟩
theorem rule_763c0c26e42b_6 (e : Evidence) :
    review check_763c0c26e42b_6 e = outcome check_763c0c26e42b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_763c0c26e42b_6.context = .yes ∧ e.party check_763c0c26e42b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_763c0c26e42b_6.action = .yes ∧ qualification check_763c0c26e42b_6 e = .yes :=
  review_iff check_763c0c26e42b_6 e
example : tests check_763c0c26e42b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第四十条（节选）　相关管理协会、民间动物保护组织等社会团体符合本条例第十三条规定的条件，经公安机关同意，可以收容流浪犬只。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_763c0c26e42b_40 : Rule :=
  ⟨"相关管理协会、民间动物保护组织等社会团体符合本条例第十三条规定的条件，经公安机关同意，", "本分句依上下文确定的适用主体", "", "收容流浪犬只", .choice⟩
theorem rule_763c0c26e42b_40 (e : Evidence) :
    review check_763c0c26e42b_40 e = outcome check_763c0c26e42b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_763c0c26e42b_40.context = .yes ∧ e.party check_763c0c26e42b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_763c0c26e42b_40.action = .yes ∧ qualification check_763c0c26e42b_40 e = .yes :=
  review_iff check_763c0c26e42b_40 e
example : tests check_763c0c26e42b_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第四十二条（节选）　从事犬类交易，必须在公安机关指定的交易市场进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_763c0c26e42b_42 : Rule :=
  ⟨"从事犬类交易，", "本分句依上下文确定的适用主体", "", "在公安机关指定的交易市场进行", .duty⟩
theorem rule_763c0c26e42b_42 (e : Evidence) :
    review check_763c0c26e42b_42 e = outcome check_763c0c26e42b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_763c0c26e42b_42.context = .yes ∧ e.party check_763c0c26e42b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_763c0c26e42b_42.action = .yes ∧ qualification check_763c0c26e42b_42 e = .yes :=
  review_iff check_763c0c26e42b_42 e
example : tests check_763c0c26e42b_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
