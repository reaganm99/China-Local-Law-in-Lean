import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第七条（节选）　鼓励和支持本行政区域内高等学校、中等职业学校结合乡村旅游建设特色专业，培养实用型乡村旅游专业人才，开展乡村旅游产学研活动。
政策表述与事项
-/
def check_3a90b009dca9_7 : Rule := ⟨"", [.encourage, .support], .none, "本行政区域内高等学校、中等职业学校结合乡村旅游建设特色专业，培养实用型乡村旅游专业人才，开展乡村旅游产学研活动"⟩
theorem rule_3a90b009dca9_7 (e : Evidence) (cs : List Claim) :
    review check_3a90b009dca9_7 e cs = .matchesText ↔ applies check_3a90b009dca9_7 e cs :=
  matches_iff check_3a90b009dca9_7 e cs
example : tests check_3a90b009dca9_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第十三条（节选）　鼓励和支持农村集体经济组织依法使用集体建设用地，自主或者以土地使用权入股、联营等方式，建设乡村旅游设施和开发乡村旅游项目。
政策表述与事项
-/
def check_3a90b009dca9_13 : Rule := ⟨"", [.encourage, .support], .none, "农村集体经济组织依法使用集体建设用地，自主或者以土地使用权入股、联营等方式，建设乡村旅游设施和开发乡村旅游项目"⟩
theorem rule_3a90b009dca9_13 (e : Evidence) (cs : List Claim) :
    review check_3a90b009dca9_13 e cs = .matchesText ↔ applies check_3a90b009dca9_13 e cs :=
  matches_iff check_3a90b009dca9_13 e cs
example : tests check_3a90b009dca9_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第十八条（节选）　鼓励合法利用集体经营性建设用地、闲置宅基地、闲置住宅，通过自主经营、合作经营、委托经营、出租入股等方式，发展乡村民宿。
政策表述与事项
-/
def check_3a90b009dca9_18 : Rule := ⟨"", [.encourage], .none, "合法利用集体经营性建设用地、闲置宅基地、闲置住宅，通过自主经营、合作经营、委托经营、出租入股等方式，发展乡村民宿"⟩
theorem rule_3a90b009dca9_18 (e : Evidence) (cs : List Claim) :
    review check_3a90b009dca9_18 e cs = .matchesText ↔ applies check_3a90b009dca9_18 e cs :=
  matches_iff check_3a90b009dca9_18 e cs
example : tests check_3a90b009dca9_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第二十五条（节选）　鼓励利用名宴、名菜、名点、名小吃等地方传统美食及名优土特产品资源，发展农家乐、牧家乐、渔家乐、森林人家等经营项目，培育具有地方特色的乡村旅游餐饮美食品牌。
政策表述与事项
-/
def check_3a90b009dca9_25 : Rule := ⟨"", [.encourage], .none, "利用名宴、名菜、名点、名小吃等地方传统美食及名优土特产品资源，发展农家乐、牧家乐、渔家乐、森林人家等经营项目，培育具有地方特色的乡村旅游餐饮美食品牌"⟩
theorem rule_3a90b009dca9_25 (e : Evidence) (cs : List Claim) :
    review check_3a90b009dca9_25 e cs = .matchesText ↔ applies check_3a90b009dca9_25 e cs :=
  matches_iff check_3a90b009dca9_25 e cs
example : tests check_3a90b009dca9_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第二十八条（节选）　鼓励开发利用乡村文化、农业科普、农事互动体验等项目，培育、拓展乡村研学旅游产品。
政策表述与事项
-/
def check_3a90b009dca9_28 : Rule := ⟨"", [.encourage], .none, "开发利用乡村文化、农业科普、农事互动体验等项目，培育、拓展乡村研学旅游产品"⟩
theorem rule_3a90b009dca9_28 (e : Evidence) (cs : List Claim) :
    review check_3a90b009dca9_28 e cs = .matchesText ↔ applies check_3a90b009dca9_28 e cs :=
  matches_iff check_3a90b009dca9_28 e cs
example : tests check_3a90b009dca9_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第二十九条（节选）　鼓励加强智慧乡村旅游服务设施建设，推动智慧乡村旅游健康发展。
政策表述与事项
-/
def check_3a90b009dca9_29 : Rule := ⟨"", [.encourage], .none, "加强智慧乡村旅游服务设施建设，推动智慧乡村旅游健康发展"⟩
theorem rule_3a90b009dca9_29 (e : Evidence) (cs : List Claim) :
    review check_3a90b009dca9_29 e cs = .matchesText ↔ applies check_3a90b009dca9_29 e cs :=
  matches_iff check_3a90b009dca9_29 e cs
example : tests check_3a90b009dca9_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第七条（节选）　鼓励和引导企业事业单位、社会组织、公众等依法有序参与基层矛盾纠纷排查化解工作。
政策表述与事项
-/
def check_c6a337a87b6d_7 : Rule := ⟨"", [.encourage, .guide], .none, "企业事业单位、社会组织、公众等依法有序参与基层矛盾纠纷排查化解工作"⟩
theorem rule_c6a337a87b6d_7 (e : Evidence) (cs : List Claim) :
    review check_c6a337a87b6d_7 e cs = .matchesText ↔ applies check_c6a337a87b6d_7 e cs :=
  matches_iff check_c6a337a87b6d_7 e cs
