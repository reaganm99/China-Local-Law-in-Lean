import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第七十二条（节选）　对在乡村振兴工作中做出突出贡献或者显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e980e999d395_72 : Rule :=
  ⟨"对", "在乡村振兴工作中做出突出贡献或者显著成绩的", true, true, "，给予", .both⟩
theorem rule_e980e999d395_72 (e : Evidence) :
    review check_e980e999d395_72 e = .both ↔ ready check_e980e999d395_72 e :=
  ready_iff check_e980e999d395_72 e
example : tests check_e980e999d395_72 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第七条（节选）　县级以上人民政府及其有关部门和红十字会应当对在人体器官捐献工作中做出突出成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f66958f37e39_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门和红十字会应当对", "在人体器官捐献工作中做出突出成绩的", true, true, "给予", .both⟩
theorem rule_f66958f37e39_7 (e : Evidence) :
    review check_f66958f37e39_7 e = .both ↔ ready check_f66958f37e39_7 e :=
  ready_iff check_f66958f37e39_7 e
example : tests check_f66958f37e39_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第七条（节选）　县级以上人民政府及其有关部门对在促进就业创业和人才流动等方面做出显著成绩或者突出贡献的单位和个人，按照规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e89c8cff8cf9_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在促进就业创业和人才流动等方面做出显著成绩或者突出贡献的", true, true, "，按照规定给予", .both⟩
theorem rule_e89c8cff8cf9_7 (e : Evidence) :
    review check_e89c8cff8cf9_7 e = .both ↔ ready check_e89c8cff8cf9_7 e :=
  ready_iff check_e89c8cff8cf9_7 e
example : tests check_e89c8cff8cf9_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第八条（节选）　对促进革命老区发展作出突出贡献的单位和个人，县级以上人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_c07c8100ec8d_8 : Rule :=
  ⟨"对", "促进革命老区发展作出突出贡献的", true, true, "，县级以上人民政府应当给予", .both⟩
theorem rule_c07c8100ec8d_8 (e : Evidence) :
    review check_c07c8100ec8d_8 e = .both ↔ ready check_c07c8100ec8d_8 e :=
  ready_iff check_c07c8100ec8d_8 e
example : tests check_c07c8100ec8d_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第三十一条（节选）　设立湖北改革奖，对在改革工作中作出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_48e33b1633c8_31 : Rule :=
  ⟨"设立湖北改革奖，对", "在改革工作中作出突出贡献的", true, true, "给予", .both⟩
theorem rule_48e33b1633c8_31 (e : Evidence) :
    review check_48e33b1633c8_31 e = .both ↔ ready check_48e33b1633c8_31 e :=
  ready_iff check_48e33b1633c8_31 e
example : tests check_48e33b1633c8_31 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第十条（节选）　对在农产品质量安全工作中做出突出贡献的单位和个人，按照国家和省有关规定给予奖励。
奖励适用对象核对
-/
def check_c543ab12af9d_10 : Rule :=
  ⟨"对", "在农产品质量安全工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .reward⟩
theorem rule_c543ab12af9d_10 (e : Evidence) :
    review check_c543ab12af9d_10 e = .reward ↔ ready check_c543ab12af9d_10 e :=
  ready_iff check_c543ab12af9d_10 e
example : tests check_c543ab12af9d_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第七条（节选）　对在农村五保供养工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_d1ef06c1e5ea_7 : Rule :=
  ⟨"对", "在农村五保供养工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_d1ef06c1e5ea_7 (e : Evidence) :
    review check_d1ef06c1e5ea_7 e = .listed ↔ ready check_d1ef06c1e5ea_7 e :=
  ready_iff check_d1ef06c1e5ea_7 e
example : tests check_d1ef06c1e5ea_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第八条（节选）　对在市容环境卫生工作中成绩显著的单位和个人，由人民政府及其有关部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_9cd7a1ce2d4c_8 : Rule :=
  ⟨"对", "在市容环境卫生工作中成绩显著的", true, true, "，由人民政府及其有关部门给予", .both⟩
