import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第十七条（节选）　承办单位对代表建议、批评和意见应当进行研究、分析，拟定办理工作方案。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_254a9fbecb2d_17 : Rule :=
  ⟨"本条适用范围与共同条件", "承办单位对代表建议、批评和意见", "", "进行研究、分析，拟定办理工作方案", .duty⟩
theorem rule_254a9fbecb2d_17 (e : Evidence) :
    review check_254a9fbecb2d_17 e = outcome check_254a9fbecb2d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_254a9fbecb2d_17.context = .yes ∧ e.party check_254a9fbecb2d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_254a9fbecb2d_17.action = .yes ∧ qualification check_254a9fbecb2d_17 e = .yes :=
  review_iff check_254a9fbecb2d_17 e
example : tests check_254a9fbecb2d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第六十四条（节选）　未经业主大会决定，任何单位和个人不得擅自使用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b4d71d310d83_64 : Rule :=
  ⟨"未经业主大会决定", "任何单位和个人", "", "擅自使用", .ban⟩
theorem rule_b4d71d310d83_64 (e : Evidence) :
    review check_b4d71d310d83_64 e = outcome check_b4d71d310d83_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d71d310d83_64.context = .yes ∧ e.party check_b4d71d310d83_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d71d310d83_64.action = .yes ∧ qualification check_b4d71d310d83_64 e = .yes :=
  review_iff check_b4d71d310d83_64 e
example : tests check_b4d71d310d83_64 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第九条（节选）　与生产、储存、经营其他物品的场所设置在同一建筑物内的，居住部分与非居住部分应当按照消防技术标准要求进行防火分隔，并分别设置独立的楼梯等疏散设施。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_51ede8742c23_9 : Rule :=
  ⟨"与生产、储存、经营其他物品的场所设置在同一建筑物内的，居住部分与非居住部分", "本分句依上下文确定的适用主体", "", "按照消防技术标准要求进行防火分隔，并分别设置独立的楼梯等疏散设施", .duty⟩
theorem rule_51ede8742c23_9 (e : Evidence) :
    review check_51ede8742c23_9 e = outcome check_51ede8742c23_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_51ede8742c23_9.context = .yes ∧ e.party check_51ede8742c23_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51ede8742c23_9.action = .yes ∧ qualification check_51ede8742c23_9 e = .yes :=
  review_iff check_51ede8742c23_9 e
example : tests check_51ede8742c23_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第十二条（节选）　不及时消除安全隐患可能严重威胁公共安全的，消防救援机构应当依法对危险部位或者场所采取临时查封措施，并报告本级人民政府。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_51ede8742c23_12 : Rule :=
  ⟨"不及时消除安全隐患可能严重威胁公共安全的", "消防救援机构", "", "依法对危险部位或者场所采取临时查封措施，并报告本级人民政府", .duty⟩
theorem rule_51ede8742c23_12 (e : Evidence) :
    review check_51ede8742c23_12 e = outcome check_51ede8742c23_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_51ede8742c23_12.context = .yes ∧ e.party check_51ede8742c23_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51ede8742c23_12.action = .yes ∧ qualification check_51ede8742c23_12 e = .yes :=
  review_iff check_51ede8742c23_12 e
example : tests check_51ede8742c23_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第二条（节选）　市和县（市）区人民政府可以根据房屋使用安全管理的实际需要，划定并向社会公布适用本条例的集体所有土地上房屋的范围。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2106932b6914_2 : Rule :=
  ⟨"本条适用范围与共同条件", "市和县（市）区人民政府", "", "根据房屋使用安全管理的实际需要，划定并向社会公布适用本条例的集体所有土地上房屋的范围", .choice⟩
theorem rule_2106932b6914_2 (e : Evidence) :
    review check_2106932b6914_2 e = outcome check_2106932b6914_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_2106932b6914_2.context = .yes ∧ e.party check_2106932b6914_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2106932b6914_2.action = .yes ∧ qualification check_2106932b6914_2 e = .yes :=
  review_iff check_2106932b6914_2 e
example : tests check_2106932b6914_2 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第十三条（节选）　禁止将未经污水处理设施处理的各类污水直接排入自然环境。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6ce645655e0c_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将未经污水处理设施处理的各类污水直接排入自然环境", .ban⟩
theorem rule_6ce645655e0c_13 (e : Evidence) :
    review check_6ce645655e0c_13 e = outcome check_6ce645655e0c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ce645655e0c_13.context = .yes ∧ e.party check_6ce645655e0c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ce645655e0c_13.action = .yes ∧ qualification check_6ce645655e0c_13 e = .yes :=
  review_iff check_6ce645655e0c_13 e
example : tests check_6ce645655e0c_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第二十条（节选）　被补偿人腾退土地和房屋或者被强制执行后，其不动产权属应当依法及时注销或者变更登记。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c9aab94460e_20 : Rule :=
  ⟨"被补偿人腾退土地和房屋或者被强制执行后，其不动产权属", "本分句依上下文确定的适用主体", "", "依法及时注销或者变更登记", .duty⟩
theorem rule_1c9aab94460e_20 (e : Evidence) :
    review check_1c9aab94460e_20 e = outcome check_1c9aab94460e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c9aab94460e_20.context = .yes ∧ e.party check_1c9aab94460e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c9aab94460e_20.action = .yes ∧ qualification check_1c9aab94460e_20 e = .yes :=
  review_iff check_1c9aab94460e_20 e
