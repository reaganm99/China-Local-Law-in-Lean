import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第九条（节选）　一个周期的学习时间可以集中使用，也可以分散使用。
同句分段核对可选行为与可选行为
-/
def check_580fd4d878e2_9 : Rule :=
  ⟨⟨"一个周期的学习时间", .option, "集中使用"⟩, ⟨"也", .option, "分散使用"⟩⟩
theorem rule_580fd4d878e2_9 (a b : Evidence) :
    review check_580fd4d878e2_9 a b =
      (interpret check_580fd4d878e2_9.first.mode .yes, interpret check_580fd4d878e2_9.second.mode .yes) ↔
      (a.applies check_580fd4d878e2_9.first = .yes ∧ a.occurrence check_580fd4d878e2_9.first = .yes) ∧
      (b.applies check_580fd4d878e2_9.second = .yes ∧ b.occurrence check_580fd4d878e2_9.second = .yes) :=
  review_iff check_580fd4d878e2_9 a b
example : tests check_580fd4d878e2_9 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第三十八条（节选）　由常务委员会任免的国家机关工作人员，在常务委员会通过任免之前不得到职、离职，也不得对外公布。
同句分段核对禁止与禁止
-/
def check_68a99bfa92ab_38 : Rule :=
  ⟨⟨"由常务委员会任免的国家机关工作人员，在常务委员会通过任免之前", .ban, "到职、离职"⟩, ⟨"也", .ban, "对外公布"⟩⟩
theorem rule_68a99bfa92ab_38 (a b : Evidence) :
    review check_68a99bfa92ab_38 a b =
      (interpret check_68a99bfa92ab_38.first.mode .yes, interpret check_68a99bfa92ab_38.second.mode .yes) ↔
      (a.applies check_68a99bfa92ab_38.first = .yes ∧ a.occurrence check_68a99bfa92ab_38.first = .yes) ∧
      (b.applies check_68a99bfa92ab_38.second = .yes ∧ b.occurrence check_68a99bfa92ab_38.second = .yes) :=
  review_iff check_68a99bfa92ab_38 a b
example : tests check_68a99bfa92ab_38 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第二十条（节选）　主持人可以向陈述人询问；经主持人同意，其他听证人也可以向陈述人询问。
同句分段核对可选行为与可选行为
-/
def check_56df9d197ce4_20 : Rule :=
  ⟨⟨"主持人", .option, "向陈述人询问"⟩, ⟨"经主持人同意，其他听证人也", .option, "向陈述人询问"⟩⟩
theorem rule_56df9d197ce4_20 (a b : Evidence) :
    review check_56df9d197ce4_20 a b =
      (interpret check_56df9d197ce4_20.first.mode .yes, interpret check_56df9d197ce4_20.second.mode .yes) ↔
      (a.applies check_56df9d197ce4_20.first = .yes ∧ a.occurrence check_56df9d197ce4_20.first = .yes) ∧
      (b.applies check_56df9d197ce4_20.second = .yes ∧ b.occurrence check_56df9d197ce4_20.second = .yes) :=
  review_iff check_56df9d197ce4_20 a b
example : tests check_56df9d197ce4_20 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第三条（节选）　县级以上人民政府应当履行保护消费者合法权益的职责，对于消费者权益保护工作的重大事项应当定期听取汇报，并组织、协调、督促有关行政部门做好保护消费者合法权益工作。
同句分段核对义务与义务
-/
def check_3bcca7453f14_3 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "履行保护消费者合法权益的职责"⟩, ⟨"对于消费者权益保护工作的重大事项", .duty, "定期听取汇报，并组织、协调、督促有关行政部门做好保护消费者合法权益工作"⟩⟩
theorem rule_3bcca7453f14_3 (a b : Evidence) :
    review check_3bcca7453f14_3 a b =
      (interpret check_3bcca7453f14_3.first.mode .yes, interpret check_3bcca7453f14_3.second.mode .yes) ↔
      (a.applies check_3bcca7453f14_3.first = .yes ∧ a.occurrence check_3bcca7453f14_3.first = .yes) ∧
      (b.applies check_3bcca7453f14_3.second = .yes ∧ b.occurrence check_3bcca7453f14_3.second = .yes) :=
  review_iff check_3bcca7453f14_3 a b
