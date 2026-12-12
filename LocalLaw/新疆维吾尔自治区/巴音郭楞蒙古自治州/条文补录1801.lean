import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第五条（节选）　自治区水行政主管部门派出的流域管理机构（以下简称流域管理机构）、自治州水利、自然资源、住房和城乡建设、农业农村、林业和草原、畜牧兽医等主管部门，应当按照各自职责，协同生态环境主管部门对博斯腾湖水生态环境保护实施监督管理。
依明示要求办理
-/
def check_a6f8fc744702_5 : Rule := ⟨"自治区水行政主管部门派出的流域管理机构（以下简称流域管理机构）、自治州水利、自然资源、住房和城乡建设、农业农村、林业和草原、畜牧兽医等主管部门，", .instruction, "按照各自职责", "协同生态环境主管部门对博斯腾湖水生态环境保护实施监督管理"⟩
theorem rule_a6f8fc744702_5 (e : Evidence) :
    review check_a6f8fc744702_5 e = .missing ↔ gap check_a6f8fc744702_5 e :=
  gap_iff check_a6f8fc744702_5 e
example : tests check_a6f8fc744702_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
