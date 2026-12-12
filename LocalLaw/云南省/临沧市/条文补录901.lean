import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第九条（节选）　公民、法人或者其他组织可以向常务委员会提出立法建议。
主体许可行为
-/
def check_fa6f03e0910b_9 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "向常务委员会提出立法建议"⟩
theorem rule_fa6f03e0910b_9 (x : Request) :
    basis check_fa6f03e0910b_9 x = .allowed ↔ established check_fa6f03e0910b_9 x :=
  basis_iff check_fa6f03e0910b_9 x
example : tests check_fa6f03e0910b_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第五十三条（节选）　有关委员会可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_fa6f03e0910b_53 : Rule := ⟨.may, none, some "有关委员会", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_fa6f03e0910b_53 (x : Request) :
    basis check_fa6f03e0910b_53 x = .allowed ↔ established check_fa6f03e0910b_53 x :=
  basis_iff check_fa6f03e0910b_53 x
example : tests check_fa6f03e0910b_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第七条（节选）　公民、法人和其他组织有权对破坏古茶树的行为进行举报。
主体权利行使
-/
def check_b9e8f28ef4ae_7 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对破坏古茶树的行为进行举报"⟩
theorem rule_b9e8f28ef4ae_7 (x : Request) :
    basis check_b9e8f28ef4ae_7 x = .entitled ↔ established check_b9e8f28ef4ae_7 x :=
  basis_iff check_b9e8f28ef4ae_7 x
example : tests check_b9e8f28ef4ae_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第六条（节选）　任何单位和个人有权对破坏城市绿化和绿化设施的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_977cd93c1be2_6 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏城市绿化和绿化设施的行为进行劝阻、投诉和举报"⟩
theorem rule_977cd93c1be2_6 (x : Request) :
    basis check_977cd93c1be2_6 x = .entitled ↔ established check_977cd93c1be2_6 x :=
  basis_iff check_977cd93c1be2_6 x
example : tests check_977cd93c1be2_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文节选
第十二条（节选）　市场监督管理部门可以按照国家有关规定对第三方平台提供者、入网餐饮服务提供者进行责任约谈。
主体许可行为
-/
def check_15836e2851bd_12 : Rule := ⟨.may, none, some "市场监督管理部门", "按照国家有关规定对第三方平台提供者、入网餐饮服务提供者进行责任约谈"⟩
theorem rule_15836e2851bd_12 (x : Request) :
    basis check_15836e2851bd_12 x = .allowed ↔ established check_15836e2851bd_12 x :=
  basis_iff check_15836e2851bd_12 x
example : tests check_15836e2851bd_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
