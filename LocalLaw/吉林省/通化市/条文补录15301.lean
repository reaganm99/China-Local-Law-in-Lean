import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第五十三条（节选）　业主、物业使用人对侵害自身合法权益的行为，可以依法向人民法院提起诉讼。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60b93c32470a_53 : Rule :=
  ⟨"业主、物业使用人对侵害自身合法权益的行为，", "本分句依上下文确定的适用主体", "依法", "向人民法院提起诉讼", .choice⟩
theorem rule_60b93c32470a_53 (e : Evidence) :
    review check_60b93c32470a_53 e = outcome check_60b93c32470a_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_60b93c32470a_53.context = .yes ∧ e.party check_60b93c32470a_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60b93c32470a_53.action = .yes ∧ qualification check_60b93c32470a_53 e = .yes :=
  review_iff check_60b93c32470a_53 e
example : tests check_60b93c32470a_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第四条（节选）　乡（镇）人民政府和街道办事处应当配合有关行政管理部门做好养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d1a1f976935f_4 : Rule :=
  ⟨"乡（镇）人民政府和街道办事处", "乡（镇）人民政府和街道办事处", "", "配合有关行政管理部门做好养犬管理工作", .duty⟩
theorem rule_d1a1f976935f_4 (e : Evidence) :
    review check_d1a1f976935f_4 e = outcome check_d1a1f976935f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a1f976935f_4.context = .yes ∧ e.party check_d1a1f976935f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a1f976935f_4.action = .yes ∧ qualification check_d1a1f976935f_4 e = .yes :=
  review_iff check_d1a1f976935f_4 e
example : tests check_d1a1f976935f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第二十一条（节选）　从事犬只诊疗活动的机构，应当取得动物诊疗许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d1a1f976935f_21 : Rule :=
  ⟨"从事犬只诊疗活动的机构，", "本分句依上下文确定的适用主体", "", "取得动物诊疗许可证", .duty⟩
theorem rule_d1a1f976935f_21 (e : Evidence) :
    review check_d1a1f976935f_21 e = outcome check_d1a1f976935f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a1f976935f_21.context = .yes ∧ e.party check_d1a1f976935f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a1f976935f_21.action = .yes ∧ qualification check_d1a1f976935f_21 e = .yes :=
  review_iff check_d1a1f976935f_21 e
example : tests check_d1a1f976935f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第二十三条（节选）　市、县两级人民政府应当设立犬只留检场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d1a1f976935f_23 : Rule :=
  ⟨"市、县两级人民政府", "市、县两级人民政府", "", "设立犬只留检场所", .duty⟩
theorem rule_d1a1f976935f_23 (e : Evidence) :
    review check_d1a1f976935f_23 e = outcome check_d1a1f976935f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a1f976935f_23.context = .yes ∧ e.party check_d1a1f976935f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a1f976935f_23.action = .yes ∧ qualification check_d1a1f976935f_23 e = .yes :=
  review_iff check_d1a1f976935f_23 e
example : tests check_d1a1f976935f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第三条（节选）　社区治理应当坚持党的领导，固本强基；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c18786bd49a_3 : Rule :=
  ⟨"社区治理", "社区治理", "", "坚持党的领导，固本强基", .duty⟩
theorem rule_4c18786bd49a_3 (e : Evidence) :
    review check_4c18786bd49a_3 e = outcome check_4c18786bd49a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c18786bd49a_3.context = .yes ∧ e.party check_4c18786bd49a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c18786bd49a_3.action = .yes ∧ qualification check_4c18786bd49a_3 e = .yes :=
  review_iff check_4c18786bd49a_3 e
example : tests check_4c18786bd49a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