example : tests check_c6a337a87b6d_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第十六条（节选）　支持职业院校（含技工学校）、职业高中建设养老服务实训基地，在养老机构、医疗机构设立教学实习基地，推动养老服务与职业教育深度融合。
政策表述与事项
-/
def check_20d0fb88607a_16 : Rule := ⟨"", [.support], .none, "职业院校（含技工学校）、职业高中建设养老服务实训基地，在养老机构、医疗机构设立教学实习基地，推动养老服务与职业教育深度融合"⟩
theorem rule_20d0fb88607a_16 (e : Evidence) (cs : List Claim) :
    review check_20d0fb88607a_16 e cs = .matchesText ↔ applies check_20d0fb88607a_16 e cs :=
  matches_iff check_20d0fb88607a_16 e cs
example : tests check_20d0fb88607a_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第二十六条（节选）　鼓励采取多种方式发掘整理、展示利用工业遗产，促进工业遗产的生态可持续发展。
政策表述与事项
-/
def check_0e2179c0ff4c_26 : Rule := ⟨"", [.encourage], .none, "采取多种方式发掘整理、展示利用工业遗产，促进工业遗产的生态可持续发展"⟩
theorem rule_0e2179c0ff4c_26 (e : Evidence) (cs : List Claim) :
    review check_0e2179c0ff4c_26 e cs = .matchesText ↔ applies check_0e2179c0ff4c_26 e cs :=
  matches_iff check_0e2179c0ff4c_26 e cs
example : tests check_0e2179c0ff4c_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第十二条（节选）　鼓励经营主体在经济社会活动中主动应用信用报告、信用评价等信用产品，降低商务运行成本，维护诚信履约、公平竞争的良好营商环境。
政策表述与事项
-/
def check_c9bfc578c8ab_12 : Rule := ⟨"", [.encourage], .none, "经营主体在经济社会活动中主动应用信用报告、信用评价等信用产品，降低商务运行成本，维护诚信履约、公平竞争的良好营商环境"⟩
theorem rule_c9bfc578c8ab_12 (e : Evidence) (cs : List Claim) :
    review check_c9bfc578c8ab_12 e cs = .matchesText ↔ applies check_c9bfc578c8ab_12 e cs :=
  matches_iff check_c9bfc578c8ab_12 e cs
example : tests check_c9bfc578c8ab_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第八条（节选）　鼓励科研机构、高等学校、企业等开展节水技术创新和应用研究，促进节水技术成果转化。
政策表述与事项
-/
def check_3a026e843f07_8 : Rule := ⟨"", [.encourage], .none, "科研机构、高等学校、企业等开展节水技术创新和应用研究，促进节水技术成果转化"⟩
theorem rule_3a026e843f07_8 (e : Evidence) (cs : List Claim) :
    review check_3a026e843f07_8 e cs = .matchesText ↔ applies check_3a026e843f07_8 e cs :=
  matches_iff check_3a026e843f07_8 e cs
example : tests check_3a026e843f07_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第十七条（节选）　鼓励专业化节水服务企业通过集成技术，为用水单位提供节水改造和管理，形成符合市场机制的节水服务模式。
政策表述与事项
-/
def check_3a026e843f07_17 : Rule := ⟨"", [.encourage], .none, "专业化节水服务企业通过集成技术，为用水单位提供节水改造和管理，形成符合市场机制的节水服务模式"⟩
theorem rule_3a026e843f07_17 (e : Evidence) (cs : List Claim) :
    review check_3a026e843f07_17 e cs = .matchesText ↔ applies check_3a026e843f07_17 e cs :=
  matches_iff check_3a026e843f07_17 e cs
example : tests check_3a026e843f07_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第十三条（节选）　支持非物质文化遗产有机融入避暑山庄及周围寺庙、金山岭长城等旅游景区、历史文化街区、特色小镇等场所，推动非物质文化遗产与承德国际生态旅游城市、历史文化名城建设融合发展，与美丽乡村建设相结合，助力乡村振兴。
政策表述与事项
-/
def check_e1996166b936_13 : Rule := ⟨"", [.support], .none, "非物质文化遗产有机融入避暑山庄及周围寺庙、金山岭长城等旅游景区、历史文化街区、特色小镇等场所，推动非物质文化遗产与承德国际生态旅游城市、历史文化名城建设融合发展，与美丽乡村建设相结合，助力乡村振兴"⟩
theorem rule_e1996166b936_13 (e : Evidence) (cs : List Claim) :
    review check_e1996166b936_13 e cs = .matchesText ↔ applies check_e1996166b936_13 e cs :=
  matches_iff check_e1996166b936_13 e cs
example : tests check_e1996166b936_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第十六条（节选）　鼓励支持保护单位、代表性传承人通过走进学校、社区等形式，传播非物质文化遗产知识。
政策表述与事项
-/
def check_e1996166b936_16 : Rule := ⟨"", [.encourage, .support], .none, "保护单位、代表性传承人通过走进学校、社区等形式，传播非物质文化遗产知识"⟩
theorem rule_e1996166b936_16 (e : Evidence) (cs : List Claim) :
    review check_e1996166b936_16 e cs = .matchesText ↔ applies check_e1996166b936_16 e cs :=
  matches_iff check_e1996166b936_16 e cs
example : tests check_e1996166b936_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
