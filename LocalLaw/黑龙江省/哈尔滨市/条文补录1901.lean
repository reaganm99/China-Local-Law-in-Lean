import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第十三条（节选）　鼓励博物馆、纪念馆、陈列馆、档案馆、图书馆等利用东北抗联文化资源，开展专题陈列展览、公益讲座、媒体宣传、阅读推广等活动。
政策表述与事项
-/
def check_99afa30fb275_13 : Rule := ⟨"", [.encourage], .none, "博物馆、纪念馆、陈列馆、档案馆、图书馆等利用东北抗联文化资源，开展专题陈列展览、公益讲座、媒体宣传、阅读推广等活动"⟩
theorem rule_99afa30fb275_13 (e : Evidence) (cs : List Claim) :
    review check_99afa30fb275_13 e cs = .matchesText ↔ applies check_99afa30fb275_13 e cs :=
  matches_iff check_99afa30fb275_13 e cs
example : tests check_99afa30fb275_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第十七条（节选）　鼓励组织和个人开展东北抗联文化调查研究、资料整理，依法收集、利用口述资料、回忆记录等，传承传播抗联精神。
政策表述与事项
-/
def check_99afa30fb275_17 : Rule := ⟨"", [.encourage], .none, "组织和个人开展东北抗联文化调查研究、资料整理，依法收集、利用口述资料、回忆记录等，传承传播抗联精神"⟩
theorem rule_99afa30fb275_17 (e : Evidence) (cs : List Claim) :
    review check_99afa30fb275_17 e cs = .matchesText ↔ applies check_99afa30fb275_17 e cs :=
  matches_iff check_99afa30fb275_17 e cs
example : tests check_99afa30fb275_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第十三条（节选）　鼓励组织和个人利用虚拟现实技术等科技形式，建立展示步行街区历史发展的体验场景，提供街区建筑风貌、民俗文化、发展历史等的沉浸式体验。
政策表述与事项
-/
def check_e068ee31c40a_13 : Rule := ⟨"", [.encourage], .none, "组织和个人利用虚拟现实技术等科技形式，建立展示步行街区历史发展的体验场景，提供街区建筑风貌、民俗文化、发展历史等的沉浸式体验"⟩
theorem rule_e068ee31c40a_13 (e : Evidence) (cs : List Claim) :
    review check_e068ee31c40a_13 e cs = .matchesText ↔ applies check_e068ee31c40a_13 e cs :=
  matches_iff check_e068ee31c40a_13 e cs
example : tests check_e068ee31c40a_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第十四条（节选）　鼓励有条件的学校建立以冬季项目为重点的青少年体育俱乐部、业余体育训练队等课余体育健身活动组织，开展相应的体育健身活动。
政策表述与资格
-/
def check_9caed8fef630_14 : Rule := ⟨"", [.encourage], .qualification "有条件的", "学校建立以冬季项目为重点的青少年体育俱乐部、业余体育训练队等课余体育健身活动组织，开展相应的体育健身活动"⟩
theorem rule_9caed8fef630_14 (e : Evidence) (cs : List Claim) :
    review check_9caed8fef630_14 e cs = .matchesText ↔ applies check_9caed8fef630_14 e cs :=
  matches_iff check_9caed8fef630_14 e cs
example : tests check_9caed8fef630_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第十七条（节选）　鼓励各类体育协会或者专业体育组织依法开展全民体育健身活动、组织体育竞赛，开展体育专业教育，培养体育人才。
政策表述与事项
-/
def check_9caed8fef630_17 : Rule := ⟨"", [.encourage], .none, "各类体育协会或者专业体育组织依法开展全民体育健身活动、组织体育竞赛，开展体育专业教育，培养体育人才"⟩
theorem rule_9caed8fef630_17 (e : Evidence) (cs : List Claim) :
    review check_9caed8fef630_17 e cs = .matchesText ↔ applies check_9caed8fef630_17 e cs :=
  matches_iff check_9caed8fef630_17 e cs
