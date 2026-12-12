import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第二十条（节选）　鼓励和支持旅游经营者利用山地户外设施、运动船艇码头、航空飞行营地等建设体育旅游休闲设施，开发体育旅游特色产品。
政策表述与事项
-/
def check_6d8022041311_20 : Rule := ⟨"", [.encourage, .support], .none, "旅游经营者利用山地户外设施、运动船艇码头、航空飞行营地等建设体育旅游休闲设施，开发体育旅游特色产品"⟩
theorem rule_6d8022041311_20 (e : Evidence) (cs : List Claim) :
    review check_6d8022041311_20 e cs = .matchesText ↔ applies check_6d8022041311_20 e cs :=
  matches_iff check_6d8022041311_20 e cs
example : tests check_6d8022041311_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第三十五条（节选）　鼓励和支持吕剧、茂腔、周姑戏等地方戏剧传承和发展，开发特色旅游演艺产品。
政策表述与事项
-/
def check_6d8022041311_35 : Rule := ⟨"", [.encourage, .support], .none, "吕剧、茂腔、周姑戏等地方戏剧传承和发展，开发特色旅游演艺产品"⟩
theorem rule_6d8022041311_35 (e : Evidence) (cs : List Claim) :
    review check_6d8022041311_35 e cs = .matchesText ↔ applies check_6d8022041311_35 e cs :=
  matches_iff check_6d8022041311_35 e cs
example : tests check_6d8022041311_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第四十二条（节选）　倡导市民在旅游旺季合理安排出行时间，错峰游览，优先选择公共交通、步行、骑行等绿色出行方式。
政策表述与事项
-/
def check_6d8022041311_42 : Rule := ⟨"", [.advocate], .none, "市民在旅游旺季合理安排出行时间，错峰游览，优先选择公共交通、步行、骑行等绿色出行方式"⟩
theorem rule_6d8022041311_42 (e : Evidence) (cs : List Claim) :
    review check_6d8022041311_42 e cs = .matchesText ↔ applies check_6d8022041311_42 e cs :=
  matches_iff check_6d8022041311_42 e cs
example : tests check_6d8022041311_42 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第八条（节选）　鼓励国家机关、企事业单位、社会团体、其他组织及个人参与建设和管理全民健身设施，举办全民健身活动，为全民健身活动提供市场化产品和服务，对全民健身事业进行捐赠和赞助。
政策表述与事项
-/
def check_786d8fad970a_8 : Rule := ⟨"", [.encourage], .none, "国家机关、企事业单位、社会团体、其他组织及个人参与建设和管理全民健身设施，举办全民健身活动，为全民健身活动提供市场化产品和服务，对全民健身事业进行捐赠和赞助"⟩
theorem rule_786d8fad970a_8 (e : Evidence) (cs : List Claim) :
    review check_786d8fad970a_8 e cs = .matchesText ↔ applies check_786d8fad970a_8 e cs :=
  matches_iff check_786d8fad970a_8 e cs
example : tests check_786d8fad970a_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第十六条（节选）　鼓励学校建立龙舟、帆船（板）、皮划赛艇、航海航空模型、机器人等体育兴趣组、运动队，利用社会力量开展体育运动技能培训，培养特色体育人才。
政策表述与事项
-/
def check_786d8fad970a_16 : Rule := ⟨"", [.encourage], .none, "学校建立龙舟、帆船（板）、皮划赛艇、航海航空模型、机器人等体育兴趣组、运动队，利用社会力量开展体育运动技能培训，培养特色体育人才"⟩
theorem rule_786d8fad970a_16 (e : Evidence) (cs : List Claim) :
    review check_786d8fad970a_16 e cs = .matchesText ↔ applies check_786d8fad970a_16 e cs :=
  matches_iff check_786d8fad970a_16 e cs
