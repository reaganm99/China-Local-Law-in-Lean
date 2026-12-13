import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第二十二条（节选）　新区开发、城市更新以及住宅建设项目需要配套建设中小学校、幼儿园的，除政府组织建设外，可以委托开发建设单位根据中小学校、幼儿园专项规划及有关规定予以配套建设。
按明文援引核对办理
-/
def check_2e9d104412a2_22 : Rule :=
  ⟨"新区开发、城市更新以及住宅建设项目需要配套建设中小学校、幼儿园的，除政府组织建设外，可以委托开发建设单位", "根据", "中小学校、幼儿园专项规划及有关规定", "予以配套建设", .direct⟩
theorem rule_2e9d104412a2_22 (e : Evidence) :
    review check_2e9d104412a2_22 e = success check_2e9d104412a2_22.mode ↔
    e.scope check_2e9d104412a2_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2e9d104412a2_22.authority = .yes ∧ e.version check_2e9d104412a2_22.authority = .yes ∧
    route check_2e9d104412a2_22 e = .yes ∧ e.performed check_2e9d104412a2_22.act = .yes ∧
    e.conformity check_2e9d104412a2_22.authority check_2e9d104412a2_22.act = .yes :=
  success_iff check_2e9d104412a2_22 e
example : tests check_2e9d104412a2_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第二十三条（节选）　供餐单位应当配备专用的食品留样柜，实行双人双锁，专人负责管理，按照规定进行留样。
按明文援引核对办理
-/
def check_1074fba9df06_23 : Rule :=
  ⟨"供餐单位应当配备专用的食品留样柜，实行双人双锁，专人负责管理，", "按照", "规定", "进行留样", .direct⟩
theorem rule_1074fba9df06_23 (e : Evidence) :
    review check_1074fba9df06_23 e = success check_1074fba9df06_23.mode ↔
    e.scope check_1074fba9df06_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1074fba9df06_23.authority = .yes ∧ e.version check_1074fba9df06_23.authority = .yes ∧
    route check_1074fba9df06_23 e = .yes ∧ e.performed check_1074fba9df06_23.act = .yes ∧
    e.conformity check_1074fba9df06_23.authority check_1074fba9df06_23.act = .yes :=
  success_iff check_1074fba9df06_23 e
example : tests check_1074fba9df06_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
