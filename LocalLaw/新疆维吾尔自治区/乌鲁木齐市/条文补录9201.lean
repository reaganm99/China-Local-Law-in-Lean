import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第三条（节选）　二次供水，是指将城市公共供水或者自建设施供水储存、加压后再供用户的供水形式。
术语与末尾属类同一对象核对
-/
def check_59caad0b5898_3 : Rule :=
  ⟨"二次供水", "将城市公共供水或者自建设施供水储存、加压后再供用户", "供水形式", none⟩
theorem rule_59caad0b5898_3 (e : Evidence) :
    positive (review check_59caad0b5898_3 e) ↔ confirmed check_59caad0b5898_3 e :=
  positive_iff check_59caad0b5898_3 e
example : tests check_59caad0b5898_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第二条（节选）　本条例所称居家养老服务，是指在政府主导下，以家庭为基础，以社区为依托，由政府提供基本公共服务，企业、社会组织提供专业化服务，基层群众性自治组织和志愿者提供公益服务，满足居住在家老年人社会化服务需求的养老服务模式。
术语与末尾属类同一对象核对
-/
def check_8bd8b17d80c3_2 : Rule :=
  ⟨"居家养老服务", "在政府主导下，以家庭为基础，以社区为依托，由政府提供基本公共服务，企业、社会组织提供专业化服务，基层群众性自治组织和志愿者提供公益服务，满足居住在家老年人社会化服务需求", "养老服务模式", none⟩
theorem rule_8bd8b17d80c3_2 (e : Evidence) :
    positive (review check_8bd8b17d80c3_2 e) ↔ confirmed check_8bd8b17d80c3_2 e :=
  positive_iff check_8bd8b17d80c3_2 e
example : tests check_8bd8b17d80c3_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第二条（节选）　本条例所称保障投资环境，是指行政机关、司法机关依法行政、公正司法，为投资者和企业提供公开透明、便捷高效的服务，维护统一开放、公平竞争、诚实守信的投资环境。
术语与末尾属类同一对象核对
-/
def check_55bb1cc815a9_2 : Rule :=
  ⟨"保障投资环境", "行政机关、司法机关依法行政、公正司法，为投资者和企业提供公开透明、便捷高效的服务，维护统一开放、公平竞争、诚实守信", "投资环境", none⟩
theorem rule_55bb1cc815a9_2 (e : Evidence) :
    positive (review check_55bb1cc815a9_2 e) ↔ confirmed check_55bb1cc815a9_2 e :=
  positive_iff check_55bb1cc815a9_2 e
example : tests check_55bb1cc815a9_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第三十五条（节选）　（二）新能源机动车，是指采用新型动力系统，完全或者主要依靠新型能源驱动的汽车，包括插电式混合动力（含增程式）汽车、纯电动汽车和燃料电池汽车等。
释义及其明列示例核对
-/
def check_bb0aee8de5a2_35 : Rule :=
  ⟨"新能源机动车", "采用新型动力系统，完全或者主要依靠新型能源驱动", "汽车", some "插电式混合动力（含增程式）汽车、纯电动汽车和燃料电池汽车等"⟩
theorem rule_bb0aee8de5a2_35 (e : Evidence) :
    positive (review check_bb0aee8de5a2_35 e) ↔ confirmed check_bb0aee8de5a2_35 e :=
  positive_iff check_bb0aee8de5a2_35 e
example : tests check_bb0aee8de5a2_35 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第四十四条（节选）　（二）居民生活用水阶梯式水价是指将居民生活用水水价分为不同的阶梯，月用水量在基本定额之内，采用基准水价，月用水量超过基本定额，超出部分采取另一阶梯的水价标准收费；
分项释义同一对象核对
-/
def check_6ecc7719b904_44 : Rule :=
  ⟨"居民生活用水阶梯式水价", "将居民生活用水水价分为不同的阶梯，月用水量在基本定额之内，采用基准水价，月用水量超过基本定额，超出部分采取另一阶梯", "水价标准收费", none⟩
theorem rule_6ecc7719b904_44 (e : Evidence) :
    positive (review check_6ecc7719b904_44 e) ↔ confirmed check_6ecc7719b904_44 e :=
  positive_iff check_6ecc7719b904_44 e
example : tests check_6ecc7719b904_44 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第三十五条（节选）　本条例所称城市轨道交通，是指地铁等采用专用轨道导向运营的城市公共客运系统。
术语与末尾属类同一对象核对
-/
def check_5c8ff840c3c6_35 : Rule :=
  ⟨"城市轨道交通", "地铁等采用专用轨道导向运营", "城市公共客运系统", none⟩
theorem rule_5c8ff840c3c6_35 (e : Evidence) :
    positive (review check_5c8ff840c3c6_35 e) ↔ confirmed check_5c8ff840c3c6_35 e :=
  positive_iff check_5c8ff840c3c6_35 e
example : tests check_5c8ff840c3c6_35 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
