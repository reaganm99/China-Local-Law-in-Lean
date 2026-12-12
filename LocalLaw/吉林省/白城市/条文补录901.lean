import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第二十二条（节选）　村（居）民委员会发现电力、通信、广播电视等设施损坏的，有权告知并要求其产权单位修复。
条件权利行使
-/
def check_b649b4c03e2e_22 : Rule := ⟨.right, some "村（居）民委员会发现电力、通信、广播电视等设施损坏的", none, "告知并要求其产权单位修复"⟩
theorem rule_b649b4c03e2e_22 (x : Request) :
    basis check_b649b4c03e2e_22 x = .entitled ↔ established check_b649b4c03e2e_22 x :=
  basis_iff check_b649b4c03e2e_22 x
example : tests check_b649b4c03e2e_22 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第四十条（节选）　市政设施行政主管部门在依法查处违法行为时，可以扣押侵害市政设施的工具、设备、物品。
条件许可行为
-/
def check_6e6f0c4a01d3_40 : Rule := ⟨.may, some "市政设施行政主管部门在依法查处违法行为时", none, "扣押侵害市政设施的工具、设备、物品"⟩
theorem rule_6e6f0c4a01d3_40 (x : Request) :
    basis check_6e6f0c4a01d3_40 x = .allowed ↔ established check_6e6f0c4a01d3_40 x :=
  basis_iff check_6e6f0c4a01d3_40 x
example : tests check_6e6f0c4a01d3_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第三十一条（节选）　公民有权劝阻、举报不文明行为。
主体权利行使
-/
def check_54c40e0d3ebe_31 : Rule := ⟨.right, none, some "公民", "劝阻、举报不文明行为"⟩
theorem rule_54c40e0d3ebe_31 (x : Request) :
    basis check_54c40e0d3ebe_31 x = .entitled ↔ established check_54c40e0d3ebe_31 x :=
  basis_iff check_54c40e0d3ebe_31 x
example : tests check_54c40e0d3ebe_31 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第十条（节选）　任何单位、个人有权对不履行门前责任区管理义务的责任人以及未履行监管职责的管理部门进行监督、举报、投诉。
主体权利行使
-/
def check_6a85c3729ed7_10 : Rule := ⟨.right, none, some "任何单位、个人", "对不履行门前责任区管理义务的责任人以及未履行监管职责的管理部门进行监督、举报、投诉"⟩
theorem rule_6a85c3729ed7_10 (x : Request) :
    basis check_6a85c3729ed7_10 x = .entitled ↔ established check_6a85c3729ed7_10 x :=
  basis_iff check_6a85c3729ed7_10 x
example : tests check_6a85c3729ed7_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
