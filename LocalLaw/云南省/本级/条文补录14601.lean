import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第三十四条（节选）　自然资源、住房城乡建设、农业农村、税务、金融监管等有关部门应当深化不动产统一登记制度改革，加强部门协作与信息共享，实行不动产登记、交易和缴税一窗受理、并行办理，压缩办理时间，降低办理成本，并在国家规定的不动产登记时限内，确定并公开具体办理时间。
适用语境与履行义务
-/
def check_dbcf27b4b922_34 : Rule :=
  ⟨"自然资源、住房城乡建设、农业农村、税务、金融监管等有关部门", "自然资源、住房城乡建设、农业农村、税务、金融监管等有关部门", "", "深化不动产统一登记制度改革，加强部门协作与信息共享，实行不动产登记、交易和缴税一窗受理、并行办理，压缩办理时间，降低办理成本，并在国家规定的不动产登记时限内，确定并公开具体办理时间", .duty⟩
theorem rule_dbcf27b4b922_34 (e : Evidence) :
    review check_dbcf27b4b922_34 e = outcome check_dbcf27b4b922_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbcf27b4b922_34.context = .yes ∧ e.party check_dbcf27b4b922_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbcf27b4b922_34.action = .yes ∧ qualification check_dbcf27b4b922_34 e = .yes :=
  review_iff check_dbcf27b4b922_34 e
example : tests check_dbcf27b4b922_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第七条（节选）　省、州（市）人民政府应当在全国土壤污染状况普查的基础上，根据本行政区域实际情况和土壤污染防治工作的需要，组织开展土壤污染状况详查，查明土壤污染区域、地块分布、面积、主要污染物和对环境、公众健康以及农产品质量的影响等。
适用语境与履行义务
-/
def check_ab2f3d2a2ddd_7 : Rule :=
  ⟨"省、州（市）人民政府", "省、州（市）人民政府", "", "在全国土壤污染状况普查的基础上，根据本行政区域实际情况和土壤污染防治工作的需要，组织开展土壤污染状况详查，查明土壤污染区域、地块分布、面积、主要污染物和对环境、公众健康以及农产品质量的影响等", .duty⟩
theorem rule_ab2f3d2a2ddd_7 (e : Evidence) :
    review check_ab2f3d2a2ddd_7 e = outcome check_ab2f3d2a2ddd_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2f3d2a2ddd_7.context = .yes ∧ e.party check_ab2f3d2a2ddd_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2f3d2a2ddd_7.action = .yes ∧ qualification check_ab2f3d2a2ddd_7 e = .yes :=
  review_iff check_ab2f3d2a2ddd_7 e
example : tests check_ab2f3d2a2ddd_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第三十四条（节选）　其他任何单位和个人不得在城市道路上设置或者撤除停车泊位，或者在停车泊位上设置停车障碍。
适用语境与禁止行为
-/
def check_3448b42a8954_34 : Rule :=
  ⟨"其他任何单位和个人", "其他任何单位和个人", "", "在城市道路上设置或者撤除停车泊位，或者在停车泊位上设置停车障碍", .ban⟩
theorem rule_3448b42a8954_34 (e : Evidence) :
    review check_3448b42a8954_34 e = outcome check_3448b42a8954_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_34.context = .yes ∧ e.party check_3448b42a8954_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_34.action = .yes ∧ qualification check_3448b42a8954_34 e = .yes :=
  review_iff check_3448b42a8954_34 e
example : tests check_3448b42a8954_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
