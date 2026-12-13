import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第四十八条（节选）　违反本条例规定，阻碍专利行政执法人员依法执行公务，由公安机关依法给予处罚。
事项与原文指定办理方
-/
def check_8ba98cc32898_48 : Rule :=
  ⟨"违反本条例规定，阻碍专利行政执法人员依法执行公务，", "由公安机关依法给予处罚", .assignment⟩
theorem rule_8ba98cc32898_48 (e : Evidence) :
    applyRule check_8ba98cc32898_48 e = result check_8ba98cc32898_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ba98cc32898_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ba98cc32898_48.response = .yes :=
  triggered_iff check_8ba98cc32898_48 e
example : tests check_8ba98cc32898_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第十四条（节选）　以师承方式学习中医或者经多年实践、医术确有专长的人员，医师资格考核注册管理按照国家有关规定执行，具体办法由省人民政府中医药主管部门制定。
事项与原文指定办理方
-/
def check_e13ee705a9d1_14 : Rule :=
  ⟨"以师承方式学习中医或者经多年实践、医术确有专长的人员，医师资格考核注册管理按照国家有关规定执行，具体办法", "由省人民政府中医药主管部门制定", .assignment⟩
theorem rule_e13ee705a9d1_14 (e : Evidence) :
    applyRule check_e13ee705a9d1_14 e = result check_e13ee705a9d1_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e13ee705a9d1_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e13ee705a9d1_14.response = .yes :=
  triggered_iff check_e13ee705a9d1_14 e
example : tests check_e13ee705a9d1_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第四十九条（节选）　县级以上人民政府中医药主管部门及其他有关部门未履行本条例规定的职责，由本级人民政府或者上级人民政府有关部门责令改正；
事项与原文指定办理方
-/
def check_e13ee705a9d1_49 : Rule :=
  ⟨"县级以上人民政府中医药主管部门及其他有关部门未履行本条例规定的职责，", "由本级人民政府或者上级人民政府有关部门责令改正", .assignment⟩
theorem rule_e13ee705a9d1_49 (e : Evidence) :
    applyRule check_e13ee705a9d1_49 e = result check_e13ee705a9d1_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e13ee705a9d1_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e13ee705a9d1_49.response = .yes :=
  triggered_iff check_e13ee705a9d1_49 e
example : tests check_e13ee705a9d1_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第三十三条（节选）　乡镇人民代表大会代表资格审查委员会由本届乡镇人民代表大会第一次会议在代表中选举产生，设主任委员一人，副主任委员一人，委员三至五人。
事项与原文指定办理方
-/
def check_337714c0de42_33 : Rule :=
  ⟨"乡镇人民代表大会代表资格审查委员会", "由本届乡镇人民代表大会第一次会议在代表中选举产生，设主任委员一人，副主任委员一人，委员三至五人", .assignment⟩
theorem rule_337714c0de42_33 (e : Evidence) :
    applyRule check_337714c0de42_33 e = result check_337714c0de42_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_337714c0de42_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_337714c0de42_33.response = .yes :=
  triggered_iff check_337714c0de42_33 e
example : tests check_337714c0de42_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第七条（节选）　主任会议由常务委员会主任或者主持常务委员会日常工作的副主任召集并主持。
事项与原文指定办理方
-/
def check_896b435b3e96_7 : Rule :=
  ⟨"主任会议", "由常务委员会主任或者主持常务委员会日常工作的副主任召集并主持", .assignment⟩
theorem rule_896b435b3e96_7 (e : Evidence) :
    applyRule check_896b435b3e96_7 e = result check_896b435b3e96_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_896b435b3e96_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_896b435b3e96_7.response = .yes :=
  triggered_iff check_896b435b3e96_7 e
