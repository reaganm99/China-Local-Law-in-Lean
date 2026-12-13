import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第十三条（节选）　城市总体规划、县城总体规划确定的规划建设用地范围外的街道，按照镇标准编制规划。
明列依据与办理记录核对
-/
def check_d85671a16a8c_13 : Rule :=
  ⟨"城市总体规划、县城总体规划确定的规划建设用地范围外的街道，", .record, .standard, "按照镇标准", "编制规划"⟩
theorem rule_d85671a16a8c_13 (e : Evidence) :
    review check_d85671a16a8c_13 e = .matched ↔ confirmed check_d85671a16a8c_13 e :=
  matched_iff check_d85671a16a8c_13 e
example : tests check_d85671a16a8c_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第九条（节选）　对在文明乡村工作中做出显著成绩的单位和个人，按照有关规定给予表扬和奖励。
明列依据与办理记录核对
-/
def check_5697bfb4a235_9 : Rule :=
  ⟨"对在文明乡村工作中做出显著成绩的单位和个人，", .record, .rule, "按照有关规定", "给予表扬和奖励"⟩
theorem rule_5697bfb4a235_9 (e : Evidence) :
    review check_5697bfb4a235_9 e = .matched ↔ confirmed check_5697bfb4a235_9 e :=
  matched_iff check_5697bfb4a235_9 e
example : tests check_5697bfb4a235_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第十条（节选）　蒙山风景名胜区规划的编制和审批，依照《风景名胜区条例》和《山东省风景名胜区条例》的规定办理。
明列依据与办理记录核对
-/
def check_211ac0401dbe_10 : Rule :=
  ⟨"蒙山风景名胜区规划的编制和审批，", .record, .rule, "依照《风景名胜区条例》和《山东省风景名胜区条例》的规定", "办理"⟩
theorem rule_211ac0401dbe_10 (e : Evidence) :
    review check_211ac0401dbe_10 e = .matched ↔ confirmed check_211ac0401dbe_10 e :=
  matched_iff check_211ac0401dbe_10 e
example : tests check_211ac0401dbe_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
