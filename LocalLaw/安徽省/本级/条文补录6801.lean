import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第六条（节选）　省人民代表大会专门委员会协助常务委员会开展专题询问工作。
分工和事项分别核对
-/
def check_02df75c25954_6 : Rule :=
  ⟨"省人民代表大会专门委员会", "", .assist, none, "常务委员会开展专题询问工作"⟩
theorem rule_02df75c25954_6 (e : Evidence) :
    review check_02df75c25954_6 e = .matched ↔ confirmed check_02df75c25954_6 e :=
  matched_iff check_02df75c25954_6 e
example : tests check_02df75c25954_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第二十三条（节选）　常务委员会办公厅承担常务委员会组成人员履行职务档案的具体工作。
分工和事项分别核对
-/
def check_31e115af7719_23 : Rule :=
  ⟨"常务委员会办公厅", "", .undertake, none, "常务委员会组成人员履行职务档案的具体工作"⟩
theorem rule_31e115af7719_23 (e : Evidence) :
    review check_31e115af7719_23 e = .matched ↔ confirmed check_31e115af7719_23 e :=
  matched_iff check_31e115af7719_23 e
example : tests check_31e115af7719_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第七条（节选）　县级以上人民政府绿化委员会，统一主管本地区的义务植树和绿化工作，
分工和明示地域核对
-/
def check_79391f39f5c7_7 : Rule :=
  ⟨"县级以上人民政府绿化委员会", "统一", .inCharge, (some "本地区的"), "义务植树和绿化工作"⟩
theorem rule_79391f39f5c7_7 (e : Evidence) :
    review check_79391f39f5c7_7 e = .matched ↔ confirmed check_79391f39f5c7_7 e :=
  matched_iff check_79391f39f5c7_7 e
example : tests check_79391f39f5c7_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第六条（节选）　村（居）民委员会负责村（社区）公共文化设施的有关管理工作，
分工和事项分别核对
-/
def check_295adec6670b_6 : Rule :=
  ⟨"村（居）民委员会", "", .responsible, none, "村（社区）公共文化设施的有关管理工作"⟩
theorem rule_295adec6670b_6 (e : Evidence) :
    review check_295adec6670b_6 e = .matched ↔ confirmed check_295adec6670b_6 e :=
  matched_iff check_295adec6670b_6 e
example : tests check_295adec6670b_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第四条（节选）　县级以上人民政府农业行政主管部门主管本行政区域内种子工作，
分工和明示地域核对
-/
def check_13d312b14424_4 : Rule :=
  ⟨"县级以上人民政府农业行政主管部门", "", .inCharge, (some "本行政区域内"), "种子工作"⟩
theorem rule_13d312b14424_4 (e : Evidence) :
    review check_13d312b14424_4 e = .matched ↔ confirmed check_13d312b14424_4 e :=
  matched_iff check_13d312b14424_4 e
example : tests check_13d312b14424_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第四条（节选）　常务委员会主任会议负责处理常务委员会监督司法工作的重要日常工作。
分工和事项分别核对
-/
def check_2610cae826b7_4 : Rule :=
  ⟨"常务委员会主任会议", "", .responsible, none, "处理常务委员会监督司法工作的重要日常工作"⟩
theorem rule_2610cae826b7_4 (e : Evidence) :
    review check_2610cae826b7_4 e = .matched ↔ confirmed check_2610cae826b7_4 e :=
  matched_iff check_2610cae826b7_4 e
example : tests check_2610cae826b7_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第四条（节选）　常务委员会主任会议负责处理常务委员会行使监督职权的重要日常工作。
分工和事项分别核对
-/
def check_4c700194e7f5_4 : Rule :=
  ⟨"常务委员会主任会议", "", .responsible, none, "处理常务委员会行使监督职权的重要日常工作"⟩
theorem rule_4c700194e7f5_4 (e : Evidence) :
    review check_4c700194e7f5_4 e = .matched ↔ confirmed check_4c700194e7f5_4 e :=
  matched_iff check_4c700194e7f5_4 e
example : tests check_4c700194e7f5_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第五条（节选）　省人民政府主管全省土地权属争议处理工作，
分工和明示地域核对
-/
def check_a790cf29f769_5 : Rule :=
  ⟨"省人民政府", "", .inCharge, (some "全省"), "土地权属争议处理工作"⟩
theorem rule_a790cf29f769_5 (e : Evidence) :
    review check_a790cf29f769_5 e = .matched ↔ confirmed check_a790cf29f769_5 e :=
  matched_iff check_a790cf29f769_5 e
