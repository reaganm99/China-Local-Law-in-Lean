import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第七十条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_6a4070e826e5_70 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_6a4070e826e5_70 (x : Request) :
    basis check_6a4070e826e5_70 x = .allowed ↔ established check_6a4070e826e5_70 x :=
  basis_iff check_6a4070e826e5_70 x
example : tests check_6a4070e826e5_70 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第六条（节选）　遇有特殊需要时，可以临时召集常务委员会会议。
条件许可行为
-/
def check_10f051256158_6 : Rule := ⟨.may, some "遇有特殊需要时", none, "临时召集常务委员会会议"⟩
theorem rule_10f051256158_6 (x : Request) :
    basis check_10f051256158_6 x = .allowed ↔ established check_10f051256158_6 x :=
  basis_iff check_10f051256158_6 x
example : tests check_10f051256158_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第十一条（节选）　常务委员会举行会议时，可以邀请有关的全国、省、市人民代表大会代表列席会议。
条件许可行为
-/
def check_10f051256158_11 : Rule := ⟨.may, some "常务委员会举行会议时", none, "邀请有关的全国、省、市人民代表大会代表列席会议"⟩
theorem rule_10f051256158_11 (x : Request) :
    basis check_10f051256158_11 x = .allowed ↔ established check_10f051256158_11 x :=
  basis_iff check_10f051256158_11 x
example : tests check_10f051256158_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第二十条（节选）　本市选出的黑龙江省人民代表大会代表可以列席市人民代表大会会议。
主体许可行为
-/
def check_4644d65bf309_20 : Rule := ⟨.may, none, some "本市选出的黑龙江省人民代表大会代表", "列席市人民代表大会会议"⟩
theorem rule_4644d65bf309_20 (x : Request) :
    basis check_4644d65bf309_20 x = .allowed ↔ established check_4644d65bf309_20 x :=
  basis_iff check_4644d65bf309_20 x
example : tests check_4644d65bf309_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第五十六条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_4644d65bf309_56 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_4644d65bf309_56 (x : Request) :
    basis check_4644d65bf309_56 x = .allowed ↔ established check_4644d65bf309_56 x :=
  basis_iff check_4644d65bf309_56 x
example : tests check_4644d65bf309_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第二十条（节选）　业主有权依法更换建设单位聘请的物业服务人。
主体权利行使
-/
def check_e0f78c6b535f_20 : Rule := ⟨.right, none, some "业主", "依法更换建设单位聘请的物业服务人"⟩
theorem rule_e0f78c6b535f_20 (x : Request) :
    basis check_e0f78c6b535f_20 x = .entitled ↔ established check_e0f78c6b535f_20 x :=
  basis_iff check_e0f78c6b535f_20 x
example : tests check_e0f78c6b535f_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第二十三条（节选）　生态环境、农业农村主管部门有权对产生、收集、贮存、运输、利用、处置废弃食用菌菌包的单位和其他生产经营者进行现场检查。
主体权利行使
-/
def check_afcd06292221_23 : Rule := ⟨.right, none, some "生态环境、农业农村主管部门", "对产生、收集、贮存、运输、利用、处置废弃食用菌菌包的单位和其他生产经营者进行现场检查"⟩
theorem rule_afcd06292221_23 (x : Request) :
    basis check_afcd06292221_23 x = .entitled ↔ established check_afcd06292221_23 x :=
  basis_iff check_afcd06292221_23 x
example : tests check_afcd06292221_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第二十一条（节选）　市人民政府环境卫生主管部门可以依法对违法收运、处置餐厨废弃物的器具和承载工具予以扣押。
主体许可行为
-/
def check_124fd57301a6_21 : Rule := ⟨.may, none, some "市人民政府环境卫生主管部门", "依法对违法收运、处置餐厨废弃物的器具和承载工具予以扣押"⟩
theorem rule_124fd57301a6_21 (x : Request) :
    basis check_124fd57301a6_21 x = .allowed ↔ established check_124fd57301a6_21 x :=
  basis_iff check_124fd57301a6_21 x
example : tests check_124fd57301a6_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
