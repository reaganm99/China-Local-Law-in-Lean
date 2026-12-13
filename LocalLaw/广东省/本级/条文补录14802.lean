import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第二十五条（节选）　所需费用按国家和省的有关规定执行。
明列依据与办理记录核对
-/
def check_e2a7e3873933_25 : Rule :=
  ⟨"所需费用", .record, .rule, "按国家和省的有关规定", "执行"⟩
theorem rule_e2a7e3873933_25 (e : Evidence) :
    review check_e2a7e3873933_25 e = .matched ↔ confirmed check_e2a7e3873933_25 e :=
  matched_iff check_e2a7e3873933_25 e
example : tests check_e2a7e3873933_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第九条（节选）　县级以上地方按行政区域建立地方红十字会，按照规定设置工作机构，
明列依据与办理记录核对
-/
def check_fc2036c8f60a_9 : Rule :=
  ⟨"县级以上地方按行政区域建立地方红十字会，", .record, .rule, "按照规定", "设置工作机构"⟩
theorem rule_fc2036c8f60a_9 (e : Evidence) :
    review check_fc2036c8f60a_9 e = .matched ↔ confirmed check_fc2036c8f60a_9 e :=
  matched_iff check_fc2036c8f60a_9 e
example : tests check_fc2036c8f60a_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
