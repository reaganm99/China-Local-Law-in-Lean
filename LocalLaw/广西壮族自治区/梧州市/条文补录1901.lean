import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第五条（节选）　鼓励单位和个人通过自建、捐赠（资）、认养、植树纪念等形式，参与城市绿化的建设、保护和管理。
政策表述与事项
-/
def check_2f3a3e84ee96_5 : Rule := ⟨"", [.encourage], .none, "单位和个人通过自建、捐赠（资）、认养、植树纪念等形式，参与城市绿化的建设、保护和管理"⟩
theorem rule_2f3a3e84ee96_5 (e : Evidence) (cs : List Claim) :
    review check_2f3a3e84ee96_5 e cs = .matchesText ↔ applies check_2f3a3e84ee96_5 e cs :=
  matches_iff check_2f3a3e84ee96_5 e cs
example : tests check_2f3a3e84ee96_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第六条（节选）　鼓励和支持开展城市绿化科学研究，推广先进技术，保护植物多样性，提高城市绿化水平。
政策表述与事项
-/
def check_2f3a3e84ee96_6 : Rule := ⟨"", [.encourage, .support], .none, "开展城市绿化科学研究，推广先进技术，保护植物多样性，提高城市绿化水平"⟩
theorem rule_2f3a3e84ee96_6 (e : Evidence) (cs : List Claim) :
    review check_2f3a3e84ee96_6 e cs = .matchesText ↔ applies check_2f3a3e84ee96_6 e cs :=
  matches_iff check_2f3a3e84ee96_6 e cs
example : tests check_2f3a3e84ee96_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第二十二条（节选）　鼓励专用停车场在满足本单位或者本居住区停车需求的前提下，向社会错时开放。
政策表述与事项
-/
def check_7425016024ba_22 : Rule := ⟨"", [.encourage], .none, "专用停车场在满足本单位或者本居住区停车需求的前提下，向社会错时开放"⟩
theorem rule_7425016024ba_22 (e : Evidence) (cs : List Claim) :
    review check_7425016024ba_22 e cs = .matchesText ↔ applies check_7425016024ba_22 e cs :=
  matches_iff check_7425016024ba_22 e cs
example : tests check_7425016024ba_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第二十七条（节选）　鼓励和支持中、小学校将六堡茶文化纳入素质教育，因地制宜开展教育活动，普及六堡茶文化知识。
政策表述与事项
-/
def check_679791455ea8_27 : Rule := ⟨"", [.encourage, .support], .none, "中、小学校将六堡茶文化纳入素质教育，因地制宜开展教育活动，普及六堡茶文化知识"⟩
theorem rule_679791455ea8_27 (e : Evidence) (cs : List Claim) :
    review check_679791455ea8_27 e cs = .matchesText ↔ applies check_679791455ea8_27 e cs :=
  matches_iff check_679791455ea8_27 e cs
example : tests check_679791455ea8_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第八条（节选）　鼓励和支持单位、个人依法参与文化旅游资源的保护、开发和利用，通过研究、展示、传承、捐赠、投资、志愿服务等方式，参与文化旅游发展促进工作。
政策表述与事项
-/
def check_45404e6a94eb_8 : Rule := ⟨"", [.encourage, .support], .none, "单位、个人依法参与文化旅游资源的保护、开发和利用，通过研究、展示、传承、捐赠、投资、志愿服务等方式，参与文化旅游发展促进工作"⟩
theorem rule_45404e6a94eb_8 (e : Evidence) (cs : List Claim) :
    review check_45404e6a94eb_8 e cs = .matchesText ↔ applies check_45404e6a94eb_8 e cs :=
  matches_iff check_45404e6a94eb_8 e cs
example : tests check_45404e6a94eb_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第二十三条（节选）　鼓励城乡居民结合当地人文、自然景观、生态环境资源和农林牧渔生产活动，依法从事民宿经营服务活动。
政策表述与事项
-/
def check_45404e6a94eb_23 : Rule := ⟨"", [.encourage], .none, "城乡居民结合当地人文、自然景观、生态环境资源和农林牧渔生产活动，依法从事民宿经营服务活动"⟩
theorem rule_45404e6a94eb_23 (e : Evidence) (cs : List Claim) :
    review check_45404e6a94eb_23 e cs = .matchesText ↔ applies check_45404e6a94eb_23 e cs :=
  matches_iff check_45404e6a94eb_23 e cs
example : tests check_45404e6a94eb_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第二十四条（节选）　鼓励公共文化设施管理单位和个人依托馆藏、收藏的文化资源，开发文化创意产品，促进优秀文化资源的传承、传播和共享。
政策表述与事项
-/
def check_45404e6a94eb_24 : Rule := ⟨"", [.encourage], .none, "公共文化设施管理单位和个人依托馆藏、收藏的文化资源，开发文化创意产品，促进优秀文化资源的传承、传播和共享"⟩
theorem rule_45404e6a94eb_24 (e : Evidence) (cs : List Claim) :
    review check_45404e6a94eb_24 e cs = .matchesText ↔ applies check_45404e6a94eb_24 e cs :=
  matches_iff check_45404e6a94eb_24 e cs
