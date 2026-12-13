import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第三十条（节选）　开展细胞和基因相关研究的单位，未设立伦理审查委员会或者伦理审查委员会无法胜任审查需要的，相关单位可以书面形式委托有能力的机构伦理审查委员会或者区域伦理审查委员会开展伦理审查。
伦理审查委托的法定分支
-/
-- 伦理审查委托的法定分支。仅限本条相关研究单位，接受方分别指有能力的机构伦理审查委员会或区域伦理审查委员会。
def delegateEthics_872ae7fb70a9_30 (noCommittee committeeUnable written competentInstitution regionalCommittee : Bool)  : Bool :=
  (noCommittee || committeeUnable) && written && (competentInstitution || regionalCommittee)
theorem rule_872ae7fb70a9_30 : delegateEthics_872ae7fb70a9_30 true false true true false = true ∧ delegateEthics_872ae7fb70a9_30 false false true true false = false := by decide
example : delegateEthics_872ae7fb70a9_30 true false true true false = true := by decide
example : delegateEthics_872ae7fb70a9_30 false true true false true = true := by decide
example : delegateEthics_872ae7fb70a9_30 false false true true false = false := by decide
example : delegateEthics_872ae7fb70a9_30 true false false true false = false := by decide
example : delegateEthics_872ae7fb70a9_30 false true true false false = false := by decide

end LocalLaw.Supplement