example : tests check_9caed8fef630_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第二十条（节选）　鼓励金融机构根据冰雪运动产业特点，开发专属金融产品和服务，满足冰雪运动产业企业差异化融资需求。
政策表述与事项
-/
def check_f34730251f66_20 : Rule := ⟨"", [.encourage], .none, "金融机构根据冰雪运动产业特点，开发专属金融产品和服务，满足冰雪运动产业企业差异化融资需求"⟩
theorem rule_f34730251f66_20 (e : Evidence) (cs : List Claim) :
    review check_f34730251f66_20 e cs = .matchesText ↔ applies check_f34730251f66_20 e cs :=
  matches_iff check_f34730251f66_20 e cs
example : tests check_f34730251f66_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第六十二条（节选）　鼓励和支持利用使馆建筑、铁路建筑、教堂建筑、工业遗产等历史建筑，在不破坏建筑保护价值的条件下，根据建筑的历史价值、结构特点、保存状况，开设文化中心、开发特色历史建筑游览线路，展示城市历史文化。
政策表述与事项
-/
def check_826390397154_62 : Rule := ⟨"", [.encourage, .support], .none, "利用使馆建筑、铁路建筑、教堂建筑、工业遗产等历史建筑，在不破坏建筑保护价值的条件下，根据建筑的历史价值、结构特点、保存状况，开设文化中心、开发特色历史建筑游览线路，展示城市历史文化"⟩
theorem rule_826390397154_62 (e : Evidence) (cs : List Claim) :
    review check_826390397154_62 e cs = .matchesText ↔ applies check_826390397154_62 e cs :=
  matches_iff check_826390397154_62 e cs
example : tests check_826390397154_62 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第八条（节选）　鼓励采取供水单位自筹、社会融资、受益单位集资等多种方式，依法筹集城市供水设施建设、改造资金。
政策表述与事项
-/
def check_5631913bfe46_8 : Rule := ⟨"", [.encourage], .none, "采取供水单位自筹、社会融资、受益单位集资等多种方式，依法筹集城市供水设施建设、改造资金"⟩
theorem rule_5631913bfe46_8 (e : Evidence) (cs : List Claim) :
    review check_5631913bfe46_8 e cs = .matchesText ↔ applies check_5631913bfe46_8 e cs :=
  matches_iff check_5631913bfe46_8 e cs
example : tests check_5631913bfe46_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第七条（节选）　鼓励公民、法人和其他组织以投资、捐资、认养等方式，参与城市绿化建设和养护工作。
政策表述与事项
-/
def check_89070957948b_7 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织以投资、捐资、认养等方式，参与城市绿化建设和养护工作"⟩
theorem rule_89070957948b_7 (e : Evidence) (cs : List Claim) :
    review check_89070957948b_7 e cs = .matchesText ↔ applies check_89070957948b_7 e cs :=
  matches_iff check_89070957948b_7 e cs
example : tests check_89070957948b_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第六条（节选）　鼓励志愿服务组织发挥志愿服务作用，组织志愿者为促进学生身心健康提供志愿服务。
政策表述与事项
-/
def check_a8eb9c3d8121_6 : Rule := ⟨"", [.encourage], .none, "志愿服务组织发挥志愿服务作用，组织志愿者为促进学生身心健康提供志愿服务"⟩
theorem rule_a8eb9c3d8121_6 (e : Evidence) (cs : List Claim) :
    review check_a8eb9c3d8121_6 e cs = .matchesText ↔ applies check_a8eb9c3d8121_6 e cs :=
  matches_iff check_a8eb9c3d8121_6 e cs
example : tests check_a8eb9c3d8121_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第二十二条（节选）　鼓励学校与赛事场馆、企事业单位运动场馆合作，开展体育教学、训练和竞赛。
政策表述与事项
-/
def check_a8eb9c3d8121_22 : Rule := ⟨"", [.encourage], .none, "学校与赛事场馆、企事业单位运动场馆合作，开展体育教学、训练和竞赛"⟩
theorem rule_a8eb9c3d8121_22 (e : Evidence) (cs : List Claim) :
    review check_a8eb9c3d8121_22 e cs = .matchesText ↔ applies check_a8eb9c3d8121_22 e cs :=
  matches_iff check_a8eb9c3d8121_22 e cs
