import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第十三条（节选）　各级人民政府鼓励和支持科研单位、有关学校及其他企业事业单位、个人采取多种形式，利用多种渠道发展农业技术推广事业，促进生产、科研、教育紧密结合，共同发展。
政策表述与事项
-/
def check_d819d76c342a_13 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "科研单位、有关学校及其他企业事业单位、个人采取多种形式，利用多种渠道发展农业技术推广事业，促进生产、科研、教育紧密结合，共同发展"⟩
theorem rule_d819d76c342a_13 (e : Evidence) (cs : List Claim) :
    review check_d819d76c342a_13 e cs = .matchesText ↔ applies check_d819d76c342a_13 e cs :=
  matches_iff check_d819d76c342a_13 e cs
example : tests check_d819d76c342a_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第三十四条（节选）　各级人民政府鼓励和引导企业等社会资金投入，确保农业技术推广经费持续稳步增长。
政策表述与事项
-/
def check_d819d76c342a_34 : Rule := ⟨"各级人民政府", [.encourage, .guide], .none, "企业等社会资金投入，确保农业技术推广经费持续稳步增长"⟩
theorem rule_d819d76c342a_34 (e : Evidence) (cs : List Claim) :
    review check_d819d76c342a_34 e cs = .matchesText ↔ applies check_d819d76c342a_34 e cs :=
  matches_iff check_d819d76c342a_34 e cs
example : tests check_d819d76c342a_34 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第十条（节选）　鼓励燃气经营企业建设智慧燃气平台，实时监测燃气设施运营。
政策表述与事项
-/
def check_4cbf957d3e1e_10 : Rule := ⟨"", [.encourage], .none, "燃气经营企业建设智慧燃气平台，实时监测燃气设施运营"⟩
theorem rule_4cbf957d3e1e_10 (e : Evidence) (cs : List Claim) :
    review check_4cbf957d3e1e_10 e cs = .matchesText ↔ applies check_4cbf957d3e1e_10 e cs :=
  matches_iff check_4cbf957d3e1e_10 e cs
example : tests check_4cbf957d3e1e_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第十五条（节选）　鼓励将文明行为相关内容纳入居民公约、村规民约、管理规约和行业协会章程，成员共同遵守。
政策表述与事项
-/
def check_5234542de907_15 : Rule := ⟨"", [.encourage], .none, "将文明行为相关内容纳入居民公约、村规民约、管理规约和行业协会章程，成员共同遵守"⟩
theorem rule_5234542de907_15 (e : Evidence) (cs : List Claim) :
    review check_5234542de907_15 e cs = .matchesText ↔ applies check_5234542de907_15 e cs :=
  matches_iff check_5234542de907_15 e cs
example : tests check_5234542de907_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第四条（节选）　鼓励、支持采用先进节水技术和工艺，发展节水型工农业和其他各业，建立节水防污型社会。
政策表述与事项
-/
def check_a63113e4cea6_4 : Rule := ⟨"", [.encourage, .support], .none, "采用先进节水技术和工艺，发展节水型工农业和其他各业，建立节水防污型社会"⟩
theorem rule_a63113e4cea6_4 (e : Evidence) (cs : List Claim) :
    review check_a63113e4cea6_4 e cs = .matchesText ↔ applies check_a63113e4cea6_4 e cs :=
  matches_iff check_a63113e4cea6_4 e cs
example : tests check_a63113e4cea6_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
