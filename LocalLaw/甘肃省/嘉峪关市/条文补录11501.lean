import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第四十七条（节选）　业主共同决定由物业服务人提供物业服务的，可以授权业主委员会或者物业管理委员会进行招标，继续聘用原物业服务人的除外。
选择分支的明文例外
-/
def check_7aabbf2f887c_47 : Rule :=
  ⟨"业主共同决定由物业服务人提供物业服务的，可以授权业主委员会或者物业管理委员会进行招标，继续聘用原物业服务人的除外。", "业主共同决定由物业服务人提供物业服务的，可以授权业主委员会或者物业管理委员会进行招标", "继续聘用原物业服务人的", .option⟩
theorem rule_7aabbf2f887c_47 (e : Evidence) :
    (review check_7aabbf2f887c_47 e = .setAside ↔ e.generalCase check_7aabbf2f887c_47.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_7aabbf2f887c_47.exception = .yes) ∧
    (e.generalCase check_7aabbf2f887c_47.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_7aabbf2f887c_47.exception = .no → review check_7aabbf2f887c_47 e = active check_7aabbf2f887c_47 e) :=
  ⟨exception_iff check_7aabbf2f887c_47 e, ordinary check_7aabbf2f887c_47 e⟩
example : tests check_7aabbf2f887c_47 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
