import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第三十七条（节选）　城市绿化补偿费、绿化赔偿费等收费标准，由市财政、价格行政主管部门会同市城市绿化行政主管部门按照国家、省有关规定制定。
会同分工核对
-/
def check_5ac078019551_37 : Rule := ⟨"城市绿化补偿费、绿化赔偿费等收费标准，", "市财政、价格行政主管部门", .assignment, .joint, "市城市绿化行政主管部门", "按照国家、省有关规定制定"⟩
theorem rule_5ac078019551_37 (e : Evidence) :
    review check_5ac078019551_37 e = outcome .assignment (e check_5ac078019551_37).performed ∧
      outcome .assignment (e check_5ac078019551_37).performed ≠ .pending ↔
    corresponds check_5ac078019551_37 e ∧ outcome .assignment (e check_5ac078019551_37).performed ≠ .pending :=
  review_iff check_5ac078019551_37 e
example : tests check_5ac078019551_37 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
