import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第五条（节选）　鼓励和引导社会资本参与市容和环境卫生设施的建设和运营，推进市容和环境卫生服务的市场化、专业化，推广先进设备和技术的使用，提高市容和环境卫生服务能力。
政策表述与事项
-/
def check_a084b2183d8e_5 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与市容和环境卫生设施的建设和运营，推进市容和环境卫生服务的市场化、专业化，推广先进设备和技术的使用，提高市容和环境卫生服务能力"⟩
theorem rule_a084b2183d8e_5 (e : Evidence) (cs : List Claim) :
    review check_a084b2183d8e_5 e cs = .matchesText ↔ applies check_a084b2183d8e_5 e cs :=
  matches_iff check_a084b2183d8e_5 e cs
example : tests check_a084b2183d8e_5 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第十六条（节选）　鼓励具备条件的单位或者住宅小区等机动车停车设施，在满足本单位、本住宅小区停车需求的前提下，全天或分时段向社会公众开放。
政策表述与资格
-/
def check_8f469c6285a3_16 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "单位或者住宅小区等机动车停车设施，在满足本单位、本住宅小区停车需求的前提下，全天或分时段向社会公众开放"⟩
theorem rule_8f469c6285a3_16 (e : Evidence) (cs : List Claim) :
    review check_8f469c6285a3_16 e cs = .matchesText ↔ applies check_8f469c6285a3_16 e cs :=
  matches_iff check_8f469c6285a3_16 e cs
example : tests check_8f469c6285a3_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第三条（节选）　倡导采用符合社会主义核心价值观要求，无污染、生态环保的鲜花、植树、网络、祭文、集体祭祀、代祭代扫等方式进行祭祀。
政策表述与事项
-/
def check_7f0e6b209e7f_3 : Rule := ⟨"", [.advocate], .none, "采用符合社会主义核心价值观要求，无污染、生态环保的鲜花、植树、网络、祭文、集体祭祀、代祭代扫等方式进行祭祀"⟩
theorem rule_7f0e6b209e7f_3 (e : Evidence) (cs : List Claim) :
    review check_7f0e6b209e7f_3 e cs = .matchesText ↔ applies check_7f0e6b209e7f_3 e cs :=
  matches_iff check_7f0e6b209e7f_3 e cs
example : tests check_7f0e6b209e7f_3 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第八条（节选）　鼓励居（村）民委员会在清明节、中元节、春节等传统节日期间组织开展集体祭祀活动，为文明祭祀提供便利。
政策表述与事项
-/
def check_7f0e6b209e7f_8 : Rule := ⟨"", [.encourage], .none, "居（村）民委员会在清明节、中元节、春节等传统节日期间组织开展集体祭祀活动，为文明祭祀提供便利"⟩
theorem rule_7f0e6b209e7f_8 (e : Evidence) (cs : List Claim) :
    review check_7f0e6b209e7f_8 e cs = .matchesText ↔ applies check_7f0e6b209e7f_8 e cs :=
  matches_iff check_7f0e6b209e7f_8 e cs
example : tests check_7f0e6b209e7f_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第二十二条（节选）　鼓励单位和个人将收藏的可移动红色文化资源捐赠给博物馆、纪念馆、陈列馆、展览馆、专题馆等收藏、研究机构，并根据捐赠人意愿妥善保管。
政策表述与事项
-/
def check_1215724c5a0a_22 : Rule := ⟨"", [.encourage], .none, "单位和个人将收藏的可移动红色文化资源捐赠给博物馆、纪念馆、陈列馆、展览馆、专题馆等收藏、研究机构，并根据捐赠人意愿妥善保管"⟩
theorem rule_1215724c5a0a_22 (e : Evidence) (cs : List Claim) :
    review check_1215724c5a0a_22 e cs = .matchesText ↔ applies check_1215724c5a0a_22 e cs :=
  matches_iff check_1215724c5a0a_22 e cs
example : tests check_1215724c5a0a_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
