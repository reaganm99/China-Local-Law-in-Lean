import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第四十条（节选）　违反本条例第二十七条、第二十八条、第二十九条、第三十条规定，未按要求设置招牌的，由城市管理主管部门责令限期改正；
限期指令核对
-/
def check_67704c2485db_40 : Rule := ⟨"违反本条例第二十七条、第二十八条、第二十九条、第三十条规定，未按要求设置招牌的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_67704c2485db_40 (e : Evidence) :
    review check_67704c2485db_40 e = .matched ↔ matched check_67704c2485db_40 e :=
  matched_iff check_67704c2485db_40 e
example : tests check_67704c2485db_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第四十六条（节选）　违反本条例第三十六条规定的，由消防救援机构责令改正，
责令事项核对
-/
def check_b9a31a5a3abc_46 : Rule := ⟨"违反本条例第三十六条规定的", "消防救援机构", "", .unmarked, "改正"⟩
theorem rule_b9a31a5a3abc_46 (e : Evidence) :
    review check_b9a31a5a3abc_46 e = .matched ↔ matched check_b9a31a5a3abc_46 e :=
  matched_iff check_b9a31a5a3abc_46 e
example : tests check_b9a31a5a3abc_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
