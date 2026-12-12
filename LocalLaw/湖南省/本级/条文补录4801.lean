import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第六条（节选）　对在东江湖流域水环境保护的科学技术研究、先进技术推广以及保护管理工作中成绩突出的单位和个人，由有关人民政府及部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1194d1dd4b28_6 : Rule :=
  ⟨"对", "在东江湖流域水环境保护的科学技术研究、先进技术推广以及保护管理工作中成绩突出的", true, true, "，由有关人民政府及部门给予", .both⟩
theorem rule_1194d1dd4b28_6 (e : Evidence) :
    review check_1194d1dd4b28_6 e = .both ↔ ready check_1194d1dd4b28_6 e :=
  ready_iff check_1194d1dd4b28_6 e
example : tests check_1194d1dd4b28_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第七条（节选）　县级以上人民政府及其有关部门对在全民健身工作中做出突出贡献的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_b53a8b4113ec_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在全民健身工作中做出突出贡献的", true, true, "给予", .listed⟩
theorem rule_b53a8b4113ec_7 (e : Evidence) :
    review check_b53a8b4113ec_7 e = .listed ↔ ready check_b53a8b4113ec_7 e :=
  ready_iff check_b53a8b4113ec_7 e
example : tests check_b53a8b4113ec_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第二十七条（节选）　对在保护和改善农业环境工作中做出显著成绩的单位和个人，由人民政府或者农业行政主管部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_0da9261f43f9_27 : Rule :=
  ⟨"对", "在保护和改善农业环境工作中做出显著成绩的", true, true, "，由人民政府或者农业行政主管部门给予", .both⟩
theorem rule_0da9261f43f9_27 (e : Evidence) :
    review check_0da9261f43f9_27 e = .both ↔ ready check_0da9261f43f9_27 e :=
  ready_iff check_0da9261f43f9_27 e
example : tests check_0da9261f43f9_27 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第六条（节选）　对在南岳衡山风景名胜区保护工作中做出重要贡献的单位和个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_2190882a59d1_6 : Rule :=
  ⟨"对", "在南岳衡山风景名胜区保护工作中做出重要贡献的", true, true, "，应当给予", .listed⟩
theorem rule_2190882a59d1_6 (e : Evidence) :
    review check_2190882a59d1_6 e = .listed ↔ ready check_2190882a59d1_6 e :=
  ready_iff check_2190882a59d1_6 e
example : tests check_2190882a59d1_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第五条（节选）　对在土地开发整理工作中取得显著成绩的单位和个人，县级以上人民政府或者有关部门应当予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1cfac0445d67_5 : Rule :=
  ⟨"对", "在土地开发整理工作中取得显著成绩的", true, true, "，县级以上人民政府或者有关部门应当予以", .both⟩
theorem rule_1cfac0445d67_5 (e : Evidence) :
    review check_1cfac0445d67_5 e = .both ↔ ready check_1cfac0445d67_5 e :=
  ready_iff check_1cfac0445d67_5 e
example : tests check_1cfac0445d67_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第十六条（节选）　各级人民政府对开垦、开发、保护基本农田有贡献的单位和个人，给予奖励。
奖励适用对象核对
-/
def check_4dcc74973216_16 : Rule :=
  ⟨"各级人民政府对", "开垦、开发、保护基本农田有贡献的", true, true, "，给予", .reward⟩
theorem rule_4dcc74973216_16 (e : Evidence) :
    review check_4dcc74973216_16 e = .reward ↔ ready check_4dcc74973216_16 e :=
  ready_iff check_4dcc74973216_16 e
example : tests check_4dcc74973216_16 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第二十四条（节选）　对在防震减灾工作中作出重大贡献的单位和个人，县级以上人民政府及其负责管理地震工作的部门或者机构应当给予奖励。
奖励适用对象核对
-/
def check_119536dbe657_24 : Rule :=
  ⟨"对", "在防震减灾工作中作出重大贡献的", true, true, "，县级以上人民政府及其负责管理地震工作的部门或者机构应当给予", .reward⟩
theorem rule_119536dbe657_24 (e : Evidence) :
    review check_119536dbe657_24 e = .reward ↔ ready check_119536dbe657_24 e :=
  ready_iff check_119536dbe657_24 e
example : tests check_119536dbe657_24 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第八条（节选）　对认真执行征兵法律、法规，完成征兵工作任务成绩突出的单位和个人，由县级以上人民政府征兵办公室给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_aee67845f267_8 : Rule :=
  ⟨"对", "认真执行征兵法律、法规，完成征兵工作任务成绩突出的", true, true, "，由县级以上人民政府征兵办公室给予", .either⟩
