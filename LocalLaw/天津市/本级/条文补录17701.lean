import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第四十二条（节选）　村民委员会、农村集体经济组织等应当在乡镇党委和村党组织的领导下，实行村民自治，发展集体所有制经济，维护农民合法权益，并应当接受村民监督。
相邻行为分别核对义务与义务
-/
def check_a8975c7c9aa4_42 : Rule :=
  ⟨⟨"村民委员会、农村集体经济组织等", .duty, "在乡镇党委和村党组织的领导下，实行村民自治，发展集体所有制经济，维护农民合法权益"⟩, ⟨"并", .duty, "接受村民监督"⟩⟩
theorem rule_a8975c7c9aa4_42 (a b : Evidence) :
    review check_a8975c7c9aa4_42 a b =
      (interpret check_a8975c7c9aa4_42.first.mode .yes, interpret check_a8975c7c9aa4_42.second.mode .yes) ↔
      (a.applies check_a8975c7c9aa4_42.first = .yes ∧ a.occurrence check_a8975c7c9aa4_42.first = .yes) ∧
      (b.applies check_a8975c7c9aa4_42.second = .yes ∧ b.occurrence check_a8975c7c9aa4_42.second = .yes) :=
  review_iff check_a8975c7c9aa4_42 a b
example : tests check_a8975c7c9aa4_42 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第三十一条（节选）　医务人员应当遵守有关法律、法规、规章和诊疗规范、技术操作规范，保护患者隐私，按照规定书写病历资料，不得隐匿、伪造或者销毁医学文书及有关资料。
相邻行为分别核对义务与禁止
-/
def check_d66391822e46_31 : Rule :=
  ⟨⟨"医务人员", .duty, "遵守有关法律、法规、规章和诊疗规范、技术操作规范，保护患者隐私，按照规定书写病历资料"⟩, ⟨"", .ban, "隐匿、伪造或者销毁医学文书及有关资料"⟩⟩
theorem rule_d66391822e46_31 (a b : Evidence) :
    review check_d66391822e46_31 a b =
      (interpret check_d66391822e46_31.first.mode .yes, interpret check_d66391822e46_31.second.mode .yes) ↔
      (a.applies check_d66391822e46_31.first = .yes ∧ a.occurrence check_d66391822e46_31.first = .yes) ∧
      (b.applies check_d66391822e46_31.second = .yes ∧ b.occurrence check_d66391822e46_31.second = .yes) :=
  review_iff check_d66391822e46_31 a b
example : tests check_d66391822e46_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第三十一条（节选）　市和区人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，并可以应邀参加本级人民代表大会常务委员会、本级人民代表大会各专门委员会和常务委员会办事机构、工作机构组织的有关会议；
相邻行为分别核对可选行为与可选行为
-/
def check_05ecc0f8c64e_31 : Rule :=
  ⟨⟨"市和区人民代表大会代表", .option, "应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议"⟩, ⟨"并", .option, "应邀参加本级人民代表大会常务委员会、本级人民代表大会各专门委员会和常务委员会办事机构、工作机构组织的有关会议"⟩⟩
theorem rule_05ecc0f8c64e_31 (a b : Evidence) :
    review check_05ecc0f8c64e_31 a b =
      (interpret check_05ecc0f8c64e_31.first.mode .yes, interpret check_05ecc0f8c64e_31.second.mode .yes) ↔
      (a.applies check_05ecc0f8c64e_31.first = .yes ∧ a.occurrence check_05ecc0f8c64e_31.first = .yes) ∧
      (b.applies check_05ecc0f8c64e_31.second = .yes ∧ b.occurrence check_05ecc0f8c64e_31.second = .yes) :=
  review_iff check_05ecc0f8c64e_31 a b
example : tests check_05ecc0f8c64e_31 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第三十七条（节选）　公安机关等有关部门应当指导有关单位开展重点防控工作，进行监督检查，对防控薄弱环节和突出问题提出整改意见，相关单位应当按期完成整改。
相邻行为分别核对义务与义务
-/
def check_28bde0b0a6f8_37 : Rule :=
  ⟨⟨"公安机关等有关部门", .duty, "指导有关单位开展重点防控工作，进行监督检查，对防控薄弱环节和突出问题提出整改意见"⟩, ⟨"相关单位", .duty, "按期完成整改"⟩⟩
theorem rule_28bde0b0a6f8_37 (a b : Evidence) :
    review check_28bde0b0a6f8_37 a b =
      (interpret check_28bde0b0a6f8_37.first.mode .yes, interpret check_28bde0b0a6f8_37.second.mode .yes) ↔
      (a.applies check_28bde0b0a6f8_37.first = .yes ∧ a.occurrence check_28bde0b0a6f8_37.first = .yes) ∧
      (b.applies check_28bde0b0a6f8_37.second = .yes ∧ b.occurrence check_28bde0b0a6f8_37.second = .yes) :=
  review_iff check_28bde0b0a6f8_37 a b
example : tests check_28bde0b0a6f8_37 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第三十六条（节选）　物业服务企业可以将物业管理区域内的专项服务业务委托给专业服务企业，但不得将全部物业管理委托给他人。
相邻行为分别核对可选行为与禁止
-/
def check_d020bc3e5b24_36 : Rule :=
  ⟨⟨"物业服务企业", .option, "将物业管理区域内的专项服务业务委托给专业服务企业"⟩, ⟨"但", .ban, "将全部物业管理委托给他人"⟩⟩
