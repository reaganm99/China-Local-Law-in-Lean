import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第二十六条（节选）　市、县区人民政府可以推行错时上下班制度。
主体许可行为
-/
def check_36941edfa4e5_26 : Rule := ⟨.may, none, some "市、县区人民政府", "推行错时上下班制度"⟩
theorem rule_36941edfa4e5_26 (x : Request) :
    basis check_36941edfa4e5_26 x = .allowed ↔ established check_36941edfa4e5_26 x :=
  basis_iff check_36941edfa4e5_26 x
example : tests check_36941edfa4e5_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第十条（节选）　国家机关、人民团体、企业事业单位、其他组织和公民可以向常务委员会提出制定地方性法规的建议。
主体许可行为
-/
def check_0c81645cd16c_10 : Rule := ⟨.may, none, some "国家机关、人民团体、企业事业单位、其他组织和公民", "向常务委员会提出制定地方性法规的建议"⟩
theorem rule_0c81645cd16c_10 (x : Request) :
    basis check_0c81645cd16c_10 x = .allowed ↔ established check_0c81645cd16c_10 x :=
  basis_iff check_0c81645cd16c_10 x
example : tests check_0c81645cd16c_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第五十五条（节选）　经审查认为市人民政府的规章同宪法、法律、行政法规和本省、市制定的法规相抵触的，可以向市人民政府提出书面审查意见。
条件许可行为
-/
def check_0c81645cd16c_55 : Rule := ⟨.may, some "经审查认为市人民政府的规章同宪法、法律、行政法规和本省、市制定的法规相抵触的", none, "向市人民政府提出书面审查意见"⟩
theorem rule_0c81645cd16c_55 (x : Request) :
    basis check_0c81645cd16c_55 x = .allowed ↔ established check_0c81645cd16c_55 x :=
  basis_iff check_0c81645cd16c_55 x
example : tests check_0c81645cd16c_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第六十条（节选）　制定或者修改的法规实施满两年的，市人民代表大会有关专门委员会、常务委员会有关工作机构可以组织对市人民代表大会及其常务委员会制定的法规或者法规中有关规定进行立法后评估。
条件许可行为
-/
def check_0c81645cd16c_60 : Rule := ⟨.may, some "制定或者修改的法规实施满两年的", some "市人民代表大会有关专门委员会、常务委员会有关工作机构", "组织对市人民代表大会及其常务委员会制定的法规或者法规中有关规定进行立法后评估"⟩
theorem rule_0c81645cd16c_60 (x : Request) :
    basis check_0c81645cd16c_60 x = .allowed ↔ established check_0c81645cd16c_60 x :=
  basis_iff check_0c81645cd16c_60 x
example : tests check_0c81645cd16c_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
