import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第十四条（节选）　常委会组成人员应当严守国家秘密和工作秘密，凡属规定不应公开的内容，不得以任何方式传播。
相邻行为分别核对义务与禁止
-/
def check_ab20a864266f_14 : Rule :=
  ⟨⟨"常委会组成人员", .duty, "严守国家秘密和工作秘密，凡属规定不应公开的内容"⟩, ⟨"", .ban, "以任何方式传播"⟩⟩
theorem rule_ab20a864266f_14 (a b : Evidence) :
    review check_ab20a864266f_14 a b =
      (interpret check_ab20a864266f_14.first.mode .yes, interpret check_ab20a864266f_14.second.mode .yes) ↔
      (a.applies check_ab20a864266f_14.first = .yes ∧ a.occurrence check_ab20a864266f_14.first = .yes) ∧
      (b.applies check_ab20a864266f_14.second = .yes ∧ b.occurrence check_ab20a864266f_14.second = .yes) :=
  review_iff check_ab20a864266f_14 a b
example : tests check_ab20a864266f_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第二十五条（节选）　对违反学校管理制度的学生，学校应当予以批评教育，不得开除或者变相开除。
相邻行为分别核对义务与禁止
-/
def check_b7c3d480147a_25 : Rule :=
  ⟨⟨"对违反学校管理制度的学生，学校", .duty, "予以批评教育"⟩, ⟨"", .ban, "开除或者变相开除"⟩⟩
theorem rule_b7c3d480147a_25 (a b : Evidence) :
    review check_b7c3d480147a_25 a b =
      (interpret check_b7c3d480147a_25.first.mode .yes, interpret check_b7c3d480147a_25.second.mode .yes) ↔
      (a.applies check_b7c3d480147a_25.first = .yes ∧ a.occurrence check_b7c3d480147a_25.first = .yes) ∧
      (b.applies check_b7c3d480147a_25.second = .yes ∧ b.occurrence check_b7c3d480147a_25.second = .yes) :=
  review_iff check_b7c3d480147a_25 a b
example : tests check_b7c3d480147a_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第十六条（节选）　县级以上的各级人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，并可以应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议；
相邻行为分别核对可选行为与可选行为
-/
def check_0dd80e945d31_16 : Rule :=
  ⟨⟨"县级以上的各级人民代表大会代表", .option, "应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议"⟩, ⟨"并", .option, "应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议"⟩⟩
theorem rule_0dd80e945d31_16 (a b : Evidence) :
    review check_0dd80e945d31_16 a b =
      (interpret check_0dd80e945d31_16.first.mode .yes, interpret check_0dd80e945d31_16.second.mode .yes) ↔
      (a.applies check_0dd80e945d31_16.first = .yes ∧ a.occurrence check_0dd80e945d31_16.first = .yes) ∧
      (b.applies check_0dd80e945d31_16.second = .yes ∧ b.occurrence check_0dd80e945d31_16.second = .yes) :=
  review_iff check_0dd80e945d31_16 a b
example : tests check_0dd80e945d31_16 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第十条（节选）　不得向境外输出，不得与境外机构、个人合作研究利用。
相邻行为分别核对禁止与禁止
-/
def check_ba9b2324490a_10 : Rule :=
  ⟨⟨"", .ban, "向境外输出"⟩, ⟨"", .ban, "与境外机构、个人合作研究利用"⟩⟩
theorem rule_ba9b2324490a_10 (a b : Evidence) :
    review check_ba9b2324490a_10 a b =
      (interpret check_ba9b2324490a_10.first.mode .yes, interpret check_ba9b2324490a_10.second.mode .yes) ↔
      (a.applies check_ba9b2324490a_10.first = .yes ∧ a.occurrence check_ba9b2324490a_10.first = .yes) ∧
      (b.applies check_ba9b2324490a_10.second = .yes ∧ b.occurrence check_ba9b2324490a_10.second = .yes) :=
  review_iff check_ba9b2324490a_10 a b
example : tests check_ba9b2324490a_10 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第四十八条（节选）　事故调查组有权向发生事故的矿山企业和有关部门及人员了解事故情况并调阅相关资料，任何单位和个人应积极配合，不得阻碍、干涉事故调查工作的正常进行。
相邻行为分别核对权利与禁止
-/
def check_6dd67b2d6b66_48 : Rule :=
  ⟨⟨"事故调查组", .right, "向发生事故的矿山企业和有关部门及人员了解事故情况并调阅相关资料，任何单位和个人应积极配合"⟩, ⟨"", .ban, "阻碍、干涉事故调查工作的正常进行"⟩⟩
