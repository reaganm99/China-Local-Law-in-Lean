import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第三条（节选）　城市内河管理实行名录制度，具体名录由市住房和城乡建设主管部门会同市水行政主管部门在本条例施行后一年内负责组织编制，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_af721c0a1854_3 : Rule := ⟨"城市内河管理实行名录制度，具体名录由市住房和城乡建设主管部门会同市水行政主管部门在本条例施行后一年内负责组织编制，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_af721c0a1854_3 (e : Evidence) : review check_af721c0a1854_3 e = .met ↔ inOrder check_af721c0a1854_3 e :=
  ordered_iff check_af721c0a1854_3 e
example : tests check_af721c0a1854_3 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第八条（节选）　市发展和改革主管部门应当会同市自然资源、生态环境、水行政等主管部门，根据国家、本省有关规定和流域系统治理规划，编制流域产业发展规划，明确鼓励、限制、禁止发展的产业目录，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_e0ba4add2a02_8 : Rule := ⟨"市发展和改革主管部门应当会同市自然资源、生态环境、水行政等主管部门，根据国家、本省有关规定和流域系统治理规划，编制流域产业发展规划，明确鼓励、限制、禁止发展的产业目录，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_e0ba4add2a02_8 (e : Evidence) : review check_e0ba4add2a02_8 e = .met ↔ inOrder check_e0ba4add2a02_8 e :=
  ordered_iff check_e0ba4add2a02_8 e
example : tests check_e0ba4add2a02_8 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
