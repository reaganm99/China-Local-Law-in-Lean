import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第七条（节选）　对在乡村振兴促进工作中作出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_6de1e1ec983d_7 : Rule :=
  ⟨"对", "在乡村振兴促进工作中作出突出贡献的", true, true, "，按照有关规定给予", .both⟩
theorem rule_6de1e1ec983d_7 (e : Evidence) :
    review check_6de1e1ec983d_7 e = .both ↔ ready check_6de1e1ec983d_7 e :=
  ready_iff check_6de1e1ec983d_7 e
example : tests check_6de1e1ec983d_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第七条（节选）　县级以上人民政府及其有关部门对在人力资源市场相关工作中作出突出贡献的单位和个人，按照国家和自治区有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_be873c80843f_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在人力资源市场相关工作中作出突出贡献的", true, true, "，按照国家和自治区有关规定给予", .both⟩
theorem rule_be873c80843f_7 (e : Evidence) :
    review check_be873c80843f_7 e = .both ↔ ready check_be873c80843f_7 e :=
  ready_iff check_be873c80843f_7 e
example : tests check_be873c80843f_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第四十四条（节选）　对有突出贡献的单位和个人，给予表彰奖励。
表彰奖励适用对象核对
-/
def check_a6481f2fc140_44 : Rule :=
  ⟨"对", "有突出贡献的", true, true, "，给予", .combined⟩
theorem rule_a6481f2fc140_44 (e : Evidence) :
    review check_a6481f2fc140_44 e = .combined ↔ ready check_a6481f2fc140_44 e :=
  ready_iff check_a6481f2fc140_44 e
example : tests check_a6481f2fc140_44 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第十五条（节选）　县级以上人民政府对学习、使用和发展藏语文做出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_530fdc978db8_15 : Rule :=
  ⟨"县级以上人民政府对", "学习、使用和发展藏语文做出显著成绩的", true, true, "，给予", .both⟩
theorem rule_530fdc978db8_15 (e : Evidence) :
    review check_530fdc978db8_15 e = .both ↔ ready check_530fdc978db8_15 e :=
  ready_iff check_530fdc978db8_15 e
example : tests check_530fdc978db8_15 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第十四条（节选）　县级以上人民政府对在改善安全生产条件、防止生产安全事故、参加抢险救护等方面取得显著成绩的单位和个人，按照国家和自治区规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_c565314c7ae0_14 : Rule :=
  ⟨"县级以上人民政府对", "在改善安全生产条件、防止生产安全事故、参加抢险救护等方面取得显著成绩的", true, true, "，按照国家和自治区规定给予", .listed⟩
theorem rule_c565314c7ae0_14 (e : Evidence) :
    review check_c565314c7ae0_14 e = .listed ↔ ready check_c565314c7ae0_14 e :=
  ready_iff check_c565314c7ae0_14 e
example : tests check_c565314c7ae0_14 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第十四条（节选）　县级以上人民政府和有关部门对在促进就业工作中作出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_c2c340bb3ca0_14 : Rule :=
  ⟨"县级以上人民政府和有关部门对", "在促进就业工作中作出显著成绩的", true, true, "，给予", .both⟩
theorem rule_c2c340bb3ca0_14 (e : Evidence) :
    review check_c2c340bb3ca0_14 e = .both ↔ ready check_c2c340bb3ca0_14 e :=
  ready_iff check_c2c340bb3ca0_14 e
example : tests check_c2c340bb3ca0_14 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第八条（节选）　自治区鼓励和支持开发、利用、节约、保护、管理水资源和防治水害等有关科学技术研究，鼓励节水灌溉和开发、利用水能资源，并对取得显著成绩的单位和个人给予奖励。
奖励适用对象核对
-/
def check_2a384ddce6c1_8 : Rule :=
  ⟨"自治区鼓励和支持开发、利用、节约、保护、管理水资源和防治水害等有关科学技术研究，鼓励节水灌溉和开发、利用水能资源，并对", "取得显著成绩的", true, true, "给予", .reward⟩
theorem rule_2a384ddce6c1_8 (e : Evidence) :
    review check_2a384ddce6c1_8 e = .reward ↔ ready check_2a384ddce6c1_8 e :=
  ready_iff check_2a384ddce6c1_8 e
example : tests check_2a384ddce6c1_8 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第十条（节选）　县级以上人民政府或者卫生计生行政部门和红十字会应当对积极献血或者在献血工作中作出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_942944ab0fa6_10 : Rule :=
  ⟨"县级以上人民政府或者卫生计生行政部门和红十字会应当对", "积极献血或者在献血工作中作出显著成绩的", true, true, "，给予", .both⟩
theorem rule_942944ab0fa6_10 (e : Evidence) :
    review check_942944ab0fa6_10 e = .both ↔ ready check_942944ab0fa6_10 e :=
  ready_iff check_942944ab0fa6_10 e
example : tests check_942944ab0fa6_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第八条（节选）　对在红十字事业发展中做出突出贡献的单位和个人，县级以上人民政府或者红十字会根据国家和自治区有关规定，给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_6a78d5be8e88_8 : Rule :=
  ⟨"对", "在红十字事业发展中做出突出贡献的", true, true, "，县级以上人民政府或者红十字会根据国家和自治区有关规定，给予", .listed⟩
