import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第十三条（节选）　鼓励推行标准地改革和产业定制地配置模式，实现用地前期开发标准化和周边配套定制化，中期准入要求标准化和配置方式定制化，后期供后管理标准化和配套服务定制化。
政策表述与事项
-/
def check_8ab36ce845a7_13 : Rule := ⟨"", [.encourage], .none, "推行标准地改革和产业定制地配置模式，实现用地前期开发标准化和周边配套定制化，中期准入要求标准化和配置方式定制化，后期供后管理标准化和配套服务定制化"⟩
theorem rule_8ab36ce845a7_13 (e : Evidence) (cs : List Claim) :
    review check_8ab36ce845a7_13 e cs = .matchesText ↔ applies check_8ab36ce845a7_13 e cs :=
  matches_iff check_8ab36ce845a7_13 e cs
example : tests check_8ab36ce845a7_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第二十七条（节选）　鼓励市场主体通过主动履行义务、纠正失信行为、消除不利影响等方式，修复自身信用。
政策表述与事项
-/
def check_8ab36ce845a7_27 : Rule := ⟨"", [.encourage], .none, "市场主体通过主动履行义务、纠正失信行为、消除不利影响等方式，修复自身信用"⟩
theorem rule_8ab36ce845a7_27 (e : Evidence) (cs : List Claim) :
    review check_8ab36ce845a7_27 e cs = .matchesText ↔ applies check_8ab36ce845a7_27 e cs :=
  matches_iff check_8ab36ce845a7_27 e cs
example : tests check_8ab36ce845a7_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第八条（节选）　鼓励实施房屋品质提升工程，探索建立房屋安全体检、房屋安全管理资金、房屋质量安全保险等房屋全生命周期安全管理制度。
政策表述与事项
-/
def check_c2db54eb4bf2_8 : Rule := ⟨"", [.encourage], .none, "实施房屋品质提升工程，探索建立房屋安全体检、房屋安全管理资金、房屋质量安全保险等房屋全生命周期安全管理制度"⟩
theorem rule_c2db54eb4bf2_8 (e : Evidence) (cs : List Claim) :
    review check_c2db54eb4bf2_8 e cs = .matchesText ↔ applies check_c2db54eb4bf2_8 e cs :=
  matches_iff check_c2db54eb4bf2_8 e cs
example : tests check_c2db54eb4bf2_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第十条（节选）　鼓励和支持通过生态护岸、景观绿化、截污治污、堤防修复、滨水空间改造、清淤疏浚等措施，保护、建设和修复河道生态系统。
政策表述与事项
-/
def check_f9994dfa1545_10 : Rule := ⟨"", [.encourage, .support], .none, "通过生态护岸、景观绿化、截污治污、堤防修复、滨水空间改造、清淤疏浚等措施，保护、建设和修复河道生态系统"⟩
theorem rule_f9994dfa1545_10 (e : Evidence) (cs : List Claim) :
    review check_f9994dfa1545_10 e cs = .matchesText ↔ applies check_f9994dfa1545_10 e cs :=
  matches_iff check_f9994dfa1545_10 e cs
example : tests check_f9994dfa1545_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第二十条（节选）　鼓励瓶装燃气用户使用防损、抗老化的连接管并按期更换，安装使用带有熄火保护装置的燃气燃烧器具。
政策表述与事项
-/
def check_ad0bf28ba75d_20 : Rule := ⟨"", [.encourage], .none, "瓶装燃气用户使用防损、抗老化的连接管并按期更换，安装使用带有熄火保护装置的燃气燃烧器具"⟩
theorem rule_ad0bf28ba75d_20 (e : Evidence) (cs : List Claim) :
    review check_ad0bf28ba75d_20 e cs = .matchesText ↔ applies check_ad0bf28ba75d_20 e cs :=
  matches_iff check_ad0bf28ba75d_20 e cs
example : tests check_ad0bf28ba75d_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第六条（节选）　鼓励和支持生活垃圾分类投放、收集、运输和处理新技术、新工艺、新材料、新装备的研究、开发和推广应用，提高生活垃圾分类的科技水平。
政策表述与事项
-/
def check_2488ea1ba969_6 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾分类投放、收集、运输和处理新技术、新工艺、新材料、新装备的研究、开发和推广应用，提高生活垃圾分类的科技水平"⟩
theorem rule_2488ea1ba969_6 (e : Evidence) (cs : List Claim) :
    review check_2488ea1ba969_6 e cs = .matchesText ↔ applies check_2488ea1ba969_6 e cs :=
  matches_iff check_2488ea1ba969_6 e cs
example : tests check_2488ea1ba969_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
