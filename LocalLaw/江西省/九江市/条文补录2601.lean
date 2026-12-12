import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第四十七条（节选）　违反本条例第十六条规定，产权所有人或者使用权人生产经营行为影响市容环境并造成环境污染的，由城市管理执法部门责令限期改正；
限期指令核对
-/
def check_61f000019b6e_47 : Rule := ⟨"违反本条例第十六条规定，产权所有人或者使用权人生产经营行为影响市容环境并造成环境污染的", "城市管理执法部门", "", .deadline, "改正"⟩
theorem rule_61f000019b6e_47 (e : Evidence) :
    review check_61f000019b6e_47 e = .matched ↔ matched check_61f000019b6e_47 e :=
  matched_iff check_61f000019b6e_47 e
example : tests check_61f000019b6e_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第五十一条（节选）　违反本条例第二十三条第一款、第二款规定，在特定场所发放印刷品广告或者悬挂横幅、条幅的，由城市管理执法部门责令改正，
责令事项核对
-/
def check_61f000019b6e_51 : Rule := ⟨"违反本条例第二十三条第一款、第二款规定，在特定场所发放印刷品广告或者悬挂横幅、条幅的", "城市管理执法部门", "", .unmarked, "改正"⟩
theorem rule_61f000019b6e_51 (e : Evidence) :
    review check_61f000019b6e_51 e = .matched ↔ matched check_61f000019b6e_51 e :=
  matched_iff check_61f000019b6e_51 e
example : tests check_61f000019b6e_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