example : tests check_786d8fad970a_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第十九条（节选）　鼓励社会力量利用旧厂房、仓库、老旧商业设施、城市空闲地等闲置资源，因地制宜改建体育设施，按照体育设施设计要求，依法依规调整使用功能、租赁期限、车位配比及消防等土地、规划、设计、建设要求。
政策表述与事项
-/
def check_786d8fad970a_19 : Rule := ⟨"", [.encourage], .none, "社会力量利用旧厂房、仓库、老旧商业设施、城市空闲地等闲置资源，因地制宜改建体育设施，按照体育设施设计要求，依法依规调整使用功能、租赁期限、车位配比及消防等土地、规划、设计、建设要求"⟩
theorem rule_786d8fad970a_19 (e : Evidence) (cs : List Claim) :
    review check_786d8fad970a_19 e cs = .matchesText ↔ applies check_786d8fad970a_19 e cs :=
  matches_iff check_786d8fad970a_19 e cs
example : tests check_786d8fad970a_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第三十二条（节选）　鼓励和引导社会力量开发以智能健身软件、健身在线培训教育等内容为载体的健身休闲服务平台，为公众提供多样化、个性化的智慧体育服务。
政策表述与事项
-/
def check_786d8fad970a_32 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量开发以智能健身软件、健身在线培训教育等内容为载体的健身休闲服务平台，为公众提供多样化、个性化的智慧体育服务"⟩
theorem rule_786d8fad970a_32 (e : Evidence) (cs : List Claim) :
    review check_786d8fad970a_32 e cs = .matchesText ↔ applies check_786d8fad970a_32 e cs :=
  matches_iff check_786d8fad970a_32 e cs
example : tests check_786d8fad970a_32 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第八条（节选）　鼓励和引导社会力量以投资、捐赠、认养和志愿服务等方式，依法参与公园建设、管理和服务。
政策表述与事项
-/
def check_d3134a3c0314_8 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量以投资、捐赠、认养和志愿服务等方式，依法参与公园建设、管理和服务"⟩
theorem rule_d3134a3c0314_8 (e : Evidence) (cs : List Claim) :
    review check_d3134a3c0314_8 e cs = .matchesText ↔ applies check_d3134a3c0314_8 e cs :=
  matches_iff check_d3134a3c0314_8 e cs
example : tests check_d3134a3c0314_8 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第九条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_3d1a6aedcaf1_9 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_3d1a6aedcaf1_9 (e : Evidence) (cs : List Claim) :
    review check_3d1a6aedcaf1_9 e cs = .matchesText ↔ applies check_3d1a6aedcaf1_9 e cs :=
  matches_iff check_3d1a6aedcaf1_9 e cs
example : tests check_3d1a6aedcaf1_9 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第二十条（节选）　鼓励有条件的机关、团体和企业事业单位开放所属场所，为邻近社区的老年人提供就餐休憩、文化娱乐、健身活动等服务。
政策表述与资格
-/
def check_3d1a6aedcaf1_20 : Rule := ⟨"", [.encourage], .qualification "有条件的", "机关、团体和企业事业单位开放所属场所，为邻近社区的老年人提供就餐休憩、文化娱乐、健身活动等服务"⟩
theorem rule_3d1a6aedcaf1_20 (e : Evidence) (cs : List Claim) :
    review check_3d1a6aedcaf1_20 e cs = .matchesText ↔ applies check_3d1a6aedcaf1_20 e cs :=
  matches_iff check_3d1a6aedcaf1_20 e cs
example : tests check_3d1a6aedcaf1_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第二十一条（节选）　鼓励单位和个人利用居住区附近闲置或者低效使用的房屋和设施，依法开展嵌入式养老服务。
政策表述与事项
-/
def check_3d1a6aedcaf1_21 : Rule := ⟨"", [.encourage], .none, "单位和个人利用居住区附近闲置或者低效使用的房屋和设施，依法开展嵌入式养老服务"⟩
theorem rule_3d1a6aedcaf1_21 (e : Evidence) (cs : List Claim) :
    review check_3d1a6aedcaf1_21 e cs = .matchesText ↔ applies check_3d1a6aedcaf1_21 e cs :=
  matches_iff check_3d1a6aedcaf1_21 e cs
