import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第三十四条（节选）　物业服务人应当在物业区域内显著位置和物业管理综合信息平台公示并及时更新下列事项：（一）物业服务项目负责人的基本情况、联系方式、物业服务投诉电话；（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
列举前两项分别核对
-/
def check_2c1429b4073b_34 : Rule :=
  ⟨"物业服务人应当在物业区域内显著位置和物业管理综合信息平台公示并及时更新下列事项", .must, "物业服务项目负责人的基本情况、联系方式、物业服务投诉电话", "物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等"⟩
theorem rule_2c1429b4073b_34 (e : Evidence) (i : Position) :
    review check_2c1429b4073b_34 e i = .fulfilled ↔
    e.applies check_2c1429b4073b_34 i (words check_2c1429b4073b_34 i) = .yes ∧
    e.fact check_2c1429b4073b_34 i (words check_2c1429b4073b_34 i) = .yes :=
  positive_iff check_2c1429b4073b_34 e i
example : tests check_2c1429b4073b_34 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第三条（节选）　具体包括：（一）恐龙化石（含恐龙骨骼化石、恐龙蛋化石等恐龙实体化石和恐龙遗迹化石）；（二）含有恐龙化石的地层剖面；
列举前两项归类核对
-/
def check_3641c42cccde_3 : Rule :=
  ⟨"具体包括", .member, "恐龙化石（含恐龙骨骼化石、恐龙蛋化石等恐龙实体化石和恐龙遗迹化石）", "含有恐龙化石的地层剖面"⟩
theorem rule_3641c42cccde_3 (e : Evidence) (i : Position) :
    review check_3641c42cccde_3 e i = .listed ↔
    e.applies check_3641c42cccde_3 i (words check_3641c42cccde_3 i) = .yes ∧
    e.fact check_3641c42cccde_3 i (words check_3641c42cccde_3 i) = .yes :=
  positive_iff check_3641c42cccde_3 e i
example : tests check_3641c42cccde_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第十九条（节选）　湖北青龙山恐龙蛋化石群国家级自然保护区管理机构履行以下主要职责：（一）贯彻执行有关地质遗迹保护的法律法规和方针政策；（二）制定保护区管理制度，管理在保护区内从事的各项活动，包括开展有关科研、教学、旅游等活动；
列举前两项归类核对
-/
def check_3641c42cccde_19 : Rule :=
  ⟨"湖北青龙山恐龙蛋化石群国家级自然保护区管理机构履行以下主要职责", .member, "贯彻执行有关地质遗迹保护的法律法规和方针政策", "制定保护区管理制度，管理在保护区内从事的各项活动，包括开展有关科研、教学、旅游等活动"⟩
theorem rule_3641c42cccde_19 (e : Evidence) (i : Position) :
    review check_3641c42cccde_19 e i = .listed ↔
    e.applies check_3641c42cccde_19 i (words check_3641c42cccde_19 i) = .yes ∧
    e.fact check_3641c42cccde_19 i (words check_3641c42cccde_19 i) = .yes :=
  positive_iff check_3641c42cccde_19 e i
example : tests check_3641c42cccde_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第十四条（节选）　工程施工应当符合下列扬尘污染防治要求：（一）在工地周边按照规范要求设置硬质密闭围挡（墙）并进行维护；（二）土石方作业应当分段开挖，采取有效的防尘抑尘措施，对裸露的山体、土地和物料进行覆盖；
列举前两项分别核对
-/
def check_9ac9a2dbc9d8_14 : Rule :=
  ⟨"工程施工应当符合下列扬尘污染防治要求", .must, "在工地周边按照规范要求设置硬质密闭围挡（墙）并进行维护", "土石方作业应当分段开挖，采取有效的防尘抑尘措施，对裸露的山体、土地和物料进行覆盖"⟩
theorem rule_9ac9a2dbc9d8_14 (e : Evidence) (i : Position) :
    review check_9ac9a2dbc9d8_14 e i = .fulfilled ↔
    e.applies check_9ac9a2dbc9d8_14 i (words check_9ac9a2dbc9d8_14 i) = .yes ∧
    e.fact check_9ac9a2dbc9d8_14 i (words check_9ac9a2dbc9d8_14 i) = .yes :=
  positive_iff check_9ac9a2dbc9d8_14 e i
example : tests check_9ac9a2dbc9d8_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第八条（节选）　禁止绿松石采矿权人实施以下行为：（一）非法转让绿松石采矿权；（二）超过批准的期限开采绿松石资源；
列举前两项禁止核对
-/
def check_b0528f446874_8 : Rule :=
  ⟨"禁止绿松石采矿权人实施以下行为", .ban, "非法转让绿松石采矿权", "超过批准的期限开采绿松石资源"⟩
theorem rule_b0528f446874_8 (e : Evidence) (i : Position) :
    review check_b0528f446874_8 e i = .prohibited ↔
    e.applies check_b0528f446874_8 i (words check_b0528f446874_8 i) = .yes ∧
    e.fact check_b0528f446874_8 i (words check_b0528f446874_8 i) = .yes :=
  positive_iff check_b0528f446874_8 e i
example : tests check_b0528f446874_8 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