theorem rule_9cd7a1ce2d4c_8 (e : Evidence) :
    review check_9cd7a1ce2d4c_8 e = .both ↔ ready check_9cd7a1ce2d4c_8 e :=
  ready_iff check_9cd7a1ce2d4c_8 e
example : tests check_9cd7a1ce2d4c_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第九条（节选）　县级以上人民政府及其有关部门对在学校安全工作中做出显著成绩或者突出贡献的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_baff3bd55a11_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在学校安全工作中做出显著成绩或者突出贡献的", true, true, "，应当给予", .both⟩
theorem rule_baff3bd55a11_9 (e : Evidence) :
    review check_baff3bd55a11_9 e = .both ↔ ready check_baff3bd55a11_9 e :=
  ready_iff check_baff3bd55a11_9 e
example : tests check_baff3bd55a11_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第六条（节选）　各级人民政府和有关部门对保护未成年人和促进未成年人事业发展方面作出突出贡献的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e363feb4d1f9_6 : Rule :=
  ⟨"各级人民政府和有关部门对", "保护未成年人和促进未成年人事业发展方面作出突出贡献的", true, true, "，给予", .both⟩
theorem rule_e363feb4d1f9_6 (e : Evidence) :
    review check_e363feb4d1f9_6 e = .both ↔ ready check_e363feb4d1f9_6 e :=
  ready_iff check_e363feb4d1f9_6 e
example : tests check_e363feb4d1f9_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第十条（节选）　对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，以及在社会主义建设中做出显著成绩的残疾人，各级人民政府和有关部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b335d74bc9ca_10 : Rule :=
  ⟨"对", "维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的", true, true, "，以及在社会主义建设中做出显著成绩的残疾人，各级人民政府和有关部门应当给予", .both⟩
theorem rule_b335d74bc9ca_10 (e : Evidence) :
    review check_b335d74bc9ca_10 e = .both ↔ ready check_b335d74bc9ca_10 e :=
  ready_iff check_b335d74bc9ca_10 e
example : tests check_b335d74bc9ca_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第二十九条（节选）　对坚持矿山安全生产，防止矿山事故，参加矿山事故抢险救护，进行矿山安全科学技术研究和推广，提出矿山安全生产合理化建议，从事安全管理和监督等方面取得显著成绩的单位和个人，由人民政府及有关部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_1b9e4bea41df_29 : Rule :=
  ⟨"对", "坚持矿山安全生产，防止矿山事故，参加矿山事故抢险救护，进行矿山安全科学技术研究和推广，提出矿山安全生产合理化建议，从事安全管理和监督等方面取得显著成绩的", true, true, "，由人民政府及有关部门给予", .listed⟩
theorem rule_1b9e4bea41df_29 (e : Evidence) :
    review check_1b9e4bea41df_29 e = .listed ↔ ready check_1b9e4bea41df_29 e :=
  ready_iff check_1b9e4bea41df_29 e
example : tests check_1b9e4bea41df_29 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第四十一条（节选）　各级人民政府对在节能管理、节能技术研究和推广等工作中有显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_60eb3371f326_41 : Rule :=
  ⟨"各级人民政府对", "在节能管理、节能技术研究和推广等工作中有显著成绩的", true, true, "给予", .both⟩
theorem rule_60eb3371f326_41 (e : Evidence) :
    review check_60eb3371f326_41 e = .both ↔ ready check_60eb3371f326_41 e :=
  ready_iff check_60eb3371f326_41 e
example : tests check_60eb3371f326_41 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第八条（节选）　对在防汛抗洪工作中作出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b04108c9d107_8 : Rule :=
  ⟨"对", "在防汛抗洪工作中作出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_b04108c9d107_8 (e : Evidence) :
    review check_b04108c9d107_8 e = .both ↔ ready check_b04108c9d107_8 e :=
  ready_iff check_b04108c9d107_8 e
