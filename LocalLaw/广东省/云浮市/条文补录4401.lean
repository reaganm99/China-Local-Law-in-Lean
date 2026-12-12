import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第三十九条（节选）　城镇公共排水与污水处理设施周围存在其他地下市政基础设施的，由城镇排水主管部门会同有关设施主管部门，根据相关规定确定合理的保护范围，并向社会公布。
会同分工核对
-/
def check_a17d194bf51c_39 : Rule := ⟨"城镇公共排水与污水处理设施周围存在其他地下市政基础设施的，", "城镇排水主管部门", .assignment, .joint, "有关设施主管部门", "根据相关规定确定合理的保护范围，并向社会公布"⟩
theorem rule_a17d194bf51c_39 (e : Evidence) :
    review check_a17d194bf51c_39 e = outcome .assignment (e check_a17d194bf51c_39).performed ∧
      outcome .assignment (e check_a17d194bf51c_39).performed ≠ .pending ↔
    corresponds check_a17d194bf51c_39 e ∧ outcome .assignment (e check_a17d194bf51c_39).performed ≠ .pending :=
  review_iff check_a17d194bf51c_39 e
example : tests check_a17d194bf51c_39 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
