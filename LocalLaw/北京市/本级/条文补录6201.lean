import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第五十五条（节选）　常务委员会发布的公告，通过的决议、决定，听取的报告及审议意见、有关机关对审议意见研究处理情况或者执行决议情况的报告，通过的任职、免职或者撤职名单，应当及时在常务委员会公报、常务委员会网站、主要市属媒体上刊载。
履行时间限定核对
-/
def check_69b9fa6a7fff_55 : Rule :=
  ⟨"常务委员会发布的公告，通过的决议、决定，听取的报告及审议意见、有关机关对审议意见研究处理情况或者执行决议情况的报告，通过的任职、免职或者撤职名单，应当", "在常务委员会公报、常务委员会网站、主要市属媒体上刊载", .timely, none⟩
theorem rule_69b9fa6a7fff_55 (e : Evidence) :
    review check_69b9fa6a7fff_55 e = .met ↔ fulfilled check_69b9fa6a7fff_55 e :=
  met_iff check_69b9fa6a7fff_55 e
example : tests check_69b9fa6a7fff_55 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第十九条（节选）　常务委员会组成人员对专项工作报告的审议意见，有关专门委员会或者常务委员会有关工作机构应当及时整理，
履行时间限定核对
-/
def check_40a96db71e92_19 : Rule :=
  ⟨"常务委员会组成人员对专项工作报告的审议意见，有关专门委员会或者常务委员会有关工作机构应当", "整理", .timely, none⟩
theorem rule_40a96db71e92_19 (e : Evidence) :
    review check_40a96db71e92_19 e = .met ↔ fulfilled check_40a96db71e92_19 e :=
  met_iff check_40a96db71e92_19 e
example : tests check_40a96db71e92_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第四十二条（节选）　常务委员会组成人员对执法检查报告的审议意见，有关专门委员会或者常务委员会有关工作机构应当及时整理，
履行时间限定核对
-/
def check_40a96db71e92_42 : Rule :=
  ⟨"常务委员会组成人员对执法检查报告的审议意见，有关专门委员会或者常务委员会有关工作机构应当", "整理", .timely, none⟩
theorem rule_40a96db71e92_42 (e : Evidence) :
    review check_40a96db71e92_42 e = .met ↔ fulfilled check_40a96db71e92_42 e :=
  met_iff check_40a96db71e92_42 e
example : tests check_40a96db71e92_42 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9
原文节选
第二条（节选）　本市各级人民代表大会选举或者通过，市和区的人民代表大会常务委员会（以下简称人大常委会）任命或者决定任命的国家工作人员，以及本市各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_8019fab44716_2 : Rule :=
  ⟨"本市各级人民代表大会选举或者通过，市和区的人民代表大会常务委员会（以下简称人大常委会）任命或者决定任命的国家工作人员，以及本市各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_8019fab44716_2 (e : Evidence) :
    review check_8019fab44716_2 e = .met ↔ fulfilled check_8019fab44716_2 e :=
  met_iff check_8019fab44716_2 e
example : tests check_8019fab44716_2 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第三十四条（节选）　收支账目应当及时公布，
履行时间限定核对
-/
def check_d951e40849cc_34 : Rule :=
  ⟨"收支账目应当", "公布", .timely, none⟩
theorem rule_d951e40849cc_34 (e : Evidence) :
    review check_d951e40849cc_34 e = .met ↔ fulfilled check_d951e40849cc_34 e :=
  met_iff check_d951e40849cc_34 e
example : tests check_d951e40849cc_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第二十五条（节选）　民办学校侵犯受教育者的合法权益，受教育者及其亲属有权向教育、劳动和社会保障行政部门和其他有关部门申诉，有关部门应当及时予以处理。
履行时间限定核对
-/
def check_637859406bb9_25 : Rule :=
  ⟨"民办学校侵犯受教育者的合法权益，受教育者及其亲属有权向教育、劳动和社会保障行政部门和其他有关部门申诉，有关部门应当", "予以处理", .timely, none⟩
theorem rule_637859406bb9_25 (e : Evidence) :
    review check_637859406bb9_25 e = .met ↔ fulfilled check_637859406bb9_25 e :=
  met_iff check_637859406bb9_25 e
example : tests check_637859406bb9_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第四十条（节选）　市和区、县人民政府及其有关部门，应当及时分析突发事件隐患和预警信息，
履行时间限定核对
-/
def check_c747a087ce4a_40 : Rule :=
  ⟨"市和区、县人民政府及其有关部门，应当", "分析突发事件隐患和预警信息", .timely, none⟩
