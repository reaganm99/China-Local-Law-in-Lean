import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第四十四条（节选）　县级以上地方各级人民政府应当依托政务服务大厅和一体化政务服务平台，为中小企业办理行政许可以及其他政务服务事项提供便捷服务。
同句分段核对义务与可选行为
-/
def check_34ba5e16deec_44 : Rule :=
  ⟨⟨"县级以上地方各级人民政府", .duty, "依托政务服务大厅和一体化政务服务平台"⟩, ⟨"为中小企业办理行政许", .option, "及其他政务服务事项提供便捷服务"⟩⟩
theorem rule_34ba5e16deec_44 (a b : Evidence) :
    review check_34ba5e16deec_44 a b =
      (interpret check_34ba5e16deec_44.first.mode .yes, interpret check_34ba5e16deec_44.second.mode .yes) ↔
      (a.applies check_34ba5e16deec_44.first = .yes ∧ a.occurrence check_34ba5e16deec_44.first = .yes) ∧
      (b.applies check_34ba5e16deec_44.second = .yes ∧ b.occurrence check_34ba5e16deec_44.second = .yes) :=
  review_iff check_34ba5e16deec_44 a b
example : tests check_34ba5e16deec_44 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第六条（节选）　公路规划编制应当坚持科学、规范、公开和公众参与的原则，规划编制时应当进行听证和专家论证。
同句分段核对义务与义务
-/
def check_2767d51d3de0_6 : Rule :=
  ⟨⟨"公路规划编制", .duty, "坚持科学、规范、公开和公众参与的原则"⟩, ⟨"规划编制时", .duty, "进行听证和专家论证"⟩⟩
theorem rule_2767d51d3de0_6 (a b : Evidence) :
    review check_2767d51d3de0_6 a b =
      (interpret check_2767d51d3de0_6.first.mode .yes, interpret check_2767d51d3de0_6.second.mode .yes) ↔
      (a.applies check_2767d51d3de0_6.first = .yes ∧ a.occurrence check_2767d51d3de0_6.first = .yes) ∧
      (b.applies check_2767d51d3de0_6.second = .yes ∧ b.occurrence check_2767d51d3de0_6.second = .yes) :=
  review_iff check_2767d51d3de0_6 a b
example : tests check_2767d51d3de0_6 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第二十三条（节选）　专利权人和专利实施被许可方，有权在其专利产品或者专利产品的包装上标注专利标记，专利标记的标注方式应当符合相关规定。
同句分段核对权利与义务
-/
def check_f1f6318e690d_23 : Rule :=
  ⟨⟨"专利权人和专利实施被许可方，", .right, "在其专利产品或者专利产品的包装上标注专利标记"⟩, ⟨"专利标记的标注方式", .duty, "符合相关规定"⟩⟩
theorem rule_f1f6318e690d_23 (a b : Evidence) :
    review check_f1f6318e690d_23 a b =
      (interpret check_f1f6318e690d_23.first.mode .yes, interpret check_f1f6318e690d_23.second.mode .yes) ↔
      (a.applies check_f1f6318e690d_23.first = .yes ∧ a.occurrence check_f1f6318e690d_23.first = .yes) ∧
      (b.applies check_f1f6318e690d_23.second = .yes ∧ b.occurrence check_f1f6318e690d_23.second = .yes) :=
  review_iff check_f1f6318e690d_23 a b
example : tests check_f1f6318e690d_23 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第二十四条（节选）　内部审计人员应当在获取审计证据的基础上编制审计工作底稿，审计组组长应当对审计工作底稿进行审核。
同句分段核对义务与义务
-/
def check_d6cd9254226c_24 : Rule :=
  ⟨⟨"内部审计人员", .duty, "在获取审计证据的基础上编制审计工作底稿"⟩, ⟨"审计组组长", .duty, "对审计工作底稿进行审核"⟩⟩
theorem rule_d6cd9254226c_24 (a b : Evidence) :
    review check_d6cd9254226c_24 a b =
      (interpret check_d6cd9254226c_24.first.mode .yes, interpret check_d6cd9254226c_24.second.mode .yes) ↔
      (a.applies check_d6cd9254226c_24.first = .yes ∧ a.occurrence check_d6cd9254226c_24.first = .yes) ∧
      (b.applies check_d6cd9254226c_24.second = .yes ∧ b.occurrence check_d6cd9254226c_24.second = .yes) :=
  review_iff check_d6cd9254226c_24 a b