example : tests check_896b435b3e96_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第三十五条（节选）　经省人大常委会任命的省人民政府秘书长、厅长、委员会主任等政府组成人员，省监察委员会副主任、委员，省高级人民法院副院长、省人民检察院副检察长的任命书，由省人大常委会主任或者副主任在常委会全体会议上颁发；
事项与原文指定办理方
-/
def check_9dd387639822_35 : Rule :=
  ⟨"经省人大常委会任命的省人民政府秘书长、厅长、委员会主任等政府组成人员，省监察委员会副主任、委员，省高级人民法院副院长、省人民检察院副检察长的任命书，", "由省人大常委会主任或者副主任在常委会全体会议上颁发", .assignment⟩
theorem rule_9dd387639822_35 (e : Evidence) :
    applyRule check_9dd387639822_35 e = result check_9dd387639822_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9dd387639822_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9dd387639822_35.response = .yes :=
  triggered_iff check_9dd387639822_35 e
example : tests check_9dd387639822_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第六十一条（节选）　公路水运工程附属的房屋建筑工程和环保、水土保持工程由住房和城乡建设、生态环境、水行政主管部门依据国家和省有关规定进行质量和安全生产监督管理，不适用本条例。
事项与原文指定办理方
-/
def check_67bb7440d11e_61 : Rule :=
  ⟨"公路水运工程附属的房屋建筑工程和环保、水土保持工程", "由住房和城乡建设、生态环境、水行政主管部门依据国家和省有关规定进行质量和安全生产监督管理，不适用本条例", .assignment⟩
theorem rule_67bb7440d11e_61 (e : Evidence) :
    applyRule check_67bb7440d11e_61 e = result check_67bb7440d11e_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67bb7440d11e_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67bb7440d11e_61.response = .yes :=
  triggered_iff check_67bb7440d11e_61 e
example : tests check_67bb7440d11e_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第七十七条（节选）　凡不符合城市容貌标准、环境卫生标准的建筑物或者设施，由城市市容和环境卫生主管部门会同自然资源部门，责令有关单位和个人限期改造或者拆除；
事项与原文指定办理方
-/
def check_fc175734a1ee_77 : Rule :=
  ⟨"凡不符合城市容貌标准、环境卫生标准的建筑物或者设施，", "由城市市容和环境卫生主管部门会同自然资源部门，责令有关单位和个人限期改造或者拆除", .assignment⟩
theorem rule_fc175734a1ee_77 (e : Evidence) :
    applyRule check_fc175734a1ee_77 e = result check_fc175734a1ee_77.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc175734a1ee_77.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc175734a1ee_77.response = .yes :=
  triggered_iff check_fc175734a1ee_77 e
example : tests check_fc175734a1ee_77 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第三条（节选）　归侨、侨眷的身份，由其户籍所在地县级以上人民政府侨务工作机构根据本人有效证件或者其工作单位、街道办事处以及乡、民族乡、镇人民政府出具的证明审核认定。
事项与原文指定办理方
-/
def check_76896c41a232_3 : Rule :=
  ⟨"归侨、侨眷的身份，", "由其户籍所在地县级以上人民政府侨务工作机构根据本人有效证件或者其工作单位、街道办事处以及乡、民族乡、镇人民政府出具的证明审核认定", .assignment⟩
theorem rule_76896c41a232_3 (e : Evidence) :
    applyRule check_76896c41a232_3 e = result check_76896c41a232_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76896c41a232_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76896c41a232_3.response = .yes :=
  triggered_iff check_76896c41a232_3 e
example : tests check_76896c41a232_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第五十条（节选）　劳动行政部门、管理矿山企业的主管部门、其他有关部门和组织以及矿山安全管理人员在矿山安全工作方面滥用职权、徇私舞弊、玩忽职守，由有关部门给予行政处分。
事项与原文指定办理方
-/
def check_6661b50fcd3a_50 : Rule :=
  ⟨"劳动行政部门、管理矿山企业的主管部门、其他有关部门和组织以及矿山安全管理人员在矿山安全工作方面滥用职权、徇私舞弊、玩忽职守，", "由有关部门给予行政处分", .assignment⟩
