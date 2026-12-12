import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第八条（节选）　鼓励和支持开展生活垃圾分类和资源化利用的科学研究、技术开发、先进技术与工艺推广应用，加强生活垃圾分类管理工作科技支撑。
政策表述与事项
-/
def check_df16c6745c49_8 : Rule := ⟨"", [.encourage, .support], .none, "开展生活垃圾分类和资源化利用的科学研究、技术开发、先进技术与工艺推广应用，加强生活垃圾分类管理工作科技支撑"⟩
theorem rule_df16c6745c49_8 (e : Evidence) (cs : List Claim) :
    review check_df16c6745c49_8 e cs = .matchesText ↔ applies check_df16c6745c49_8 e cs :=
  matches_iff check_df16c6745c49_8 e cs
example : tests check_df16c6745c49_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第三十条（节选）　鼓励村民按照公平、自愿、合法的原则，利用住宅或者其他资源参与村寨旅游开发等经营活动。
政策表述与事项
-/
def check_772b33a82ed0_30 : Rule := ⟨"", [.encourage], .none, "村民按照公平、自愿、合法的原则，利用住宅或者其他资源参与村寨旅游开发等经营活动"⟩
theorem rule_772b33a82ed0_30 (e : Evidence) (cs : List Claim) :
    review check_772b33a82ed0_30 e cs = .matchesText ↔ applies check_772b33a82ed0_30 e cs :=
  matches_iff check_772b33a82ed0_30 e cs
example : tests check_772b33a82ed0_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第三十三条（节选）　鼓励和支持村民委员会在乡、镇人民政府指导下，探索村寨物业管理模式。
政策表述与事项
-/
def check_772b33a82ed0_33 : Rule := ⟨"", [.encourage, .support], .none, "村民委员会在乡、镇人民政府指导下，探索村寨物业管理模式"⟩
theorem rule_772b33a82ed0_33 (e : Evidence) (cs : List Claim) :
    review check_772b33a82ed0_33 e cs = .matchesText ↔ applies check_772b33a82ed0_33 e cs :=
  matches_iff check_772b33a82ed0_33 e cs
example : tests check_772b33a82ed0_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第三十四条（节选）　鼓励、引导金融资本和社会资本参与村寨规划建设和发展。
政策表述与事项
-/
def check_772b33a82ed0_34 : Rule := ⟨"", [.encourage, .guide], .none, "金融资本和社会资本参与村寨规划建设和发展"⟩
theorem rule_772b33a82ed0_34 (e : Evidence) (cs : List Claim) :
    review check_772b33a82ed0_34 e cs = .matchesText ↔ applies check_772b33a82ed0_34 e cs :=
  matches_iff check_772b33a82ed0_34 e cs
example : tests check_772b33a82ed0_34 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第七条（节选）　鼓励、支持海绵城市建设科学研究和技术创新，推广应用海绵城市建设的新材料、新技术、新产品及智能化监测管理系统。
政策表述与事项
-/
def check_e478f5c14a75_7 : Rule := ⟨"", [.encourage, .support], .none, "海绵城市建设科学研究和技术创新，推广应用海绵城市建设的新材料、新技术、新产品及智能化监测管理系统"⟩
theorem rule_e478f5c14a75_7 (e : Evidence) (cs : List Claim) :
    review check_e478f5c14a75_7 e cs = .matchesText ↔ applies check_e478f5c14a75_7 e cs :=
  matches_iff check_e478f5c14a75_7 e cs
example : tests check_e478f5c14a75_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