example : tests check_a790cf29f769_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第四条（节选）　县（市）以上人民政府建设监察主管部门主管本行政区域内建设监察工作。
分工和明示地域核对
-/
def check_3ba6a20c9171_4 : Rule :=
  ⟨"县（市）以上人民政府建设监察主管部门", "", .inCharge, (some "本行政区域内"), "建设监察工作"⟩
theorem rule_3ba6a20c9171_4 (e : Evidence) :
    review check_3ba6a20c9171_4 e = .matched ↔ confirmed check_3ba6a20c9171_4 e :=
  matched_iff check_3ba6a20c9171_4 e
example : tests check_3ba6a20c9171_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第十二条（节选）　司法行政部门负责指导人民调解工作，
分工和事项分别核对
-/
def check_45e59abc919f_12 : Rule :=
  ⟨"司法行政部门", "", .responsible, none, "指导人民调解工作"⟩
theorem rule_45e59abc919f_12 (e : Evidence) :
    review check_45e59abc919f_12 e = .matched ↔ confirmed check_45e59abc919f_12 e :=
  matched_iff check_45e59abc919f_12 e
example : tests check_45e59abc919f_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第七条（节选）　县级以上人民政府教育行政部门主管本行政区域内学前教育工作，
分工和明示地域核对
-/
def check_4a2203e96636_7 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "", .inCharge, (some "本行政区域内"), "学前教育工作"⟩
theorem rule_4a2203e96636_7 (e : Evidence) :
    review check_4a2203e96636_7 e = .matched ↔ confirmed check_4a2203e96636_7 e :=
  matched_iff check_4a2203e96636_7 e
example : tests check_4a2203e96636_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第五条（节选）　各级国家农业技术推广机构，负责本辖区内的农业技术推广体系建设和农业技术推广具体工作。
分工和明示地域核对
-/
def check_071f394fdd6b_5 : Rule :=
  ⟨"各级国家农业技术推广机构", "", .responsible, (some "本辖区内的"), "农业技术推广体系建设和农业技术推广具体工作"⟩
theorem rule_071f394fdd6b_5 (e : Evidence) :
    review check_071f394fdd6b_5 e = .matched ↔ confirmed check_071f394fdd6b_5 e :=
  matched_iff check_071f394fdd6b_5 e
example : tests check_071f394fdd6b_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第四条（节选）　省档案主管部门负责全省档案事业的统筹规划和组织协调，
分工和明示地域核对
-/
def check_2e0a6486a30a_4 : Rule :=
  ⟨"省档案主管部门", "", .responsible, (some "全省"), "档案事业的统筹规划和组织协调"⟩
theorem rule_2e0a6486a30a_4 (e : Evidence) :
    review check_2e0a6486a30a_4 e = .matched ↔ confirmed check_2e0a6486a30a_4 e :=
  matched_iff check_2e0a6486a30a_4 e
example : tests check_2e0a6486a30a_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第二条（节选）　县级以上人民政府林业行政主管部门主管本行政区域内的林业工作。
分工和明示地域核对
-/
def check_772ad1cc7705_2 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门", "", .inCharge, (some "本行政区域内的"), "林业工作"⟩
theorem rule_772ad1cc7705_2 (e : Evidence) :
    review check_772ad1cc7705_2 e = .matched ↔ confirmed check_772ad1cc7705_2 e :=
  matched_iff check_772ad1cc7705_2 e
example : tests check_772ad1cc7705_2 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第十二条（节选）　省烟草专卖行政主管部门负责国内名优卷烟、雪茄烟调剂，
分工和事项分别核对
-/
def check_88171c16cdfe_12 : Rule :=
  ⟨"省烟草专卖行政主管部门", "", .responsible, none, "国内名优卷烟、雪茄烟调剂"⟩
theorem rule_88171c16cdfe_12 (e : Evidence) :
    review check_88171c16cdfe_12 e = .matched ↔ confirmed check_88171c16cdfe_12 e :=
  matched_iff check_88171c16cdfe_12 e
example : tests check_88171c16cdfe_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第三十一条（节选）　县级以上人民政府防汛指挥机构负责向社会发布汛情公告，
分工和事项分别核对
-/
def check_e15fc4cfeab0_31 : Rule :=
  ⟨"县级以上人民政府防汛指挥机构", "", .responsible, none, "向社会发布汛情公告"⟩
