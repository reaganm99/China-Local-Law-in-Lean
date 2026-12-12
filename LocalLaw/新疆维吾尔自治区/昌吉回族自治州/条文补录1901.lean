import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第十三条（节选）　鼓励和支持相关协会制定民宿客栈、旅拍（美拍）、饭店餐厅、文化演艺、文创旅游纪念品商店等的服务公约，建立评价机制，规范经营行为。
政策表述与事项
-/
def check_557ac8777303_13 : Rule := ⟨"", [.encourage, .support], .none, "相关协会制定民宿客栈、旅拍（美拍）、饭店餐厅、文化演艺、文创旅游纪念品商店等的服务公约，建立评价机制，规范经营行为"⟩
theorem rule_557ac8777303_13 (e : Evidence) (cs : List Claim) :
    review check_557ac8777303_13 e cs = .matchesText ↔ applies check_557ac8777303_13 e cs :=
  matches_iff check_557ac8777303_13 e cs
example : tests check_557ac8777303_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第十五条（节选）　鼓励设立与北庭故城遗址相关的主题博物馆、展示馆、传习中心和文化研究培训教育基地，组织开展美食、音乐、艺术、舞蹈、民俗表演等文化节庆活动，推进北庭文化遗产的传承和活化利用。
政策表述与事项
-/
def check_557ac8777303_15 : Rule := ⟨"", [.encourage], .none, "设立与北庭故城遗址相关的主题博物馆、展示馆、传习中心和文化研究培训教育基地，组织开展美食、音乐、艺术、舞蹈、民俗表演等文化节庆活动，推进北庭文化遗产的传承和活化利用"⟩
theorem rule_557ac8777303_15 (e : Evidence) (cs : List Claim) :
    review check_557ac8777303_15 e cs = .matchesText ↔ applies check_557ac8777303_15 e cs :=
  matches_iff check_557ac8777303_15 e cs
example : tests check_557ac8777303_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第十六条（节选）　鼓励发展有利于北庭故城遗址保护和利用的文化创意产业，设计具有北庭文化特色的标识，开发具有北庭文化特征的艺术品、纪念品、文创产品，拍摄具有北庭文化视觉形象的影视作品，打造北庭文化品牌。
政策表述与事项
-/
def check_557ac8777303_16 : Rule := ⟨"", [.encourage], .none, "发展有利于北庭故城遗址保护和利用的文化创意产业，设计具有北庭文化特色的标识，开发具有北庭文化特征的艺术品、纪念品、文创产品，拍摄具有北庭文化视觉形象的影视作品，打造北庭文化品牌"⟩
theorem rule_557ac8777303_16 (e : Evidence) (cs : List Claim) :
    review check_557ac8777303_16 e cs = .matchesText ↔ applies check_557ac8777303_16 e cs :=
  matches_iff check_557ac8777303_16 e cs
example : tests check_557ac8777303_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第十八条（节选）　鼓励利用北庭故城遗址开展教学、研学等社会实践活动，发挥北庭故城遗址的公共文化服务和社会教育功能。
政策表述与事项
-/
def check_557ac8777303_18 : Rule := ⟨"", [.encourage], .none, "利用北庭故城遗址开展教学、研学等社会实践活动，发挥北庭故城遗址的公共文化服务和社会教育功能"⟩
theorem rule_557ac8777303_18 (e : Evidence) (cs : List Claim) :
    review check_557ac8777303_18 e cs = .matchesText ↔ applies check_557ac8777303_18 e cs :=
  matches_iff check_557ac8777303_18 e cs
example : tests check_557ac8777303_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第十九条（节选）　鼓励和支持高等院校、科研机构和专家学者进行北庭故城遗址相关研究阐释，挖掘北庭故城遗址的内涵和价值，弘扬文化遗产的时代价值。
政策表述与事项
-/
def check_557ac8777303_19 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构和专家学者进行北庭故城遗址相关研究阐释，挖掘北庭故城遗址的内涵和价值，弘扬文化遗产的时代价值"⟩
theorem rule_557ac8777303_19 (e : Evidence) (cs : List Claim) :
    review check_557ac8777303_19 e cs = .matchesText ↔ applies check_557ac8777303_19 e cs :=
  matches_iff check_557ac8777303_19 e cs
example : tests check_557ac8777303_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第二十条（节选）　鼓励驻天山天池风景名胜区的企业、经营户积极参与应急救援、环境整治、社会公益等活动，履行企业社会责任。
政策表述与事项
-/
def check_0ca042374963_20 : Rule := ⟨"", [.encourage], .none, "驻天山天池风景名胜区的企业、经营户积极参与应急救援、环境整治、社会公益等活动，履行企业社会责任"⟩
theorem rule_0ca042374963_20 (e : Evidence) (cs : List Claim) :
    review check_0ca042374963_20 e cs = .matchesText ↔ applies check_0ca042374963_20 e cs :=
  matches_iff check_0ca042374963_20 e cs
example : tests check_0ca042374963_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
