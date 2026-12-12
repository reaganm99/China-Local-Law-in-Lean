import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第四条（节选）　市、区县人民政府对本行政区域内的集中式饮用水安全负责，履行下列保护和管理职责：（一）制定本辖区集中式饮用水水源地保护规划和具体措施，并组织实施；（二）保障财政经费投入，将保护管理经费纳入本级财政预算；（三）合理布局和调整集中式饮用水水源地及周边地区的产业结构；（四）因地制宜推进集中式供水，减少分散式供水；（五）建立市、县、乡、村四级河长制，分级组织领导本行政区域内的饮用水水源地保护工作；（六）加强执法能力建设，建立集中式饮用水水源保护区保护管理机构；（七）建立保护管理目标责任制和考核评价制度；（八）法律、法规规定的其他保护管理职责。
逐项分工核对
-/
def check_004236776583_4 : Rule := ⟨.responsibility, "市、区县人民政府对本行政区域内的集中式饮用水安全负责，履行下列保护和管理职责：", ["制定本辖区集中式饮用水水源地保护规划和具体措施，并组织实施", "保障财政经费投入，将保护管理经费纳入本级财政预算", "合理布局和调整集中式饮用水水源地及周边地区的产业结构", "因地制宜推进集中式供水，减少分散式供水", "建立市、县、乡、村四级河长制，分级组织领导本行政区域内的饮用水水源地保护工作", "加强执法能力建设，建立集中式饮用水水源保护区保护管理机构", "建立保护管理目标责任制和考核评价制度", "法律、法规规定的其他保护管理职责"]⟩
theorem rule_004236776583_4 (e : Evidence) (k : Nat) (s : String) (h : check_004236776583_4.items[k]? = some s) :
    (review check_004236776583_4 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_004236776583_4 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_004236776583_4 e k s h, applicable check_004236776583_4 e k s h⟩
example : probes check_004236776583_4 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement
