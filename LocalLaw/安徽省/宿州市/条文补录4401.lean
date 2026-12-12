import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第十一条（节选）　市、县（区）人民政府水行政主管部门应当会同有关部门，对本行政区域内水资源数量、质量、生态环境、地下水富水地段、允许开采量等情况进行综合科学考察和调查评价，加强对南水北调、淮水北调等外调水资源和新汴河、朱仙庄－芦岭塌陷区等河流、湖库的地表水资源的调查评价。
会同办理义务核对
-/
def check_3287b0b949c7_11 : Rule := ⟨"", "市、县（区）人民政府水行政主管部门", .duty, .joint, "有关部门", "对本行政区域内水资源数量、质量、生态环境、地下水富水地段、允许开采量等情况进行综合科学考察和调查评价，加强对南水北调、淮水北调等外调水资源和新汴河、朱仙庄－芦岭塌陷区等河流、湖库的地表水资源的调查评价"⟩
theorem rule_3287b0b949c7_11 (e : Evidence) :
    review check_3287b0b949c7_11 e = outcome .duty (e check_3287b0b949c7_11).performed ∧
      outcome .duty (e check_3287b0b949c7_11).performed ≠ .pending ↔
    corresponds check_3287b0b949c7_11 e ∧ outcome .duty (e check_3287b0b949c7_11).performed ≠ .pending :=
  review_iff check_3287b0b949c7_11 e
example : tests check_3287b0b949c7_11 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
