import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第二十五条（节选）　传统村落所在地乡（镇）人民政府、街道办事处、村民委员会应当依法履行消防安全职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb7ff3bd2059_25 : Rule :=
  ⟨"传统村落所在地乡（镇）人民政府、街道办事处、村民委员会", "传统村落所在地乡（镇）人民政府、街道办事处、村民委员会", "依法", "履行消防安全职责", .duty⟩
theorem rule_eb7ff3bd2059_25 (e : Evidence) :
    review check_eb7ff3bd2059_25 e = outcome check_eb7ff3bd2059_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb7ff3bd2059_25.context = .yes ∧ e.party check_eb7ff3bd2059_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb7ff3bd2059_25.action = .yes ∧ qualification check_eb7ff3bd2059_25 e = .yes :=
  review_iff check_eb7ff3bd2059_25 e
example : tests check_eb7ff3bd2059_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第六条（节选）　发展和改革、教育、财政、自然资源和规划、住房和城乡建设等部门应当在各自职责范围内做好养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de02767fde9a_6 : Rule :=
  ⟨"发展和改革、教育、财政、自然资源和规划、住房和城乡建设等部门", "发展和改革、教育、财政、自然资源和规划、住房和城乡建设等部门", "", "在各自职责范围内做好养犬管理工作", .duty⟩
theorem rule_de02767fde9a_6 (e : Evidence) :
    review check_de02767fde9a_6 e = outcome check_de02767fde9a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_de02767fde9a_6.context = .yes ∧ e.party check_de02767fde9a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de02767fde9a_6.action = .yes ∧ qualification check_de02767fde9a_6 e = .yes :=
  review_iff check_de02767fde9a_6 e
example : tests check_de02767fde9a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第二十九条（节选）　犬只伤害他人的，养犬人应当立即将伤者送至医疗机构诊治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de02767fde9a_29 : Rule :=
  ⟨"犬只伤害他人的，养犬人", "本分句依上下文确定的适用主体", "立即", "将伤者送至医疗机构诊治", .duty⟩
theorem rule_de02767fde9a_29 (e : Evidence) :
    review check_de02767fde9a_29 e = outcome check_de02767fde9a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_de02767fde9a_29.context = .yes ∧ e.party check_de02767fde9a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de02767fde9a_29.action = .yes ∧ qualification check_de02767fde9a_29 e = .yes :=
  review_iff check_de02767fde9a_29 e
example : tests check_de02767fde9a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第十六条（节选）　城市轨道交通建设单位在建设期间应当对城市轨道交通沿线建（构）筑物、管线、行道树以及其他相关设施进行调查、记录和动态监测，落实安全生产、环境保护措施，避免或者减少施工对社会公众出行和生活的影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b709531ec42e_16 : Rule :=
  ⟨"城市轨道交通建设单位在建设期间", "本分句依上下文确定的适用主体", "", "对城市轨道交通沿线建（构）筑物、管线、行道树以及其他相关设施进行调查、记录和动态监测，落实安全生产、环境保护措施，避免或者减少施工对社会公众出行和生活的影响", .duty⟩
theorem rule_b709531ec42e_16 (e : Evidence) :
    review check_b709531ec42e_16 e = outcome check_b709531ec42e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b709531ec42e_16.context = .yes ∧ e.party check_b709531ec42e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b709531ec42e_16.action = .yes ∧ qualification check_b709531ec42e_16 e = .yes :=
  review_iff check_b709531ec42e_16 e
example : tests check_b709531ec42e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第二十一条（节选）　在城市轨道交通线路特别保护区内，除必需的道路、市政、园林、气象、环卫、人防、水利、电力等基础设施工程和城市轨道交通必要的配套设施工程、特别保护区划定前已经取得规划许可的建设工程以及其他依法取得规划许可的建设项目外，不得进行与城市轨道交通工程无关的建设活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b709531ec42e_21 : Rule :=
  ⟨"在城市轨道交通线路特别保护区内，除必需的道路、市政、园林、气象、环卫、人防、水利、电力等基础设施工程和城市轨道交通必要的配套设施工程、特别保护区划定前已经取得规划许可的建设工程以及其他依法取得规划许可的建设项目外，", "本分句依上下文确定的适用主体", "", "进行与城市轨道交通工程无关的建设活动", .ban⟩
theorem rule_b709531ec42e_21 (e : Evidence) :
    review check_b709531ec42e_21 e = outcome check_b709531ec42e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b709531ec42e_21.context = .yes ∧ e.party check_b709531ec42e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b709531ec42e_21.action = .yes ∧ qualification check_b709531ec42e_21 e = .yes :=
  review_iff check_b709531ec42e_21 e
example : tests check_b709531ec42e_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第二十一条（节选）　对浙东唐诗之路文化资源负有安全管理职责的单位和个人，应当建立并实施动态监测和日常巡查机制，及时发现和消除安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac19a48ff19b_21 : Rule :=
  ⟨"对浙东唐诗之路文化资源负有安全管理职责的单位和个人，", "本分句依上下文确定的适用主体", "", "建立并实施动态监测和日常巡查机制，及时发现和消除安全隐患", .duty⟩
theorem rule_ac19a48ff19b_21 (e : Evidence) :
    review check_ac19a48ff19b_21 e = outcome check_ac19a48ff19b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac19a48ff19b_21.context = .yes ∧ e.party check_ac19a48ff19b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac19a48ff19b_21.action = .yes ∧ qualification check_ac19a48ff19b_21 e = .yes :=
  review_iff check_ac19a48ff19b_21 e
example : tests check_ac19a48ff19b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
