import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第十六条（节选）　鼓励、支持农村集体经济组织和村（居）民依法以集体经营性建设用地使用权、闲置宅基地、房屋、资金等方式入股，参与传统村落保护和利用工作，合理享有传统村落保护和利用收益。
政策表述与事项
-/
def check_67f62a34b363_16 : Rule := ⟨"", [.encourage, .support], .none, "农村集体经济组织和村（居）民依法以集体经营性建设用地使用权、闲置宅基地、房屋、资金等方式入股，参与传统村落保护和利用工作，合理享有传统村落保护和利用收益"⟩
theorem rule_67f62a34b363_16 (e : Evidence) (cs : List Claim) :
    review check_67f62a34b363_16 e cs = .matchesText ↔ applies check_67f62a34b363_16 e cs :=
  matches_iff check_67f62a34b363_16 e cs
example : tests check_67f62a34b363_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第十八条（节选）　鼓励村（居）民开展传统民俗文化活动，推动传统村落历史文化遗产传承、保护和利用。
政策表述与事项
-/
def check_67f62a34b363_18 : Rule := ⟨"", [.encourage], .none, "村（居）民开展传统民俗文化活动，推动传统村落历史文化遗产传承、保护和利用"⟩
theorem rule_67f62a34b363_18 (e : Evidence) (cs : List Claim) :
    review check_67f62a34b363_18 e cs = .matchesText ↔ applies check_67f62a34b363_18 e cs :=
  matches_iff check_67f62a34b363_18 e cs
example : tests check_67f62a34b363_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第二十五条（节选）　鼓励英德红茶产业相关的专业合作社发挥示范带动作用，采取订单生产、股权合作等方式，与农户建立利益联结机制。
政策表述与事项
-/
def check_91177504fb57_25 : Rule := ⟨"", [.encourage], .none, "英德红茶产业相关的专业合作社发挥示范带动作用，采取订单生产、股权合作等方式，与农户建立利益联结机制"⟩
theorem rule_91177504fb57_25 (e : Evidence) (cs : List Claim) :
    review check_91177504fb57_25 e cs = .matchesText ↔ applies check_91177504fb57_25 e cs :=
  matches_iff check_91177504fb57_25 e cs
example : tests check_91177504fb57_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第二十八条（节选）　鼓励英德红茶制茶工匠、代表性传承人建立工作室、茶叶传习（培训）中心等，开展授徒、教学、传播、交流等人才培养和文化传承活动。
政策表述与事项
-/
def check_91177504fb57_28 : Rule := ⟨"", [.encourage], .none, "英德红茶制茶工匠、代表性传承人建立工作室、茶叶传习（培训）中心等，开展授徒、教学、传播、交流等人才培养和文化传承活动"⟩
theorem rule_91177504fb57_28 (e : Evidence) (cs : List Claim) :
    review check_91177504fb57_28 e cs = .matchesText ↔ applies check_91177504fb57_28 e cs :=
  matches_iff check_91177504fb57_28 e cs
example : tests check_91177504fb57_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第二十九条（节选）　鼓励公民、法人和其他组织依法申报与英德红茶有关的文化遗产，创作突出地方特色和英德红茶文化品位的茶诗、茶歌、影视剧、短视频等茶文化作品，开展茶文化交流，发展英德红茶文化创意产业。
政策表述与事项
-/
def check_91177504fb57_29 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依法申报与英德红茶有关的文化遗产，创作突出地方特色和英德红茶文化品位的茶诗、茶歌、影视剧、短视频等茶文化作品，开展茶文化交流，发展英德红茶文化创意产业"⟩
theorem rule_91177504fb57_29 (e : Evidence) (cs : List Claim) :
    review check_91177504fb57_29 e cs = .matchesText ↔ applies check_91177504fb57_29 e cs :=
  matches_iff check_91177504fb57_29 e cs