example : tests check_a8eb9c3d8121_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第十六条（节选）　鼓励社区挖掘现有资源，开展综合利用，将日间照料、养老助餐、康复诊疗等居家养老服务功能嵌入到社区内现有的组织和机构，为社区老年人提供居家养老服务。
政策表述与事项
-/
def check_4e8c88a4fc02_16 : Rule := ⟨"", [.encourage], .none, "社区挖掘现有资源，开展综合利用，将日间照料、养老助餐、康复诊疗等居家养老服务功能嵌入到社区内现有的组织和机构，为社区老年人提供居家养老服务"⟩
theorem rule_4e8c88a4fc02_16 (e : Evidence) (cs : List Claim) :
    review check_4e8c88a4fc02_16 e cs = .matchesText ↔ applies check_4e8c88a4fc02_16 e cs :=
  matches_iff check_4e8c88a4fc02_16 e cs
example : tests check_4e8c88a4fc02_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第十八条（节选）　鼓励机关、团体、企业、事业单位和个体工商户开放所属场所，开办长者食堂、老年助餐点、老年学堂等，为附近的老年人提供就餐、配餐、学习和健身等居家养老服务。
政策表述与事项
-/
def check_4e8c88a4fc02_18 : Rule := ⟨"", [.encourage], .none, "机关、团体、企业、事业单位和个体工商户开放所属场所，开办长者食堂、老年助餐点、老年学堂等，为附近的老年人提供就餐、配餐、学习和健身等居家养老服务"⟩
theorem rule_4e8c88a4fc02_18 (e : Evidence) (cs : List Claim) :
    review check_4e8c88a4fc02_18 e cs = .matchesText ↔ applies check_4e8c88a4fc02_18 e cs :=
  matches_iff check_4e8c88a4fc02_18 e cs
example : tests check_4e8c88a4fc02_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第十九条（节选）　鼓励城乡医疗、餐饮、家政等服务机构和组织利用居家养老服务中心、社区养老服务驿站、农村互助养老服务站等设施平台开展延伸服务，入户为高龄、失能等居家老年人提供生活照料、健康护理、精神慰藉等服务。
政策表述与事项
-/
def check_4e8c88a4fc02_19 : Rule := ⟨"", [.encourage], .none, "城乡医疗、餐饮、家政等服务机构和组织利用居家养老服务中心、社区养老服务驿站、农村互助养老服务站等设施平台开展延伸服务，入户为高龄、失能等居家老年人提供生活照料、健康护理、精神慰藉等服务"⟩
theorem rule_4e8c88a4fc02_19 (e : Evidence) (cs : List Claim) :
    review check_4e8c88a4fc02_19 e cs = .matchesText ↔ applies check_4e8c88a4fc02_19 e cs :=
  matches_iff check_4e8c88a4fc02_19 e cs
example : tests check_4e8c88a4fc02_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第二十条（节选）　鼓励养老机构根据自身的服务能力和现状，提升社会化运营能力，作为居家养老服务设施的补充，逐步向社会开放。
政策表述与事项
-/
def check_4e8c88a4fc02_20 : Rule := ⟨"", [.encourage], .none, "养老机构根据自身的服务能力和现状，提升社会化运营能力，作为居家养老服务设施的补充，逐步向社会开放"⟩
theorem rule_4e8c88a4fc02_20 (e : Evidence) (cs : List Claim) :
    review check_4e8c88a4fc02_20 e cs = .matchesText ↔ applies check_4e8c88a4fc02_20 e cs :=
  matches_iff check_4e8c88a4fc02_20 e cs
