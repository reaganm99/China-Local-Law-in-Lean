import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第十三条（节选）　限养区内不得出售、饲养危险犬只。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee8c05b55d4d_13 : Rule :=
  ⟨"限养区内", "本分句依上下文确定的适用主体", "", "出售、饲养危险犬只", .ban⟩
theorem rule_ee8c05b55d4d_13 (e : Evidence) :
    review check_ee8c05b55d4d_13 e = outcome check_ee8c05b55d4d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee8c05b55d4d_13.context = .yes ∧ e.party check_ee8c05b55d4d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee8c05b55d4d_13.action = .yes ∧ qualification check_ee8c05b55d4d_13 e = .yes :=
  review_iff check_ee8c05b55d4d_13 e
example : tests check_ee8c05b55d4d_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第四十七条（节选）　本条例施行前，限养区已经依法办理养犬登记的犬只，可以继续饲养。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee8c05b55d4d_47 : Rule :=
  ⟨"本条例施行前，限养区已经依法办理养犬登记的犬只，", "本分句依上下文确定的适用主体", "", "继续饲养", .choice⟩
theorem rule_ee8c05b55d4d_47 (e : Evidence) :
    review check_ee8c05b55d4d_47 e = outcome check_ee8c05b55d4d_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee8c05b55d4d_47.context = .yes ∧ e.party check_ee8c05b55d4d_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee8c05b55d4d_47.action = .yes ∧ qualification check_ee8c05b55d4d_47 e = .yes :=
  review_iff check_ee8c05b55d4d_47 e
example : tests check_ee8c05b55d4d_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第二十五条（节选）　任何单位和个人装修、改造和维修加固房屋，应当遵守法律、法规，尊重社会公德，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fdf4e9e1e583_25 : Rule :=
  ⟨"任何单位和个人装修、改造和维修加固房屋，", "本分句依上下文确定的适用主体", "", "遵守法律、法规，尊重社会公德", .duty⟩
theorem rule_fdf4e9e1e583_25 (e : Evidence) :
    review check_fdf4e9e1e583_25 e = outcome check_fdf4e9e1e583_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdf4e9e1e583_25.context = .yes ∧ e.party check_fdf4e9e1e583_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdf4e9e1e583_25.action = .yes ∧ qualification check_fdf4e9e1e583_25 e = .yes :=
  review_iff check_fdf4e9e1e583_25 e
example : tests check_fdf4e9e1e583_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第二十一条（节选）　学校应当将前款危及学生安全的事件及时告知学生父母或者其他监护人。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_999769ae7558_21 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "将前款危及学生安全的事件及时告知学生父母或者其他监护人", .duty⟩
theorem rule_999769ae7558_21 (e : Evidence) :
    review check_999769ae7558_21 e = outcome check_999769ae7558_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_21.context = .yes ∧ e.party check_999769ae7558_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_21.action = .yes ∧ qualification check_999769ae7558_21 e = .yes :=
  review_iff check_999769ae7558_21 e
example : tests check_999769ae7558_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第二十三条（节选）　学校应当根据学生的不同年龄段，教育学生不同层次地掌握室内自救、野外自救、水上自救、自然灾害自救等自救技能，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_999769ae7558_23 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "根据学生的不同年龄段，教育学生不同层次地掌握室内自救、野外自救、水上自救、自然灾害自救等自救技能", .duty⟩
theorem rule_999769ae7558_23 (e : Evidence) :
    review check_999769ae7558_23 e = outcome check_999769ae7558_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_23.context = .yes ∧ e.party check_999769ae7558_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_23.action = .yes ∧ qualification check_999769ae7558_23 e = .yes :=
  review_iff check_999769ae7558_23 e
example : tests check_999769ae7558_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第十三条（节选）　前款规定的规划经批准后，应当报市人民代表大会常务委员会备案。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ab30fc61aa5b_13 : Rule :=
  ⟨"前款规定的规划经批准后，", "本分句依上下文确定的适用主体", "", "报市人民代表大会常务委员会备案", .duty⟩
theorem rule_ab30fc61aa5b_13 (e : Evidence) :
    review check_ab30fc61aa5b_13 e = outcome check_ab30fc61aa5b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab30fc61aa5b_13.context = .yes ∧ e.party check_ab30fc61aa5b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab30fc61aa5b_13.action = .yes ∧ qualification check_ab30fc61aa5b_13 e = .yes :=
  review_iff check_ab30fc61aa5b_13 e
