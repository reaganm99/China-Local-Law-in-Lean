import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第三条（节选）　本条例所称工业遗产，是指本市工业发展历程中形成的，尤其是自开平矿务局成立以来，具有较高历史价值、科技价值、社会价值和艺术价值，经人民政府公布的工业文化遗存。
术语与末尾属类同一对象核对
-/
def check_ea45c1d5c9d0_3 : Rule :=
  ⟨"工业遗产", "本市工业发展历程中形成的，尤其是自开平矿务局成立以来，具有较高历史价值、科技价值、社会价值和艺术价值，经人民政府公布", "工业文化遗存", none⟩
theorem rule_ea45c1d5c9d0_3 (e : Evidence) :
    positive (review check_ea45c1d5c9d0_3 e) ↔ confirmed check_ea45c1d5c9d0_3 e :=
  positive_iff check_ea45c1d5c9d0_3 e
example : tests check_ea45c1d5c9d0_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第二十一条（节选）　失信信息，是指全国公共信用信息基础目录和地方公共信用信息补充目录中所列的对信用主体信用状况具有负面影响的信息，包括严重失信主体名单信息、行政处罚信息和其他失信信息。
释义及其明列示例核对
-/
def check_a34b40b41280_21 : Rule :=
  ⟨"失信信息", "全国公共信用信息基础目录和地方公共信用信息补充目录中所列的对信用主体信用状况具有负面影响", "信息", some "严重失信主体名单信息、行政处罚信息和其他失信信息"⟩
theorem rule_a34b40b41280_21 (e : Evidence) :
    positive (review check_a34b40b41280_21 e) ↔ confirmed check_a34b40b41280_21 e :=
  positive_iff check_a34b40b41280_21 e
example : tests check_a34b40b41280_21 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
