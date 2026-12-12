import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第四十三条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_cbc36c1f145c_43 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_cbc36c1f145c_43 (e : Evidence) :
    review check_cbc36c1f145c_43 e = .allowed ↔ established check_cbc36c1f145c_43 e :=
  established_iff check_cbc36c1f145c_43 e
example : tests check_cbc36c1f145c_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第五十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、各专门委员会和区、县（市）人民代表大会常务委员会可以向常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_cbc36c1f145c_59 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、各专门委员会和区、县（市）人民代表大会常务委员会", .none, "向常务委员会提出地方性法规解释要求"⟩
theorem rule_cbc36c1f145c_59 (e : Evidence) :
    review check_cbc36c1f145c_59 e = .allowed ↔ established check_cbc36c1f145c_59 e :=
  established_iff check_cbc36c1f145c_59 e
example : tests check_cbc36c1f145c_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第七十条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_cbc36c1f145c_70 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_cbc36c1f145c_70 (e : Evidence) :
    review check_cbc36c1f145c_70 e = .allowed ↔ established check_cbc36c1f145c_70 e :=
  established_iff check_cbc36c1f145c_70 e
example : tests check_cbc36c1f145c_70 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第七十五条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规。
许可条件与完整事项
-/
def check_cbc36c1f145c_75 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规"⟩
theorem rule_cbc36c1f145c_75 (e : Evidence) :
    review check_cbc36c1f145c_75 e = .allowed ↔ established check_cbc36c1f145c_75 e :=
  established_iff check_cbc36c1f145c_75 e
example : tests check_cbc36c1f145c_75 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第十七条（节选）　市人民代表大会财政经济委员会和有关专门委员会可以听取市人民政府有关部门关于计划执行情况的汇报，组织委员和市人大代表对计划的执行情况进行检查或调查，并就计划执行中存在的问题提出意见和建议。
许可条件与完整事项
-/
def check_aec289d514b4_17 : Rule := ⟨.may, none, some "市人民代表大会财政经济委员会和有关专门委员会", .none, "听取市人民政府有关部门关于计划执行情况的汇报，组织委员和市人大代表对计划的执行情况进行检查或调查，并就计划执行中存在的问题提出意见和建议"⟩
theorem rule_aec289d514b4_17 (e : Evidence) :
    review check_aec289d514b4_17 e = .allowed ↔ established check_aec289d514b4_17 e :=
  established_iff check_aec289d514b4_17 e
example : tests check_aec289d514b4_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第二十六条（节选）　市精神文明建设工作机构可以根据文明行为促进工作需要，确定重点治理的其他不文明行为，并向社会公布。
许可条件与依据
-/
def check_4d4d502c67ce_26 : Rule := ⟨.may, none, some "市精神文明建设工作机构", .basis "根据文明行为促进工作需要", "确定重点治理的其他不文明行为，并向社会公布"⟩
theorem rule_4d4d502c67ce_26 (e : Evidence) :
    review check_4d4d502c67ce_26 e = .allowed ↔ established check_4d4d502c67ce_26 e :=
  established_iff check_4d4d502c67ce_26 e
example : tests check_4d4d502c67ce_26 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第三十条（节选）　市和区、县（市）人民政府有关主管部门可以聘请文明行为协管员、监督员，协助做好文明行为宣传引导和不文明行为制止、纠正等工作。
许可条件与完整事项
-/
def check_4d4d502c67ce_30 : Rule := ⟨.may, none, some "市和区、县（市）人民政府有关主管部门", .none, "聘请文明行为协管员、监督员，协助做好文明行为宣传引导和不文明行为制止、纠正等工作"⟩
theorem rule_4d4d502c67ce_30 (e : Evidence) :
    review check_4d4d502c67ce_30 e = .allowed ↔ established check_4d4d502c67ce_30 e :=
  established_iff check_4d4d502c67ce_30 e
