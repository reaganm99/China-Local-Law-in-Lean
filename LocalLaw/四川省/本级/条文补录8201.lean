import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第六十六条（节选）　当场不能直接答复的，应当说明原因，
条件与行为同案核对
-/
def check_c8f68368cb0a_66 : Rule :=
  ⟨"当场不能直接答复", .condition, .duty, "说明原因"⟩
theorem rule_c8f68368cb0a_66 (e : Evidence) :
    review check_c8f68368cb0a_66 e = present check_c8f68368cb0a_66.mode ↔ matched check_c8f68368cb0a_66 e :=
  present_iff check_c8f68368cb0a_66 e
example : tests check_c8f68368cb0a_66 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第七十五条（节选）　提出质询案的常务委员会组成人员的过半数对质询答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_c8f68368cb0a_75 : Rule :=
  ⟨"提出质询案的常务委员会组成人员的过半数对质询答复不满意", .condition, .option, "提出要求"⟩
theorem rule_c8f68368cb0a_75 (e : Evidence) :
    review check_c8f68368cb0a_75 e = present check_c8f68368cb0a_75.mode ↔ matched check_c8f68368cb0a_75 e :=
  present_iff check_c8f68368cb0a_75 e
example : tests check_c8f68368cb0a_75 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第三十五条（节选）　村民对村民委员会的处理结果不服的，可以向村务监督机构或者乡、民族乡、镇的人民政府提出意见，
条件与行为同案核对
-/
def check_e485c6895669_35 : Rule :=
  ⟨"村民对村民委员会的处理结果不服", .condition, .option, "向村务监督机构或者乡、民族乡、镇的人民政府提出意见"⟩
theorem rule_e485c6895669_35 (e : Evidence) :
    review check_e485c6895669_35 e = present check_e485c6895669_35.mode ↔ matched check_e485c6895669_35 e :=
  present_iff check_e485c6895669_35 e
example : tests check_e485c6895669_35 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第三十二条（节选）　对省人民代表大会常务委员会任命的国家机关工作人员予以撤职、开除的，应当先依法撤销或者免去其职务，
条件与行为同案核对
-/
def check_18882679a19f_32 : Rule :=
  ⟨"对省人民代表大会常务委员会任命的国家机关工作人员予以撤职、开除", .condition, .duty, "先依法撤销或者免去其职务"⟩
theorem rule_18882679a19f_32 (e : Evidence) :
    review check_18882679a19f_32 e = present check_18882679a19f_32.mode ↔ matched check_18882679a19f_32 e :=
  present_iff check_18882679a19f_32 e
example : tests check_18882679a19f_32 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第六十条（节选）　提质询案的代表或者代表团对答复质询不满意的，可以提出要求，
条件与行为同案核对
-/
def check_9e9f764b8b56_60 : Rule :=
  ⟨"提质询案的代表或者代表团对答复质询不满意", .condition, .option, "提出要求"⟩
theorem rule_9e9f764b8b56_60 (e : Evidence) :
    review check_9e9f764b8b56_60 e = present check_9e9f764b8b56_60.mode ↔ matched check_9e9f764b8b56_60 e :=
  present_iff check_9e9f764b8b56_60 e
example : tests check_9e9f764b8b56_60 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第三十二条（节选）　审计机关依法实施审计时，应当合理有效利用内部审计力量和成果，
参照事件与行动次序核对
-/
def check_d6cd9254226c_32 : Rule :=
  ⟨"审计机关依法实施审计", .during, .duty, "合理有效利用内部审计力量和成果"⟩
theorem rule_d6cd9254226c_32 (e : Evidence) :
    review check_d6cd9254226c_32 e = present check_d6cd9254226c_32.mode ↔ matched check_d6cd9254226c_32 e :=
  present_iff check_d6cd9254226c_32 e
example : tests check_d6cd9254226c_32 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第二十八条（节选）　农村集体经济组织因合并、分立和解散等事由需要注销的，应当结清债权债务，
条件与行为同案核对
-/
def check_54a20cbc41e7_28 : Rule :=
  ⟨"农村集体经济组织因合并、分立和解散等事由需要注销", .condition, .duty, "结清债权债务"⟩