theorem rule_d020bc3e5b24_36 (a b : Evidence) :
    review check_d020bc3e5b24_36 a b =
      (interpret check_d020bc3e5b24_36.first.mode .yes, interpret check_d020bc3e5b24_36.second.mode .yes) ↔
      (a.applies check_d020bc3e5b24_36.first = .yes ∧ a.occurrence check_d020bc3e5b24_36.first = .yes) ∧
      (b.applies check_d020bc3e5b24_36.second = .yes ∧ b.occurrence check_d020bc3e5b24_36.second = .yes) :=
  review_iff check_d020bc3e5b24_36 a b
example : tests check_d020bc3e5b24_36 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第十四条（节选）　对矛盾纠纷跨行政区域、部门、行业的，当事人户籍地、经常居住地、事发地不一致的，或者涉及人数众多、社会影响较大的，社会治安综合治理中心可以牵头组织多部门共同化解矛盾纠纷，也可以指定责任单位承担矛盾纠纷化解工作。
相邻行为分别核对可选行为与可选行为
-/
def check_2aa8d306f41a_14 : Rule :=
  ⟨⟨"对矛盾纠纷跨行政区域、部门、行业的，当事人户籍地、经常居住地、事发地不一致的，或者涉及人数众多、社会影响较大的，社会治安综合治理中心", .option, "牵头组织多部门共同化解矛盾纠纷"⟩, ⟨"也", .option, "指定责任单位承担矛盾纠纷化解工作"⟩⟩
theorem rule_2aa8d306f41a_14 (a b : Evidence) :
    review check_2aa8d306f41a_14 a b =
      (interpret check_2aa8d306f41a_14.first.mode .yes, interpret check_2aa8d306f41a_14.second.mode .yes) ↔
      (a.applies check_2aa8d306f41a_14.first = .yes ∧ a.occurrence check_2aa8d306f41a_14.first = .yes) ∧
      (b.applies check_2aa8d306f41a_14.second = .yes ∧ b.occurrence check_2aa8d306f41a_14.second = .yes) :=
  review_iff check_2aa8d306f41a_14 a b
example : tests check_2aa8d306f41a_14 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第五十一条（节选）　信用服务机构对在业务过程中知晓的国家秘密、商业秘密、个人隐私和其他个人信息负有保密义务，不得妨碍国家安全、公共安全和公共利益，不得损害信用主体的合法权益。
相邻行为分别核对禁止与禁止
-/
def check_3f085cebdfae_51 : Rule :=
  ⟨⟨"信用服务机构对在业务过程中知晓的国家秘密、商业秘密、个人隐私和其他个人信息负有保密义务，", .ban, "妨碍国家安全、公共安全和公共利益"⟩, ⟨"", .ban, "损害信用主体的合法权益"⟩⟩
theorem rule_3f085cebdfae_51 (a b : Evidence) :
    review check_3f085cebdfae_51 a b =
      (interpret check_3f085cebdfae_51.first.mode .yes, interpret check_3f085cebdfae_51.second.mode .yes) ↔
      (a.applies check_3f085cebdfae_51.first = .yes ∧ a.occurrence check_3f085cebdfae_51.first = .yes) ∧
      (b.applies check_3f085cebdfae_51.second = .yes ∧ b.occurrence check_3f085cebdfae_51.second = .yes) :=
  review_iff check_3f085cebdfae_51 a b
example : tests check_3f085cebdfae_51 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第七十条（节选）　任何单位和个人有权对粮食安全保障工作进行监督，对违反本条例的行为向有关部门进行投诉、举报，接到投诉、举报的部门应当按照规定及时处理。
相邻行为分别核对权利与义务
-/
def check_23a30bbbffe6_70 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对粮食安全保障工作进行监督，对违反本条例的行为向有关部门进行投诉、举报"⟩, ⟨"接到投诉、举报的部门", .duty, "按照规定及时处理"⟩⟩
theorem rule_23a30bbbffe6_70 (a b : Evidence) :
    review check_23a30bbbffe6_70 a b =
      (interpret check_23a30bbbffe6_70.first.mode .yes, interpret check_23a30bbbffe6_70.second.mode .yes) ↔
      (a.applies check_23a30bbbffe6_70.first = .yes ∧ a.occurrence check_23a30bbbffe6_70.first = .yes) ∧
      (b.applies check_23a30bbbffe6_70.second = .yes ∧ b.occurrence check_23a30bbbffe6_70.second = .yes) :=
  review_iff check_23a30bbbffe6_70 a b
example : tests check_23a30bbbffe6_70 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第五十三条（节选）　公安机关、人民检察院、人民法院在办理案件过程中发现实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的，应当予以训诫，并可以责令其接受家庭教育指导。
相邻行为分别核对义务与可选行为
-/
def check_7748fcb17c58_53 : Rule :=
  ⟨⟨"公安机关、人民检察院、人民法院在办理案件过程中发现实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的，", .duty, "予以训诫"⟩, ⟨"并", .option, "责令其接受家庭教育指导"⟩⟩
theorem rule_7748fcb17c58_53 (a b : Evidence) :
    review check_7748fcb17c58_53 a b =
      (interpret check_7748fcb17c58_53.first.mode .yes, interpret check_7748fcb17c58_53.second.mode .yes) ↔
      (a.applies check_7748fcb17c58_53.first = .yes ∧ a.occurrence check_7748fcb17c58_53.first = .yes) ∧
      (b.applies check_7748fcb17c58_53.second = .yes ∧ b.occurrence check_7748fcb17c58_53.second = .yes) :=
  review_iff check_7748fcb17c58_53 a b
example : tests check_7748fcb17c58_53 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
