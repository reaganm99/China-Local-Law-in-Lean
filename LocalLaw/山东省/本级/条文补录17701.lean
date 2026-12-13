import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第二十二条（节选）　专利行政部门对专利纠纷进行裁决或者调解时，根据需要可以向有关专家或者机构咨询涉及的专业性问题，也可以委托有关机构进行检测、鉴定或者选聘技术调查官，提供专业支持。
相邻行为分别核对可选行为与可选行为
-/
def check_e0c05f06098e_22 : Rule :=
  ⟨⟨"专利行政部门对专利纠纷进行裁决或者调解时，根据需要", .option, "向有关专家或者机构咨询涉及的专业性问题"⟩, ⟨"也", .option, "委托有关机构进行检测、鉴定或者选聘技术调查官，提供专业支持"⟩⟩
theorem rule_e0c05f06098e_22 (a b : Evidence) :
    review check_e0c05f06098e_22 a b =
      (interpret check_e0c05f06098e_22.first.mode .yes, interpret check_e0c05f06098e_22.second.mode .yes) ↔
      (a.applies check_e0c05f06098e_22.first = .yes ∧ a.occurrence check_e0c05f06098e_22.first = .yes) ∧
      (b.applies check_e0c05f06098e_22.second = .yes ∧ b.occurrence check_e0c05f06098e_22.second = .yes) :=
  review_iff check_e0c05f06098e_22 a b
example : tests check_e0c05f06098e_22 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第四十四条（节选）　农民专业合作社为满足成员生产经营资金需求，可以在本社内部依法开展资金互助和信用合作，但不得对外吸收公众存款或者非法集资。
相邻行为分别核对可选行为与禁止
-/
def check_902dd3cdc014_44 : Rule :=
  ⟨⟨"农民专业合作社为满足成员生产经营资金需求，", .option, "在本社内部依法开展资金互助和信用合作"⟩, ⟨"但", .ban, "对外吸收公众存款或者非法集资"⟩⟩
theorem rule_902dd3cdc014_44 (a b : Evidence) :
    review check_902dd3cdc014_44 a b =
      (interpret check_902dd3cdc014_44.first.mode .yes, interpret check_902dd3cdc014_44.second.mode .yes) ↔
      (a.applies check_902dd3cdc014_44.first = .yes ∧ a.occurrence check_902dd3cdc014_44.first = .yes) ∧
      (b.applies check_902dd3cdc014_44.second = .yes ∧ b.occurrence check_902dd3cdc014_44.second = .yes) :=
  review_iff check_902dd3cdc014_44 a b
example : tests check_902dd3cdc014_44 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第七条（节选）　企业、民办非企业单位应当确定机构负责厂务公开的组织实施工作，其工会应当组织职工对本单位实行厂务公开的情况进行民主监督。
相邻行为分别核对义务与义务
-/
def check_fedf9fe73e64_7 : Rule :=
  ⟨⟨"企业、民办非企业单位", .duty, "确定机构负责厂务公开的组织实施工作"⟩, ⟨"其工会", .duty, "组织职工对本单位实行厂务公开的情况进行民主监督"⟩⟩
theorem rule_fedf9fe73e64_7 (a b : Evidence) :
    review check_fedf9fe73e64_7 a b =
      (interpret check_fedf9fe73e64_7.first.mode .yes, interpret check_fedf9fe73e64_7.second.mode .yes) ↔
      (a.applies check_fedf9fe73e64_7.first = .yes ∧ a.occurrence check_fedf9fe73e64_7.first = .yes) ∧
      (b.applies check_fedf9fe73e64_7.second = .yes ∧ b.occurrence check_fedf9fe73e64_7.second = .yes) :=
  review_iff check_fedf9fe73e64_7 a b
example : tests check_fedf9fe73e64_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第三十六条（节选）　信教公民可以按照宗教习惯在本人住所内过宗教生活，但是不得影响他人正常的工作和生活。
相邻行为分别核对可选行为与禁止
-/
def check_7c497a7af6eb_36 : Rule :=
  ⟨⟨"信教公民", .option, "按照宗教习惯在本人住所内过宗教生活"⟩, ⟨"但是", .ban, "影响他人正常的工作和生活"⟩⟩
theorem rule_7c497a7af6eb_36 (a b : Evidence) :
    review check_7c497a7af6eb_36 a b =
      (interpret check_7c497a7af6eb_36.first.mode .yes, interpret check_7c497a7af6eb_36.second.mode .yes) ↔
      (a.applies check_7c497a7af6eb_36.first = .yes ∧ a.occurrence check_7c497a7af6eb_36.first = .yes) ∧
      (b.applies check_7c497a7af6eb_36.second = .yes ∧ b.occurrence check_7c497a7af6eb_36.second = .yes) :=
  review_iff check_7c497a7af6eb_36 a b