theorem rule_6661b50fcd3a_50 (e : Evidence) :
    applyRule check_6661b50fcd3a_50 e = result check_6661b50fcd3a_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6661b50fcd3a_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6661b50fcd3a_50.response = .yes :=
  triggered_iff check_6661b50fcd3a_50 e
example : tests check_6661b50fcd3a_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第三十一条（节选）　勘察设计的地方标准由省人民政府住房和城乡建设主管部门及省人民政府市场监督管理部门联合批准发布，报国家住房和城乡建设主管部门及国家市场监督管理部门备案。
事项与原文指定办理方
-/
def check_35b941641280_31 : Rule :=
  ⟨"勘察设计的地方标准", "由省人民政府住房和城乡建设主管部门及省人民政府市场监督管理部门联合批准发布，报国家住房和城乡建设主管部门及国家市场监督管理部门备案", .assignment⟩
theorem rule_35b941641280_31 (e : Evidence) :
    applyRule check_35b941641280_31 e = result check_35b941641280_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35b941641280_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35b941641280_31.response = .yes :=
  triggered_iff check_35b941641280_31 e
example : tests check_35b941641280_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第二十七条（节选）　凡未经批准开展性病诊治业务的单位和个人，由县以上卫生行政部门予以警告，责令其改正，并处以一千元至三千元的罚款。
事项与原文指定办理方
-/
def check_6af593f55ae3_27 : Rule :=
  ⟨"凡未经批准开展性病诊治业务的单位和个人，", "由县以上卫生行政部门予以警告，责令其改正，并处以一千元至三千元的罚款", .assignment⟩
theorem rule_6af593f55ae3_27 (e : Evidence) :
    applyRule check_6af593f55ae3_27 e = result check_6af593f55ae3_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6af593f55ae3_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6af593f55ae3_27.response = .yes :=
  triggered_iff check_6af593f55ae3_27 e
example : tests check_6af593f55ae3_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第十四条（节选）　罚款、没收财物由法律、法规或规章规定的主管机关执行。
事项与原文指定办理方
-/
def check_bc76a49b776c_14 : Rule :=
  ⟨"罚款、没收财物", "由法律、法规或规章规定的主管机关执行", .assignment⟩
theorem rule_bc76a49b776c_14 (e : Evidence) :
    applyRule check_bc76a49b776c_14 e = result check_bc76a49b776c_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc76a49b776c_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc76a49b776c_14.response = .yes :=
  triggered_iff check_bc76a49b776c_14 e
example : tests check_bc76a49b776c_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第五条（节选）　民族成份的恢复或者改正，由县级以上人民政府民族事务主管部门会同公安、人事等有关部门按照国家规定办理。
事项与原文指定办理方
-/
def check_510bd08061f5_5 : Rule :=
  ⟨"民族成份的恢复或者改正，", "由县级以上人民政府民族事务主管部门会同公安、人事等有关部门按照国家规定办理", .assignment⟩
theorem rule_510bd08061f5_5 (e : Evidence) :
    applyRule check_510bd08061f5_5 e = result check_510bd08061f5_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_510bd08061f5_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_510bd08061f5_5.response = .yes :=
  triggered_iff check_510bd08061f5_5 e
example : tests check_510bd08061f5_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第三十四条（节选）　如果疫区封锁的，应同时报请本级人民政府解除疫区封锁，由发布封锁令的人民政府决定，并向社会公布。
事项与原文指定办理方
-/
def check_788e56ce49a4_34 : Rule :=
  ⟨"如果疫区封锁的，应同时报请本级人民政府解除疫区封锁，", "由发布封锁令的人民政府决定，并向社会公布", .assignment⟩
theorem rule_788e56ce49a4_34 (e : Evidence) :
    applyRule check_788e56ce49a4_34 e = result check_788e56ce49a4_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_788e56ce49a4_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_788e56ce49a4_34.response = .yes :=
  triggered_iff check_788e56ce49a4_34 e