example : tests check_3bcca7453f14_3 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第十四条（节选）　从事物业管理的经营者应当对受委托管理的房屋及其共用部位、共用设备、公共设施进行维护、修缮、更新，不得擅自扩大收费范围，提高收费标准。
同句分段核对义务与禁止
-/
def check_3bcca7453f14_14 : Rule :=
  ⟨⟨"从事物业管理的经营者", .duty, "对受委托管理的房屋及其共用部位、共用设备、公共设施进行维护、修缮、更新"⟩, ⟨"", .ban, "擅自扩大收费范围，提高收费标准"⟩⟩
theorem rule_3bcca7453f14_14 (a b : Evidence) :
    review check_3bcca7453f14_14 a b =
      (interpret check_3bcca7453f14_14.first.mode .yes, interpret check_3bcca7453f14_14.second.mode .yes) ↔
      (a.applies check_3bcca7453f14_14.first = .yes ∧ a.occurrence check_3bcca7453f14_14.first = .yes) ∧
      (b.applies check_3bcca7453f14_14.second = .yes ∧ b.occurrence check_3bcca7453f14_14.second = .yes) :=
  review_iff check_3bcca7453f14_14 a b
example : tests check_3bcca7453f14_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第二十条（节选）　经营者按照国家规定或者向消费者的承诺，承担包修、包换、包退或者其他责任的，应当按照国家规定或者承诺履行，不得故意拖延或者无理拒绝。
同句分段核对义务与禁止
-/
def check_3bcca7453f14_20 : Rule :=
  ⟨⟨"经营者按照国家规定或者向消费者的承诺，承担包修、包换、包退或者其他责任的，", .duty, "按照国家规定或者承诺履行"⟩, ⟨"", .ban, "故意拖延或者无理拒绝"⟩⟩
theorem rule_3bcca7453f14_20 (a b : Evidence) :
    review check_3bcca7453f14_20 a b =
      (interpret check_3bcca7453f14_20.first.mode .yes, interpret check_3bcca7453f14_20.second.mode .yes) ↔
      (a.applies check_3bcca7453f14_20.first = .yes ∧ a.occurrence check_3bcca7453f14_20.first = .yes) ∧
      (b.applies check_3bcca7453f14_20.second = .yes ∧ b.occurrence check_3bcca7453f14_20.second = .yes) :=
  review_iff check_3bcca7453f14_20 a b
example : tests check_3bcca7453f14_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第三十九条（节选）　当事人认为有关行政机关的具体行政行为侵犯其合法权益的，可以依法申请行政复议，也可以向人民法院提起诉讼。
同句分段核对可选行为与可选行为
-/
def check_7e82613b92be_39 : Rule :=
  ⟨⟨"当事人认为有关行政机关的具体行政行为侵犯其合法权益的，", .option, "依法申请行政复议"⟩, ⟨"也", .option, "向人民法院提起诉讼"⟩⟩
theorem rule_7e82613b92be_39 (a b : Evidence) :
    review check_7e82613b92be_39 a b =
      (interpret check_7e82613b92be_39.first.mode .yes, interpret check_7e82613b92be_39.second.mode .yes) ↔
      (a.applies check_7e82613b92be_39.first = .yes ∧ a.occurrence check_7e82613b92be_39.first = .yes) ∧
      (b.applies check_7e82613b92be_39.second = .yes ∧ b.occurrence check_7e82613b92be_39.second = .yes) :=
  review_iff check_7e82613b92be_39 a b
