import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文节选
第三条（节选）　本条例所称城区引洮供水工程设施，是指从甘肃省引洮供水二期工程四干渠末端，进入武山县榆盘镇，经武山县、甘谷县至秦州区藉口水厂，建成的各种供水工程设施，包括隧洞、暗渠、输（供）水管道、构筑物（含阀门井）、调蓄水池、管理站（所）及供电、通讯、标识等附属设施。
释义及其明列示例核对
-/
def check_404384988d46_3 : Rule :=
  ⟨"城区引洮供水工程设施", "从甘肃省引洮供水二期工程四干渠末端，进入武山县榆盘镇，经武山县、甘谷县至秦州区藉口水厂，建成", "各种供水工程设施", some "隧洞、暗渠、输（供）水管道、构筑物（含阀门井）、调蓄水池、管理站（所）及供电、通讯、标识等附属设施"⟩
theorem rule_404384988d46_3 (e : Evidence) :
    positive (review check_404384988d46_3 e) ↔ confirmed check_404384988d46_3 e :=
  positive_iff check_404384988d46_3 e
example : tests check_404384988d46_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
