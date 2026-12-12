import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第十一条（节选）　既有居民住宅的供水设施应当由供水企业配合县（区）人民政府采取措施逐步改造，实现一户一表、计量到户。
配合办理义务核对
-/
def check_a9b90ffd6e59_11 : Rule := ⟨"既有居民住宅的供水设施", "供水企业", .duty, .cooperate, "县（区）人民政府", "采取措施逐步改造，实现一户一表、计量到户"⟩
theorem rule_a9b90ffd6e59_11 (e : Evidence) :
    review check_a9b90ffd6e59_11 e = outcome .duty (e check_a9b90ffd6e59_11).performed ∧
      outcome .duty (e check_a9b90ffd6e59_11).performed ≠ .pending ↔
    corresponds check_a9b90ffd6e59_11 e ∧ outcome .duty (e check_a9b90ffd6e59_11).performed ≠ .pending :=
  review_iff check_a9b90ffd6e59_11 e
example : tests check_a9b90ffd6e59_11 =
    [.otherArrangement, .otherArrangement, .fulfilled, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第二十七条（节选）　市自然资源规划、城乡建设、住房保障房产主管部门应当会同有关部门，推进既有建筑节能改造，执行新建建筑强制性节能标准，减少能源消耗和大气污染物排放。
会同办理义务核对
-/
def check_28e72d5853b2_27 : Rule := ⟨"", "市自然资源规划、城乡建设、住房保障房产主管部门", .duty, .joint, "有关部门", "推进既有建筑节能改造，执行新建建筑强制性节能标准，减少能源消耗和大气污染物排放"⟩
theorem rule_28e72d5853b2_27 (e : Evidence) :
    review check_28e72d5853b2_27 e = outcome .duty (e check_28e72d5853b2_27).performed ∧
      outcome .duty (e check_28e72d5853b2_27).performed ≠ .pending ↔
    corresponds check_28e72d5853b2_27 e ∧ outcome .duty (e check_28e72d5853b2_27).performed ≠ .pending :=
  review_iff check_28e72d5853b2_27 e
example : tests check_28e72d5853b2_27 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