example : tests check_d6cd9254226c_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第二十二条（节选）　重要农村公路建设项目应当单独招标，一般农村公路建设项目可以多个项目合并招标。
同句分段核对义务与可选行为
-/
def check_a98e25c936a4_22 : Rule :=
  ⟨⟨"重要农村公路建设项目", .duty, "单独招标"⟩, ⟨"一般农村公路建设项目", .option, "多个项目合并招标"⟩⟩
theorem rule_a98e25c936a4_22 (a b : Evidence) :
    review check_a98e25c936a4_22 a b =
      (interpret check_a98e25c936a4_22.first.mode .yes, interpret check_a98e25c936a4_22.second.mode .yes) ↔
      (a.applies check_a98e25c936a4_22.first = .yes ∧ a.occurrence check_a98e25c936a4_22.first = .yes) ∧
      (b.applies check_a98e25c936a4_22.second = .yes ∧ b.occurrence check_a98e25c936a4_22.second = .yes) :=
  review_iff check_a98e25c936a4_22 a b
example : tests check_a98e25c936a4_22 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第二十三条（节选）　农村集体经济组织成员大会五分之一以上具有表决权的成员或者成员代表大会三分之一以上的成员代表可以联名提请罢免理事会成员、监事会成员，理事会应当在收到罢免议案二十日内召集成员大会或者成员代表大会作出决议。
同句分段核对可选行为与义务
-/
def check_54a20cbc41e7_23 : Rule :=
  ⟨⟨"农村集体经济组织成员大会五分之一以上具有表决权的成员或者成员代表大会三分之一以上的成员代表", .option, "联名提请罢免理事会成员、监事会成员"⟩, ⟨"理事会", .duty, "在收到罢免议案二十日内召集成员大会或者成员代表大会作出决议"⟩⟩
theorem rule_54a20cbc41e7_23 (a b : Evidence) :
    review check_54a20cbc41e7_23 a b =
      (interpret check_54a20cbc41e7_23.first.mode .yes, interpret check_54a20cbc41e7_23.second.mode .yes) ↔
      (a.applies check_54a20cbc41e7_23.first = .yes ∧ a.occurrence check_54a20cbc41e7_23.first = .yes) ∧
      (b.applies check_54a20cbc41e7_23.second = .yes ∧ b.occurrence check_54a20cbc41e7_23.second = .yes) :=
  review_iff check_54a20cbc41e7_23 a b
example : tests check_54a20cbc41e7_23 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第十六条（节选）　典当行应当按照批准的范围经营业务，建立健全财务会计制度和内部审计制度，在典当期内不得出租、质押、抵押和使用典当物。
同句分段核对义务与禁止
-/
def check_11fdf6b33132_16 : Rule :=
  ⟨⟨"典当行", .duty, "按照批准的范围经营业务，建立健全财务会计制度和内部审计制度"⟩, ⟨"在典当期内", .ban, "出租、质押、抵押和使用典当物"⟩⟩
theorem rule_11fdf6b33132_16 (a b : Evidence) :
    review check_11fdf6b33132_16 a b =
      (interpret check_11fdf6b33132_16.first.mode .yes, interpret check_11fdf6b33132_16.second.mode .yes) ↔
      (a.applies check_11fdf6b33132_16.first = .yes ∧ a.occurrence check_11fdf6b33132_16.first = .yes) ∧
      (b.applies check_11fdf6b33132_16.second = .yes ∧ b.occurrence check_11fdf6b33132_16.second = .yes) :=
  review_iff check_11fdf6b33132_16 a b
example : tests check_11fdf6b33132_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第六十一条（节选）　临时建设用地不得修建永久性建（构）筑物，临时建（构）筑物不得改变临时建设工程规划批准文件规定的用途或者进行转让、出租、抵押。
同句分段核对禁止与禁止
-/
def check_8797dac80494_61 : Rule :=
  ⟨⟨"临时建设用地", .ban, "修建永久性建（构）筑物"⟩, ⟨"临时建（构）筑物", .ban, "改变临时建设工程规划批准文件规定的用途或者进行转让、出租、抵押"⟩⟩
