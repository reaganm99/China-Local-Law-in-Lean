import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第二十条（节选）　市林业行政主管部门、相关县区人民政府、市直其他相关部门未按照有关法律、法规和本条例规定履行湿地保护管理职责，造成湿地生态功能遭受破坏的，由市人民政府责令改正，
责令事项核对
-/
def check_09a088c37066_20 : Rule := ⟨"市林业行政主管部门、相关县区人民政府、市直其他相关部门未按照有关法律、法规和本条例规定履行湿地保护管理职责，造成湿地生态功能遭受破坏的", "市人民政府", "", .unmarked, "改正"⟩
theorem rule_09a088c37066_20 (e : Evidence) :
    review check_09a088c37066_20 e = .matched ↔ matched check_09a088c37066_20 e :=
  matched_iff check_09a088c37066_20 e
example : tests check_09a088c37066_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
