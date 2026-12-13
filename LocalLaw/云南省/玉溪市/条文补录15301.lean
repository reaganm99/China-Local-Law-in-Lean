import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第二十二条（节选）　养护责任人应当按照国家、省、市绿化养护技术标准和规范进行养护，并接受城镇绿化行政主管部门的监督、指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_841d63c6c2e1_22 : Rule :=
  ⟨"养护责任人", "养护责任人", "", "按照国家、省、市绿化养护技术标准和规范进行养护，并接受城镇绿化行政主管部门的监督、指导", .duty⟩
theorem rule_841d63c6c2e1_22 (e : Evidence) :
    review check_841d63c6c2e1_22 e = outcome check_841d63c6c2e1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_841d63c6c2e1_22.context = .yes ∧ e.party check_841d63c6c2e1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_841d63c6c2e1_22.action = .yes ∧ qualification check_841d63c6c2e1_22 e = .yes :=
  review_iff check_841d63c6c2e1_22 e
example : tests check_841d63c6c2e1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文节选
第三条（节选）　工业遗产的保护和利用，应当充分发挥工业遗产所有权人的主体作用，坚持政府引导、社会参与、保护优先、合理利用、动态传承、可持续发展的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b6de7b4ee791_3 : Rule :=
  ⟨"工业遗产的保护和利用，", "本分句依上下文确定的适用主体", "", "充分发挥工业遗产所有权人的主体作用，坚持政府引导、社会参与、保护优先、合理利用、动态传承、可持续发展的原则", .duty⟩
theorem rule_b6de7b4ee791_3 (e : Evidence) :
    review check_b6de7b4ee791_3 e = outcome check_b6de7b4ee791_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6de7b4ee791_3.context = .yes ∧ e.party check_b6de7b4ee791_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6de7b4ee791_3.action = .yes ∧ qualification check_b6de7b4ee791_3 e = .yes :=
  review_iff check_b6de7b4ee791_3 e
example : tests check_b6de7b4ee791_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强保护区以及周边城乡环境综合整治，完善城乡生活污水、生活垃圾处理设施，防止生活污水、生活垃圾污染饮用水水源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db6e3f0fe175_22 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "加强保护区以及周边城乡环境综合整治，完善城乡生活污水、生活垃圾处理设施，防止生活污水、生活垃圾污染饮用水水源", .duty⟩
theorem rule_db6e3f0fe175_22 (e : Evidence) :
    review check_db6e3f0fe175_22 e = outcome check_db6e3f0fe175_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_db6e3f0fe175_22.context = .yes ∧ e.party check_db6e3f0fe175_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db6e3f0fe175_22.action = .yes ∧ qualification check_db6e3f0fe175_22 e = .yes :=
  review_iff check_db6e3f0fe175_22 e
example : tests check_db6e3f0fe175_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第十九条（节选）　市人民政府文化和旅游、退役军人事务行政部门应当对市级革命遗址制定保护计划进行重点保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5db6512e4cd0_19 : Rule :=
  ⟨"市人民政府文化和旅游、退役军人事务行政部门", "市人民政府文化和旅游、退役军人事务行政部门", "", "对市级革命遗址制定保护计划进行重点保护", .duty⟩
theorem rule_5db6512e4cd0_19 (e : Evidence) :
    review check_5db6512e4cd0_19 e = outcome check_5db6512e4cd0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5db6512e4cd0_19.context = .yes ∧ e.party check_5db6512e4cd0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5db6512e4cd0_19.action = .yes ∧ qualification check_5db6512e4cd0_19 e = .yes :=
  review_iff check_5db6512e4cd0_19 e
example : tests check_5db6512e4cd0_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
