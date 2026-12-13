import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第十一条（节选）　城市道路红线外与建筑外缘之间的城镇公共道路具备停车条件的，可以由城市管理主管部门依照本条例第十二条、第十四条规定组织施划停车泊位。
按明文援引核对办理
-/
def check_30470bf9a6cb_11 : Rule :=
  ⟨"城市道路红线外与建筑外缘之间的城镇公共道路具备停车条件的，可以由城市管理主管部门", "依照", "本条例第十二条、第十四条规定", "组织施划停车泊位", .direct⟩
theorem rule_30470bf9a6cb_11 (e : Evidence) :
    review check_30470bf9a6cb_11 e = success check_30470bf9a6cb_11.mode ↔
    e.scope check_30470bf9a6cb_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_30470bf9a6cb_11.authority = .yes ∧ e.version check_30470bf9a6cb_11.authority = .yes ∧
    route check_30470bf9a6cb_11 e = .yes ∧ e.performed check_30470bf9a6cb_11.act = .yes ∧
    e.conformity check_30470bf9a6cb_11.authority check_30470bf9a6cb_11.act = .yes :=
  success_iff check_30470bf9a6cb_11 e
example : tests check_30470bf9a6cb_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
