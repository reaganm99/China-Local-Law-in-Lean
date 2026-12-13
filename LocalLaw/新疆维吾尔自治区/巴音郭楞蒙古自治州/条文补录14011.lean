import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第三十八条（节选）　违反本条例第十二条第四项规定，饲养犬只超过限养数量的，由城市管理综合执法部门责令改正，
责令改正事项核对
-/
def check_abde26052107_38 : Rule :=
  ⟨"违反本条例第十二条第四项规定，饲养犬只超过限养数量的", "城市管理综合执法部门", "改正", .unspecified⟩
theorem rule_abde26052107_38 (e : Evidence) :
    review check_abde26052107_38 e = .matched ↔ confirmed check_abde26052107_38 e :=
  matched_iff check_abde26052107_38 e
example : tests check_abde26052107_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第三十九条（节选）　违反本条例第十五条、第十六条规定，养犬登记证信息发生变更未办理变更登记的，损毁、遗失养犬登记证、犬牌、犬只电子身份标识后不及时补办或者补植的，由城市管理综合执法部门责令改正，
责令改正事项核对
-/
def check_abde26052107_39 : Rule :=
  ⟨"违反本条例第十五条、第十六条规定，养犬登记证信息发生变更未办理变更登记的，损毁、遗失养犬登记证、犬牌、犬只电子身份标识后不及时补办或者补植的", "城市管理综合执法部门", "改正", .unspecified⟩
theorem rule_abde26052107_39 (e : Evidence) :
    review check_abde26052107_39 e = .matched ↔ confirmed check_abde26052107_39 e :=
  matched_iff check_abde26052107_39 e
example : tests check_abde26052107_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第四十三条（节选）　违反本条例第二十一条、第二十四条规定，在禁止区域饲养犬只或者携犬进入犬只禁入场所的，由城市管理综合执法部门责令改正，
责令改正事项核对
-/
def check_abde26052107_43 : Rule :=
  ⟨"违反本条例第二十一条、第二十四条规定，在禁止区域饲养犬只或者携犬进入犬只禁入场所的", "城市管理综合执法部门", "改正", .unspecified⟩
theorem rule_abde26052107_43 (e : Evidence) :
    review check_abde26052107_43 e = .matched ↔ confirmed check_abde26052107_43 e :=
  matched_iff check_abde26052107_43 e
example : tests check_abde26052107_43 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