example : tests check_b04108c9d107_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第三十一条（节选）　县级以上人民政府对遵守劳动法律法规、维护职工合法权益和开展工会劳动法律监督成绩显著的单位和个人，按照国家和省有关规定给予奖励。
奖励适用对象核对
-/
def check_72726385ed4a_31 : Rule :=
  ⟨"县级以上人民政府对", "遵守劳动法律法规、维护职工合法权益和开展工会劳动法律监督成绩显著的", true, true, "，按照国家和省有关规定给予", .reward⟩
theorem rule_72726385ed4a_31 (e : Evidence) :
    review check_72726385ed4a_31 e = .reward ↔ ready check_72726385ed4a_31 e :=
  ready_iff check_72726385ed4a_31 e
example : tests check_72726385ed4a_31 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第九条（节选）　对在发展广播电视事业中做出突出贡献的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_361ff688f952_9 : Rule :=
  ⟨"对", "在发展广播电视事业中做出突出贡献的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_361ff688f952_9 (e : Evidence) :
    review check_361ff688f952_9 e = .both ↔ ready check_361ff688f952_9 e :=
  ready_iff check_361ff688f952_9 e
example : tests check_361ff688f952_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第八条（节选）　对在档案收集、整理、保护、利用、信息化建设等工作中做出突出贡献的单位和个人，按照国家和省有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_068a878dedaa_8 : Rule :=
  ⟨"对", "在档案收集、整理、保护、利用、信息化建设等工作中做出突出贡献的", true, true, "，按照国家和省有关规定予以", .listed⟩
theorem rule_068a878dedaa_8 (e : Evidence) :
    review check_068a878dedaa_8 e = .listed ↔ ready check_068a878dedaa_8 e :=
  ready_iff check_068a878dedaa_8 e
example : tests check_068a878dedaa_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第七条（节选）　对在气象灾害防御工作中做出突出贡献的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_8d472559ef07_7 : Rule :=
  ⟨"对", "在气象灾害防御工作中做出突出贡献的", true, true, "，应当给予", .both⟩
theorem rule_8d472559ef07_7 (e : Evidence) :
    review check_8d472559ef07_7 e = .both ↔ ready check_8d472559ef07_7 e :=
  ready_iff check_8d472559ef07_7 e
example : tests check_8d472559ef07_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第六条（节选）　县级以上人民政府及其有关部门对在水污染防治工作中做出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_11584eabb1f8_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在水污染防治工作中做出显著成绩的", true, true, "给予", .both⟩
theorem rule_11584eabb1f8_6 (e : Evidence) :
    review check_11584eabb1f8_6 e = .both ↔ ready check_11584eabb1f8_6 e :=
  ready_iff check_11584eabb1f8_6 e
example : tests check_11584eabb1f8_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第二十一条（节选）　各级人民政府和有关部门对法制宣传教育工作成绩显著的单位和个人，给予表彰、奖励；
表彰、奖励适用对象核对
-/
def check_aee6523730c0_21 : Rule :=
  ⟨"各级人民政府和有关部门对", "法制宣传教育工作成绩显著的", true, true, "，给予", .listed⟩
theorem rule_aee6523730c0_21 (e : Evidence) :
    review check_aee6523730c0_21 e = .listed ↔ ready check_aee6523730c0_21 e :=
  ready_iff check_aee6523730c0_21 e
example : tests check_aee6523730c0_21 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第九条（节选）　县级以上人民政府及其司法行政部门对在法律援助工作中做出突出贡献的单位和个人予以表彰奖励。
表彰奖励适用对象核对
-/
def check_09bf010a5a0e_9 : Rule :=
  ⟨"县级以上人民政府及其司法行政部门对", "在法律援助工作中做出突出贡献的", true, true, "予以", .combined⟩
