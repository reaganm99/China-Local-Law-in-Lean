import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第四十一条（节选）　海岸线，是指平均大潮高潮时水陆分界的痕迹线。
术语与末尾属类同一对象核对
-/
def check_329ec2c4b1d8_41 : Rule :=
  ⟨"海岸线", "平均大潮高潮时水陆分界", "痕迹线", none⟩
theorem rule_329ec2c4b1d8_41 (e : Evidence) :
    positive (review check_329ec2c4b1d8_41 e) ↔ confirmed check_329ec2c4b1d8_41 e :=
  positive_iff check_329ec2c4b1d8_41 e
example : tests check_329ec2c4b1d8_41 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