example : tests check_4d4d502c67ce_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第六条（节选）　市专业主管部门可以制定本系统、本专业档案工作业务规范，经市档案行政管理部门审核同意后实施。
许可条件与完整事项
-/
def check_f70145dd7620_6 : Rule := ⟨.may, none, some "市专业主管部门", .none, "制定本系统、本专业档案工作业务规范，经市档案行政管理部门审核同意后实施"⟩
theorem rule_f70145dd7620_6 (e : Evidence) :
    review check_f70145dd7620_6 e = .allowed ↔ established check_f70145dd7620_6 e :=
  established_iff check_f70145dd7620_6 e
example : tests check_f70145dd7620_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第十二条（节选）　乡（镇）人民政府、街道办事处和居民委员会、村民委员会可以按照气象灾害应急预案，制定防灾避险方案。
许可条件与完整事项
-/
def check_2fdd046dfc54_12 : Rule := ⟨.may, none, some "乡（镇）人民政府、街道办事处和居民委员会、村民委员会", .none, "按照气象灾害应急预案，制定防灾避险方案"⟩
theorem rule_2fdd046dfc54_12 (e : Evidence) :
    review check_2fdd046dfc54_12 e = .allowed ↔ established check_2fdd046dfc54_12 e :=
  established_iff check_2fdd046dfc54_12 e
example : tests check_2fdd046dfc54_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第十七条（节选）　业主可以依法成立业主大会，选举业主委员会。
许可条件与完整事项
-/
def check_81d0ef21968e_17 : Rule := ⟨.may, none, some "业主", .none, "依法成立业主大会，选举业主委员会"⟩
theorem rule_81d0ef21968e_17 (e : Evidence) :
    review check_81d0ef21968e_17 e = .allowed ↔ established check_81d0ef21968e_17 e :=
  established_iff check_81d0ef21968e_17 e
example : tests check_81d0ef21968e_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第二十一条（节选）　市和区、县（市）知识产权主管部门和知识产权管理部门可以按照国家和省有关规定选用知识产权行政保护技术调查官，为查明案件技术事实提供咨询、出具技术调查意见和其他必要技术协助。
许可条件与完整事项
-/
def check_e39de1ad2ede_21 : Rule := ⟨.may, none, some "市和区、县（市）知识产权主管部门和知识产权管理部门", .none, "按照国家和省有关规定选用知识产权行政保护技术调查官，为查明案件技术事实提供咨询、出具技术调查意见和其他必要技术协助"⟩
theorem rule_e39de1ad2ede_21 (e : Evidence) :
    review check_e39de1ad2ede_21 e = .allowed ↔ established check_e39de1ad2ede_21 e :=
  established_iff check_e39de1ad2ede_21 e
example : tests check_e39de1ad2ede_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第十四条（节选）　本市的地方性法规对公共信用信息纳入范围有特殊规定的，市发展改革主管部门可以会同有关部门和单位，依据该地方性法规编制市公共信用信息补充目录。
许可条件与完整事项
-/
def check_7964b1f8de6f_14 : Rule := ⟨.may, some "本市的地方性法规对公共信用信息纳入范围有特殊规定的", some "市发展改革主管部门", .none, "会同有关部门和单位，依据该地方性法规编制市公共信用信息补充目录"⟩
theorem rule_7964b1f8de6f_14 (e : Evidence) :
    review check_7964b1f8de6f_14 e = .allowed ↔ established check_7964b1f8de6f_14 e :=
  established_iff check_7964b1f8de6f_14 e
example : tests check_7964b1f8de6f_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第二十五条（节选）　市发展改革主管部门会同公共信用信息工作机构可以根据国家、省、市有关规定，对社会信用主体开展公共信用综合评价。
许可条件与依据
-/
def check_7964b1f8de6f_25 : Rule := ⟨.may, none, some "市发展改革主管部门会同公共信用信息工作机构", .basis "根据国家、省、市有关规定", "对社会信用主体开展公共信用综合评价"⟩
theorem rule_7964b1f8de6f_25 (e : Evidence) :
    review check_7964b1f8de6f_25 e = .allowed ↔ established check_7964b1f8de6f_25 e :=
  established_iff check_7964b1f8de6f_25 e
example : tests check_7964b1f8de6f_25 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
