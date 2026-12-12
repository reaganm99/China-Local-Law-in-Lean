import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第十四条（节选）　市、县（市）区人民政府投资建设的地下综合管廊，由政府依法确定运营管理单位。
依法办理主体核对
-/
def check_b6de4ce093af_14 : Rule := ⟨"市、县（市）区人民政府投资建设的地下综合管廊，", "政府", .assigned, "确定运营管理单位"⟩
theorem rule_b6de4ce093af_14 (e : Evidence) :
    review check_b6de4ce093af_14 e = .confirmed ↔ verified check_b6de4ce093af_14 e :=
  verified_iff check_b6de4ce093af_14 e
example : tests check_b6de4ce093af_14 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第十九条（节选）　违反本规定第十一条，侵占学校规划用地的，由规划部门依法予以处罚。
依法办理主体核对
-/
def check_86919fe9a9e0_19 : Rule := ⟨"违反本规定第十一条，侵占学校规划用地的，", "规划部门", .assigned, "予以处罚"⟩
theorem rule_86919fe9a9e0_19 (e : Evidence) :
    review check_86919fe9a9e0_19 e = .confirmed ↔ verified check_86919fe9a9e0_19 e :=
  verified_iff check_86919fe9a9e0_19 e
example : tests check_86919fe9a9e0_19 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第三十一条（节选）　根据户外广告专业规划、利用市政设施设置广告的，由市建设行政主管部门依法统一建造广告设施，并采取招标、拍卖或者其他公开竞争方式出让广告设施的使用权。
依法办理主体核对
-/
def check_bf2c6b460b4e_31 : Rule := ⟨"根据户外广告专业规划、利用市政设施设置广告的，", "市建设行政主管部门", .assigned, "统一建造广告设施，并采取招标、拍卖或者其他公开竞争方式出让广告设施的使用权"⟩
theorem rule_bf2c6b460b4e_31 (e : Evidence) :
    review check_bf2c6b460b4e_31 e = .confirmed ↔ verified check_bf2c6b460b4e_31 e :=
  verified_iff check_bf2c6b460b4e_31 e
example : tests check_bf2c6b460b4e_31 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
