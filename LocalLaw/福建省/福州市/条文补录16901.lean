import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第十八条（节选）　清扫、保洁实行划片包干、分工负责的制度：（一）城市市区主次干道由环境卫生管理部门负责组织清扫、保洁；（二）小街巷及居民生活区、住宅小区分别由街道办事处、镇人民政府或者社区居民委员会、村民委员会、物业管理单位负责组织清扫、保洁；
按共同前提逐项核对前两项归属
-/
def check_37220ab34002_18 : Rule :=
  ⟨"清扫、保洁实行划片包干、分工负责的制度", .member, "城市市区主次干道由环境卫生管理部门负责组织清扫、保洁", "小街巷及居民生活区、住宅小区分别由街道办事处、镇人民政府或者社区居民委员会、村民委员会、物业管理单位负责组织清扫、保洁"⟩
theorem rule_37220ab34002_18 (e : Evidence) (i : Position) :
    review check_37220ab34002_18 e i = .listed ↔
    e.applies check_37220ab34002_18 i (words check_37220ab34002_18 i) = .yes ∧
    e.fact check_37220ab34002_18 i (words check_37220ab34002_18 i) = .yes :=
  positive_iff check_37220ab34002_18 e i
example : tests check_37220ab34002_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第二十一条（节选）　下列建筑或者场所不得用于居住：（一）生产、储存、经营易燃易爆危险品的建筑；（二）厂房、仓库、集贸市场、商场和公共娱乐场所；
按共同前提逐项核对前两项归属
-/
def check_31bbeea1599a_21 : Rule :=
  ⟨"下列建筑或者场所不得用于居住", .member, "生产、储存、经营易燃易爆危险品的建筑", "厂房、仓库、集贸市场、商场和公共娱乐场所"⟩
theorem rule_31bbeea1599a_21 (e : Evidence) (i : Position) :
    review check_31bbeea1599a_21 e i = .listed ↔
    e.applies check_31bbeea1599a_21 i (words check_31bbeea1599a_21 i) = .yes ∧
    e.fact check_31bbeea1599a_21 i (words check_31bbeea1599a_21 i) = .yes :=
  positive_iff check_31bbeea1599a_21 e i
example : tests check_31bbeea1599a_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第十二条（节选）　市、县（市、区）人民政府对代表性项目实行分级保护：（一）对国家级、省级代表性项目，应当编制专项保护规划，设立展示场所、传承基地，为代表性传承人开展保护、研究、传承和展示活动提供便利条件；（二）对市、县（市、区）级代表性项目和代表性传承人，按照本级保护规划实行保护。
按共同前提逐项核对前两项归属
-/
def check_f3a21e21da68_12 : Rule :=
  ⟨"市、县（市、区）人民政府对代表性项目实行分级保护", .member, "对国家级、省级代表性项目，应当编制专项保护规划，设立展示场所、传承基地，为代表性传承人开展保护、研究、传承和展示活动提供便利条件", "对市、县（市、区）级代表性项目和代表性传承人，按照本级保护规划实行保护"⟩
theorem rule_f3a21e21da68_12 (e : Evidence) (i : Position) :
    review check_f3a21e21da68_12 e i = .listed ↔
    e.applies check_f3a21e21da68_12 i (words check_f3a21e21da68_12 i) = .yes ∧
    e.fact check_f3a21e21da68_12 i (words check_f3a21e21da68_12 i) = .yes :=
  positive_iff check_f3a21e21da68_12 e i
example : tests check_f3a21e21da68_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第十三条（节选）　市、县（市、区）人民政府应当根据非物质文化遗产的属性、特点以及存续状况，对代表性项目实行分类保护：（一）对客观存续条件已经消失或者基本消失的代表性项目，应当组织调查，收集相关资料和实物，建立文字、图片、音像等资料档案库，实行记忆性保护；（二）对濒临消失的、活态传承较为困难的代表性项目，应当制定抢救保护方案，优先安排抢救性保护所需经费以及技艺展示场所，安排或者招募人员学艺，及时收集相关资料和实物，建立档案，实行抢救性保护；
按共同前提逐项核对前两项归属
-/
def check_f3a21e21da68_13 : Rule :=
  ⟨"市、县（市、区）人民政府应当根据非物质文化遗产的属性、特点以及存续状况，对代表性项目实行分类保护", .member, "对客观存续条件已经消失或者基本消失的代表性项目，应当组织调查，收集相关资料和实物，建立文字、图片、音像等资料档案库，实行记忆性保护", "对濒临消失的、活态传承较为困难的代表性项目，应当制定抢救保护方案，优先安排抢救性保护所需经费以及技艺展示场所，安排或者招募人员学艺，及时收集相关资料和实物，建立档案，实行抢救性保护"⟩
theorem rule_f3a21e21da68_13 (e : Evidence) (i : Position) :
    review check_f3a21e21da68_13 e i = .listed ↔
    e.applies check_f3a21e21da68_13 i (words check_f3a21e21da68_13 i) = .yes ∧
    e.fact check_f3a21e21da68_13 i (words check_f3a21e21da68_13 i) = .yes :=
  positive_iff check_f3a21e21da68_13 e i
example : tests check_f3a21e21da68_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