example : tests check_7e82613b92be_39 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第十条（节选）　劳动者在签订劳动合同前，有权了解用人单位的工作内容、劳动时间、劳动报酬、劳动条件、规章制度、职业病危害和社会保险等有关情况，用人单位应当如实说明。
同句分段核对权利与义务
-/
def check_99e644f36e45_10 : Rule :=
  ⟨⟨"劳动者在签订劳动合同前，", .right, "了解用人单位的工作内容、劳动时间、劳动报酬、劳动条件、规章制度、职业病危害和社会保险等有关情况"⟩, ⟨"用人单位", .duty, "如实说明"⟩⟩
theorem rule_99e644f36e45_10 (a b : Evidence) :
    review check_99e644f36e45_10 a b =
      (interpret check_99e644f36e45_10.first.mode .yes, interpret check_99e644f36e45_10.second.mode .yes) ↔
      (a.applies check_99e644f36e45_10.first = .yes ∧ a.occurrence check_99e644f36e45_10.first = .yes) ∧
      (b.applies check_99e644f36e45_10.second = .yes ∧ b.occurrence check_99e644f36e45_10.second = .yes) :=
  review_iff check_99e644f36e45_10 a b
example : tests check_99e644f36e45_10 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第二十三条（节选）　有少数民族聚居的地方，按照当地的民族关系和居住状况，可以单独划分选区，也可以联合划分选区。
同句分段核对可选行为与可选行为
-/
def check_da67b11b6fa3_23 : Rule :=
  ⟨⟨"有少数民族聚居的地方，按照当地的民族关系和居住状况，", .option, "单独划分选区"⟩, ⟨"也", .option, "联合划分选区"⟩⟩
theorem rule_da67b11b6fa3_23 (a b : Evidence) :
    review check_da67b11b6fa3_23 a b =
      (interpret check_da67b11b6fa3_23.first.mode .yes, interpret check_da67b11b6fa3_23.second.mode .yes) ↔
      (a.applies check_da67b11b6fa3_23.first = .yes ∧ a.occurrence check_da67b11b6fa3_23.first = .yes) ∧
      (b.applies check_da67b11b6fa3_23.second = .yes ∧ b.occurrence check_da67b11b6fa3_23.second = .yes) :=
  review_iff check_da67b11b6fa3_23 a b
example : tests check_da67b11b6fa3_23 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第十二条（节选）　离休、退休、退职的归侨、侨眷职工出境定居的，原租住的公房经产权单位同意并按照有关规定签订租赁合同后，可以由原同住直系亲属继续租住，并按照当地房租标准交纳房租；房改售房时可以按照当地房改政策购买租住房屋。
同句分段核对可选行为与可选行为
-/
def check_a65552261a7d_12 : Rule :=
  ⟨⟨"离休、退休、退职的归侨、侨眷职工出境定居的，原租住的公房经产权单位同意并按照有关规定签订租赁合同后，", .option, "由原同住直系亲属继续租住，并按照当地房租标准交纳房租"⟩, ⟨"房改售房时", .option, "按照当地房改政策购买租住房屋"⟩⟩
theorem rule_a65552261a7d_12 (a b : Evidence) :
    review check_a65552261a7d_12 a b =
      (interpret check_a65552261a7d_12.first.mode .yes, interpret check_a65552261a7d_12.second.mode .yes) ↔
      (a.applies check_a65552261a7d_12.first = .yes ∧ a.occurrence check_a65552261a7d_12.first = .yes) ∧
      (b.applies check_a65552261a7d_12.second = .yes ∧ b.occurrence check_a65552261a7d_12.second = .yes) :=
  review_iff check_a65552261a7d_12 a b
