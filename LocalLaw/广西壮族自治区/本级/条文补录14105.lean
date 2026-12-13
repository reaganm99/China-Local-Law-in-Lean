import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第二十一条（节选）　居民委员会应当设立居务公开栏，可以采用现代信息技术进行居务公开。
同句分段核对义务与可选行为
-/
def check_f322ead241b9_21 : Rule :=
  ⟨⟨"居民委员会", .duty, "设立居务公开栏"⟩, ⟨"", .option, "采用现代信息技术进行居务公开"⟩⟩
theorem rule_f322ead241b9_21 (a b : Evidence) :
    review check_f322ead241b9_21 a b =
      (interpret check_f322ead241b9_21.first.mode .yes, interpret check_f322ead241b9_21.second.mode .yes) ↔
      (a.applies check_f322ead241b9_21.first = .yes ∧ a.occurrence check_f322ead241b9_21.first = .yes) ∧
      (b.applies check_f322ead241b9_21.second = .yes ∧ b.occurrence check_f322ead241b9_21.second = .yes) :=
  review_iff check_f322ead241b9_21 a b
example : tests check_f322ead241b9_21 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第十九条（节选）　用人单位应当严格执行国家退休制度，不得就退休待遇问题另行制定歧视妇女的标准。
同句分段核对义务与禁止
-/
def check_33663d30cb0a_19 : Rule :=
  ⟨⟨"用人单位", .duty, "严格执行国家退休制度"⟩, ⟨"", .ban, "就退休待遇问题另行制定歧视妇女的标准"⟩⟩
theorem rule_33663d30cb0a_19 (a b : Evidence) :
    review check_33663d30cb0a_19 a b =
      (interpret check_33663d30cb0a_19.first.mode .yes, interpret check_33663d30cb0a_19.second.mode .yes) ↔
      (a.applies check_33663d30cb0a_19.first = .yes ∧ a.occurrence check_33663d30cb0a_19.first = .yes) ∧
      (b.applies check_33663d30cb0a_19.second = .yes ∧ b.occurrence check_33663d30cb0a_19.second = .yes) :=
  review_iff check_33663d30cb0a_19 a b
example : tests check_33663d30cb0a_19 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第四十五条（节选）　法律援助机构对贫困妇女提出的法律援助申请，应当优先受理和指派相关人员办理；律师事务所、公证处、法律服务所、司法鉴定等机构为贫困妇女提供法律服务的，应当减免相关费用。
同句分段核对义务与义务
-/
def check_33663d30cb0a_45 : Rule :=
  ⟨⟨"法律援助机构对贫困妇女提出的法律援助申请，", .duty, "优先受理和指派相关人员办理"⟩, ⟨"律师事务所、公证处、法律服务所、司法鉴定等机构为贫困妇女提供法律服务的，", .duty, "减免相关费用"⟩⟩
theorem rule_33663d30cb0a_45 (a b : Evidence) :
    review check_33663d30cb0a_45 a b =
      (interpret check_33663d30cb0a_45.first.mode .yes, interpret check_33663d30cb0a_45.second.mode .yes) ↔
      (a.applies check_33663d30cb0a_45.first = .yes ∧ a.occurrence check_33663d30cb0a_45.first = .yes) ∧
      (b.applies check_33663d30cb0a_45.second = .yes ∧ b.occurrence check_33663d30cb0a_45.second = .yes) :=
  review_iff check_33663d30cb0a_45 a b
example : tests check_33663d30cb0a_45 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第二十条（节选）　工会认为理由不当的，可以要求再研究，有关机关应当在七日内作出书面说明。
同句分段核对可选行为与义务
-/
def check_2b85398524fc_20 : Rule :=
  ⟨⟨"工会认为理由不当的，", .option, "要求再研究"⟩, ⟨"有关机关", .duty, "在七日内作出书面说明"⟩⟩
theorem rule_2b85398524fc_20 (a b : Evidence) :
    review check_2b85398524fc_20 a b =
      (interpret check_2b85398524fc_20.first.mode .yes, interpret check_2b85398524fc_20.second.mode .yes) ↔
      (a.applies check_2b85398524fc_20.first = .yes ∧ a.occurrence check_2b85398524fc_20.first = .yes) ∧
      (b.applies check_2b85398524fc_20.second = .yes ∧ b.occurrence check_2b85398524fc_20.second = .yes) :=
  review_iff check_2b85398524fc_20 a b
example : tests check_2b85398524fc_20 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第二十七条（节选）　各级地方总工会有权对用人单位拨缴工会经费的情况进行检查，受检查单位应当提供有关资料。
同句分段核对权利与义务
-/
def check_2b85398524fc_27 : Rule :=
  ⟨⟨"各级地方总工会", .right, "对用人单位拨缴工会经费的情况进行检查"⟩, ⟨"受检查单位", .duty, "提供有关资料"⟩⟩
theorem rule_2b85398524fc_27 (a b : Evidence) :
    review check_2b85398524fc_27 a b =
      (interpret check_2b85398524fc_27.first.mode .yes, interpret check_2b85398524fc_27.second.mode .yes) ↔
      (a.applies check_2b85398524fc_27.first = .yes ∧ a.occurrence check_2b85398524fc_27.first = .yes) ∧
      (b.applies check_2b85398524fc_27.second = .yes ∧ b.occurrence check_2b85398524fc_27.second = .yes) :=
  review_iff check_2b85398524fc_27 a b
example : tests check_2b85398524fc_27 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第三十三条（节选）　任何组织和个人不得侵占、挪用其财产，不得干涉其合法的生产经营活动。
同句分段核对禁止与禁止
-/
def check_2b85398524fc_33 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "侵占、挪用其财产"⟩, ⟨"", .ban, "干涉其合法的生产经营活动"⟩⟩
theorem rule_2b85398524fc_33 (a b : Evidence) :
    review check_2b85398524fc_33 a b =
      (interpret check_2b85398524fc_33.first.mode .yes, interpret check_2b85398524fc_33.second.mode .yes) ↔
      (a.applies check_2b85398524fc_33.first = .yes ∧ a.occurrence check_2b85398524fc_33.first = .yes) ∧
      (b.applies check_2b85398524fc_33.second = .yes ∧ b.occurrence check_2b85398524fc_33.second = .yes) :=
  review_iff check_2b85398524fc_33 a b
example : tests check_2b85398524fc_33 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第九条（节选）　国家和自治区核拨给安置归侨农、林场的专项经费应当专款专用，任何组织和个人不得挪用、截留、抵扣、拖欠或者私分。
同句分段核对义务与禁止
-/
def check_fc59ea3c9b87_9 : Rule :=
  ⟨⟨"国家和自治区核拨给安置归侨农、林场的专项经费", .duty, "专款专用"⟩, ⟨"任何组织和个人", .ban, "挪用、截留、抵扣、拖欠或者私分"⟩⟩
theorem rule_fc59ea3c9b87_9 (a b : Evidence) :
    review check_fc59ea3c9b87_9 a b =
      (interpret check_fc59ea3c9b87_9.first.mode .yes, interpret check_fc59ea3c9b87_9.second.mode .yes) ↔
      (a.applies check_fc59ea3c9b87_9.first = .yes ∧ a.occurrence check_fc59ea3c9b87_9.first = .yes) ∧
      (b.applies check_fc59ea3c9b87_9.second = .yes ∧ b.occurrence check_fc59ea3c9b87_9.second = .yes) :=
  review_iff check_fc59ea3c9b87_9 a b
example : tests check_fc59ea3c9b87_9 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第十六条（节选）　探望不得损害未成年人的身心健康，不得妨碍其正常学习生活。
同句分段核对禁止与禁止
-/
def check_8874921c0d76_16 : Rule :=
  ⟨⟨"探望", .ban, "损害未成年人的身心健康"⟩, ⟨"", .ban, "妨碍其正常学习生活"⟩⟩
theorem rule_8874921c0d76_16 (a b : Evidence) :
    review check_8874921c0d76_16 a b =
      (interpret check_8874921c0d76_16.first.mode .yes, interpret check_8874921c0d76_16.second.mode .yes) ↔
      (a.applies check_8874921c0d76_16.first = .yes ∧ a.occurrence check_8874921c0d76_16.first = .yes) ∧
      (b.applies check_8874921c0d76_16.second = .yes ∧ b.occurrence check_8874921c0d76_16.second = .yes) :=
  review_iff check_8874921c0d76_16 a b
example : tests check_8874921c0d76_16 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第三十六条（节选）　新闻媒体报道涉及未成年人事件时，应当安排熟悉未成年人身心特点的从业人员进行报道，不得直接采访受害未成年人。
同句分段核对义务与禁止
-/
def check_8874921c0d76_36 : Rule :=
  ⟨⟨"新闻媒体报道涉及未成年人事件时，", .duty, "安排熟悉未成年人身心特点的从业人员进行报道"⟩, ⟨"", .ban, "直接采访受害未成年人"⟩⟩
theorem rule_8874921c0d76_36 (a b : Evidence) :
    review check_8874921c0d76_36 a b =
      (interpret check_8874921c0d76_36.first.mode .yes, interpret check_8874921c0d76_36.second.mode .yes) ↔
      (a.applies check_8874921c0d76_36.first = .yes ∧ a.occurrence check_8874921c0d76_36.first = .yes) ∧
      (b.applies check_8874921c0d76_36.second = .yes ∧ b.occurrence check_8874921c0d76_36.second = .yes) :=
  review_iff check_8874921c0d76_36 a b
example : tests check_8874921c0d76_36 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第三十九条（节选）　组织未成年人参加表演、礼仪、选美等活动，应当征得其父母或者其他监护人的同意，不得损害其身心健康。
同句分段核对义务与禁止
-/
def check_8874921c0d76_39 : Rule :=
  ⟨⟨"组织未成年人参加表演、礼仪、选美等活动，", .duty, "征得其父母或者其他监护人的同意"⟩, ⟨"", .ban, "损害其身心健康"⟩⟩
theorem rule_8874921c0d76_39 (a b : Evidence) :
    review check_8874921c0d76_39 a b =
      (interpret check_8874921c0d76_39.first.mode .yes, interpret check_8874921c0d76_39.second.mode .yes) ↔
      (a.applies check_8874921c0d76_39.first = .yes ∧ a.occurrence check_8874921c0d76_39.first = .yes) ∧
      (b.applies check_8874921c0d76_39.second = .yes ∧ b.occurrence check_8874921c0d76_39.second = .yes) :=
  review_iff check_8874921c0d76_39 a b
example : tests check_8874921c0d76_39 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第十六条（节选）　村民小组组长辞职或者其他原因不能履行职责时，村民委员会可以指定该组副组长或者一名村民代表代其履行职责，并应当在三十日内推选产生新的村民小组组长。
同句分段核对可选行为与义务
-/
def check_3eb5c590b56d_16 : Rule :=
  ⟨⟨"村民小组组长辞职或者其他原因不能履行职责时，村民委员会", .option, "指定该组副组长或者一名村民代表代其履行职责"⟩, ⟨"并", .duty, "在三十日内推选产生新的村民小组组长"⟩⟩
theorem rule_3eb5c590b56d_16 (a b : Evidence) :
    review check_3eb5c590b56d_16 a b =
      (interpret check_3eb5c590b56d_16.first.mode .yes, interpret check_3eb5c590b56d_16.second.mode .yes) ↔
      (a.applies check_3eb5c590b56d_16.first = .yes ∧ a.occurrence check_3eb5c590b56d_16.first = .yes) ∧
      (b.applies check_3eb5c590b56d_16.second = .yes ∧ b.occurrence check_3eb5c590b56d_16.second = .yes) :=
  review_iff check_3eb5c590b56d_16 a b
example : tests check_3eb5c590b56d_16 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第十七条（节选）　召集村民会议，村民委员会应当提前十日将拟讨论决定的事项通知村民，同时公开征求村民的意见；遇有特殊情况的，可以临时通知村民。
同句分段核对义务与可选行为
-/
def check_3eb5c590b56d_17 : Rule :=
  ⟨⟨"召集村民会议，村民委员会", .duty, "提前十日将拟讨论决定的事项通知村民，同时公开征求村民的意见"⟩, ⟨"遇有特殊情况的，", .option, "临时通知村民"⟩⟩
theorem rule_3eb5c590b56d_17 (a b : Evidence) :
    review check_3eb5c590b56d_17 a b =
      (interpret check_3eb5c590b56d_17.first.mode .yes, interpret check_3eb5c590b56d_17.second.mode .yes) ↔
      (a.applies check_3eb5c590b56d_17.first = .yes ∧ a.occurrence check_3eb5c590b56d_17.first = .yes) ∧
      (b.applies check_3eb5c590b56d_17.second = .yes ∧ b.occurrence check_3eb5c590b56d_17.second = .yes) :=
  review_iff check_3eb5c590b56d_17 a b
example : tests check_3eb5c590b56d_17 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第二十九条（节选）　村民委员会应当设立村务公开栏，可以采用现代信息技术进行村务公开。
同句分段核对义务与可选行为
-/
def check_3eb5c590b56d_29 : Rule :=
  ⟨⟨"村民委员会", .duty, "设立村务公开栏"⟩, ⟨"", .option, "采用现代信息技术进行村务公开"⟩⟩
theorem rule_3eb5c590b56d_29 (a b : Evidence) :
    review check_3eb5c590b56d_29 a b =
      (interpret check_3eb5c590b56d_29.first.mode .yes, interpret check_3eb5c590b56d_29.second.mode .yes) ↔
      (a.applies check_3eb5c590b56d_29.first = .yes ∧ a.occurrence check_3eb5c590b56d_29.first = .yes) ∧
      (b.applies check_3eb5c590b56d_29.second = .yes ∧ b.occurrence check_3eb5c590b56d_29.second = .yes) :=
  review_iff check_3eb5c590b56d_29 a b
