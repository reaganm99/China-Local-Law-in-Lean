import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第十九条（节选）　支持有条件的物业服务人为业主提供家政、购物等服务，为老年人开展助餐、助浴、助洁、助急、助行、助医、照料看护、定期巡访等养老服务。
政策表述与资格
-/
def check_6e1c84881818_19 : Rule := ⟨"", [.support], .qualification "有条件的", "物业服务人为业主提供家政、购物等服务，为老年人开展助餐、助浴、助洁、助急、助行、助医、照料看护、定期巡访等养老服务"⟩
theorem rule_6e1c84881818_19 (e : Evidence) (cs : List Claim) :
    review check_6e1c84881818_19 e cs = .matchesText ↔ applies check_6e1c84881818_19 e cs :=
  matches_iff check_6e1c84881818_19 e cs
example : tests check_6e1c84881818_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第二十二条（节选）　鼓励社会组织、志愿者等依法设立犬只收留场所，参与犬只收容、认领和领养等救助活动。
政策表述与事项
-/
def check_433b3eab09f7_22 : Rule := ⟨"", [.encourage], .none, "社会组织、志愿者等依法设立犬只收留场所，参与犬只收容、认领和领养等救助活动"⟩
theorem rule_433b3eab09f7_22 (e : Evidence) (cs : List Claim) :
    review check_433b3eab09f7_22 e cs = .matchesText ↔ applies check_433b3eab09f7_22 e cs :=
  matches_iff check_433b3eab09f7_22 e cs
example : tests check_433b3eab09f7_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第二十八条（节选）　鼓励和支持机关、企事业单位、住宅小区的停车场，在满足自身停车需求的情况下向社会开放，实行错时共享停车。
政策表述与事项
-/
def check_81c89f070323_28 : Rule := ⟨"", [.encourage, .support], .none, "机关、企事业单位、住宅小区的停车场，在满足自身停车需求的情况下向社会开放，实行错时共享停车"⟩
theorem rule_81c89f070323_28 (e : Evidence) (cs : List Claim) :
    review check_81c89f070323_28 e cs = .matchesText ↔ applies check_81c89f070323_28 e cs :=
  matches_iff check_81c89f070323_28 e cs
example : tests check_81c89f070323_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织通过文艺创作、学术研究、人才培养、捐赠捐助、提供设施等方式，参与陕南民歌保护传承发展工作。
政策表述与事项
-/
def check_9d6f774e93e3_7 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过文艺创作、学术研究、人才培养、捐赠捐助、提供设施等方式，参与陕南民歌保护传承发展工作"⟩
theorem rule_9d6f774e93e3_7 (e : Evidence) (cs : List Claim) :
    review check_9d6f774e93e3_7 e cs = .matchesText ↔ applies check_9d6f774e93e3_7 e cs :=
  matches_iff check_9d6f774e93e3_7 e cs
example : tests check_9d6f774e93e3_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第二十二条（节选）　鼓励公民、法人和其他组织在有效保护的基础上，利用科技手段，将陕南民歌与旅游、动漫、网游、文创等产业融合，开发具有陕南民歌特色的文化艺术产品和旅游服务项目。
政策表述与事项
-/
def check_9d6f774e93e3_22 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织在有效保护的基础上，利用科技手段，将陕南民歌与旅游、动漫、网游、文创等产业融合，开发具有陕南民歌特色的文化艺术产品和旅游服务项目"⟩
theorem rule_9d6f774e93e3_22 (e : Evidence) (cs : List Claim) :
    review check_9d6f774e93e3_22 e cs = .matchesText ↔ applies check_9d6f774e93e3_22 e cs :=
  matches_iff check_9d6f774e93e3_22 e cs
example : tests check_9d6f774e93e3_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第二十三条（节选）　鼓励陕南民歌演出团体、代表性传承人、艺术家与互联网平台加强合作，建设在线剧院、数字剧场，培育发展线上演播展演等传播形式，加快发展新型文化业态。
政策表述与事项
-/
def check_9d6f774e93e3_23 : Rule := ⟨"", [.encourage], .none, "陕南民歌演出团体、代表性传承人、艺术家与互联网平台加强合作，建设在线剧院、数字剧场，培育发展线上演播展演等传播形式，加快发展新型文化业态"⟩
theorem rule_9d6f774e93e3_23 (e : Evidence) (cs : List Claim) :
    review check_9d6f774e93e3_23 e cs = .matchesText ↔ applies check_9d6f774e93e3_23 e cs :=
  matches_iff check_9d6f774e93e3_23 e cs
