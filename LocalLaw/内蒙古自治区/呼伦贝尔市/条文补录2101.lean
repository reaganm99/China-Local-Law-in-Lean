import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第十七条（节选）　市人民代表大会专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_84393de6381b_17 : Rule := ⟨.may, some "市人民代表大会专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_84393de6381b_17 (e : Evidence) :
    review check_84393de6381b_17 e = .allowed ↔ established check_84393de6381b_17 e :=
  established_iff check_84393de6381b_17 e
example : tests check_84393de6381b_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第二十九条（节选）　市、旗（市、区）人民政府住房和城乡建设主管部门可以组织规划、建筑、文物、历史、经济等方面专业人士，为历史建筑的确定、保护、管理和利用等工作提供专家咨询意见。
许可条件与完整事项
-/
def check_52afc730ab25_29 : Rule := ⟨.may, none, some "市、旗（市、区）人民政府住房和城乡建设主管部门", .none, "组织规划、建筑、文物、历史、经济等方面专业人士，为历史建筑的确定、保护、管理和利用等工作提供专家咨询意见"⟩
theorem rule_52afc730ab25_29 (e : Evidence) :
    review check_52afc730ab25_29 e = .allowed ↔ established check_52afc730ab25_29 e :=
  established_iff check_52afc730ab25_29 e
example : tests check_52afc730ab25_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第四十一条（节选）　各级文明行为促进工作主管部门和单位可以从热心公益的人员中聘请文明行为义务协管员、监督员，协助做好文明行为宣传和不文明行为劝导工作，促进社会文明进步。
许可条件与完整事项
-/
def check_f609c299a580_41 : Rule := ⟨.may, none, some "各级文明行为促进工作主管部门和单位", .none, "从热心公益的人员中聘请文明行为义务协管员、监督员，协助做好文明行为宣传和不文明行为劝导工作，促进社会文明进步"⟩
theorem rule_f609c299a580_41 (e : Evidence) :
    review check_f609c299a580_41 e = .allowed ↔ established check_f609c299a580_41 e :=
  established_iff check_f609c299a580_41 e
example : tests check_f609c299a580_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
