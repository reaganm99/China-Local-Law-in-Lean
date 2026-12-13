import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第十一条（节选）　市、县（市）区生态环境主管部门会同有关部门按照规定设置本行政区域声环境质量监测站（点），
明列依据与办理记录核对
-/
def check_c18dfeedc321_11 : Rule :=
  ⟨"市、县（市）区生态环境主管部门会同有关部门", .record, .rule, "按照规定", "设置本行政区域声环境质量监测站（点）"⟩
theorem rule_c18dfeedc321_11 (e : Evidence) :
    review check_c18dfeedc321_11 e = .matched ↔ confirmed check_c18dfeedc321_11 e :=
  matched_iff check_c18dfeedc321_11 e
example : tests check_c18dfeedc321_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第十条（节选）　确需调整用水计划的，按照规定予以办理。
明列依据与办理记录核对
-/
def check_218386b4a27e_10 : Rule :=
  ⟨"确需调整用水计划的，", .record, .rule, "按照规定", "予以办理"⟩
theorem rule_218386b4a27e_10 (e : Evidence) :
    review check_218386b4a27e_10 e = .matched ↔ confirmed check_218386b4a27e_10 e :=
  matched_iff check_218386b4a27e_10 e
example : tests check_218386b4a27e_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第二十一条（节选）　建设单位在工程建设中，应当根据文物发掘需要，调整工程部署或者允许施工单位顺延工期。
实际情况和需要核对
-/
def check_c88ce677dfa7_21 : Rule :=
  ⟨"建设单位在工程建设中，", .duty, .need, "根据文物发掘需要", "调整工程部署或者允许施工单位顺延工期"⟩
theorem rule_c88ce677dfa7_21 (e : Evidence) :
    review check_c88ce677dfa7_21 e = .matched ↔ confirmed check_c88ce677dfa7_21 e :=
  matched_iff check_c88ce677dfa7_21 e
example : tests check_c88ce677dfa7_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第三十三条（节选）　考核评价结果的应用，按照国家、省和市有关规定执行。
明列依据与办理记录核对
-/
def check_537a7c9d3a5a_33 : Rule :=
  ⟨"考核评价结果的应用，", .record, .rule, "按照国家、省和市有关规定", "执行"⟩
theorem rule_537a7c9d3a5a_33 (e : Evidence) :
    review check_537a7c9d3a5a_33 e = .matched ↔ confirmed check_537a7c9d3a5a_33 e :=
  matched_iff check_537a7c9d3a5a_33 e
example : tests check_537a7c9d3a5a_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第八条（节选）　环城公园规划按照法定程序编制、修订。
明列依据与办理记录核对
-/
def check_f0ff3d26269a_8 : Rule :=
  ⟨"环城公园规划", .record, .process, "按照法定程序", "编制、修订"⟩
theorem rule_f0ff3d26269a_8 (e : Evidence) :
    review check_f0ff3d26269a_8 e = .matched ↔ confirmed check_f0ff3d26269a_8 e :=
  matched_iff check_f0ff3d26269a_8 e
example : tests check_f0ff3d26269a_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
