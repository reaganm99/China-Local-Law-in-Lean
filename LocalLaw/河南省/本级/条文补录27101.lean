import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第七条（节选）　村（居）民委员会、企业事业单位、社会组织应当依法做好反家庭暴力工作。
整句前提与履行义务
-/
def check_88c8522c2377_7 : Rule :=
  ⟨"村（居）民委员会、企业事业单位、社会组织", "村（居）民委员会、企业事业单位、社会组织", "依法", "做好反家庭暴力工作", .duty⟩
theorem rule_88c8522c2377_7 (e : Evidence) :
    review check_88c8522c2377_7 e = outcome check_88c8522c2377_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_88c8522c2377_7.context = .yes ∧ e.party check_88c8522c2377_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88c8522c2377_7.action = .yes ∧ qualification check_88c8522c2377_7 e = .yes :=
  review_iff check_88c8522c2377_7 e
example : tests check_88c8522c2377_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第十一条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全家庭暴力典型案例的收集、整理和发布机制，开展以案释法和警示教育工作。
整句前提与履行义务
-/
def check_88c8522c2377_11 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、司法行政部门", "人民法院、人民检察院、公安机关、司法行政部门", "", "建立健全家庭暴力典型案例的收集、整理和发布机制，开展以案释法和警示教育工作", .duty⟩
theorem rule_88c8522c2377_11 (e : Evidence) :
    review check_88c8522c2377_11 e = outcome check_88c8522c2377_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_88c8522c2377_11.context = .yes ∧ e.party check_88c8522c2377_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88c8522c2377_11.action = .yes ∧ qualification check_88c8522c2377_11 e = .yes :=
  review_iff check_88c8522c2377_11 e
example : tests check_88c8522c2377_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第十六条（节选）　县级以上人民政府公安、民政、司法行政、教育、卫生健康等部门，人民法院、人民检察院以及妇女联合会等单位应当根据各自职能，依法做好反家庭暴力信息数据的采集、统计、分析研判等工作，将家庭纠纷、家庭暴力排查处置等信息及时纳入社会治安综合治理信息系统，在确保数据安全、保护隐私的前提下，实现反家庭暴力信息资源共享。
整句前提与履行义务
-/
def check_88c8522c2377_16 : Rule :=
  ⟨"县级以上人民政府公安、民政、司法行政、教育、卫生健康等部门", "人民法院、人民检察院以及妇女联合会等单位", "", "根据各自职能，依法做好反家庭暴力信息数据的采集、统计、分析研判等工作，将家庭纠纷、家庭暴力排查处置等信息及时纳入社会治安综合治理信息系统，在确保数据安全、保护隐私的前提下，实现反家庭暴力信息资源共享", .duty⟩
theorem rule_88c8522c2377_16 (e : Evidence) :
    review check_88c8522c2377_16 e = outcome check_88c8522c2377_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_88c8522c2377_16.context = .yes ∧ e.party check_88c8522c2377_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88c8522c2377_16.action = .yes ∧ qualification check_88c8522c2377_16 e = .yes :=
  review_iff check_88c8522c2377_16 e
example : tests check_88c8522c2377_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第十七条（节选）　县级以上人民政府公安、民政、司法行政、教育、卫生健康等部门以及人民法院、人民检察院、人民团体、社会组织等单位应当对从事家庭暴力预防、处置、受害人救助等工作的人员开展业务培训。
整句前提与履行义务
-/
def check_88c8522c2377_17 : Rule :=
  ⟨"县级以上人民政府公安、民政、司法行政、教育、卫生健康等部门以及人民法院、人民检察院、人民团体、社会组织等单位", "县级以上人民政府公安、民政、司法行政、教育、卫生健康等部门以及人民法院、人民检察院、人民团体、社会组织等单位", "", "对从事家庭暴力预防、处置、受害人救助等工作的人员开展业务培训", .duty⟩
theorem rule_88c8522c2377_17 (e : Evidence) :
    review check_88c8522c2377_17 e = outcome check_88c8522c2377_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_88c8522c2377_17.context = .yes ∧ e.party check_88c8522c2377_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88c8522c2377_17.action = .yes ∧ qualification check_88c8522c2377_17 e = .yes :=
  review_iff check_88c8522c2377_17 e
example : tests check_88c8522c2377_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第二十三条（节选）　公安机关应当与人民法院、人民检察院、民政部门、妇女联合会等建立家庭暴力警情联动机制。
整句前提与履行义务
-/
def check_88c8522c2377_23 : Rule :=
  ⟨"公安机关", "公安机关", "", "与人民法院、人民检察院、民政部门、妇女联合会等建立家庭暴力警情联动机制", .duty⟩
theorem rule_88c8522c2377_23 (e : Evidence) :
    review check_88c8522c2377_23 e = outcome check_88c8522c2377_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_88c8522c2377_23.context = .yes ∧ e.party check_88c8522c2377_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88c8522c2377_23.action = .yes ∧ qualification check_88c8522c2377_23 e = .yes :=
  review_iff check_88c8522c2377_23 e
example : tests check_88c8522c2377_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第二十九条（节选）　从事畜禽养殖和屠宰的单位和个人应当采取有效措施，及时对畜禽粪污、尸体等废弃物进行收集、贮存、清运、无害化处理和资源化利用，防止污染环境。
整句前提与履行义务
-/
def check_044d9136fc0b_29 : Rule :=
  ⟨"从事畜禽养殖和屠宰的单位和个人", "从事畜禽养殖和屠宰的单位和个人", "", "采取有效措施，及时对畜禽粪污、尸体等废弃物进行收集、贮存、清运、无害化处理和资源化利用，防止污染环境", .duty⟩
theorem rule_044d9136fc0b_29 (e : Evidence) :
    review check_044d9136fc0b_29 e = outcome check_044d9136fc0b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_044d9136fc0b_29.context = .yes ∧ e.party check_044d9136fc0b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_044d9136fc0b_29.action = .yes ∧ qualification check_044d9136fc0b_29 e = .yes :=
  review_iff check_044d9136fc0b_29 e
example : tests check_044d9136fc0b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第三十二条（节选）　前款规定的优待措施，县级以上人民政府及有关部门应当保障。
整句前提与履行义务
-/
def check_0b11df94ac09_32 : Rule :=
  ⟨"前款规定的优待措施", "县级以上人民政府及有关部门", "", "保障", .duty⟩
theorem rule_0b11df94ac09_32 (e : Evidence) :
    review check_0b11df94ac09_32 e = outcome check_0b11df94ac09_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b11df94ac09_32.context = .yes ∧ e.party check_0b11df94ac09_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b11df94ac09_32.action = .yes ∧ qualification check_0b11df94ac09_32 e = .yes :=
  review_iff check_0b11df94ac09_32 e
example : tests check_0b11df94ac09_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