theorem rule_6a78d5be8e88_8 (e : Evidence) :
    review check_6a78d5be8e88_8 e = .listed ↔ ready check_6a78d5be8e88_8 e :=
  ready_iff check_6a78d5be8e88_8 e
example : tests check_6a78d5be8e88_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第七条（节选）　自治区各级人民政府对在草原管理、保护、修复、利用和科学研究等工作中做出显著成绩的单位和个人，给予表彰奖励。
表彰奖励适用对象核对
-/
def check_8d22e6f31869_7 : Rule :=
  ⟨"自治区各级人民政府对", "在草原管理、保护、修复、利用和科学研究等工作中做出显著成绩的", true, true, "，给予", .combined⟩
theorem rule_8d22e6f31869_7 (e : Evidence) :
    review check_8d22e6f31869_7 e = .combined ↔ ready check_8d22e6f31869_7 e :=
  ready_iff check_8d22e6f31869_7 e
example : tests check_8d22e6f31869_7 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第九条（节选）　自治区文物行政部门对在布达拉宫文化遗产保护管理工作中成绩显著的单位和个人给予表彰和奖励；
表彰和奖励适用对象核对
-/
def check_bc75d3aab00d_9 : Rule :=
  ⟨"自治区文物行政部门对", "在布达拉宫文化遗产保护管理工作中成绩显著的", true, true, "给予", .both⟩
theorem rule_bc75d3aab00d_9 (e : Evidence) :
    review check_bc75d3aab00d_9 e = .both ↔ ready check_bc75d3aab00d_9 e :=
  ready_iff check_bc75d3aab00d_9 e
example : tests check_bc75d3aab00d_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第七十六条（节选）　自治区对在平安建设工作中做出突出贡献的单位和个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_80f33d97f99c_76 : Rule :=
  ⟨"自治区对", "在平安建设工作中做出突出贡献的", true, true, "给予", .combined⟩
theorem rule_80f33d97f99c_76 (e : Evidence) :
    review check_80f33d97f99c_76 e = .combined ↔ ready check_80f33d97f99c_76 e :=
  ready_iff check_80f33d97f99c_76 e
example : tests check_80f33d97f99c_76 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第九条（节选）　住房和城乡建设主管部门或者其他有关部门，应当对在建设工程安全生产中作出突出贡献的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0fc350cb0dbe_9 : Rule :=
  ⟨"住房和城乡建设主管部门或者其他有关部门，应当对", "在建设工程安全生产中作出突出贡献的", true, true, "给予", .listed⟩
theorem rule_0fc350cb0dbe_9 (e : Evidence) :
    review check_0fc350cb0dbe_9 e = .listed ↔ ready check_0fc350cb0dbe_9 e :=
  ready_iff check_0fc350cb0dbe_9 e
example : tests check_0fc350cb0dbe_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第八条（节选）　对在抗旱工作中做出突出贡献的单位和个人，由县级以上人民政府或者县级以上人民政府防汛抗旱指挥机构给予表彰奖励。
表彰奖励适用对象核对
-/
def check_cc96109000b4_8 : Rule :=
  ⟨"对", "在抗旱工作中做出突出贡献的", true, true, "，由县级以上人民政府或者县级以上人民政府防汛抗旱指挥机构给予", .combined⟩
theorem rule_cc96109000b4_8 (e : Evidence) :
    review check_cc96109000b4_8 e = .combined ↔ ready check_cc96109000b4_8 e :=
  ready_iff check_cc96109000b4_8 e
example : tests check_cc96109000b4_8 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第十二条（节选）　自治区对在火灾预防、报告重大火灾隐患、消防科技研究、参加火灾扑救以及应急救援等工作中做出突出贡献的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a62c00e7ea04_12 : Rule :=
  ⟨"自治区对", "在火灾预防、报告重大火灾隐患、消防科技研究、参加火灾扑救以及应急救援等工作中做出突出贡献的", true, true, "，给予", .both⟩
theorem rule_a62c00e7ea04_12 (e : Evidence) :
    review check_a62c00e7ea04_12 e = .both ↔ ready check_a62c00e7ea04_12 e :=
  ready_iff check_a62c00e7ea04_12 e
example : tests check_a62c00e7ea04_12 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第九条（节选）　各级人民政府鼓励矿产资源保护、勘查、开发的科学技术研究，推广先进技术，提高矿产资源勘查、开发的科学技术水平，并对做出突出成绩的单位和个人给予奖励。
奖励适用对象核对
-/
def check_94352a7cabee_9 : Rule :=
  ⟨"各级人民政府鼓励矿产资源保护、勘查、开发的科学技术研究，推广先进技术，提高矿产资源勘查、开发的科学技术水平，并对", "做出突出成绩的", true, true, "给予", .reward⟩
theorem rule_94352a7cabee_9 (e : Evidence) :
    review check_94352a7cabee_9 e = .reward ↔ ready check_94352a7cabee_9 e :=
  ready_iff check_94352a7cabee_9 e
example : tests check_94352a7cabee_9 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
