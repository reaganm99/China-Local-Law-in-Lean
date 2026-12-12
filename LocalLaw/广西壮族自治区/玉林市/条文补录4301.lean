import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第十四条（节选）　申报认定玉林市传统村落应当提交下列材料：（一）传统村落历史沿革、地方特色和历史文化价值的说明；（二）传统格局和历史风貌的现状说明；（三）文物古迹、历史建筑、民俗传统文化清单以及影像资料；（四）拟保护范围；（五）保护工作情况、保护目标和保护要求;（六）其他需要提交的材料。
逐项履行核对
-/
def check_654e8fc2e62e_14 : Rule := ⟨.duty, "申报认定玉林市传统村落应当提交下列材料：", ["传统村落历史沿革、地方特色和历史文化价值的说明", "传统格局和历史风貌的现状说明", "文物古迹、历史建筑、民俗传统文化清单以及影像资料", "拟保护范围", "保护工作情况、保护目标和保护要求", "其他需要提交的材料"]⟩
theorem rule_654e8fc2e62e_14 (e : Evidence) (k : Nat) (s : String) (h : check_654e8fc2e62e_14.items[k]? = some s) :
    (review check_654e8fc2e62e_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_654e8fc2e62e_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_654e8fc2e62e_14 e k s h, applicable check_654e8fc2e62e_14 e k s h⟩
example : probes check_654e8fc2e62e_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第十五条（节选）　市容和环境卫生责任区的责任人应当履行下列义务：（一）按照规定配备市容和环境卫生设施，并保持完好；（二）保持责任区内整洁；（三）责任人对责任区内违反市容和环境卫生管理规定的行为，应当劝说、制止，劝说、制止无效的，应当及时报告城市市容和环境卫生行政主管部门以及有关职能部门依法处理;（四）法律法规、规章规定的其他市容环境卫生工作。
逐项履行核对
-/
def check_cd9587d1fa35_15 : Rule := ⟨.duty, "市容和环境卫生责任区的责任人应当履行下列义务：", ["按照规定配备市容和环境卫生设施，并保持完好", "保持责任区内整洁", "责任人对责任区内违反市容和环境卫生管理规定的行为，应当劝说、制止，劝说、制止无效的，应当及时报告城市市容和环境卫生行政主管部门以及有关职能部门依法处理", "法律法规、规章规定的其他市容环境卫生工作"]⟩
theorem rule_cd9587d1fa35_15 (e : Evidence) (k : Nat) (s : String) (h : check_cd9587d1fa35_15.items[k]? = some s) :
    (review check_cd9587d1fa35_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cd9587d1fa35_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_cd9587d1fa35_15 e k s h, applicable check_cd9587d1fa35_15 e k s h⟩
example : probes check_cd9587d1fa35_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