example : tests check_3eb5c590b56d_29 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第二十五条（节选）　低产低效的天然商品林，进行人工更新改造的，工程的设计、施工应当遵守造林技术规程，确保造林质量，林业主管部门应当加强监督和管理。
同句分段核对义务与义务
-/
def check_62b6d113b4d1_25 : Rule :=
  ⟨⟨"低产低效的天然商品林，进行人工更新改造的，工程的设计、施工", .duty, "遵守造林技术规程，确保造林质量"⟩, ⟨"林业主管部门", .duty, "加强监督和管理"⟩⟩
theorem rule_62b6d113b4d1_25 (a b : Evidence) :
    review check_62b6d113b4d1_25 a b =
      (interpret check_62b6d113b4d1_25.first.mode .yes, interpret check_62b6d113b4d1_25.second.mode .yes) ↔
      (a.applies check_62b6d113b4d1_25.first = .yes ∧ a.occurrence check_62b6d113b4d1_25.first = .yes) ∧
      (b.applies check_62b6d113b4d1_25.second = .yes ∧ b.occurrence check_62b6d113b4d1_25.second = .yes) :=
  review_iff check_62b6d113b4d1_25 a b
example : tests check_62b6d113b4d1_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第十五条（节选）　普通小学、初级中等学校应当接收视力残疾、听力残疾、言语残疾和智力残疾的儿童、少年随班就读，有条件的可以设置特殊教育班。
同句分段核对义务与可选行为
-/
def check_aabcd80cb4c1_15 : Rule :=
  ⟨⟨"普通小学、初级中等学校", .duty, "接收视力残疾、听力残疾、言语残疾和智力残疾的儿童、少年随班就读"⟩, ⟨"有条件的", .option, "设置特殊教育班"⟩⟩
theorem rule_aabcd80cb4c1_15 (a b : Evidence) :
    review check_aabcd80cb4c1_15 a b =
      (interpret check_aabcd80cb4c1_15.first.mode .yes, interpret check_aabcd80cb4c1_15.second.mode .yes) ↔
      (a.applies check_aabcd80cb4c1_15.first = .yes ∧ a.occurrence check_aabcd80cb4c1_15.first = .yes) ∧
      (b.applies check_aabcd80cb4c1_15.second = .yes ∧ b.occurrence check_aabcd80cb4c1_15.second = .yes) :=
  review_iff check_aabcd80cb4c1_15 a b
example : tests check_aabcd80cb4c1_15 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第二十一条（节选）　用人单位应当保障残疾人在招用、转正、晋级、资格鉴定、职称评定、劳动报酬、生活福利、休息休假、社会保险等方面享有同本单位其他职工平等的权利，并可以根据实际情况给予特殊照顾。
同句分段核对义务与可选行为
-/
def check_aabcd80cb4c1_21 : Rule :=
  ⟨⟨"用人单位", .duty, "保障残疾人在招用、转正、晋级、资格鉴定、职称评定、劳动报酬、生活福利、休息休假、社会保险等方面享有同本单位其他职工平等的权利"⟩, ⟨"并", .option, "根据实际情况给予特殊照顾"⟩⟩
theorem rule_aabcd80cb4c1_21 (a b : Evidence) :
    review check_aabcd80cb4c1_21 a b =
      (interpret check_aabcd80cb4c1_21.first.mode .yes, interpret check_aabcd80cb4c1_21.second.mode .yes) ↔
      (a.applies check_aabcd80cb4c1_21.first = .yes ∧ a.occurrence check_aabcd80cb4c1_21.first = .yes) ∧
      (b.applies check_aabcd80cb4c1_21.second = .yes ∧ b.occurrence check_aabcd80cb4c1_21.second = .yes) :=
  review_iff check_aabcd80cb4c1_21 a b
example : tests check_aabcd80cb4c1_21 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第二十三条（节选）　城市、残疾人较多的企业事业单位，应当建立残疾人文化体育活动场所，有条件的应当建立盲人图书室，提供有声读物和盲文版书籍。
同句分段核对义务与义务
-/
def check_aabcd80cb4c1_23 : Rule :=
  ⟨⟨"城市、残疾人较多的企业事业单位，", .duty, "建立残疾人文化体育活动场所"⟩, ⟨"有条件的", .duty, "建立盲人图书室，提供有声读物和盲文版书籍"⟩⟩
theorem rule_aabcd80cb4c1_23 (a b : Evidence) :
    review check_aabcd80cb4c1_23 a b =
      (interpret check_aabcd80cb4c1_23.first.mode .yes, interpret check_aabcd80cb4c1_23.second.mode .yes) ↔
      (a.applies check_aabcd80cb4c1_23.first = .yes ∧ a.occurrence check_aabcd80cb4c1_23.first = .yes) ∧
      (b.applies check_aabcd80cb4c1_23.second = .yes ∧ b.occurrence check_aabcd80cb4c1_23.second = .yes) :=
  review_iff check_aabcd80cb4c1_23 a b
example : tests check_aabcd80cb4c1_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第四条（节选）　自治区人民政府水行政主管部门应当每五年组织一次对本行政区域内水土流失的分布、类型、面积、危害、变化趋势以及防治等进行调查，并向社会公告调查结果，公告前应当将调查结果报国务院水行政主管部门备案。
同句分段核对义务与义务
-/
def check_02fabbaf05f7_4 : Rule :=
  ⟨⟨"自治区人民政府水行政主管部门", .duty, "每五年组织一次对本行政区域内水土流失的分布、类型、面积、危害、变化趋势以及防治等进行调查，并向社会公告调查结果"⟩, ⟨"公告前", .duty, "将调查结果报国务院水行政主管部门备案"⟩⟩
theorem rule_02fabbaf05f7_4 (a b : Evidence) :
    review check_02fabbaf05f7_4 a b =
      (interpret check_02fabbaf05f7_4.first.mode .yes, interpret check_02fabbaf05f7_4.second.mode .yes) ↔
      (a.applies check_02fabbaf05f7_4.first = .yes ∧ a.occurrence check_02fabbaf05f7_4.first = .yes) ∧
      (b.applies check_02fabbaf05f7_4.second = .yes ∧ b.occurrence check_02fabbaf05f7_4.second = .yes) :=
  review_iff check_02fabbaf05f7_4 a b
example : tests check_02fabbaf05f7_4 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第二十一条（节选）　利用水域从事旅游开发的，应当按照水功能区划的要求进行，不得降低水域使用功能。
同句分段核对义务与禁止
-/
def check_1082d7ebd9a5_21 : Rule :=
  ⟨⟨"利用水域从事旅游开发的，", .duty, "按照水功能区划的要求进行"⟩, ⟨"", .ban, "降低水域使用功能"⟩⟩
theorem rule_1082d7ebd9a5_21 (a b : Evidence) :
    review check_1082d7ebd9a5_21 a b =
      (interpret check_1082d7ebd9a5_21.first.mode .yes, interpret check_1082d7ebd9a5_21.second.mode .yes) ↔
      (a.applies check_1082d7ebd9a5_21.first = .yes ∧ a.occurrence check_1082d7ebd9a5_21.first = .yes) ∧
      (b.applies check_1082d7ebd9a5_21.second = .yes ∧ b.occurrence check_1082d7ebd9a5_21.second = .yes) :=
  review_iff check_1082d7ebd9a5_21 a b
example : tests check_1082d7ebd9a5_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第十二条（节选）　对符合养殖条件的单位和个人，县级以上人民政府及其渔业行政主管部门应当自收到申请之日起15日内完成养殖证的审核、发证工作；对不符合发证条件的，应当作出不予核发养殖证的书面决定并说明理由。
同句分段核对义务与义务
-/
def check_c58b2087891c_12 : Rule :=
  ⟨⟨"对符合养殖条件的单位和个人，县级以上人民政府及其渔业行政主管部门", .duty, "自收到申请之日起15日内完成养殖证的审核、发证工作"⟩, ⟨"对不符合发证条件的，", .duty, "作出不予核发养殖证的书面决定并说明理由"⟩⟩
theorem rule_c58b2087891c_12 (a b : Evidence) :
    review check_c58b2087891c_12 a b =
      (interpret check_c58b2087891c_12.first.mode .yes, interpret check_c58b2087891c_12.second.mode .yes) ↔
      (a.applies check_c58b2087891c_12.first = .yes ∧ a.occurrence check_c58b2087891c_12.first = .yes) ∧
      (b.applies check_c58b2087891c_12.second = .yes ∧ b.occurrence check_c58b2087891c_12.second = .yes) :=
  review_iff check_c58b2087891c_12 a b
example : tests check_c58b2087891c_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第十六条（节选）　对符合苗种生产许可证发放条件的单位和个人，县级以上人民政府渔业行政主管部门应当自收到申请之日起15日内完成苗种生产许可证的审核、发证工作；对不符合发证条件的，应当作出不予发证的书面决定并说明理由。
同句分段核对义务与义务
-/
def check_c58b2087891c_16 : Rule :=
  ⟨⟨"对符合苗种生产许可证发放条件的单位和个人，县级以上人民政府渔业行政主管部门", .duty, "自收到申请之日起15日内完成苗种生产许可证的审核、发证工作"⟩, ⟨"对不符合发证条件的，", .duty, "作出不予发证的书面决定并说明理由"⟩⟩
theorem rule_c58b2087891c_16 (a b : Evidence) :
    review check_c58b2087891c_16 a b =
      (interpret check_c58b2087891c_16.first.mode .yes, interpret check_c58b2087891c_16.second.mode .yes) ↔
      (a.applies check_c58b2087891c_16.first = .yes ∧ a.occurrence check_c58b2087891c_16.first = .yes) ∧
      (b.applies check_c58b2087891c_16.second = .yes ∧ b.occurrence check_c58b2087891c_16.second = .yes) :=
  review_iff check_c58b2087891c_16 a b
example : tests check_c58b2087891c_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第二十七条（节选）　在海洋和内陆江河干流、一级支流建造的过鱼设施、增殖站或者采取其他补救措施的具体方案，应当书面征求自治区人民政府渔业行政主管部门意见；在内陆江河二级以及二级以下支流建造的过鱼设施、增殖站或者采取其他补救措施的具体方案，应当书面征求工程所在地县级以上人民政府渔业行政主管部门意见。
同句分段核对义务与义务
-/
def check_c58b2087891c_27 : Rule :=
  ⟨⟨"在海洋和内陆江河干流、一级支流建造的过鱼设施、增殖站或者采取其他补救措施的具体方案，", .duty, "书面征求自治区人民政府渔业行政主管部门意见"⟩, ⟨"在内陆江河二级以及二级以下支流建造的过鱼设施、增殖站或者采取其他补救措施的具体方案，", .duty, "书面征求工程所在地县级以上人民政府渔业行政主管部门意见"⟩⟩
theorem rule_c58b2087891c_27 (a b : Evidence) :
    review check_c58b2087891c_27 a b =
      (interpret check_c58b2087891c_27.first.mode .yes, interpret check_c58b2087891c_27.second.mode .yes) ↔
      (a.applies check_c58b2087891c_27.first = .yes ∧ a.occurrence check_c58b2087891c_27.first = .yes) ∧
      (b.applies check_c58b2087891c_27.second = .yes ∧ b.occurrence check_c58b2087891c_27.second = .yes) :=
  review_iff check_c58b2087891c_27 a b
example : tests check_c58b2087891c_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第三十五条（节选）　在鱼、虾、蟹类产卵场、索饵场、越冬场、洄游通道和养殖场等重要渔业水体不得新建排污口，已建排污口的应当限期治理或者搬迁。
同句分段核对禁止与义务
-/
def check_c58b2087891c_35 : Rule :=
  ⟨⟨"在鱼、虾、蟹类产卵场、索饵场、越冬场、洄游通道和养殖场等重要渔业水体", .ban, "新建排污口"⟩, ⟨"已建排污口的", .duty, "限期治理或者搬迁"⟩⟩
theorem rule_c58b2087891c_35 (a b : Evidence) :
    review check_c58b2087891c_35 a b =
      (interpret check_c58b2087891c_35.first.mode .yes, interpret check_c58b2087891c_35.second.mode .yes) ↔
      (a.applies check_c58b2087891c_35.first = .yes ∧ a.occurrence check_c58b2087891c_35.first = .yes) ∧
      (b.applies check_c58b2087891c_35.second = .yes ∧ b.occurrence check_c58b2087891c_35.second = .yes) :=
  review_iff check_c58b2087891c_35 a b
example : tests check_c58b2087891c_35 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第十二条（节选）　对入住养老机构的老年人，家庭成员应当经常探望；对较长时间未探望老年人的家庭成员，家庭成员所在单位或者养老机构可以提出建议，督促其前往探望。
同句分段核对义务与可选行为
-/
def check_d3d3cafba063_12 : Rule :=
  ⟨⟨"对入住养老机构的老年人，家庭成员", .duty, "经常探望"⟩, ⟨"对较长时间未探望老年人的家庭成员，家庭成员所在单位或者养老机构", .option, "提出建议，督促其前往探望"⟩⟩
theorem rule_d3d3cafba063_12 (a b : Evidence) :
    review check_d3d3cafba063_12 a b =
      (interpret check_d3d3cafba063_12.first.mode .yes, interpret check_d3d3cafba063_12.second.mode .yes) ↔
      (a.applies check_d3d3cafba063_12.first = .yes ∧ a.occurrence check_d3d3cafba063_12.first = .yes) ∧
      (b.applies check_d3d3cafba063_12.second = .yes ∧ b.occurrence check_d3d3cafba063_12.second = .yes) :=
  review_iff check_d3d3cafba063_12 a b
example : tests check_d3d3cafba063_12 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第四十三条（节选）　金融机构应当为老年人办理业务提供便捷服务，为患病残疾、行动不便的老年人提供特需服务或者上门服务；对办理转账、汇款或者购买金融产品等业务的老年人，应当提示相应风险。
同句分段核对义务与义务
-/
def check_d3d3cafba063_43 : Rule :=
  ⟨⟨"金融机构", .duty, "为老年人办理业务提供便捷服务，为患病残疾、行动不便的老年人提供特需服务或者上门服务"⟩, ⟨"对办理转账、汇款或者购买金融产品等业务的老年人，", .duty, "提示相应风险"⟩⟩