theorem rule_6dd67b2d6b66_48 (a b : Evidence) :
    review check_6dd67b2d6b66_48 a b =
      (interpret check_6dd67b2d6b66_48.first.mode .yes, interpret check_6dd67b2d6b66_48.second.mode .yes) ↔
      (a.applies check_6dd67b2d6b66_48.first = .yes ∧ a.occurrence check_6dd67b2d6b66_48.first = .yes) ∧
      (b.applies check_6dd67b2d6b66_48.second = .yes ∧ b.occurrence check_6dd67b2d6b66_48.second = .yes) :=
  review_iff check_6dd67b2d6b66_48 a b
example : tests check_6dd67b2d6b66_48 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第二十一条（节选）　政府部门、人民团体以及慈善、救助等社会组织根据社会公益活动、应急救援以及举办文化、体育、科技等大型活动的需要，可以招募志愿者，组织开展志愿服务活动，也可以委托志愿者组织开展志愿服务活动。
相邻行为分别核对可选行为与可选行为
-/
def check_4981980315b6_21 : Rule :=
  ⟨⟨"政府部门、人民团体以及慈善、救助等社会组织根据社会公益活动、应急救援以及举办文化、体育、科技等大型活动的需要，", .option, "招募志愿者，组织开展志愿服务活动"⟩, ⟨"也", .option, "委托志愿者组织开展志愿服务活动"⟩⟩
theorem rule_4981980315b6_21 (a b : Evidence) :
    review check_4981980315b6_21 a b =
      (interpret check_4981980315b6_21.first.mode .yes, interpret check_4981980315b6_21.second.mode .yes) ↔
      (a.applies check_4981980315b6_21.first = .yes ∧ a.occurrence check_4981980315b6_21.first = .yes) ∧
      (b.applies check_4981980315b6_21.second = .yes ∧ b.occurrence check_4981980315b6_21.second = .yes) :=
  review_iff check_4981980315b6_21 a b
example : tests check_4981980315b6_21 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第三十三条（节选）　修复湿地应当按照经批准的湿地保护规划、重要湿地修复方案以及相关技术规程实施，维持湿地区域生物多样性以及湿地生态系统结构与功能的完整性，不得建设任何破坏或者影响野生动物栖息地、破坏自然景观和地质遗址、污染环境的工程设施。
相邻行为分别核对义务与禁止
-/
def check_78fb7a790ec8_33 : Rule :=
  ⟨⟨"修复湿地", .duty, "按照经批准的湿地保护规划、重要湿地修复方案以及相关技术规程实施，维持湿地区域生物多样性以及湿地生态系统结构与功能的完整性"⟩, ⟨"", .ban, "建设任何破坏或者影响野生动物栖息地、破坏自然景观和地质遗址、污染环境的工程设施"⟩⟩
theorem rule_78fb7a790ec8_33 (a b : Evidence) :
    review check_78fb7a790ec8_33 a b =
      (interpret check_78fb7a790ec8_33.first.mode .yes, interpret check_78fb7a790ec8_33.second.mode .yes) ↔
      (a.applies check_78fb7a790ec8_33.first = .yes ∧ a.occurrence check_78fb7a790ec8_33.first = .yes) ∧
      (b.applies check_78fb7a790ec8_33.second = .yes ∧ b.occurrence check_78fb7a790ec8_33.second = .yes) :=
  review_iff check_78fb7a790ec8_33 a b
example : tests check_78fb7a790ec8_33 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第三十七条（节选）　对侵犯职工代表大会职权及打击报复职工代表等违法违纪行为，县级以上地方总工会或者产业工会有权向有关部门提出处理建议，有关部门应当将处理结果通报县级以上地方总工会或者产业工会。
相邻行为分别核对权利与义务
-/
def check_573444d651a1_37 : Rule :=
  ⟨⟨"对侵犯职工代表大会职权及打击报复职工代表等违法违纪行为，县级以上地方总工会或者产业工会", .right, "向有关部门提出处理建议"⟩, ⟨"有关部门", .duty, "将处理结果通报县级以上地方总工会或者产业工会"⟩⟩
theorem rule_573444d651a1_37 (a b : Evidence) :
    review check_573444d651a1_37 a b =
      (interpret check_573444d651a1_37.first.mode .yes, interpret check_573444d651a1_37.second.mode .yes) ↔
      (a.applies check_573444d651a1_37.first = .yes ∧ a.occurrence check_573444d651a1_37.first = .yes) ∧
      (b.applies check_573444d651a1_37.second = .yes ∧ b.occurrence check_573444d651a1_37.second = .yes) :=
  review_iff check_573444d651a1_37 a b
example : tests check_573444d651a1_37 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
