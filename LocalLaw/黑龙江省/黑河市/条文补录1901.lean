import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第六条（节选）　鼓励和支持寒区试车产业自主创新，加强寒区试车产业人才的培养、引进和使用，提高寒区试车科技成果转化和产业化水平，推进寒区试车产业高质量发展。
政策表述与事项
-/
def check_886aef6abb1e_6 : Rule := ⟨"", [.encourage, .support], .none, "寒区试车产业自主创新，加强寒区试车产业人才的培养、引进和使用，提高寒区试车科技成果转化和产业化水平，推进寒区试车产业高质量发展"⟩
theorem rule_886aef6abb1e_6 (e : Evidence) (cs : List Claim) :
    review check_886aef6abb1e_6 e cs = .matchesText ↔ applies check_886aef6abb1e_6 e cs :=
  matches_iff check_886aef6abb1e_6 e cs
example : tests check_886aef6abb1e_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第七条（节选）　鼓励和支持试车单位、试车服务机构开展汽车展览展示、汽车赛事、驾乘体验等活动，促进寒区试车产业与旅游、康养、文化、体育等相关产业融合发展。
政策表述与事项
-/
def check_886aef6abb1e_7 : Rule := ⟨"", [.encourage, .support], .none, "试车单位、试车服务机构开展汽车展览展示、汽车赛事、驾乘体验等活动，促进寒区试车产业与旅游、康养、文化、体育等相关产业融合发展"⟩
theorem rule_886aef6abb1e_7 (e : Evidence) (cs : List Claim) :
    review check_886aef6abb1e_7 e cs = .matchesText ↔ applies check_886aef6abb1e_7 e cs :=
  matches_iff check_886aef6abb1e_7 e cs
example : tests check_886aef6abb1e_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第十二条（节选）　鼓励和支持智能网联汽车寒区道路测试、示范应用，加强相关场景示范建设，满足智能网联汽车及关键零部件的测试和评价需求，提高寒区试车产业服务供给适配能力。
政策表述与事项
-/
def check_886aef6abb1e_12 : Rule := ⟨"", [.encourage, .support], .none, "智能网联汽车寒区道路测试、示范应用，加强相关场景示范建设，满足智能网联汽车及关键零部件的测试和评价需求，提高寒区试车产业服务供给适配能力"⟩
theorem rule_886aef6abb1e_12 (e : Evidence) (cs : List Claim) :
    review check_886aef6abb1e_12 e cs = .matchesText ↔ applies check_886aef6abb1e_12 e cs :=
  matches_iff check_886aef6abb1e_12 e cs
example : tests check_886aef6abb1e_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第六条（节选）　鼓励单位和个人参与网格化管理服务，推动建立全民网格员机制。
政策表述与事项
-/
def check_0b076f2f1946_6 : Rule := ⟨"", [.encourage], .none, "单位和个人参与网格化管理服务，推动建立全民网格员机制"⟩
theorem rule_0b076f2f1946_6 (e : Evidence) (cs : List Claim) :
    review check_0b076f2f1946_6 e cs = .matchesText ↔ applies check_0b076f2f1946_6 e cs :=
  matches_iff check_0b076f2f1946_6 e cs
example : tests check_0b076f2f1946_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
