import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第二十五条（节选）　常务委员会主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_53d701852949_25 : Rule := ⟨.may, some "常务委员会主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_53d701852949_25 (x : Request) :
    basis check_53d701852949_25 x = .allowed ↔ established check_53d701852949_25 x :=
  basis_iff check_53d701852949_25 x
example : tests check_53d701852949_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第五十三条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_53d701852949_53 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_53d701852949_53 (x : Request) :
    basis check_53d701852949_53 x = .allowed ↔ established check_53d701852949_53 x :=
  basis_iff check_53d701852949_53 x
example : tests check_53d701852949_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第九条（节选）　任何单位和个人有权对违反居住出租房屋安全管理的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_b2492acd9a8e_9 : Rule := ⟨.right, none, some "任何单位和个人", "对违反居住出租房屋安全管理的行为进行劝阻、投诉和举报"⟩
theorem rule_b2492acd9a8e_9 (x : Request) :
    basis check_b2492acd9a8e_9 x = .entitled ↔ established check_b2492acd9a8e_9 x :=
  basis_iff check_b2492acd9a8e_9 x
example : tests check_b2492acd9a8e_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第九条（节选）　市、县（市、区）人力资源和社会保障部门可以对本行政区域内紧缺急需职业（工种）提高职业技能培训补贴标准。
主体许可行为
-/
def check_027ae7662446_9 : Rule := ⟨.may, none, some "市、县（市、区）人力资源和社会保障部门", "对本行政区域内紧缺急需职业（工种）提高职业技能培训补贴标准"⟩
theorem rule_027ae7662446_9 (x : Request) :
    basis check_027ae7662446_9 x = .allowed ↔ established check_027ae7662446_9 x :=
  basis_iff check_027ae7662446_9 x
example : tests check_027ae7662446_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第八条（节选）　任何单位和个人有权对破坏浙东唐诗之路文化资源的行为进行劝阻、检举或者控告。
主体权利行使
-/
def check_ac19a48ff19b_8 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏浙东唐诗之路文化资源的行为进行劝阻、检举或者控告"⟩
theorem rule_ac19a48ff19b_8 (x : Request) :
    basis check_ac19a48ff19b_8 x = .entitled ↔ established check_ac19a48ff19b_8 x :=
  basis_iff check_ac19a48ff19b_8 x
example : tests check_ac19a48ff19b_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第九条（节选）　沿海县（市、区）人民政府可以通过购买第三方服务等方式开展本行政区域内海上环卫工作。
主体许可行为
-/
def check_938631de3541_9 : Rule := ⟨.may, none, some "沿海县（市、区）人民政府", "通过购买第三方服务等方式开展本行政区域内海上环卫工作"⟩
theorem rule_938631de3541_9 (x : Request) :
    basis check_938631de3541_9 x = .allowed ↔ established check_938631de3541_9 x :=
  basis_iff check_938631de3541_9 x
example : tests check_938631de3541_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第五条（节选）　街道办事处、乡（镇）人民政府可以通过政府购买服务等方式委托社会组织协助做好物业管理相关工作。
主体许可行为
-/
def check_2a6797460486_5 : Rule := ⟨.may, none, some "街道办事处、乡（镇）人民政府", "通过政府购买服务等方式委托社会组织协助做好物业管理相关工作"⟩
theorem rule_2a6797460486_5 (x : Request) :
    basis check_2a6797460486_5 x = .allowed ↔ established check_2a6797460486_5 x :=
  basis_iff check_2a6797460486_5 x
example : tests check_2a6797460486_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第十八条（节选）　取得教师资格的，可以按照有关规定进行聘任。
条件许可行为
-/
def check_1893699d781c_18 : Rule := ⟨.may, some "取得教师资格的", none, "按照有关规定进行聘任"⟩
theorem rule_1893699d781c_18 (x : Request) :
    basis check_1893699d781c_18 x = .allowed ↔ established check_1893699d781c_18 x :=
  basis_iff check_1893699d781c_18 x
example : tests check_1893699d781c_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
