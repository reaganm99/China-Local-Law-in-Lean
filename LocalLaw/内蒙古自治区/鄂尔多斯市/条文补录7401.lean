import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第十五条（节选）　对已有的污染文物保护单位及其环境的设施，依照生态环境有关法律法规的规定处理。
明列依据与办理记录核对
-/
def check_d45f46b5e009_15 : Rule :=
  ⟨"对已有的污染文物保护单位及其环境的设施，", .record, .rule, "依照生态环境有关法律法规的规定", "处理"⟩
theorem rule_d45f46b5e009_15 (e : Evidence) :
    review check_d45f46b5e009_15 e = .matched ↔ confirmed check_d45f46b5e009_15 e :=
  matched_iff check_d45f46b5e009_15 e
example : tests check_d45f46b5e009_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第十六条（节选）　列入立法规划、立法计划的地方性法规，一般由市人民政府、市人民代表大会专门委员会、常务委员会工作机构按照各自职责组织起草。
明列依据与办理记录核对
-/
def check_9a8ce6c14dde_16 : Rule :=
  ⟨"列入立法规划、立法计划的地方性法规，一般由市人民政府、市人民代表大会专门委员会、常务委员会工作机构", .record, .division, "按照各自职责", "组织起草"⟩
theorem rule_9a8ce6c14dde_16 (e : Evidence) :
    review check_9a8ce6c14dde_16 e = .matched ↔ confirmed check_9a8ce6c14dde_16 e :=
  matched_iff check_9a8ce6c14dde_16 e
example : tests check_9a8ce6c14dde_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第十三条（节选）　市、旗区人民政府城市园林绿化主管部门按照城市绿地系统规划，编制城市园林绿地建设年度计划，
明列依据与办理记录核对
-/
def check_0e45be31b32d_13 : Rule :=
  ⟨"市、旗区人民政府城市园林绿化主管部门", .record, .plan, "按照城市绿地系统规划", "编制城市园林绿地建设年度计划"⟩
theorem rule_0e45be31b32d_13 (e : Evidence) :
    review check_0e45be31b32d_13 e = .matched ↔ confirmed check_0e45be31b32d_13 e :=
  matched_iff check_0e45be31b32d_13 e
example : tests check_0e45be31b32d_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第九条（节选）　市、旗区人民政府应当根据实际情况，在本级财政预算中安排专项资金，
实际情况和需要核对
-/
def check_031a5ec38e46_9 : Rule :=
  ⟨"市、旗区人民政府", .duty, .circumstance, "根据实际情况", "在本级财政预算中安排专项资金"⟩
theorem rule_031a5ec38e46_9 (e : Evidence) :
    review check_031a5ec38e46_9 e = .matched ↔ confirmed check_031a5ec38e46_9 e :=
  matched_iff check_031a5ec38e46_9 e
example : tests check_031a5ec38e46_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
