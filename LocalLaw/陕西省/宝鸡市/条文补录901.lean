import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院认为属于市人大常委会备案范围的规范性文件有本办法第十七条、第十八条、第十九条规定情形的，可以向市人大常委会提出书面审查要求。
条件许可行为
-/
def check_f87f02e04862_12 : Rule := ⟨.may, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院认为属于市人大常委会备案范围的规范性文件有本办法第十七条、第十八条、第十九条规定情形的", none, "向市人大常委会提出书面审查要求"⟩
theorem rule_f87f02e04862_12 (x : Request) :
    basis check_f87f02e04862_12 x = .allowed ↔ established check_f87f02e04862_12 x :=
  basis_iff check_f87f02e04862_12 x
example : tests check_f87f02e04862_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第十四条（节选）　移送时，可以提出研究处理的意见和建议。
条件许可行为
-/
def check_f87f02e04862_14 : Rule := ⟨.may, some "移送时", none, "提出研究处理的意见和建议"⟩
theorem rule_f87f02e04862_14 (x : Request) :
    basis check_f87f02e04862_14 x = .allowed ↔ established check_f87f02e04862_14 x :=
  basis_iff check_f87f02e04862_14 x
example : tests check_f87f02e04862_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第三十三条（节选）　符合养犬登记条件的个人可以到犬只收容场所领养无主犬。
主体许可行为
-/
def check_15b3136bd09d_33 : Rule := ⟨.may, none, some "符合养犬登记条件的个人", "到犬只收容场所领养无主犬"⟩
theorem rule_15b3136bd09d_33 (x : Request) :
    basis check_15b3136bd09d_33 x = .allowed ↔ established check_15b3136bd09d_33 x :=
  basis_iff check_15b3136bd09d_33 x
example : tests check_15b3136bd09d_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第七十八条（节选）　市人民代表大会及其常务委员会有权撤销市人民政府制定的不适当的规章。
主体权利行使
-/
def check_b74a5cc24ea3_78 : Rule := ⟨.right, none, some "市人民代表大会及其常务委员会", "撤销市人民政府制定的不适当的规章"⟩
theorem rule_b74a5cc24ea3_78 (x : Request) :
    basis check_b74a5cc24ea3_78 x = .entitled ↔ established check_b74a5cc24ea3_78 x :=
  basis_iff check_b74a5cc24ea3_78 x
example : tests check_b74a5cc24ea3_78 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第八十三条（节选）　市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规或者省市地方性法规、省人民政府规章相抵触或者存在合法性问题的，可以向制定机关提出书面审查意见；
条件许可行为
-/
def check_b74a5cc24ea3_83 : Rule := ⟨.may, some "市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规或者省市地方性法规、省人民政府规章相抵触或者存在合法性问题的", none, "向制定机关提出书面审查意见"⟩
theorem rule_b74a5cc24ea3_83 (x : Request) :
    basis check_b74a5cc24ea3_83 x = .allowed ↔ established check_b74a5cc24ea3_83 x :=
  basis_iff check_b74a5cc24ea3_83 x
example : tests check_b74a5cc24ea3_83 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
