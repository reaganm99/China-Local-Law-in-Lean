import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第五条（节选）　市、县级人民政府发展和改革、生态环境、农业农村、城市管理行政执法、自然资源和规划、经济和信息化、水利等部门依照本条例和其他有关法律法规的规定，在各自的职责范围内，负责城乡污水处理相关工作。
按明文援引核对办理
-/
def check_fde7b61664bb_5 : Rule :=
  ⟨"市、县级人民政府发展和改革、生态环境、农业农村、城市管理行政执法、自然资源和规划、经济和信息化、水利等部门", "依照", "本条例和其他有关法律法规的规定", "在各自的职责范围内，负责城乡污水处理相关工作", .direct⟩
theorem rule_fde7b61664bb_5 (e : Evidence) :
    review check_fde7b61664bb_5 e = success check_fde7b61664bb_5.mode ↔
    e.scope check_fde7b61664bb_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fde7b61664bb_5.authority = .yes ∧ e.version check_fde7b61664bb_5.authority = .yes ∧
    route check_fde7b61664bb_5 e = .yes ∧ e.performed check_fde7b61664bb_5.act = .yes ∧
    e.conformity check_fde7b61664bb_5.authority check_fde7b61664bb_5.act = .yes :=
  success_iff check_fde7b61664bb_5 e
example : tests check_fde7b61664bb_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