example : tests check_91177504fb57_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第二十五条（节选）　鼓励商场、超市、便利店等经营者在其经营场所内设立可回收物便民回收点，提供便民回收服务。
政策表述与事项
-/
def check_6192db53dcf2_25 : Rule := ⟨"", [.encourage], .none, "商场、超市、便利店等经营者在其经营场所内设立可回收物便民回收点，提供便民回收服务"⟩
theorem rule_6192db53dcf2_25 (e : Evidence) (cs : List Claim) :
    review check_6192db53dcf2_25 e cs = .matchesText ↔ applies check_6192db53dcf2_25 e cs :=
  matches_iff check_6192db53dcf2_25 e cs
example : tests check_6192db53dcf2_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第三十一条（节选）　鼓励全民阅读设施管理单位向公民提供阅读指导、阅读交流、阅读能力培训等服务，培养公民的阅读习惯，促进公民文明素养的提升。
政策表述与事项
-/
def check_d5f9d5512713_31 : Rule := ⟨"", [.encourage], .none, "全民阅读设施管理单位向公民提供阅读指导、阅读交流、阅读能力培训等服务，培养公民的阅读习惯，促进公民文明素养的提升"⟩
theorem rule_d5f9d5512713_31 (e : Evidence) (cs : List Claim) :
    review check_d5f9d5512713_31 e cs = .matchesText ↔ applies check_d5f9d5512713_31 e cs :=
  matches_iff check_d5f9d5512713_31 e cs
example : tests check_d5f9d5512713_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第八条（节选）　鼓励通过水旱轮作、有效利用冬闲田资源等措施，稳定并扩大粮食种植面积，提升粮食产能，保障粮食自给率。
政策表述与事项
-/
def check_c8a1bde6f8be_8 : Rule := ⟨"", [.encourage], .none, "通过水旱轮作、有效利用冬闲田资源等措施，稳定并扩大粮食种植面积，提升粮食产能，保障粮食自给率"⟩
theorem rule_c8a1bde6f8be_8 (e : Evidence) (cs : List Claim) :
    review check_c8a1bde6f8be_8 e cs = .matchesText ↔ applies check_c8a1bde6f8be_8 e cs :=
  matches_iff check_c8a1bde6f8be_8 e cs
example : tests check_c8a1bde6f8be_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第十五条（节选）　鼓励长期无力耕种或者因举家外迁造成耕地撂荒的土地承包经营权人，根据自愿有偿原则依法退出、在本农村集体经济组织内转让、流转土地承包经营权，或者将承包地交回发包方。
政策表述与事项
-/
def check_c8a1bde6f8be_15 : Rule := ⟨"", [.encourage], .none, "长期无力耕种或者因举家外迁造成耕地撂荒的土地承包经营权人，根据自愿有偿原则依法退出、在本农村集体经济组织内转让、流转土地承包经营权，或者将承包地交回发包方"⟩
theorem rule_c8a1bde6f8be_15 (e : Evidence) (cs : List Claim) :
    review check_c8a1bde6f8be_15 e cs = .matchesText ↔ applies check_c8a1bde6f8be_15 e cs :=
  matches_iff check_c8a1bde6f8be_15 e cs
example : tests check_c8a1bde6f8be_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第二十七条（节选）　鼓励非物质文化遗产代表性项目的保护单位、代表性传承人主动融入粤港澳大湾区建设等国家重大战略，加入区域协同保护；
政策表述与事项
-/
def check_c8746c05a9b6_27 : Rule := ⟨"", [.encourage], .none, "非物质文化遗产代表性项目的保护单位、代表性传承人主动融入粤港澳大湾区建设等国家重大战略，加入区域协同保护"⟩
theorem rule_c8746c05a9b6_27 (e : Evidence) (cs : List Claim) :
    review check_c8746c05a9b6_27 e cs = .matchesText ↔ applies check_c8746c05a9b6_27 e cs :=
  matches_iff check_c8746c05a9b6_27 e cs
example : tests check_c8746c05a9b6_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
