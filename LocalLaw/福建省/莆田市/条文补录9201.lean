import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第三十四条（节选）　（二）园林绿化，是指在城市建设用地上实施园林绿地建设和绿化资源管理的活动。
分项释义同一对象核对
-/
def check_11ff289ebeb2_34 : Rule :=
  ⟨"园林绿化", "在城市建设用地上实施园林绿地建设和绿化资源管理", "活动", none⟩
theorem rule_11ff289ebeb2_34 (e : Evidence) :
    positive (review check_11ff289ebeb2_34 e) ↔ confirmed check_11ff289ebeb2_34 e :=
  positive_iff check_11ff289ebeb2_34 e
example : tests check_11ff289ebeb2_34 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第五十一条（节选）　本条例所称流域干流，是指发源于戴云山脉余支笔架山的仙游县西苑乡仙西村黄坑头，自西北向东流至涵江区三江口镇兴化湾入海河口的主河段。
术语与末尾属类同一对象核对
-/
def check_e0ba4add2a02_51 : Rule :=
  ⟨"流域干流", "发源于戴云山脉余支笔架山的仙游县西苑乡仙西村黄坑头，自西北向东流至涵江区三江口镇兴化湾入海河口", "主河段", none⟩
theorem rule_e0ba4add2a02_51 (e : Evidence) :
    positive (review check_e0ba4add2a02_51 e) ↔ confirmed check_e0ba4add2a02_51 e :=
  positive_iff check_e0ba4add2a02_51 e
example : tests check_e0ba4add2a02_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
