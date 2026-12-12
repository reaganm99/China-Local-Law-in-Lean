import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第九条（节选）　业主可以成立业主大会,依法决定共同决定的事项。
主体许可行为
-/
def check_cde8c0d8a177_9 : Rule := ⟨.may, none, some "业主", "成立业主大会,依法决定共同决定的事项"⟩
theorem rule_cde8c0d8a177_9 (x : Request) :
    basis check_cde8c0d8a177_9 x = .allowed ↔ established check_cde8c0d8a177_9 x :=
  basis_iff check_cde8c0d8a177_9 x
example : tests check_cde8c0d8a177_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第三十七条（节选）　物业服务人、业主委员会或有关业主可以提出住宅维修资金申请。
主体许可行为
-/
def check_cde8c0d8a177_37 : Rule := ⟨.may, none, some "物业服务人、业主委员会或有关业主", "提出住宅维修资金申请"⟩
theorem rule_cde8c0d8a177_37 (x : Request) :
    basis check_cde8c0d8a177_37 x = .allowed ↔ established check_cde8c0d8a177_37 x :=
  basis_iff check_cde8c0d8a177_37 x
example : tests check_cde8c0d8a177_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第二十九条（节选）　行为人拒不提供的，执法部门可以提请公安机关予以协助。
条件许可行为
-/
def check_f63ef00251ed_29 : Rule := ⟨.may, some "行为人拒不提供的", some "执法部门", "提请公安机关予以协助"⟩
theorem rule_f63ef00251ed_29 (x : Request) :
    basis check_f63ef00251ed_29 x = .allowed ↔ established check_f63ef00251ed_29 x :=
  basis_iff check_f63ef00251ed_29 x
example : tests check_f63ef00251ed_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第二十四条（节选）　公民、法人和其他组织有权对林草资源、河湖管理保护中存在的问题以及破坏林草、河湖生态环境的违法行为进行投诉或者举报。
主体权利行使
-/
def check_b1d9a93b99b6_24 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对林草资源、河湖管理保护中存在的问题以及破坏林草、河湖生态环境的违法行为进行投诉或者举报"⟩
theorem rule_b1d9a93b99b6_24 (x : Request) :
    basis check_b1d9a93b99b6_24 x = .entitled ↔ established check_b1d9a93b99b6_24 x :=
  basis_iff check_b1d9a93b99b6_24 x
example : tests check_b1d9a93b99b6_24 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
