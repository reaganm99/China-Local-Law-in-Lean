import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第二十一条（节选）　村（居）民委员会、业主委员会可以根据相关公约或者管理规约设定犬只活动区域。
主体许可行为
-/
def check_c14790ea3bc6_21 : Rule := ⟨.may, none, some "村（居）民委员会、业主委员会", "根据相关公约或者管理规约设定犬只活动区域"⟩
theorem rule_c14790ea3bc6_21 (x : Request) :
    basis check_c14790ea3bc6_21 x = .allowed ↔ established check_c14790ea3bc6_21 x :=
  basis_iff check_c14790ea3bc6_21 x
example : tests check_c14790ea3bc6_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第二十二条（节选）　因不可抗力等不能按期建设的，可以申请延期建设。
条件许可行为
-/
def check_62e80ebdc2cd_22 : Rule := ⟨.may, some "因不可抗力等不能按期建设的", none, "申请延期建设"⟩
theorem rule_62e80ebdc2cd_22 (x : Request) :
    basis check_62e80ebdc2cd_22 x = .allowed ↔ established check_62e80ebdc2cd_22 x :=
  basis_iff check_62e80ebdc2cd_22 x
example : tests check_62e80ebdc2cd_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第十八条（节选）　有条件的县（区）人民政府可以对农村生活用水逐步推行按基本水量和超过基本水量按实用水量收取水费的两部制水价。
主体许可行为
-/
def check_869dfc596e89_18 : Rule := ⟨.may, none, some "有条件的县（区）人民政府", "对农村生活用水逐步推行按基本水量和超过基本水量按实用水量收取水费的两部制水价"⟩
theorem rule_869dfc596e89_18 (x : Request) :
    basis check_869dfc596e89_18 x = .allowed ↔ established check_869dfc596e89_18 x :=
  basis_iff check_869dfc596e89_18 x
example : tests check_869dfc596e89_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第三十一条（节选）　常务委员会制定地方性法规草案过程中，可以根据需要征求省人民代表大会常务委员会法制工作机构的意见。
条件许可行为
-/
def check_f74f5f7998ea_31 : Rule := ⟨.may, some "常务委员会制定地方性法规草案过程中", none, "根据需要征求省人民代表大会常务委员会法制工作机构的意见"⟩
theorem rule_f74f5f7998ea_31 (x : Request) :
    basis check_f74f5f7998ea_31 x = .allowed ↔ established check_f74f5f7998ea_31 x :=
  basis_iff check_f74f5f7998ea_31 x
example : tests check_f74f5f7998ea_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第六十条（节选）　有关的专门委员会、常务委员会工作机构可以组织对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_f74f5f7998ea_60 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会工作机构", "组织对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_f74f5f7998ea_60 (x : Request) :
    basis check_f74f5f7998ea_60 x = .allowed ↔ established check_f74f5f7998ea_60 x :=
  basis_iff check_f74f5f7998ea_60 x
example : tests check_f74f5f7998ea_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第十条（节选）　农村集体经济组织可以依法使用集体所有土地为本集体经济组织成员建设颐养之家设施。
主体许可行为
-/
def check_0ea7872f2569_10 : Rule := ⟨.may, none, some "农村集体经济组织", "依法使用集体所有土地为本集体经济组织成员建设颐养之家设施"⟩
theorem rule_0ea7872f2569_10 (x : Request) :
    basis check_0ea7872f2569_10 x = .allowed ↔ established check_0ea7872f2569_10 x :=
  basis_iff check_0ea7872f2569_10 x
example : tests check_0ea7872f2569_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
