import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第二十八条（节选）　发现文物的，依照国家、省的文物保护法律法规规定处理。
明列依据与办理记录核对
-/
def check_d94837381a7b_28 : Rule :=
  ⟨"发现文物的，", .record, .rule, "依照国家、省的文物保护法律法规规定", "处理"⟩
theorem rule_d94837381a7b_28 (e : Evidence) :
    review check_d94837381a7b_28 e = .matched ↔ confirmed check_d94837381a7b_28 e :=
  matched_iff check_d94837381a7b_28 e
example : tests check_d94837381a7b_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《绍兴市“枫桥经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
原文节选
第十四条（节选）　市、县（市、区）基层网格工作主管部门按照国家和省有关规定，制定基层网格划分设置、人员配置、职能职责、教育培训、考核管理等办法，
明列依据与办理记录核对
-/
def check_c7873ffdece3_14 : Rule :=
  ⟨"市、县（市、区）基层网格工作主管部门", .record, .rule, "按照国家和省有关规定", "制定基层网格划分设置、人员配置、职能职责、教育培训、考核管理等办法"⟩
theorem rule_c7873ffdece3_14 (e : Evidence) :
    review check_c7873ffdece3_14 e = .matched ↔ confirmed check_c7873ffdece3_14 e :=
  matched_iff check_c7873ffdece3_14 e
example : tests check_c7873ffdece3_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
