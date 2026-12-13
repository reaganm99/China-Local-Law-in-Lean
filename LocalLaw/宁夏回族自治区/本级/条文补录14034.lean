import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第十一条（节选）　对未依法依规履行生态环境保护职责或者履行职责不到位的人民政府及其相关部门，自治区生态环境主管部门应当会同有关部门依法约谈所在地设区的市、县（市、区）人民政府及其相关部门以及宁东能源化工基地管理委员会主要负责人，督促被约谈地区的人民政府落实约谈要求，并对整改情况进行监督检查。
会同办理义务核对
-/
def check_9caedf8acae3_11 : Rule := ⟨"对未依法依规履行生态环境保护职责或者履行职责不到位的人民政府及其相关部门，", "自治区生态环境主管部门", .duty, .joint, "有关部门", "依法约谈所在地设区的市、县（市、区）人民政府及其相关部门以及宁东能源化工基地管理委员会主要负责人，督促被约谈地区的人民政府落实约谈要求，并对整改情况进行监督检查"⟩
theorem rule_9caedf8acae3_11 (e : Evidence) :
    review check_9caedf8acae3_11 e = outcome .duty (e check_9caedf8acae3_11).performed ∧
      outcome .duty (e check_9caedf8acae3_11).performed ≠ .pending ↔
    corresponds check_9caedf8acae3_11 e ∧ outcome .duty (e check_9caedf8acae3_11).performed ≠ .pending :=
  review_iff check_9caedf8acae3_11 e
example : tests check_9caedf8acae3_11 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
