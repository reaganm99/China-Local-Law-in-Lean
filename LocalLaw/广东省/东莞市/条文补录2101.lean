import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第六十六条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各镇人大主席团可以向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_77da23ff9927_66 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各镇人大主席团", .none, "向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_77da23ff9927_66 (e : Evidence) :
    review check_77da23ff9927_66 e = .allowed ↔ established check_77da23ff9927_66 e :=
  established_iff check_77da23ff9927_66 e
example : tests check_77da23ff9927_66 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第十九条（节选）　不同意改造且经确权为集体所有的，可以由所属农村集体经济组织先行签订补偿安置协议并提存补偿费用；
许可条件与完整事项
-/
def check_6f9e7ad19338_19 : Rule := ⟨.may, some "不同意改造且经确权为集体所有的", none, .none, "由所属农村集体经济组织先行签订补偿安置协议并提存补偿费用"⟩
theorem rule_6f9e7ad19338_19 (e : Evidence) :
    review check_6f9e7ad19338_19 e = .allowed ↔ established check_6f9e7ad19338_19 e :=
  established_iff check_6f9e7ad19338_19 e
example : tests check_6f9e7ad19338_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第三十四条（节选）　市人民代表大会及其常务委员会可以通过听取和审议关于城市管理综合执法的专项工作报告、执法检查等形式，镇人民代表大会主席团在本级人民代表大会闭会期间，有计划地安排组织代表听取和讨论关于城市管理综合执法的专项工作报告、执法检查等形式，加强对城市管理综合执法工作的监督。
许可条件与方式
-/
def check_ddb2befdfc25_34 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", .method "通过听取和审议关于城市管理综合执法的专项工作报告、执法检查等形式", "镇人民代表大会主席团在本级人民代表大会闭会期间，有计划地安排组织代表听取和讨论关于城市管理综合执法的专项工作报告、执法检查等形式，加强对城市管理综合执法工作的监督"⟩
theorem rule_ddb2befdfc25_34 (e : Evidence) :
    review check_ddb2befdfc25_34 e = .allowed ↔ established check_ddb2befdfc25_34 e :=
  established_iff check_ddb2befdfc25_34 e
example : tests check_ddb2befdfc25_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第五条（节选）　遇有特殊情况，市人民政府可以商深圳市人民政府临时组织召开。
许可条件与完整事项
-/
def check_5f2ea196e95c_5 : Rule := ⟨.may, some "遇有特殊情况", some "市人民政府", .none, "商深圳市人民政府临时组织召开"⟩
theorem rule_5f2ea196e95c_5 (e : Evidence) :
    review check_5f2ea196e95c_5 e = .allowed ↔ established check_5f2ea196e95c_5 e :=
  established_iff check_5f2ea196e95c_5 e
example : tests check_5f2ea196e95c_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
