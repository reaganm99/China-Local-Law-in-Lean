import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第五条（节选）　全域旅游应当坚持伊犁州直、塔城、阿勒泰地区共同推进、优势互补，
首项明确行为的履行义务
-/
def check_9fa4ed44f19b_5 : Rule :=
  ⟨"全域旅游", "本分句依上下文确定的适用主体", "", "坚持伊犁州直、塔城、阿勒泰地区共同推进、优势互补", .duty⟩
theorem rule_9fa4ed44f19b_5 (e : Evidence) :
    review check_9fa4ed44f19b_5 e = outcome check_9fa4ed44f19b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_5.context = .yes ∧ e.party check_9fa4ed44f19b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_5.action = .yes ∧ qualification check_9fa4ed44f19b_5 e = .yes :=
  review_iff check_9fa4ed44f19b_5 e
example : tests check_9fa4ed44f19b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第六十条（节选）　旅游者在旅游活动中应当遵守相关的安全警示规定，
首项明确行为的履行义务
-/
def check_9fa4ed44f19b_60 : Rule :=
  ⟨"旅游者在旅游活动中", "本分句依上下文确定的适用主体", "", "遵守相关的安全警示规定", .duty⟩
theorem rule_9fa4ed44f19b_60 (e : Evidence) :
    review check_9fa4ed44f19b_60 e = outcome check_9fa4ed44f19b_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_60.context = .yes ∧ e.party check_9fa4ed44f19b_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_60.action = .yes ∧ qualification check_9fa4ed44f19b_60 e = .yes :=
  review_iff check_9fa4ed44f19b_60 e
example : tests check_9fa4ed44f19b_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第十三条（节选）　从事新疆黑蜂蜂种培育的单位，应当依法取得种畜禽生产经营许可证，
首项明确行为的履行义务
-/
def check_08700f950505_13 : Rule :=
  ⟨"从事新疆黑蜂蜂种培育的单位，", "本分句依上下文确定的适用主体", "依法", "取得种畜禽生产经营许可证", .duty⟩
theorem rule_08700f950505_13 (e : Evidence) :
    review check_08700f950505_13 e = outcome check_08700f950505_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_08700f950505_13.context = .yes ∧ e.party check_08700f950505_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08700f950505_13.action = .yes ∧ qualification check_08700f950505_13 e = .yes :=
  review_iff check_08700f950505_13 e
example : tests check_08700f950505_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第二十一条（节选）　尼勒克县人民政府应当组织建立新疆黑蜂疫病监测网络，
首项明确行为的履行义务
-/
def check_08700f950505_21 : Rule :=
  ⟨"本条适用范围与共同条件", "尼勒克县人民政府", "", "组织建立新疆黑蜂疫病监测网络", .duty⟩
theorem rule_08700f950505_21 (e : Evidence) :
    review check_08700f950505_21 e = outcome check_08700f950505_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_08700f950505_21.context = .yes ∧ e.party check_08700f950505_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08700f950505_21.action = .yes ∧ qualification check_08700f950505_21 e = .yes :=
  review_iff check_08700f950505_21 e
example : tests check_08700f950505_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第十五条（节选）　民宿经营者应当告知住宿的消费者出示居民身份证、护照、港澳台通行证等有效身份证件，
首项明确行为的履行义务
-/
def check_524ed0691548_15 : Rule :=
  ⟨"本条适用范围与共同条件", "民宿经营者", "", "告知住宿的消费者出示居民身份证、护照、港澳台通行证等有效身份证件", .duty⟩
theorem rule_524ed0691548_15 (e : Evidence) :
    review check_524ed0691548_15 e = outcome check_524ed0691548_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_524ed0691548_15.context = .yes ∧ e.party check_524ed0691548_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_524ed0691548_15.action = .yes ∧ qualification check_524ed0691548_15 e = .yes :=
  review_iff check_524ed0691548_15 e
example : tests check_524ed0691548_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第二十六条（节选）　在天然水域周边从事农业生产的经营者，应当合理使用农药，
首项明确行为的履行义务
-/
def check_44a28eeead2a_26 : Rule :=
  ⟨"在天然水域周边从事农业生产的经营者，", "本分句依上下文确定的适用主体", "合理", "使用农药", .duty⟩
theorem rule_44a28eeead2a_26 (e : Evidence) :
    review check_44a28eeead2a_26 e = outcome check_44a28eeead2a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_44a28eeead2a_26.context = .yes ∧ e.party check_44a28eeead2a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44a28eeead2a_26.action = .yes ∧ qualification check_44a28eeead2a_26 e = .yes :=
  review_iff check_44a28eeead2a_26 e
example : tests check_44a28eeead2a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第八条（节选）　自治州人民政府、地区行署、县（市）人民政府林业和草原、农业农村及驻伊山区国有林主管部门应当建立野生果林的生长环境监测机制，
首项明确行为的履行义务
-/
def check_11aac358acc0_8 : Rule :=
  ⟨"本条适用范围与共同条件", "自治州人民政府、地区行署、县（市）人民政府林业和草原、农业农村及驻伊山区国有林主管部门", "", "建立野生果林的生长环境监测机制", .duty⟩
theorem rule_11aac358acc0_8 (e : Evidence) :
    review check_11aac358acc0_8 e = outcome check_11aac358acc0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_11aac358acc0_8.context = .yes ∧ e.party check_11aac358acc0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11aac358acc0_8.action = .yes ∧ qualification check_11aac358acc0_8 e = .yes :=
  review_iff check_11aac358acc0_8 e
example : tests check_11aac358acc0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第四十九条（节选）　水电开发项目建设中排弃的砂、石、土及其他废弃物应当综合利用，
首项明确行为的履行义务
-/
def check_b9019dab9155_49 : Rule :=
  ⟨"水电开发项目建设中排弃的砂、石、土及其他废弃物", "本分句依上下文确定的适用主体", "", "综合利用", .duty⟩
theorem rule_b9019dab9155_49 (e : Evidence) :
    review check_b9019dab9155_49 e = outcome check_b9019dab9155_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_49.context = .yes ∧ e.party check_b9019dab9155_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_49.action = .yes ∧ qualification check_b9019dab9155_49 e = .yes :=
  review_iff check_b9019dab9155_49 e
example : tests check_b9019dab9155_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
