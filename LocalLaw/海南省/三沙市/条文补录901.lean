import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第十一条（节选）　市人大常委会人事任免工作机构在审核过程中，可以向有关单位了解情况。
条件许可行为
-/
def check_6d38f7a3b3a0_11 : Rule := ⟨.may, some "市人大常委会人事任免工作机构在审核过程中", none, "向有关单位了解情况"⟩
theorem rule_6d38f7a3b3a0_11 (x : Request) :
    basis check_6d38f7a3b3a0_11 x = .allowed ↔ established check_6d38f7a3b3a0_11 x :=
  basis_iff check_6d38f7a3b3a0_11 x
example : tests check_6d38f7a3b3a0_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第二十二条（节选）　在市人民代表大会闭会期间，市人大常委会可以决定撤销个别副市长的职务；
条件许可行为
-/
def check_6d38f7a3b3a0_22 : Rule := ⟨.may, some "在市人民代表大会闭会期间", some "市人大常委会", "决定撤销个别副市长的职务"⟩
theorem rule_6d38f7a3b3a0_22 (x : Request) :
    basis check_6d38f7a3b3a0_22 x = .allowed ↔ established check_6d38f7a3b3a0_22 x :=
  basis_iff check_6d38f7a3b3a0_22 x
example : tests check_6d38f7a3b3a0_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第十七条（节选）　其他国家机关、社会团体、企业事业组织和公民可以向有地方性法规议案权的机关、市人大常委会有关工作机构提出地方性法规草案建议稿。
主体许可行为
-/
def check_31c058ae6067_17 : Rule := ⟨.may, none, some "其他国家机关、社会团体、企业事业组织和公民", "向有地方性法规议案权的机关、市人大常委会有关工作机构提出地方性法规草案建议稿"⟩
theorem rule_31c058ae6067_17 (x : Request) :
    basis check_31c058ae6067_17 x = .allowed ↔ established check_31c058ae6067_17 x :=
  basis_iff check_31c058ae6067_17 x
example : tests check_31c058ae6067_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第三十四条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究修改的，可以建议提案人修改完善后再向市人大常委会提出。
条件许可行为
-/
def check_31c058ae6067_34 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究修改的", none, "建议提案人修改完善后再向市人大常委会提出"⟩
theorem rule_31c058ae6067_34 (x : Request) :
    basis check_31c058ae6067_34 x = .allowed ↔ established check_31c058ae6067_34 x :=
  basis_iff check_31c058ae6067_34 x
example : tests check_31c058ae6067_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第五十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会可以向市人大常委会提出本市地方性法规解释要求。
主体许可行为
-/
def check_31c058ae6067_53 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会", "向市人大常委会提出本市地方性法规解释要求"⟩
theorem rule_31c058ae6067_53 (x : Request) :
    basis check_31c058ae6067_53 x = .allowed ↔ established check_31c058ae6067_53 x :=
  basis_iff check_31c058ae6067_53 x
example : tests check_31c058ae6067_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第六十五条（节选）　市人民代表大会有关的专门委员会、市人大常委会工作机构可以组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_31c058ae6067_65 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、市人大常委会工作机构", "组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_31c058ae6067_65 (x : Request) :
    basis check_31c058ae6067_65 x = .allowed ↔ established check_31c058ae6067_65 x :=
  basis_iff check_31c058ae6067_65 x
example : tests check_31c058ae6067_65 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第二十九条（节选）　三沙市人民政府可以对本办法的具体应用问题进行解释。
主体许可行为
-/
def check_42d0ff8b8187_29 : Rule := ⟨.may, none, some "三沙市人民政府", "对本办法的具体应用问题进行解释"⟩
theorem rule_42d0ff8b8187_29 (x : Request) :
    basis check_42d0ff8b8187_29 x = .allowed ↔ established check_42d0ff8b8187_29 x :=
  basis_iff check_42d0ff8b8187_29 x
example : tests check_42d0ff8b8187_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