theorem rule_d3d3cafba063_43 (a b : Evidence) :
    review check_d3d3cafba063_43 a b =
      (interpret check_d3d3cafba063_43.first.mode .yes, interpret check_d3d3cafba063_43.second.mode .yes) ↔
      (a.applies check_d3d3cafba063_43.first = .yes ∧ a.occurrence check_d3d3cafba063_43.first = .yes) ∧
      (b.applies check_d3d3cafba063_43.second = .yes ∧ b.occurrence check_d3d3cafba063_43.second = .yes) :=
  review_iff check_d3d3cafba063_43 a b
example : tests check_d3d3cafba063_43 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第四十九条（节选）　政府投资建设的各类老年人活动场所，应当向老年人免费开放，不得擅自改变用途。
同句分段核对义务与禁止
-/
def check_d3d3cafba063_49 : Rule :=
  ⟨⟨"政府投资建设的各类老年人活动场所，", .duty, "向老年人免费开放"⟩, ⟨"", .ban, "擅自改变用途"⟩⟩
theorem rule_d3d3cafba063_49 (a b : Evidence) :
    review check_d3d3cafba063_49 a b =
      (interpret check_d3d3cafba063_49.first.mode .yes, interpret check_d3d3cafba063_49.second.mode .yes) ↔
      (a.applies check_d3d3cafba063_49.first = .yes ∧ a.occurrence check_d3d3cafba063_49.first = .yes) ∧
      (b.applies check_d3d3cafba063_49.second = .yes ∧ b.occurrence check_d3d3cafba063_49.second = .yes) :=
  review_iff check_d3d3cafba063_49 a b
example : tests check_d3d3cafba063_49 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第十二条（节选）　巴马盘阳河流域县级人民政府应当指定有关部门设立举报、投诉电话，接到举报、投诉后应当及时办理。
同句分段核对义务与义务
-/
def check_43f787d9297f_12 : Rule :=
  ⟨⟨"巴马盘阳河流域县级人民政府", .duty, "指定有关部门设立举报、投诉电话"⟩, ⟨"接到举报、投诉后", .duty, "及时办理"⟩⟩
theorem rule_43f787d9297f_12 (a b : Evidence) :
    review check_43f787d9297f_12 a b =
      (interpret check_43f787d9297f_12.first.mode .yes, interpret check_43f787d9297f_12.second.mode .yes) ↔
      (a.applies check_43f787d9297f_12.first = .yes ∧ a.occurrence check_43f787d9297f_12.first = .yes) ∧
      (b.applies check_43f787d9297f_12.second = .yes ∧ b.occurrence check_43f787d9297f_12.second = .yes) :=
  review_iff check_43f787d9297f_12 a b
example : tests check_43f787d9297f_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第十五条（节选）　巴马盘阳河流域生态环境保护总体规划经批准后不得擅自修改；确需修改的，应当依照原编制和批准程序进行。
同句分段核对禁止与义务
-/
def check_43f787d9297f_15 : Rule :=
  ⟨⟨"巴马盘阳河流域生态环境保护总体规划经批准后", .ban, "擅自修改"⟩, ⟨"确需修改的，", .duty, "依照原编制和批准程序进行"⟩⟩
theorem rule_43f787d9297f_15 (a b : Evidence) :
    review check_43f787d9297f_15 a b =
      (interpret check_43f787d9297f_15.first.mode .yes, interpret check_43f787d9297f_15.second.mode .yes) ↔
      (a.applies check_43f787d9297f_15.first = .yes ∧ a.occurrence check_43f787d9297f_15.first = .yes) ∧
      (b.applies check_43f787d9297f_15.second = .yes ∧ b.occurrence check_43f787d9297f_15.second = .yes) :=
  review_iff check_43f787d9297f_15 a b
example : tests check_43f787d9297f_15 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第四十八条（节选）　巴马盘阳河流域县级人民政府及其有关主管部门应当加强对巴马盘阳河干流以及主要支流沿岸和风景区内规划的建设项目的管理，其选址、规模、造型、风格、色调等应当与周围自然景观和环境相协调。
同句分段核对义务与义务
-/
def check_43f787d9297f_48 : Rule :=
  ⟨⟨"巴马盘阳河流域县级人民政府及其有关主管部门", .duty, "加强对巴马盘阳河干流以及主要支流沿岸和风景区内规划的建设项目的管理"⟩, ⟨"其选址、规模、造型、风格、色调等", .duty, "与周围自然景观和环境相协调"⟩⟩
theorem rule_43f787d9297f_48 (a b : Evidence) :
    review check_43f787d9297f_48 a b =
      (interpret check_43f787d9297f_48.first.mode .yes, interpret check_43f787d9297f_48.second.mode .yes) ↔
      (a.applies check_43f787d9297f_48.first = .yes ∧ a.occurrence check_43f787d9297f_48.first = .yes) ∧
      (b.applies check_43f787d9297f_48.second = .yes ∧ b.occurrence check_43f787d9297f_48.second = .yes) :=
  review_iff check_43f787d9297f_48 a b
example : tests check_43f787d9297f_48 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第十一条（节选）　广播电视站不得接收、传送境外卫星电视节目，不得在转播节目中插播自办节目和广告。
同句分段核对禁止与禁止
-/
def check_8980488282e3_11 : Rule :=
  ⟨⟨"广播电视站", .ban, "接收、传送境外卫星电视节目"⟩, ⟨"", .ban, "在转播节目中插播自办节目和广告"⟩⟩
theorem rule_8980488282e3_11 (a b : Evidence) :
    review check_8980488282e3_11 a b =
      (interpret check_8980488282e3_11.first.mode .yes, interpret check_8980488282e3_11.second.mode .yes) ↔
      (a.applies check_8980488282e3_11.first = .yes ∧ a.occurrence check_8980488282e3_11.first = .yes) ∧
      (b.applies check_8980488282e3_11.second = .yes ∧ b.occurrence check_8980488282e3_11.second = .yes) :=
  review_iff check_8980488282e3_11 a b
example : tests check_8980488282e3_11 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第十八条（节选）　实行总承包或者勘察、设计、施工、设备采购单项承包的建设工程，经发包方同意，承包方可以将需要分包的工程分包给具备相应资质等级的分包方，分包后必须报发放施工许可证的行政主管部门备案。
同句分段核对可选行为与义务
-/
def check_6dcfe50c32d3_18 : Rule :=
  ⟨⟨"实行总承包或者勘察、设计、施工、设备采购单项承包的建设工程，经发包方同意，承包方", .option, "将需要分包的工程分包给具备相应资质等级的分包方"⟩, ⟨"分包后", .duty, "报发放施工许可证的行政主管部门备案"⟩⟩
theorem rule_6dcfe50c32d3_18 (a b : Evidence) :
    review check_6dcfe50c32d3_18 a b =
      (interpret check_6dcfe50c32d3_18.first.mode .yes, interpret check_6dcfe50c32d3_18.second.mode .yes) ↔
      (a.applies check_6dcfe50c32d3_18.first = .yes ∧ a.occurrence check_6dcfe50c32d3_18.first = .yes) ∧
      (b.applies check_6dcfe50c32d3_18.second = .yes ∧ b.occurrence check_6dcfe50c32d3_18.second = .yes) :=
  review_iff check_6dcfe50c32d3_18 a b
example : tests check_6dcfe50c32d3_18 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第十条（节选）　工程勘察设计单位不得允许个人或者其他单位以本单位名义承接工程勘察设计业务，不得转让、出租、出借本单位的资格证书、图签、印章。
同句分段核对禁止与禁止
-/
def check_992dd5d68951_10 : Rule :=
  ⟨⟨"工程勘察设计单位", .ban, "允许个人或者其他单位以本单位名义承接工程勘察设计业务"⟩, ⟨"", .ban, "转让、出租、出借本单位的资格证书、图签、印章"⟩⟩
theorem rule_992dd5d68951_10 (a b : Evidence) :
    review check_992dd5d68951_10 a b =
      (interpret check_992dd5d68951_10.first.mode .yes, interpret check_992dd5d68951_10.second.mode .yes) ↔
      (a.applies check_992dd5d68951_10.first = .yes ∧ a.occurrence check_992dd5d68951_10.first = .yes) ∧
      (b.applies check_992dd5d68951_10.second = .yes ∧ b.occurrence check_992dd5d68951_10.second = .yes) :=
  review_iff check_992dd5d68951_10 a b
example : tests check_992dd5d68951_10 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第十二条（节选）　建设单位应当将工程勘察设计业务发包给持有相应等级资格证书的工程勘察设计单位，不得发包给个人或者未取得资格证书、未持有相应等级资格证书的单位。
同句分段核对义务与禁止
-/
def check_992dd5d68951_12 : Rule :=
  ⟨⟨"建设单位", .duty, "将工程勘察设计业务发包给持有相应等级资格证书的工程勘察设计单位"⟩, ⟨"", .ban, "发包给个人或者未取得资格证书、未持有相应等级资格证书的单位"⟩⟩
theorem rule_992dd5d68951_12 (a b : Evidence) :
    review check_992dd5d68951_12 a b =
      (interpret check_992dd5d68951_12.first.mode .yes, interpret check_992dd5d68951_12.second.mode .yes) ↔
      (a.applies check_992dd5d68951_12.first = .yes ∧ a.occurrence check_992dd5d68951_12.first = .yes) ∧
      (b.applies check_992dd5d68951_12.second = .yes ∧ b.occurrence check_992dd5d68951_12.second = .yes) :=
  review_iff check_992dd5d68951_12 a b
example : tests check_992dd5d68951_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第二十三条（节选）　工程勘察设计单位不得推荐淘汰和不合格产品，不得指定使用特定单位的材料、构配件和设备。
同句分段核对禁止与禁止
-/
def check_992dd5d68951_23 : Rule :=
  ⟨⟨"工程勘察设计单位", .ban, "推荐淘汰和不合格产品"⟩, ⟨"", .ban, "指定使用特定单位的材料、构配件和设备"⟩⟩
theorem rule_992dd5d68951_23 (a b : Evidence) :
    review check_992dd5d68951_23 a b =
      (interpret check_992dd5d68951_23.first.mode .yes, interpret check_992dd5d68951_23.second.mode .yes) ↔
      (a.applies check_992dd5d68951_23.first = .yes ∧ a.occurrence check_992dd5d68951_23.first = .yes) ∧
      (b.applies check_992dd5d68951_23.second = .yes ∧ b.occurrence check_992dd5d68951_23.second = .yes) :=
  review_iff check_992dd5d68951_23 a b
example : tests check_992dd5d68951_23 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第十六条（节选）　监理单位在履行职责时发现影响工程质量的问题，应当及时采取措施或者报告业主处理；发现违法行为，应当报告建设行政主管部门、有关主管部门或者受委托的建设工程质量监督机构依法处理。
同句分段核对义务与义务
-/
def check_e8d6f1c2289c_16 : Rule :=
  ⟨⟨"监理单位在履行职责时发现影响工程质量的问题，", .duty, "及时采取措施或者报告业主处理"⟩, ⟨"发现违法行为，", .duty, "报告建设行政主管部门、有关主管部门或者受委托的建设工程质量监督机构依法处理"⟩⟩
theorem rule_e8d6f1c2289c_16 (a b : Evidence) :
    review check_e8d6f1c2289c_16 a b =
      (interpret check_e8d6f1c2289c_16.first.mode .yes, interpret check_e8d6f1c2289c_16.second.mode .yes) ↔
      (a.applies check_e8d6f1c2289c_16.first = .yes ∧ a.occurrence check_e8d6f1c2289c_16.first = .yes) ∧
      (b.applies check_e8d6f1c2289c_16.second = .yes ∧ b.occurrence check_e8d6f1c2289c_16.second = .yes) :=
  review_iff check_e8d6f1c2289c_16 a b
example : tests check_e8d6f1c2289c_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第二十条（节选）　因工作需要，县级以上人民政府可以批准有关部门向开发区派驻工作机构，在开发区依法设立的派驻机构应当接受开发区管理机构的组织协调，依法开展相关工作。
同句分段核对可选行为与义务
-/
def check_be749c895b3d_20 : Rule :=
  ⟨⟨"因工作需要，县级以上人民政府", .option, "批准有关部门向开发区派驻工作机构"⟩, ⟨"在开发区依法设立的派驻机构", .duty, "接受开发区管理机构的组织协调，依法开展相关工作"⟩⟩
theorem rule_be749c895b3d_20 (a b : Evidence) :
    review check_be749c895b3d_20 a b =
      (interpret check_be749c895b3d_20.first.mode .yes, interpret check_be749c895b3d_20.second.mode .yes) ↔
      (a.applies check_be749c895b3d_20.first = .yes ∧ a.occurrence check_be749c895b3d_20.first = .yes) ∧
      (b.applies check_be749c895b3d_20.second = .yes ∧ b.occurrence check_be749c895b3d_20.second = .yes) :=
  review_iff check_be749c895b3d_20 a b
example : tests check_be749c895b3d_20 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第三十八条（节选）　县级以上人民政府设立的产业扶持、科技创新、生态环境保护等专项资金应当向开发区倾斜，产业转型升级发展等各类基金项目应当优先安排在开发区。
同句分段核对义务与义务
-/
def check_be749c895b3d_38 : Rule :=
  ⟨⟨"县级以上人民政府设立的产业扶持、科技创新、生态环境保护等专项资金", .duty, "向开发区倾斜"⟩, ⟨"产业转型升级发展等各类基金项目", .duty, "优先安排在开发区"⟩⟩
theorem rule_be749c895b3d_38 (a b : Evidence) :
    review check_be749c895b3d_38 a b =
      (interpret check_be749c895b3d_38.first.mode .yes, interpret check_be749c895b3d_38.second.mode .yes) ↔
      (a.applies check_be749c895b3d_38.first = .yes ∧ a.occurrence check_be749c895b3d_38.first = .yes) ∧
      (b.applies check_be749c895b3d_38.second = .yes ∧ b.occurrence check_be749c895b3d_38.second = .yes) :=
  review_iff check_be749c895b3d_38 a b
