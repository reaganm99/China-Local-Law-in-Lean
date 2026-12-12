import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第二十四条（节选）　鼓励和支持普通、职业院校（含技工院校）与企业联合开展职业教育和技能培训，深化产教研融合，开展订单式培训、定向培训、定岗培训。
政策表述与事项
-/
def check_0d0b2a2cfba9_24 : Rule := ⟨"", [.encourage, .support], .none, "普通、职业院校（含技工院校）与企业联合开展职业教育和技能培训，深化产教研融合，开展订单式培训、定向培训、定岗培训"⟩
theorem rule_0d0b2a2cfba9_24 (e : Evidence) (cs : List Claim) :
    review check_0d0b2a2cfba9_24 e cs = .matchesText ↔ applies check_0d0b2a2cfba9_24 e cs :=
  matches_iff check_0d0b2a2cfba9_24 e cs
example : tests check_0d0b2a2cfba9_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第十二条（节选）　鼓励金融机构创新金融产品和服务，开展创新创业风险投资、知识产权质押贷款、股权质押贷款以及利率优惠的中长期信贷等业务。
政策表述与事项
-/
def check_ca920355f6b8_12 : Rule := ⟨"", [.encourage], .none, "金融机构创新金融产品和服务，开展创新创业风险投资、知识产权质押贷款、股权质押贷款以及利率优惠的中长期信贷等业务"⟩
theorem rule_ca920355f6b8_12 (e : Evidence) (cs : List Claim) :
    review check_ca920355f6b8_12 e cs = .matchesText ↔ applies check_ca920355f6b8_12 e cs :=
  matches_iff check_ca920355f6b8_12 e cs
example : tests check_ca920355f6b8_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第二十八条（节选）　鼓励、引导创新创业主体发展康养产业，依托特色中医药、特色旅游、客家文化等资源，开发医养旅居、中医药养生、绿色保健食品等康养产品和项目。
政策表述与事项
-/
def check_ca920355f6b8_28 : Rule := ⟨"", [.encourage, .guide], .none, "创新创业主体发展康养产业，依托特色中医药、特色旅游、客家文化等资源，开发医养旅居、中医药养生、绿色保健食品等康养产品和项目"⟩
theorem rule_ca920355f6b8_28 (e : Evidence) (cs : List Claim) :
    review check_ca920355f6b8_28 e cs = .matchesText ↔ applies check_ca920355f6b8_28 e cs :=
  matches_iff check_ca920355f6b8_28 e cs
example : tests check_ca920355f6b8_28 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第四十九条（节选）　鼓励机关团体、企事业单位、宾馆、酒楼、商场等内设公共厕所向公众开放，服务社会。
政策表述与事项
-/
def check_e4f9fb83b21e_49 : Rule := ⟨"", [.encourage], .none, "机关团体、企事业单位、宾馆、酒楼、商场等内设公共厕所向公众开放，服务社会"⟩
theorem rule_e4f9fb83b21e_49 (e : Evidence) (cs : List Claim) :
    review check_e4f9fb83b21e_49 e cs = .matchesText ↔ applies check_e4f9fb83b21e_49 e cs :=
  matches_iff check_e4f9fb83b21e_49 e cs
example : tests check_e4f9fb83b21e_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第三十四条（节选）　鼓励和引导客家围龙屋资源集中的地区，整合客家围龙屋资源，进行集中连片保护和统一利用。
政策表述与事项
-/
def check_45641bf89798_34 : Rule := ⟨"", [.encourage, .guide], .none, "客家围龙屋资源集中的地区，整合客家围龙屋资源，进行集中连片保护和统一利用"⟩
theorem rule_45641bf89798_34 (e : Evidence) (cs : List Claim) :
    review check_45641bf89798_34 e cs = .matchesText ↔ applies check_45641bf89798_34 e cs :=
  matches_iff check_45641bf89798_34 e cs
example : tests check_45641bf89798_34 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第七条（节选）　鼓励和支持相关行业协会、客家菜企业和教学科研机构对客家菜民风民俗、民间传说、名人典故等文化遗产开展调查、整理和研究工作，对具有独特历史意义的客家菜濒危品牌和制作技艺实施抢救措施，挖掘客家菜传承中原饮食文化、体现客家人迁徙历史、药食同源等文化内涵，讲好客家菜故事。
政策表述与事项
-/
def check_825d5d748cb5_7 : Rule := ⟨"", [.encourage, .support], .none, "相关行业协会、客家菜企业和教学科研机构对客家菜民风民俗、民间传说、名人典故等文化遗产开展调查、整理和研究工作，对具有独特历史意义的客家菜濒危品牌和制作技艺实施抢救措施，挖掘客家菜传承中原饮食文化、体现客家人迁徙历史、药食同源等文化内涵，讲好客家菜故事"⟩
theorem rule_825d5d748cb5_7 (e : Evidence) (cs : List Claim) :
    review check_825d5d748cb5_7 e cs = .matchesText ↔ applies check_825d5d748cb5_7 e cs :=
  matches_iff check_825d5d748cb5_7 e cs
