import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第十条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关的设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6debdb6cee23_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关的设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_6debdb6cee23_10 (e : Evidence) :
    review check_6debdb6cee23_10 e = outcome check_6debdb6cee23_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6debdb6cee23_10.context = .yes ∧ e.party check_6debdb6cee23_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6debdb6cee23_10.action = .yes ∧ qualification check_6debdb6cee23_10 e = .yes :=
  review_iff check_6debdb6cee23_10 e
example : tests check_6debdb6cee23_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第二十三条（节选）　市、县级人民政府农业农村主管部门应当调查监测本行政区域内农业投入品废弃物种类、分布和产生量等情况，指导建立农业投入品废弃物回收及处理体系，合理布设农业投入品废弃物回收站（点），并明确管理责任人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4f1c5c264b9_23 : Rule :=
  ⟨"市、县级人民政府农业农村主管部门", "市、县级人民政府农业农村主管部门", "", "调查监测本行政区域内农业投入品废弃物种类、分布和产生量等情况，指导建立农业投入品废弃物回收及处理体系，合理布设农业投入品废弃物回收站（点），并明确管理责任人", .duty⟩
theorem rule_b4f1c5c264b9_23 (e : Evidence) :
    review check_b4f1c5c264b9_23 e = outcome check_b4f1c5c264b9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4f1c5c264b9_23.context = .yes ∧ e.party check_b4f1c5c264b9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4f1c5c264b9_23.action = .yes ∧ qualification check_b4f1c5c264b9_23 e = .yes :=
  review_iff check_b4f1c5c264b9_23 e
example : tests check_b4f1c5c264b9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第十条（节选）　维修经营者承接电动自行车维修业务，应当按照产品合格证、强制性产品认证证书等载明的技术参数、安全要求等进行车辆维修和配件更换。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9c7c73fd3ca0_10 : Rule :=
  ⟨"维修经营者承接电动自行车维修业务，", "本分句依上下文确定的适用主体", "", "按照产品合格证、强制性产品认证证书等载明的技术参数、安全要求等进行车辆维修和配件更换", .duty⟩
theorem rule_9c7c73fd3ca0_10 (e : Evidence) :
    review check_9c7c73fd3ca0_10 e = outcome check_9c7c73fd3ca0_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7c73fd3ca0_10.context = .yes ∧ e.party check_9c7c73fd3ca0_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7c73fd3ca0_10.action = .yes ∧ qualification check_9c7c73fd3ca0_10 e = .yes :=
  review_iff check_9c7c73fd3ca0_10 e
example : tests check_9c7c73fd3ca0_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