example : tests check_be749c895b3d_38 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第二十条（节选）　新兵起运前，县级人民政府征兵办公室应当集中举行新兵入伍仪式；其所在学校、单位可以根据需要开展相关活动。
同句分段核对义务与可选行为
-/
def check_e77a4d17dba5_20 : Rule :=
  ⟨⟨"新兵起运前，县级人民政府征兵办公室", .duty, "集中举行新兵入伍仪式"⟩, ⟨"其所在学校、单位", .option, "根据需要开展相关活动"⟩⟩
theorem rule_e77a4d17dba5_20 (a b : Evidence) :
    review check_e77a4d17dba5_20 a b =
      (interpret check_e77a4d17dba5_20.first.mode .yes, interpret check_e77a4d17dba5_20.second.mode .yes) ↔
      (a.applies check_e77a4d17dba5_20.first = .yes ∧ a.occurrence check_e77a4d17dba5_20.first = .yes) ∧
      (b.applies check_e77a4d17dba5_20.second = .yes ∧ b.occurrence check_e77a4d17dba5_20.second = .yes) :=
  review_iff check_e77a4d17dba5_20 a b
example : tests check_e77a4d17dba5_20 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第二十六条（节选）　志愿者可以参与志愿服务组织开展的志愿服务活动，也可以自行依法开展志愿服务活动。
同句分段核对可选行为与可选行为
-/
def check_36cb7aec25a5_26 : Rule :=
  ⟨⟨"志愿者", .option, "参与志愿服务组织开展的志愿服务活动"⟩, ⟨"也", .option, "自行依法开展志愿服务活动"⟩⟩
theorem rule_36cb7aec25a5_26 (a b : Evidence) :
    review check_36cb7aec25a5_26 a b =
      (interpret check_36cb7aec25a5_26.first.mode .yes, interpret check_36cb7aec25a5_26.second.mode .yes) ↔
      (a.applies check_36cb7aec25a5_26.first = .yes ∧ a.occurrence check_36cb7aec25a5_26.first = .yes) ∧
      (b.applies check_36cb7aec25a5_26.second = .yes ∧ b.occurrence check_36cb7aec25a5_26.second = .yes) :=
  review_iff check_36cb7aec25a5_26 a b
example : tests check_36cb7aec25a5_26 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第二十九条（节选）　举办大型赛会或者其他大型群众性活动需要志愿服务的，举办者可以委托志愿服务组织招募志愿者，也可以通过志愿服务信息系统自行招募志愿者。
同句分段核对可选行为与可选行为
-/
def check_36cb7aec25a5_29 : Rule :=
  ⟨⟨"举办大型赛会或者其他大型群众性活动需要志愿服务的，举办者", .option, "委托志愿服务组织招募志愿者"⟩, ⟨"也", .option, "通过志愿服务信息系统自行招募志愿者"⟩⟩
theorem rule_36cb7aec25a5_29 (a b : Evidence) :
    review check_36cb7aec25a5_29 a b =
      (interpret check_36cb7aec25a5_29.first.mode .yes, interpret check_36cb7aec25a5_29.second.mode .yes) ↔
      (a.applies check_36cb7aec25a5_29.first = .yes ∧ a.occurrence check_36cb7aec25a5_29.first = .yes) ∧
      (b.applies check_36cb7aec25a5_29.second = .yes ∧ b.occurrence check_36cb7aec25a5_29.second = .yes) :=
  review_iff check_36cb7aec25a5_29 a b
example : tests check_36cb7aec25a5_29 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第三十七条（节选）　志愿服务经费应当专款专用，任何组织和个人不得私分、挪用或者侵占。
同句分段核对义务与禁止
-/
def check_36cb7aec25a5_37 : Rule :=
  ⟨⟨"志愿服务经费", .duty, "专款专用"⟩, ⟨"任何组织和个人", .ban, "私分、挪用或者侵占"⟩⟩
theorem rule_36cb7aec25a5_37 (a b : Evidence) :
    review check_36cb7aec25a5_37 a b =
      (interpret check_36cb7aec25a5_37.first.mode .yes, interpret check_36cb7aec25a5_37.second.mode .yes) ↔
      (a.applies check_36cb7aec25a5_37.first = .yes ∧ a.occurrence check_36cb7aec25a5_37.first = .yes) ∧
      (b.applies check_36cb7aec25a5_37.second = .yes ∧ b.occurrence check_36cb7aec25a5_37.second = .yes) :=
  review_iff check_36cb7aec25a5_37 a b
example : tests check_36cb7aec25a5_37 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第十八条（节选）　扶贫对象应当如实提供建档立卡所需的信息及相关材料，不得故意隐瞒或者虚报相关信息。
同句分段核对义务与禁止
-/
def check_cc06983fe49c_18 : Rule :=
  ⟨⟨"扶贫对象", .duty, "如实提供建档立卡所需的信息及相关材料"⟩, ⟨"", .ban, "故意隐瞒或者虚报相关信息"⟩⟩
theorem rule_cc06983fe49c_18 (a b : Evidence) :
    review check_cc06983fe49c_18 a b =
      (interpret check_cc06983fe49c_18.first.mode .yes, interpret check_cc06983fe49c_18.second.mode .yes) ↔
      (a.applies check_cc06983fe49c_18.first = .yes ∧ a.occurrence check_cc06983fe49c_18.first = .yes) ∧
      (b.applies check_cc06983fe49c_18.second = .yes ∧ b.occurrence check_cc06983fe49c_18.second = .yes) :=
  review_iff check_cc06983fe49c_18 a b
example : tests check_cc06983fe49c_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第五十三条（节选）　扶贫开发项目实施单位和扶贫对象应当履行实施扶贫开发项目的义务，不得弄虚作假、骗取扶贫开发项目或者资金。
同句分段核对义务与禁止
-/
def check_cc06983fe49c_53 : Rule :=
  ⟨⟨"扶贫开发项目实施单位和扶贫对象", .duty, "履行实施扶贫开发项目的义务"⟩, ⟨"", .ban, "弄虚作假、骗取扶贫开发项目或者资金"⟩⟩
theorem rule_cc06983fe49c_53 (a b : Evidence) :
    review check_cc06983fe49c_53 a b =
      (interpret check_cc06983fe49c_53.first.mode .yes, interpret check_cc06983fe49c_53.second.mode .yes) ↔
      (a.applies check_cc06983fe49c_53.first = .yes ∧ a.occurrence check_cc06983fe49c_53.first = .yes) ∧
      (b.applies check_cc06983fe49c_53.second = .yes ∧ b.occurrence check_cc06983fe49c_53.second = .yes) :=
  review_iff check_cc06983fe49c_53 a b
example : tests check_cc06983fe49c_53 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第三十六条（节选）　投资者认为行政机关及其工作人员实施的行政行为损害其合法权益的，可以依法申请行政复议或者提起行政诉讼，也可以按照本条例规定投诉举报。
同句分段核对可选行为与可选行为
-/
def check_589507efeda6_36 : Rule :=
  ⟨⟨"投资者认为行政机关及其工作人员实施的行政行为损害其合法权益的，", .option, "依法申请行政复议或者提起行政诉讼"⟩, ⟨"也", .option, "按照本条例规定投诉举报"⟩⟩
theorem rule_589507efeda6_36 (a b : Evidence) :
    review check_589507efeda6_36 a b =
      (interpret check_589507efeda6_36.first.mode .yes, interpret check_589507efeda6_36.second.mode .yes) ↔
      (a.applies check_589507efeda6_36.first = .yes ∧ a.occurrence check_589507efeda6_36.first = .yes) ∧
      (b.applies check_589507efeda6_36.second = .yes ∧ b.occurrence check_589507efeda6_36.second = .yes) :=
  review_iff check_589507efeda6_36 a b
example : tests check_589507efeda6_36 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第四十三条（节选）　开展投资项目评估（评价）,应当邀请发展改革、工业和信息化、财政、自然资源、生态环境、商务、农业农村、统计等部门以及有关专家参加，也可以委托第三方评估（评价）机构进行。
同句分段核对义务与可选行为
-/
def check_589507efeda6_43 : Rule :=
  ⟨⟨"开展投资项目评估（评价）,", .duty, "邀请发展改革、工业和信息化、财政、自然资源、生态环境、商务、农业农村、统计等部门以及有关专家参加"⟩, ⟨"也", .option, "委托第三方评估（评价）机构进行"⟩⟩
theorem rule_589507efeda6_43 (a b : Evidence) :
    review check_589507efeda6_43 a b =
      (interpret check_589507efeda6_43.first.mode .yes, interpret check_589507efeda6_43.second.mode .yes) ↔
      (a.applies check_589507efeda6_43.first = .yes ∧ a.occurrence check_589507efeda6_43.first = .yes) ∧
      (b.applies check_589507efeda6_43.second = .yes ∧ b.occurrence check_589507efeda6_43.second = .yes) :=
  review_iff check_589507efeda6_43 a b
example : tests check_589507efeda6_43 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第十七条（节选）　对不按照规定使用收据的，付款单位和个人有权拒付，财务部门不得报销。
同句分段核对权利与禁止
-/
def check_a4b86dedb239_17 : Rule :=
  ⟨⟨"对不按照规定使用收据的，付款单位和个人", .right, "拒付"⟩, ⟨"财务部门", .ban, "报销"⟩⟩
theorem rule_a4b86dedb239_17 (a b : Evidence) :
    review check_a4b86dedb239_17 a b =
      (interpret check_a4b86dedb239_17.first.mode .yes, interpret check_a4b86dedb239_17.second.mode .yes) ↔
      (a.applies check_a4b86dedb239_17.first = .yes ∧ a.occurrence check_a4b86dedb239_17.first = .yes) ∧
      (b.applies check_a4b86dedb239_17.second = .yes ∧ b.occurrence check_a4b86dedb239_17.second = .yes) :=
  review_iff check_a4b86dedb239_17 a b
example : tests check_a4b86dedb239_17 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第二十二条（节选）　对填写错误的收据，应当完整保存各联，不得擅自销毁。
同句分段核对义务与禁止
-/
def check_a4b86dedb239_22 : Rule :=
  ⟨⟨"对填写错误的收据，", .duty, "完整保存各联"⟩, ⟨"", .ban, "擅自销毁"⟩⟩
theorem rule_a4b86dedb239_22 (a b : Evidence) :
    review check_a4b86dedb239_22 a b =
      (interpret check_a4b86dedb239_22.first.mode .yes, interpret check_a4b86dedb239_22.second.mode .yes) ↔
      (a.applies check_a4b86dedb239_22.first = .yes ∧ a.occurrence check_a4b86dedb239_22.first = .yes) ∧
      (b.applies check_a4b86dedb239_22.second = .yes ∧ b.occurrence check_a4b86dedb239_22.second = .yes) :=
  review_iff check_a4b86dedb239_22 a b
example : tests check_a4b86dedb239_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第三十一条（节选）　民办非企业单位，开办咨询服务、项目评估、学术交流、办班培训等自愿有偿服务时，其提供各种服务收取的费用，应当按照规定使用税务部门监制的税务发票，不得使用自治区财政部门印（监）制的行政事业性收费收据。
同句分段核对义务与禁止
-/
def check_a4b86dedb239_31 : Rule :=
  ⟨⟨"民办非企业单位，开办咨询服务、项目评估、学术交流、办班培训等自愿有偿服务时，其提供各种服务收取的费用，", .duty, "按照规定使用税务部门监制的税务发票"⟩, ⟨"", .ban, "使用自治区财政部门印（监）制的行政事业性收费收据"⟩⟩
theorem rule_a4b86dedb239_31 (a b : Evidence) :
    review check_a4b86dedb239_31 a b =
      (interpret check_a4b86dedb239_31.first.mode .yes, interpret check_a4b86dedb239_31.second.mode .yes) ↔
      (a.applies check_a4b86dedb239_31.first = .yes ∧ a.occurrence check_a4b86dedb239_31.first = .yes) ∧
      (b.applies check_a4b86dedb239_31.second = .yes ∧ b.occurrence check_a4b86dedb239_31.second = .yes) :=
  review_iff check_a4b86dedb239_31 a b
example : tests check_a4b86dedb239_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第七条（节选）　委托其他单位征收、收取政府非税收入的，委托单位应当对受委托单位的征收、收取行为实施监督，并对该征收、收取行为的后果承担法律责任；受委托单位在委托范围内，以委托单位的名义征收、收取政府非税收入，不得再委托其他单位征收、收取。
同句分段核对义务与禁止
-/
def check_875437753adb_7 : Rule :=
  ⟨⟨"委托其他单位征收、收取政府非税收入的，委托单位", .duty, "对受委托单位的征收、收取行为实施监督，并对该征收、收取行为的后果承担法律责任"⟩, ⟨"受委托单位在委托范围内，以委托单位的名义征收、收取政府非税收入，", .ban, "再委托其他单位征收、收取"⟩⟩
theorem rule_875437753adb_7 (a b : Evidence) :
    review check_875437753adb_7 a b =
      (interpret check_875437753adb_7.first.mode .yes, interpret check_875437753adb_7.second.mode .yes) ↔
      (a.applies check_875437753adb_7.first = .yes ∧ a.occurrence check_875437753adb_7.first = .yes) ∧
      (b.applies check_875437753adb_7.second = .yes ∧ b.occurrence check_875437753adb_7.second = .yes) :=
  review_iff check_875437753adb_7 a b
example : tests check_875437753adb_7 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第六十一条（节选）　各级人民政府应当将文明行为促进工作纳入对其所属部门、单位及下级人民政府工作考核内容；上级精神文明建设工作机构可以对下级精神文明建设工作机构文明行为促进工作进行考核。
同句分段核对义务与可选行为
-/
def check_641e3d33b94c_61 : Rule :=
  ⟨⟨"各级人民政府", .duty, "将文明行为促进工作纳入对其所属部门、单位及下级人民政府工作考核内容"⟩, ⟨"上级精神文明建设工作机构", .option, "对下级精神文明建设工作机构文明行为促进工作进行考核"⟩⟩
