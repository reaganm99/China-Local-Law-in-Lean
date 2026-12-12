import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第六条（节选）　鼓励自然人、法人和非法人组织以城市为载体、以旅游业为核心，践行社会主义核心价值观，积极参与一流旅游城市建设促进工作，营造诚信友善、文明和谐、热情好客的城市氛围。
政策表述与事项
-/
def check_285f6b16bec4_6 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织以城市为载体、以旅游业为核心，践行社会主义核心价值观，积极参与一流旅游城市建设促进工作，营造诚信友善、文明和谐、热情好客的城市氛围"⟩
theorem rule_285f6b16bec4_6 (e : Evidence) (cs : List Claim) :
    review check_285f6b16bec4_6 e cs = .matchesText ↔ applies check_285f6b16bec4_6 e cs :=
  matches_iff check_285f6b16bec4_6 e cs
example : tests check_285f6b16bec4_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第八条（节选）　支持黄果树、龙宫、格凸河、花江大峡谷、屯堡文化旅游区和安顺古城等景区建设，推动景区在资源集聚、品牌引领、产业带动等方面的示范引领作用，提升康养福地、瀑乡安顺城市品牌影响力。
政策表述与事项
-/
def check_285f6b16bec4_8 : Rule := ⟨"", [.support], .none, "黄果树、龙宫、格凸河、花江大峡谷、屯堡文化旅游区和安顺古城等景区建设，推动景区在资源集聚、品牌引领、产业带动等方面的示范引领作用，提升康养福地、瀑乡安顺城市品牌影响力"⟩
theorem rule_285f6b16bec4_8 (e : Evidence) (cs : List Claim) :
    review check_285f6b16bec4_8 e cs = .matchesText ↔ applies check_285f6b16bec4_8 e cs :=
  matches_iff check_285f6b16bec4_8 e cs
example : tests check_285f6b16bec4_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第三十三条（节选）　鼓励邮政、供销、运输、快递等企业加大对县、乡、村、组物流四级网络设施建设投入，完善农村公路客运、货运、旅游、餐饮、购物等多功能一体化的物流、电商服务中心。
政策表述与事项
-/
def check_561d2a8daa56_33 : Rule := ⟨"", [.encourage], .none, "邮政、供销、运输、快递等企业加大对县、乡、村、组物流四级网络设施建设投入，完善农村公路客运、货运、旅游、餐饮、购物等多功能一体化的物流、电商服务中心"⟩
theorem rule_561d2a8daa56_33 (e : Evidence) (cs : List Claim) :
    review check_561d2a8daa56_33 e cs = .matchesText ↔ applies check_561d2a8daa56_33 e cs :=
  matches_iff check_561d2a8daa56_33 e cs
example : tests check_561d2a8daa56_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第三十六条（节选）　鼓励对农村公路冠名权、绿化经营权、广告经营权等路域资源，采用拍卖、转让等方式多渠道筹集社会资本投入农村公路养护。
政策表述与事项
-/
def check_561d2a8daa56_36 : Rule := ⟨"", [.encourage], .none, "对农村公路冠名权、绿化经营权、广告经营权等路域资源，采用拍卖、转让等方式多渠道筹集社会资本投入农村公路养护"⟩
theorem rule_561d2a8daa56_36 (e : Evidence) (cs : List Claim) :
    review check_561d2a8daa56_36 e cs = .matchesText ↔ applies check_561d2a8daa56_36 e cs :=
  matches_iff check_561d2a8daa56_36 e cs
example : tests check_561d2a8daa56_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第二十三条（节选）　引导居民使用节水型器具，推动居民家庭循环利用生活用水，创建绿色节水家庭和节水型居民小区。
政策表述与事项
-/
def check_6a007f76af87_23 : Rule := ⟨"", [.guide], .none, "居民使用节水型器具，推动居民家庭循环利用生活用水，创建绿色节水家庭和节水型居民小区"⟩
theorem rule_6a007f76af87_23 (e : Evidence) (cs : List Claim) :
    review check_6a007f76af87_23 e cs = .matchesText ↔ applies check_6a007f76af87_23 e cs :=
  matches_iff check_6a007f76af87_23 e cs
example : tests check_6a007f76af87_23 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第三十一条（节选）　鼓励和引导社会资本参与污水处理企业建设再生水利用设施及输配管网。
政策表述与事项
-/
def check_6a007f76af87_31 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与污水处理企业建设再生水利用设施及输配管网"⟩
theorem rule_6a007f76af87_31 (e : Evidence) (cs : List Claim) :
    review check_6a007f76af87_31 e cs = .matchesText ↔ applies check_6a007f76af87_31 e cs :=
  matches_iff check_6a007f76af87_31 e cs
example : tests check_6a007f76af87_31 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第七条（节选）　鼓励各类市场主体在有效保护旅游资源的前提下，依法合理利用旅游资源，提升旅游服务质量。
政策表述与事项
-/
def check_8aa33b648334_7 : Rule := ⟨"", [.encourage], .none, "各类市场主体在有效保护旅游资源的前提下，依法合理利用旅游资源，提升旅游服务质量"⟩
theorem rule_8aa33b648334_7 (e : Evidence) (cs : List Claim) :
    review check_8aa33b648334_7 e cs = .matchesText ↔ applies check_8aa33b648334_7 e cs :=
  matches_iff check_8aa33b648334_7 e cs
