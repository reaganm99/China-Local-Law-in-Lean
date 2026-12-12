import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第六十二条（节选）　对招用或者变相招用义务教育适龄儿童、少年的用人单位，由县级以上人民政府人力资源和社会保障部门依法予以处罚，并责令用人单位将适龄儿童、少年送回原居住地交其父母或者其他法定监护人；
依法办理主体核对
-/
def check_2df52d3c7884_62 : Rule := ⟨"对招用或者变相招用义务教育适龄儿童、少年的用人单位，", "县级以上人民政府人力资源和社会保障部门", .assigned, "予以处罚，并责令用人单位将适龄儿童、少年送回原居住地交其父母或者其他法定监护人"⟩
theorem rule_2df52d3c7884_62 (e : Evidence) :
    review check_2df52d3c7884_62 e = .confirmed ↔ verified check_2df52d3c7884_62 e :=
  verified_iff check_2df52d3c7884_62 e
example : tests check_2df52d3c7884_62 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第四十五条（节选）　不属于交通运输主管部门查处范围的，由其他有关部门依法予以处罚。
依法办理主体核对
-/
def check_27bf1934bd0d_45 : Rule := ⟨"不属于交通运输主管部门查处范围的，", "其他有关部门", .assigned, "予以处罚"⟩
theorem rule_27bf1934bd0d_45 (e : Evidence) :
    review check_27bf1934bd0d_45 e = .confirmed ↔ verified check_27bf1934bd0d_45 e :=
  verified_iff check_27bf1934bd0d_45 e
example : tests check_27bf1934bd0d_45 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第五十一条（节选）　承包方、土地经营权人违法将承包地用于非农建设的，由县级以上地方人民政府有关主管部门依法予以处罚。
依法办理主体核对
-/
def check_e091b4510f99_51 : Rule := ⟨"承包方、土地经营权人违法将承包地用于非农建设的，", "县级以上地方人民政府有关主管部门", .assigned, "予以处罚"⟩
theorem rule_e091b4510f99_51 (e : Evidence) :
    review check_e091b4510f99_51 e = .confirmed ↔ verified check_e091b4510f99_51 e :=
  verified_iff check_e091b4510f99_51 e
example : tests check_e091b4510f99_51 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第十四条（节选）　设区的市、县（市）人民政府应当依法定期确定、公布当地的基准地价和标定地价，切实加强地价管理。
依法履行事项核对
-/
def check_a99591739121_14 : Rule := ⟨"", "设区的市、县（市）人民政府", .duty, "定期确定、公布当地的基准地价和标定地价，切实加强地价管理"⟩
theorem rule_a99591739121_14 (e : Evidence) :
    review check_a99591739121_14 e = .confirmed ↔ verified check_a99591739121_14 e :=
  verified_iff check_a99591739121_14 e
example : tests check_a99591739121_14 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第四十六条（节选）　侵害妇女合法权益，导致社会公共利益受损的，检察机关可以依法发出检察建议或者提起公益诉讼。
依法许可事项核对
-/
def check_59500a935225_46 : Rule := ⟨"侵害妇女合法权益，导致社会公共利益受损的，", "检察机关", .permission, "发出检察建议或者提起公益诉讼"⟩
theorem rule_59500a935225_46 (e : Evidence) :
    review check_59500a935225_46 e = .confirmed ↔ verified check_59500a935225_46 e :=
  verified_iff check_59500a935225_46 e
example : tests check_59500a935225_46 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第三十九条（节选）　违反野生动物保护法律、法规的行为发生在集贸市场内的，由工商行政管理部门依法查处，野生动物主管部门予以配合；
依法办理主体核对
-/
def check_ef334dbfde52_39 : Rule := ⟨"违反野生动物保护法律、法规的行为发生在集贸市场内的，", "工商行政管理部门", .assigned, "查处，野生动物主管部门予以配合"⟩
theorem rule_ef334dbfde52_39 (e : Evidence) :
    review check_ef334dbfde52_39 e = .confirmed ↔ verified check_ef334dbfde52_39 e :=
  verified_iff check_ef334dbfde52_39 e
example : tests check_ef334dbfde52_39 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第十一条（节选）　因无线电频率使用许可所依据的法律、法规、规章修改或者废止，或者准予行政许可所依据的客观情况发生重大变化的，为了公共利益的需要，省无线电管理机构可以依法变更或者撤回无线电频率使用许可；
依法许可事项核对
-/
def check_7afb6123e475_11 : Rule := ⟨"因无线电频率使用许可所依据的法律、法规、规章修改或者废止，或者准予行政许可所依据的客观情况发生重大变化的，为了公共利益的需要，", "省无线电管理机构", .permission, "变更或者撤回无线电频率使用许可"⟩
theorem rule_7afb6123e475_11 (e : Evidence) :
    review check_7afb6123e475_11 e = .confirmed ↔ verified check_7afb6123e475_11 e :=
  verified_iff check_7afb6123e475_11 e
example : tests check_7afb6123e475_11 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第十一条（节选）　民办学校应当依法设立学校理事会、董事会或者其他形式的决策机构；
依法履行事项核对
-/
def check_f367c1328ca0_11 : Rule := ⟨"", "民办学校", .duty, "设立学校理事会、董事会或者其他形式的决策机构"⟩
theorem rule_f367c1328ca0_11 (e : Evidence) :
    review check_f367c1328ca0_11 e = .confirmed ↔ verified check_f367c1328ca0_11 e :=
  verified_iff check_f367c1328ca0_11 e
example : tests check_f367c1328ca0_11 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