example : tests check_7c497a7af6eb_36 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第三十三条（节选）　县级以上的地方各级人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，并可以应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议；
相邻行为分别核对可选行为与可选行为
-/
def check_23bea56af515_33 : Rule :=
  ⟨⟨"县级以上的地方各级人民代表大会代表", .option, "应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议"⟩, ⟨"并", .option, "应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议"⟩⟩
theorem rule_23bea56af515_33 (a b : Evidence) :
    review check_23bea56af515_33 a b =
      (interpret check_23bea56af515_33.first.mode .yes, interpret check_23bea56af515_33.second.mode .yes) ↔
      (a.applies check_23bea56af515_33.first = .yes ∧ a.occurrence check_23bea56af515_33.first = .yes) ∧
      (b.applies check_23bea56af515_33.second = .yes ∧ b.occurrence check_23bea56af515_33.second = .yes) :=
  review_iff check_23bea56af515_33 a b
example : tests check_23bea56af515_33 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第五十四条（节选）　使用国际组织或者外国政府贷款、援助资金的项目进行招标，贷款方、资金提供方对招标投标的条件和程序有特殊规定的，可以适用其规定，但不得违背国家和社会公共利益。
相邻行为分别核对可选行为与禁止
-/
def check_6abcebca8cd5_54 : Rule :=
  ⟨⟨"使用国际组织或者外国政府贷款、援助资金的项目进行招标，贷款方、资金提供方对招标投标的条件和程序有特殊规定的，", .option, "适用其规定"⟩, ⟨"但", .ban, "违背国家和社会公共利益"⟩⟩
theorem rule_6abcebca8cd5_54 (a b : Evidence) :
    review check_6abcebca8cd5_54 a b =
      (interpret check_6abcebca8cd5_54.first.mode .yes, interpret check_6abcebca8cd5_54.second.mode .yes) ↔
      (a.applies check_6abcebca8cd5_54.first = .yes ∧ a.occurrence check_6abcebca8cd5_54.first = .yes) ∧
      (b.applies check_6abcebca8cd5_54.second = .yes ∧ b.occurrence check_6abcebca8cd5_54.second = .yes) :=
  review_iff check_6abcebca8cd5_54 a b
example : tests check_6abcebca8cd5_54 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第五十一条（节选）　物业服务人可以聘请专业服务单位承担设施设备维修养护、清洁卫生、园林绿化、房屋修缮、秩序维护等专项服务，但不得将物业服务区域内的全部物业服务一并委托给第三人，或者将全部物业服务支解后分别转委托给第三人。
相邻行为分别核对可选行为与禁止
-/
def check_4a45af942e52_51 : Rule :=
  ⟨⟨"物业服务人", .option, "聘请专业服务单位承担设施设备维修养护、清洁卫生、园林绿化、房屋修缮、秩序维护等专项服务"⟩, ⟨"但", .ban, "将物业服务区域内的全部物业服务一并委托给第三人，或者将全部物业服务支解后分别转委托给第三人"⟩⟩
theorem rule_4a45af942e52_51 (a b : Evidence) :
    review check_4a45af942e52_51 a b =
      (interpret check_4a45af942e52_51.first.mode .yes, interpret check_4a45af942e52_51.second.mode .yes) ↔
      (a.applies check_4a45af942e52_51.first = .yes ∧ a.occurrence check_4a45af942e52_51.first = .yes) ∧
      (b.applies check_4a45af942e52_51.second = .yes ∧ b.occurrence check_4a45af942e52_51.second = .yes) :=
  review_iff check_4a45af942e52_51 a b
example : tests check_4a45af942e52_51 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第三十四条（节选）　省政府应当根据省人大常委会在审议决算草案和审计工作报告中提出的建议及其作出的相关决议，制定整改措施，对违法违纪问题，应当依法纠正或者作出处理，并在第四季度向省人大常委会报告纠正情况和对违法违纪问题的处理结果。
相邻行为分别核对义务与义务
-/
def check_effea198ecce_34 : Rule :=
  ⟨⟨"省政府", .duty, "根据省人大常委会在审议决算草案和审计工作报告中提出的建议及其作出的相关决议，制定整改措施，对违法违纪问题"⟩, ⟨"", .duty, "依法纠正或者作出处理，并在第四季度向省人大常委会报告纠正情况和对违法违纪问题的处理结果"⟩⟩
theorem rule_effea198ecce_34 (a b : Evidence) :
    review check_effea198ecce_34 a b =
      (interpret check_effea198ecce_34.first.mode .yes, interpret check_effea198ecce_34.second.mode .yes) ↔
      (a.applies check_effea198ecce_34.first = .yes ∧ a.occurrence check_effea198ecce_34.first = .yes) ∧
      (b.applies check_effea198ecce_34.second = .yes ∧ b.occurrence check_effea198ecce_34.second = .yes) :=
  review_iff check_effea198ecce_34 a b