example : tests check_a65552261a7d_12 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第十三条（节选）　任何组织和个人不得强制归侨、侨眷信仰宗教或者不信仰宗教，不得歧视信仰宗教和不信仰宗教的归侨、侨眷。
同句分段核对禁止与禁止
-/
def check_a65552261a7d_13 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "强制归侨、侨眷信仰宗教或者不信仰宗教"⟩, ⟨"", .ban, "歧视信仰宗教和不信仰宗教的归侨、侨眷"⟩⟩
theorem rule_a65552261a7d_13 (a b : Evidence) :
    review check_a65552261a7d_13 a b =
      (interpret check_a65552261a7d_13.first.mode .yes, interpret check_a65552261a7d_13.second.mode .yes) ↔
      (a.applies check_a65552261a7d_13.first = .yes ∧ a.occurrence check_a65552261a7d_13.first = .yes) ∧
      (b.applies check_a65552261a7d_13.second = .yes ∧ b.occurrence check_a65552261a7d_13.second = .yes) :=
  review_iff check_a65552261a7d_13 a b
example : tests check_a65552261a7d_13 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第二十五条（节选）　国有企业、事业单位在改革转制中，对归侨职工家庭成员在同一单位的，不得安排同时下岗；夫妻不在同一单位的，如果一方已下岗，另一方所在单位不得安排其下岗。
同句分段核对禁止与禁止
-/
def check_a65552261a7d_25 : Rule :=
  ⟨⟨"国有企业、事业单位在改革转制中，对归侨职工家庭成员在同一单位的，", .ban, "安排同时下岗"⟩, ⟨"夫妻不在同一单位的，如果一方已下岗，另一方所在单位", .ban, "安排其下岗"⟩⟩
theorem rule_a65552261a7d_25 (a b : Evidence) :
    review check_a65552261a7d_25 a b =
      (interpret check_a65552261a7d_25.first.mode .yes, interpret check_a65552261a7d_25.second.mode .yes) ↔
      (a.applies check_a65552261a7d_25.first = .yes ∧ a.occurrence check_a65552261a7d_25.first = .yes) ∧
      (b.applies check_a65552261a7d_25.second = .yes ∧ b.occurrence check_a65552261a7d_25.second = .yes) :=
  review_iff check_a65552261a7d_25 a b
example : tests check_a65552261a7d_25 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第二十七条（节选）　归侨、侨眷需要在境外处分财产或者接受遗产、遗赠、赠与的，自治区侨务工作部门和有关部门应当予以协助，必要时可以接受委托代办有关事宜。
同句分段核对义务与可选行为
-/
def check_a65552261a7d_27 : Rule :=
  ⟨⟨"归侨、侨眷需要在境外处分财产或者接受遗产、遗赠、赠与的，自治区侨务工作部门和有关部门", .duty, "予以协助"⟩, ⟨"必要时", .option, "接受委托代办有关事宜"⟩⟩
theorem rule_a65552261a7d_27 (a b : Evidence) :
    review check_a65552261a7d_27 a b =
      (interpret check_a65552261a7d_27.first.mode .yes, interpret check_a65552261a7d_27.second.mode .yes) ↔
      (a.applies check_a65552261a7d_27.first = .yes ∧ a.occurrence check_a65552261a7d_27.first = .yes) ∧
      (b.applies check_a65552261a7d_27.second = .yes ∧ b.occurrence check_a65552261a7d_27.second = .yes) :=
  review_iff check_a65552261a7d_27 a b
example : tests check_a65552261a7d_27 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第十条（节选）　文物保护工程施工，应当按照文物行政主管部门批准的工程设计方案进行；需要变更已批准的工程设计方案的，必须经原批准部门批准。
同句分段核对义务与义务
-/
def check_c16c85cf3155_10 : Rule :=
  ⟨⟨"文物保护工程施工，", .duty, "按照文物行政主管部门批准的工程设计方案进行"⟩, ⟨"需要变更已批准的工程设计方案的，", .duty, "经原批准部门批准"⟩⟩
