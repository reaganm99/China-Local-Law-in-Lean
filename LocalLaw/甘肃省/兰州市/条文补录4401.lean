import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第十一条（节选）　市、县（区）供水行政主管部门应当会同相关部门，根据上一级人民政府供水专项规划、本级国民经济和社会发展规划、国土空间规划以及水资源综合规划编制供水专项规划。
会同办理义务核对
-/
def check_e6bc8387b3b0_11 : Rule := ⟨"", "市、县（区）供水行政主管部门", .duty, .joint, "相关部门", "根据上一级人民政府供水专项规划、本级国民经济和社会发展规划、国土空间规划以及水资源综合规划编制供水专项规划"⟩
theorem rule_e6bc8387b3b0_11 (e : Evidence) :
    review check_e6bc8387b3b0_11 e = outcome .duty (e check_e6bc8387b3b0_11).performed ∧
      outcome .duty (e check_e6bc8387b3b0_11).performed ≠ .pending ↔
    corresponds check_e6bc8387b3b0_11 e ∧ outcome .duty (e check_e6bc8387b3b0_11).performed ≠ .pending :=
  review_iff check_e6bc8387b3b0_11 e
example : tests check_e6bc8387b3b0_11 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第五条（节选）　本市的重点工程，由市计划行政主管部门会同市建设行政主管部门在已列入当年计划的建设项目中进行筛选，征求其他相关行政主管部门的意见并进行综合平衡，提出初步意见报市人民政府确定。
会同分工核对
-/
def check_c5bd880177c3_5 : Rule := ⟨"本市的重点工程，", "市计划行政主管部门", .assignment, .joint, "市建设行政主管部门", "在已列入当年计划的建设项目中进行筛选，征求其他相关行政主管部门的意见并进行综合平衡，提出初步意见报市人民政府确定"⟩
theorem rule_c5bd880177c3_5 (e : Evidence) :
    review check_c5bd880177c3_5 e = outcome .assignment (e check_c5bd880177c3_5).performed ∧
      outcome .assignment (e check_c5bd880177c3_5).performed ≠ .pending ↔
    corresponds check_c5bd880177c3_5 e ∧ outcome .assignment (e check_c5bd880177c3_5).performed ≠ .pending :=
  review_iff check_c5bd880177c3_5 e
example : tests check_c5bd880177c3_5 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第十四条（节选）　七里河区、西固区已纳入城市规划建设用地范围内的镇的控制性详细规划，由市城乡规划主管部门会同所在地的区人民政府组织编制，报市人民政府审批。
会同分工核对
-/
def check_63e4f5ba690c_14 : Rule := ⟨"七里河区、西固区已纳入城市规划建设用地范围内的镇的控制性详细规划，", "市城乡规划主管部门", .assignment, .joint, "所在地的区人民政府", "组织编制，报市人民政府审批"⟩
theorem rule_63e4f5ba690c_14 (e : Evidence) :
    review check_63e4f5ba690c_14 e = outcome .assignment (e check_63e4f5ba690c_14).performed ∧
      outcome .assignment (e check_63e4f5ba690c_14).performed ≠ .pending ↔
    corresponds check_63e4f5ba690c_14 e ∧ outcome .assignment (e check_63e4f5ba690c_14).performed ≠ .pending :=
  review_iff check_63e4f5ba690c_14 e
example : tests check_63e4f5ba690c_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第十三条（节选）　确需征用、占用无公害蔬菜生产基地的，按有关审批权限和程序，由国土资源行政管理部门会同农业行政主管部门办理征用、占用手续。
会同分工核对
-/
def check_903d833d992e_13 : Rule := ⟨"确需征用、占用无公害蔬菜生产基地的，按有关审批权限和程序，", "国土资源行政管理部门", .assignment, .joint, "农业行政主管部门", "办理征用、占用手续"⟩
theorem rule_903d833d992e_13 (e : Evidence) :
    review check_903d833d992e_13 e = outcome .assignment (e check_903d833d992e_13).performed ∧
      outcome .assignment (e check_903d833d992e_13).performed ≠ .pending ↔
    corresponds check_903d833d992e_13 e ∧ outcome .assignment (e check_903d833d992e_13).performed ≠ .pending :=
  review_iff check_903d833d992e_13 e
example : tests check_903d833d992e_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
