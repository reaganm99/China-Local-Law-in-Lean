import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第十八条（节选）　学校教职员工应当遵守法律、法规和工作纪律，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7833e3d77cd0_18 : Rule :=
  ⟨"学校教职员工", "本分句依上下文确定的适用主体", "", "遵守法律、法规和工作纪律", .duty⟩
theorem rule_7833e3d77cd0_18 (e : Evidence) :
    review check_7833e3d77cd0_18 e = outcome check_7833e3d77cd0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7833e3d77cd0_18.context = .yes ∧ e.party check_7833e3d77cd0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7833e3d77cd0_18.action = .yes ∧ qualification check_7833e3d77cd0_18 e = .yes :=
  review_iff check_7833e3d77cd0_18 e
example : tests check_7833e3d77cd0_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第十六条（节选）　向市人民代表大会常务委员会提出地方性法规案，应当于常务委员会会议举行的二十日前提出。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5f148387d01_16 : Rule :=
  ⟨"向市人民代表大会常务委员会提出地方性法规案，", "本分句依上下文确定的适用主体", "", "于常务委员会会议举行的二十日前提出", .duty⟩
theorem rule_e5f148387d01_16 (e : Evidence) :
    review check_e5f148387d01_16 e = outcome check_e5f148387d01_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5f148387d01_16.context = .yes ∧ e.party check_e5f148387d01_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5f148387d01_16.action = .yes ∧ qualification check_e5f148387d01_16 e = .yes :=
  review_iff check_e5f148387d01_16 e
example : tests check_e5f148387d01_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第三十条（节选）　列入常务委员会会议议程的部分修改的地方性法规案，各方面意见比较一致的，由主任会议提出，常务委员会同意，可以经一次常务委员会会议审议后即交付表决。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5f148387d01_30 : Rule :=
  ⟨"列入常务委员会会议议程的部分修改的地方性法规案，各方面意见比较一致的，由主任会议提出，常务委员会同意，", "本分句依上下文确定的适用主体", "", "经一次常务委员会会议审议后即交付表决", .choice⟩
theorem rule_e5f148387d01_30 (e : Evidence) :
    review check_e5f148387d01_30 e = outcome check_e5f148387d01_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5f148387d01_30.context = .yes ∧ e.party check_e5f148387d01_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5f148387d01_30.action = .yes ∧ qualification check_e5f148387d01_30 e = .yes :=
  review_iff check_e5f148387d01_30 e
example : tests check_e5f148387d01_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第八条（节选）　市、区人民政府及其有关部门应当平等对待各类企业，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eea03cf3f952_8 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府及其有关部门", "", "平等对待各类企业", .duty⟩
theorem rule_eea03cf3f952_8 (e : Evidence) :
    review check_eea03cf3f952_8 e = outcome check_eea03cf3f952_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_eea03cf3f952_8.context = .yes ∧ e.party check_eea03cf3f952_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eea03cf3f952_8.action = .yes ∧ qualification check_eea03cf3f952_8 e = .yes :=
  review_iff check_eea03cf3f952_8 e
example : tests check_eea03cf3f952_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第十六条（节选）　禁止向公园内排放污水、烟尘、有害气体，倾倒废弃物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2312fd1bb6b7_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向公园内排放污水、烟尘、有害气体，倾倒废弃物", .ban⟩
theorem rule_2312fd1bb6b7_16 (e : Evidence) :
    review check_2312fd1bb6b7_16 e = outcome check_2312fd1bb6b7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2312fd1bb6b7_16.context = .yes ∧ e.party check_2312fd1bb6b7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2312fd1bb6b7_16.action = .yes ∧ qualification check_2312fd1bb6b7_16 e = .yes :=
  review_iff check_2312fd1bb6b7_16 e
example : tests check_2312fd1bb6b7_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第二十六条（节选）　律师、基层法律服务工作者或者其他中立第三方可以根据当事人的共同委托，对纠纷事实、法律适用进行评估，提出纠纷化解建议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a15f76180be2_26 : Rule :=
  ⟨"律师、基层法律服务工作者或者其他中立第三方", "本分句依上下文确定的适用主体", "", "根据当事人的共同委托，对纠纷事实、法律适用进行评估，提出纠纷化解建议", .choice⟩
