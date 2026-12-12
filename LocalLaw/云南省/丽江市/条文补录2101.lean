import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第三十七条（节选）　有关委员会审议地方性法规案时，可以邀请其他委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_ce7feb9a3e25_37 : Rule := ⟨.may, some "有关委员会审议地方性法规案时", none, .none, "邀请其他委员会的成员列席会议，发表意见"⟩
theorem rule_ce7feb9a3e25_37 (e : Evidence) :
    review check_ce7feb9a3e25_37 e = .allowed ↔ established check_ce7feb9a3e25_37 e :=
  established_iff check_ce7feb9a3e25_37 e
example : tests check_ce7feb9a3e25_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第二十九条（节选）　保护区水质达不到国家规定水质标准的，市、县（区）人民政府可以对有关区域的排污单位依法采取停产、限产等措施，减少污染物排放，确保饮用水安全。
许可条件与完整事项
-/
def check_c3ea6ddcb00c_29 : Rule := ⟨.may, some "保护区水质达不到国家规定水质标准的", some "市、县（区）人民政府", .none, "对有关区域的排污单位依法采取停产、限产等措施，减少污染物排放，确保饮用水安全"⟩
theorem rule_c3ea6ddcb00c_29 (e : Evidence) :
    review check_c3ea6ddcb00c_29 e = .allowed ↔ established check_c3ea6ddcb00c_29 e :=
  established_iff check_c3ea6ddcb00c_29 e
example : tests check_c3ea6ddcb00c_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