theorem rule_e15fc4cfeab0_31 (e : Evidence) :
    review check_e15fc4cfeab0_31 e = .matched ↔ confirmed check_e15fc4cfeab0_31 e :=
  matched_iff check_e15fc4cfeab0_31 e
example : tests check_e15fc4cfeab0_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第八条（节选）　县级以上人民政府财政部门依法负责本级机关资产的综合管理。
分工和事项分别核对
-/
def check_2aa9dca3357f_8 : Rule :=
  ⟨"县级以上人民政府财政部门", "依法", .responsible, none, "本级机关资产的综合管理"⟩
theorem rule_2aa9dca3357f_8 (e : Evidence) :
    review check_2aa9dca3357f_8 e = .matched ↔ confirmed check_2aa9dca3357f_8 e :=
  matched_iff check_2aa9dca3357f_8 e
example : tests check_2aa9dca3357f_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第三条（节选）　省气象主管机构负责全省的气象管理工作，
分工和明示地域核对
-/
def check_76b96af48ee4_3 : Rule :=
  ⟨"省气象主管机构", "", .responsible, (some "全省的"), "气象管理工作"⟩
theorem rule_76b96af48ee4_3 (e : Evidence) :
    review check_76b96af48ee4_3 e = .matched ↔ confirmed check_76b96af48ee4_3 e :=
  matched_iff check_76b96af48ee4_3 e
example : tests check_76b96af48ee4_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第六条（节选）　县级以上人民政府有关主管部门协助同级地质矿产主管部门实施本办法。
分工和事项分别核对
-/
def check_a5e857bb1b65_6 : Rule :=
  ⟨"县级以上人民政府有关主管部门", "", .assist, none, "同级地质矿产主管部门实施本办法"⟩
theorem rule_a5e857bb1b65_6 (e : Evidence) :
    review check_a5e857bb1b65_6 e = .matched ↔ confirmed check_a5e857bb1b65_6 e :=
  matched_iff check_a5e857bb1b65_6 e
example : tests check_a5e857bb1b65_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第八条（节选）　省级人民政府地质矿产主管部门依法负责全省矿产资源勘查登记管理工作。
分工和明示地域核对
-/
def check_a5e857bb1b65_8 : Rule :=
  ⟨"省级人民政府地质矿产主管部门", "依法", .responsible, (some "全省"), "矿产资源勘查登记管理工作"⟩
theorem rule_a5e857bb1b65_8 (e : Evidence) :
    review check_a5e857bb1b65_8 e = .matched ↔ confirmed check_a5e857bb1b65_8 e :=
  matched_iff check_a5e857bb1b65_8 e
example : tests check_a5e857bb1b65_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第四条（节选）　卫生行政部门主管本行政区域内的血防工作，
分工和明示地域核对
-/
def check_8719fa7cbd7e_4 : Rule :=
  ⟨"卫生行政部门", "", .inCharge, (some "本行政区域内的"), "血防工作"⟩
theorem rule_8719fa7cbd7e_4 (e : Evidence) :
    review check_8719fa7cbd7e_4 e = .matched ↔ confirmed check_8719fa7cbd7e_4 e :=
  matched_iff check_8719fa7cbd7e_4 e
example : tests check_8719fa7cbd7e_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第三条（节选）　县级以上人民政府地震工作主管部门主管本行政区域的防震减灾工作。
分工和明示地域核对
-/
def check_ef08af2fbc0a_3 : Rule :=
  ⟨"县级以上人民政府地震工作主管部门", "", .inCharge, (some "本行政区域的"), "防震减灾工作"⟩
theorem rule_ef08af2fbc0a_3 (e : Evidence) :
    review check_ef08af2fbc0a_3 e = .matched ↔ confirmed check_ef08af2fbc0a_3 e :=
  matched_iff check_ef08af2fbc0a_3 e
example : tests check_ef08af2fbc0a_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第五十五条（节选）　县级以上人民政府组织本级食品安全监督管理、农业行政等部门制定本行政区域的食品安全年度监督管理计划，
分工和事项分别核对
-/
def check_fc44524b33ec_55 : Rule :=
  ⟨"县级以上人民政府", "", .organize, none, "本级食品安全监督管理、农业行政等部门制定本行政区域的食品安全年度监督管理计划"⟩
theorem rule_fc44524b33ec_55 (e : Evidence) :
    review check_fc44524b33ec_55 e = .matched ↔ confirmed check_fc44524b33ec_55 e :=
  matched_iff check_fc44524b33ec_55 e
example : tests check_fc44524b33ec_55 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
