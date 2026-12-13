import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第三十二条（节选）　违反本条例第十六条规定对规划预留的幼儿园用地擅自改作他用或侵占的，由有关行政机关责令限期改正，
责令限期改正事项核对
-/
def check_25a9e8f2d5c8_32 : Rule :=
  ⟨"违反本条例第十六条规定对规划预留的幼儿园用地擅自改作他用或侵占的", "有关行政机关", "改正", .deadline⟩
theorem rule_25a9e8f2d5c8_32 (e : Evidence) :
    review check_25a9e8f2d5c8_32 e = .matched ↔ confirmed check_25a9e8f2d5c8_32 e :=
  matched_iff check_25a9e8f2d5c8_32 e
example : tests check_25a9e8f2d5c8_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第二十一条（节选）　校外托管机构违反本条例第十四条第三款规定的，由市场监督管理部门责令改正，
责令改正事项核对
-/
def check_058ec2872ee9_21 : Rule :=
  ⟨"校外托管机构违反本条例第十四条第三款规定的", "市场监督管理部门", "改正", .unspecified⟩
theorem rule_058ec2872ee9_21 (e : Evidence) :
    review check_058ec2872ee9_21 e = .matched ↔ confirmed check_058ec2872ee9_21 e :=
  matched_iff check_058ec2872ee9_21 e
example : tests check_058ec2872ee9_21 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第三十六条（节选）　违反本条例第二十二条第一项规定的，由生态环境主管部门责令限期拆除，
责令限期改正事项核对
-/
def check_8afa5423811a_36 : Rule :=
  ⟨"违反本条例第二十二条第一项规定的", "生态环境主管部门", "拆除", .deadline⟩
theorem rule_8afa5423811a_36 (e : Evidence) :
    review check_8afa5423811a_36 e = .matched ↔ confirmed check_8afa5423811a_36 e :=
  matched_iff check_8afa5423811a_36 e
example : tests check_8afa5423811a_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
