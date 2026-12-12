import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第四十三条（节选）　违反本条例第二十条第一款、第二款规定，影响市容和环境卫生的，由市容和环境卫生主管部门责令限期改正；
限期指令核对
-/
def check_8c7b31f3f7b5_43 : Rule := ⟨"违反本条例第二十条第一款、第二款规定，影响市容和环境卫生的", "市容和环境卫生主管部门", "", .deadline, "改正"⟩
theorem rule_8c7b31f3f7b5_43 (e : Evidence) :
    review check_8c7b31f3f7b5_43 e = .matched ↔ matched check_8c7b31f3f7b5_43 e :=
  matched_iff check_8c7b31f3f7b5_43 e
example : tests check_8c7b31f3f7b5_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第三十七条（节选）　违反本条例第六条第二款、第十六条第六项、第二十二条第三款规定，将遗体土葬、在公墓以外的区域建造坟墓或者将骨灰装棺土葬的，由民政部门责令限期改正。
限期指令核对
-/
def check_2015f1aeed8e_37 : Rule := ⟨"违反本条例第六条第二款、第十六条第六项、第二十二条第三款规定，将遗体土葬、在公墓以外的区域建造坟墓或者将骨灰装棺土葬的", "民政部门", "", .deadline, "改正"⟩
theorem rule_2015f1aeed8e_37 (e : Evidence) :
    review check_2015f1aeed8e_37 e = .matched ↔ matched check_2015f1aeed8e_37 e :=
  matched_iff check_2015f1aeed8e_37 e
example : tests check_2015f1aeed8e_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
