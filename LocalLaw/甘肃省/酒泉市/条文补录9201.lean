import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第四十二条（节选）　城市绿线，是指城市规划区范围内各类绿地范围的控制线；
术语与末尾属类同一对象核对
-/
def check_bd3a2edd12a5_42 : Rule :=
  ⟨"城市绿线", "城市规划区范围内各类绿地范围", "控制线", none⟩
theorem rule_bd3a2edd12a5_42 (e : Evidence) :
    positive (review check_bd3a2edd12a5_42 e) ↔ confirmed check_bd3a2edd12a5_42 e :=
  positive_iff check_bd3a2edd12a5_42 e
example : tests check_bd3a2edd12a5_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第二条（节选）　本条例所称的锁阳城遗址是指位于酒泉市瓜州县境内的以锁阳城遗址为核心的文物遗存，包括城址、塔尔寺遗址、古渠系和古垦区遗迹、锁阳城墓葬群等及其遗产环境要素。
释义及其明列示例核对
-/
def check_a9636c9b0856_2 : Rule :=
  ⟨"锁阳城遗址", "位于酒泉市瓜州县境内的以锁阳城遗址为核心", "文物遗存", some "城址、塔尔寺遗址、古渠系和古垦区遗迹、锁阳城墓葬群等及其遗产环境要素"⟩
theorem rule_a9636c9b0856_2 (e : Evidence) :
    positive (review check_a9636c9b0856_2 e) ↔ confirmed check_a9636c9b0856_2 e :=
  positive_iff check_a9636c9b0856_2 e
example : tests check_a9636c9b0856_2 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