theorem rule_641e3d33b94c_61 (a b : Evidence) :
    review check_641e3d33b94c_61 a b =
      (interpret check_641e3d33b94c_61.first.mode .yes, interpret check_641e3d33b94c_61.second.mode .yes) ↔
      (a.applies check_641e3d33b94c_61.first = .yes ∧ a.occurrence check_641e3d33b94c_61.first = .yes) ∧
      (b.applies check_641e3d33b94c_61.second = .yes ∧ b.occurrence check_641e3d33b94c_61.second = .yes) :=
  review_iff check_641e3d33b94c_61 a b
example : tests check_641e3d33b94c_61 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第十八条（节选）　进行大型基本建设工程，建设单位应当事先报请自治区人民政府文物行政部门组织从事考古发掘的单位在工程范围内有可能埋藏文物的区域进行考古调查、勘探；自治区人民政府文物行政部门认为有必要进行考古调查、勘探的中、小型建设项目，可以进行考古调查、勘探。
同句分段核对义务与可选行为
-/
def check_9a7551d8aa07_18 : Rule :=
  ⟨⟨"进行大型基本建设工程，建设单位", .duty, "事先报请自治区人民政府文物行政部门组织从事考古发掘的单位在工程范围内有可能埋藏文物的区域进行考古调查、勘探"⟩, ⟨"自治区人民政府文物行政部门认为有必要进行考古调查、勘探的中、小型建设项目，", .option, "进行考古调查、勘探"⟩⟩
theorem rule_9a7551d8aa07_18 (a b : Evidence) :
    review check_9a7551d8aa07_18 a b =
      (interpret check_9a7551d8aa07_18.first.mode .yes, interpret check_9a7551d8aa07_18.second.mode .yes) ↔
      (a.applies check_9a7551d8aa07_18.first = .yes ∧ a.occurrence check_9a7551d8aa07_18.first = .yes) ∧
      (b.applies check_9a7551d8aa07_18.second = .yes ∧ b.occurrence check_9a7551d8aa07_18.second = .yes) :=
  review_iff check_9a7551d8aa07_18 a b
example : tests check_9a7551d8aa07_18 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第二十四条（节选）　文物销售专用标识不得买卖、出租、出借、转让，不得伪造、变造。
同句分段核对禁止与禁止
-/
def check_9a7551d8aa07_24 : Rule :=
  ⟨⟨"文物销售专用标识", .ban, "买卖、出租、出借、转让"⟩, ⟨"", .ban, "伪造、变造"⟩⟩
theorem rule_9a7551d8aa07_24 (a b : Evidence) :
    review check_9a7551d8aa07_24 a b =
      (interpret check_9a7551d8aa07_24.first.mode .yes, interpret check_9a7551d8aa07_24.second.mode .yes) ↔
      (a.applies check_9a7551d8aa07_24.first = .yes ∧ a.occurrence check_9a7551d8aa07_24.first = .yes) ∧
      (b.applies check_9a7551d8aa07_24.second = .yes ∧ b.occurrence check_9a7551d8aa07_24.second = .yes) :=
  review_iff check_9a7551d8aa07_24 a b
example : tests check_9a7551d8aa07_24 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第三十七条（节选）　各级人民政府、企业事业单位、社会组织、个人可以利用不可移动文物建立博物馆、纪念馆、教育基地、旅游景点，可以利用馆藏文物举办展览、进行科学研究。
同句分段核对可选行为与可选行为
-/
def check_9a7551d8aa07_37 : Rule :=
  ⟨⟨"各级人民政府、企业事业单位、社会组织、个人", .option, "利用不可移动文物建立博物馆、纪念馆、教育基地、旅游景点"⟩, ⟨"", .option, "利用馆藏文物举办展览、进行科学研究"⟩⟩
theorem rule_9a7551d8aa07_37 (a b : Evidence) :
    review check_9a7551d8aa07_37 a b =
      (interpret check_9a7551d8aa07_37.first.mode .yes, interpret check_9a7551d8aa07_37.second.mode .yes) ↔
      (a.applies check_9a7551d8aa07_37.first = .yes ∧ a.occurrence check_9a7551d8aa07_37.first = .yes) ∧
      (b.applies check_9a7551d8aa07_37.second = .yes ∧ b.occurrence check_9a7551d8aa07_37.second = .yes) :=
  review_iff check_9a7551d8aa07_37 a b
example : tests check_9a7551d8aa07_37 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第五条（节选）　新型墙体材料的生产开发项目应当符合新型墙体材料发展规划和国家产业政策，县级以上人民政府及其有关部门应当在用地、资金等方面给予扶持。
同句分段核对义务与义务
-/
def check_e11178799758_5 : Rule :=
  ⟨⟨"新型墙体材料的生产开发项目", .duty, "符合新型墙体材料发展规划和国家产业政策"⟩, ⟨"县级以上人民政府及其有关部门", .duty, "在用地、资金等方面给予扶持"⟩⟩
theorem rule_e11178799758_5 (a b : Evidence) :
    review check_e11178799758_5 a b =
      (interpret check_e11178799758_5.first.mode .yes, interpret check_e11178799758_5.second.mode .yes) ↔
      (a.applies check_e11178799758_5.first = .yes ∧ a.occurrence check_e11178799758_5.first = .yes) ∧
      (b.applies check_e11178799758_5.second = .yes ∧ b.occurrence check_e11178799758_5.second = .yes) :=
  review_iff check_e11178799758_5 a b
example : tests check_e11178799758_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第十三条（节选）　对本条例实施前获许可生产实心粘土砖的一般纳税人，应当自本条例实施之日起按照增值税适用税率征收增值税，不得采取简易办法征收增值税。
同句分段核对义务与禁止
-/
def check_e11178799758_13 : Rule :=
  ⟨⟨"对本条例实施前获许可生产实心粘土砖的一般纳税人，", .duty, "自本条例实施之日起按照增值税适用税率征收增值税"⟩, ⟨"", .ban, "采取简易办法征收增值税"⟩⟩
theorem rule_e11178799758_13 (a b : Evidence) :
    review check_e11178799758_13 a b =
      (interpret check_e11178799758_13.first.mode .yes, interpret check_e11178799758_13.second.mode .yes) ↔
      (a.applies check_e11178799758_13.first = .yes ∧ a.occurrence check_e11178799758_13.first = .yes) ∧
      (b.applies check_e11178799758_13.second = .yes ∧ b.occurrence check_e11178799758_13.second = .yes) :=
  review_iff check_e11178799758_13 a b
example : tests check_e11178799758_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第五十条（节选）　经批准从事道路旅游客运的经营者应当在核定经营范围内从事旅游客运服务；非定线旅游客运按照旅游合同和旅游包车合同的行程安排，在车籍所在地和旅游目的地之间通行，任何单位和个人不得设置障碍。
同句分段核对义务与禁止
-/
def check_568236a136d9_50 : Rule :=
  ⟨⟨"经批准从事道路旅游客运的经营者", .duty, "在核定经营范围内从事旅游客运服务"⟩, ⟨"非定线旅游客运按照旅游合同和旅游包车合同的行程安排，在车籍所在地和旅游目的地之间通行，任何单位和个人", .ban, "设置障碍"⟩⟩
theorem rule_568236a136d9_50 (a b : Evidence) :
    review check_568236a136d9_50 a b =
      (interpret check_568236a136d9_50.first.mode .yes, interpret check_568236a136d9_50.second.mode .yes) ↔
      (a.applies check_568236a136d9_50.first = .yes ∧ a.occurrence check_568236a136d9_50.first = .yes) ∧
      (b.applies check_568236a136d9_50.second = .yes ∧ b.occurrence check_568236a136d9_50.second = .yes) :=
  review_iff check_568236a136d9_50 a b
example : tests check_568236a136d9_50 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第十三条（节选）　对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
同句分段核对义务与义务
-/
def check_94fa0fd9c1e6_13 : Rule :=
  ⟨⟨"对登记参加选举的村民名单有异议的，", .duty, "自名单公布之日起五日内向村民选举委员会申诉"⟩, ⟨"村民选举委员会", .duty, "自收到申诉之日起三日内作出处理决定，并公布处理结果"⟩⟩
theorem rule_94fa0fd9c1e6_13 (a b : Evidence) :
    review check_94fa0fd9c1e6_13 a b =
      (interpret check_94fa0fd9c1e6_13.first.mode .yes, interpret check_94fa0fd9c1e6_13.second.mode .yes) ↔
      (a.applies check_94fa0fd9c1e6_13.first = .yes ∧ a.occurrence check_94fa0fd9c1e6_13.first = .yes) ∧
      (b.applies check_94fa0fd9c1e6_13.second = .yes ∧ b.occurrence check_94fa0fd9c1e6_13.second = .yes) :=
  review_iff check_94fa0fd9c1e6_13 a b
example : tests check_94fa0fd9c1e6_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第三十四条（节选）　对外出的村民，村民委员会应当在罢免投票日前二十日内向其发出通知；在投票日不能回村参加投票的，可以事前以委托书的形式委托本村有选举权的近亲属或者其他村民投票。
同句分段核对义务与可选行为
-/
def check_94fa0fd9c1e6_34 : Rule :=
  ⟨⟨"对外出的村民，村民委员会", .duty, "在罢免投票日前二十日内向其发出通知"⟩, ⟨"在投票日不能回村参加投票的，", .option, "事前以委托书的形式委托本村有选举权的近亲属或者其他村民投票"⟩⟩
theorem rule_94fa0fd9c1e6_34 (a b : Evidence) :
    review check_94fa0fd9c1e6_34 a b =
      (interpret check_94fa0fd9c1e6_34.first.mode .yes, interpret check_94fa0fd9c1e6_34.second.mode .yes) ↔
      (a.applies check_94fa0fd9c1e6_34.first = .yes ∧ a.occurrence check_94fa0fd9c1e6_34.first = .yes) ∧
      (b.applies check_94fa0fd9c1e6_34.second = .yes ∧ b.occurrence check_94fa0fd9c1e6_34.second = .yes) :=
  review_iff check_94fa0fd9c1e6_34 a b
example : tests check_94fa0fd9c1e6_34 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第三条（节选）　自治区人民政府应当根据乡村振兴战略和林业发展需要制定林木种业发展规划并组织实施，设区的市和县级人民政府应当将林木种业发展纳入国民经济和社会发展规划。
同句分段核对义务与义务
-/
def check_a1748d8fa2ae_3 : Rule :=
  ⟨⟨"自治区人民政府", .duty, "根据乡村振兴战略和林业发展需要制定林木种业发展规划并组织实施"⟩, ⟨"设区的市和县级人民政府", .duty, "将林木种业发展纳入国民经济和社会发展规划"⟩⟩
theorem rule_a1748d8fa2ae_3 (a b : Evidence) :
    review check_a1748d8fa2ae_3 a b =
      (interpret check_a1748d8fa2ae_3.first.mode .yes, interpret check_a1748d8fa2ae_3.second.mode .yes) ↔
      (a.applies check_a1748d8fa2ae_3.first = .yes ∧ a.occurrence check_a1748d8fa2ae_3.first = .yes) ∧
      (b.applies check_a1748d8fa2ae_3.second = .yes ∧ b.occurrence check_a1748d8fa2ae_3.second = .yes) :=
  review_iff check_a1748d8fa2ae_3 a b
example : tests check_a1748d8fa2ae_3 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第十五条（节选）　县级以上国家档案馆应当依法对馆藏档案进行开放审核，档案形成单位或者移交单位应当配合开展开放审核工作。
同句分段核对义务与义务
-/
def check_067042761f6a_15 : Rule :=
  ⟨⟨"县级以上国家档案馆", .duty, "依法对馆藏档案进行开放审核"⟩, ⟨"档案形成单位或者移交单位", .duty, "配合开展开放审核工作"⟩⟩
theorem rule_067042761f6a_15 (a b : Evidence) :
    review check_067042761f6a_15 a b =
      (interpret check_067042761f6a_15.first.mode .yes, interpret check_067042761f6a_15.second.mode .yes) ↔
      (a.applies check_067042761f6a_15.first = .yes ∧ a.occurrence check_067042761f6a_15.first = .yes) ∧
      (b.applies check_067042761f6a_15.second = .yes ∧ b.occurrence check_067042761f6a_15.second = .yes) :=
  review_iff check_067042761f6a_15 a b
example : tests check_067042761f6a_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第十二条（节选）　骑楼街区重点保护区骑楼建筑修缮和外立面装饰装修，应当符合有关技术规范、质量标准和保护图则要求，不得改变骑楼建筑风格。
同句分段核对义务与禁止
-/
def check_224adb9e9170_12 : Rule :=
  ⟨⟨"骑楼街区重点保护区骑楼建筑修缮和外立面装饰装修，", .duty, "符合有关技术规范、质量标准和保护图则要求"⟩, ⟨"", .ban, "改变骑楼建筑风格"⟩⟩
theorem rule_224adb9e9170_12 (a b : Evidence) :
    review check_224adb9e9170_12 a b =
      (interpret check_224adb9e9170_12.first.mode .yes, interpret check_224adb9e9170_12.second.mode .yes) ↔
      (a.applies check_224adb9e9170_12.first = .yes ∧ a.occurrence check_224adb9e9170_12.first = .yes) ∧
      (b.applies check_224adb9e9170_12.second = .yes ∧ b.occurrence check_224adb9e9170_12.second = .yes) :=
  review_iff check_224adb9e9170_12 a b
example : tests check_224adb9e9170_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第十四条（节选）　对自愿实行火葬的，应当给予支持，他人不得干涉。
同句分段核对义务与禁止
-/
def check_357a4e09601b_14 : Rule :=
  ⟨⟨"对自愿实行火葬的，", .duty, "给予支持"⟩, ⟨"他人", .ban, "干涉"⟩⟩
theorem rule_357a4e09601b_14 (a b : Evidence) :
    review check_357a4e09601b_14 a b =
      (interpret check_357a4e09601b_14.first.mode .yes, interpret check_357a4e09601b_14.second.mode .yes) ↔
      (a.applies check_357a4e09601b_14.first = .yes ∧ a.occurrence check_357a4e09601b_14.first = .yes) ∧
      (b.applies check_357a4e09601b_14.second = .yes ∧ b.occurrence check_357a4e09601b_14.second = .yes) :=
  review_iff check_357a4e09601b_14 a b
