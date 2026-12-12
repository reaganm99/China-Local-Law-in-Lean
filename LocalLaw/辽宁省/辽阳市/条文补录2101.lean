import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第六条（节选）　市、县（市）区人民政府可以逐步建立健全多元化的不可移动文物保护资金投融资机制，鼓励社会资金参与不可移动文物保护工作。
许可条件与完整事项
-/
def check_43395950b01d_6 : Rule := ⟨.may, none, some "市、县（市）区人民政府", .none, "逐步建立健全多元化的不可移动文物保护资金投融资机制，鼓励社会资金参与不可移动文物保护工作"⟩
theorem rule_43395950b01d_6 (e : Evidence) :
    review check_43395950b01d_6 e = .allowed ↔ established check_43395950b01d_6 e :=
  established_iff check_43395950b01d_6 e
example : tests check_43395950b01d_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第十八条（节选）　市、县（市）区文物行政主管部门可以成立专家咨询委员会，对一般不可移动文物的价值进行研究，提出保护措施建议。
许可条件与完整事项
-/
def check_43395950b01d_18 : Rule := ⟨.may, none, some "市、县（市）区文物行政主管部门", .none, "成立专家咨询委员会，对一般不可移动文物的价值进行研究，提出保护措施建议"⟩
theorem rule_43395950b01d_18 (e : Evidence) :
    review check_43395950b01d_18 e = .allowed ↔ established check_43395950b01d_18 e :=
  established_iff check_43395950b01d_18 e
example : tests check_43395950b01d_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第二十九条（节选）　市、县（市）区文物行政主管部门和当地政府可以公开征集本级不可移动文物的保护利用方案，通过论证、听证等程序确定保护利用方案。
许可条件与完整事项
-/
def check_43395950b01d_29 : Rule := ⟨.may, none, some "市、县（市）区文物行政主管部门和当地政府", .none, "公开征集本级不可移动文物的保护利用方案，通过论证、听证等程序确定保护利用方案"⟩
theorem rule_43395950b01d_29 (e : Evidence) :
    review check_43395950b01d_29 e = .allowed ↔ established check_43395950b01d_29 e :=
  established_iff check_43395950b01d_29 e
example : tests check_43395950b01d_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第三十六条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见。
许可条件与完整事项
-/
def check_4aa6790e2e10_36 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见"⟩
theorem rule_4aa6790e2e10_36 (e : Evidence) :
    review check_4aa6790e2e10_36 e = .allowed ↔ established check_4aa6790e2e10_36 e :=
  established_iff check_4aa6790e2e10_36 e
example : tests check_4aa6790e2e10_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第五十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_4aa6790e2e10_51 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_4aa6790e2e10_51 (e : Evidence) :
    review check_4aa6790e2e10_51 e = .allowed ↔ established check_4aa6790e2e10_51 e :=
  established_iff check_4aa6790e2e10_51 e
example : tests check_4aa6790e2e10_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第七十五条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规。
许可条件与完整事项
-/
def check_4aa6790e2e10_75 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规"⟩
theorem rule_4aa6790e2e10_75 (e : Evidence) :
    review check_4aa6790e2e10_75 e = .allowed ↔ established check_4aa6790e2e10_75 e :=
  established_iff check_4aa6790e2e10_75 e
example : tests check_4aa6790e2e10_75 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第七十九条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_4aa6790e2e10_79 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_4aa6790e2e10_79 (e : Evidence) :
    review check_4aa6790e2e10_79 e = .allowed ↔ established check_4aa6790e2e10_79 e :=
  established_iff check_4aa6790e2e10_79 e
example : tests check_4aa6790e2e10_79 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