example : tests check_788e56ce49a4_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第二十八条（节选）　选票由县或者乡、民族乡、镇的村民委员会换届选举工作指导小组按照全省统一样式印制，加盖本村村民选举委员会印章。
事项与原文指定办理方
-/
def check_7844bf58a150_28 : Rule :=
  ⟨"选票", "由县或者乡、民族乡、镇的村民委员会换届选举工作指导小组按照全省统一样式印制，加盖本村村民选举委员会印章", .assignment⟩
theorem rule_7844bf58a150_28 (e : Evidence) :
    applyRule check_7844bf58a150_28 e = result check_7844bf58a150_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7844bf58a150_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7844bf58a150_28.response = .yes :=
  triggered_iff check_7844bf58a150_28 e
example : tests check_7844bf58a150_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第六条（节选）　凡设在学校附近已对学校造成危害或影响学校环境的单位，应限期治理，所需费用由该单位和其主管部门自行解决。
事项与原文指定办理方
-/
def check_de1b0fa35d92_6 : Rule :=
  ⟨"凡设在学校附近已对学校造成危害或影响学校环境的单位，应限期治理，所需费用", "由该单位和其主管部门自行解决", .assignment⟩
theorem rule_de1b0fa35d92_6 (e : Evidence) :
    applyRule check_de1b0fa35d92_6 e = result check_de1b0fa35d92_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de1b0fa35d92_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de1b0fa35d92_6.response = .yes :=
  triggered_iff check_de1b0fa35d92_6 e
example : tests check_de1b0fa35d92_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第十四条（节选）　情节严重或屡教不改者，由公安机关按照治安管理处罚条例给予处罚；
事项与原文指定办理方
-/
def check_de1b0fa35d92_14 : Rule :=
  ⟨"情节严重或屡教不改者，", "由公安机关按照治安管理处罚条例给予处罚", .assignment⟩
theorem rule_de1b0fa35d92_14 (e : Evidence) :
    applyRule check_de1b0fa35d92_14 e = result check_de1b0fa35d92_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de1b0fa35d92_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de1b0fa35d92_14.response = .yes :=
  triggered_iff check_de1b0fa35d92_14 e
example : tests check_de1b0fa35d92_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第四十九条（节选）　对违反本条例行为的行政处罚，由县级以上林业和草原主管部门或者其授权的单位决定。
事项与原文指定办理方
-/
def check_686679d1da66_49 : Rule :=
  ⟨"对违反本条例行为的行政处罚，", "由县级以上林业和草原主管部门或者其授权的单位决定", .assignment⟩
theorem rule_686679d1da66_49 (e : Evidence) :
    applyRule check_686679d1da66_49 e = result check_686679d1da66_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_686679d1da66_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_686679d1da66_49.response = .yes :=
  triggered_iff check_686679d1da66_49 e
example : tests check_686679d1da66_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第四十五条（节选）　森林火灾信息由县级以上人民政府森林防火指挥机构向社会发布。
事项与原文指定办理方
-/
def check_016e878c4211_45 : Rule :=
  ⟨"森林火灾信息", "由县级以上人民政府森林防火指挥机构向社会发布", .assignment⟩
theorem rule_016e878c4211_45 (e : Evidence) :
    applyRule check_016e878c4211_45 e = result check_016e878c4211_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_016e878c4211_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_016e878c4211_45.response = .yes :=
  triggered_iff check_016e878c4211_45 e
example : tests check_016e878c4211_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第四十五条（节选）　违反本条例第三十八条、第三十九条、第四十条、第四十一条规定，由机场管理机构分别按照省有关出租汽车管理、道路管理、绿化管理、市容和环境卫生管理等法规的规定实施行政处罚。
事项与原文指定办理方
-/
def check_91b31d7a41ce_45 : Rule :=
  ⟨"违反本条例第三十八条、第三十九条、第四十条、第四十一条规定，", "由机场管理机构分别按照省有关出租汽车管理、道路管理、绿化管理、市容和环境卫生管理等法规的规定实施行政处罚", .assignment⟩
