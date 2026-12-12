import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第四十七条（节选）　违反本条例第二十一条第二款规定，未履行日常卫生保洁义务、未及时清理无序停放或者损坏的共享单车（电动车），影响市容的，由城市管理主管部门责令改正；
责令事项核对
-/
def check_b6387b71898a_47 : Rule := ⟨"违反本条例第二十一条第二款规定，未履行日常卫生保洁义务、未及时清理无序停放或者损坏的共享单车（电动车），影响市容的", "城市管理主管部门", "", .unmarked, "改正"⟩
theorem rule_b6387b71898a_47 (e : Evidence) :
    review check_b6387b71898a_47 e = .matched ↔ matched check_b6387b71898a_47 e :=
  matched_iff check_b6387b71898a_47 e
example : tests check_b6387b71898a_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
