import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第三十六条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_ebd26707a46a_36 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_ebd26707a46a_36 (e : Evidence) :
    review check_ebd26707a46a_36 e = success check_ebd26707a46a_36.mode ↔
    e.scope check_ebd26707a46a_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ebd26707a46a_36.authority = .yes ∧ e.version check_ebd26707a46a_36.authority = .yes ∧
    route check_ebd26707a46a_36 e = .yes ∧ e.performed check_ebd26707a46a_36.act = .yes ∧
    e.conformity check_ebd26707a46a_36.authority check_ebd26707a46a_36.act = .yes :=
  success_iff check_ebd26707a46a_36 e
example : tests check_ebd26707a46a_36 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第三十八条（节选）　在原有宅基地进行农村村民住宅建设的，按照有关规定执行。
按明文援引核对办理
-/
def check_e7117aa80d4e_38 : Rule :=
  ⟨"在原有宅基地进行农村村民住宅建设的，", "按照", "有关规定", "执行", .direct⟩
theorem rule_e7117aa80d4e_38 (e : Evidence) :
    review check_e7117aa80d4e_38 e = success check_e7117aa80d4e_38.mode ↔
    e.scope check_e7117aa80d4e_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e7117aa80d4e_38.authority = .yes ∧ e.version check_e7117aa80d4e_38.authority = .yes ∧
    route check_e7117aa80d4e_38 e = .yes ∧ e.performed check_e7117aa80d4e_38.act = .yes ∧
    e.conformity check_e7117aa80d4e_38.authority check_e7117aa80d4e_38.act = .yes :=
  success_iff check_e7117aa80d4e_38 e
example : tests check_e7117aa80d4e_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第十一条（节选）　网格划定后确需调整的，按照前款规定办理。
按明文援引核对办理
-/
def check_03d3aea62d63_11 : Rule :=
  ⟨"网格划定后确需调整的，", "按照", "前款规定", "办理", .direct⟩
theorem rule_03d3aea62d63_11 (e : Evidence) :
    review check_03d3aea62d63_11 e = success check_03d3aea62d63_11.mode ↔
    e.scope check_03d3aea62d63_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_03d3aea62d63_11.authority = .yes ∧ e.version check_03d3aea62d63_11.authority = .yes ∧
    route check_03d3aea62d63_11 e = .yes ∧ e.performed check_03d3aea62d63_11.act = .yes ∧
    e.conformity check_03d3aea62d63_11.authority check_03d3aea62d63_11.act = .yes :=
  success_iff check_03d3aea62d63_11 e
example : tests check_03d3aea62d63_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