theorem rule_c16c85cf3155_10 (a b : Evidence) :
    review check_c16c85cf3155_10 a b =
      (interpret check_c16c85cf3155_10.first.mode .yes, interpret check_c16c85cf3155_10.second.mode .yes) ↔
      (a.applies check_c16c85cf3155_10.first = .yes ∧ a.occurrence check_c16c85cf3155_10.first = .yes) ∧
      (b.applies check_c16c85cf3155_10.second = .yes ∧ b.occurrence check_c16c85cf3155_10.second = .yes) :=
  review_iff check_c16c85cf3155_10 a b
example : tests check_c16c85cf3155_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第十九条（节选）　市容环境卫生责任人应当履行规定的责任，并应当接受市容环境卫生行政主管部门的监督检查。
同句分段核对义务与义务
-/
def check_788d88d6087e_19 : Rule :=
  ⟨⟨"市容环境卫生责任人", .duty, "履行规定的责任"⟩, ⟨"并", .duty, "接受市容环境卫生行政主管部门的监督检查"⟩⟩
theorem rule_788d88d6087e_19 (a b : Evidence) :
    review check_788d88d6087e_19 a b =
      (interpret check_788d88d6087e_19.first.mode .yes, interpret check_788d88d6087e_19.second.mode .yes) ↔
      (a.applies check_788d88d6087e_19.first = .yes ∧ a.occurrence check_788d88d6087e_19.first = .yes) ∧
      (b.applies check_788d88d6087e_19.second = .yes ∧ b.occurrence check_788d88d6087e_19.second = .yes) :=
  review_iff check_788d88d6087e_19 a b
example : tests check_788d88d6087e_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第二十五条（节选）　户外广告、霓虹灯、标语牌、画廊、橱窗、招牌、指示牌等设施的规格应当符合城市容貌标准，其所有者或者管理者应当保证安全、牢固，并保持其外形整洁、美观。
同句分段核对义务与义务
-/
def check_788d88d6087e_25 : Rule :=
  ⟨⟨"户外广告、霓虹灯、标语牌、画廊、橱窗、招牌、指示牌等设施的规格", .duty, "符合城市容貌标准"⟩, ⟨"其所有者或者管理者", .duty, "保证安全、牢固，并保持其外形整洁、美观"⟩⟩
theorem rule_788d88d6087e_25 (a b : Evidence) :
    review check_788d88d6087e_25 a b =
      (interpret check_788d88d6087e_25.first.mode .yes, interpret check_788d88d6087e_25.second.mode .yes) ↔
      (a.applies check_788d88d6087e_25.first = .yes ∧ a.occurrence check_788d88d6087e_25.first = .yes) ∧
      (b.applies check_788d88d6087e_25.second = .yes ∧ b.occurrence check_788d88d6087e_25.second = .yes) :=
  review_iff check_788d88d6087e_25 a b
example : tests check_788d88d6087e_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第十八条（节选）　建设工程的发包方可以将整个建设工程的勘察、设计发包给一个勘察、设计单位；也可以将建设工程的勘察、设计分别发包给几个勘察、设计单位。
同句分段核对可选行为与可选行为
-/
def check_6ee58cbdb214_18 : Rule :=
  ⟨⟨"建设工程的发包方", .option, "将整个建设工程的勘察、设计发包给一个勘察、设计单位"⟩, ⟨"也", .option, "将建设工程的勘察、设计分别发包给几个勘察、设计单位"⟩⟩
theorem rule_6ee58cbdb214_18 (a b : Evidence) :
    review check_6ee58cbdb214_18 a b =
      (interpret check_6ee58cbdb214_18.first.mode .yes, interpret check_6ee58cbdb214_18.second.mode .yes) ↔
      (a.applies check_6ee58cbdb214_18.first = .yes ∧ a.occurrence check_6ee58cbdb214_18.first = .yes) ∧
      (b.applies check_6ee58cbdb214_18.second = .yes ∧ b.occurrence check_6ee58cbdb214_18.second = .yes) :=
  review_iff check_6ee58cbdb214_18 a b
