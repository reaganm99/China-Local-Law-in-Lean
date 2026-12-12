import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《嘉兴市住房租赁管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
原文节选
第十一条（节选）　违反本规定第五条规定，住房承租人或者实际使用人从事违背公序良俗活动的，由综合行政执法部门责令改正。
责令事项核对
-/
def check_9ec12d692b17_11 : Rule := ⟨"违反本规定第五条规定，住房承租人或者实际使用人从事违背公序良俗活动的", "综合行政执法部门", "", .unmarked, "改正"⟩
theorem rule_9ec12d692b17_11 (e : Evidence) :
    review check_9ec12d692b17_11 e = .matched ↔ matched check_9ec12d692b17_11 e :=
  matched_iff check_9ec12d692b17_11 e
example : tests check_9ec12d692b17_11 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第二十五条（节选）　违反本条例第十六条第一款或者第二款规定，携带犬只进入禁入区域的，由综合行政执法部门责令改正，
责令事项核对
-/
def check_9afbb6882797_25 : Rule := ⟨"违反本条例第十六条第一款或者第二款规定，携带犬只进入禁入区域的", "综合行政执法部门", "", .unmarked, "改正"⟩
theorem rule_9afbb6882797_25 (e : Evidence) :
    review check_9afbb6882797_25 e = .matched ↔ matched check_9afbb6882797_25 e :=
  matched_iff check_9afbb6882797_25 e
example : tests check_9afbb6882797_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
