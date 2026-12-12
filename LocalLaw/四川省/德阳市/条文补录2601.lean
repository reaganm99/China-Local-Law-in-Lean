import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第五十条（节选）　其他单位和个人违反本条例相关规定，损害营商环境的，由有关部门责令限期改正，
限期指令核对
-/
def check_493a3e7989c6_50 : Rule := ⟨"其他单位和个人违反本条例相关规定，损害营商环境的", "有关部门", "", .deadline, "改正"⟩
theorem rule_493a3e7989c6_50 (e : Evidence) :
    review check_493a3e7989c6_50 e = .matched ↔ matched check_493a3e7989c6_50 e :=
  matched_iff check_493a3e7989c6_50 e
example : tests check_493a3e7989c6_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第三十三条（节选）　违反本条例第十一条第一款规定，建（构）筑物和设施出现破损、脱落、污秽等影响市容的，由城市管理主管部门责令改正；
责令事项核对
-/
def check_44fc5c5e9d0f_33 : Rule := ⟨"违反本条例第十一条第一款规定，建（构）筑物和设施出现破损、脱落、污秽等影响市容的", "城市管理主管部门", "", .unmarked, "改正"⟩
theorem rule_44fc5c5e9d0f_33 (e : Evidence) :
    review check_44fc5c5e9d0f_33 e = .matched ↔ matched check_44fc5c5e9d0f_33 e :=
  matched_iff check_44fc5c5e9d0f_33 e
example : tests check_44fc5c5e9d0f_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第二十四条（节选）　违反本条例规定，公民、法人和其他组织在申报绵竹年画保护目录、保护单位或者代表性传承人、绵竹年画工匠过程中弄虚作假的，由文化主管部门责令改正，
责令事项核对
-/
def check_2ce8be850ce8_24 : Rule := ⟨"违反本条例规定，公民、法人和其他组织在申报绵竹年画保护目录、保护单位或者代表性传承人、绵竹年画工匠过程中弄虚作假的", "文化主管部门", "", .unmarked, "改正"⟩
theorem rule_2ce8be850ce8_24 (e : Evidence) :
    review check_2ce8be850ce8_24 e = .matched ↔ matched check_2ce8be850ce8_24 e :=
  matched_iff check_2ce8be850ce8_24 e
example : tests check_2ce8be850ce8_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
