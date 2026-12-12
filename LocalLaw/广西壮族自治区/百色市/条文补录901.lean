import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第二十三条（节选）　实行市场调节价的公共停车场、专用停车场经营者可以根据建设经营成本和停车需求变化等因素自主制定车辆停放服务收费标准。
主体许可行为
-/
def check_d8bfaac483b1_23 : Rule := ⟨.may, none, some "实行市场调节价的公共停车场、专用停车场经营者", "根据建设经营成本和停车需求变化等因素自主制定车辆停放服务收费标准"⟩
theorem rule_d8bfaac483b1_23 (x : Request) :
    basis check_d8bfaac483b1_23 x = .allowed ↔ established check_d8bfaac483b1_23 x :=
  basis_iff check_d8bfaac483b1_23 x
example : tests check_d8bfaac483b1_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第六条（节选）　任何单位和个人有权对损坏城市绿化及其设施的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_b254d3e25eaa_6 : Rule := ⟨.right, none, some "任何单位和个人", "对损坏城市绿化及其设施的行为进行劝阻、投诉和举报"⟩
theorem rule_b254d3e25eaa_6 (x : Request) :
    basis check_b254d3e25eaa_6 x = .entitled ↔ established check_b254d3e25eaa_6 x :=
  basis_iff check_b254d3e25eaa_6 x
example : tests check_b254d3e25eaa_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
原文节选
第四条（节选）　其他县（市、区）人民政府可以结合实际开展德保矮马遗传资源保护与利用工作。
主体许可行为
-/
def check_08596994b7e2_4 : Rule := ⟨.may, none, some "其他县（市、区）人民政府", "结合实际开展德保矮马遗传资源保护与利用工作"⟩
theorem rule_08596994b7e2_4 (x : Request) :
    basis check_08596994b7e2_4 x = .allowed ↔ established check_08596994b7e2_4 x :=
  basis_iff check_08596994b7e2_4 x
example : tests check_08596994b7e2_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第七十四条（节选）　有关的专门委员会、常务委员会有关工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_a34a827487c2_74 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会有关工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_a34a827487c2_74 (x : Request) :
    basis check_a34a827487c2_74 x = .allowed ↔ established check_a34a827487c2_74 x :=
  basis_iff check_a34a827487c2_74 x
example : tests check_a34a827487c2_74 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
