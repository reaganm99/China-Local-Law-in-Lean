import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第四十二条（节选）　前期物业服务收费实行政府指导价，由市、县（市、区）人民政府价格主管部门会同同级住房城乡建设主管部门制定物业服务收费的基准价及其浮动幅度，并向社会公布。
会同分工核对
-/
def check_a0526a89e243_42 : Rule := ⟨"前期物业服务收费实行政府指导价，", "市、县（市、区）人民政府价格主管部门", .assignment, .joint, "同级住房城乡建设主管部门", "制定物业服务收费的基准价及其浮动幅度，并向社会公布"⟩
theorem rule_a0526a89e243_42 (e : Evidence) :
    review check_a0526a89e243_42 e = outcome .assignment (e check_a0526a89e243_42).performed ∧
      outcome .assignment (e check_a0526a89e243_42).performed ≠ .pending ↔
    corresponds check_a0526a89e243_42 e ∧ outcome .assignment (e check_a0526a89e243_42).performed ≠ .pending :=
  review_iff check_a0526a89e243_42 e
example : tests check_a0526a89e243_42 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第十三条（节选）　市、县（市、区）人民政府新闻出版主管部门应当会同文广旅游体育等有关部门，加强全民阅读服务设施的数字化和信息化建设，推动利用互联网等现代传播技术提供数字阅读服务。
会同办理义务核对
-/
def check_83cae6f57241_13 : Rule := ⟨"", "市、县（市、区）人民政府新闻出版主管部门", .duty, .joint, "文广旅游体育等有关部门", "加强全民阅读服务设施的数字化和信息化建设，推动利用互联网等现代传播技术提供数字阅读服务"⟩
theorem rule_83cae6f57241_13 (e : Evidence) :
    review check_83cae6f57241_13 e = outcome .duty (e check_83cae6f57241_13).performed ∧
      outcome .duty (e check_83cae6f57241_13).performed ≠ .pending ↔
    corresponds check_83cae6f57241_13 e ∧ outcome .duty (e check_83cae6f57241_13).performed ≠ .pending :=
  review_iff check_83cae6f57241_13 e
example : tests check_83cae6f57241_13 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
