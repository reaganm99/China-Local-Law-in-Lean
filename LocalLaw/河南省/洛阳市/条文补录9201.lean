import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第三条（节选）　本条例所称广场，是指由建筑、道路或者绿化带围合而成，配置一定的公共设施，具有一定的公共绿地规模和景观设施，供公众游憩、健身、娱乐或者进行纪念、避险等公共活动的开放性空间。
术语与末尾属类同一对象核对
-/
def check_9884e0b93c7b_3 : Rule :=
  ⟨"广场", "由建筑、道路或者绿化带围合而成，配置一定的公共设施，具有一定的公共绿地规模和景观设施，供公众游憩、健身、娱乐或者进行纪念、避险等公共活动", "开放性空间", none⟩
theorem rule_9884e0b93c7b_3 (e : Evidence) :
    positive (review check_9884e0b93c7b_3 e) ↔ confirmed check_9884e0b93c7b_3 e :=
  positive_iff check_9884e0b93c7b_3 e
example : tests check_9884e0b93c7b_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第三条（节选）　本条例所称城市轨道交通，是指地铁、轻轨、单轨、有轨电车、市域快轨等采用专用轨道导向运行的城市公共客运系统。
术语与末尾属类同一对象核对
-/
def check_cbeff2c52096_3 : Rule :=
  ⟨"城市轨道交通", "地铁、轻轨、单轨、有轨电车、市域快轨等采用专用轨道导向运行", "城市公共客运系统", none⟩
theorem rule_cbeff2c52096_3 (e : Evidence) :
    positive (review check_cbeff2c52096_3 e) ↔ confirmed check_cbeff2c52096_3 e :=
  positive_iff check_cbeff2c52096_3 e
example : tests check_cbeff2c52096_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第三条（节选）　本条例所称的村级道路，是指行政村（自然村）与干线公路、县乡公路以及其他行政村（自然村）之间相互连接的道路。
术语与末尾属类同一对象核对
-/
def check_51c67d151935_3 : Rule :=
  ⟨"村级道路", "行政村（自然村）与干线公路、县乡公路以及其他行政村（自然村）之间相互连接", "道路", none⟩
theorem rule_51c67d151935_3 (e : Evidence) :
    positive (review check_51c67d151935_3 e) ↔ confirmed check_51c67d151935_3 e :=
  positive_iff check_51c67d151935_3 e
example : tests check_51c67d151935_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第二条（节选）　本条例所称汉魏故城，是指东汉、曹魏、西晋、北魏等朝代在本市行政区域内的都城遗址。
术语与末尾属类同一对象核对
-/
def check_2788ff0531ad_2 : Rule :=
  ⟨"汉魏故城", "东汉、曹魏、西晋、北魏等朝代在本市行政区域内", "都城遗址", none⟩
theorem rule_2788ff0531ad_2 (e : Evidence) :
    positive (review check_2788ff0531ad_2 e) ↔ confirmed check_2788ff0531ad_2 e :=
  positive_iff check_2788ff0531ad_2 e
example : tests check_2788ff0531ad_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第四十八条（节选）　（一）燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气、人工煤气等。
释义及其明列示例核对
-/
def check_615ac503356b_48 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气（含煤层气）、液化石油气、人工煤气等"⟩
theorem rule_615ac503356b_48 (e : Evidence) :
    positive (review check_615ac503356b_48 e) ↔ confirmed check_615ac503356b_48 e :=
  positive_iff check_615ac503356b_48 e
example : tests check_615ac503356b_48 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第二条（节选）　本条例所称隋唐洛阳城遗址，是指隋、唐等朝代在本市行政区域内的遗址。
术语与末尾属类同一对象核对
-/
def check_8c0e0afa0314_2 : Rule :=
  ⟨"隋唐洛阳城遗址", "隋、唐等朝代在本市行政区域内", "遗址", none⟩
theorem rule_8c0e0afa0314_2 (e : Evidence) :
    positive (review check_8c0e0afa0314_2 e) ↔ confirmed check_8c0e0afa0314_2 e :=
  positive_iff check_8c0e0afa0314_2 e
example : tests check_8c0e0afa0314_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