example : tests check_825d5d748cb5_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第八条（节选）　鼓励和支持老字号客家菜企业以及其他客家菜企业运用前沿技术提高产品质量和工艺水平，通过菜品设计、店堂设计和管理规范化等方式，健全现代企业管理制度。
政策表述与事项
-/
def check_825d5d748cb5_8 : Rule := ⟨"", [.encourage, .support], .none, "老字号客家菜企业以及其他客家菜企业运用前沿技术提高产品质量和工艺水平，通过菜品设计、店堂设计和管理规范化等方式，健全现代企业管理制度"⟩
theorem rule_825d5d748cb5_8 (e : Evidence) (cs : List Claim) :
    review check_825d5d748cb5_8 e cs = .matchesText ↔ applies check_825d5d748cb5_8 e cs :=
  matches_iff check_825d5d748cb5_8 e cs
example : tests check_825d5d748cb5_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第十四条（节选）　鼓励和支持美食街（广场）、美食镇（村）与客家菜非物质文化遗产代表性项目的保护单位和代表性传承人合作，开展客家菜传统制作技艺、民俗的传承传播工作，推动客家菜名菜体验店、客家菜饮食文化体验场所的发展。
政策表述与事项
-/
def check_825d5d748cb5_14 : Rule := ⟨"", [.encourage, .support], .none, "美食街（广场）、美食镇（村）与客家菜非物质文化遗产代表性项目的保护单位和代表性传承人合作，开展客家菜传统制作技艺、民俗的传承传播工作，推动客家菜名菜体验店、客家菜饮食文化体验场所的发展"⟩
theorem rule_825d5d748cb5_14 (e : Evidence) (cs : List Claim) :
    review check_825d5d748cb5_14 e cs = .matchesText ↔ applies check_825d5d748cb5_14 e cs :=
  matches_iff check_825d5d748cb5_14 e cs
example : tests check_825d5d748cb5_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第十六条（节选）　鼓励和支持普通高校、职业学校（含技工院校）利用中国客家菜研发培训基地，推动在人才培养、人才引进、校企合作、创新研发等方面的建设，培养理论与实际操作兼具的客家菜产业人才。
政策表述与事项
-/
def check_825d5d748cb5_16 : Rule := ⟨"", [.encourage, .support], .none, "普通高校、职业学校（含技工院校）利用中国客家菜研发培训基地，推动在人才培养、人才引进、校企合作、创新研发等方面的建设，培养理论与实际操作兼具的客家菜产业人才"⟩
theorem rule_825d5d748cb5_16 (e : Evidence) (cs : List Claim) :
    review check_825d5d748cb5_16 e cs = .matchesText ↔ applies check_825d5d748cb5_16 e cs :=
  matches_iff check_825d5d748cb5_16 e cs
example : tests check_825d5d748cb5_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第七条（节选）　支持村（居）民委员会通过组织召开村（居）民会议、村（居）民代表会议，按照一事一议的方式，将人员转移避险等方面的暴雨灾害防御要求纳入村规民约、居民公约。
政策表述与事项
-/
def check_4ea2c4fcaf04_7 : Rule := ⟨"", [.support], .none, "村（居）民委员会通过组织召开村（居）民会议、村（居）民代表会议，按照一事一议的方式，将人员转移避险等方面的暴雨灾害防御要求纳入村规民约、居民公约"⟩
theorem rule_4ea2c4fcaf04_7 (e : Evidence) (cs : List Claim) :
    review check_4ea2c4fcaf04_7 e cs = .matchesText ↔ applies check_4ea2c4fcaf04_7 e cs :=
  matches_iff check_4ea2c4fcaf04_7 e cs
example : tests check_4ea2c4fcaf04_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第三十一条（节选）　鼓励和支持社会力量开展暴雨灾害预警与响应相关科技创新、产品研发，参与有关设施设备建设。
政策表述与事项
-/
def check_4ea2c4fcaf04_31 : Rule := ⟨"", [.encourage, .support], .none, "社会力量开展暴雨灾害预警与响应相关科技创新、产品研发，参与有关设施设备建设"⟩
theorem rule_4ea2c4fcaf04_31 (e : Evidence) (cs : List Claim) :
    review check_4ea2c4fcaf04_31 e cs = .matchesText ↔ applies check_4ea2c4fcaf04_31 e cs :=
  matches_iff check_4ea2c4fcaf04_31 e cs