theorem rule_aee67845f267_8 (e : Evidence) :
    review check_aee67845f267_8 e = .either ↔ ready check_aee67845f267_8 e :=
  ready_iff check_aee67845f267_8 e
example : tests check_aee67845f267_8 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第六条（节选）　对在新型墙体材料推广应用工作中做出显著成绩的单位和个人，由各级人民政府及其墙体材料改革管理机构给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_3c67da2c6372_6 : Rule :=
  ⟨"对", "在新型墙体材料推广应用工作中做出显著成绩的", true, true, "，由各级人民政府及其墙体材料改革管理机构给予", .either⟩
theorem rule_3c67da2c6372_6 (e : Evidence) :
    review check_3c67da2c6372_6 e = .either ↔ ready check_3c67da2c6372_6 e :=
  ready_iff check_3c67da2c6372_6 e
example : tests check_3c67da2c6372_6 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第七条（节选）　对在保护武陵源世界自然遗产工作中做出突出成绩的单位和个人，由人民政府或者有关部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_74947b0dd3d5_7 : Rule :=
  ⟨"对", "在保护武陵源世界自然遗产工作中做出突出成绩的", true, true, "，由人民政府或者有关部门给予", .both⟩
theorem rule_74947b0dd3d5_7 (e : Evidence) :
    review check_74947b0dd3d5_7 e = .both ↔ ready check_74947b0dd3d5_7 e :=
  ready_iff check_74947b0dd3d5_7 e
example : tests check_74947b0dd3d5_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第十五条（节选）　县级以上人民政府及其有关部门对在民族自治地方科学技术进步工作中做出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_704c6151e89b_15 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在民族自治地方科学技术进步工作中做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_704c6151e89b_15 (e : Evidence) :
    review check_704c6151e89b_15 e = .both ↔ ready check_704c6151e89b_15 e :=
  ready_iff check_704c6151e89b_15 e
example : tests check_704c6151e89b_15 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第八条（节选）　对在电力设施保护和供用电秩序维护工作中做出显著成绩的单位和个人，县级以上人民政府及有关部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bde946273f03_8 : Rule :=
  ⟨"对", "在电力设施保护和供用电秩序维护工作中做出显著成绩的", true, true, "，县级以上人民政府及有关部门应当给予", .both⟩
theorem rule_bde946273f03_8 (e : Evidence) :
    review check_bde946273f03_8 e = .both ↔ ready check_bde946273f03_8 e :=
  ready_iff check_bde946273f03_8 e
example : tests check_bde946273f03_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第三十七条（节选）　对矛盾纠纷多元预防化解工作成绩显著的单位和个人，按照有关规定予以表彰奖励。
表彰奖励适用对象核对
-/
def check_5972eb4140d5_37 : Rule :=
  ⟨"对", "矛盾纠纷多元预防化解工作成绩显著的", true, true, "，按照有关规定予以", .combined⟩
theorem rule_5972eb4140d5_37 (e : Evidence) :
    review check_5972eb4140d5_37 e = .combined ↔ ready check_5972eb4140d5_37 e :=
  ready_iff check_5972eb4140d5_37 e
example : tests check_5972eb4140d5_37 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第十条（节选）　对在红色资源保护和利用工作中做出突出贡献的单位和个人，按照国家和省有关规定，给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_01b09441d620_10 : Rule :=
  ⟨"对", "在红色资源保护和利用工作中做出突出贡献的", true, true, "，按照国家和省有关规定，给予", .listed⟩
theorem rule_01b09441d620_10 (e : Evidence) :
    review check_01b09441d620_10 e = .listed ↔ ready check_01b09441d620_10 e :=
  ready_iff check_01b09441d620_10 e
example : tests check_01b09441d620_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第九条（节选）　对在耕地质量保护工作中取得显著成绩的单位和个人，由县级以上人民政府及其有关部门给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_76716ab7445e_9 : Rule :=
  ⟨"对", "在耕地质量保护工作中取得显著成绩的", true, true, "，由县级以上人民政府及其有关部门给予", .either⟩
theorem rule_76716ab7445e_9 (e : Evidence) :
    review check_76716ab7445e_9 e = .either ↔ ready check_76716ab7445e_9 e :=
  ready_iff check_76716ab7445e_9 e
example : tests check_76716ab7445e_9 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
