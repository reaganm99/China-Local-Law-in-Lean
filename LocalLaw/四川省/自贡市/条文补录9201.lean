import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第五十三条（节选）　（一）历史文化街区，是指经省人民政府或者国家部委核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域。
分项释义同一对象核对
-/
def check_336cf44b95eb_53 : Rule :=
  ⟨"历史文化街区", "经省人民政府或者国家部委核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模", "区域", none⟩
theorem rule_336cf44b95eb_53 (e : Evidence) :
    positive (review check_336cf44b95eb_53 e) ↔ confirmed check_336cf44b95eb_53 e :=
  positive_iff check_336cf44b95eb_53 e
example : tests check_336cf44b95eb_53 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
