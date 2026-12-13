import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第六十二条（节选）　在城市、镇规划区内，未取得建设工程规划许可证进行建设，或者未按照建设工程规划许可证确定的内容进行建设，或者利用失效的建设工程规划许可证进行建设的，由城乡规划主管部门责令停止建设；
责令停止事项核对
-/
def check_29cc7912d1b1_62 : Rule :=
  ⟨"在城市、镇规划区内，未取得建设工程规划许可证进行建设，或者未按照建设工程规划许可证确定的内容进行建设，或者利用失效的建设工程规划许可证进行建设的", "城乡规划主管部门", "停止建设", .unspecified⟩
theorem rule_29cc7912d1b1_62 (e : Evidence) :
    review check_29cc7912d1b1_62 e = .matched ↔ confirmed check_29cc7912d1b1_62 e :=
  matched_iff check_29cc7912d1b1_62 e
example : tests check_29cc7912d1b1_62 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第五十五条（节选）　违反本条例第十六条第二款规定发布其他食品广告的，由市场监督管理部门责令停止发布广告，
责令停止事项核对
-/
def check_48cf6f57df5d_55 : Rule :=
  ⟨"违反本条例第十六条第二款规定发布其他食品广告的", "市场监督管理部门", "停止发布广告", .unspecified⟩
theorem rule_48cf6f57df5d_55 (e : Evidence) :
    review check_48cf6f57df5d_55 e = .matched ↔ confirmed check_48cf6f57df5d_55 e :=
  matched_iff check_48cf6f57df5d_55 e
example : tests check_48cf6f57df5d_55 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
