import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第五十六条（节选）　查询期限届满的，市公共信用信息归集和服务平台不得提供查询服务，国家、省另有规定的除外。
禁止分支的明文例外
-/
def check_515e0fb155dc_56 : Rule :=
  ⟨"查询期限届满的，市公共信用信息归集和服务平台不得提供查询服务，国家、省另有规定的除外。", "查询期限届满的，市公共信用信息归集和服务平台不得提供查询服务", "国家、省另有规定的", .ban⟩
theorem rule_515e0fb155dc_56 (e : Evidence) :
    (review check_515e0fb155dc_56 e = .setAside ↔ e.generalCase check_515e0fb155dc_56.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_515e0fb155dc_56.exception = .yes) ∧
    (e.generalCase check_515e0fb155dc_56.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_515e0fb155dc_56.exception = .no → review check_515e0fb155dc_56 e = active check_515e0fb155dc_56 e) :=
  ⟨exception_iff check_515e0fb155dc_56 e, ordinary check_515e0fb155dc_56 e⟩
example : tests check_515e0fb155dc_56 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
