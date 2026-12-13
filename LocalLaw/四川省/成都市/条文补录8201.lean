import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第三十三条（节选）　对市人大常委会任命的国家机关工作人员予以撤职、开除的，应当先依法撤销或者免去其职务，
条件与行为同案核对
-/
def check_fd803b1c39d5_33 : Rule :=
  ⟨"对市人大常委会任命的国家机关工作人员予以撤职、开除", .condition, .duty, "先依法撤销或者免去其职务"⟩
theorem rule_fd803b1c39d5_33 (e : Evidence) :
    review check_fd803b1c39d5_33 e = present check_fd803b1c39d5_33.mode ↔ matched check_fd803b1c39d5_33 e :=
  present_iff check_fd803b1c39d5_33 e
example : tests check_fd803b1c39d5_33 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第三十七条（节选）　建设单位或者个人在城市、镇（乡）规划区内已经取得国有土地使用权，需要进行工程重建、改建、扩建等建设活动的，应当持建设项目批准、核准、备案文件、用地位置界限图、国有建设用地使用权证书或不动产权证书等有关文件，
条件与行为同案核对
-/
def check_e8fa2328d344_37 : Rule :=
  ⟨"建设单位或者个人在城市、镇（乡）规划区内已经取得国有土地使用权，需要进行工程重建、改建、扩建等建设活动", .condition, .duty, "持建设项目批准、核准、备案文件、用地位置界限图、国有建设用地使用权证书或不动产权证书等有关文件"⟩
theorem rule_e8fa2328d344_37 (e : Evidence) :
    review check_e8fa2328d344_37 e = present check_e8fa2328d344_37.mode ↔ matched check_e8fa2328d344_37 e :=
  present_iff check_e8fa2328d344_37 e
example : tests check_e8fa2328d344_37 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第十六条（节选）　用人单位在录用职工时，应当实行男女平等，
参照事件与行动次序核对
-/
def check_02a158a1f9fd_16 : Rule :=
  ⟨"用人单位在录用职工", .during, .duty, "实行男女平等"⟩
theorem rule_02a158a1f9fd_16 (e : Evidence) :
    review check_02a158a1f9fd_16 e = present check_02a158a1f9fd_16.mode ↔ matched check_02a158a1f9fd_16 e :=
  present_iff check_02a158a1f9fd_16 e
example : tests check_02a158a1f9fd_16 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
