import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第二十三条（节选）　市人民政府、秦安县人民政府文物行政部门应当会同有关部门，完善文物保护安全防控措施，依托现代科技手段，对大地湾遗址本体保护状况和周边环境实施数字化、智慧化监测。
会同办理义务核对
-/
def check_a1631e0166f2_23 : Rule := ⟨"", "市人民政府、秦安县人民政府文物行政部门", .duty, .joint, "有关部门", "完善文物保护安全防控措施，依托现代科技手段，对大地湾遗址本体保护状况和周边环境实施数字化、智慧化监测"⟩
theorem rule_a1631e0166f2_23 (e : Evidence) :
    review check_a1631e0166f2_23 e = outcome .duty (e check_a1631e0166f2_23).performed ∧
      outcome .duty (e check_a1631e0166f2_23).performed ≠ .pending ↔
    corresponds check_a1631e0166f2_23 e ∧ outcome .duty (e check_a1631e0166f2_23).performed ≠ .pending :=
  review_iff check_a1631e0166f2_23 e
example : tests check_a1631e0166f2_23 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
