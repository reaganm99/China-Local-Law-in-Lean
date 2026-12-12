import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第三十一条（节选）　违反本条例第十九条规定，未按要求采取扬尘污染防治措施的，由市、县（市、区）生态环境主管部门对物料堆放场所责任单位责令改正，
责令事项核对
-/
def check_8ae9c336785c_31 : Rule := ⟨"违反本条例第十九条规定，未按要求采取扬尘污染防治措施的", "市、县（市、区）生态环境主管部门对物料堆放场所责任单位", "", .unmarked, "改正"⟩
theorem rule_8ae9c336785c_31 (e : Evidence) :
    review check_8ae9c336785c_31 e = .matched ↔ matched check_8ae9c336785c_31 e :=
  matched_iff check_8ae9c336785c_31 e
example : tests check_8ae9c336785c_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第二十九条（节选）　违反本条例第十五条规定，禁煤区内燃煤电厂、集中供热站和原料用煤单位未报送煤炭采购数量和煤质信息或者报送信息不真实的，由能源主管部门责令限期改正，
限期指令核对
-/
def check_dd849316cd96_29 : Rule := ⟨"违反本条例第十五条规定，禁煤区内燃煤电厂、集中供热站和原料用煤单位未报送煤炭采购数量和煤质信息或者报送信息不真实的", "能源主管部门", "", .deadline, "改正"⟩
theorem rule_dd849316cd96_29 (e : Evidence) :
    review check_dd849316cd96_29 e = .matched ↔ matched check_dd849316cd96_29 e :=
  matched_iff check_dd849316cd96_29 e
example : tests check_dd849316cd96_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
