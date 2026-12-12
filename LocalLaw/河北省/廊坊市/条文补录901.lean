import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第三十一条（节选）　市、县级人民政府可以对投保的养老服务机构按规定给予适当保费补贴。
主体许可行为
-/
def check_33cafc872240_31 : Rule := ⟨.may, none, some "市、县级人民政府", "对投保的养老服务机构按规定给予适当保费补贴"⟩
theorem rule_33cafc872240_31 (x : Request) :
    basis check_33cafc872240_31 x = .allowed ↔ established check_33cafc872240_31 x :=
  basis_iff check_33cafc872240_31 x
example : tests check_33cafc872240_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文节选
第十七条（节选）　任何单位和个人有权对餐厨废弃物产生、收集、运输和处置活动中的违法行为进行投诉举报。
主体权利行使
-/
def check_c3fdeebea18a_17 : Rule := ⟨.right, none, some "任何单位和个人", "对餐厨废弃物产生、收集、运输和处置活动中的违法行为进行投诉举报"⟩
theorem rule_c3fdeebea18a_17 (x : Request) :
    basis check_c3fdeebea18a_17 x = .entitled ↔ established check_c3fdeebea18a_17 x :=
  basis_iff check_c3fdeebea18a_17 x
example : tests check_c3fdeebea18a_17 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
