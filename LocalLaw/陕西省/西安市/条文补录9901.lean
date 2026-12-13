import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第十二条（节选）　职工代表任期与职工代表大会届期相同，可以连选连任。
可选行为记录
-/
def check_fbb1087d55a0_12 : Rule :=
  ⟨"职工代表任期与职工代表大会届期相同，", "连选连任", .ordinary⟩
theorem rule_fbb1087d55a0_12 (e : Evidence) :
    (review check_fbb1087d55a0_12 e = success check_fbb1087d55a0_12.mode ↔
      e.scope check_fbb1087d55a0_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fbb1087d55a0_12 e = .yes ∧ e.actionRecord check_fbb1087d55a0_12.action = .yes) ∧
    (review check_fbb1087d55a0_12 e = .unused ↔
      e.scope check_fbb1087d55a0_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fbb1087d55a0_12 e, unused_iff check_fbb1087d55a0_12 e⟩
example : tests check_fbb1087d55a0_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第二十四条（节选）　职工死亡或者被宣告死亡的，职工的继承人、受遗赠人可以提取职工住房公积金账户内的存储余额。
可选行为记录
-/
def check_aa3fb0c3dd9d_24 : Rule :=
  ⟨"职工死亡或者被宣告死亡的，职工的继承人、受遗赠人", "提取职工住房公积金账户内的存储余额", .ordinary⟩
theorem rule_aa3fb0c3dd9d_24 (e : Evidence) :
    (review check_aa3fb0c3dd9d_24 e = success check_aa3fb0c3dd9d_24.mode ↔
      e.scope check_aa3fb0c3dd9d_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_aa3fb0c3dd9d_24 e = .yes ∧ e.actionRecord check_aa3fb0c3dd9d_24.action = .yes) ∧
    (review check_aa3fb0c3dd9d_24 e = .unused ↔
      e.scope check_aa3fb0c3dd9d_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_aa3fb0c3dd9d_24 e, unused_iff check_aa3fb0c3dd9d_24 e⟩
example : tests check_aa3fb0c3dd9d_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第三十四条（节选）　政府举办的养老机构和公建民营养老机构，在满足特困供养老年人养老需求的前提下，剩余床位可以向社会开放，优先保障计划生育特殊家庭老年人以及经济困难的孤寡、失能、残疾、高龄老年人的养老服务需求。
可选行为记录
-/
def check_9d9c457ca49c_34 : Rule :=
  ⟨"政府举办的养老机构和公建民营养老机构，在满足特困供养老年人养老需求的前提下，剩余床位", "向社会开放，优先保障计划生育特殊家庭老年人以及经济困难的孤寡、失能、残疾、高龄老年人的养老服务需求", .ordinary⟩
theorem rule_9d9c457ca49c_34 (e : Evidence) :
    (review check_9d9c457ca49c_34 e = success check_9d9c457ca49c_34.mode ↔
      e.scope check_9d9c457ca49c_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9d9c457ca49c_34 e = .yes ∧ e.actionRecord check_9d9c457ca49c_34.action = .yes) ∧
    (review check_9d9c457ca49c_34 e = .unused ↔
      e.scope check_9d9c457ca49c_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9d9c457ca49c_34 e, unused_iff check_9d9c457ca49c_34 e⟩
example : tests check_9d9c457ca49c_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第三十五条（节选）　法规案涉及经济社会发展重大事项、重大利益调整或者各方面的意见存在重大分歧的，经常务委员会主任会议决定，可以增加审议次数。
可选行为记录
-/
def check_3c64ec771c33_35 : Rule :=
  ⟨"法规案涉及经济社会发展重大事项、重大利益调整或者各方面的意见存在重大分歧的，经常务委员会主任会议决定，", "增加审议次数", .ordinary⟩
theorem rule_3c64ec771c33_35 (e : Evidence) :
    (review check_3c64ec771c33_35 e = success check_3c64ec771c33_35.mode ↔
      e.scope check_3c64ec771c33_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3c64ec771c33_35 e = .yes ∧ e.actionRecord check_3c64ec771c33_35.action = .yes) ∧
    (review check_3c64ec771c33_35 e = .unused ↔
      e.scope check_3c64ec771c33_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3c64ec771c33_35 e, unused_iff check_3c64ec771c33_35 e⟩
example : tests check_3c64ec771c33_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第三十一条（节选）　城管执法部门与有关行政管理部门对城市管理工作中的重大或者专项整治活动，可以联合执法。
可选行为记录
-/
def check_48651fa8bb4e_31 : Rule :=
  ⟨"城管执法部门与有关行政管理部门对城市管理工作中的重大或者专项整治活动，", "联合执法", .ordinary⟩
theorem rule_48651fa8bb4e_31 (e : Evidence) :
    (review check_48651fa8bb4e_31 e = success check_48651fa8bb4e_31.mode ↔
      e.scope check_48651fa8bb4e_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_48651fa8bb4e_31 e = .yes ∧ e.actionRecord check_48651fa8bb4e_31.action = .yes) ∧
    (review check_48651fa8bb4e_31 e = .unused ↔
      e.scope check_48651fa8bb4e_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_48651fa8bb4e_31 e, unused_iff check_48651fa8bb4e_31 e⟩
example : tests check_48651fa8bb4e_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第九条（节选）　企业内以工资收入为主要生活来源的中外职工，承认《中国工会章程》，可以自愿申请加入工会。
可选行为记录
-/
def check_8c883f548e4a_9 : Rule :=
  ⟨"企业内以工资收入为主要生活来源的中外职工，承认《中国工会章程》，", "自愿申请加入工会", .ordinary⟩
theorem rule_8c883f548e4a_9 (e : Evidence) :
    (review check_8c883f548e4a_9 e = success check_8c883f548e4a_9.mode ↔
      e.scope check_8c883f548e4a_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8c883f548e4a_9 e = .yes ∧ e.actionRecord check_8c883f548e4a_9.action = .yes) ∧
    (review check_8c883f548e4a_9 e = .unused ↔
      e.scope check_8c883f548e4a_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8c883f548e4a_9 e, unused_iff check_8c883f548e4a_9 e⟩
example : tests check_8c883f548e4a_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第三十四条（节选）　对全部或者部分使用国有资金的项目，可以暂停项目执行或者暂停资金拨付。
可选行为记录
-/
def check_09679902a487_34 : Rule :=
  ⟨"对全部或者部分使用国有资金的项目，", "暂停项目执行或者暂停资金拨付", .ordinary⟩
theorem rule_09679902a487_34 (e : Evidence) :
    (review check_09679902a487_34 e = success check_09679902a487_34.mode ↔
      e.scope check_09679902a487_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_09679902a487_34 e = .yes ∧ e.actionRecord check_09679902a487_34.action = .yes) ∧
    (review check_09679902a487_34 e = .unused ↔
      e.scope check_09679902a487_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_09679902a487_34 e, unused_iff check_09679902a487_34 e⟩
example : tests check_09679902a487_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第三十七条（节选）　山地、丘陵、沟壑地区的散居农户，可以因地制宜，利用地形地貌，相对集中建设住宅。
可选行为记录
-/
def check_d93acc19c5bc_37 : Rule :=
  ⟨"山地、丘陵、沟壑地区的散居农户，", "因地制宜，利用地形地貌，相对集中建设住宅", .ordinary⟩
theorem rule_d93acc19c5bc_37 (e : Evidence) :
    (review check_d93acc19c5bc_37 e = success check_d93acc19c5bc_37.mode ↔
      e.scope check_d93acc19c5bc_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d93acc19c5bc_37 e = .yes ∧ e.actionRecord check_d93acc19c5bc_37.action = .yes) ∧
    (review check_d93acc19c5bc_37 e = .unused ↔
      e.scope check_d93acc19c5bc_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d93acc19c5bc_37 e, unused_iff check_d93acc19c5bc_37 e⟩
example : tests check_d93acc19c5bc_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第二十四条（节选）　生态特征典型、自然景观适宜、历史和人文价值独特，具有科普宣传教育意义的湿地，可以申报建立以保护湿地生态功能为主，兼顾开展科普宣传教育和生态旅游为目的的湿地公园。
可选行为记录
-/
def check_216763adea20_24 : Rule :=
  ⟨"生态特征典型、自然景观适宜、历史和人文价值独特，具有科普宣传教育意义的湿地，", "申报建立以保护湿地生态功能为主，兼顾开展科普宣传教育和生态旅游为目的的湿地公园", .ordinary⟩
theorem rule_216763adea20_24 (e : Evidence) :
    (review check_216763adea20_24 e = success check_216763adea20_24.mode ↔
      e.scope check_216763adea20_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_216763adea20_24 e = .yes ∧ e.actionRecord check_216763adea20_24.action = .yes) ∧
    (review check_216763adea20_24 e = .unused ↔
      e.scope check_216763adea20_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_216763adea20_24 e, unused_iff check_216763adea20_24 e⟩
example : tests check_216763adea20_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第二十九条（节选）　具有市场应用前景的科技计划项目，可以优先由具备条件的企业牵头组织实施。
可选行为记录
-/
def check_545fe7bb1520_29 : Rule :=
  ⟨"具有市场应用前景的科技计划项目，", "优先由具备条件的企业牵头组织实施", .ordinary⟩
theorem rule_545fe7bb1520_29 (e : Evidence) :
    (review check_545fe7bb1520_29 e = success check_545fe7bb1520_29.mode ↔
      e.scope check_545fe7bb1520_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_545fe7bb1520_29 e = .yes ∧ e.actionRecord check_545fe7bb1520_29.action = .yes) ∧
    (review check_545fe7bb1520_29 e = .unused ↔
      e.scope check_545fe7bb1520_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_545fe7bb1520_29 e, unused_iff check_545fe7bb1520_29 e⟩
example : tests check_545fe7bb1520_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第十八条（节选）　法人股可以按照企业章程规定的条件转让。
可选行为记录
-/
def check_76c98eb6d021_18 : Rule :=
  ⟨"法人股", "按照企业章程规定的条件转让", .ordinary⟩
theorem rule_76c98eb6d021_18 (e : Evidence) :
    (review check_76c98eb6d021_18 e = success check_76c98eb6d021_18.mode ↔
      e.scope check_76c98eb6d021_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_76c98eb6d021_18 e = .yes ∧ e.actionRecord check_76c98eb6d021_18.action = .yes) ∧
    (review check_76c98eb6d021_18 e = .unused ↔
      e.scope check_76c98eb6d021_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_76c98eb6d021_18 e, unused_iff check_76c98eb6d021_18 e⟩
example : tests check_76c98eb6d021_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第三十二条（节选）　法定公积金用于发展生产的部分，经股东大会决定，可以按一定比例提取，转为集体股股本。
可选行为记录
-/
def check_76c98eb6d021_32 : Rule :=
  ⟨"法定公积金用于发展生产的部分，经股东大会决定，", "按一定比例提取，转为集体股股本", .ordinary⟩
theorem rule_76c98eb6d021_32 (e : Evidence) :
    (review check_76c98eb6d021_32 e = success check_76c98eb6d021_32.mode ↔
      e.scope check_76c98eb6d021_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_76c98eb6d021_32 e = .yes ∧ e.actionRecord check_76c98eb6d021_32.action = .yes) ∧
    (review check_76c98eb6d021_32 e = .unused ↔
      e.scope check_76c98eb6d021_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_76c98eb6d021_32 e, unused_iff check_76c98eb6d021_32 e⟩
example : tests check_76c98eb6d021_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
