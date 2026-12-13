import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第十一条（节选）　依照《教师法》的规定实行教师资格制度。
明列依据与办理记录核对
-/
def check_76e25cb8a3bc_11 : Rule :=
  ⟨"", .record, .rule, "依照《教师法》的规定", "实行教师资格制度"⟩
theorem rule_76e25cb8a3bc_11 (e : Evidence) :
    review check_76e25cb8a3bc_11 e = .matched ↔ confirmed check_76e25cb8a3bc_11 e :=
  matched_iff check_76e25cb8a3bc_11 e
example : tests check_76e25cb8a3bc_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第二十九条（节选）　县级以上地方人民政府及其有关部门依照国家有关规定，可与有关国家和地区、国际组织、区域组织及其他机构开展农村扶贫开发交流合作。
明列依据与办理记录核对
-/
def check_e3cbfb10407a_29 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门", .record, .rule, "依照国家有关规定", "可与有关国家和地区、国际组织、区域组织及其他机构开展农村扶贫开发交流合作"⟩
theorem rule_e3cbfb10407a_29 (e : Evidence) :
    review check_e3cbfb10407a_29 e = .matched ↔ confirmed check_e3cbfb10407a_29 e :=
  matched_iff check_e3cbfb10407a_29 e
example : tests check_e3cbfb10407a_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
