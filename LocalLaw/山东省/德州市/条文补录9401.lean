import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第二十条（节选）　市绿化行政主管部门按照有关规定，对城市古树名木及树龄五十年以上不足一百年的古树后备资源实行统一管理，建立档案、标志和电子信息数据库，划定保护范围，落实管护责任单位，加强养护管理。
按明文援引核对办理
-/
def check_fc2b1d646032_20 : Rule :=
  ⟨"市绿化行政主管部门", "按照", "有关规定", "对城市古树名木及树龄五十年以上不足一百年的古树后备资源实行统一管理，建立档案、标志和电子信息数据库，划定保护范围，落实管护责任单位，加强养护管理", .direct⟩
theorem rule_fc2b1d646032_20 (e : Evidence) :
    review check_fc2b1d646032_20 e = success check_fc2b1d646032_20.mode ↔
    e.scope check_fc2b1d646032_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fc2b1d646032_20.authority = .yes ∧ e.version check_fc2b1d646032_20.authority = .yes ∧
    route check_fc2b1d646032_20 e = .yes ∧ e.performed check_fc2b1d646032_20.act = .yes ∧
    e.conformity check_fc2b1d646032_20.authority check_fc2b1d646032_20.act = .yes :=
  success_iff check_fc2b1d646032_20 e
example : tests check_fc2b1d646032_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
