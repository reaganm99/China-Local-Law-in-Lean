import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第二十四条（节选）　支持鼓励社会力量投资、捐赠建设中小学校、幼儿园。
政策表述与事项
-/
def check_8fee1b776d0f_24 : Rule := ⟨"", [.support, .encourage], .none, "社会力量投资、捐赠建设中小学校、幼儿园"⟩
theorem rule_8fee1b776d0f_24 (e : Evidence) (cs : List Claim) :
    review check_8fee1b776d0f_24 e cs = .matchesText ↔ applies check_8fee1b776d0f_24 e cs :=
  matches_iff check_8fee1b776d0f_24 e cs
example : tests check_8fee1b776d0f_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第三十二条（节选）　鼓励科研机构、医疗机构、高等院校、企业等开展运动营养、运动心理、运动康复等全民健身相关领域的科学研究，推广全民健身新项目、新方法，研发全民健身新器材、新材料、新产品，有效发挥科学技术对全民健身事业的推动作用。
政策表述与事项
-/
def check_1191758c33a3_32 : Rule := ⟨"", [.encourage], .none, "科研机构、医疗机构、高等院校、企业等开展运动营养、运动心理、运动康复等全民健身相关领域的科学研究，推广全民健身新项目、新方法，研发全民健身新器材、新材料、新产品，有效发挥科学技术对全民健身事业的推动作用"⟩
theorem rule_1191758c33a3_32 (e : Evidence) (cs : List Claim) :
    review check_1191758c33a3_32 e cs = .matchesText ↔ applies check_1191758c33a3_32 e cs :=
  matches_iff check_1191758c33a3_32 e cs
example : tests check_1191758c33a3_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第三十一条（节选）　鼓励和支持高等院校、中等职业学校以及社会力量开设相关课程，培养专业技术人才。
政策表述与事项
-/
def check_58cdca8ade8f_31 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、中等职业学校以及社会力量开设相关课程，培养专业技术人才"⟩
theorem rule_58cdca8ade8f_31 (e : Evidence) (cs : List Claim) :
    review check_58cdca8ade8f_31 e cs = .matchesText ↔ applies check_58cdca8ade8f_31 e cs :=
  matches_iff check_58cdca8ade8f_31 e cs
example : tests check_58cdca8ade8f_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第四十三条（节选）　鼓励古城内优先发展公共交通，增加公交线网密度，增设公交站点，提高覆盖范围，提升公共交通服务水平。
政策表述与事项
-/
def check_58cdca8ade8f_43 : Rule := ⟨"", [.encourage], .none, "古城内优先发展公共交通，增加公交线网密度，增设公交站点，提高覆盖范围，提升公共交通服务水平"⟩
theorem rule_58cdca8ade8f_43 (e : Evidence) (cs : List Claim) :
    review check_58cdca8ade8f_43 e cs = .matchesText ↔ applies check_58cdca8ade8f_43 e cs :=
  matches_iff check_58cdca8ade8f_43 e cs
example : tests check_58cdca8ade8f_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第四十八条（节选）　鼓励在保护对象保护范围内开展当地传统手工业、特色产品、非物质文化遗产传承和利用等具有地方特色的生产经营活动，严格控制与历史文化名城保护无关的商业开发活动。
政策表述与事项
-/
def check_58cdca8ade8f_48 : Rule := ⟨"", [.encourage], .none, "在保护对象保护范围内开展当地传统手工业、特色产品、非物质文化遗产传承和利用等具有地方特色的生产经营活动，严格控制与历史文化名城保护无关的商业开发活动"⟩
theorem rule_58cdca8ade8f_48 (e : Evidence) (cs : List Claim) :
    review check_58cdca8ade8f_48 e cs = .matchesText ↔ applies check_58cdca8ade8f_48 e cs :=
  matches_iff check_58cdca8ade8f_48 e cs
