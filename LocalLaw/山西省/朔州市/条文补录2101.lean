import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第二十四条（节选）　提出建议、批评和意见的代表可以通过市人大常委会人事代表工作委员会，向承办单位了解有关建议、批评和意见的办理情况。
许可条件与完整事项
-/
def check_880eefcdc7c9_24 : Rule := ⟨.may, none, some "提出建议、批评和意见的代表", .none, "通过市人大常委会人事代表工作委员会，向承办单位了解有关建议、批评和意见的办理情况"⟩
theorem rule_880eefcdc7c9_24 (e : Evidence) :
    review check_880eefcdc7c9_24 e = .allowed ↔ established check_880eefcdc7c9_24 e :=
  established_iff check_880eefcdc7c9_24 e
example : tests check_880eefcdc7c9_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第二十七条（节选）　市人大常委会主任会议可以对代表提出的涉及全市经济、社会发展和事关民生的热点、难点问题的建议、批评和意见办理情况，听取承办单位汇报。
许可条件与完整事项
-/
def check_880eefcdc7c9_27 : Rule := ⟨.may, none, some "市人大常委会主任会议", .none, "对代表提出的涉及全市经济、社会发展和事关民生的热点、难点问题的建议、批评和意见办理情况，听取承办单位汇报"⟩
theorem rule_880eefcdc7c9_27 (e : Evidence) :
    review check_880eefcdc7c9_27 e = .allowed ↔ established check_880eefcdc7c9_27 e :=
  established_iff check_880eefcdc7c9_27 e
example : tests check_880eefcdc7c9_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第二十九条（节选）　市人大常委会可以根据代表建议、批评和意见集中反映的问题，听取和审议市人民政府、市中级人民法院、市人民检察院专项工作报告，组织对有关法律、法规的实施情况进行执法检查。
许可条件与完整事项
-/
def check_880eefcdc7c9_29 : Rule := ⟨.may, none, some "市人大常委会", .none, "根据代表建议、批评和意见集中反映的问题，听取和审议市人民政府、市中级人民法院、市人民检察院专项工作报告，组织对有关法律、法规的实施情况进行执法检查"⟩
theorem rule_880eefcdc7c9_29 (e : Evidence) :
    review check_880eefcdc7c9_29 e = .allowed ↔ established check_880eefcdc7c9_29 e :=
  established_iff check_880eefcdc7c9_29 e
example : tests check_880eefcdc7c9_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第九条（节选）　市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构、办事机构可以围绕常务委员会会议拟定审议的议题，进行专题调查研究，提出报告并印发常务委员会会议。
许可条件与完整事项
-/
def check_75b84e53d7f9_9 : Rule := ⟨.may, none, some "市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构、办事机构", .none, "围绕常务委员会会议拟定审议的议题，进行专题调查研究，提出报告并印发常务委员会会议"⟩
theorem rule_75b84e53d7f9_9 (e : Evidence) :
    review check_75b84e53d7f9_9 e = .allowed ↔ established check_75b84e53d7f9_9 e :=
  established_iff check_75b84e53d7f9_9 e
example : tests check_75b84e53d7f9_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第三十条（节选）　常务委员会会议听取审议报告后，可以对报告进行满意度测评，满意票超过常务委员会全体组成人员半数的为通过。
许可条件与完整事项
-/
def check_75b84e53d7f9_30 : Rule := ⟨.may, some "常务委员会会议听取审议报告后", none, .none, "对报告进行满意度测评，满意票超过常务委员会全体组成人员半数的为通过"⟩
theorem rule_75b84e53d7f9_30 (e : Evidence) :
    review check_75b84e53d7f9_30 e = .allowed ↔ established check_75b84e53d7f9_30 e :=
  established_iff check_75b84e53d7f9_30 e
example : tests check_75b84e53d7f9_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第二十六条（节选）　市人民代表大会全体会议可以设立旁听席。
许可条件与完整事项
-/
def check_6dfd6f3d15ff_26 : Rule := ⟨.may, none, some "市人民代表大会全体会议", .none, "设立旁听席"⟩
theorem rule_6dfd6f3d15ff_26 (e : Evidence) :
    review check_6dfd6f3d15ff_26 e = .allowed ↔ established check_6dfd6f3d15ff_26 e :=
  established_iff check_6dfd6f3d15ff_26 e
example : tests check_6dfd6f3d15ff_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第六十五条（节选）　提出质询案的代表团或市人大代表可以派代表列席会议，发表意见。
许可条件与完整事项
-/
def check_6dfd6f3d15ff_65 : Rule := ⟨.may, none, some "提出质询案的代表团或市人大代表", .none, "派代表列席会议，发表意见"⟩
theorem rule_6dfd6f3d15ff_65 (e : Evidence) :
    review check_6dfd6f3d15ff_65 e = .allowed ↔ established check_6dfd6f3d15ff_65 e :=
  established_iff check_6dfd6f3d15ff_65 e
example : tests check_6dfd6f3d15ff_65 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以协同有关设区的市建立区域协同立法工作机制，协同制定地方性法规，在本行政区域内实施。
许可条件与完整事项
-/
def check_c616770fb9e7_8 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "协同有关设区的市建立区域协同立法工作机制，协同制定地方性法规，在本行政区域内实施"⟩
theorem rule_c616770fb9e7_8 (e : Evidence) :
    review check_c616770fb9e7_8 e = .allowed ↔ established check_c616770fb9e7_8 e :=
  established_iff check_c616770fb9e7_8 e
example : tests check_c616770fb9e7_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第二十八条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_c616770fb9e7_28 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_c616770fb9e7_28 (e : Evidence) :
    review check_c616770fb9e7_28 e = .allowed ↔ established check_c616770fb9e7_28 e :=
  established_iff check_c616770fb9e7_28 e
example : tests check_c616770fb9e7_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第三十二条（节选）　县（市、区）人民政府林业主管部门可以在有条件的地方设立村（组）林木采伐受理点，为林农采伐办证提供集中受理、统一送审等服务。
许可条件与完整事项
-/
def check_dc6d3b0dbf17_32 : Rule := ⟨.may, none, some "县（市、区）人民政府林业主管部门", .none, "在有条件的地方设立村（组）林木采伐受理点，为林农采伐办证提供集中受理、统一送审等服务"⟩
theorem rule_dc6d3b0dbf17_32 (e : Evidence) :
    review check_dc6d3b0dbf17_32 e = .allowed ↔ established check_dc6d3b0dbf17_32 e :=
  established_iff check_dc6d3b0dbf17_32 e
example : tests check_dc6d3b0dbf17_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
