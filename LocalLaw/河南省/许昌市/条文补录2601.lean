import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第二十五条（节选）　违反本条例第十九条规定，以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车、非道路移动机械排放检验或者破坏、拆除、篡改、屏蔽、伪造机动车、非道路移动机械排放控制系统的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_52e7d72d2274_25 : Rule := ⟨"违反本条例第十九条规定，以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车、非道路移动机械排放检验或者破坏、拆除、篡改、屏蔽、伪造机动车、非道路移动机械排放控制系统的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_52e7d72d2274_25 (e : Evidence) :
    review check_52e7d72d2274_25 e = .matched ↔ matched check_52e7d72d2274_25 e :=
  matched_iff check_52e7d72d2274_25 e
example : tests check_52e7d72d2274_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
