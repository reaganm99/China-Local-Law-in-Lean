import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第二十七条（节选）　（二）城区内占用革命旧址或者建设在保护范围内革命旧址周边的机关、企事业单位以及银行、学校等公共服务机构，由县（市、区）人民政府依法组织限期搬迁；
依法办理主体核对
-/
def check_424ec1f04578_27 : Rule := ⟨"（二）城区内占用革命旧址或者建设在保护范围内革命旧址周边的机关、企事业单位以及银行、学校等公共服务机构，", "县（市、区）人民政府", .assigned, "组织限期搬迁"⟩
theorem rule_424ec1f04578_27 (e : Evidence) :
    review check_424ec1f04578_27 e = .confirmed ↔ verified check_424ec1f04578_27 e :=
  verified_iff check_424ec1f04578_27 e
example : tests check_424ec1f04578_27 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
