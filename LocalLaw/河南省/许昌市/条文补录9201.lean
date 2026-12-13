import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第三十六条（节选）　绿线，是指城市各类绿地范围的控制线。
术语与末尾属类同一对象核对
-/
def check_a4212af67cb9_36 : Rule :=
  ⟨"绿线", "城市各类绿地范围", "控制线", none⟩
theorem rule_a4212af67cb9_36 (e : Evidence) :
    positive (review check_a4212af67cb9_36 e) ↔ confirmed check_a4212af67cb9_36 e :=
  positive_iff check_a4212af67cb9_36 e
example : tests check_a4212af67cb9_36 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第三条（节选）　本条例所称钧瓷，是指始于唐、盛于宋，以宋代烧制技艺为基础，以禹州行政区域内的陶瓷粘土为主要原料，以铜、铁等为主要呈色釉料，经高温烧制而成的窑变瓷器。
术语与末尾属类同一对象核对
-/
def check_947351cf4aa2_3 : Rule :=
  ⟨"钧瓷", "始于唐、盛于宋，以宋代烧制技艺为基础，以禹州行政区域内的陶瓷粘土为主要原料，以铜、铁等为主要呈色釉料，经高温烧制而成", "窑变瓷器", none⟩
theorem rule_947351cf4aa2_3 (e : Evidence) :
    positive (review check_947351cf4aa2_3 e) ↔ confirmed check_947351cf4aa2_3 e :=
  positive_iff check_947351cf4aa2_3 e
example : tests check_947351cf4aa2_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