example : tests check_357a4e09601b_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第九条（节选）　建设工程项目规划设计方案应当有民用建筑节能设计专篇；大型公共建筑建设工程设计方案应当有民用建筑节能设计专题报告。
同句分段核对义务与义务
-/
def check_bc71b5b9cbe7_9 : Rule :=
  ⟨⟨"建设工程项目规划设计方案", .duty, "有民用建筑节能设计专篇"⟩, ⟨"大型公共建筑建设工程设计方案", .duty, "有民用建筑节能设计专题报告"⟩⟩
theorem rule_bc71b5b9cbe7_9 (a b : Evidence) :
    review check_bc71b5b9cbe7_9 a b =
      (interpret check_bc71b5b9cbe7_9.first.mode .yes, interpret check_bc71b5b9cbe7_9.second.mode .yes) ↔
      (a.applies check_bc71b5b9cbe7_9.first = .yes ∧ a.occurrence check_bc71b5b9cbe7_9.first = .yes) ∧
      (b.applies check_bc71b5b9cbe7_9.second = .yes ∧ b.occurrence check_bc71b5b9cbe7_9.second = .yes) :=
  review_iff check_bc71b5b9cbe7_9 a b
example : tests check_bc71b5b9cbe7_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第二十五条（节选）　各级人民政府应当保护水能资源开发利用项目业主的合法权益，任何单位和个人不得非法干扰其正常生产运行。
同句分段核对义务与禁止
-/
def check_dcc5af0d7460_25 : Rule :=
  ⟨⟨"各级人民政府", .duty, "保护水能资源开发利用项目业主的合法权益"⟩, ⟨"任何单位和个人", .ban, "非法干扰其正常生产运行"⟩⟩
theorem rule_dcc5af0d7460_25 (a b : Evidence) :
    review check_dcc5af0d7460_25 a b =
      (interpret check_dcc5af0d7460_25.first.mode .yes, interpret check_dcc5af0d7460_25.second.mode .yes) ↔
      (a.applies check_dcc5af0d7460_25.first = .yes ∧ a.occurrence check_dcc5af0d7460_25.first = .yes) ∧
      (b.applies check_dcc5af0d7460_25.second = .yes ∧ b.occurrence check_dcc5af0d7460_25.second = .yes) :=
  review_iff check_dcc5af0d7460_25 a b
example : tests check_dcc5af0d7460_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第十九条（节选）　对依照本规定第十八条规定建设的工程设施，河道主管机关有权依法检查；河道主管机关检查时，被检查者应当如实提供有关情况和资料。
同句分段核对权利与义务
-/
def check_43bbf5a33ccd_19 : Rule :=
  ⟨⟨"对依照本规定第十八条规定建设的工程设施，河道主管机关", .right, "依法检查"⟩, ⟨"河道主管机关检查时，被检查者", .duty, "如实提供有关情况和资料"⟩⟩
theorem rule_43bbf5a33ccd_19 (a b : Evidence) :
    review check_43bbf5a33ccd_19 a b =
      (interpret check_43bbf5a33ccd_19.first.mode .yes, interpret check_43bbf5a33ccd_19.second.mode .yes) ↔
      (a.applies check_43bbf5a33ccd_19.first = .yes ∧ a.occurrence check_43bbf5a33ccd_19.first = .yes) ∧
      (b.applies check_43bbf5a33ccd_19.second = .yes ∧ b.occurrence check_43bbf5a33ccd_19.second = .yes) :=
  review_iff check_43bbf5a33ccd_19 a b
example : tests check_43bbf5a33ccd_19 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第二十七条（节选）　法律援助机构应当自收到法律援助人员提交材料之日起三十日内进行审查，对符合要求的应当按照有关规定及时向法律援助人员支付法律援助补贴并归档管理。
同句分段核对义务与义务
-/
def check_0418f6275e43_27 : Rule :=
  ⟨⟨"法律援助机构", .duty, "自收到法律援助人员提交材料之日起三十日内进行审查"⟩, ⟨"对符合要求的", .duty, "按照有关规定及时向法律援助人员支付法律援助补贴并归档管理"⟩⟩
theorem rule_0418f6275e43_27 (a b : Evidence) :
    review check_0418f6275e43_27 a b =
      (interpret check_0418f6275e43_27.first.mode .yes, interpret check_0418f6275e43_27.second.mode .yes) ↔
      (a.applies check_0418f6275e43_27.first = .yes ∧ a.occurrence check_0418f6275e43_27.first = .yes) ∧
      (b.applies check_0418f6275e43_27.second = .yes ∧ b.occurrence check_0418f6275e43_27.second = .yes) :=
  review_iff check_0418f6275e43_27 a b
example : tests check_0418f6275e43_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第三十八条（节选）　少数民族聚居地区开展法治宣传教育应当使用国家通用语言文字，根据实际需要也可以使用当地通用少数民族语言文字。
同句分段核对义务与可选行为
-/
def check_577d70d66d58_38 : Rule :=
  ⟨⟨"少数民族聚居地区开展法治宣传教育", .duty, "使用国家通用语言文字"⟩, ⟨"根据实际需要也", .option, "使用当地通用少数民族语言文字"⟩⟩
theorem rule_577d70d66d58_38 (a b : Evidence) :
    review check_577d70d66d58_38 a b =
      (interpret check_577d70d66d58_38.first.mode .yes, interpret check_577d70d66d58_38.second.mode .yes) ↔
      (a.applies check_577d70d66d58_38.first = .yes ∧ a.occurrence check_577d70d66d58_38.first = .yes) ∧
      (b.applies check_577d70d66d58_38.second = .yes ∧ b.occurrence check_577d70d66d58_38.second = .yes) :=
  review_iff check_577d70d66d58_38 a b
example : tests check_577d70d66d58_38 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第二十条（节选）　受气象、海况、技术状况等客观条件限制，致使海上搜寻救助特定行动无法进行的，负责指挥的海上搜寻救助机构可以决定海上搜寻救助特定行动中止；如获得新的信息或者认为需要，可以恢复海上搜寻救助特定行动。
同句分段核对可选行为与可选行为
-/
def check_2042e8c3318b_20 : Rule :=
  ⟨⟨"受气象、海况、技术状况等客观条件限制，致使海上搜寻救助特定行动无法进行的，负责指挥的海上搜寻救助机构", .option, "决定海上搜寻救助特定行动中止"⟩, ⟨"如获得新的信息或者认为需要，", .option, "恢复海上搜寻救助特定行动"⟩⟩
theorem rule_2042e8c3318b_20 (a b : Evidence) :
    review check_2042e8c3318b_20 a b =
      (interpret check_2042e8c3318b_20.first.mode .yes, interpret check_2042e8c3318b_20.second.mode .yes) ↔
      (a.applies check_2042e8c3318b_20.first = .yes ∧ a.occurrence check_2042e8c3318b_20.first = .yes) ∧
      (b.applies check_2042e8c3318b_20.second = .yes ∧ b.occurrence check_2042e8c3318b_20.second = .yes) :=
  review_iff check_2042e8c3318b_20 a b
example : tests check_2042e8c3318b_20 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第十一条（节选）　养殖、交通、旅游等行业规划涉及海域使用的，应当符合海洋功能区划；近岸海域环境功能区划应当符合海洋功能区划。
同句分段核对义务与义务
-/
def check_ed6d36e39005_11 : Rule :=
  ⟨⟨"养殖、交通、旅游等行业规划涉及海域使用的，", .duty, "符合海洋功能区划"⟩, ⟨"近岸海域环境功能区划", .duty, "符合海洋功能区划"⟩⟩
theorem rule_ed6d36e39005_11 (a b : Evidence) :
    review check_ed6d36e39005_11 a b =
      (interpret check_ed6d36e39005_11.first.mode .yes, interpret check_ed6d36e39005_11.second.mode .yes) ↔
      (a.applies check_ed6d36e39005_11.first = .yes ∧ a.occurrence check_ed6d36e39005_11.first = .yes) ∧
      (b.applies check_ed6d36e39005_11.second = .yes ∧ b.occurrence check_ed6d36e39005_11.second = .yes) :=
  review_iff check_ed6d36e39005_11 a b
example : tests check_ed6d36e39005_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第二十八条（节选）　任何单位和个人未经批准不得占有和使用海域，不得伪造、变造资信证明等申请材料骗取海域使用权。
同句分段核对禁止与禁止
-/
def check_ed6d36e39005_28 : Rule :=
  ⟨⟨"任何单位和个人未经批准", .ban, "占有和使用海域"⟩, ⟨"", .ban, "伪造、变造资信证明等申请材料骗取海域使用权"⟩⟩
theorem rule_ed6d36e39005_28 (a b : Evidence) :
    review check_ed6d36e39005_28 a b =
      (interpret check_ed6d36e39005_28.first.mode .yes, interpret check_ed6d36e39005_28.second.mode .yes) ↔
      (a.applies check_ed6d36e39005_28.first = .yes ∧ a.occurrence check_ed6d36e39005_28.first = .yes) ∧
      (b.applies check_ed6d36e39005_28.second = .yes ∧ b.occurrence check_ed6d36e39005_28.second = .yes) :=
  review_iff check_ed6d36e39005_28 a b
example : tests check_ed6d36e39005_28 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第二十条（节选）　经依法批准在海岸、海域采挖砂石的单位和个人，应当在沿海县级以上人民政府划定的区域内进行，并采取必要的生态保护和安全措施，不得危及海岸、码头、航道、跨海桥梁、临海公路、海堤、海底管线等的安全。
同句分段核对义务与禁止
-/
def check_14f0bb271a82_20 : Rule :=
  ⟨⟨"经依法批准在海岸、海域采挖砂石的单位和个人，", .duty, "在沿海县级以上人民政府划定的区域内进行，并采取必要的生态保护和安全措施"⟩, ⟨"", .ban, "危及海岸、码头、航道、跨海桥梁、临海公路、海堤、海底管线等的安全"⟩⟩
theorem rule_14f0bb271a82_20 (a b : Evidence) :
    review check_14f0bb271a82_20 a b =
      (interpret check_14f0bb271a82_20.first.mode .yes, interpret check_14f0bb271a82_20.second.mode .yes) ↔
      (a.applies check_14f0bb271a82_20.first = .yes ∧ a.occurrence check_14f0bb271a82_20.first = .yes) ∧
      (b.applies check_14f0bb271a82_20.second = .yes ∧ b.occurrence check_14f0bb271a82_20.second = .yes) :=
  review_iff check_14f0bb271a82_20 a b
example : tests check_14f0bb271a82_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第二十九条（节选）　沿海县级以上人民政府依法征收的排污费、倾倒费，应当用于海洋环境污染的整治，不得挪作他用。
同句分段核对义务与禁止
-/
def check_14f0bb271a82_29 : Rule :=
  ⟨⟨"沿海县级以上人民政府依法征收的排污费、倾倒费，", .duty, "用于海洋环境污染的整治"⟩, ⟨"", .ban, "挪作他用"⟩⟩
theorem rule_14f0bb271a82_29 (a b : Evidence) :
    review check_14f0bb271a82_29 a b =
      (interpret check_14f0bb271a82_29.first.mode .yes, interpret check_14f0bb271a82_29.second.mode .yes) ↔
      (a.applies check_14f0bb271a82_29.first = .yes ∧ a.occurrence check_14f0bb271a82_29.first = .yes) ∧
      (b.applies check_14f0bb271a82_29.second = .yes ∧ b.occurrence check_14f0bb271a82_29.second = .yes) :=
  review_iff check_14f0bb271a82_29 a b
example : tests check_14f0bb271a82_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第三十七条（节选）　沿海县级以上人民政府环境保护、海洋行政主管部门在批准海岸工程、海洋工程环境影响评价文件前，应当征求渔业行政主管部门和海事管理机构的意见；必要时，可以举行听证会。
同句分段核对义务与可选行为
-/
def check_14f0bb271a82_37 : Rule :=
  ⟨⟨"沿海县级以上人民政府环境保护、海洋行政主管部门在批准海岸工程、海洋工程环境影响评价文件前，", .duty, "征求渔业行政主管部门和海事管理机构的意见"⟩, ⟨"必要时，", .option, "举行听证会"⟩⟩
theorem rule_14f0bb271a82_37 (a b : Evidence) :
    review check_14f0bb271a82_37 a b =
      (interpret check_14f0bb271a82_37.first.mode .yes, interpret check_14f0bb271a82_37.second.mode .yes) ↔
      (a.applies check_14f0bb271a82_37.first = .yes ∧ a.occurrence check_14f0bb271a82_37.first = .yes) ∧
      (b.applies check_14f0bb271a82_37.second = .yes ∧ b.occurrence check_14f0bb271a82_37.second = .yes) :=
  review_iff check_14f0bb271a82_37 a b
example : tests check_14f0bb271a82_37 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第十七条（节选）　消费者要求经营者提供原产地证明、收费清单的，经营者应当提供，不得拒绝。
同句分段核对义务与禁止
-/
def check_806d2f66e240_17 : Rule :=
  ⟨⟨"消费者要求经营者提供原产地证明、收费清单的，经营者", .duty, "提供"⟩, ⟨"", .ban, "拒绝"⟩⟩
theorem rule_806d2f66e240_17 (a b : Evidence) :
    review check_806d2f66e240_17 a b =
      (interpret check_806d2f66e240_17.first.mode .yes, interpret check_806d2f66e240_17.second.mode .yes) ↔
      (a.applies check_806d2f66e240_17.first = .yes ∧ a.occurrence check_806d2f66e240_17.first = .yes) ∧
      (b.applies check_806d2f66e240_17.second = .yes ∧ b.occurrence check_806d2f66e240_17.second = .yes) :=
  review_iff check_806d2f66e240_17 a b