theorem rule_54a20cbc41e7_28 (e : Evidence) :
    review check_54a20cbc41e7_28 e = present check_54a20cbc41e7_28.mode ↔ matched check_54a20cbc41e7_28 e :=
  present_iff check_54a20cbc41e7_28 e
example : tests check_54a20cbc41e7_28 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第四十四条（节选）　建设单位或者个人在城市、镇规划区内原划拨、出让或者依法转让等方式取得的国有土地使用权，需要进行工程新建、改建、扩建等建设活动的，应当持建设项目批准、核准、备案文件和国有建设用地使用权证书等有关文件，
条件与行为同案核对
-/
def check_8797dac80494_44 : Rule :=
  ⟨"建设单位或者个人在城市、镇规划区内原划拨、出让或者依法转让等方式取得的国有土地使用权，需要进行工程新建、改建、扩建等建设活动", .condition, .duty, "持建设项目批准、核准、备案文件和国有建设用地使用权证书等有关文件"⟩
theorem rule_8797dac80494_44 (e : Evidence) :
    review check_8797dac80494_44 e = present check_8797dac80494_44.mode ↔ matched check_8797dac80494_44 e :=
  present_iff check_8797dac80494_44 e
example : tests check_8797dac80494_44 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第四十一条（节选）　城市人民政府在制定城市总体规划时，应当综合考虑大气环境承载能力、资源环境条件、城市人口规模、大气通道、建筑物高度密度、公交分担率、绿地率等因素，
参照事件与行动次序核对
-/
def check_f8489137bad8_41 : Rule :=
  ⟨"城市人民政府在制定城市总体规划", .during, .duty, "综合考虑大气环境承载能力、资源环境条件、城市人口规模、大气通道、建筑物高度密度、公交分担率、绿地率等因素"⟩
theorem rule_f8489137bad8_41 (e : Evidence) :
    review check_f8489137bad8_41 e = present check_f8489137bad8_41.mode ↔ matched check_f8489137bad8_41 e :=
  present_iff check_f8489137bad8_41 e
example : tests check_f8489137bad8_41 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第十六条（节选）　村民对村务公开的内容、时间等有异议的，可以口头或者书面形式向村务公开监督小组投诉，
条件与行为同案核对
-/
def check_818dbe345820_16 : Rule :=
  ⟨"村民对村务公开的内容、时间等有异议", .condition, .option, "口头或者书面形式向村务公开监督小组投诉"⟩
theorem rule_818dbe345820_16 (e : Evidence) :
    review check_818dbe345820_16 e = present check_818dbe345820_16.mode ↔ matched check_818dbe345820_16 e :=
  present_iff check_818dbe345820_16 e
example : tests check_818dbe345820_16 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第三十五条（节选）　执法人员实施监督检查时，不得滥用职权、玩忽职守、徇私舞弊，
参照事件与行动次序核对
-/
def check_c970b2b2d406_35 : Rule :=
  ⟨"执法人员实施监督检查", .during, .ban, "滥用职权、玩忽职守、徇私舞弊"⟩
theorem rule_c970b2b2d406_35 (e : Evidence) :
    review check_c970b2b2d406_35 e = present check_c970b2b2d406_35.mode ↔ matched check_c970b2b2d406_35 e :=
  present_iff check_c970b2b2d406_35 e
example : tests check_c970b2b2d406_35 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .pending, .pending,
     .wrongOccasion, .prohibited, .wrongOccasion] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第五十五条（节选）　企业事业单位、其他组织和个人认为法规、规章、规范性文件的内容不适应示范区建设发展需要的，可以向相关部门提出修改或者废止建议，
条件与行为同案核对
-/
def check_98d30541d00d_55 : Rule :=
  ⟨"企业事业单位、其他组织和个人认为法规、规章、规范性文件的内容不适应示范区建设发展需要", .condition, .option, "向相关部门提出修改或者废止建议"⟩
theorem rule_98d30541d00d_55 (e : Evidence) :
    review check_98d30541d00d_55 e = present check_98d30541d00d_55.mode ↔ matched check_98d30541d00d_55 e :=
  present_iff check_98d30541d00d_55 e
example : tests check_98d30541d00d_55 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
