import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第十九条（节选）　市人民代表大会专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_fe4c05c628f2_19 : Rule := ⟨.may, some "市人民代表大会专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_fe4c05c628f2_19 (e : Evidence) :
    review check_fe4c05c628f2_19 e = .allowed ↔ established check_fe4c05c628f2_19 e :=
  established_iff check_fe4c05c628f2_19 e
example : tests check_fe4c05c628f2_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第五十条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会、常务委员会工作机构、县区的人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_fe4c05c628f2_50 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会、常务委员会工作机构、县区的人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_fe4c05c628f2_50 (e : Evidence) :
    review check_fe4c05c628f2_50 e = .allowed ↔ established check_fe4c05c628f2_50 e :=
  established_iff check_fe4c05c628f2_50 e
example : tests check_fe4c05c628f2_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第二十条（节选）　市人民政府、临洮县人民政府可以在保障马家窑遗址、辛店遗址和寺洼遗址安全和符合遗址保护规划要求的前提下，通过依法建立考古遗址公园、遗址博物馆、遗址保护利用示范区，举办文化节会、专题文物展等适宜方式，对遗址及其文物进行展示利用。
许可条件与完整事项
-/
def check_d193f1f3c781_20 : Rule := ⟨.may, none, some "市人民政府、临洮县人民政府", .none, "在保障马家窑遗址、辛店遗址和寺洼遗址安全和符合遗址保护规划要求的前提下，通过依法建立考古遗址公园、遗址博物馆、遗址保护利用示范区，举办文化节会、专题文物展等适宜方式，对遗址及其文物进行展示利用"⟩
theorem rule_d193f1f3c781_20 (e : Evidence) :
    review check_d193f1f3c781_20 e = .allowed ↔ established check_d193f1f3c781_20 e :=
  established_iff check_d193f1f3c781_20 e
example : tests check_d193f1f3c781_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
