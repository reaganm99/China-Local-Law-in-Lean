import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第六条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e926db5f3d_6 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_50e926db5f3d_6 (e : Evidence) :
    review check_50e926db5f3d_6 e = outcome check_50e926db5f3d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e926db5f3d_6.context = .yes ∧ e.party check_50e926db5f3d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e926db5f3d_6.action = .yes ∧ qualification check_50e926db5f3d_6 e = .yes :=
  review_iff check_50e926db5f3d_6 e
example : tests check_50e926db5f3d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第十三条（节选）　城市供排水、燃气、电力、通信、广电、公安、房地产（物业）等行业主管部门应当坚持“谁所有、谁主管、谁负责”的原则，按照国家相关技术标准规范，承担窨井盖、线缆等设施设备的巡查、维修、养护和管理责任，并接受市容和环境卫生主管部门及行业主管部门的监督指导；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6fdfacb15a4_13 : Rule :=
  ⟨"城市供排水、燃气、电力、通信、广电、公安、房地产（物业）等行业主管部门", "城市供排水、燃气、电力、通信、广电、公安、房地产（物业）等行业主管部门", "", "坚持“谁所有、谁主管、谁负责”的原则，按照国家相关技术标准规范，承担窨井盖、线缆等设施设备的巡查、维修、养护和管理责任，并接受市容和环境卫生主管部门及行业主管部门的监督指导", .duty⟩
theorem rule_c6fdfacb15a4_13 (e : Evidence) :
    review check_c6fdfacb15a4_13 e = outcome check_c6fdfacb15a4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6fdfacb15a4_13.context = .yes ∧ e.party check_c6fdfacb15a4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6fdfacb15a4_13.action = .yes ∧ qualification check_c6fdfacb15a4_13 e = .yes :=
  review_iff check_c6fdfacb15a4_13 e
example : tests check_c6fdfacb15a4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第四条（节选）　红色文化资源保护利用，应当坚持全面保护、整体保护，统筹推进抢救性与预防性保护、红色文化资源本体与周边环境保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_baf2b0814e43_4 : Rule :=
  ⟨"红色文化资源保护利用，", "本分句依上下文确定的适用主体", "", "坚持全面保护、整体保护，统筹推进抢救性与预防性保护、红色文化资源本体与周边环境保护", .duty⟩
theorem rule_baf2b0814e43_4 (e : Evidence) :
    review check_baf2b0814e43_4 e = outcome check_baf2b0814e43_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_baf2b0814e43_4.context = .yes ∧ e.party check_baf2b0814e43_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_baf2b0814e43_4.action = .yes ∧ qualification check_baf2b0814e43_4 e = .yes :=
  review_iff check_baf2b0814e43_4 e
example : tests check_baf2b0814e43_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