example : tests check_806d2f66e240_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第二十二条（节选）　经营者因其提供商品或者服务不符合质量要求依法承担退货、退还货款或者服务费用责任时，不得要求消费者退还奖品、赠品，不得将奖品、赠品、免费服务等折价抵扣退款。
同句分段核对禁止与禁止
-/
def check_806d2f66e240_22 : Rule :=
  ⟨⟨"经营者因其提供商品或者服务不符合质量要求依法承担退货、退还货款或者服务费用责任时，", .ban, "要求消费者退还奖品、赠品"⟩, ⟨"", .ban, "将奖品、赠品、免费服务等折价抵扣退款"⟩⟩
theorem rule_806d2f66e240_22 (a b : Evidence) :
    review check_806d2f66e240_22 a b =
      (interpret check_806d2f66e240_22.first.mode .yes, interpret check_806d2f66e240_22.second.mode .yes) ↔
      (a.applies check_806d2f66e240_22.first = .yes ∧ a.occurrence check_806d2f66e240_22.first = .yes) ∧
      (b.applies check_806d2f66e240_22.second = .yes ∧ b.occurrence check_806d2f66e240_22.second = .yes) :=
  review_iff check_806d2f66e240_22 a b
example : tests check_806d2f66e240_22 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第三十一条（节选）　经营者提供装饰装修材料或者设备的，还应当在合同中约定材料或者设备的名称、规格、环保和安全指标、等级、价格等，材料应当经消费者认可。
同句分段核对义务与义务
-/
def check_806d2f66e240_31 : Rule :=
  ⟨⟨"经营者提供装饰装修材料或者设备的，还", .duty, "在合同中约定材料或者设备的名称、规格、环保和安全指标、等级、价格等"⟩, ⟨"材料", .duty, "经消费者认可"⟩⟩
theorem rule_806d2f66e240_31 (a b : Evidence) :
    review check_806d2f66e240_31 a b =
      (interpret check_806d2f66e240_31.first.mode .yes, interpret check_806d2f66e240_31.second.mode .yes) ↔
      (a.applies check_806d2f66e240_31.first = .yes ∧ a.occurrence check_806d2f66e240_31.first = .yes) ∧
      (b.applies check_806d2f66e240_31.second = .yes ∧ b.occurrence check_806d2f66e240_31.second = .yes) :=
  review_iff check_806d2f66e240_31 a b
example : tests check_806d2f66e240_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第三十五条（节选）　经营者提供服务后，照片、底片、磁带、磁卡、存储卡及其存储的数据资料等，应当交付消费者，不得自行保留和擅自传播、使用。
同句分段核对义务与禁止
-/
def check_806d2f66e240_35 : Rule :=
  ⟨⟨"经营者提供服务后，照片、底片、磁带、磁卡、存储卡及其存储的数据资料等，", .duty, "交付消费者"⟩, ⟨"", .ban, "自行保留和擅自传播、使用"⟩⟩
theorem rule_806d2f66e240_35 (a b : Evidence) :
    review check_806d2f66e240_35 a b =
      (interpret check_806d2f66e240_35.first.mode .yes, interpret check_806d2f66e240_35.second.mode .yes) ↔
      (a.applies check_806d2f66e240_35.first = .yes ∧ a.occurrence check_806d2f66e240_35.first = .yes) ∧
      (b.applies check_806d2f66e240_35.second = .yes ∧ b.occurrence check_806d2f66e240_35.second = .yes) :=
  review_iff check_806d2f66e240_35 a b
example : tests check_806d2f66e240_35 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第三十六条（节选）　安排旅游购物的，应当在合同中明确规定购物的地点、次数、时限，不得强制消费者购物。
同句分段核对义务与禁止
-/
def check_806d2f66e240_36 : Rule :=
  ⟨⟨"安排旅游购物的，", .duty, "在合同中明确规定购物的地点、次数、时限"⟩, ⟨"", .ban, "强制消费者购物"⟩⟩
theorem rule_806d2f66e240_36 (a b : Evidence) :
    review check_806d2f66e240_36 a b =
      (interpret check_806d2f66e240_36.first.mode .yes, interpret check_806d2f66e240_36.second.mode .yes) ↔
      (a.applies check_806d2f66e240_36.first = .yes ∧ a.occurrence check_806d2f66e240_36.first = .yes) ∧
      (b.applies check_806d2f66e240_36.second = .yes ∧ b.occurrence check_806d2f66e240_36.second = .yes) :=
  review_iff check_806d2f66e240_36 a b
example : tests check_806d2f66e240_36 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第四十三条（节选）　汽车经营者不得强制消费者购买、使用其配套产品和相关服务，不得限制、指定保险公司和强制购买保险险种。
同句分段核对禁止与禁止
-/
def check_806d2f66e240_43 : Rule :=
  ⟨⟨"汽车经营者", .ban, "强制消费者购买、使用其配套产品和相关服务"⟩, ⟨"", .ban, "限制、指定保险公司和强制购买保险险种"⟩⟩
theorem rule_806d2f66e240_43 (a b : Evidence) :
    review check_806d2f66e240_43 a b =
      (interpret check_806d2f66e240_43.first.mode .yes, interpret check_806d2f66e240_43.second.mode .yes) ↔
      (a.applies check_806d2f66e240_43.first = .yes ∧ a.occurrence check_806d2f66e240_43.first = .yes) ∧
      (b.applies check_806d2f66e240_43.second = .yes ∧ b.occurrence check_806d2f66e240_43.second = .yes) :=
  review_iff check_806d2f66e240_43 a b
example : tests check_806d2f66e240_43 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第六条（节选）　渔港范围一经确定，其性质和功能不得随意改变，任何单位和个人不得侵占。
同句分段核对禁止与禁止
-/
def check_ea0fab5e7bb2_6 : Rule :=
  ⟨⟨"渔港范围一经确定，其性质和功能", .ban, "随意改变"⟩, ⟨"任何单位和个人", .ban, "侵占"⟩⟩
theorem rule_ea0fab5e7bb2_6 (a b : Evidence) :
    review check_ea0fab5e7bb2_6 a b =
      (interpret check_ea0fab5e7bb2_6.first.mode .yes, interpret check_ea0fab5e7bb2_6.second.mode .yes) ↔
      (a.applies check_ea0fab5e7bb2_6.first = .yes ∧ a.occurrence check_ea0fab5e7bb2_6.first = .yes) ∧
      (b.applies check_ea0fab5e7bb2_6.second = .yes ∧ b.occurrence check_ea0fab5e7bb2_6.second = .yes) :=
  review_iff check_ea0fab5e7bb2_6 a b
example : tests check_ea0fab5e7bb2_6 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第十五条（节选）　港口岸线使用人应当按照批准的范围和用途使用港口岸线，不得擅自改变港口岸线的使用范围和使用功能。
同句分段核对义务与禁止
-/
def check_e68db408a5d3_15 : Rule :=
  ⟨⟨"港口岸线使用人", .duty, "按照批准的范围和用途使用港口岸线"⟩, ⟨"", .ban, "擅自改变港口岸线的使用范围和使用功能"⟩⟩
theorem rule_e68db408a5d3_15 (a b : Evidence) :
    review check_e68db408a5d3_15 a b =
      (interpret check_e68db408a5d3_15.first.mode .yes, interpret check_e68db408a5d3_15.second.mode .yes) ↔
      (a.applies check_e68db408a5d3_15.first = .yes ∧ a.occurrence check_e68db408a5d3_15.first = .yes) ∧
      (b.applies check_e68db408a5d3_15.second = .yes ∧ b.occurrence check_e68db408a5d3_15.second = .yes) :=
  review_iff check_e68db408a5d3_15 a b
example : tests check_e68db408a5d3_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第三十五条（节选）　引航机构应当依法取得资质，引航员应当持有有效引航适任证书。
同句分段核对义务与义务
-/
def check_e68db408a5d3_35 : Rule :=
  ⟨⟨"引航机构", .duty, "依法取得资质"⟩, ⟨"引航员", .duty, "持有有效引航适任证书"⟩⟩
theorem rule_e68db408a5d3_35 (a b : Evidence) :
    review check_e68db408a5d3_35 a b =
      (interpret check_e68db408a5d3_35.first.mode .yes, interpret check_e68db408a5d3_35.second.mode .yes) ↔
      (a.applies check_e68db408a5d3_35.first = .yes ∧ a.occurrence check_e68db408a5d3_35.first = .yes) ∧
      (b.applies check_e68db408a5d3_35.second = .yes ∧ b.occurrence check_e68db408a5d3_35.second = .yes) :=
  review_iff check_e68db408a5d3_35 a b
example : tests check_e68db408a5d3_35 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第三十七条（节选）　港口行政管理部门的监督检查人员依法实施监督检查时，有权向被检查单位和有关人员了解有关情况，并可以查阅、复制有关资料。
同句分段核对权利与可选行为
-/
def check_e68db408a5d3_37 : Rule :=
  ⟨⟨"港口行政管理部门的监督检查人员依法实施监督检查时，", .right, "向被检查单位和有关人员了解有关情况"⟩, ⟨"并", .option, "查阅、复制有关资料"⟩⟩
theorem rule_e68db408a5d3_37 (a b : Evidence) :
    review check_e68db408a5d3_37 a b =
      (interpret check_e68db408a5d3_37.first.mode .yes, interpret check_e68db408a5d3_37.second.mode .yes) ↔
      (a.applies check_e68db408a5d3_37.first = .yes ∧ a.occurrence check_e68db408a5d3_37.first = .yes) ∧
      (b.applies check_e68db408a5d3_37.second = .yes ∧ b.occurrence check_e68db408a5d3_37.second = .yes) :=
  review_iff check_e68db408a5d3_37 a b
example : tests check_e68db408a5d3_37 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第三十二条（节选）　工程建设确需占用列入湿地名录湿地的，建设单位应当制定相应的湿地保护方案，建设项目的环境影响评价文件应当包括湿地生态功能影响评价。
同句分段核对义务与义务
-/
def check_36065208b626_32 : Rule :=
  ⟨⟨"工程建设确需占用列入湿地名录湿地的，建设单位", .duty, "制定相应的湿地保护方案"⟩, ⟨"建设项目的环境影响评价文件", .duty, "包括湿地生态功能影响评价"⟩⟩
theorem rule_36065208b626_32 (a b : Evidence) :
    review check_36065208b626_32 a b =
      (interpret check_36065208b626_32.first.mode .yes, interpret check_36065208b626_32.second.mode .yes) ↔
      (a.applies check_36065208b626_32.first = .yes ∧ a.occurrence check_36065208b626_32.first = .yes) ∧
      (b.applies check_36065208b626_32.second = .yes ∧ b.occurrence check_36065208b626_32.second = .yes) :=
  review_iff check_36065208b626_32 a b
example : tests check_36065208b626_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第三十三条（节选）　经批准临时占用湿地的，不得修筑永久性建筑物或者构筑物，不得损害湿地生态系统的基本功能。
同句分段核对禁止与禁止
-/
def check_36065208b626_33 : Rule :=
  ⟨⟨"经批准临时占用湿地的，", .ban, "修筑永久性建筑物或者构筑物"⟩, ⟨"", .ban, "损害湿地生态系统的基本功能"⟩⟩
theorem rule_36065208b626_33 (a b : Evidence) :
    review check_36065208b626_33 a b =
      (interpret check_36065208b626_33.first.mode .yes, interpret check_36065208b626_33.second.mode .yes) ↔
      (a.applies check_36065208b626_33.first = .yes ∧ a.occurrence check_36065208b626_33.first = .yes) ∧
      (b.applies check_36065208b626_33.second = .yes ∧ b.occurrence check_36065208b626_33.second = .yes) :=
  review_iff check_36065208b626_33 a b
example : tests check_36065208b626_33 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第十二条（节选）　漓江流域生态环境保护总体规划报送审批前，应当征求自治区有关部门、有关专家和公众的意见，经批准后应当及时向社会公布。
同句分段核对义务与义务
-/
def check_7f50d9566151_12 : Rule :=
  ⟨⟨"漓江流域生态环境保护总体规划报送审批前，", .duty, "征求自治区有关部门、有关专家和公众的意见"⟩, ⟨"经批准后", .duty, "及时向社会公布"⟩⟩
theorem rule_7f50d9566151_12 (a b : Evidence) :
    review check_7f50d9566151_12 a b =
      (interpret check_7f50d9566151_12.first.mode .yes, interpret check_7f50d9566151_12.second.mode .yes) ↔
      (a.applies check_7f50d9566151_12.first = .yes ∧ a.occurrence check_7f50d9566151_12.first = .yes) ∧
      (b.applies check_7f50d9566151_12.second = .yes ∧ b.occurrence check_7f50d9566151_12.second = .yes) :=
  review_iff check_7f50d9566151_12 a b
example : tests check_7f50d9566151_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第三十二条（节选）　乡镇、村庄、农（林）场应当建设污水处理设施，其生活污水和生产污水不得直接排入河流。
同句分段核对义务与禁止
-/
def check_7f50d9566151_32 : Rule :=
  ⟨⟨"乡镇、村庄、农（林）场", .duty, "建设污水处理设施"⟩, ⟨"其生活污水和生产污水", .ban, "直接排入河流"⟩⟩
theorem rule_7f50d9566151_32 (a b : Evidence) :
    review check_7f50d9566151_32 a b =
      (interpret check_7f50d9566151_32.first.mode .yes, interpret check_7f50d9566151_32.second.mode .yes) ↔
      (a.applies check_7f50d9566151_32.first = .yes ∧ a.occurrence check_7f50d9566151_32.first = .yes) ∧
      (b.applies check_7f50d9566151_32.second = .yes ∧ b.occurrence check_7f50d9566151_32.second = .yes) :=
  review_iff check_7f50d9566151_32 a b
