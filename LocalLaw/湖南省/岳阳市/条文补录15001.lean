import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第三十条（节选）　向实验区引进或者放生外来物种应当事先征求保护区管理机构的意见，并按照《湖南省外来物种管理条例》的规定，经有关行政主管部门许可。
按明文援引核对办理
-/
def check_6c24c17b7428_30 : Rule :=
  ⟨"向实验区引进或者放生外来物种应当事先征求保护区管理机构的意见，并", "按照", "《湖南省外来物种管理条例》的规定", "经有关行政主管部门许可", .direct⟩
theorem rule_6c24c17b7428_30 (e : Evidence) :
    review check_6c24c17b7428_30 e = success check_6c24c17b7428_30.mode ↔
    e.scope check_6c24c17b7428_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6c24c17b7428_30.authority = .yes ∧ e.version check_6c24c17b7428_30.authority = .yes ∧
    route check_6c24c17b7428_30 e = .yes ∧ e.performed check_6c24c17b7428_30.act = .yes ∧
    e.conformity check_6c24c17b7428_30.authority check_6c24c17b7428_30.act = .yes :=
  success_iff check_6c24c17b7428_30 e
example : tests check_6c24c17b7428_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
