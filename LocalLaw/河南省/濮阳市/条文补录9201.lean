import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第三十七条（节选）　（四）中介机构，是指为公共资源交易提供信息咨询、技术评估、专业检测、交易代理等服务的主体。
分项释义同一对象核对
-/
def check_93f837e9c1b0_37 : Rule :=
  ⟨"中介机构", "为公共资源交易提供信息咨询、技术评估、专业检测、交易代理等服务", "主体", none⟩
theorem rule_93f837e9c1b0_37 (e : Evidence) :
    positive (review check_93f837e9c1b0_37 e) ↔ confirmed check_93f837e9c1b0_37 e :=
  positive_iff check_93f837e9c1b0_37 e
example : tests check_93f837e9c1b0_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
