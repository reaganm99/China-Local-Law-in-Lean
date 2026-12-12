import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第二十八条（节选）　违反本条例第八条规定的，由城市管理部门责令改正。
责令事项核对
-/
def check_e7fe43f9acce_28 : Rule := ⟨"违反本条例第八条规定的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_e7fe43f9acce_28 (e : Evidence) :
    review check_e7fe43f9acce_28 e = .matched ↔ matched check_e7fe43f9acce_28 e :=
  matched_iff check_e7fe43f9acce_28 e
example : tests check_e7fe43f9acce_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第二十九条（节选）　单位或者个人违反本条例第十二条第一款规定的，由城市管理部门责令限期改正。
限期指令核对
-/
def check_e7fe43f9acce_29 : Rule := ⟨"单位或者个人违反本条例第十二条第一款规定的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_e7fe43f9acce_29 (e : Evidence) :
    review check_e7fe43f9acce_29 e = .matched ↔ matched check_e7fe43f9acce_29 e :=
  matched_iff check_e7fe43f9acce_29 e
example : tests check_e7fe43f9acce_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第三十条（节选）　违反本条例第十八条规定的，由城市管理部门责令限期改正；
限期指令核对
-/
def check_e7fe43f9acce_30 : Rule := ⟨"违反本条例第十八条规定的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_e7fe43f9acce_30 (e : Evidence) :
    review check_e7fe43f9acce_30 e = .matched ↔ matched check_e7fe43f9acce_30 e :=
  matched_iff check_e7fe43f9acce_30 e
example : tests check_e7fe43f9acce_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第三十一条（节选）　违反本条例第二十四条第二款规定，未配套建设垃圾分类投放设施的，由城市管理部门责令改正。
责令事项核对
-/
def check_e7fe43f9acce_31 : Rule := ⟨"违反本条例第二十四条第二款规定，未配套建设垃圾分类投放设施的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_e7fe43f9acce_31 (e : Evidence) :
    review check_e7fe43f9acce_31 e = .matched ↔ matched check_e7fe43f9acce_31 e :=
  matched_iff check_e7fe43f9acce_31 e
example : tests check_e7fe43f9acce_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