example : tests check_ab30fc61aa5b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第十六条（节选）　社会急救医疗机构应当保障120救护车专车专用，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_584a32c36a02_16 : Rule :=
  ⟨"本条适用范围与共同条件", "社会急救医疗机构", "", "保障120救护车专车专用", .duty⟩
theorem rule_584a32c36a02_16 (e : Evidence) :
    review check_584a32c36a02_16 e = outcome check_584a32c36a02_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_584a32c36a02_16.context = .yes ∧ e.party check_584a32c36a02_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_584a32c36a02_16.action = .yes ∧ qualification check_584a32c36a02_16 e = .yes :=
  review_iff check_584a32c36a02_16 e
example : tests check_584a32c36a02_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第二十五条（节选）　社会急救医疗机构应当按规定设置急诊科（室），建立急救绿色生命通道和首诊负责制，做好院前院内救治衔接，按照医疗急救操作规范和流程对患者实施快速、有效的收治，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_584a32c36a02_25 : Rule :=
  ⟨"本条适用范围与共同条件", "社会急救医疗机构", "", "按规定设置急诊科（室），建立急救绿色生命通道和首诊负责制，做好院前院内救治衔接，按照医疗急救操作规范和流程对患者实施快速、有效的收治", .duty⟩
theorem rule_584a32c36a02_25 (e : Evidence) :
    review check_584a32c36a02_25 e = outcome check_584a32c36a02_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_584a32c36a02_25.context = .yes ∧ e.party check_584a32c36a02_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_584a32c36a02_25.action = .yes ∧ qualification check_584a32c36a02_25 e = .yes :=
  review_iff check_584a32c36a02_25 e
example : tests check_584a32c36a02_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第三十一条（节选）　举办大型群众性活动、赛事、会展或者具有危险性的竞技体育等活动，举办者应当安排掌握医疗急救知识与技能的工作人员在岗，或者根据市和区（市）县人民政府的要求委托院前医疗急救机构提供服务。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_584a32c36a02_31 : Rule :=
  ⟨"举办大型群众性活动、赛事、会展或者具有危险性的竞技体育等活动，举办者", "本分句依上下文确定的适用主体", "", "安排掌握医疗急救知识与技能的工作人员在岗，或者根据市和区（市）县人民政府的要求委托院前医疗急救机构提供服务", .duty⟩
theorem rule_584a32c36a02_31 (e : Evidence) :
    review check_584a32c36a02_31 e = outcome check_584a32c36a02_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_584a32c36a02_31.context = .yes ∧ e.party check_584a32c36a02_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_584a32c36a02_31.action = .yes ∧ qualification check_584a32c36a02_31 e = .yes :=
  review_iff check_584a32c36a02_31 e
example : tests check_584a32c36a02_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第二十一条（节选）　行政执法机关不得对行政执法工作岗位和行政执法人员下达罚没收入指标，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_007131cf00a5_21 : Rule :=
  ⟨"本条适用范围与共同条件", "行政执法机关", "", "对行政执法工作岗位和行政执法人员下达罚没收入指标", .ban⟩
theorem rule_007131cf00a5_21 (e : Evidence) :
    review check_007131cf00a5_21 e = outcome check_007131cf00a5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_007131cf00a5_21.context = .yes ∧ e.party check_007131cf00a5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_007131cf00a5_21.action = .yes ∧ qualification check_007131cf00a5_21 e = .yes :=
  review_iff check_007131cf00a5_21 e
example : tests check_007131cf00a5_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第十条（节选）　禁止在食用农产品生产过程中使用前款所列投入品。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c42001855f0_10 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在食用农产品生产过程中使用前款所列投入品", .ban⟩
theorem rule_1c42001855f0_10 (e : Evidence) :
    review check_1c42001855f0_10 e = outcome check_1c42001855f0_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c42001855f0_10.context = .yes ∧ e.party check_1c42001855f0_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c42001855f0_10.action = .yes ∧ qualification check_1c42001855f0_10 e = .yes :=
  review_iff check_1c42001855f0_10 e
example : tests check_1c42001855f0_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
