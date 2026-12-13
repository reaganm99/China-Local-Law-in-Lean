import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第三十二条（节选）　建筑物配建停车场，是指建筑物依据建设项目停车设施配建标准所附设，面向本建筑物使用者或者公众服务的供机动车停车的停车场。
术语与末尾属类同一对象核对
-/
def check_b2fa615ae99b_32 : Rule :=
  ⟨"建筑物配建停车场", "建筑物依据建设项目停车设施配建标准所附设，面向本建筑物使用者或者公众服务的供机动车停车", "停车场", none⟩
theorem rule_b2fa615ae99b_32 (e : Evidence) :
    positive (review check_b2fa615ae99b_32 e) ↔ confirmed check_b2fa615ae99b_32 e :=
  positive_iff check_b2fa615ae99b_32 e
example : tests check_b2fa615ae99b_32 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
