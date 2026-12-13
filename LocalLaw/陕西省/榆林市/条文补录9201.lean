import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第三条（节选）　本条例所称红碱淖保护区，是指位于陕西省神木市境内，主要保护以遗鸥为代表的珍稀濒危鸟类及其栖息地的国家级自然保护区，属于内陆湿地和水域生态系统类型，其具体范围和界线以国家批准的红碱淖保护区规划为准。
术语与末尾属类同一对象核对
-/
def check_78dccac06942_3 : Rule :=
  ⟨"红碱淖保护区", "位于陕西省神木市境内，主要保护以遗鸥为代表的珍稀濒危鸟类及其栖息地的国家级自然保护区，属于内陆湿地和水域生态系统类型，其具体范围和界线以国家批准", "红碱淖保护区规划为准", none⟩
theorem rule_78dccac06942_3 (e : Evidence) :
    positive (review check_78dccac06942_3 e) ↔ confirmed check_78dccac06942_3 e :=
  positive_iff check_78dccac06942_3 e
example : tests check_78dccac06942_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