example : tests check_7f50d9566151_32 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第四十四条（节选）　任何单位和个人不得毁损、刻画风景名胜区的植被或者砍伐风景林木；因景区建设、林木更新、景观安全需要砍伐的，应当办理批准手续后方可进行。
同句分段核对禁止与义务
-/
def check_7f50d9566151_44 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "毁损、刻画风景名胜区的植被或者砍伐风景林木"⟩, ⟨"因景区建设、林木更新、景观安全需要砍伐的，", .duty, "办理批准手续后方可进行"⟩⟩
theorem rule_7f50d9566151_44 (a b : Evidence) :
    review check_7f50d9566151_44 a b =
      (interpret check_7f50d9566151_44.first.mode .yes, interpret check_7f50d9566151_44.second.mode .yes) ↔
      (a.applies check_7f50d9566151_44.first = .yes ∧ a.occurrence check_7f50d9566151_44.first = .yes) ∧
      (b.applies check_7f50d9566151_44.second = .yes ∧ b.occurrence check_7f50d9566151_44.second = .yes) :=
  review_iff check_7f50d9566151_44 a b
example : tests check_7f50d9566151_44 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第五十二条（节选）　经批准在漓江流域生态环境保护范围内从事修路、水利和电力工程等作业的，应当采取有效措施保护景物及周围的林木、植物、水体、地貌，不得造成污染和破坏。
同句分段核对义务与禁止
-/
def check_7f50d9566151_52 : Rule :=
  ⟨⟨"经批准在漓江流域生态环境保护范围内从事修路、水利和电力工程等作业的，", .duty, "采取有效措施保护景物及周围的林木、植物、水体、地貌"⟩, ⟨"", .ban, "造成污染和破坏"⟩⟩
theorem rule_7f50d9566151_52 (a b : Evidence) :
    review check_7f50d9566151_52 a b =
      (interpret check_7f50d9566151_52.first.mode .yes, interpret check_7f50d9566151_52.second.mode .yes) ↔
      (a.applies check_7f50d9566151_52.first = .yes ∧ a.occurrence check_7f50d9566151_52.first = .yes) ∧
      (b.applies check_7f50d9566151_52.second = .yes ∧ b.occurrence check_7f50d9566151_52.second = .yes) :=
  review_iff check_7f50d9566151_52 a b
example : tests check_7f50d9566151_52 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第五十九条（节选）　游船码头应当建设回收船舶污染物并实施无害化处理的设施；对船舶污染物应当委托有资质的污染物接收单位处理。
同句分段核对义务与义务
-/
def check_7f50d9566151_59 : Rule :=
  ⟨⟨"游船码头", .duty, "建设回收船舶污染物并实施无害化处理的设施"⟩, ⟨"对船舶污染物", .duty, "委托有资质的污染物接收单位处理"⟩⟩
theorem rule_7f50d9566151_59 (a b : Evidence) :
    review check_7f50d9566151_59 a b =
      (interpret check_7f50d9566151_59.first.mode .yes, interpret check_7f50d9566151_59.second.mode .yes) ↔
      (a.applies check_7f50d9566151_59.first = .yes ∧ a.occurrence check_7f50d9566151_59.first = .yes) ∧
      (b.applies check_7f50d9566151_59.second = .yes ∧ b.occurrence check_7f50d9566151_59.second = .yes) :=
  review_iff check_7f50d9566151_59 a b
example : tests check_7f50d9566151_59 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第六十六条（节选）　有关部门应当设立、公布举报电话，接到举报应当及时处理。
同句分段核对义务与义务
-/
def check_7f50d9566151_66 : Rule :=
  ⟨⟨"有关部门", .duty, "设立、公布举报电话"⟩, ⟨"接到举报", .duty, "及时处理"⟩⟩
theorem rule_7f50d9566151_66 (a b : Evidence) :
    review check_7f50d9566151_66 a b =
      (interpret check_7f50d9566151_66.first.mode .yes, interpret check_7f50d9566151_66.second.mode .yes) ↔
      (a.applies check_7f50d9566151_66.first = .yes ∧ a.occurrence check_7f50d9566151_66.first = .yes) ∧
      (b.applies check_7f50d9566151_66.second = .yes ∧ b.occurrence check_7f50d9566151_66.second = .yes) :=
  review_iff check_7f50d9566151_66 a b
example : tests check_7f50d9566151_66 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第十一条（节选）　对烟叶种植者按照烟叶种植收购合同约定的种植面积生产的烟叶，烟草公司及其委托单位应当按照国家规定的收购标准和合同约定的收购价格全部收购，不得抬级抬价或者压级压价收购。
同句分段核对义务与禁止
-/
def check_4d61dcf6cbba_11 : Rule :=
  ⟨⟨"对烟叶种植者按照烟叶种植收购合同约定的种植面积生产的烟叶，烟草公司及其委托单位", .duty, "按照国家规定的收购标准和合同约定的收购价格全部收购"⟩, ⟨"", .ban, "抬级抬价或者压级压价收购"⟩⟩
theorem rule_4d61dcf6cbba_11 (a b : Evidence) :
    review check_4d61dcf6cbba_11 a b =
      (interpret check_4d61dcf6cbba_11.first.mode .yes, interpret check_4d61dcf6cbba_11.second.mode .yes) ↔
      (a.applies check_4d61dcf6cbba_11.first = .yes ∧ a.occurrence check_4d61dcf6cbba_11.first = .yes) ∧
      (b.applies check_4d61dcf6cbba_11.second = .yes ∧ b.occurrence check_4d61dcf6cbba_11.second = .yes) :=
  review_iff check_4d61dcf6cbba_11 a b
example : tests check_4d61dcf6cbba_11 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第三十四条（节选）　任何单位和个人不得拒绝、阻碍烟草专卖行政主管部门依法进行监督检查，不得纵容、包庇烟草专卖违法行为。
同句分段核对禁止与禁止
-/
def check_4d61dcf6cbba_34 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "拒绝、阻碍烟草专卖行政主管部门依法进行监督检查"⟩, ⟨"", .ban, "纵容、包庇烟草专卖违法行为"⟩⟩
theorem rule_4d61dcf6cbba_34 (a b : Evidence) :
    review check_4d61dcf6cbba_34 a b =
      (interpret check_4d61dcf6cbba_34.first.mode .yes, interpret check_4d61dcf6cbba_34.second.mode .yes) ↔
      (a.applies check_4d61dcf6cbba_34.first = .yes ∧ a.occurrence check_4d61dcf6cbba_34.first = .yes) ∧
      (b.applies check_4d61dcf6cbba_34.second = .yes ∧ b.occurrence check_4d61dcf6cbba_34.second = .yes) :=
  review_iff check_4d61dcf6cbba_34 a b
example : tests check_4d61dcf6cbba_34 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第二十四条（节选）　燃气经营者应当明确告知燃气用户需具备的安全用气条件，燃气用户应当对符合安全用气条件作出承诺。
同句分段核对义务与义务
-/
def check_b298f7706940_24 : Rule :=
  ⟨⟨"燃气经营者", .duty, "明确告知燃气用户需具备的安全用气条件"⟩, ⟨"燃气用户", .duty, "对符合安全用气条件作出承诺"⟩⟩
theorem rule_b298f7706940_24 (a b : Evidence) :
    review check_b298f7706940_24 a b =
      (interpret check_b298f7706940_24.first.mode .yes, interpret check_b298f7706940_24.second.mode .yes) ↔
      (a.applies check_b298f7706940_24.first = .yes ∧ a.occurrence check_b298f7706940_24.first = .yes) ∧
      (b.applies check_b298f7706940_24.second = .yes ∧ b.occurrence check_b298f7706940_24.second = .yes) :=
  review_iff check_b298f7706940_24 a b
example : tests check_b298f7706940_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第二条（节选）　经业主共同决定，可以委托物业服务企业或者其他物业管理人进行管理，也可以由业主自行管理。
同句分段核对可选行为与可选行为
-/
def check_d2c63f5fc350_2 : Rule :=
  ⟨⟨"经业主共同决定，", .option, "委托物业服务企业或者其他物业管理人进行管理"⟩, ⟨"也", .option, "由业主自行管理"⟩⟩
theorem rule_d2c63f5fc350_2 (a b : Evidence) :
    review check_d2c63f5fc350_2 a b =
      (interpret check_d2c63f5fc350_2.first.mode .yes, interpret check_d2c63f5fc350_2.second.mode .yes) ↔
      (a.applies check_d2c63f5fc350_2.first = .yes ∧ a.occurrence check_d2c63f5fc350_2.first = .yes) ∧
      (b.applies check_d2c63f5fc350_2.second = .yes ∧ b.occurrence check_d2c63f5fc350_2.second = .yes) :=
  review_iff check_d2c63f5fc350_2 a b
example : tests check_d2c63f5fc350_2 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第二十二条（节选）　委托代理人参加业主大会会议的，代理人应当出具身份证和书面委托书的原件以及委托人的身份证及不动产产权证明文件的复制件；委托书应当载明委托事项、委托权限以及期限。
同句分段核对义务与义务
-/
def check_d2c63f5fc350_22 : Rule :=
  ⟨⟨"委托代理人参加业主大会会议的，代理人", .duty, "出具身份证和书面委托书的原件以及委托人的身份证及不动产产权证明文件的复制件"⟩, ⟨"委托书", .duty, "载明委托事项、委托权限以及期限"⟩⟩
theorem rule_d2c63f5fc350_22 (a b : Evidence) :
    review check_d2c63f5fc350_22 a b =
      (interpret check_d2c63f5fc350_22.first.mode .yes, interpret check_d2c63f5fc350_22.second.mode .yes) ↔
      (a.applies check_d2c63f5fc350_22.first = .yes ∧ a.occurrence check_d2c63f5fc350_22.first = .yes) ∧
      (b.applies check_d2c63f5fc350_22.second = .yes ∧ b.occurrence check_d2c63f5fc350_22.second = .yes) :=
  review_iff check_d2c63f5fc350_22 a b
example : tests check_d2c63f5fc350_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第二十四条（节选）　委托他人查询的，代理人应当出具身份证明原件和书面委托书，委托书应当载明委托事项、委托权限以及期限。
同句分段核对义务与义务
-/
def check_d2c63f5fc350_24 : Rule :=
  ⟨⟨"委托他人查询的，代理人", .duty, "出具身份证明原件和书面委托书"⟩, ⟨"委托书", .duty, "载明委托事项、委托权限以及期限"⟩⟩
theorem rule_d2c63f5fc350_24 (a b : Evidence) :
    review check_d2c63f5fc350_24 a b =
      (interpret check_d2c63f5fc350_24.first.mode .yes, interpret check_d2c63f5fc350_24.second.mode .yes) ↔
      (a.applies check_d2c63f5fc350_24.first = .yes ∧ a.occurrence check_d2c63f5fc350_24.first = .yes) ∧
      (b.applies check_d2c63f5fc350_24.second = .yes ∧ b.occurrence check_d2c63f5fc350_24.second = .yes) :=
  review_iff check_d2c63f5fc350_24 a b
example : tests check_d2c63f5fc350_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第三十七条（节选）　业主、物业使用人有权查询、复制本条第一款规定的信息及相关原始资料并依法实施监督，业主委员会、物业服务人等应当予以配合。
同句分段核对权利与义务
-/
def check_d2c63f5fc350_37 : Rule :=
  ⟨⟨"业主、物业使用人", .right, "查询、复制本条第一款规定的信息及相关原始资料并依法实施监督"⟩, ⟨"业主委员会、物业服务人等", .duty, "予以配合"⟩⟩
theorem rule_d2c63f5fc350_37 (a b : Evidence) :
    review check_d2c63f5fc350_37 a b =
      (interpret check_d2c63f5fc350_37.first.mode .yes, interpret check_d2c63f5fc350_37.second.mode .yes) ↔
      (a.applies check_d2c63f5fc350_37.first = .yes ∧ a.occurrence check_d2c63f5fc350_37.first = .yes) ∧
      (b.applies check_d2c63f5fc350_37.second = .yes ∧ b.occurrence check_d2c63f5fc350_37.second = .yes) :=
  review_iff check_d2c63f5fc350_37 a b
example : tests check_d2c63f5fc350_37 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第四十四条（节选）　建设单位应当在招标文件中对物业服务人的信用提出相应要求；物业服务人在编制投标文件时应当载明信用信息。
同句分段核对义务与义务
-/
def check_d2c63f5fc350_44 : Rule :=
  ⟨⟨"建设单位", .duty, "在招标文件中对物业服务人的信用提出相应要求"⟩, ⟨"物业服务人在编制投标文件时", .duty, "载明信用信息"⟩⟩
theorem rule_d2c63f5fc350_44 (a b : Evidence) :
    review check_d2c63f5fc350_44 a b =
      (interpret check_d2c63f5fc350_44.first.mode .yes, interpret check_d2c63f5fc350_44.second.mode .yes) ↔
      (a.applies check_d2c63f5fc350_44.first = .yes ∧ a.occurrence check_d2c63f5fc350_44.first = .yes) ∧
      (b.applies check_d2c63f5fc350_44.second = .yes ∧ b.occurrence check_d2c63f5fc350_44.second = .yes) :=
  review_iff check_d2c63f5fc350_44 a b
example : tests check_d2c63f5fc350_44 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第五十条（节选）　物业服务用房由建设单位无偿配置，由全体业主共有，其费用列入开发建设成本，任何单位和个人不得擅自变更用途和位置，也不得占用、转让、抵押。
同句分段核对禁止与禁止
-/
def check_d2c63f5fc350_50 : Rule :=
  ⟨⟨"物业服务用房由建设单位无偿配置，由全体业主共有，其费用列入开发建设成本，任何单位和个人", .ban, "擅自变更用途和位置"⟩, ⟨"也", .ban, "占用、转让、抵押"⟩⟩
theorem rule_d2c63f5fc350_50 (a b : Evidence) :
    review check_d2c63f5fc350_50 a b =
      (interpret check_d2c63f5fc350_50.first.mode .yes, interpret check_d2c63f5fc350_50.second.mode .yes) ↔
      (a.applies check_d2c63f5fc350_50.first = .yes ∧ a.occurrence check_d2c63f5fc350_50.first = .yes) ∧
      (b.applies check_d2c63f5fc350_50.second = .yes ∧ b.occurrence check_d2c63f5fc350_50.second = .yes) :=
  review_iff check_d2c63f5fc350_50 a b
example : tests check_d2c63f5fc350_50 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
