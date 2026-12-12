import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第二十三条（节选）　农贸市场开办者、场内经营者可以依法成立或者自主加入农贸市场行业组织，加强行业自律，促进行业规范有序发展。
依法许可事项核对
-/
def check_066b49700ce5_23 : Rule := ⟨"", "农贸市场开办者、场内经营者", .permission, "成立或者自主加入农贸市场行业组织，加强行业自律，促进行业规范有序发展"⟩
theorem rule_066b49700ce5_23 (e : Evidence) :
    review check_066b49700ce5_23 e = .confirmed ↔ verified check_066b49700ce5_23 e :=
  verified_iff check_066b49700ce5_23 e
example : tests check_066b49700ce5_23 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第三十五条（节选）　对违反诚信经营、守法经营规定，严重影响本市沿海开放城市、优秀旅游城市形象的不文明行为，有关部门应当依法作出处罚，并予以曝光。
依法履行事项核对
-/
def check_f27d0c44ca15_35 : Rule := ⟨"对违反诚信经营、守法经营规定，严重影响本市沿海开放城市、优秀旅游城市形象的不文明行为，", "有关部门", .duty, "作出处罚，并予以曝光"⟩
theorem rule_f27d0c44ca15_35 (e : Evidence) :
    review check_f27d0c44ca15_35 e = .confirmed ↔ verified check_f27d0c44ca15_35 e :=
  verified_iff check_f27d0c44ca15_35 e
example : tests check_f27d0c44ca15_35 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第三十七条（节选）　对不能确定责任人的污染物，由所在地的县（区）人民政府组织有关部门和单位依法清理。
依法办理主体核对
-/
def check_52b7c05a78a8_37 : Rule := ⟨"对不能确定责任人的污染物，", "所在地的县（区）人民政府组织有关部门和单位", .assigned, "清理"⟩
theorem rule_52b7c05a78a8_37 (e : Evidence) :
    review check_52b7c05a78a8_37 e = .confirmed ↔ verified check_52b7c05a78a8_37 e :=
  verified_iff check_52b7c05a78a8_37 e
example : tests check_52b7c05a78a8_37 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