theorem rule_8797dac80494_61 (a b : Evidence) :
    review check_8797dac80494_61 a b =
      (interpret check_8797dac80494_61.first.mode .yes, interpret check_8797dac80494_61.second.mode .yes) ↔
      (a.applies check_8797dac80494_61.first = .yes ∧ a.occurrence check_8797dac80494_61.first = .yes) ∧
      (b.applies check_8797dac80494_61.second = .yes ∧ b.occurrence check_8797dac80494_61.second = .yes) :=
  review_iff check_8797dac80494_61 a b
example : tests check_8797dac80494_61 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第四十六条（节选）　管理机构应当会同有关部门为访客及其他进入人员提供必要的救助服务，救助服务可以委托专业救助组织实施。
同句分段核对义务与可选行为
-/
def check_a918762fe453_46 : Rule :=
  ⟨⟨"管理机构", .duty, "会同有关部门为访客及其他进入人员提供必要的救助服务"⟩, ⟨"救助服务", .option, "委托专业救助组织实施"⟩⟩
theorem rule_a918762fe453_46 (a b : Evidence) :
    review check_a918762fe453_46 a b =
      (interpret check_a918762fe453_46.first.mode .yes, interpret check_a918762fe453_46.second.mode .yes) ↔
      (a.applies check_a918762fe453_46.first = .yes ∧ a.occurrence check_a918762fe453_46.first = .yes) ∧
      (b.applies check_a918762fe453_46.second = .yes ∧ b.occurrence check_a918762fe453_46.second = .yes) :=
  review_iff check_a918762fe453_46 a b
example : tests check_a918762fe453_46 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第九条（节选）　经批准筹建的广播电台、电视台、有线广播电视台，应当按照国家规定的建设程序报批，设计、施工和监理必须严格执行国家广播电视技术标准。
同句分段核对义务与义务
-/
def check_e334d9eded5e_9 : Rule :=
  ⟨⟨"经批准筹建的广播电台、电视台、有线广播电视台，", .duty, "按照国家规定的建设程序报批"⟩, ⟨"设计、施工和监理", .duty, "严格执行国家广播电视技术标准"⟩⟩
theorem rule_e334d9eded5e_9 (a b : Evidence) :
    review check_e334d9eded5e_9 a b =
      (interpret check_e334d9eded5e_9.first.mode .yes, interpret check_e334d9eded5e_9.second.mode .yes) ↔
      (a.applies check_e334d9eded5e_9.first = .yes ∧ a.occurrence check_e334d9eded5e_9.first = .yes) ∧
      (b.applies check_e334d9eded5e_9.second = .yes ∧ b.occurrence check_e334d9eded5e_9.second = .yes) :=
  review_iff check_e334d9eded5e_9 a b
example : tests check_e334d9eded5e_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第八条（节选）　其中涉及财务的事项应当按季度定期公开，集体财务往来较多的村应当按月定期公开。
同句分段核对义务与义务
-/
def check_818dbe345820_8 : Rule :=
  ⟨⟨"其中涉及财务的事项", .duty, "按季度定期公开"⟩, ⟨"集体财务往来较多的村", .duty, "按月定期公开"⟩⟩
theorem rule_818dbe345820_8 (a b : Evidence) :
    review check_818dbe345820_8 a b =
      (interpret check_818dbe345820_8.first.mode .yes, interpret check_818dbe345820_8.second.mode .yes) ↔
      (a.applies check_818dbe345820_8.first = .yes ∧ a.occurrence check_818dbe345820_8.first = .yes) ∧
      (b.applies check_818dbe345820_8.second = .yes ∧ b.occurrence check_818dbe345820_8.second = .yes) :=
  review_iff check_818dbe345820_8 a b
