import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第三条（节选）　本条例所称固原北朝隋唐墓地，是指位于固原市原州区开城镇、南关街道行政区域内，经依法批准公布的全国重点文物保护单位固原北朝隋唐墓地。
术语与末尾属类同一对象核对
-/
def check_0562b9d3673a_3 : Rule :=
  ⟨"固原北朝隋唐墓地", "位于固原市原州区开城镇、南关街道行政区域内，经依法批准公布", "全国重点文物保护单位固原北朝隋唐墓地", none⟩
theorem rule_0562b9d3673a_3 (e : Evidence) :
    positive (review check_0562b9d3673a_3 e) ↔ confirmed check_0562b9d3673a_3 e :=
  positive_iff check_0562b9d3673a_3 e
example : tests check_0562b9d3673a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