example : tests check_4e8c88a4fc02_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第十六条（节选）　鼓励兴办各类技术交易中介服务机构，为技术交易提供场所、技术信息、技术论证、技术评估、技术经纪、技术产权交易、技术招标代理等服务。
政策表述与事项
-/
def check_4bb0702fabce_16 : Rule := ⟨"", [.encourage], .none, "兴办各类技术交易中介服务机构，为技术交易提供场所、技术信息、技术论证、技术评估、技术经纪、技术产权交易、技术招标代理等服务"⟩
theorem rule_4bb0702fabce_16 (e : Evidence) (cs : List Claim) :
    review check_4bb0702fabce_16 e cs = .matchesText ↔ applies check_4bb0702fabce_16 e cs :=
  matches_iff check_4bb0702fabce_16 e cs
example : tests check_4bb0702fabce_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第十八条（节选）　鼓励公民采取合法、适当的方式实施见义勇为行为。
政策表述与事项
-/
def check_0f638236db51_18 : Rule := ⟨"", [.encourage], .none, "公民采取合法、适当的方式实施见义勇为行为"⟩
theorem rule_0f638236db51_18 (e : Evidence) (cs : List Claim) :
    review check_0f638236db51_18 e cs = .matchesText ↔ applies check_0f638236db51_18 e cs :=
  matches_iff check_0f638236db51_18 e cs
example : tests check_0f638236db51_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第二十一条（节选）　鼓励公民参加志愿服务活动，加入依法设立的志愿服务组织。
政策表述与事项
-/
def check_0f638236db51_21 : Rule := ⟨"", [.encourage], .none, "公民参加志愿服务活动，加入依法设立的志愿服务组织"⟩
theorem rule_0f638236db51_21 (e : Evidence) (cs : List Claim) :
    review check_0f638236db51_21 e cs = .matchesText ↔ applies check_0f638236db51_21 e cs :=
  matches_iff check_0f638236db51_21 e cs
example : tests check_0f638236db51_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第二十六条（节选）　鼓励单位和个人利用其工作或者营业场所设立爱心服务点，为环卫工人和其他户外工作人员提供便利服务。
政策表述与事项
-/
def check_0f638236db51_26 : Rule := ⟨"", [.encourage], .none, "单位和个人利用其工作或者营业场所设立爱心服务点，为环卫工人和其他户外工作人员提供便利服务"⟩
theorem rule_0f638236db51_26 (e : Evidence) (cs : List Claim) :
    review check_0f638236db51_26 e cs = .matchesText ↔ applies check_0f638236db51_26 e cs :=
  matches_iff check_0f638236db51_26 e cs
example : tests check_0f638236db51_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第二十八条（节选）　鼓励旅游经营者开发利用互联网平台，发展旅游电子商务，提供信息查询、预订、支付和评价等在线服务，提升便利化服务水平。
政策表述与事项
-/
def check_f97717d27600_28 : Rule := ⟨"", [.encourage], .none, "旅游经营者开发利用互联网平台，发展旅游电子商务，提供信息查询、预订、支付和评价等在线服务，提升便利化服务水平"⟩
theorem rule_f97717d27600_28 (e : Evidence) (cs : List Claim) :
    review check_f97717d27600_28 e cs = .matchesText ↔ applies check_f97717d27600_28 e cs :=
  matches_iff check_f97717d27600_28 e cs
example : tests check_f97717d27600_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第十四条（节选）　支持民营企业注册中国地理标志证明商标，申请地理标志保护产品和在境外注册商标。
政策表述与事项
-/
def check_afde33c0db01_14 : Rule := ⟨"", [.support], .none, "民营企业注册中国地理标志证明商标，申请地理标志保护产品和在境外注册商标"⟩
theorem rule_afde33c0db01_14 (e : Evidence) (cs : List Claim) :
    review check_afde33c0db01_14 e cs = .matchesText ↔ applies check_afde33c0db01_14 e cs :=
  matches_iff check_afde33c0db01_14 e cs