theorem rule_09bf010a5a0e_9 (e : Evidence) :
    review check_09bf010a5a0e_9 e = .combined ↔ ready check_09bf010a5a0e_9 e :=
  ready_iff check_09bf010a5a0e_9 e
example : tests check_09bf010a5a0e_9 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第六条（节选）　对在种质资源保护和良种选育、推广等工作中成绩显著的单位和个人，县级以上人民政府农业农村、林业主管部门按照国家和省有关规定给予奖励。
奖励适用对象核对
-/
def check_359a14a5b043_6 : Rule :=
  ⟨"对", "在种质资源保护和良种选育、推广等工作中成绩显著的", true, true, "，县级以上人民政府农业农村、林业主管部门按照国家和省有关规定给予", .reward⟩
theorem rule_359a14a5b043_6 (e : Evidence) :
    review check_359a14a5b043_6 e = .reward ↔ ready check_359a14a5b043_6 e :=
  ready_iff check_359a14a5b043_6 e
example : tests check_359a14a5b043_6 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第八条（节选）　对在推动绿色建筑发展中做出显著成绩的单位和个人，县级以上人民政府按照国家和省有关规定给予奖励。
奖励适用对象核对
-/
def check_eae75f59858a_8 : Rule :=
  ⟨"对", "在推动绿色建筑发展中做出显著成绩的", true, true, "，县级以上人民政府按照国家和省有关规定给予", .reward⟩
theorem rule_eae75f59858a_8 (e : Evidence) :
    review check_eae75f59858a_8 e = .reward ↔ ready check_eae75f59858a_8 e :=
  ready_iff check_eae75f59858a_8 e
example : tests check_eae75f59858a_8 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第八条（节选）　县级以上人民政府及其有关部门对在节约用水工作中做出显著成绩的单位和个人，予以表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_bc94d2a8ca32_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在节约用水工作中做出显著成绩的", true, true, "，予以", .either⟩
theorem rule_bc94d2a8ca32_8 (e : Evidence) :
    review check_bc94d2a8ca32_8 e = .either ↔ ready check_bc94d2a8ca32_8 e :=
  ready_iff check_bc94d2a8ca32_8 e
example : tests check_bc94d2a8ca32_8 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第四条（节选）　对在资源综合利用工作中做出显著成绩的单位和个人，予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1e422418cc69_4 : Rule :=
  ⟨"对", "在资源综合利用工作中做出显著成绩的", true, true, "，予以", .both⟩
theorem rule_1e422418cc69_4 (e : Evidence) :
    review check_1e422418cc69_4 e = .both ↔ ready check_1e422418cc69_4 e :=
  ready_iff check_1e422418cc69_4 e
example : tests check_1e422418cc69_4 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第十一条（节选）　各级人民政府及其有关部门对在防震减灾工作中作出突出贡献的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_2a344d7569b3_11 : Rule :=
  ⟨"各级人民政府及其有关部门对", "在防震减灾工作中作出突出贡献的", true, true, "给予", .listed⟩
theorem rule_2a344d7569b3_11 (e : Evidence) :
    review check_2a344d7569b3_11 e = .listed ↔ ready check_2a344d7569b3_11 e :=
  ready_iff check_2a344d7569b3_11 e
example : tests check_2a344d7569b3_11 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第十一条（节选）　县级以上人民政府对在非物质文化遗产保护、保存工作中做出突出贡献的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_2bdfbe7f95fd_11 : Rule :=
  ⟨"县级以上人民政府对", "在非物质文化遗产保护、保存工作中做出突出贡献的", true, true, "，应当给予", .both⟩
theorem rule_2bdfbe7f95fd_11 (e : Evidence) :
    review check_2bdfbe7f95fd_11 e = .both ↔ ready check_2bdfbe7f95fd_11 e :=
  ready_iff check_2bdfbe7f95fd_11 e
example : tests check_2bdfbe7f95fd_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