example : tests check_6ee58cbdb214_18 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第二十二条（节选）　收费公路经营管理者应当按照规定的标准收取车辆通行费，不得擅自提高收费标准或者代收其他费用。
同句分段核对义务与禁止
-/
def check_7c328f5835db_22 : Rule :=
  ⟨⟨"收费公路经营管理者", .duty, "按照规定的标准收取车辆通行费"⟩, ⟨"", .ban, "擅自提高收费标准或者代收其他费用"⟩⟩
theorem rule_7c328f5835db_22 (a b : Evidence) :
    review check_7c328f5835db_22 a b =
      (interpret check_7c328f5835db_22.first.mode .yes, interpret check_7c328f5835db_22.second.mode .yes) ↔
      (a.applies check_7c328f5835db_22.first = .yes ∧ a.occurrence check_7c328f5835db_22.first = .yes) ∧
      (b.applies check_7c328f5835db_22.second = .yes ∧ b.occurrence check_7c328f5835db_22.second = .yes) :=
  review_iff check_7c328f5835db_22 a b
example : tests check_7c328f5835db_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第七条（节选）　在自治区行政区域内从事测绘活动的单位应当取得相应的《测绘资质证书》；从事测绘工作的专业技术人员，应当取得测绘人员测绘作业证件。
同句分段核对义务与义务
-/
def check_2ddb56b6a1aa_7 : Rule :=
  ⟨⟨"在自治区行政区域内从事测绘活动的单位", .duty, "取得相应的《测绘资质证书》"⟩, ⟨"从事测绘工作的专业技术人员，", .duty, "取得测绘人员测绘作业证件"⟩⟩
theorem rule_2ddb56b6a1aa_7 (a b : Evidence) :
    review check_2ddb56b6a1aa_7 a b =
      (interpret check_2ddb56b6a1aa_7.first.mode .yes, interpret check_2ddb56b6a1aa_7.second.mode .yes) ↔
      (a.applies check_2ddb56b6a1aa_7.first = .yes ∧ a.occurrence check_2ddb56b6a1aa_7.first = .yes) ∧
      (b.applies check_2ddb56b6a1aa_7.second = .yes ∧ b.occurrence check_2ddb56b6a1aa_7.second = .yes) :=
  review_iff check_2ddb56b6a1aa_7 a b
example : tests check_2ddb56b6a1aa_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第九条（节选）　电动自行车上道路行驶的，应当在指定位置悬挂号牌，并保持清晰、完整，不得故意遮挡、污损。
同句分段核对义务与禁止
-/
def check_780393bb079a_9 : Rule :=
  ⟨⟨"电动自行车上道路行驶的，", .duty, "在指定位置悬挂号牌，并保持清晰、完整"⟩, ⟨"", .ban, "故意遮挡、污损"⟩⟩
theorem rule_780393bb079a_9 (a b : Evidence) :
    review check_780393bb079a_9 a b =
      (interpret check_780393bb079a_9.first.mode .yes, interpret check_780393bb079a_9.second.mode .yes) ↔
      (a.applies check_780393bb079a_9.first = .yes ∧ a.occurrence check_780393bb079a_9.first = .yes) ∧
      (b.applies check_780393bb079a_9.second = .yes ∧ b.occurrence check_780393bb079a_9.second = .yes) :=
  review_iff check_780393bb079a_9 a b
example : tests check_780393bb079a_9 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第十八条（节选）　卡介苗接种工作，城镇新生儿应当在出生后二十四小时内完成，农村新生儿应当在出生后一个月内完成。
同句分段核对义务与义务
-/
def check_2e395d601de4_18 : Rule :=
  ⟨⟨"卡介苗接种工作，城镇新生儿", .duty, "在出生后二十四小时内完成"⟩, ⟨"农村新生儿", .duty, "在出生后一个月内完成"⟩⟩