example : tests check_58cdca8ade8f_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第五十条（节选）　鼓励保护对象保护范围内原住居民在原地居住，延续传统生活方式，利用自有资产依法从事与历史文化名城保护相适应的经营活动。
政策表述与事项
-/
def check_58cdca8ade8f_50 : Rule := ⟨"", [.encourage], .none, "保护对象保护范围内原住居民在原地居住，延续传统生活方式，利用自有资产依法从事与历史文化名城保护相适应的经营活动"⟩
theorem rule_58cdca8ade8f_50 (e : Evidence) (cs : List Claim) :
    review check_58cdca8ade8f_50 e cs = .matchesText ↔ applies check_58cdca8ade8f_50 e cs :=
  matches_iff check_58cdca8ade8f_50 e cs
example : tests check_58cdca8ade8f_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第六条（节选）　鼓励城市公共汽车客运企业实行规模化、集约化经营,推广新技术、新能源、新装备，加强现代信息技术在城市公共汽车客运服务和管理方面的应用。
政策表述与事项
-/
def check_5d78b5f33c4b_6 : Rule := ⟨"", [.encourage], .none, "城市公共汽车客运企业实行规模化、集约化经营,推广新技术、新能源、新装备，加强现代信息技术在城市公共汽车客运服务和管理方面的应用"⟩
theorem rule_5d78b5f33c4b_6 (e : Evidence) (cs : List Claim) :
    review check_5d78b5f33c4b_6 e cs = .matchesText ↔ applies check_5d78b5f33c4b_6 e cs :=
  matches_iff check_5d78b5f33c4b_6 e cs
example : tests check_5d78b5f33c4b_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第十七条（节选）　鼓励在城市主要街道设置电子站牌，并根据条件逐步扩展到其他街道，方便公众出行需求。
政策表述与事项
-/
def check_5d78b5f33c4b_17 : Rule := ⟨"", [.encourage], .none, "在城市主要街道设置电子站牌，并根据条件逐步扩展到其他街道，方便公众出行需求"⟩
theorem rule_5d78b5f33c4b_17 (e : Evidence) (cs : List Claim) :
    review check_5d78b5f33c4b_17 e cs = .matchesText ↔ applies check_5d78b5f33c4b_17 e cs :=
  matches_iff check_5d78b5f33c4b_17 e cs
example : tests check_5d78b5f33c4b_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第八条（节选）　鼓励单位和个人以投资、捐资、认养、认建、植树纪念等形式，参与城市园林绿化建设和养护。
政策表述与事项
-/
def check_c0c1300d0bb2_8 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、捐资、认养、认建、植树纪念等形式，参与城市园林绿化建设和养护"⟩
theorem rule_c0c1300d0bb2_8 (e : Evidence) (cs : List Claim) :
    review check_c0c1300d0bb2_8 e cs = .matchesText ↔ applies check_c0c1300d0bb2_8 e cs :=
  matches_iff check_c0c1300d0bb2_8 e cs
example : tests check_c0c1300d0bb2_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第三十条（节选）　鼓励有关行业部门探索创新、有效、适用的技术和管理措施，以适应城市更新需求为重点，补充完善各类行业用地标准以及消防、人防、市政等工程技术标准和规范。
政策表述与事项
-/
def check_37a0abc9ece6_30 : Rule := ⟨"", [.encourage], .none, "有关行业部门探索创新、有效、适用的技术和管理措施，以适应城市更新需求为重点，补充完善各类行业用地标准以及消防、人防、市政等工程技术标准和规范"⟩
theorem rule_37a0abc9ece6_30 (e : Evidence) (cs : List Claim) :
    review check_37a0abc9ece6_30 e cs = .matchesText ↔ applies check_37a0abc9ece6_30 e cs :=
  matches_iff check_37a0abc9ece6_30 e cs
