import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第四十一条（节选）　当事人对地名管理和审批部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼，
明列依据与可选行为核对
-/
def check_ca0bdcdcb82c_41 : Rule :=
  ⟨"当事人对地名管理和审批部门的具体行政行为不服的，", .option, .rule, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定", "申请复议或者提起诉讼"⟩
theorem rule_ca0bdcdcb82c_41 (e : Evidence) :
    review check_ca0bdcdcb82c_41 e = .matched ↔ confirmed check_ca0bdcdcb82c_41 e :=
  matched_iff check_ca0bdcdcb82c_41 e
example : tests check_ca0bdcdcb82c_41 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第十三条（节选）　实行强制检定的工作计量器具目录，按照国家规定执行；
明列依据与办理记录核对
-/
def check_65e3201e740e_13 : Rule :=
  ⟨"实行强制检定的工作计量器具目录，", .record, .rule, "按照国家规定", "执行"⟩
theorem rule_65e3201e740e_13 (e : Evidence) :
    review check_65e3201e740e_13 e = .matched ↔ confirmed check_65e3201e740e_13 e :=
  matched_iff check_65e3201e740e_13 e
example : tests check_65e3201e740e_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
