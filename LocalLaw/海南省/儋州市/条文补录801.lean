import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第十一条（节选）　自然资源、财政、生态环境主管部门应当按各自职责，对矿山地质环境治理恢复基金计提、使用情况进行监督检查。
职责分工事项
-/
def check_8287cffa24ff_11 : Rule := ⟨.allocated, "自然资源、财政、生态环境主管部门", "对矿山地质环境治理恢复基金计提、使用情况进行监督检查"⟩
theorem rule_8287cffa24ff_11 (x : Record) :
    assess check_8287cffa24ff_11 x = .missing ↔
      x.inScope check_8287cffa24ff_11.office check_8287cffa24ff_11.matter = .yes ∧
      allocation check_8287cffa24ff_11 x = .yes ∧ x.performed check_8287cffa24ff_11.office check_8287cffa24ff_11.matter = .no :=
  missing_iff _ _
example : tests check_8287cffa24ff_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
