import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第十六条（节选）　发展规划编制责任单位对在衔接协调、征求意见、论证等过程中的意见和建议，应当合理采纳。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_849a9b82c6da_16 : Rule :=
  ⟨"发展规划编制责任单位对在衔接协调、征求意见、论证等过程中的意见和建议，", "本分句依上下文确定的适用主体", "", "合理采纳", .duty⟩
theorem rule_849a9b82c6da_16 (e : Evidence) :
    review check_849a9b82c6da_16 e = outcome check_849a9b82c6da_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_849a9b82c6da_16.context = .yes ∧ e.party check_849a9b82c6da_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_849a9b82c6da_16.action = .yes ∧ qualification check_849a9b82c6da_16 e = .yes :=
  review_iff check_849a9b82c6da_16 e
example : tests check_849a9b82c6da_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第十三条（节选）　政府投资的城市地下管线建设工程，未经规划核实或者验收不合格的，审计部门不予审计认定，财政部门不得安排项目决算。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7ada2b8e38d2_13 : Rule :=
  ⟨"政府投资的城市地下管线建设工程，未经规划核实或者验收不合格的，审计部门不予审计认定", "财政部门", "", "安排项目决算", .ban⟩
theorem rule_7ada2b8e38d2_13 (e : Evidence) :
    review check_7ada2b8e38d2_13 e = outcome check_7ada2b8e38d2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ada2b8e38d2_13.context = .yes ∧ e.party check_7ada2b8e38d2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ada2b8e38d2_13.action = .yes ∧ qualification check_7ada2b8e38d2_13 e = .yes :=
  review_iff check_7ada2b8e38d2_13 e
example : tests check_7ada2b8e38d2_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第九条（节选）　有关行政管理部门依法履行的其他行政管理和监督职责，应当依法继续履行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e0b7f11ad147_9 : Rule :=
  ⟨"有关行政管理部门依法履行的其他行政管理和监督职责，", "本分句依上下文确定的适用主体", "", "依法继续履行", .duty⟩
theorem rule_e0b7f11ad147_9 (e : Evidence) :
    review check_e0b7f11ad147_9 e = outcome check_e0b7f11ad147_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0b7f11ad147_9.context = .yes ∧ e.party check_e0b7f11ad147_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0b7f11ad147_9.action = .yes ∧ qualification check_e0b7f11ad147_9 e = .yes :=
  review_iff check_e0b7f11ad147_9 e
example : tests check_e0b7f11ad147_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第二十条（节选）　清真食品应当专柜存放，专人管理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9134a8b2eaa8_20 : Rule :=
  ⟨"清真食品", "本分句依上下文确定的适用主体", "", "专柜存放，专人管理", .duty⟩
theorem rule_9134a8b2eaa8_20 (e : Evidence) :
    review check_9134a8b2eaa8_20 e = outcome check_9134a8b2eaa8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9134a8b2eaa8_20.context = .yes ∧ e.party check_9134a8b2eaa8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9134a8b2eaa8_20.action = .yes ∧ qualification check_9134a8b2eaa8_20 e = .yes :=
  review_iff check_9134a8b2eaa8_20 e
example : tests check_9134a8b2eaa8_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第三十条（节选）　前期物业服务合同应当就前期物业服务是否收费、服务内容以及收费标准等进行约定。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d9b6de488bcc_30 : Rule :=
  ⟨"本条适用范围与共同条件", "前期物业服务合同", "", "就前期物业服务是否收费、服务内容以及收费标准等进行约定", .duty⟩
theorem rule_d9b6de488bcc_30 (e : Evidence) :
    review check_d9b6de488bcc_30 e = outcome check_d9b6de488bcc_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9b6de488bcc_30.context = .yes ∧ e.party check_d9b6de488bcc_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9b6de488bcc_30.action = .yes ∧ qualification check_d9b6de488bcc_30 e = .yes :=
  review_iff check_d9b6de488bcc_30 e
example : tests check_d9b6de488bcc_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第十六条（节选）　网约房经营者应当登记核验入住人员有效身份信息、入住时间、退房时间等信息，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d2131391aadc_16 : Rule :=
  ⟨"本条适用范围与共同条件", "网约房经营者", "", "登记核验入住人员有效身份信息、入住时间、退房时间等信息", .duty⟩
theorem rule_d2131391aadc_16 (e : Evidence) :
    review check_d2131391aadc_16 e = outcome check_d2131391aadc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2131391aadc_16.context = .yes ∧ e.party check_d2131391aadc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2131391aadc_16.action = .yes ∧ qualification check_d2131391aadc_16 e = .yes :=
  review_iff check_d2131391aadc_16 e
example : tests check_d2131391aadc_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第十五条（节选）　禁止违反石林风景名胜区规划，在石林风景名胜区内设立各类开发区和在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_55771e4f3040_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违反石林风景名胜区规划，在石林风景名胜区内设立各类开发区和在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物", .ban⟩
theorem rule_55771e4f3040_15 (e : Evidence) :
    review check_55771e4f3040_15 e = outcome check_55771e4f3040_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_55771e4f3040_15.context = .yes ∧ e.party check_55771e4f3040_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55771e4f3040_15.action = .yes ∧ qualification check_55771e4f3040_15 e = .yes :=
  review_iff check_55771e4f3040_15 e
example : tests check_55771e4f3040_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第二十五条（节选）　驾驶车辆上道路行驶时，应当服从交通警察的指挥，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fbea430a187b_25 : Rule :=
  ⟨"驾驶车辆上道路行驶时，", "本分句依上下文确定的适用主体", "", "服从交通警察的指挥", .duty⟩
theorem rule_fbea430a187b_25 (e : Evidence) :
    review check_fbea430a187b_25 e = outcome check_fbea430a187b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbea430a187b_25.context = .yes ∧ e.party check_fbea430a187b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbea430a187b_25.action = .yes ∧ qualification check_fbea430a187b_25 e = .yes :=
  review_iff check_fbea430a187b_25 e
example : tests check_fbea430a187b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第八条（节选）　工商、税务等有关行政管理部门在度假区设立分支机构，应当征求管委会的意见。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_673143c14a88_8 : Rule :=
  ⟨"工商、税务等有关行政管理部门在度假区设立分支机构，", "本分句依上下文确定的适用主体", "", "征求管委会的意见", .duty⟩
theorem rule_673143c14a88_8 (e : Evidence) :
    review check_673143c14a88_8 e = outcome check_673143c14a88_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_673143c14a88_8.context = .yes ∧ e.party check_673143c14a88_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_673143c14a88_8.action = .yes ∧ qualification check_673143c14a88_8 e = .yes :=
  review_iff check_673143c14a88_8 e
example : tests check_673143c14a88_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
