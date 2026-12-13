import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第十一条（节选）　州、县人民政府组织编制本行政区域的国土空间规划，应当坚持生态优先、科学有序，统筹安排生态、农业、城镇等功能空间，优化国土空间结构和布局，统领国土空间利用任务。
主语或事项与履行记录
-/
def check_5f7d6001e15f_11 : Rule :=
  ⟨"州、县人民政府组织编制本行政区域的国土空间规划，", .subject, "应当坚持生态优先、科学有序，统筹安排生态、农业、城镇等功能空间，优化国土空间结构和布局，统领国土空间利用任务"⟩
theorem rule_5f7d6001e15f_11 (e : Evidence) :
    review check_5f7d6001e15f_11 e = .supports ↔ e.scope check_5f7d6001e15f_11.lead = .yes ∧
      e.subject check_5f7d6001e15f_11.lead = .yes ∧ frameMatches check_5f7d6001e15f_11 e = .yes ∧ e.excepted = .no ∧
      found check_5f7d6001e15f_11 e true = true ∧ found check_5f7d6001e15f_11 e false = false :=
  support_iff check_5f7d6001e15f_11 e
example : tests check_5f7d6001e15f_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