example : tests check_4ea2c4fcaf04_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第十九条（节选）　鼓励社会足球青训机构组建适龄梯队参加青少年足球赛事，畅通青少年球员进入专业足球、职业足球的转会通道。
政策表述与事项
-/
def check_3a98f472df22_19 : Rule := ⟨"", [.encourage], .none, "社会足球青训机构组建适龄梯队参加青少年足球赛事，畅通青少年球员进入专业足球、职业足球的转会通道"⟩
theorem rule_3a98f472df22_19 (e : Evidence) (cs : List Claim) :
    review check_3a98f472df22_19 e cs = .matchesText ↔ applies check_3a98f472df22_19 e cs :=
  matches_iff check_3a98f472df22_19 e cs
example : tests check_3a98f472df22_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第二十二条（节选）　支持纳入升学保障体系的初中学校、高中学校探索组建足球特色班，选拔优秀球员进校就读和训练。
政策表述与事项
-/
def check_3a98f472df22_22 : Rule := ⟨"", [.support], .none, "纳入升学保障体系的初中学校、高中学校探索组建足球特色班，选拔优秀球员进校就读和训练"⟩
theorem rule_3a98f472df22_22 (e : Evidence) (cs : List Claim) :
    review check_3a98f472df22_22 e cs = .matchesText ↔ applies check_3a98f472df22_22 e cs :=
  matches_iff check_3a98f472df22_22 e cs
example : tests check_3a98f472df22_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第三十四条（节选）　鼓励挖掘现有城乡空闲建设用地的空间资源，结合人居环境整治等城乡更新工作，利用公园、商圈、景区等场地，建设三人制以上足球场地或者足球角落。
政策表述与事项
-/
def check_3a98f472df22_34 : Rule := ⟨"", [.encourage], .none, "挖掘现有城乡空闲建设用地的空间资源，结合人居环境整治等城乡更新工作，利用公园、商圈、景区等场地，建设三人制以上足球场地或者足球角落"⟩
theorem rule_3a98f472df22_34 (e : Evidence) (cs : List Claim) :
    review check_3a98f472df22_34 e cs = .matchesText ↔ applies check_3a98f472df22_34 e cs :=
  matches_iff check_3a98f472df22_34 e cs
example : tests check_3a98f472df22_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第三十六条（节选）　鼓励国家机关、人民团体、企业事业单位和其他社会组织等主体利用所属场地条件配建三人制以上足球场地，并向青少年开放。
政策表述与事项
-/
def check_3a98f472df22_36 : Rule := ⟨"", [.encourage], .none, "国家机关、人民团体、企业事业单位和其他社会组织等主体利用所属场地条件配建三人制以上足球场地，并向青少年开放"⟩
theorem rule_3a98f472df22_36 (e : Evidence) (cs : List Claim) :
    review check_3a98f472df22_36 e cs = .matchesText ↔ applies check_3a98f472df22_36 e cs :=
  matches_iff check_3a98f472df22_36 e cs
example : tests check_3a98f472df22_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第四十一条（节选）　鼓励足球场地运营单位建立同城或者跨城约战平台，推动社会足球俱乐部以及各类足球队伍之间经常性开展比赛。
政策表述与事项
-/
def check_3a98f472df22_41 : Rule := ⟨"", [.encourage], .none, "足球场地运营单位建立同城或者跨城约战平台，推动社会足球俱乐部以及各类足球队伍之间经常性开展比赛"⟩
theorem rule_3a98f472df22_41 (e : Evidence) (cs : List Claim) :
    review check_3a98f472df22_41 e cs = .matchesText ↔ applies check_3a98f472df22_41 e cs :=
  matches_iff check_3a98f472df22_41 e cs
example : tests check_3a98f472df22_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第四十三条（节选）　鼓励企业事业单位和其他社会组织按照规定采取面试、专业技能考察考评等方式，为足球行业相关人员就业提供绿色通道。
政策表述与事项
-/
def check_3a98f472df22_43 : Rule := ⟨"", [.encourage], .none, "企业事业单位和其他社会组织按照规定采取面试、专业技能考察考评等方式，为足球行业相关人员就业提供绿色通道"⟩
theorem rule_3a98f472df22_43 (e : Evidence) (cs : List Claim) :
    review check_3a98f472df22_43 e cs = .matchesText ↔ applies check_3a98f472df22_43 e cs :=
  matches_iff check_3a98f472df22_43 e cs
example : tests check_3a98f472df22_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
