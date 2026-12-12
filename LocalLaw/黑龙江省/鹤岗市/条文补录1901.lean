import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第十七条（节选）　鼓励公园广场管理机构运用信息化、智能化方式提供服务，实现信息公开和动态监管，提高公园广场管理服务质量。
政策表述与事项
-/
def check_2908e4d3bf54_17 : Rule := ⟨"", [.encourage], .none, "公园广场管理机构运用信息化、智能化方式提供服务，实现信息公开和动态监管，提高公园广场管理服务质量"⟩
theorem rule_2908e4d3bf54_17 (e : Evidence) (cs : List Claim) :
    review check_2908e4d3bf54_17 e cs = .matchesText ↔ applies check_2908e4d3bf54_17 e cs :=
  matches_iff check_2908e4d3bf54_17 e cs
example : tests check_2908e4d3bf54_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第八条（节选）　鼓励推进智慧城市公厕管理工作，为如厕者提供智能服务。
政策表述与事项
-/
def check_1f9db7944e8a_8 : Rule := ⟨"", [.encourage], .none, "推进智慧城市公厕管理工作，为如厕者提供智能服务"⟩
theorem rule_1f9db7944e8a_8 (e : Evidence) (cs : List Claim) :
    review check_1f9db7944e8a_8 e cs = .matchesText ↔ applies check_1f9db7944e8a_8 e cs :=
  matches_iff check_1f9db7944e8a_8 e cs
example : tests check_1f9db7944e8a_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第十九条（节选）　鼓励居民住宅区应用大数据、人工智能等新技术，采用城市消防远程监控系统、电气火灾智能监测、电动车智能充电设施、智能电梯控制系统等技防、物防措施。
政策表述与事项
-/
def check_c95a34ffa890_19 : Rule := ⟨"", [.encourage], .none, "居民住宅区应用大数据、人工智能等新技术，采用城市消防远程监控系统、电气火灾智能监测、电动车智能充电设施、智能电梯控制系统等技防、物防措施"⟩
theorem rule_c95a34ffa890_19 (e : Evidence) (cs : List Claim) :
    review check_c95a34ffa890_19 e cs = .matchesText ↔ applies check_c95a34ffa890_19 e cs :=
  matches_iff check_c95a34ffa890_19 e cs
example : tests check_c95a34ffa890_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