example : tests check_3d1a6aedcaf1_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第二十六条（节选）　鼓励国家工作人员和企业事业单位职工、在校学生参加居家养老志愿服务活动，开展结对帮扶等关爱老年人活动。
政策表述与事项
-/
def check_3d1a6aedcaf1_26 : Rule := ⟨"", [.encourage], .none, "国家工作人员和企业事业单位职工、在校学生参加居家养老志愿服务活动，开展结对帮扶等关爱老年人活动"⟩
theorem rule_3d1a6aedcaf1_26 (e : Evidence) (cs : List Claim) :
    review check_3d1a6aedcaf1_26 e cs = .matchesText ↔ applies check_3d1a6aedcaf1_26 e cs :=
  matches_iff check_3d1a6aedcaf1_26 e cs
example : tests check_3d1a6aedcaf1_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第十三条（节选）　鼓励市民和游客参加海岸清洁行动、增殖放流活动和其他爱海护海活动，不捕捞、垂钓增殖放流苗种，保护海洋资源和生态环境。
政策表述与事项
-/
def check_bae0ef3174bd_13 : Rule := ⟨"", [.encourage], .none, "市民和游客参加海岸清洁行动、增殖放流活动和其他爱海护海活动，不捕捞、垂钓增殖放流苗种，保护海洋资源和生态环境"⟩
theorem rule_bae0ef3174bd_13 (e : Evidence) (cs : List Claim) :
    review check_bae0ef3174bd_13 e cs = .matchesText ↔ applies check_bae0ef3174bd_13 e cs :=
  matches_iff check_bae0ef3174bd_13 e cs
example : tests check_bae0ef3174bd_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第三十二条（节选）　鼓励支持文物保护单位、博物馆、文化创意企业等开发文化创意产品，培育以博物馆、纪念馆、文物保护单位作为旅游要素的研学旅行、红色教育等旅游产品和旅游新业态。
政策表述与事项
-/
def check_02008b6a3c1d_32 : Rule := ⟨"", [.encourage, .support], .none, "文物保护单位、博物馆、文化创意企业等开发文化创意产品，培育以博物馆、纪念馆、文物保护单位作为旅游要素的研学旅行、红色教育等旅游产品和旅游新业态"⟩
theorem rule_02008b6a3c1d_32 (e : Evidence) (cs : List Claim) :
    review check_02008b6a3c1d_32 e cs = .matchesText ↔ applies check_02008b6a3c1d_32 e cs :=
  matches_iff check_02008b6a3c1d_32 e cs
example : tests check_02008b6a3c1d_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第九条（节选）　引导、鼓励、支持志愿者和志愿服务组织在开展旅游咨询、游览讲解、文化讲座、礼仪培训等公益服务中传播日照茶文化、普及茶知识。
政策表述与事项
-/
def check_c8919a5c769c_9 : Rule := ⟨"", [.guide, .encourage, .support], .none, "志愿者和志愿服务组织在开展旅游咨询、游览讲解、文化讲座、礼仪培训等公益服务中传播日照茶文化、普及茶知识"⟩
theorem rule_c8919a5c769c_9 (e : Evidence) (cs : List Claim) :
    review check_c8919a5c769c_9 e cs = .matchesText ↔ applies check_c8919a5c769c_9 e cs :=
  matches_iff check_c8919a5c769c_9 e cs
example : tests check_c8919a5c769c_9 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第三十条（节选）　支持茶叶生产经营者构建线上线下相结合的现代营销体系，开展商业模式创新，拓宽销售渠道。
政策表述与事项
-/
def check_c8919a5c769c_30 : Rule := ⟨"", [.support], .none, "茶叶生产经营者构建线上线下相结合的现代营销体系，开展商业模式创新，拓宽销售渠道"⟩
theorem rule_c8919a5c769c_30 (e : Evidence) (cs : List Claim) :
    review check_c8919a5c769c_30 e cs = .matchesText ↔ applies check_c8919a5c769c_30 e cs :=
  matches_iff check_c8919a5c769c_30 e cs
