import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第六十七条（节选）　依法应由市、县、自治县人民政府自然资源主管部门给予行政处罚而未给予行政处罚的，省人民政府自然资源主管部门有权责令市、县、自治县人民政府自然资源主管部门作出行政处罚决定或者直接给予行政处罚。
条件权利行使
-/
def check_06c0be1e6aae_67 : Rule := ⟨.right, some "依法应由市、县、自治县人民政府自然资源主管部门给予行政处罚而未给予行政处罚的", some "省人民政府自然资源主管部门", "责令市、县、自治县人民政府自然资源主管部门作出行政处罚决定或者直接给予行政处罚"⟩
theorem rule_06c0be1e6aae_67 (x : Request) :
    basis check_06c0be1e6aae_67 x = .entitled ↔ established check_06c0be1e6aae_67 x :=
  basis_iff check_06c0be1e6aae_67 x
example : tests check_06c0be1e6aae_67 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