example : tests check_818dbe345820_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第四十八条（节选）　省级工商行政管理、质量技术监督等有关行政管理部门发现应当召回的商品，应当责令经营者立即停止销售该商品，并责令其对已售出的商品予以召回。
同句分段核对义务与义务
-/
def check_4ba3cd5029e6_48 : Rule :=
  ⟨⟨"省级工商行政管理、质量技术监督等有关行政管理部门发现", .duty, "召回的商品"⟩, ⟨"", .duty, "责令经营者立即停止销售该商品，并责令其对已售出的商品予以召回"⟩⟩
theorem rule_4ba3cd5029e6_48 (a b : Evidence) :
    review check_4ba3cd5029e6_48 a b =
      (interpret check_4ba3cd5029e6_48.first.mode .yes, interpret check_4ba3cd5029e6_48.second.mode .yes) ↔
      (a.applies check_4ba3cd5029e6_48.first = .yes ∧ a.occurrence check_4ba3cd5029e6_48.first = .yes) ∧
      (b.applies check_4ba3cd5029e6_48.second = .yes ∧ b.occurrence check_4ba3cd5029e6_48.second = .yes) :=
  review_iff check_4ba3cd5029e6_48 a b
example : tests check_4ba3cd5029e6_48 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第二十一条（节选）　在湿地范围内从事科学研究、科普教育、旅游、种植、畜牧、水产养殖、航运等利用活动，应当避免改变湿地的自然状况，不得危害野生动植物生存环境、破坏湿地生态功能，并采取措施减轻对湿地生态功能的不利影响，促进湿地资源可持续利用。
同句分段核对义务与禁止
-/
def check_885e8e373a45_21 : Rule :=
  ⟨⟨"在湿地范围内从事科学研究、科普教育、旅游、种植、畜牧、水产养殖、航运等利用活动，", .duty, "避免改变湿地的自然状况"⟩, ⟨"", .ban, "危害野生动植物生存环境、破坏湿地生态功能，并采取措施减轻对湿地生态功能的不利影响，促进湿地资源可持续利用"⟩⟩
theorem rule_885e8e373a45_21 (a b : Evidence) :
    review check_885e8e373a45_21 a b =
      (interpret check_885e8e373a45_21.first.mode .yes, interpret check_885e8e373a45_21.second.mode .yes) ↔
      (a.applies check_885e8e373a45_21.first = .yes ∧ a.occurrence check_885e8e373a45_21.first = .yes) ∧
      (b.applies check_885e8e373a45_21.second = .yes ∧ b.occurrence check_885e8e373a45_21.second = .yes) :=
  review_iff check_885e8e373a45_21 a b
example : tests check_885e8e373a45_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第十条（节选）　食盐定点批发企业购进食盐时应当查验供货者资质、食盐合格证明文件并取得增值税发票，批发食盐时应当主动出示食盐定点批发企业证书、食盐合格证明文件并向进货者出具增值税发票。
同句分段核对义务与义务
-/
def check_1e9cd5f54d14_10 : Rule :=
  ⟨⟨"食盐定点批发企业购进食盐时", .duty, "查验供货者资质、食盐合格证明文件并取得增值税发票"⟩, ⟨"批发食盐时", .duty, "主动出示食盐定点批发企业证书、食盐合格证明文件并向进货者出具增值税发票"⟩⟩
theorem rule_1e9cd5f54d14_10 (a b : Evidence) :
    review check_1e9cd5f54d14_10 a b =
      (interpret check_1e9cd5f54d14_10.first.mode .yes, interpret check_1e9cd5f54d14_10.second.mode .yes) ↔
      (a.applies check_1e9cd5f54d14_10.first = .yes ∧ a.occurrence check_1e9cd5f54d14_10.first = .yes) ∧
      (b.applies check_1e9cd5f54d14_10.second = .yes ∧ b.occurrence check_1e9cd5f54d14_10.second = .yes) :=
  review_iff check_1e9cd5f54d14_10 a b
example : tests check_1e9cd5f54d14_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第三十六条（节选）　科普经费和社会组织、个人资助科普事业的财产，应当用于科普事业，任何单位或者个人不得克扣、截留、挪用。
同句分段核对义务与禁止
-/
def check_25cf2ed37aa3_36 : Rule :=
  ⟨⟨"科普经费和社会组织、个人资助科普事业的财产，", .duty, "用于科普事业"⟩, ⟨"任何单位或者个人", .ban, "克扣、截留、挪用"⟩⟩
