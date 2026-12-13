import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第二十一条（节选）　运营期限届满前九个月，由交通运输主管部门按照本条例的规定重新选择该线路的经营企业。
按明文援引核对办理
-/
def check_f610e5a9c0ba_21 : Rule :=
  ⟨"运营期限届满前九个月，由交通运输主管部门", "按照", "本条例的规定", "重新选择该线路的经营企业", .direct⟩
theorem rule_f610e5a9c0ba_21 (e : Evidence) :
    review check_f610e5a9c0ba_21 e = success check_f610e5a9c0ba_21.mode ↔
    e.scope check_f610e5a9c0ba_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f610e5a9c0ba_21.authority = .yes ∧ e.version check_f610e5a9c0ba_21.authority = .yes ∧
    route check_f610e5a9c0ba_21 e = .yes ∧ e.performed check_f610e5a9c0ba_21.act = .yes ∧
    e.conformity check_f610e5a9c0ba_21.authority check_f610e5a9c0ba_21.act = .yes :=
  success_iff check_f610e5a9c0ba_21 e
example : tests check_f610e5a9c0ba_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