example : tests check_afde33c0db01_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第十六条（节选）　支持民营企业在本市投资建设综合性和专业性互联网平台，推动民营企业应用互联网平台实现产业升级。
政策表述与事项
-/
def check_afde33c0db01_16 : Rule := ⟨"", [.support], .none, "民营企业在本市投资建设综合性和专业性互联网平台，推动民营企业应用互联网平台实现产业升级"⟩
theorem rule_afde33c0db01_16 (e : Evidence) (cs : List Claim) :
    review check_afde33c0db01_16 e cs = .matchesText ↔ applies check_afde33c0db01_16 e cs :=
  matches_iff check_afde33c0db01_16 e cs
example : tests check_afde33c0db01_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第二十条（节选）　鼓励银行业金融机构优化对民营企业的授信评价机制，合理提高信用贷款、中长期贷款等产品的比重，合理确定贷款利率、贷款期限、还款方式，开发无还本续贷、循环贷款或者其他创新型续贷等符合民营企业发展需求的创新型融资产品。
政策表述与事项
-/
def check_afde33c0db01_20 : Rule := ⟨"", [.encourage], .none, "银行业金融机构优化对民营企业的授信评价机制，合理提高信用贷款、中长期贷款等产品的比重，合理确定贷款利率、贷款期限、还款方式，开发无还本续贷、循环贷款或者其他创新型续贷等符合民营企业发展需求的创新型融资产品"⟩
theorem rule_afde33c0db01_20 (e : Evidence) (cs : List Claim) :
    review check_afde33c0db01_20 e cs = .matchesText ↔ applies check_afde33c0db01_20 e cs :=
  matches_iff check_afde33c0db01_20 e cs
example : tests check_afde33c0db01_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第三十一条（节选）　倡导个人树立和践行自我健康管理理念，掌握必备的健康知识和健康技能，提高疾病的自我防控意识。
政策表述与事项
-/
def check_1f3345a79058_31 : Rule := ⟨"", [.advocate], .none, "个人树立和践行自我健康管理理念，掌握必备的健康知识和健康技能，提高疾病的自我防控意识"⟩
theorem rule_1f3345a79058_31 (e : Evidence) (cs : List Claim) :
    review check_1f3345a79058_31 e cs = .matchesText ↔ applies check_1f3345a79058_31 e cs :=
  matches_iff check_1f3345a79058_31 e cs
example : tests check_1f3345a79058_31 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第二十六条（节选）　鼓励市场主体以自主申报等形式，向市信用信息共享平台、信用服务机构、行业协会商会或者其他企业事业单位提供资质证照、市场经营、合同履约、社会公益等信用信息。
政策表述与事项
-/
def check_94544702489d_26 : Rule := ⟨"", [.encourage], .none, "市场主体以自主申报等形式，向市信用信息共享平台、信用服务机构、行业协会商会或者其他企业事业单位提供资质证照、市场经营、合同履约、社会公益等信用信息"⟩
theorem rule_94544702489d_26 (e : Evidence) (cs : List Claim) :
    review check_94544702489d_26 e cs = .matchesText ↔ applies check_94544702489d_26 e cs :=
  matches_iff check_94544702489d_26 e cs
example : tests check_94544702489d_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市高水平开放促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
原文节选
第十五条（节选）　鼓励有条件的高等院校与俄罗斯、日韩、欧美等国外高等院校合作，通过合作办学、学科共建、联合培养、师生互访等形式，培养熟悉多门语种、国际法律及贸易规则，适配国际贸易、跨境投资、科技成果转化等重点领域的复合型专业人才。
政策表述与资格
-/
def check_d11c90ac11e8_15 : Rule := ⟨"", [.encourage], .qualification "有条件的", "高等院校与俄罗斯、日韩、欧美等国外高等院校合作，通过合作办学、学科共建、联合培养、师生互访等形式，培养熟悉多门语种、国际法律及贸易规则，适配国际贸易、跨境投资、科技成果转化等重点领域的复合型专业人才"⟩
theorem rule_d11c90ac11e8_15 (e : Evidence) (cs : List Claim) :
    review check_d11c90ac11e8_15 e cs = .matchesText ↔ applies check_d11c90ac11e8_15 e cs :=
  matches_iff check_d11c90ac11e8_15 e cs
example : tests check_d11c90ac11e8_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
