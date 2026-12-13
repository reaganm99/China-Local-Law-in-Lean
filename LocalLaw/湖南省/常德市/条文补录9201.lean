import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第三十二条（节选）　本条例所称城市蓝线，是指城市规划确定的江、河、湖、库、渠和湿地等城市地表水体保护和控制的地域界线。
术语与末尾属类同一对象核对
-/
def check_9be2a5f6bec0_32 : Rule :=
  ⟨"城市蓝线", "城市规划确定的江、河、湖、库、渠和湿地等城市地表水体保护和控制", "地域界线", none⟩
theorem rule_9be2a5f6bec0_32 (e : Evidence) :
    positive (review check_9be2a5f6bec0_32 e) ↔ confirmed check_9be2a5f6bec0_32 e :=
  positive_iff check_9be2a5f6bec0_32 e
example : tests check_9be2a5f6bec0_32 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
