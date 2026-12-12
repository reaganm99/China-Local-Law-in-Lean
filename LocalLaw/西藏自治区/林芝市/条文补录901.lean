import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第二十八条（节选）　测评结果不满意的，可以要求报告机关再次报告。
条件许可行为
-/
def check_31051b4ec6b7_28 : Rule := ⟨.may, some "测评结果不满意的", none, "要求报告机关再次报告"⟩
theorem rule_31051b4ec6b7_28 (x : Request) :
    basis check_31051b4ec6b7_28 x = .allowed ↔ established check_31051b4ec6b7_28 x :=
  basis_iff check_31051b4ec6b7_28 x
example : tests check_31051b4ec6b7_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第三十条（节选）　常务委员会在审议议案和有关报告时，可以就相关工作开展专题询问。
条件许可行为
-/
def check_31051b4ec6b7_30 : Rule := ⟨.may, some "常务委员会在审议议案和有关报告时", none, "就相关工作开展专题询问"⟩
theorem rule_31051b4ec6b7_30 (x : Request) :
    basis check_31051b4ec6b7_30 x = .allowed ↔ established check_31051b4ec6b7_30 x :=
  basis_iff check_31051b4ec6b7_30 x
example : tests check_31051b4ec6b7_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第五十五条（节选）　市人民代表大会可以组织关于特定问题的调查委员会。
主体许可行为
-/
def check_bbf407120c28_55 : Rule := ⟨.may, none, some "市人民代表大会", "组织关于特定问题的调查委员会"⟩
theorem rule_bbf407120c28_55 (x : Request) :
    basis check_bbf407120c28_55 x = .allowed ↔ established check_bbf407120c28_55 x :=
  basis_iff check_bbf407120c28_55 x
example : tests check_bbf407120c28_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第五十六条（节选）　调查委员会可以聘请有关方面专家参加调查工作。
主体许可行为
-/
def check_bbf407120c28_56 : Rule := ⟨.may, none, some "调查委员会", "聘请有关方面专家参加调查工作"⟩
theorem rule_bbf407120c28_56 (x : Request) :
    basis check_bbf407120c28_56 x = .allowed ↔ established check_bbf407120c28_56 x :=
  basis_iff check_bbf407120c28_56 x
example : tests check_bbf407120c28_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第二十八条（节选）　出租房安全隐患需要多部门联合处置的，可以组织开展联合执法。
条件许可行为
-/
def check_f4fe4f2bf951_28 : Rule := ⟨.may, some "出租房安全隐患需要多部门联合处置的", none, "组织开展联合执法"⟩
theorem rule_f4fe4f2bf951_28 (x : Request) :
    basis check_f4fe4f2bf951_28 x = .allowed ↔ established check_f4fe4f2bf951_28 x :=
  basis_iff check_f4fe4f2bf951_28 x
example : tests check_f4fe4f2bf951_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第五十七条（节选）　市人民代表大会有关专门委员会、常务委员会法制工作委员会可以组织对有关地方性法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_50e926db5f3d_57 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会法制工作委员会", "组织对有关地方性法规或者法规中有关规定进行立法后评估"⟩
theorem rule_50e926db5f3d_57 (x : Request) :
    basis check_50e926db5f3d_57 x = .allowed ↔ established check_50e926db5f3d_57 x :=
  basis_iff check_50e926db5f3d_57 x
example : tests check_50e926db5f3d_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第四十一条（节选）　对行政处罚不服的，有权依法申请行政复议或者提起行政诉讼。
条件权利行使
-/
def check_c6fdfacb15a4_41 : Rule := ⟨.right, some "对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c6fdfacb15a4_41 (x : Request) :
    basis check_c6fdfacb15a4_41 x = .entitled ↔ established check_c6fdfacb15a4_41 x :=
  basis_iff check_c6fdfacb15a4_41 x
example : tests check_c6fdfacb15a4_41 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第二十三条（节选）　保护责任人不具备修缮、修复能力的，可以通过文化（文物）和旅游主管部门向市、县（市、区）人民政府申请给予帮助；
条件许可行为
-/
def check_baf2b0814e43_23 : Rule := ⟨.may, some "保护责任人不具备修缮、修复能力的", none, "通过文化（文物）和旅游主管部门向市、县（市、区）人民政府申请给予帮助"⟩
theorem rule_baf2b0814e43_23 (x : Request) :
    basis check_baf2b0814e43_23 x = .allowed ↔ established check_baf2b0814e43_23 x :=
  basis_iff check_baf2b0814e43_23 x
example : tests check_baf2b0814e43_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
