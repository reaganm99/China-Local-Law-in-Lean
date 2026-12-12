import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第九条（节选）　市、县人民政府文化广电和旅游主管部门应当对赫哲族鱼皮技艺项目采取下列保护措施：（一）采用文字、录音、录像等方式进行真实、完整记录、整理、保存；（二）征集、收集、保存、整理相关资料、实物等；（三）推荐、认定代表性传承人，鼓励、支持传承人开展带徒、授艺等活动，培养后继传承人；（四）为项目传承及相关活动提供必要的条件；（五）开展项目的研究、宣传、展示和交流活动；（六）其他科学有效的保护措施。
逐项履行核对
-/
def check_deaf38dfb11d_9 : Rule := ⟨.duty, "市、县人民政府文化广电和旅游主管部门应当对赫哲族鱼皮技艺项目采取下列保护措施：", ["采用文字、录音、录像等方式进行真实、完整记录、整理、保存", "征集、收集、保存、整理相关资料、实物等", "推荐、认定代表性传承人，鼓励、支持传承人开展带徒、授艺等活动，培养后继传承人", "为项目传承及相关活动提供必要的条件", "开展项目的研究、宣传、展示和交流活动", "其他科学有效的保护措施"]⟩
theorem rule_deaf38dfb11d_9 (e : Evidence) (k : Nat) (s : String) (h : check_deaf38dfb11d_9.items[k]? = some s) :
    (review check_deaf38dfb11d_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_deaf38dfb11d_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_deaf38dfb11d_9 e k s h, applicable check_deaf38dfb11d_9 e k s h⟩
example : probes check_deaf38dfb11d_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