theorem rule_a15f76180be2_26 (e : Evidence) :
    review check_a15f76180be2_26 e = outcome check_a15f76180be2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a15f76180be2_26.context = .yes ∧ e.party check_a15f76180be2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a15f76180be2_26.action = .yes ∧ qualification check_a15f76180be2_26 e = .yes :=
  review_iff check_a15f76180be2_26 e
example : tests check_a15f76180be2_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第三十条（节选）　终止服务前的车费，乘客应当按照规定支付。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4def67cc9945_30 : Rule :=
  ⟨"终止服务前的车费，乘客", "本分句依上下文确定的适用主体", "", "按照规定支付", .duty⟩
theorem rule_4def67cc9945_30 (e : Evidence) :
    review check_4def67cc9945_30 e = outcome check_4def67cc9945_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4def67cc9945_30.context = .yes ∧ e.party check_4def67cc9945_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4def67cc9945_30.action = .yes ∧ qualification check_4def67cc9945_30 e = .yes :=
  review_iff check_4def67cc9945_30 e
example : tests check_4def67cc9945_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第七条（节选）　父母或者其他监护人应当学习科学的教育和监护方法，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_486b456528a5_7 : Rule :=
  ⟨"父母或者其他监护人", "本分句依上下文确定的适用主体", "", "学习科学的教育和监护方法", .duty⟩
theorem rule_486b456528a5_7 (e : Evidence) :
    review check_486b456528a5_7 e = outcome check_486b456528a5_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_486b456528a5_7.context = .yes ∧ e.party check_486b456528a5_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486b456528a5_7.action = .yes ∧ qualification check_486b456528a5_7 e = .yes :=
  review_iff check_486b456528a5_7 e
example : tests check_486b456528a5_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第三十七条（节选）　公安机关、人民检察院、人民法院办理未成年人刑事案件，根据情况，可以依法对未成年犯罪嫌疑人、被告人的成长经历、犯罪原因、监护教育等情况进行调查。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_486b456528a5_37 : Rule :=
  ⟨"公安机关、人民检察院、人民法院办理未成年人刑事案件，根据情况，", "本分句依上下文确定的适用主体", "", "依法对未成年犯罪嫌疑人、被告人的成长经历、犯罪原因、监护教育等情况进行调查", .choice⟩
theorem rule_486b456528a5_37 (e : Evidence) :
    review check_486b456528a5_37 e = outcome check_486b456528a5_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_486b456528a5_37.context = .yes ∧ e.party check_486b456528a5_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486b456528a5_37.action = .yes ∧ qualification check_486b456528a5_37 e = .yes :=
  review_iff check_486b456528a5_37 e
example : tests check_486b456528a5_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第十六条（节选）　保管条件恶劣或由于其他原因被认为可能导致档案严重损毁和不安全的，档案行政管理部门有权采取代为保管等措施，确保档案完整和安全；
单独分句中的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2b7db9dc2ddb_16 : Rule :=
  ⟨"保管条件恶劣或由于其他原因被认为可能导致档案严重损毁和不安全的", "档案行政管理部门", "", "采取代为保管等措施，确保档案完整和安全", .right⟩
theorem rule_2b7db9dc2ddb_16 (e : Evidence) :
    review check_2b7db9dc2ddb_16 e = outcome check_2b7db9dc2ddb_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b7db9dc2ddb_16.context = .yes ∧ e.party check_2b7db9dc2ddb_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b7db9dc2ddb_16.action = .yes ∧ qualification check_2b7db9dc2ddb_16 e = .yes :=
  review_iff check_2b7db9dc2ddb_16 e
