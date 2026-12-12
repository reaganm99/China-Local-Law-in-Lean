import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第二十五条（节选）　闽江、东湖等河流、湖泊范围内自然形成的湿地，水行政主管部门应当会同林业等有关部门，采取湿地岸线维护、植被恢复等保护修复措施，减缓人为因素和自然因素导致的自然湿地退化。
会同办理义务核对
-/
def check_39f63e2f1184_25 : Rule := ⟨"闽江、东湖等河流、湖泊范围内自然形成的湿地，", "水行政主管部门", .duty, .joint, "林业等有关部门", "采取湿地岸线维护、植被恢复等保护修复措施，减缓人为因素和自然因素导致的自然湿地退化"⟩
theorem rule_39f63e2f1184_25 (e : Evidence) :
    review check_39f63e2f1184_25 e = outcome .duty (e check_39f63e2f1184_25).performed ∧
      outcome .duty (e check_39f63e2f1184_25).performed ≠ .pending ↔
    corresponds check_39f63e2f1184_25 e ∧ outcome .duty (e check_39f63e2f1184_25).performed ≠ .pending :=
  review_iff check_39f63e2f1184_25 e
example : tests check_39f63e2f1184_25 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第八条（节选）　蔬菜基地划定后，由市土地管理部门会同市蔬菜行政主管部门划定红线、绘图造册、埋设界桩、建立档案。
会同分工核对
-/
def check_32a5609c54be_8 : Rule := ⟨"蔬菜基地划定后，", "市土地管理部门", .assignment, .joint, "市蔬菜行政主管部门", "划定红线、绘图造册、埋设界桩、建立档案"⟩
theorem rule_32a5609c54be_8 (e : Evidence) :
    review check_32a5609c54be_8 e = outcome .assignment (e check_32a5609c54be_8).performed ∧
      outcome .assignment (e check_32a5609c54be_8).performed ≠ .pending ↔
    corresponds check_32a5609c54be_8 e ∧ outcome .assignment (e check_32a5609c54be_8).performed ≠ .pending :=
  review_iff check_32a5609c54be_8 e
example : tests check_32a5609c54be_8 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
