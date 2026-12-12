import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第五十五条（节选）　景区或者其他旅游经营者违反第三十五条第二款、第三款规定，超越或者冒用服务等级标志和称谓进行宣传的，由市场监督管理部门依法予以处罚。
依法办理主体核对
-/
def check_7d91180beef9_55 : Rule := ⟨"景区或者其他旅游经营者违反第三十五条第二款、第三款规定，超越或者冒用服务等级标志和称谓进行宣传的，", "市场监督管理部门", .assigned, "予以处罚"⟩
theorem rule_7d91180beef9_55 (e : Evidence) :
    review check_7d91180beef9_55 e = .confirmed ↔ verified check_7d91180beef9_55 e :=
  verified_iff check_7d91180beef9_55 e
example : tests check_7d91180beef9_55 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第十九条（节选）　河道清淤和加固堤防取土以及按照防洪规划进行河道治理需占用土地的，由县级以上人民政府依法调剂解决。
依法办理主体核对
-/
def check_1e9999bb8be1_19 : Rule := ⟨"河道清淤和加固堤防取土以及按照防洪规划进行河道治理需占用土地的，", "县级以上人民政府", .assigned, "调剂解决"⟩
theorem rule_1e9999bb8be1_19 (e : Evidence) :
    review check_1e9999bb8be1_19 e = .confirmed ↔ verified check_1e9999bb8be1_19 e :=
  verified_iff check_1e9999bb8be1_19 e
example : tests check_1e9999bb8be1_19 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
