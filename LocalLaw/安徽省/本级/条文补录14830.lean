import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第四十四条（节选）　违反本办法第二十条第二款、第三款规定，擅自在地下水禁止开采区内新建、改建、扩建取用地下水的建设项目，或未经批准擅自在地下水限制开采区内取水的，由县级以上人民政府水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_d947b7882b46_44 : Rule := ⟨"违反本办法第二十条第二款、第三款规定，擅自在地下水禁止开采区内新建、改建、扩建取用地下水的建设项目，或未经批准擅自在地下水限制开采区内取水的", "县级以上人民政府水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_d947b7882b46_44 (e : Evidence) :
    review check_d947b7882b46_44 e = .matched ↔ matched check_d947b7882b46_44 e :=
  matched_iff check_d947b7882b46_44 e
example : tests check_d947b7882b46_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
