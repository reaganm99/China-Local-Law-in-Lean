import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第七条（节选）　专家委员会的组织形式和工作规程由市、县两级文化主管部门会同相关主管部门拟定，报本级人民政府批准后公布实施，
报批后两项程序核对
-/
def check_c731c0733e39_7 : Rule := ⟨"专家委员会的组织形式和工作规程由市、县两级文化主管部门会同相关主管部门拟定，", "报", "本级人民政府", .approval, .publish, some .implement⟩
theorem rule_c731c0733e39_7 (e : Evidence) : review check_c731c0733e39_7 e = .met ↔ inOrder check_c731c0733e39_7 e :=
  ordered_iff check_c731c0733e39_7 e
example : tests check_c731c0733e39_7 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第八条（节选）　市发展和改革主管部门应当会同市自然资源、生态环境、水行政等主管部门以及有关的县（区）人民政府，根据国家、本省有关规定和汀江流域水生态环境保护规划，编制汀江流域产业发展规划，明确鼓励、限制、禁止发展的产业目录，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_e2176cbef33e_8 : Rule := ⟨"市发展和改革主管部门应当会同市自然资源、生态环境、水行政等主管部门以及有关的县（区）人民政府，根据国家、本省有关规定和汀江流域水生态环境保护规划，编制汀江流域产业发展规划，明确鼓励、限制、禁止发展的产业目录，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_e2176cbef33e_8 (e : Evidence) : review check_e2176cbef33e_8 e = .met ↔ inOrder check_e2176cbef33e_8 e :=
  ordered_iff check_e2176cbef33e_8 e
example : tests check_e2176cbef33e_8 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