example : tests check_2b7db9dc2ddb_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第十一条（节选）　禁止在山体保护范围内擅自挖砂、采石、取土。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e86d94a9dbed_11 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在山体保护范围内擅自挖砂、采石、取土", .ban⟩
theorem rule_e86d94a9dbed_11 (e : Evidence) :
    review check_e86d94a9dbed_11 e = outcome check_e86d94a9dbed_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e86d94a9dbed_11.context = .yes ∧ e.party check_e86d94a9dbed_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e86d94a9dbed_11.action = .yes ∧ qualification check_e86d94a9dbed_11 e = .yes :=
  review_iff check_e86d94a9dbed_11 e
example : tests check_e86d94a9dbed_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第十八条（节选）　其他区湖泊进行渔业养殖的，不得围网、围栏、投施肥（粪）养殖，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5f86a9b1f830_18 : Rule :=
  ⟨"其他区湖泊进行渔业养殖的，", "本分句依上下文确定的适用主体", "", "围网、围栏、投施肥（粪）养殖", .ban⟩
theorem rule_5f86a9b1f830_18 (e : Evidence) :
    review check_5f86a9b1f830_18 e = outcome check_5f86a9b1f830_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f86a9b1f830_18.context = .yes ∧ e.party check_5f86a9b1f830_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f86a9b1f830_18.action = .yes ∧ qualification check_5f86a9b1f830_18 e = .yes :=
  review_iff check_5f86a9b1f830_18 e
example : tests check_5f86a9b1f830_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第四十条（节选）　情节严重的，市、区爱卫会应当建议问责机关或者报告同级人民政府对该单位或者单位负责人和直接责任人追究行政责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bdb807bda002_40 : Rule :=
  ⟨"情节严重的，市、区爱卫会", "本分句依上下文确定的适用主体", "", "建议问责机关或者报告同级人民政府对该单位或者单位负责人和直接责任人追究行政责任", .duty⟩
theorem rule_bdb807bda002_40 (e : Evidence) :
    review check_bdb807bda002_40 e = outcome check_bdb807bda002_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb807bda002_40.context = .yes ∧ e.party check_bdb807bda002_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb807bda002_40.action = .yes ∧ qualification check_bdb807bda002_40 e = .yes :=
  review_iff check_bdb807bda002_40 e
example : tests check_bdb807bda002_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第二十二条（节选）　经公安机关查证属实的，文化和旅游、市场监督管理等部门应当对相关经营者或者管理者依法予以处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_88dc54c14d2b_22 : Rule :=
  ⟨"经公安机关查证属实的", "文化和旅游、市场监督管理等部门", "", "对相关经营者或者管理者依法予以处理", .duty⟩
theorem rule_88dc54c14d2b_22 (e : Evidence) :
    review check_88dc54c14d2b_22 e = outcome check_88dc54c14d2b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_88dc54c14d2b_22.context = .yes ∧ e.party check_88dc54c14d2b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88dc54c14d2b_22.action = .yes ∧ qualification check_88dc54c14d2b_22 e = .yes :=
  review_iff check_88dc54c14d2b_22 e
example : tests check_88dc54c14d2b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第四十九条（节选）　受行政管理部门委托的组织或者个人，在科学技术成果、科学技术项目评估、鉴定或者论证等工作中，做出虚假评估、鉴定或者泄露商业秘密的，除依法追究其法律责任外，行政管理部门在五年内不得委托其从事科学技术成果、科学技术项目评估、鉴定或者论证等工作。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7255433f243b_49 : Rule :=
  ⟨"受行政管理部门委托的组织或者个人，在科学技术成果、科学技术项目评估、鉴定或者论证等工作中，做出虚假评估、鉴定或者泄露商业秘密的，除依法追究其法律责任外，行政管理部门在五年内", "本分句依上下文确定的适用主体", "", "委托其从事科学技术成果、科学技术项目评估、鉴定或者论证等工作", .ban⟩
theorem rule_7255433f243b_49 (e : Evidence) :
    review check_7255433f243b_49 e = outcome check_7255433f243b_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_7255433f243b_49.context = .yes ∧ e.party check_7255433f243b_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7255433f243b_49.action = .yes ∧ qualification check_7255433f243b_49 e = .yes :=
  review_iff check_7255433f243b_49 e