theorem rule_c747a087ce4a_40 (e : Evidence) :
    review check_c747a087ce4a_40 e = .met ↔ fulfilled check_c747a087ce4a_40 e :=
  met_iff check_c747a087ce4a_40 e
example : tests check_c747a087ce4a_40 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第六十条（节选）　公共机构应当优先采购列入政府采购名录中的产品、设备。
履行方式限定核对
-/
def check_5f0023bddd78_60 : Rule :=
  ⟨"公共机构应当", "采购列入政府采购名录中的产品、设备", .priority, none⟩
theorem rule_5f0023bddd78_60 (e : Evidence) :
    review check_5f0023bddd78_60 e = .met ↔ fulfilled check_5f0023bddd78_60 e :=
  met_iff check_5f0023bddd78_60 e
example : tests check_5f0023bddd78_60 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第七条（节选）　少数民族公民对侵害自己合法权益的行为有权向有关国家机关提出申诉或者控告，有关国家机关必须及时依法处理。
履行时间限定核对
-/
def check_3a418b23f3a3_7 : Rule :=
  ⟨"少数民族公民对侵害自己合法权益的行为有权向有关国家机关提出申诉或者控告，有关国家机关必须", "依法处理", .timely, none⟩
theorem rule_3a418b23f3a3_7 (e : Evidence) :
    review check_3a418b23f3a3_7 e = .met ↔ fulfilled check_3a418b23f3a3_7 e :=
  met_iff check_3a418b23f3a3_7 e
example : tests check_3a418b23f3a3_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第十三条（节选）　公共就业服务机构应当优先为提供岗位空缺信息的用人单位提供服务，
履行方式限定核对
-/
def check_41920b4784ac_13 : Rule :=
  ⟨"公共就业服务机构应当", "为提供岗位空缺信息的用人单位提供服务", .priority, none⟩
theorem rule_41920b4784ac_13 (e : Evidence) :
    review check_41920b4784ac_13 e = .met ↔ fulfilled check_41920b4784ac_13 e :=
  met_iff check_41920b4784ac_13 e
example : tests check_41920b4784ac_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第三十八条（节选）　政府性资金参与投资建设的建筑工程应当优先采购和使用绿色建材，
履行方式限定核对
-/
def check_869b4067cc8c_38 : Rule :=
  ⟨"政府性资金参与投资建设的建筑工程应当", "采购和使用绿色建材", .priority, none⟩
theorem rule_869b4067cc8c_38 (e : Evidence) :
    review check_869b4067cc8c_38 e = .met ↔ fulfilled check_869b4067cc8c_38 e :=
  met_iff check_869b4067cc8c_38 e
example : tests check_869b4067cc8c_38 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第三十八条（节选）　应征公民经征兵体检、政审合格后，因名额限制未被征集入伍的，一年内各单位在招录国家公务员、招生等时，同等条件下应当优先招用、录取。
履行方式限定核对
-/
def check_c8e0383d6045_38 : Rule :=
  ⟨"应征公民经征兵体检、政审合格后，因名额限制未被征集入伍的，一年内各单位在招录国家公务员、招生等时，同等条件下应当", "招用、录取", .priority, none⟩
theorem rule_c8e0383d6045_38 (e : Evidence) :
    review check_c8e0383d6045_38 e = .met ↔ fulfilled check_c8e0383d6045_38 e :=
  met_iff check_c8e0383d6045_38 e
example : tests check_c8e0383d6045_38 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第八十三条（节选）　对检查发现的影响公共安全的火灾隐患应当定期公布，
履行时间限定核对
-/
def check_e9ae54ac125c_83 : Rule :=
  ⟨"对检查发现的影响公共安全的火灾隐患应当", "公布", .periodic, none⟩
theorem rule_e9ae54ac125c_83 (e : Evidence) :
    review check_e9ae54ac125c_83 e = .met ↔ fulfilled check_e9ae54ac125c_83 e :=
  met_iff check_e9ae54ac125c_83 e
example : tests check_e9ae54ac125c_83 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第五十五条（节选）　水务执法人员履行节水监督检查职责，应当主动出示行政执法证件。
履行方式限定核对
-/
def check_a06122e15e49_55 : Rule :=
  ⟨"水务执法人员履行节水监督检查职责，应当", "出示行政执法证件", .proactive, none⟩
theorem rule_a06122e15e49_55 (e : Evidence) :
    review check_a06122e15e49_55 e = .met ↔ fulfilled check_a06122e15e49_55 e :=
  met_iff check_a06122e15e49_55 e
example : tests check_a06122e15e49_55 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