example : tests check_45404e6a94eb_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第二十八条（节选）　鼓励保险机构开发文化旅游产业方面的保险业务，为文化旅游项目提供保障。
政策表述与事项
-/
def check_45404e6a94eb_28 : Rule := ⟨"", [.encourage], .none, "保险机构开发文化旅游产业方面的保险业务，为文化旅游项目提供保障"⟩
theorem rule_45404e6a94eb_28 (e : Evidence) (cs : List Claim) :
    review check_45404e6a94eb_28 e cs = .matchesText ↔ applies check_45404e6a94eb_28 e cs :=
  matches_iff check_45404e6a94eb_28 e cs
example : tests check_45404e6a94eb_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第二十五条（节选）　鼓励和支持博物馆、档案馆、图书馆、纪念馆等收藏单位建立红色文化遗存数据库和数字化展示系统，运用现代媒体和现代技术，创新红色文化遗存展示传承利用方式。
政策表述与事项
-/
def check_63389f3fca5b_25 : Rule := ⟨"", [.encourage, .support], .none, "博物馆、档案馆、图书馆、纪念馆等收藏单位建立红色文化遗存数据库和数字化展示系统，运用现代媒体和现代技术，创新红色文化遗存展示传承利用方式"⟩
theorem rule_63389f3fca5b_25 (e : Evidence) (cs : List Claim) :
    review check_63389f3fca5b_25 e cs = .matchesText ↔ applies check_63389f3fca5b_25 e cs :=
  matches_iff check_63389f3fca5b_25 e cs
example : tests check_63389f3fca5b_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第二十七条（节选）　鼓励和支持单位和个人合理利用红色文化遗存参与红色旅游开发，推出红色文化特色的旅游项目。
政策表述与事项
-/
def check_63389f3fca5b_27 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人合理利用红色文化遗存参与红色旅游开发，推出红色文化特色的旅游项目"⟩
theorem rule_63389f3fca5b_27 (e : Evidence) (cs : List Claim) :
    review check_63389f3fca5b_27 e cs = .matchesText ↔ applies check_63389f3fca5b_27 e cs :=
  matches_iff check_63389f3fca5b_27 e cs
example : tests check_63389f3fca5b_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第十三条（节选）　鼓励和支持代表性传承人设立藤县狮舞传习所、工作室、工匠室，开展带徒授艺等传习活动。
政策表述与事项
-/
def check_e83b47643908_13 : Rule := ⟨"", [.encourage, .support], .none, "代表性传承人设立藤县狮舞传习所、工作室、工匠室，开展带徒授艺等传习活动"⟩
theorem rule_e83b47643908_13 (e : Evidence) (cs : List Claim) :
    review check_e83b47643908_13 e cs = .matchesText ↔ applies check_e83b47643908_13 e cs :=
  matches_iff check_e83b47643908_13 e cs
example : tests check_e83b47643908_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第十四条（节选）　鼓励和支持高等学校和职业学校开设藤县狮舞编排、创作、导演、表演、舞台艺术等专业和培养方向，聘请代表性传承人、行业专家担任专业导师，提升办学层次，形成专业人才培养教育体系。
政策表述与事项
-/
def check_e83b47643908_14 : Rule := ⟨"", [.encourage, .support], .none, "高等学校和职业学校开设藤县狮舞编排、创作、导演、表演、舞台艺术等专业和培养方向，聘请代表性传承人、行业专家担任专业导师，提升办学层次，形成专业人才培养教育体系"⟩
theorem rule_e83b47643908_14 (e : Evidence) (cs : List Claim) :
    review check_e83b47643908_14 e cs = .matchesText ↔ applies check_e83b47643908_14 e cs :=
  matches_iff check_e83b47643908_14 e cs
example : tests check_e83b47643908_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第十七条（节选）　鼓励高等学校、职业学校、狮舞团队和创作机构在剧目创作、鼓点音乐、表演形式、艺术评论、宣传展示等方面开展实践探索，推出适合各类消费群体观演需求的藤县狮舞优秀作品。
政策表述与事项
-/
def check_e83b47643908_17 : Rule := ⟨"", [.encourage], .none, "高等学校、职业学校、狮舞团队和创作机构在剧目创作、鼓点音乐、表演形式、艺术评论、宣传展示等方面开展实践探索，推出适合各类消费群体观演需求的藤县狮舞优秀作品"⟩
theorem rule_e83b47643908_17 (e : Evidence) (cs : List Claim) :
    review check_e83b47643908_17 e cs = .matchesText ↔ applies check_e83b47643908_17 e cs :=
  matches_iff check_e83b47643908_17 e cs
example : tests check_e83b47643908_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
