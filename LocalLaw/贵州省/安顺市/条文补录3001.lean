import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第五十二条（节选）　法规标题的题注应当载明制定机关、通过日期、批准机关、批准日期。
明示记载内容核对
-/
def check_f014f29b09b3_52 : Rule := ⟨"法规标题的题注", .record, none, "载明", "制定机关、通过日期、批准机关、批准日期", []⟩
theorem rule_f014f29b09b3_52 (e : Evidence) :
    review check_f014f29b09b3_52 e = .unmet ↔ deficient check_f014f29b09b3_52 e :=
  gap_iff check_f014f29b09b3_52 e
example : tests check_f014f29b09b3_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第十五条（节选）　餐饮、住宿、娱乐等经营者以旅游者消费为前提，附赠停车服务的，应当明确告知旅游者。
说明与告知内容核对
-/
def check_8aa33b648334_15 : Rule := ⟨"餐饮、住宿、娱乐等经营者以旅游者消费为前提，附赠停车服务的，", .explain, some "明确", "告知", "旅游者", []⟩
theorem rule_8aa33b648334_15 (e : Evidence) :
    review check_8aa33b648334_15 e = .unmet ↔ deficient check_8aa33b648334_15 e :=
  gap_iff check_8aa33b648334_15 e
example : tests check_8aa33b648334_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
