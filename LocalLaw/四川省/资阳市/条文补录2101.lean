import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有立法权的市（州）人民代表大会及其常务委员会协同制定地方性法规，在本行政区域内实施。
许可条件与完整事项
-/
def check_463c8cd5aa99_13 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有立法权的市（州）人民代表大会及其常务委员会协同制定地方性法规，在本行政区域内实施"⟩
theorem rule_463c8cd5aa99_13 (e : Evidence) :
    review check_463c8cd5aa99_13 e = .allowed ↔ established check_463c8cd5aa99_13 e :=
  established_iff check_463c8cd5aa99_13 e
example : tests check_463c8cd5aa99_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第五十五条（节选）　有关专门委员会审议地方性法规案时，可以邀请其他专门委员会的组成人员列席会议，发表意见。
许可条件与完整事项
-/
def check_463c8cd5aa99_55 : Rule := ⟨.may, some "有关专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的组成人员列席会议，发表意见"⟩
theorem rule_463c8cd5aa99_55 (e : Evidence) :
    review check_463c8cd5aa99_55 e = .allowed ↔ established check_463c8cd5aa99_55 e :=
  established_iff check_463c8cd5aa99_55 e
example : tests check_463c8cd5aa99_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第二十七条（节选）　市、县（区）人民政府可以根据大气环境质量状况，采取限制高排放机动车通行区域、通行时间等应急措施，并向社会公告。
许可条件与依据
-/
def check_575e05332953_27 : Rule := ⟨.may, none, some "市、县（区）人民政府", .basis "根据大气环境质量状况", "采取限制高排放机动车通行区域、通行时间等应急措施，并向社会公告"⟩
theorem rule_575e05332953_27 (e : Evidence) :
    review check_575e05332953_27 e = .allowed ↔ established check_575e05332953_27 e :=
  established_iff check_575e05332953_27 e
example : tests check_575e05332953_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