theorem rule_91b31d7a41ce_45 (e : Evidence) :
    applyRule check_91b31d7a41ce_45 e = result check_91b31d7a41ce_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_91b31d7a41ce_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_91b31d7a41ce_45.response = .yes :=
  triggered_iff check_91b31d7a41ce_45 e
example : tests check_91b31d7a41ce_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第三十一条（节选）　本条例规定的行政处罚，由县级以上人民政府水行政主管部门依据职权决定。
事项与原文指定办理方
-/
def check_fdf66984b7a3_31 : Rule :=
  ⟨"本条例规定的行政处罚，", "由县级以上人民政府水行政主管部门依据职权决定", .assignment⟩
theorem rule_fdf66984b7a3_31 (e : Evidence) :
    applyRule check_fdf66984b7a3_31 e = result check_fdf66984b7a3_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fdf66984b7a3_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fdf66984b7a3_31.response = .yes :=
  triggered_iff check_fdf66984b7a3_31 e
example : tests check_fdf66984b7a3_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第四十六条（节选）　单位专职消防队、志愿消防队参加外单位灭火救援所损耗的燃料、灭火剂和器材、装备等，经当地公安机关消防机构核实，出具证明，由事故发生地的人民政府及时给予补偿。
事项与原文指定办理方
-/
def check_25a3e998ed82_46 : Rule :=
  ⟨"单位专职消防队、志愿消防队参加外单位灭火救援所损耗的燃料、灭火剂和器材、装备等，经当地公安机关消防机构核实，出具证明，", "由事故发生地的人民政府及时给予补偿", .assignment⟩
theorem rule_25a3e998ed82_46 (e : Evidence) :
    applyRule check_25a3e998ed82_46 e = result check_25a3e998ed82_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25a3e998ed82_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25a3e998ed82_46.response = .yes :=
  triggered_iff check_25a3e998ed82_46 e
example : tests check_25a3e998ed82_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第五十一条（节选）　本条例规定的行政处罚，由县级以上人民政府渔业行政主管部门或者其所属的渔政渔港监督管理机构决定。
事项与原文指定办理方
-/
def check_cd30c5ab4628_51 : Rule :=
  ⟨"本条例规定的行政处罚，", "由县级以上人民政府渔业行政主管部门或者其所属的渔政渔港监督管理机构决定", .assignment⟩
theorem rule_cd30c5ab4628_51 (e : Evidence) :
    applyRule check_cd30c5ab4628_51 e = result check_cd30c5ab4628_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd30c5ab4628_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd30c5ab4628_51.response = .yes :=
  triggered_iff check_cd30c5ab4628_51 e
example : tests check_cd30c5ab4628_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第十五条（节选）　具体减免办法由省人民政府卫生健康部门制定。
事项与原文指定办理方
-/
def check_470db5baf8b0_15 : Rule :=
  ⟨"具体减免办法", "由省人民政府卫生健康部门制定", .assignment⟩
theorem rule_470db5baf8b0_15 (e : Evidence) :
    applyRule check_470db5baf8b0_15 e = result check_470db5baf8b0_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_470db5baf8b0_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_470db5baf8b0_15.response = .yes :=
  triggered_iff check_470db5baf8b0_15 e
example : tests check_470db5baf8b0_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第十八条（节选）　罚没、扣押财物收据由省财政部门统一印制，各级财政部门发放并负责管理。
事项与原文指定办理方
-/
def check_f01f6b2c7517_18 : Rule :=
  ⟨"罚没、扣押财物收据", "由省财政部门统一印制，各级财政部门发放并负责管理", .assignment⟩
theorem rule_f01f6b2c7517_18 (e : Evidence) :
    applyRule check_f01f6b2c7517_18 e = result check_f01f6b2c7517_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f01f6b2c7517_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f01f6b2c7517_18.response = .yes :=
  triggered_iff check_f01f6b2c7517_18 e
example : tests check_f01f6b2c7517_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
