import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第四条（节选）　结合当地实际，在村规民约或者居民公约中规定村民、居民保护南流江流域水环境的义务。
实际情况和需要核对
-/
def check_1a77aa2fed82_4 : Rule :=
  ⟨"", .record, .circumstance, "结合当地实际", "在村规民约或者居民公约中规定村民、居民保护南流江流域水环境的义务"⟩
theorem rule_1a77aa2fed82_4 (e : Evidence) :
    review check_1a77aa2fed82_4 e = .matched ↔ confirmed check_1a77aa2fed82_4 e :=
  matched_iff check_1a77aa2fed82_4 e
example : tests check_1a77aa2fed82_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第四十三条（节选）　市、县（市、区）人民政府根据群众生活需要，对所辖范围内的早市、夜市摊点设置作出统筹规划。
实际情况和需要核对
-/
def check_cd9587d1fa35_43 : Rule :=
  ⟨"市、县（市、区）人民政府", .record, .need, "根据群众生活需要", "对所辖范围内的早市、夜市摊点设置作出统筹规划"⟩
theorem rule_cd9587d1fa35_43 (e : Evidence) :
    review check_cd9587d1fa35_43 e = .matched ↔ confirmed check_cd9587d1fa35_43 e :=
  matched_iff check_cd9587d1fa35_43 e
example : tests check_cd9587d1fa35_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第二十七条（节选）　绩效考评结果按照规定进行通报，
明列依据与办理记录核对
-/
def check_9e157b928472_27 : Rule :=
  ⟨"绩效考评结果", .record, .rule, "按照规定", "进行通报"⟩
theorem rule_9e157b928472_27 (e : Evidence) :
    review check_9e157b928472_27 e = .matched ↔ confirmed check_9e157b928472_27 e :=
  matched_iff check_9e157b928472_27 e
example : tests check_9e157b928472_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
