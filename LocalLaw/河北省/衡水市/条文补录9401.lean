import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第五十条（节选）　本条例所称电梯安装、改造、修理、维护保养的具体范围，按照国家电梯施工类别划分相关规定执行。
按明文援引核对办理
-/
def check_3c3275fb22f5_50 : Rule :=
  ⟨"本条例所称电梯安装、改造、修理、维护保养的具体范围，", "按照", "国家电梯施工类别划分相关规定", "执行", .direct⟩
theorem rule_3c3275fb22f5_50 (e : Evidence) :
    review check_3c3275fb22f5_50 e = success check_3c3275fb22f5_50.mode ↔
    e.scope check_3c3275fb22f5_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3c3275fb22f5_50.authority = .yes ∧ e.version check_3c3275fb22f5_50.authority = .yes ∧
    route check_3c3275fb22f5_50 e = .yes ∧ e.performed check_3c3275fb22f5_50.act = .yes ∧
    e.conformity check_3c3275fb22f5_50.authority check_3c3275fb22f5_50.act = .yes :=
  success_iff check_3c3275fb22f5_50 e
example : tests check_3c3275fb22f5_50 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