example : tests check_37a0abc9ece6_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第三十七条（节选）　鼓励在符合控制性详细规划的前提下，采取分层开发的方式，合理利用地上、地下空间补充建设城市公共服务设施，并依法办理不动产登记。
政策表述与事项
-/
def check_37a0abc9ece6_37 : Rule := ⟨"", [.encourage], .none, "在符合控制性详细规划的前提下，采取分层开发的方式，合理利用地上、地下空间补充建设城市公共服务设施，并依法办理不动产登记"⟩
theorem rule_37a0abc9ece6_37 (e : Evidence) (cs : List Claim) :
    review check_37a0abc9ece6_37 e cs = .matchesText ↔ applies check_37a0abc9ece6_37 e cs :=
  matches_iff check_37a0abc9ece6_37 e cs
example : tests check_37a0abc9ece6_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第八条（节选）　鼓励公民主动采取低碳、节俭、绿色的生活方式，减少一次性消费品的使用，积极参与减少大气污染物排放的活动。
政策表述与事项
-/
def check_a1c784951de7_8 : Rule := ⟨"", [.encourage], .none, "公民主动采取低碳、节俭、绿色的生活方式，减少一次性消费品的使用，积极参与减少大气污染物排放的活动"⟩
theorem rule_a1c784951de7_8 (e : Evidence) (cs : List Claim) :
    review check_a1c784951de7_8 e cs = .matchesText ↔ applies check_a1c784951de7_8 e cs :=
  matches_iff check_a1c784951de7_8 e cs
example : tests check_a1c784951de7_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第三十一条（节选）　鼓励全民植绿增绿，提高森林覆盖率和城市绿地面积。
政策表述与事项
-/
def check_a1c784951de7_31 : Rule := ⟨"", [.encourage], .none, "全民植绿增绿，提高森林覆盖率和城市绿地面积"⟩
theorem rule_a1c784951de7_31 (e : Evidence) (cs : List Claim) :
    review check_a1c784951de7_31 e cs = .matchesText ↔ applies check_a1c784951de7_31 e cs :=
  matches_iff check_a1c784951de7_31 e cs
example : tests check_a1c784951de7_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第二十六条（节选）　鼓励和支持定窑陶瓷文创产品的研发和创意设计，加强各类工艺、美术、设计等相关专业人才与陶瓷企业的产学研联合，通过融合现代技术、现代设计和其他工艺美术技艺等方法，促进保定地方特色历史文化和科技、时尚等现代元素融入陶瓷产品。
政策表述与事项
-/
def check_269d24d62c1c_26 : Rule := ⟨"", [.encourage, .support], .none, "定窑陶瓷文创产品的研发和创意设计，加强各类工艺、美术、设计等相关专业人才与陶瓷企业的产学研联合，通过融合现代技术、现代设计和其他工艺美术技艺等方法，促进保定地方特色历史文化和科技、时尚等现代元素融入陶瓷产品"⟩
theorem rule_269d24d62c1c_26 (e : Evidence) (cs : List Claim) :
    review check_269d24d62c1c_26 e cs = .matchesText ↔ applies check_269d24d62c1c_26 e cs :=
  matches_iff check_269d24d62c1c_26 e cs
example : tests check_269d24d62c1c_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第七条（节选）　支持经营快递业务的企业依法利用城郊结合地区的旧厂房、仓库、闲置土地等场地，在符合国土空间规划的条件下，建设快递经营所需的集散、分拣中心。
政策表述与事项
-/
def check_21a3c99fbc5d_7 : Rule := ⟨"", [.support], .none, "经营快递业务的企业依法利用城郊结合地区的旧厂房、仓库、闲置土地等场地，在符合国土空间规划的条件下，建设快递经营所需的集散、分拣中心"⟩
theorem rule_21a3c99fbc5d_7 (e : Evidence) (cs : List Claim) :
    review check_21a3c99fbc5d_7 e cs = .matchesText ↔ applies check_21a3c99fbc5d_7 e cs :=
  matches_iff check_21a3c99fbc5d_7 e cs
example : tests check_21a3c99fbc5d_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第十条（节选）　鼓励经营快递业务的企业在社区、住宅小区、村庄设置智能快件箱，提供快递末端服务。
政策表述与事项
-/
def check_21a3c99fbc5d_10 : Rule := ⟨"", [.encourage], .none, "经营快递业务的企业在社区、住宅小区、村庄设置智能快件箱，提供快递末端服务"⟩
theorem rule_21a3c99fbc5d_10 (e : Evidence) (cs : List Claim) :
    review check_21a3c99fbc5d_10 e cs = .matchesText ↔ applies check_21a3c99fbc5d_10 e cs :=
  matches_iff check_21a3c99fbc5d_10 e cs
