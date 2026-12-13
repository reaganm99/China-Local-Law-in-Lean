import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第四十一条（节选）　企业工会的经费、财产和企业拨给工会使用的不动产受法律保护，任何组织和个人不得侵占、挪用和任意调拨，且不得无故作为所在企业财产予以查封、扣押、冻结和清偿债务。
相邻行为分别核对禁止与禁止
-/
def check_12f2dd1ceadb_41 : Rule :=
  ⟨⟨"企业工会的经费、财产和企业拨给工会使用的不动产受法律保护，任何组织和个人", .ban, "侵占、挪用和任意调拨"⟩, ⟨"且", .ban, "无故作为所在企业财产予以查封、扣押、冻结和清偿债务"⟩⟩
theorem rule_12f2dd1ceadb_41 (a b : Evidence) :
    review check_12f2dd1ceadb_41 a b =
      (interpret check_12f2dd1ceadb_41.first.mode .yes, interpret check_12f2dd1ceadb_41.second.mode .yes) ↔
      (a.applies check_12f2dd1ceadb_41.first = .yes ∧ a.occurrence check_12f2dd1ceadb_41.first = .yes) ∧
      (b.applies check_12f2dd1ceadb_41.second = .yes ∧ b.occurrence check_12f2dd1ceadb_41.second = .yes) :=
  review_iff check_12f2dd1ceadb_41 a b
example : tests check_12f2dd1ceadb_41 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第十六条（节选）　环境保护主管部门应当会同县级以上人民政府水行政主管部门、农业主管部门加强农田灌溉用水水质监测，对不符合农田灌溉水质标准的污水，应当采取相应措施，防止污染土壤、农产品和地下水。
相邻行为分别核对义务与义务
-/
def check_9daca2d18a89_16 : Rule :=
  ⟨⟨"环境保护主管部门", .duty, "会同县级以上人民政府水行政主管部门、农业主管部门加强农田灌溉用水水质监测，对不符合农田灌溉水质标准的污水"⟩, ⟨"", .duty, "采取相应措施，防止污染土壤、农产品和地下水"⟩⟩
theorem rule_9daca2d18a89_16 (a b : Evidence) :
    review check_9daca2d18a89_16 a b =
      (interpret check_9daca2d18a89_16.first.mode .yes, interpret check_9daca2d18a89_16.second.mode .yes) ↔
      (a.applies check_9daca2d18a89_16.first = .yes ∧ a.occurrence check_9daca2d18a89_16.first = .yes) ∧
      (b.applies check_9daca2d18a89_16.second = .yes ∧ b.occurrence check_9daca2d18a89_16.second = .yes) :=
  review_iff check_9daca2d18a89_16 a b
example : tests check_9daca2d18a89_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第十九条（节选）　其中从城市到上述地区工作并具有高、中级专业技术职务的教师，可以回到本省行政区域内的原户籍所在地或者其配偶、子女工作所在地定居，公安机关应当为其办理户籍迁移手续。
相邻行为分别核对可选行为与义务
-/
def check_653be1cb680f_19 : Rule :=
  ⟨⟨"其中从城市到上述地区工作并具有高、中级专业技术职务的教师，", .option, "回到本省行政区域内的原户籍所在地或者其配偶、子女工作所在地定居"⟩, ⟨"公安机关", .duty, "为其办理户籍迁移手续"⟩⟩
theorem rule_653be1cb680f_19 (a b : Evidence) :
    review check_653be1cb680f_19 a b =
      (interpret check_653be1cb680f_19.first.mode .yes, interpret check_653be1cb680f_19.second.mode .yes) ↔
      (a.applies check_653be1cb680f_19.first = .yes ∧ a.occurrence check_653be1cb680f_19.first = .yes) ∧
      (b.applies check_653be1cb680f_19.second = .yes ∧ b.occurrence check_653be1cb680f_19.second = .yes) :=
  review_iff check_653be1cb680f_19 a b
example : tests check_653be1cb680f_19 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第二十五条（节选）　煤炭管理部门和有关部门的监督检查人员进行监督检查时，有权向煤矿企业、煤炭经营企业了解有关执行煤炭法律、法规的情况，查阅、复制有关资料，并有权进入现场检查。
相邻行为分别核对权利与权利
-/
def check_837e4969f6ce_25 : Rule :=
  ⟨⟨"煤炭管理部门和有关部门的监督检查人员进行监督检查时，", .right, "向煤矿企业、煤炭经营企业了解有关执行煤炭法律、法规的情况，查阅、复制有关资料"⟩, ⟨"并", .right, "进入现场检查"⟩⟩
theorem rule_837e4969f6ce_25 (a b : Evidence) :
    review check_837e4969f6ce_25 a b =
      (interpret check_837e4969f6ce_25.first.mode .yes, interpret check_837e4969f6ce_25.second.mode .yes) ↔
      (a.applies check_837e4969f6ce_25.first = .yes ∧ a.occurrence check_837e4969f6ce_25.first = .yes) ∧
      (b.applies check_837e4969f6ce_25.second = .yes ∧ b.occurrence check_837e4969f6ce_25.second = .yes) :=
  review_iff check_837e4969f6ce_25 a b
example : tests check_837e4969f6ce_25 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第九条（节选）　数据处理者对在开展数据处理活动中所知悉的个人隐私、个人信息、商业秘密和保密商务信息等数据，应当依法予以保密，不得泄露或者非法向他人提供。
相邻行为分别核对义务与禁止
-/
def check_bd71bb2d39e5_9 : Rule :=
  ⟨⟨"数据处理者对在开展数据处理活动中所知悉的个人隐私、个人信息、商业秘密和保密商务信息等数据，", .duty, "依法予以保密"⟩, ⟨"", .ban, "泄露或者非法向他人提供"⟩⟩
