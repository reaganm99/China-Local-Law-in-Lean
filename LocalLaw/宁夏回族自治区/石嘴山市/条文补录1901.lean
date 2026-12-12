import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第三十三条（节选）　鼓励国家机关、社会团体、企业事业单位等内部停车设施向社会开放，实行错时共享停车。
政策表述与事项
-/
def check_7678dc79ca7b_33 : Rule := ⟨"", [.encourage], .none, "国家机关、社会团体、企业事业单位等内部停车设施向社会开放，实行错时共享停车"⟩
theorem rule_7678dc79ca7b_33 (e : Evidence) (cs : List Claim) :
    review check_7678dc79ca7b_33 e cs = .matchesText ↔ applies check_7678dc79ca7b_33 e cs :=
  matches_iff check_7678dc79ca7b_33 e cs
example : tests check_7678dc79ca7b_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第二十四条（节选）　鼓励和支持以工业博物馆、工业遗址公园、文创园、爱国主义教育基地等方式，将工业遗产保护和利用纳入老工业基地调整改造、资源型城市转型、黄河流域生态保护和高质量发展先行区建设中。
政策表述与方式
-/
def check_5d52a1278cf9_24 : Rule := ⟨"", [.encourage, .support], .method "以工业博物馆、工业遗址公园、文创园、爱国主义教育基地等方式", "将工业遗产保护和利用纳入老工业基地调整改造、资源型城市转型、黄河流域生态保护和高质量发展先行区建设中"⟩
theorem rule_5d52a1278cf9_24 (e : Evidence) (cs : List Claim) :
    review check_5d52a1278cf9_24 e cs = .matchesText ↔ applies check_5d52a1278cf9_24 e cs :=
  matches_iff check_5d52a1278cf9_24 e cs
example : tests check_5d52a1278cf9_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第二十六条（节选）　鼓励利用工业遗产资源，开发工业旅游项目，发展新产业、新业态、新商业模式。
政策表述与事项
-/
def check_5d52a1278cf9_26 : Rule := ⟨"", [.encourage], .none, "利用工业遗产资源，开发工业旅游项目，发展新产业、新业态、新商业模式"⟩
theorem rule_5d52a1278cf9_26 (e : Evidence) (cs : List Claim) :
    review check_5d52a1278cf9_26 e cs = .matchesText ↔ applies check_5d52a1278cf9_26 e cs :=
  matches_iff check_5d52a1278cf9_26 e cs
example : tests check_5d52a1278cf9_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第二十七条（节选）　鼓励利用工业遗产资源，开展工业文艺作品创作、展览、科普和爱国主义教育等活动，弘扬工业文化精神，促进工业文化繁荣发展。
政策表述与事项
-/
def check_5d52a1278cf9_27 : Rule := ⟨"", [.encourage], .none, "利用工业遗产资源，开展工业文艺作品创作、展览、科普和爱国主义教育等活动，弘扬工业文化精神，促进工业文化繁荣发展"⟩
theorem rule_5d52a1278cf9_27 (e : Evidence) (cs : List Claim) :
    review check_5d52a1278cf9_27 e cs = .matchesText ↔ applies check_5d52a1278cf9_27 e cs :=
  matches_iff check_5d52a1278cf9_27 e cs
example : tests check_5d52a1278cf9_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第七条（节选）　鼓励支持社会力量参与市容和环境卫生设施的建设和管理，推广运用先进技术，推行市场化、产业化管理方式和经营模式，提高市容和环境卫生管理水平。
政策表述与事项
-/
def check_049b5ff1637b_7 : Rule := ⟨"", [.encourage, .support], .none, "社会力量参与市容和环境卫生设施的建设和管理，推广运用先进技术，推行市场化、产业化管理方式和经营模式，提高市容和环境卫生管理水平"⟩
theorem rule_049b5ff1637b_7 (e : Evidence) (cs : List Claim) :
    review check_049b5ff1637b_7 e cs = .matchesText ↔ applies check_049b5ff1637b_7 e cs :=
  matches_iff check_049b5ff1637b_7 e cs
example : tests check_049b5ff1637b_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石嘴山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b
原文节选
第三条（节选）　鼓励和倡导以敬献鲜花、网络祭奠，认养林木、植树纪念，诵读悼念、家庭追思等方式文明祭祀。
政策表述与事项
-/
def check_c60ebdb02dd1_3 : Rule := ⟨"", [.encourage, .advocate], .none, "以敬献鲜花、网络祭奠，认养林木、植树纪念，诵读悼念、家庭追思等方式文明祭祀"⟩
theorem rule_c60ebdb02dd1_3 (e : Evidence) (cs : List Claim) :
    review check_c60ebdb02dd1_3 e cs = .matchesText ↔ applies check_c60ebdb02dd1_3 e cs :=
  matches_iff check_c60ebdb02dd1_3 e cs
example : tests check_c60ebdb02dd1_3 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