theorem rule_25cf2ed37aa3_36 (a b : Evidence) :
    review check_25cf2ed37aa3_36 a b =
      (interpret check_25cf2ed37aa3_36.first.mode .yes, interpret check_25cf2ed37aa3_36.second.mode .yes) ↔
      (a.applies check_25cf2ed37aa3_36.first = .yes ∧ a.occurrence check_25cf2ed37aa3_36.first = .yes) ∧
      (b.applies check_25cf2ed37aa3_36.second = .yes ∧ b.occurrence check_25cf2ed37aa3_36.second = .yes) :=
  review_iff check_25cf2ed37aa3_36 a b
example : tests check_25cf2ed37aa3_36 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第二十七条（节选）　无蚕种质量合格证的蚕种，蚕种冷库不得安排出、入库，任何单位和个人不得经营和使用。
同句分段核对禁止与禁止
-/
def check_d25c6b33b03c_27 : Rule :=
  ⟨⟨"无蚕种质量合格证的蚕种，蚕种冷库", .ban, "安排出、入库"⟩, ⟨"任何单位和个人", .ban, "经营和使用"⟩⟩
theorem rule_d25c6b33b03c_27 (a b : Evidence) :
    review check_d25c6b33b03c_27 a b =
      (interpret check_d25c6b33b03c_27.first.mode .yes, interpret check_d25c6b33b03c_27.second.mode .yes) ↔
      (a.applies check_d25c6b33b03c_27.first = .yes ∧ a.occurrence check_d25c6b33b03c_27.first = .yes) ∧
      (b.applies check_d25c6b33b03c_27.second = .yes ∧ b.occurrence check_d25c6b33b03c_27.second = .yes) :=
  review_iff check_d25c6b33b03c_27 a b
example : tests check_d25c6b33b03c_27 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第二十四条（节选）　生产、经营定量包装的商品，包装物上必须用法定计量单位标明商品的净含量，其商品净含量的偏差应当符合有关的技术标准或国家定量包装商品计量监督规定。
同句分段核对义务与义务
-/
def check_1cb93e0d50bb_24 : Rule :=
  ⟨⟨"生产、经营定量包装的商品，包装物上", .duty, "用法定计量单位标明商品的净含量"⟩, ⟨"其商品净含量的偏差", .duty, "符合有关的技术标准或国家定量包装商品计量监督规定"⟩⟩
theorem rule_1cb93e0d50bb_24 (a b : Evidence) :
    review check_1cb93e0d50bb_24 a b =
      (interpret check_1cb93e0d50bb_24.first.mode .yes, interpret check_1cb93e0d50bb_24.second.mode .yes) ↔
      (a.applies check_1cb93e0d50bb_24.first = .yes ∧ a.occurrence check_1cb93e0d50bb_24.first = .yes) ∧
      (b.applies check_1cb93e0d50bb_24.second = .yes ∧ b.occurrence check_1cb93e0d50bb_24.second = .yes) :=
  review_iff check_1cb93e0d50bb_24 a b
example : tests check_1cb93e0d50bb_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第三十一条（节选）　邮政专用车辆应当按照国家规定喷涂邮政专用标志色和“中国邮政”标识，其他车辆不得喷涂。
同句分段核对义务与禁止
-/
def check_128215ca4c03_31 : Rule :=
  ⟨⟨"邮政专用车辆", .duty, "按照国家规定喷涂邮政专用标志色和“中国邮政”标识"⟩, ⟨"其他车辆", .ban, "喷涂"⟩⟩
theorem rule_128215ca4c03_31 (a b : Evidence) :
    review check_128215ca4c03_31 a b =
      (interpret check_128215ca4c03_31.first.mode .yes, interpret check_128215ca4c03_31.second.mode .yes) ↔
      (a.applies check_128215ca4c03_31.first = .yes ∧ a.occurrence check_128215ca4c03_31.first = .yes) ∧
      (b.applies check_128215ca4c03_31.second = .yes ∧ b.occurrence check_128215ca4c03_31.second = .yes) :=
  review_iff check_128215ca4c03_31 a b
example : tests check_128215ca4c03_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
