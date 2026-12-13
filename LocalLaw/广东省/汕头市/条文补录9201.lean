import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第七十三条（节选）　（二）城市公共供水是指自来水供水企业通过公共供水管道及其附属设施，向单位和居民的生活、生产、经营以及其他各项建设提供用水的形式；
分项释义同一对象核对
-/
def check_1483ca679844_73 : Rule :=
  ⟨"城市公共供水", "自来水供水企业通过公共供水管道及其附属设施，向单位和居民的生活、生产、经营以及其他各项建设提供用水", "形式", none⟩
theorem rule_1483ca679844_73 (e : Evidence) :
    positive (review check_1483ca679844_73 e) ↔ confirmed check_1483ca679844_73 e :=
  positive_iff check_1483ca679844_73 e
example : tests check_1483ca679844_73 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第五十六条（节选）　输电线路走廊，是指35千伏及以上高压架空电力线路两边导线向外侧延伸一定安全距离所形成的两条平行线之间的通道。
术语与末尾属类同一对象核对
-/
def check_efe8b96558f0_56 : Rule :=
  ⟨"输电线路走廊", "35千伏及以上高压架空电力线路两边导线向外侧延伸一定安全距离所形成的两条平行线之间", "通道", none⟩
theorem rule_efe8b96558f0_56 (e : Evidence) :
    positive (review check_efe8b96558f0_56 e) ↔ confirmed check_efe8b96558f0_56 e :=
  positive_iff check_efe8b96558f0_56 e
example : tests check_efe8b96558f0_56 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第三十八条（节选）　本条例所称的行政执法机关，是指具有行政执法主体资格的行政机关。
术语与末尾属类同一对象核对
-/
def check_b08768e9fe3f_38 : Rule :=
  ⟨"行政执法机关", "具有行政执法主体资格", "行政机关", none⟩
theorem rule_b08768e9fe3f_38 (e : Evidence) :
    positive (review check_b08768e9fe3f_38 e) ↔ confirmed check_b08768e9fe3f_38 e :=
  positive_iff check_b08768e9fe3f_38 e
example : tests check_b08768e9fe3f_38 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第三十九条（节选）　（一）青年志愿服务组织，是指依法成立、从事志愿服务的非营利的公益性组织。
分项释义同一对象核对
-/
def check_5c67d4ab7ea2_39 : Rule :=
  ⟨"青年志愿服务组织", "依法成立、从事志愿服务的非营利", "公益性组织", none⟩
theorem rule_5c67d4ab7ea2_39 (e : Evidence) :
    positive (review check_5c67d4ab7ea2_39 e) ↔ confirmed check_5c67d4ab7ea2_39 e :=
  positive_iff check_5c67d4ab7ea2_39 e
example : tests check_5c67d4ab7ea2_39 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
