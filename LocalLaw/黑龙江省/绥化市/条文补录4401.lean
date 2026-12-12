import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第二十七条（节选）　根据立法项目需要，常务委员会应当会同市人民政府成立地方性法规草案起草工作领导小组，加强对地方性法规起草工作的领导，研究解决地方性法规起草中的重大问题。
会同办理义务核对
-/
def check_6afa2c987780_27 : Rule := ⟨"根据立法项目需要，", "常务委员会", .duty, .joint, "市人民政府", "成立地方性法规草案起草工作领导小组，加强对地方性法规起草工作的领导，研究解决地方性法规起草中的重大问题"⟩
theorem rule_6afa2c987780_27 (e : Evidence) :
    review check_6afa2c987780_27 e = outcome .duty (e check_6afa2c987780_27).performed ∧
      outcome .duty (e check_6afa2c987780_27).performed ≠ .pending ↔
    corresponds check_6afa2c987780_27 e ∧ outcome .duty (e check_6afa2c987780_27).performed ≠ .pending :=
  review_iff check_6afa2c987780_27 e
example : tests check_6afa2c987780_27 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
