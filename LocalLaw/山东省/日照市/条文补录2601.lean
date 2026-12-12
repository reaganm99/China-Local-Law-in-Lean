import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第三十九条（节选）　违反本条例规定，伪造日照绿茶产品产地的，伪造或者冒用他人厂名、厂址的，伪造或者冒用认证标志等质量标志的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_c8919a5c769c_39 : Rule := ⟨"违反本条例规定，伪造日照绿茶产品产地的，伪造或者冒用他人厂名、厂址的，伪造或者冒用认证标志等质量标志的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_c8919a5c769c_39 (e : Evidence) :
    review check_c8919a5c769c_39 e = .matched ↔ matched check_c8919a5c769c_39 e :=
  matched_iff check_c8919a5c769c_39 e
example : tests check_c8919a5c769c_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第五十四条（节选）　违反本条例第三十条规定，在海岸带海域范围内未依法取得养殖证从事养殖生产的，或者在限养区内从事禁止的养殖活动的，由海洋发展部门责令限期改正，
限期指令核对
-/
def check_12cac828da32_54 : Rule := ⟨"违反本条例第三十条规定，在海岸带海域范围内未依法取得养殖证从事养殖生产的，或者在限养区内从事禁止的养殖活动的", "海洋发展部门", "", .deadline, "改正"⟩
theorem rule_12cac828da32_54 (e : Evidence) :
    review check_12cac828da32_54 e = .matched ↔ matched check_12cac828da32_54 e :=
  matched_iff check_12cac828da32_54 e
example : tests check_12cac828da32_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