theorem rule_2e395d601de4_18 (a b : Evidence) :
    review check_2e395d601de4_18 a b =
      (interpret check_2e395d601de4_18.first.mode .yes, interpret check_2e395d601de4_18.second.mode .yes) ↔
      (a.applies check_2e395d601de4_18.first = .yes ∧ a.occurrence check_2e395d601de4_18.first = .yes) ∧
      (b.applies check_2e395d601de4_18.second = .yes ∧ b.occurrence check_2e395d601de4_18.second = .yes) :=
  review_iff check_2e395d601de4_18 a b
example : tests check_2e395d601de4_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第十五条（节选）　任何单位和个人不得虚报、瞒报、拒报、迟报依法制发的统计报表，不得伪造、篡改统计资料。
同句分段核对禁止与禁止
-/
def check_08ed4e88bc27_15 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "虚报、瞒报、拒报、迟报依法制发的统计报表"⟩, ⟨"", .ban, "伪造、篡改统计资料"⟩⟩
theorem rule_08ed4e88bc27_15 (a b : Evidence) :
    review check_08ed4e88bc27_15 a b =
      (interpret check_08ed4e88bc27_15.first.mode .yes, interpret check_08ed4e88bc27_15.second.mode .yes) ↔
      (a.applies check_08ed4e88bc27_15.first = .yes ∧ a.occurrence check_08ed4e88bc27_15.first = .yes) ∧
      (b.applies check_08ed4e88bc27_15.second = .yes ∧ b.occurrence check_08ed4e88bc27_15.second = .yes) :=
  review_iff check_08ed4e88bc27_15 a b
example : tests check_08ed4e88bc27_15 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第十六条（节选）　国家机关、社会团体、企业事业组织的负责人对统计部门、统计机构和统计人员依法提出的统计资料，不得自行修改，也不得授意或者强迫统计部门、统计机构和统计人员篡改统计资料或者编造虚假统计资料。
同句分段核对禁止与禁止
-/
def check_08ed4e88bc27_16 : Rule :=
  ⟨⟨"国家机关、社会团体、企业事业组织的负责人对统计部门、统计机构和统计人员依法提出的统计资料，", .ban, "自行修改"⟩, ⟨"也", .ban, "授意或者强迫统计部门、统计机构和统计人员篡改统计资料或者编造虚假统计资料"⟩⟩
theorem rule_08ed4e88bc27_16 (a b : Evidence) :
    review check_08ed4e88bc27_16 a b =
      (interpret check_08ed4e88bc27_16.first.mode .yes, interpret check_08ed4e88bc27_16.second.mode .yes) ↔
      (a.applies check_08ed4e88bc27_16.first = .yes ∧ a.occurrence check_08ed4e88bc27_16.first = .yes) ∧
      (b.applies check_08ed4e88bc27_16.second = .yes ∧ b.occurrence check_08ed4e88bc27_16.second = .yes) :=
  review_iff check_08ed4e88bc27_16 a b
example : tests check_08ed4e88bc27_16 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第十三条（节选）　县级以上人民政府应当建立健全实施行政许可的监督制度，上级行政机关应当加强对下级行政机关实施行政许可的监督检查，及时纠正行政许可实施中的违法行为。
同句分段核对义务与义务
-/
def check_59a581020a34_13 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "建立健全实施行政许可的监督制度"⟩, ⟨"上级行政机关", .duty, "加强对下级行政机关实施行政许可的监督检查，及时纠正行政许可实施中的违法行为"⟩⟩
theorem rule_59a581020a34_13 (a b : Evidence) :
    review check_59a581020a34_13 a b =
      (interpret check_59a581020a34_13.first.mode .yes, interpret check_59a581020a34_13.second.mode .yes) ↔
      (a.applies check_59a581020a34_13.first = .yes ∧ a.occurrence check_59a581020a34_13.first = .yes) ∧
      (b.applies check_59a581020a34_13.second = .yes ∧ b.occurrence check_59a581020a34_13.second = .yes) :=
  review_iff check_59a581020a34_13 a b
example : tests check_59a581020a34_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
