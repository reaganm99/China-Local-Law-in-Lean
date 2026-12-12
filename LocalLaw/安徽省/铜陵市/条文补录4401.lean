import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第八条（节选）　县、区城市生活污水主管部门应当会同同级城市管理行政执法部门在食品摊贩相对集中区域合理建设污水集中倾倒收集设施。
会同办理义务核对
-/
def check_0ab94f3eed60_8 : Rule := ⟨"", "县、区城市生活污水主管部门", .duty, .joint, "同级城市管理行政执法部门", "在食品摊贩相对集中区域合理建设污水集中倾倒收集设施"⟩
theorem rule_0ab94f3eed60_8 (e : Evidence) :
    review check_0ab94f3eed60_8 e = outcome .duty (e check_0ab94f3eed60_8).performed ∧
      outcome .duty (e check_0ab94f3eed60_8).performed ≠ .pending ↔
    corresponds check_0ab94f3eed60_8 e ∧ outcome .duty (e check_0ab94f3eed60_8).performed ≠ .pending :=
  review_iff check_0ab94f3eed60_8 e
example : tests check_0ab94f3eed60_8 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