example : tests check_21a3c99fbc5d_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第十一条（节选）　鼓励多个经营快递业务的企业共享末端服务设施，为用户提供便捷的快递末端服务。
政策表述与事项
-/
def check_21a3c99fbc5d_11 : Rule := ⟨"", [.encourage], .none, "多个经营快递业务的企业共享末端服务设施，为用户提供便捷的快递末端服务"⟩
theorem rule_21a3c99fbc5d_11 (e : Evidence) (cs : List Claim) :
    review check_21a3c99fbc5d_11 e cs = .matchesText ↔ applies check_21a3c99fbc5d_11 e cs :=
  matches_iff check_21a3c99fbc5d_11 e cs
example : tests check_21a3c99fbc5d_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第二十七条（节选）　鼓励、支持、引导国家机关、人民团体、企事业单位和社会组织在本单位通过设置文明行为宣传栏、荣誉墙、提示牌等方式参与文明行为宣传。
政策表述与事项
-/
def check_2d968b67fcb9_27 : Rule := ⟨"", [.encourage, .support, .guide], .none, "国家机关、人民团体、企事业单位和社会组织在本单位通过设置文明行为宣传栏、荣誉墙、提示牌等方式参与文明行为宣传"⟩
theorem rule_2d968b67fcb9_27 (e : Evidence) (cs : List Claim) :
    review check_2d968b67fcb9_27 e cs = .matchesText ↔ applies check_2d968b67fcb9_27 e cs :=
  matches_iff check_2d968b67fcb9_27 e cs
example : tests check_2d968b67fcb9_27 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第六条（节选）　鼓励和支持生态环境保护科学技术研究，推广应用先进适用的技术、设备，推进生态环境保护产业发展。
政策表述与事项
-/
def check_78435a9a53f3_6 : Rule := ⟨"", [.encourage, .support], .none, "生态环境保护科学技术研究，推广应用先进适用的技术、设备，推进生态环境保护产业发展"⟩
theorem rule_78435a9a53f3_6 (e : Evidence) (cs : List Claim) :
    review check_78435a9a53f3_6 e cs = .matchesText ↔ applies check_78435a9a53f3_6 e cs :=
  matches_iff check_78435a9a53f3_6 e cs
example : tests check_78435a9a53f3_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第六条（节选）　鼓励行业组织与职业学校共建实习实训基地、教师培训基地等，带动和帮助中小微企业参与职业教育产教融合。
政策表述与事项
-/
def check_47a37fefe171_6 : Rule := ⟨"", [.encourage], .none, "行业组织与职业学校共建实习实训基地、教师培训基地等，带动和帮助中小微企业参与职业教育产教融合"⟩
theorem rule_47a37fefe171_6 (e : Evidence) (cs : List Claim) :
    review check_47a37fefe171_6 e cs = .matchesText ↔ applies check_47a37fefe171_6 e cs :=
  matches_iff check_47a37fefe171_6 e cs
example : tests check_47a37fefe171_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第十七条（节选）　鼓励行业主管部门、群团组织、行业协会、企业及社会各方面力量，以多种方式对高素质技术技能人才进行奖励。
政策表述与事项
-/
def check_47a37fefe171_17 : Rule := ⟨"", [.encourage], .none, "行业主管部门、群团组织、行业协会、企业及社会各方面力量，以多种方式对高素质技术技能人才进行奖励"⟩
theorem rule_47a37fefe171_17 (e : Evidence) (cs : List Claim) :
    review check_47a37fefe171_17 e cs = .matchesText ↔ applies check_47a37fefe171_17 e cs :=
  matches_iff check_47a37fefe171_17 e cs
example : tests check_47a37fefe171_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