example : tests check_c8919a5c769c_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第三十三条（节选）　支持茶叶企业、合作社通过兼并收购、联合重组及合资合作等方式，整合集聚优化茶产业，推进日照绿茶生产标准化、规模化、集约化发展。
政策表述与事项
-/
def check_c8919a5c769c_33 : Rule := ⟨"", [.support], .none, "茶叶企业、合作社通过兼并收购、联合重组及合资合作等方式，整合集聚优化茶产业，推进日照绿茶生产标准化、规模化、集约化发展"⟩
theorem rule_c8919a5c769c_33 (e : Evidence) (cs : List Claim) :
    review check_c8919a5c769c_33 e cs = .matchesText ↔ applies check_c8919a5c769c_33 e cs :=
  matches_iff check_c8919a5c769c_33 e cs
example : tests check_c8919a5c769c_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第十七条（节选）　鼓励利用待建土地、空闲厂区、边角空地、桥下空间等闲置场所，依法设置临时停车设施，由城市管理主管部门会同自然资源和规划、住房城乡建设、公安机关交通管理等部门会商确定。
政策表述与事项
-/
def check_59751a7ced43_17 : Rule := ⟨"", [.encourage], .none, "利用待建土地、空闲厂区、边角空地、桥下空间等闲置场所，依法设置临时停车设施，由城市管理主管部门会同自然资源和规划、住房城乡建设、公安机关交通管理等部门会商确定"⟩
theorem rule_59751a7ced43_17 (e : Evidence) (cs : List Claim) :
    review check_59751a7ced43_17 e cs = .matchesText ↔ applies check_59751a7ced43_17 e cs :=
  matches_iff check_59751a7ced43_17 e cs
example : tests check_59751a7ced43_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第三十九条（节选）　支持住宅小区业主通过业主大会制定住宅小区停车规约，实现住宅小区停车管理和服务自治。
政策表述与事项
-/
def check_59751a7ced43_39 : Rule := ⟨"", [.support], .none, "住宅小区业主通过业主大会制定住宅小区停车规约，实现住宅小区停车管理和服务自治"⟩
theorem rule_59751a7ced43_39 (e : Evidence) (cs : List Claim) :
    review check_59751a7ced43_39 e cs = .matchesText ↔ applies check_59751a7ced43_39 e cs :=
  matches_iff check_59751a7ced43_39 e cs
example : tests check_59751a7ced43_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第二十九条（节选）　鼓励和支持海洋牧场经营人开展多营养层级综合生态养殖，充分利用海洋牧场空间，提升绿色发展水平。
政策表述与事项
-/
def check_8be92b1744b7_29 : Rule := ⟨"", [.encourage, .support], .none, "海洋牧场经营人开展多营养层级综合生态养殖，充分利用海洋牧场空间，提升绿色发展水平"⟩
theorem rule_8be92b1744b7_29 (e : Evidence) (cs : List Claim) :
    review check_8be92b1744b7_29 e cs = .matchesText ↔ applies check_8be92b1744b7_29 e cs :=
  matches_iff check_8be92b1744b7_29 e cs
example : tests check_8be92b1744b7_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第八条（节选）　鼓励建设单位、业主大会或者业主委员会、物业服务人委托物业服务第三方评估机构，开展物业服务的标准和质量评估等活动。
政策表述与事项
-/
def check_72c390d7a7aa_8 : Rule := ⟨"", [.encourage], .none, "建设单位、业主大会或者业主委员会、物业服务人委托物业服务第三方评估机构，开展物业服务的标准和质量评估等活动"⟩
theorem rule_72c390d7a7aa_8 (e : Evidence) (cs : List Claim) :
    review check_72c390d7a7aa_8 e cs = .matchesText ↔ applies check_72c390d7a7aa_8 e cs :=
  matches_iff check_72c390d7a7aa_8 e cs
example : tests check_72c390d7a7aa_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
