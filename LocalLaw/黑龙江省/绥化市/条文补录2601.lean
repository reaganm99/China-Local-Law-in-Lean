import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第四十条（节选）　违反本条例第十六条规定，未按照规定程序确定、调整居民住宅小区停车服务收费标准的，由县级以上物业行政主管部门责令改正，
责令事项核对
-/
def check_ccd3b0747a7a_40 : Rule := ⟨"违反本条例第十六条规定，未按照规定程序确定、调整居民住宅小区停车服务收费标准的", "县级以上物业行政主管部门", "", .unmarked, "改正"⟩
theorem rule_ccd3b0747a7a_40 (e : Evidence) :
    review check_ccd3b0747a7a_40 e = .matched ↔ matched check_ccd3b0747a7a_40 e :=
  matched_iff check_ccd3b0747a7a_40 e
example : tests check_ccd3b0747a7a_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第二十八条（节选）　违反本条例第二十二条第一项规定的，由县级以上人民政府市容环境卫生主管部门责令改正，
责令事项核对
-/
def check_da97ba154304_28 : Rule := ⟨"违反本条例第二十二条第一项规定的", "县级以上人民政府市容环境卫生主管部门", "", .unmarked, "改正"⟩
theorem rule_da97ba154304_28 (e : Evidence) :
    review check_da97ba154304_28 e = .matched ↔ matched check_da97ba154304_28 e :=
  matched_iff check_da97ba154304_28 e
example : tests check_da97ba154304_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