example : tests check_9d6f774e93e3_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第十一条（节选）　鼓励和支持公民、法人和其他组织依法设立汉中藤编展示场所和传承场所，展示和传承汉中藤编代表性项目。
政策表述与事项
-/
def check_b990a0f55b61_11 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织依法设立汉中藤编展示场所和传承场所，展示和传承汉中藤编代表性项目"⟩
theorem rule_b990a0f55b61_11 (e : Evidence) (cs : List Claim) :
    review check_b990a0f55b61_11 e cs = .matchesText ↔ applies check_b990a0f55b61_11 e cs :=
  matches_iff check_b990a0f55b61_11 e cs
example : tests check_b990a0f55b61_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第十五条（节选）　支持和引导公民、法人和其他组织以捐赠、资助、依法设立基金会等形式，参与汉中藤编保护传承。
政策表述与事项
-/
def check_b990a0f55b61_15 : Rule := ⟨"", [.support, .guide], .none, "公民、法人和其他组织以捐赠、资助、依法设立基金会等形式，参与汉中藤编保护传承"⟩
theorem rule_b990a0f55b61_15 (e : Evidence) (cs : List Claim) :
    review check_b990a0f55b61_15 e cs = .matchesText ↔ applies check_b990a0f55b61_15 e cs :=
  matches_iff check_b990a0f55b61_15 e cs
example : tests check_b990a0f55b61_15 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第十七条（节选）　支持小微企业、非遗工坊、生产性研创基地等生产经营主体，开展汉中藤编技能培训，带动就业创业，助力乡村振兴。
政策表述与事项
-/
def check_b990a0f55b61_17 : Rule := ⟨"", [.support], .none, "小微企业、非遗工坊、生产性研创基地等生产经营主体，开展汉中藤编技能培训，带动就业创业，助力乡村振兴"⟩
theorem rule_b990a0f55b61_17 (e : Evidence) (cs : List Claim) :
    review check_b990a0f55b61_17 e cs = .matchesText ↔ applies check_b990a0f55b61_17 e cs :=
  matches_iff check_b990a0f55b61_17 e cs
example : tests check_b990a0f55b61_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第二十条（节选）　支持建设青藤扩繁示范基地，培育适合藤竹融合编织的木竹、水竹等示范林，逐步提高本地藤编原材料的使用率。
政策表述与事项
-/
def check_b990a0f55b61_20 : Rule := ⟨"", [.support], .none, "建设青藤扩繁示范基地，培育适合藤竹融合编织的木竹、水竹等示范林，逐步提高本地藤编原材料的使用率"⟩
theorem rule_b990a0f55b61_20 (e : Evidence) (cs : List Claim) :
    review check_b990a0f55b61_20 e cs = .matchesText ↔ applies check_b990a0f55b61_20 e cs :=
  matches_iff check_b990a0f55b61_20 e cs
example : tests check_b990a0f55b61_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第二十二条（节选）　支持藤编企业加入国家竹藤产业发展创新驱动联盟、中国竹藤品牌等产业集群，聚集优势资源抱团发展。
政策表述与事项
-/
def check_b990a0f55b61_22 : Rule := ⟨"", [.support], .none, "藤编企业加入国家竹藤产业发展创新驱动联盟、中国竹藤品牌等产业集群，聚集优势资源抱团发展"⟩
theorem rule_b990a0f55b61_22 (e : Evidence) (cs : List Claim) :
    review check_b990a0f55b61_22 e cs = .matchesText ↔ applies check_b990a0f55b61_22 e cs :=
  matches_iff check_b990a0f55b61_22 e cs
example : tests check_b990a0f55b61_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第二十四条（节选）　鼓励和支持公民、法人和其他组织利用传统村落、历史建筑、文化公园、民宿、农家乐等设立汉中藤编展示空间，开发汉中藤编文化旅游体验性产品。
政策表述与事项
-/
def check_b990a0f55b61_24 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织利用传统村落、历史建筑、文化公园、民宿、农家乐等设立汉中藤编展示空间，开发汉中藤编文化旅游体验性产品"⟩
theorem rule_b990a0f55b61_24 (e : Evidence) (cs : List Claim) :
    review check_b990a0f55b61_24 e cs = .matchesText ↔ applies check_b990a0f55b61_24 e cs :=
  matches_iff check_b990a0f55b61_24 e cs
example : tests check_b990a0f55b61_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