example : tests check_effea198ecce_34 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第六条（节选）　税务机关和有关部门、单位及其工作人员，对在税收保障工作中获悉的国家秘密、商业秘密、自然人的隐私和个人信息，应当依法予以保密，不得泄露或者向他人非法提供。
相邻行为分别核对义务与禁止
-/
def check_9dc624140249_6 : Rule :=
  ⟨⟨"税务机关和有关部门、单位及其工作人员，对在税收保障工作中获悉的国家秘密、商业秘密、自然人的隐私和个人信息，", .duty, "依法予以保密"⟩, ⟨"", .ban, "泄露或者向他人非法提供"⟩⟩
theorem rule_9dc624140249_6 (a b : Evidence) :
    review check_9dc624140249_6 a b =
      (interpret check_9dc624140249_6.first.mode .yes, interpret check_9dc624140249_6.second.mode .yes) ↔
      (a.applies check_9dc624140249_6.first = .yes ∧ a.occurrence check_9dc624140249_6.first = .yes) ∧
      (b.applies check_9dc624140249_6.second = .yes ∧ b.occurrence check_9dc624140249_6.second = .yes) :=
  review_iff check_9dc624140249_6 a b
example : tests check_9dc624140249_6 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第三十条（节选）　县级以上人民政府及其有关部门可以建立由成年志愿者组成的应急救援队伍，单位应当建立由本单位职工组成的专职或者兼职应急救援队伍，并组织开展相应的培训演练和应急救援。
相邻行为分别核对可选行为与义务
-/
def check_b3e14f148fa0_30 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门", .option, "建立由成年志愿者组成的应急救援队伍"⟩, ⟨"单位", .duty, "建立由本单位职工组成的专职或者兼职应急救援队伍，并组织开展相应的培训演练和应急救援"⟩⟩
theorem rule_b3e14f148fa0_30 (a b : Evidence) :
    review check_b3e14f148fa0_30 a b =
      (interpret check_b3e14f148fa0_30.first.mode .yes, interpret check_b3e14f148fa0_30.second.mode .yes) ↔
      (a.applies check_b3e14f148fa0_30.first = .yes ∧ a.occurrence check_b3e14f148fa0_30.first = .yes) ∧
      (b.applies check_b3e14f148fa0_30.second = .yes ∧ b.occurrence check_b3e14f148fa0_30.second = .yes) :=
  review_iff check_b3e14f148fa0_30 a b
example : tests check_b3e14f148fa0_30 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第三十七条（节选）　见义勇为基金应当专款专用，接受财政、审计等部门和捐赠人的监督，必须每年向社会公布使用情况。
相邻行为分别核对义务与义务
-/
def check_0e08a8f891a9_37 : Rule :=
  ⟨⟨"见义勇为基金", .duty, "专款专用，接受财政、审计等部门和捐赠人的监督"⟩, ⟨"", .duty, "每年向社会公布使用情况"⟩⟩
theorem rule_0e08a8f891a9_37 (a b : Evidence) :
    review check_0e08a8f891a9_37 a b =
      (interpret check_0e08a8f891a9_37.first.mode .yes, interpret check_0e08a8f891a9_37.second.mode .yes) ↔
      (a.applies check_0e08a8f891a9_37.first = .yes ∧ a.occurrence check_0e08a8f891a9_37.first = .yes) ∧
      (b.applies check_0e08a8f891a9_37.second = .yes ∧ b.occurrence check_0e08a8f891a9_37.second = .yes) :=
  review_iff check_0e08a8f891a9_37 a b
example : tests check_0e08a8f891a9_37 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第五十七条（节选）　任何单位和个人不得阻碍铁路交通事故的应急救援和抢险抢修，并应当积极配合事故调查处理和安全监督检查。
相邻行为分别核对禁止与义务
-/
def check_643007594580_57 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "阻碍铁路交通事故的应急救援和抢险抢修"⟩, ⟨"并", .duty, "积极配合事故调查处理和安全监督检查"⟩⟩
theorem rule_643007594580_57 (a b : Evidence) :
    review check_643007594580_57 a b =
      (interpret check_643007594580_57.first.mode .yes, interpret check_643007594580_57.second.mode .yes) ↔
      (a.applies check_643007594580_57.first = .yes ∧ a.occurrence check_643007594580_57.first = .yes) ∧
      (b.applies check_643007594580_57.second = .yes ∧ b.occurrence check_643007594580_57.second = .yes) :=
  review_iff check_643007594580_57 a b
example : tests check_643007594580_57 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

end LocalLaw.Supplement
