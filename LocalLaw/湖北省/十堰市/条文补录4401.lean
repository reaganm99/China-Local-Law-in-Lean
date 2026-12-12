import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第三十四条（节选）　乡（镇）人民政府、街道办事处应当协助城市管理执法等主管部门，对辖区内户外广告和招牌设置活动进行日常监督检查。
协助办理义务核对
-/
def check_cc817380cd62_34 : Rule := ⟨"", "乡（镇）人民政府、街道办事处", .duty, .assist, "城市管理执法等主管部门", "对辖区内户外广告和招牌设置活动进行日常监督检查"⟩
theorem rule_cc817380cd62_34 (e : Evidence) :
    review check_cc817380cd62_34 e = outcome .duty (e check_cc817380cd62_34).performed ∧
      outcome .duty (e check_cc817380cd62_34).performed ≠ .pending ↔
    corresponds check_cc817380cd62_34 e ∧ outcome .duty (e check_cc817380cd62_34).performed ≠ .pending :=
  review_iff check_cc817380cd62_34 e
example : tests check_cc817380cd62_34 =
    [.otherArrangement, .fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第十三条（节选）　市、县（市、区）燃气主管部门应当会同有关部门，按照国家有关标准划定燃气设施保护范围，经本级人民政府批准后向社会公布。
会同办理义务核对
-/
def check_0a8b83b4af27_13 : Rule := ⟨"", "市、县（市、区）燃气主管部门", .duty, .joint, "有关部门", "按照国家有关标准划定燃气设施保护范围，经本级人民政府批准后向社会公布"⟩
theorem rule_0a8b83b4af27_13 (e : Evidence) :
    review check_0a8b83b4af27_13 e = outcome .duty (e check_0a8b83b4af27_13).performed ∧
      outcome .duty (e check_0a8b83b4af27_13).performed ≠ .pending ↔
    corresponds check_0a8b83b4af27_13 e ∧ outcome .duty (e check_0a8b83b4af27_13).performed ≠ .pending :=
  review_iff check_0a8b83b4af27_13 e
example : tests check_0a8b83b4af27_13 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