example : tests check_8aa33b648334_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第二十六条（节选）　鼓励有条件的村寨，实行垃圾分类收集、转运和处理。
政策表述与资格
-/
def check_e20c5a812fd7_26 : Rule := ⟨"", [.encourage], .qualification "有条件的", "村寨，实行垃圾分类收集、转运和处理"⟩
theorem rule_e20c5a812fd7_26 (e : Evidence) (cs : List Claim) :
    review check_e20c5a812fd7_26 e cs = .matchesText ↔ applies check_e20c5a812fd7_26 e cs :=
  matches_iff check_e20c5a812fd7_26 e cs
example : tests check_e20c5a812fd7_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第三十条（节选）　鼓励、支持和引导社会资本参与建设村寨的公共设施、公益事业。
政策表述与事项
-/
def check_e20c5a812fd7_30 : Rule := ⟨"", [.encourage, .support, .guide], .none, "社会资本参与建设村寨的公共设施、公益事业"⟩
theorem rule_e20c5a812fd7_30 (e : Evidence) (cs : List Claim) :
    review check_e20c5a812fd7_30 e cs = .matchesText ↔ applies check_e20c5a812fd7_30 e cs :=
  matches_iff check_e20c5a812fd7_30 e cs
example : tests check_e20c5a812fd7_30 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第二十九条（节选）　鼓励国家机关、企事业单位和居民小区建设雨水收集利用设施，优先使用经海绵城市设施收集处理的雨水。
政策表述与事项
-/
def check_71817b51683f_29 : Rule := ⟨"", [.encourage], .none, "国家机关、企事业单位和居民小区建设雨水收集利用设施，优先使用经海绵城市设施收集处理的雨水"⟩
theorem rule_71817b51683f_29 (e : Evidence) (cs : List Claim) :
    review check_71817b51683f_29 e cs = .matchesText ↔ applies check_71817b51683f_29 e cs :=
  matches_iff check_71817b51683f_29 e cs
example : tests check_71817b51683f_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第五条（节选）　鼓励和支持公民、法人和其他组织通过协商、协作、志愿服务等方式，依法参与景区规划建设、服务提升、文化传承、生态保护与监督活动，共享景区发展成果。
政策表述与事项
-/
def check_e8b59fe22a8a_5 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过协商、协作、志愿服务等方式，依法参与景区规划建设、服务提升、文化传承、生态保护与监督活动，共享景区发展成果"⟩
theorem rule_e8b59fe22a8a_5 (e : Evidence) (cs : List Claim) :
    review check_e8b59fe22a8a_5 e cs = .matchesText ↔ applies check_e8b59fe22a8a_5 e cs :=
  matches_iff check_e8b59fe22a8a_5 e cs
example : tests check_e8b59fe22a8a_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第三十六条（节选）　鼓励景区经营者拓展国际旅游市场，创新国际宣传方式，强化国际营销，开展多元化国际合作，提升旅游景区品牌国际知名度。
政策表述与事项
-/
def check_e8b59fe22a8a_36 : Rule := ⟨"", [.encourage], .none, "景区经营者拓展国际旅游市场，创新国际宣传方式，强化国际营销，开展多元化国际合作，提升旅游景区品牌国际知名度"⟩
theorem rule_e8b59fe22a8a_36 (e : Evidence) (cs : List Claim) :
    review check_e8b59fe22a8a_36 e cs = .matchesText ↔ applies check_e8b59fe22a8a_36 e cs :=
  matches_iff check_e8b59fe22a8a_36 e cs
example : tests check_e8b59fe22a8a_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第三十七条（节选）　支持黄果树旅游景区与其他国家或者地区的景区建立友好合作关系，推动旅游文化活动融合发展。
政策表述与事项
-/
def check_e8b59fe22a8a_37 : Rule := ⟨"", [.support], .none, "黄果树旅游景区与其他国家或者地区的景区建立友好合作关系，推动旅游文化活动融合发展"⟩
theorem rule_e8b59fe22a8a_37 (e : Evidence) (cs : List Claim) :
    review check_e8b59fe22a8a_37 e cs = .matchesText ↔ applies check_e8b59fe22a8a_37 e cs :=
  matches_iff check_e8b59fe22a8a_37 e cs
example : tests check_e8b59fe22a8a_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第三十八条（节选）　鼓励景区经营者、旅行社等市场主体为国际旅游团提供个性化、精准化的旅游服务，增强国际旅游者旅行体验感、获得感，全面提升服务质量与品牌竞争力。
政策表述与事项
-/
def check_e8b59fe22a8a_38 : Rule := ⟨"", [.encourage], .none, "景区经营者、旅行社等市场主体为国际旅游团提供个性化、精准化的旅游服务，增强国际旅游者旅行体验感、获得感，全面提升服务质量与品牌竞争力"⟩
theorem rule_e8b59fe22a8a_38 (e : Evidence) (cs : List Claim) :
    review check_e8b59fe22a8a_38 e cs = .matchesText ↔ applies check_e8b59fe22a8a_38 e cs :=
  matches_iff check_e8b59fe22a8a_38 e cs
example : tests check_e8b59fe22a8a_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第四十一条（节选）　支持黄果树旅游区按规定举办国际会议、展览展会、体育赛事等国际文化体育活动，广泛开展旅游文化交流，扩大国际影响力。
政策表述与事项
-/
def check_e8b59fe22a8a_41 : Rule := ⟨"", [.support], .none, "黄果树旅游区按规定举办国际会议、展览展会、体育赛事等国际文化体育活动，广泛开展旅游文化交流，扩大国际影响力"⟩
theorem rule_e8b59fe22a8a_41 (e : Evidence) (cs : List Claim) :
    review check_e8b59fe22a8a_41 e cs = .matchesText ↔ applies check_e8b59fe22a8a_41 e cs :=
  matches_iff check_e8b59fe22a8a_41 e cs
example : tests check_e8b59fe22a8a_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