example : tests check_1c9aab94460e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第十六条（节选）　对表现突出的献血者和捐献者，市和区（县、市）人民政府或者卫生主管部门和红十字会应当依法给予表彰、奖励。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c76c2ac3b521_16 : Rule :=
  ⟨"对表现突出的献血者和捐献者，市和区（县、市）人民政府或者卫生主管部门和红十字会", "本分句依上下文确定的适用主体", "", "依法给予表彰、奖励", .duty⟩
theorem rule_c76c2ac3b521_16 (e : Evidence) :
    review check_c76c2ac3b521_16 e = outcome check_c76c2ac3b521_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c76c2ac3b521_16.context = .yes ∧ e.party check_c76c2ac3b521_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c76c2ac3b521_16.action = .yes ∧ qualification check_c76c2ac3b521_16 e = .yes :=
  review_iff check_c76c2ac3b521_16 e
example : tests check_c76c2ac3b521_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第十七条（节选）　工业固体废物、医疗废物、农业废弃物、病死及死因不明的动物按照国家、省有关规定处理，禁止投放至收集容器或者垃圾房。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1532cc55f251_17 : Rule :=
  ⟨"工业固体废物、医疗废物、农业废弃物、病死及死因不明的动物按照国家、省有关规定处理，", "本分句依上下文确定的适用主体", "", "投放至收集容器或者垃圾房", .ban⟩
theorem rule_1532cc55f251_17 (e : Evidence) :
    review check_1532cc55f251_17 e = outcome check_1532cc55f251_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1532cc55f251_17.context = .yes ∧ e.party check_1532cc55f251_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1532cc55f251_17.action = .yes ∧ qualification check_1532cc55f251_17 e = .yes :=
  review_iff check_1532cc55f251_17 e
example : tests check_1532cc55f251_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第二十一条（节选）　管理责任人应当定时清理垃圾房、垃圾收集点、收集容器和归集点，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1532cc55f251_21 : Rule :=
  ⟨"本条适用范围与共同条件", "管理责任人", "", "定时清理垃圾房、垃圾收集点、收集容器和归集点", .duty⟩
theorem rule_1532cc55f251_21 (e : Evidence) :
    review check_1532cc55f251_21 e = outcome check_1532cc55f251_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1532cc55f251_21.context = .yes ∧ e.party check_1532cc55f251_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1532cc55f251_21.action = .yes ∧ qualification check_1532cc55f251_21 e = .yes :=
  review_iff check_1532cc55f251_21 e
example : tests check_1532cc55f251_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第五十七条（节选）　以财政性资金或者国有资本为主资助的探索性强、风险性高的自主创新项目，原始记录证明承担项目的单位和科学技术人员已经履行了勤勉尽责义务仍不能完成的，经立项主管部门会同相关部门组织专家论证后，按照国家和省、市有关规定，可以给予项目结题。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_934c12544aa9_57 : Rule :=
  ⟨"以财政性资金或者国有资本为主资助的探索性强、风险性高的自主创新项目，原始记录证明承担项目的单位和科学技术人员已经履行了勤勉尽责义务仍不能完成的，经立项主管部门会同相关部门组织专家论证后，按照国家和省、市有关规定，", "本分句依上下文确定的适用主体", "", "给予项目结题", .choice⟩
theorem rule_934c12544aa9_57 (e : Evidence) :
    review check_934c12544aa9_57 e = outcome check_934c12544aa9_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_934c12544aa9_57.context = .yes ∧ e.party check_934c12544aa9_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_934c12544aa9_57.action = .yes ∧ qualification check_934c12544aa9_57 e = .yes :=
  review_iff check_934c12544aa9_57 e
example : tests check_934c12544aa9_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第二十一条（节选）　禁止翻挖塘脚、堤脚镇压层抛石和消浪防冲设施及其他危害水工程安全和正常运行管理的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_80df588a594a_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "翻挖塘脚、堤脚镇压层抛石和消浪防冲设施及其他危害水工程安全和正常运行管理的活动", .ban⟩
theorem rule_80df588a594a_21 (e : Evidence) :
    review check_80df588a594a_21 e = outcome check_80df588a594a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_80df588a594a_21.context = .yes ∧ e.party check_80df588a594a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80df588a594a_21.action = .yes ∧ qualification check_80df588a594a_21 e = .yes :=
  review_iff check_80df588a594a_21 e
example : tests check_80df588a594a_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第三条（节选）　非机动车管理应当坚持综合治理、保障安全，遵循教育与处罚相结合、管理与服务相统一的原则，增强非机动车驾驶人安全出行、文明出行意识，保障非机动车通行、停放的合法权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_019cb12078a6_3 : Rule :=
  ⟨"本条适用范围与共同条件", "非机动车管理", "", "坚持综合治理、保障安全，遵循教育与处罚相结合、管理与服务相统一的原则，增强非机动车驾驶人安全出行、文明出行意识，保障非机动车通行、停放的合法权利", .duty⟩
theorem rule_019cb12078a6_3 (e : Evidence) :
    review check_019cb12078a6_3 e = outcome check_019cb12078a6_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_019cb12078a6_3.context = .yes ∧ e.party check_019cb12078a6_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_019cb12078a6_3.action = .yes ∧ qualification check_019cb12078a6_3 e = .yes :=
  review_iff check_019cb12078a6_3 e
example : tests check_019cb12078a6_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
