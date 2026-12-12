import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第四十条（节选）　违反本条例第二十六条第一项规定，经营者擅自改变停车场用途的，由城市管理主管部门责令限期改正，
限期指令核对
-/
def check_baf0b35fe86c_40 : Rule := ⟨"违反本条例第二十六条第一项规定，经营者擅自改变停车场用途的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_baf0b35fe86c_40 (e : Evidence) :
    review check_baf0b35fe86c_40 e = .matched ↔ matched check_baf0b35fe86c_40 e :=
  matched_iff check_baf0b35fe86c_40 e
example : tests check_baf0b35fe86c_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第二十五条（节选）　违反本条例第十八条规定的，由交通行政主管部门责令限期改正；
限期指令核对
-/
def check_488d2070ba75_25 : Rule := ⟨"违反本条例第十八条规定的", "交通行政主管部门", "", .deadline, "改正"⟩
theorem rule_488d2070ba75_25 (e : Evidence) :
    review check_488d2070ba75_25 e = .matched ↔ matched check_488d2070ba75_25 e :=
  matched_iff check_488d2070ba75_25 e
example : tests check_488d2070ba75_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第三十九条（节选）　违反本条例第十七条规定的，由市、县、区城市绿化行政主管部门责令限期改正；
限期指令核对
-/
def check_c00ed16539d1_39 : Rule := ⟨"违反本条例第十七条规定的", "市、县、区城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_c00ed16539d1_39 (e : Evidence) :
    review check_c00ed16539d1_39 e = .matched ↔ matched check_c00ed16539d1_39 e :=
  matched_iff check_c00ed16539d1_39 e
example : tests check_c00ed16539d1_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
