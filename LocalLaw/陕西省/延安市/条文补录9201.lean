import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第三条（节选）　本条例所称的城市市容市貌，是指建筑物和构筑物，城市道路及相关公共设施，车辆及其相关设施，灯饰，广告设施与标识，园林绿化，施工场地，公共水域及公共空间等构成的城市容貌。
术语与末尾属类同一对象核对
-/
def check_acb4bdf41d93_3 : Rule :=
  ⟨"城市市容市貌", "建筑物和构筑物，城市道路及相关公共设施，车辆及其相关设施，灯饰，广告设施与标识，园林绿化，施工场地，公共水域及公共空间等构成", "城市容貌", none⟩
theorem rule_acb4bdf41d93_3 (e : Evidence) :
    positive (review check_acb4bdf41d93_3 e) ↔ confirmed check_acb4bdf41d93_3 e :=
  positive_iff check_acb4bdf41d93_3 e
example : tests check_acb4bdf41d93_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
