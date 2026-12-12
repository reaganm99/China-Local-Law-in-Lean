import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第十四条（节选）　市、县（市、区）人民政府及其文化主管部门应当挖掘和利用地方孝文化资源优势，重点开展下列传承工作：（一）支持开展孝文化理论研究、阐释、应用，挖掘地方孝文化的独特价值和实践效用；（二）将孝文化纳入公共文化服务体系，与本地红色文化、清廉文化协同传承，推动孝文化进学校、进机关、进企业、进社区、进农村；（三）依托孝文化资源建立孝亲敬老实践基地、文明实践所（站）、青少年研学中心等；（四）在公共场所、交通设施和街区路景等区域，依法合理使用具有孝文化特色的元素和标志性符号。
逐项履行核对
-/
def check_14dd5fec70dc_14 : Rule := ⟨.duty, "市、县（市、区）人民政府及其文化主管部门应当挖掘和利用地方孝文化资源优势，重点开展下列传承工作：", ["支持开展孝文化理论研究、阐释、应用，挖掘地方孝文化的独特价值和实践效用", "将孝文化纳入公共文化服务体系，与本地红色文化、清廉文化协同传承，推动孝文化进学校、进机关、进企业、进社区、进农村", "依托孝文化资源建立孝亲敬老实践基地、文明实践所（站）、青少年研学中心等", "在公共场所、交通设施和街区路景等区域，依法合理使用具有孝文化特色的元素和标志性符号"]⟩
theorem rule_14dd5fec70dc_14 (e : Evidence) (k : Nat) (s : String) (h : check_14dd5fec70dc_14.items[k]? = some s) :
    (review check_14dd5fec70dc_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_14dd5fec70dc_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_14dd5fec70dc_14 e k s h, applicable check_14dd5fec70dc_14 e k s h⟩
example : probes check_14dd5fec70dc_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
