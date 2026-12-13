import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第九条（节选）　法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：（一）法律咨询、代拟法律文书；（二）刑事辩护与代理；（三）民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理；（四）值班律师法律帮助；（五）劳动争议调解与仲裁代理；（六）行政复议代理；（七）办理公证证明、司法鉴定；（八）法律、法规、规章规定的其他形式。
逐项权限核对
-/
def check_35eb53f3edd1_9 : Rule := ⟨.option, "法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：", ["法律咨询、代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理", "值班律师法律帮助", "劳动争议调解与仲裁代理", "行政复议代理", "办理公证证明、司法鉴定", "法律、法规、规章规定的其他形式"]⟩
theorem rule_35eb53f3edd1_9 (e : Evidence) (k : Nat) (s : String) (h : check_35eb53f3edd1_9.items[k]? = some s) :
    (review check_35eb53f3edd1_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_35eb53f3edd1_9 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_35eb53f3edd1_9 e k s h, applicable check_35eb53f3edd1_9 e k s h⟩
example : probes check_35eb53f3edd1_9 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
