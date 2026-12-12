import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第七条（节选）　任何单位和个人有权制止、举报破坏左江花山岩画文化景观的行为。
主体权利行使
-/
def check_99fabc6ed951_7 : Rule := ⟨.right, none, some "任何单位和个人", "制止、举报破坏左江花山岩画文化景观的行为"⟩
theorem rule_99fabc6ed951_7 (x : Request) :
    basis check_99fabc6ed951_7 x = .entitled ↔ established check_99fabc6ed951_7 x :=
  basis_iff check_99fabc6ed951_7 x
example : tests check_99fabc6ed951_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第六十三条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构可以组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_95b01c94bf01_63 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作机构", "组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_95b01c94bf01_63 (x : Request) :
    basis check_95b01c94bf01_63 x = .allowed ↔ established check_95b01c94bf01_63 x :=
  basis_iff check_95b01c94bf01_63 x
example : tests check_95b01c94bf01_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《崇左市经营性露天烧烤管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3
原文节选
第九条（节选）　任何单位和个人有权对露天烧烤经营活动违法行为进行投诉、举报。
主体权利行使
-/
def check_f55dc3b3a093_9 : Rule := ⟨.right, none, some "任何单位和个人", "对露天烧烤经营活动违法行为进行投诉、举报"⟩
theorem rule_f55dc3b3a093_9 (x : Request) :
    basis check_f55dc3b3a093_9 x = .entitled ↔ established check_f55dc3b3a093_9 x :=
  basis_iff check_f55dc3b3a093_9 x
example : tests check_f55dc3b3a093_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第六条（节选）　任何组织和个人有权制止、举报破坏龙峡山生态环境和公共设施的行为。
主体权利行使
-/
def check_775a4520fdea_6 : Rule := ⟨.right, none, some "任何组织和个人", "制止、举报破坏龙峡山生态环境和公共设施的行为"⟩
theorem rule_775a4520fdea_6 (x : Request) :
    basis check_775a4520fdea_6 x = .entitled ↔ established check_775a4520fdea_6 x :=
  basis_iff check_775a4520fdea_6 x
example : tests check_775a4520fdea_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
