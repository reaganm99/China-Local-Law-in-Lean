import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第五十一条（节选）　（一）数据资源，是指具有价值创造潜力的数据的总称，通常指以电子化形式记录和保存、可机器读取、可供社会化再利用的数据集合；
分项释义同一对象核对
-/
def check_b7eb3b047e78_51 : Rule :=
  ⟨"数据资源", "具有价值创造潜力的数据的总称，通常指以电子化形式记录和保存、可机器读取、可供社会化再利用", "数据集合", none⟩
theorem rule_b7eb3b047e78_51 (e : Evidence) :
    positive (review check_b7eb3b047e78_51 e) ↔ confirmed check_b7eb3b047e78_51 e :=
  positive_iff check_b7eb3b047e78_51 e
example : tests check_b7eb3b047e78_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第二十条（节选）　（一）道路客运经营，是指使用客车运送旅客、为社会公众提供服务、具有商业性质的道路客运活动，包括班车客运、包车客运、旅游客运、巡游出租汽车客运、网络预约出租汽车客运；
释义及其明列示例核对
-/
def check_5c099da75f33_20 : Rule :=
  ⟨"道路客运经营", "使用客车运送旅客、为社会公众提供服务、具有商业性质", "道路客运活动", some "班车客运、包车客运、旅游客运、巡游出租汽车客运、网络预约出租汽车客运"⟩
theorem rule_5c099da75f33_20 (e : Evidence) :
    positive (review check_5c099da75f33_20 e) ↔ confirmed check_5c099da75f33_20 e :=
  positive_iff check_5c099da75f33_20 e
example : tests check_5c099da75f33_20 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第三十四条（节选）　（三）偏远公交线路，是指单程运营里程超过60公里的公交线路；
分项释义同一对象核对
-/
def check_4df25df5a7c3_34 : Rule :=
  ⟨"偏远公交线路", "单程运营里程超过60公里", "公交线路", none⟩
theorem rule_4df25df5a7c3_34 (e : Evidence) :
    positive (review check_4df25df5a7c3_34 e) ↔ confirmed check_4df25df5a7c3_34 e :=
  positive_iff check_4df25df5a7c3_34 e
example : tests check_4df25df5a7c3_34 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
