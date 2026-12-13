import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第四十八条（节选）　依照本办法规定应当经过批准才能进行邀请招标的项目，招标人未经批准擅自采用邀请招标方式进行招标的，由有关行政监督部门责令改正，
责令事项核对
-/
def check_6abcebca8cd5_48 : Rule := ⟨"依照本办法规定应当经过批准才能进行邀请招标的项目，招标人未经批准擅自采用邀请招标方式进行招标的", "有关行政监督部门", "", .unmarked, "改正"⟩
theorem rule_6abcebca8cd5_48 (e : Evidence) :
    review check_6abcebca8cd5_48 e = .matched ↔ matched check_6abcebca8cd5_48 e :=
  matched_iff check_6abcebca8cd5_48 e
example : tests check_6abcebca8cd5_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
