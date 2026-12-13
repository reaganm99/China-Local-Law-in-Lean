import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第十条（节选）　在养殖区和限制养殖区内应当依法持证从事海水养殖活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a22f20a4fa58_10 : Rule :=
  ⟨"在养殖区和限制养殖区内", "本分句依上下文确定的适用主体", "依法", "持证从事海水养殖活动", .duty⟩
theorem rule_a22f20a4fa58_10 (e : Evidence) :
    review check_a22f20a4fa58_10 e = outcome check_a22f20a4fa58_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a22f20a4fa58_10.context = .yes ∧ e.party check_a22f20a4fa58_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a22f20a4fa58_10.action = .yes ∧ qualification check_a22f20a4fa58_10 e = .yes :=
  review_iff check_a22f20a4fa58_10 e
example : tests check_a22f20a4fa58_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第二十三条（节选）　有关县（市、区）人民政府应当推进畜禽粪污资源化利用及病死畜禽无害化处理，实施化肥农药减量化行动，减少农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a22f20a4fa58_23 : Rule :=
  ⟨"有关县（市、区）人民政府", "有关县（市、区）人民政府", "", "推进畜禽粪污资源化利用及病死畜禽无害化处理，实施化肥农药减量化行动，减少农业面源污染", .duty⟩
theorem rule_a22f20a4fa58_23 (e : Evidence) :
    review check_a22f20a4fa58_23 e = outcome check_a22f20a4fa58_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a22f20a4fa58_23.context = .yes ∧ e.party check_a22f20a4fa58_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a22f20a4fa58_23.action = .yes ∧ qualification check_a22f20a4fa58_23 e = .yes :=
  review_iff check_a22f20a4fa58_23 e
example : tests check_a22f20a4fa58_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关的设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域内或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be098a8d2e5b_49 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关的设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域内或者有关区域内实施", .choice⟩
theorem rule_be098a8d2e5b_49 (e : Evidence) :
    review check_be098a8d2e5b_49 e = outcome check_be098a8d2e5b_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_be098a8d2e5b_49.context = .yes ∧ e.party check_be098a8d2e5b_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be098a8d2e5b_49.action = .yes ∧ qualification check_be098a8d2e5b_49 e = .yes :=
  review_iff check_be098a8d2e5b_49 e
example : tests check_be098a8d2e5b_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第三十六条（节选）　擅自施划、撤销路内停车泊位或者在路内停车泊位设置影响车辆停放障碍物，属于《中华人民共和国行政强制法》第五十二条规定情形的，公安机关可以决定实施代履行，立即清除或者拆除。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9fa9361329b2_36 : Rule :=
  ⟨"擅自施划、撤销路内停车泊位或者在路内停车泊位设置影响车辆停放障碍物，属于《中华人民共和国行政强制法》第五十二条规定情形的", "公安机关", "", "决定实施代履行，立即清除或者拆除", .choice⟩
theorem rule_9fa9361329b2_36 (e : Evidence) :
    review check_9fa9361329b2_36 e = outcome check_9fa9361329b2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa9361329b2_36.context = .yes ∧ e.party check_9fa9361329b2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa9361329b2_36.action = .yes ∧ qualification check_9fa9361329b2_36 e = .yes :=
  review_iff check_9fa9361329b2_36 e
example : tests check_9fa9361329b2_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第十三条（节选）　县（市、区）文化和旅游、民政、退役军人事务主管部门应当与所管辖的红色文化遗存的保护责任人签订遗存保护协议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ba834c66766_13 : Rule :=
  ⟨"县（市、区）文化和旅游、民政、退役军人事务主管部门", "县（市、区）文化和旅游、民政、退役军人事务主管部门", "", "与所管辖的红色文化遗存的保护责任人签订遗存保护协议", .duty⟩
theorem rule_1ba834c66766_13 (e : Evidence) :
    review check_1ba834c66766_13 e = outcome check_1ba834c66766_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ba834c66766_13.context = .yes ∧ e.party check_1ba834c66766_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ba834c66766_13.action = .yes ∧ qualification check_1ba834c66766_13 e = .yes :=
  review_iff check_1ba834c66766_13 e
example : tests check_1ba834c66766_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