example : tests check_7255433f243b_49 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第二十五条（节选）　卫生行政部门和医疗机构应当创造条件，方便精神障碍者接受治疗。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_61745e5b11f8_25 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生行政部门和医疗机构", "", "创造条件，方便精神障碍者接受治疗", .duty⟩
theorem rule_61745e5b11f8_25 (e : Evidence) :
    review check_61745e5b11f8_25 e = outcome check_61745e5b11f8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_61745e5b11f8_25.context = .yes ∧ e.party check_61745e5b11f8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61745e5b11f8_25.action = .yes ∧ qualification check_61745e5b11f8_25 e = .yes :=
  review_iff check_61745e5b11f8_25 e
example : tests check_61745e5b11f8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第四十五条（节选）　精神障碍者的监护人或者近亲属应当对其进行妥善看管和照顾，督促其接受治疗、康复、就业培训等，保护其合法权益不受侵犯。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_61745e5b11f8_45 : Rule :=
  ⟨"精神障碍者的监护人或者近亲属", "本分句依上下文确定的适用主体", "", "对其进行妥善看管和照顾，督促其接受治疗、康复、就业培训等，保护其合法权益不受侵犯", .duty⟩
theorem rule_61745e5b11f8_45 (e : Evidence) :
    review check_61745e5b11f8_45 e = outcome check_61745e5b11f8_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_61745e5b11f8_45.context = .yes ∧ e.party check_61745e5b11f8_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61745e5b11f8_45.action = .yes ∧ qualification check_61745e5b11f8_45 e = .yes :=
  review_iff check_61745e5b11f8_45 e
example : tests check_61745e5b11f8_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第十五条（节选）　见义勇为人员凭有效证件可以免费乘坐本市公共汽车、电车、轮渡、城市轨道交通，游览本市利用公共资源建设的景区免交门票费。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1de8a7f27c28_15 : Rule :=
  ⟨"见义勇为人员凭有效证件", "本分句依上下文确定的适用主体", "", "免费乘坐本市公共汽车、电车、轮渡、城市轨道交通，游览本市利用公共资源建设的景区免交门票费", .choice⟩
theorem rule_1de8a7f27c28_15 (e : Evidence) :
    review check_1de8a7f27c28_15 e = outcome check_1de8a7f27c28_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1de8a7f27c28_15.context = .yes ∧ e.party check_1de8a7f27c28_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1de8a7f27c28_15.action = .yes ∧ qualification check_1de8a7f27c28_15 e = .yes :=
  review_iff check_1de8a7f27c28_15 e
example : tests check_1de8a7f27c28_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第五十三条（节选）　危及城市轨道交通运营安全、情况紧急的，建设或者运营单位可以先行处置，并及时报相关部门依法处理。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_172e9ad8f38b_53 : Rule :=
  ⟨"危及城市轨道交通运营安全、情况紧急的", "建设或者运营单位", "", "先行处置，并及时报相关部门依法处理", .choice⟩
theorem rule_172e9ad8f38b_53 (e : Evidence) :
    review check_172e9ad8f38b_53 e = outcome check_172e9ad8f38b_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_172e9ad8f38b_53.context = .yes ∧ e.party check_172e9ad8f38b_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_172e9ad8f38b_53.action = .yes ∧ qualification check_172e9ad8f38b_53 e = .yes :=
  review_iff check_172e9ad8f38b_53 e
example : tests check_172e9ad8f38b_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第十八条（节选）　实施生产性保护的单位和个人，应当保持传统工艺流程的整体性和核心技艺的真实性，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4d444733aee1_18 : Rule :=
  ⟨"实施生产性保护的单位和个人，", "本分句依上下文确定的适用主体", "", "保持传统工艺流程的整体性和核心技艺的真实性", .duty⟩
theorem rule_4d444733aee1_18 (e : Evidence) :
    review check_4d444733aee1_18 e = outcome check_4d444733aee1_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d444733aee1_18.context = .yes ∧ e.party check_4d444733aee1_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d444733aee1_18.action = .yes ∧ qualification check_4d444733aee1_18 e = .yes :=
  review_iff check_4d444733aee1_18 e
example : tests check_4d444733aee1_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