theorem rule_bd71bb2d39e5_9 (a b : Evidence) :
    review check_bd71bb2d39e5_9 a b =
      (interpret check_bd71bb2d39e5_9.first.mode .yes, interpret check_bd71bb2d39e5_9.second.mode .yes) ↔
      (a.applies check_bd71bb2d39e5_9.first = .yes ∧ a.occurrence check_bd71bb2d39e5_9.first = .yes) ∧
      (b.applies check_bd71bb2d39e5_9.second = .yes ∧ b.occurrence check_bd71bb2d39e5_9.second = .yes) :=
  review_iff check_bd71bb2d39e5_9 a b
example : tests check_bd71bb2d39e5_9 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第六十二条（节选）　国家综合性消防救援队、专职消防救援队、综合性应急救援队在执行火灾扑救、应急救援任务时，交通执勤人员应当保证消防车优先通行，必要时实行交通管制，可以使用封闭或者限制通行的道路、空场；
相邻行为分别核对义务与可选行为
-/
def check_af7a4912421b_62 : Rule :=
  ⟨⟨"国家综合性消防救援队、专职消防救援队、综合性应急救援队在执行火灾扑救、应急救援任务时，交通执勤人员", .duty, "保证消防车优先通行，必要时实行交通管制"⟩, ⟨"", .option, "使用封闭或者限制通行的道路、空场"⟩⟩
theorem rule_af7a4912421b_62 (a b : Evidence) :
    review check_af7a4912421b_62 a b =
      (interpret check_af7a4912421b_62.first.mode .yes, interpret check_af7a4912421b_62.second.mode .yes) ↔
      (a.applies check_af7a4912421b_62.first = .yes ∧ a.occurrence check_af7a4912421b_62.first = .yes) ∧
      (b.applies check_af7a4912421b_62.second = .yes ∧ b.occurrence check_af7a4912421b_62.second = .yes) :=
  review_iff check_af7a4912421b_62 a b
example : tests check_af7a4912421b_62 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第四十条（节选）　渔用药品、饲料和饲料添加剂生产企业应当按照国家规定的标准和要求进行生产，不得生产不符合质量标准的产品。
相邻行为分别核对义务与禁止
-/
def check_1aa3b7c3a431_40 : Rule :=
  ⟨⟨"渔用药品、饲料和饲料添加剂生产企业", .duty, "按照国家规定的标准和要求进行生产"⟩, ⟨"", .ban, "生产不符合质量标准的产品"⟩⟩
theorem rule_1aa3b7c3a431_40 (a b : Evidence) :
    review check_1aa3b7c3a431_40 a b =
      (interpret check_1aa3b7c3a431_40.first.mode .yes, interpret check_1aa3b7c3a431_40.second.mode .yes) ↔
      (a.applies check_1aa3b7c3a431_40.first = .yes ∧ a.occurrence check_1aa3b7c3a431_40.first = .yes) ∧
      (b.applies check_1aa3b7c3a431_40.second = .yes ∧ b.occurrence check_1aa3b7c3a431_40.second = .yes) :=
  review_iff check_1aa3b7c3a431_40 a b
example : tests check_1aa3b7c3a431_40 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第四十四条（节选）　物业服务企业可以根据物业服务合同的约定，聘请专业经营者承担电梯、防雷装置、消防器材等设备维修养护、检测，清洁卫生、园林绿化、工程施工等专项服务，但不得将物业管理区域内的全部物业服务一并委托或者转交给其他单位或者个人。
相邻行为分别核对可选行为与禁止
-/
def check_6f620ce6e5e2_44 : Rule :=
  ⟨⟨"物业服务企业", .option, "根据物业服务合同的约定，聘请专业经营者承担电梯、防雷装置、消防器材等设备维修养护、检测，清洁卫生、园林绿化、工程施工等专项服务"⟩, ⟨"但", .ban, "将物业管理区域内的全部物业服务一并委托或者转交给其他单位或者个人"⟩⟩
theorem rule_6f620ce6e5e2_44 (a b : Evidence) :
    review check_6f620ce6e5e2_44 a b =
      (interpret check_6f620ce6e5e2_44.first.mode .yes, interpret check_6f620ce6e5e2_44.second.mode .yes) ↔
      (a.applies check_6f620ce6e5e2_44.first = .yes ∧ a.occurrence check_6f620ce6e5e2_44.first = .yes) ∧
      (b.applies check_6f620ce6e5e2_44.second = .yes ∧ b.occurrence check_6f620ce6e5e2_44.second = .yes) :=
  review_iff check_6f620ce6e5e2_44 a b
example : tests check_6f620ce6e5e2_44 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第十三条（节选）　省人民代表大会常务委员会在省人民代表大会闭会期间，可以对省人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_797d3d25c0f4_13 : Rule :=
  ⟨⟨"省人民代表大会常务委员会在省人民代表大会闭会期间，", .option, "对省人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但", .ban, "同该法规的基本原则相抵触"⟩⟩
theorem rule_797d3d25c0f4_13 (a b : Evidence) :
    review check_797d3d25c0f4_13 a b =
      (interpret check_797d3d25c0f4_13.first.mode .yes, interpret check_797d3d25c0f4_13.second.mode .yes) ↔
      (a.applies check_797d3d25c0f4_13.first = .yes ∧ a.occurrence check_797d3d25c0f4_13.first = .yes) ∧
      (b.applies check_797d3d25c0f4_13.second = .yes ∧ b.occurrence check_797d3d25c0f4_13.second = .yes) :=
  review_iff check_797d3d25c0f4_13 a b
example : tests check_797d3d25c0f4_13 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
