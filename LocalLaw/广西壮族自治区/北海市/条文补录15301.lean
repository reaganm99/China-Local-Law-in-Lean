import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第四条（节选）　合浦汉墓群保护工作，应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循政府主导、社会共同参与的原则，确保合浦汉墓群及其历史风貌和自然环境的真实性、完整性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8db319d20e08_4 : Rule :=
  ⟨"合浦汉墓群保护工作，", "本分句依上下文确定的适用主体", "", "贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循政府主导、社会共同参与的原则，确保合浦汉墓群及其历史风貌和自然环境的真实性、完整性", .duty⟩
theorem rule_8db319d20e08_4 (e : Evidence) :
    review check_8db319d20e08_4 e = outcome check_8db319d20e08_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_8db319d20e08_4.context = .yes ∧ e.party check_8db319d20e08_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8db319d20e08_4.action = .yes ∧ qualification check_8db319d20e08_4 e = .yes :=
  review_iff check_8db319d20e08_4 e
example : tests check_8db319d20e08_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第二十七条（节选）　管护人对其管护的公共绿地、风景林地、防护绿地、行道树及干道绿化带，应当保持树木花草繁茂、绿化设施完好，对受损、裸露的区域要及时补植补种。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a2c3b94b74e_27 : Rule :=
  ⟨"管护人对其管护的公共绿地、风景林地、防护绿地、行道树及干道绿化带，", "本分句依上下文确定的适用主体", "", "保持树木花草繁茂、绿化设施完好，对受损、裸露的区域要及时补植补种", .duty⟩
theorem rule_1a2c3b94b74e_27 (e : Evidence) :
    review check_1a2c3b94b74e_27 e = outcome check_1a2c3b94b74e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a2c3b94b74e_27.context = .yes ∧ e.party check_1a2c3b94b74e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a2c3b94b74e_27.action = .yes ∧ qualification check_1a2c3b94b74e_27 e = .yes :=
  review_iff check_1a2c3b94b74e_27 e
example : tests check_1a2c3b94b74e_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第十七条（节选）　市、区城市绿化行政主管部门应当对管理养护责任人履行管理养护责任情况进行监督，并给予技术指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5beb8b9688e2_17 : Rule :=
  ⟨"市、区城市绿化行政主管部门", "市、区城市绿化行政主管部门", "", "对管理养护责任人履行管理养护责任情况进行监督，并给予技术指导", .duty⟩
theorem rule_5beb8b9688e2_17 (e : Evidence) :
    review check_5beb8b9688e2_17 e = outcome check_5beb8b9688e2_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5beb8b9688e2_17.context = .yes ∧ e.party check_5beb8b9688e2_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5beb8b9688e2_17.action = .yes ∧ qualification check_5beb8b9688e2_17 e = .yes :=
  review_iff check_5beb8b9688e2_17 e
example : tests check_5beb8b9688e2_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第十六条（节选）　民宿经营者对经营活动中知悉的消费者个人信息，应当依法予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81b656b923e3_16 : Rule :=
  ⟨"民宿经营者对经营活动中知悉的消费者个人信息，", "本分句依上下文确定的适用主体", "依法", "予以保密", .duty⟩
theorem rule_81b656b923e3_16 (e : Evidence) :
    review check_81b656b923e3_16 e = outcome check_81b656b923e3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_81b656b923e3_16.context = .yes ∧ e.party check_81b656b923e3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81b656b923e3_16.action = .yes ∧ qualification check_81b656b923e3_16 e = .yes :=
  review_iff check_81b656b923e3_16 e
example : tests check_81b656b923e3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第四条（节选）　海丝史迹的保护工作，应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循政府主导、社会共同参与的原则，确保海丝史迹的真实性、完整性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cdb6d0aa831b_4 : Rule :=
  ⟨"海丝史迹的保护工作，", "本分句依上下文确定的适用主体", "", "贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循政府主导、社会共同参与的原则，确保海丝史迹的真实性、完整性", .duty⟩
theorem rule_cdb6d0aa831b_4 (e : Evidence) :
    review check_cdb6d0aa831b_4 e = outcome check_cdb6d0aa831b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_cdb6d0aa831b_4.context = .yes ∧ e.party check_cdb6d0aa831b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cdb6d0aa831b_4.action = .yes ∧ qualification check_cdb6d0aa831b_4 e = .yes :=
  review_iff check_cdb6d0aa831b_4 e
example : tests check_cdb6d0aa831b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第三十六条（节选）　涠洲岛保护管理机构应当加快新能源汽车基础设施规划和建设，鼓励淘汰现有燃油机动车。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3bf2095b7ad_36 : Rule :=
  ⟨"涠洲岛保护管理机构", "涠洲岛保护管理机构", "", "加快新能源汽车基础设施规划和建设，鼓励淘汰现有燃油机动车", .duty⟩
theorem rule_f3bf2095b7ad_36 (e : Evidence) :
    review check_f3bf2095b7ad_36 e = outcome check_f3bf2095b7ad_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3bf2095b7ad_36.context = .yes ∧ e.party check_f3bf2095b7ad_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3bf2095b7ad_36.action = .yes ∧ qualification check_f3bf2095b7ad_36 e = .yes :=
  review_iff check_f3bf2095b7ad_36 e
example : tests check_f3bf2095b7ad_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第八条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_321b9ca12ad7_8 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_321b9ca12ad7_8 (e : Evidence) :
    review check_321b9ca12ad7_8 e = outcome check_321b9ca12ad7_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_321b9ca12ad7_8.context = .yes ∧ e.party check_321b9ca12ad7_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_321b9ca12ad7_8.action = .yes ∧ qualification check_321b9ca12ad7_8 e = .yes :=
  review_iff check_321b9ca12ad7_8 e
example : tests check_321b9ca12ad7_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
