import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第八条（节选）　企业是否开展工资集体协商应当作为授予企业或者经营者荣誉称号、评定企业信用等级的重要依据。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e54f0ca5cc62_8 : Rule :=
  ⟨"企业是否开展工资集体协商", "本分句依上下文确定的适用主体", "", "作为授予企业或者经营者荣誉称号、评定企业信用等级的重要依据", .duty⟩
theorem rule_e54f0ca5cc62_8 (e : Evidence) :
    review check_e54f0ca5cc62_8 e = outcome check_e54f0ca5cc62_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e54f0ca5cc62_8.context = .yes ∧ e.party check_e54f0ca5cc62_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e54f0ca5cc62_8.action = .yes ∧ qualification check_e54f0ca5cc62_8 e = .yes :=
  review_iff check_e54f0ca5cc62_8 e
example : tests check_e54f0ca5cc62_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第二十三条（节选）　工资专项集体合同期限一般为一年，但工资集体协商的时间周期和次数可以根据实际情况由协商双方确定。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e54f0ca5cc62_23 : Rule :=
  ⟨"工资专项集体合同期限一般为一年，但工资集体协商的时间周期和次数", "本分句依上下文确定的适用主体", "", "根据实际情况由协商双方确定", .choice⟩
theorem rule_e54f0ca5cc62_23 (e : Evidence) :
    review check_e54f0ca5cc62_23 e = outcome check_e54f0ca5cc62_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e54f0ca5cc62_23.context = .yes ∧ e.party check_e54f0ca5cc62_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e54f0ca5cc62_23.action = .yes ∧ qualification check_e54f0ca5cc62_23 e = .yes :=
  review_iff check_e54f0ca5cc62_23 e
example : tests check_e54f0ca5cc62_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第二十五条（节选）　工资集体协商一方在协商前可以要求另一方提供与协商有关的真实情况和资料;
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e54f0ca5cc62_25 : Rule :=
  ⟨"工资集体协商一方在协商前", "本分句依上下文确定的适用主体", "", "要求另一方提供与协商有关的真实情况和资料", .choice⟩
theorem rule_e54f0ca5cc62_25 (e : Evidence) :
    review check_e54f0ca5cc62_25 e = outcome check_e54f0ca5cc62_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e54f0ca5cc62_25.context = .yes ∧ e.party check_e54f0ca5cc62_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e54f0ca5cc62_25.action = .yes ∧ qualification check_e54f0ca5cc62_25 e = .yes :=
  review_iff check_e54f0ca5cc62_25 e
example : tests check_e54f0ca5cc62_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第四十五条（节选）　禁止其他任何单位或个人擅自开启和使用消火栓。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0d59ff57251f_45 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "其他任何单位或个人擅自开启和使用消火栓", .ban⟩
theorem rule_0d59ff57251f_45 (e : Evidence) :
    review check_0d59ff57251f_45 e = outcome check_0d59ff57251f_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d59ff57251f_45.context = .yes ∧ e.party check_0d59ff57251f_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d59ff57251f_45.action = .yes ∧ qualification check_0d59ff57251f_45 e = .yes :=
  review_iff check_0d59ff57251f_45 e
example : tests check_0d59ff57251f_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第三十一条（节选）　禁止任何单位和个人未经授权、强制授权或者一次授权终身采集使用自然人社会信用信息。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c87d3256e78_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人未经授权、强制授权或者一次授权终身采集使用自然人社会信用信息", .ban⟩
theorem rule_0c87d3256e78_31 (e : Evidence) :
    review check_0c87d3256e78_31 e = outcome check_0c87d3256e78_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c87d3256e78_31.context = .yes ∧ e.party check_0c87d3256e78_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c87d3256e78_31.action = .yes ∧ qualification check_0c87d3256e78_31 e = .yes :=
  review_iff check_0c87d3256e78_31 e
example : tests check_0c87d3256e78_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第二十六条（节选）　在西湖内除规定的垂钓区外，禁止垂钓鱼、虾等水生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e397102dc86f_26 : Rule :=
  ⟨"在西湖内除规定的垂钓区外，", "本分句依上下文确定的适用主体", "", "垂钓鱼、虾等水生动物", .ban⟩
theorem rule_e397102dc86f_26 (e : Evidence) :
    review check_e397102dc86f_26 e = outcome check_e397102dc86f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e397102dc86f_26.context = .yes ∧ e.party check_e397102dc86f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e397102dc86f_26.action = .yes ∧ qualification check_e397102dc86f_26 e = .yes :=
  review_iff check_e397102dc86f_26 e
example : tests check_e397102dc86f_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第五十六条（节选）　行驶记录仪或者车载卫星定位终端记录的资料，经查证属实，公安机关交通管理部门可以作为实施行政处罚的证据。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_77762c64847f_56 : Rule :=
  ⟨"行驶记录仪或者车载卫星定位终端记录的资料，经查证属实", "公安机关交通管理部门", "", "作为实施行政处罚的证据", .choice⟩
theorem rule_77762c64847f_56 (e : Evidence) :
    review check_77762c64847f_56 e = outcome check_77762c64847f_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_77762c64847f_56.context = .yes ∧ e.party check_77762c64847f_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77762c64847f_56.action = .yes ∧ qualification check_77762c64847f_56 e = .yes :=
  review_iff check_77762c64847f_56 e
example : tests check_77762c64847f_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第二十七条（节选）　禁止擅自砍伐、移植、修剪湿地公园内的树木。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4a4ad3f009f2_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "擅自砍伐、移植、修剪湿地公园内的树木", .ban⟩
theorem rule_4a4ad3f009f2_27 (e : Evidence) :
    review check_4a4ad3f009f2_27 e = outcome check_4a4ad3f009f2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a4ad3f009f2_27.context = .yes ∧ e.party check_4a4ad3f009f2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a4ad3f009f2_27.action = .yes ∧ qualification check_4a4ad3f009f2_27 e = .yes :=
  review_iff check_4a4ad3f009f2_27 e
example : tests check_4a4ad3f009f2_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第十五条（节选）　禁止破坏野生动物栖息地。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8ae7a8bb0dd5_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "破坏野生动物栖息地", .ban⟩
theorem rule_8ae7a8bb0dd5_15 (e : Evidence) :
    review check_8ae7a8bb0dd5_15 e = outcome check_8ae7a8bb0dd5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ae7a8bb0dd5_15.context = .yes ∧ e.party check_8ae7a8bb0dd5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ae7a8bb0dd5_15.action = .yes ∧ qualification check_8ae7a8bb0dd5_15 e = .yes :=
  review_iff check_8ae7a8bb0dd5_15 e
example : tests check_8ae7a8bb0dd5_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
