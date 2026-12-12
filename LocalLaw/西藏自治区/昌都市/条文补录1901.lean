import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第十六条（节选）　鼓励有条件的组织和个人经城市绿化主管部门批准，建设经营花圃、苗圃、公园、小游园等，积极参与本市城市绿化工作。
政策表述与资格
-/
def check_31bf17b1427c_16 : Rule := ⟨"", [.encourage], .qualification "有条件的", "组织和个人经城市绿化主管部门批准，建设经营花圃、苗圃、公园、小游园等，积极参与本市城市绿化工作"⟩
theorem rule_31bf17b1427c_16 (e : Evidence) (cs : List Claim) :
    review check_31bf17b1427c_16 e cs = .matchesText ↔ applies check_31bf17b1427c_16 e cs :=
  matches_iff check_31bf17b1427c_16 e cs
example : tests check_31bf17b1427c_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第三十条（节选）　鼓励社会组织发挥公益优势，参与红色资源宣传讲解、史料征集等工作。
政策表述与事项
-/
def check_4524668c2df9_30 : Rule := ⟨"", [.encourage], .none, "社会组织发挥公益优势，参与红色资源宣传讲解、史料征集等工作"⟩
theorem rule_4524668c2df9_30 (e : Evidence) (cs : List Claim) :
    review check_4524668c2df9_30 e cs = .matchesText ↔ applies check_4524668c2df9_30 e cs :=
  matches_iff check_4524668c2df9_30 e cs
example : tests check_4524668c2df9_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第十五条（节选）　鼓励芒康盐井古盐田所有人或者使用人合理、适度、可持续地利用芒康盐井古盐田历史文化资源，发挥其公共文化服务和社会教育功能，传承弘扬优秀井盐历史文化和技艺。
政策表述与事项
-/
def check_32a775fc5d39_15 : Rule := ⟨"", [.encourage], .none, "芒康盐井古盐田所有人或者使用人合理、适度、可持续地利用芒康盐井古盐田历史文化资源，发挥其公共文化服务和社会教育功能，传承弘扬优秀井盐历史文化和技艺"⟩
theorem rule_32a775fc5d39_15 (e : Evidence) (cs : List Claim) :
    review check_32a775fc5d39_15 e cs = .matchesText ↔ applies check_32a775fc5d39_15 e cs :=
  matches_iff check_32a775fc5d39_15 e cs
example : tests check_32a775fc5d39_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
