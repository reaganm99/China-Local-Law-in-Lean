import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第二十一条（节选）　乡镇人民政府、街道办事处以及村民委员会应当指导建房户主与农村建筑工匠（建筑施工企业）签订合同，明确相关权利义务，约定施工质量安全责任和施工人员安全责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52d8074c8eb8_21 : Rule :=
  ⟨"乡镇人民政府、街道办事处以及村民委员会", "乡镇人民政府、街道办事处以及村民委员会", "", "指导建房户主与农村建筑工匠（建筑施工企业）签订合同，明确相关权利义务，约定施工质量安全责任和施工人员安全责任", .duty⟩
theorem rule_52d8074c8eb8_21 (e : Evidence) :
    review check_52d8074c8eb8_21 e = outcome check_52d8074c8eb8_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_52d8074c8eb8_21.context = .yes ∧ e.party check_52d8074c8eb8_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52d8074c8eb8_21.action = .yes ∧ qualification check_52d8074c8eb8_21 e = .yes :=
  review_iff check_52d8074c8eb8_21 e
example : tests check_52d8074c8eb8_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第五条（节选）　街道办事处、乡镇人民政府应当组织协调居（村）民委员会做好本辖区流浪犬的控制和处置，配合有关部门做好养犬管理工作，依法开展养犬纠纷调解工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72061826798d_5 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "街道办事处、乡镇人民政府", "", "组织协调居（村）民委员会做好本辖区流浪犬的控制和处置，配合有关部门做好养犬管理工作，依法开展养犬纠纷调解工作", .duty⟩
theorem rule_72061826798d_5 (e : Evidence) :
    review check_72061826798d_5 e = outcome check_72061826798d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_72061826798d_5.context = .yes ∧ e.party check_72061826798d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72061826798d_5.action = .yes ∧ qualification check_72061826798d_5 e = .yes :=
  review_iff check_72061826798d_5 e
example : tests check_72061826798d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第十九条（节选）　从事动物诊疗活动的机构，应当向所在地县级以上人民政府农业农村主管部门申请动物诊疗许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72061826798d_19 : Rule :=
  ⟨"从事动物诊疗活动的机构，", "本分句依上下文确定的适用主体", "", "向所在地县级以上人民政府农业农村主管部门申请动物诊疗许可证", .duty⟩
theorem rule_72061826798d_19 (e : Evidence) :
    review check_72061826798d_19 e = outcome check_72061826798d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_72061826798d_19.context = .yes ∧ e.party check_72061826798d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72061826798d_19.action = .yes ∧ qualification check_72061826798d_19 e = .yes :=
  review_iff check_72061826798d_19 e
example : tests check_72061826798d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第十一条（节选）　电动车充电遵守相关安全管理规定，不得乱拉电线给电动车充电；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2315485ce1c_11 : Rule :=
  ⟨"电动车充电遵守相关安全管理规定，", "本分句依上下文确定的适用主体", "", "乱拉电线给电动车充电", .ban⟩
theorem rule_d2315485ce1c_11 (e : Evidence) :
    review check_d2315485ce1c_11 e = outcome check_d2315485ce1c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2315485ce1c_11.context = .yes ∧ e.party check_d2315485ce1c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2315485ce1c_11.action = .yes ∧ qualification check_d2315485ce1c_11 e = .yes :=
  review_iff check_d2315485ce1c_11 e
example : tests check_d2315485ce1c_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
