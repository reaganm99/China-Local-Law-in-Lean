import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第七条（节选）　教育行政部门负责部署、指导、协调、监督、检查学校学生伤害事故的预防和处理工作，指导学校建立健全相应的安全管理制度，监督检查学校安全管理制度、有关应急预案和学生伤害事故预防措施的落实情况。
分句明示机构与承办事项
-/
def check_14effadbe613_7 : Rule :=
  ⟨"教育行政部门", "负责部署、指导、协调、监督、检查学校学生伤害事故的预防和处理工作，指导学校建立健全相应的安全管理制度，监督检查学校安全管理制度、有关应急预案和学生伤害事故预防措施的落实情况", .responsible⟩
theorem rule_14effadbe613_7 (e : Evidence) :
    review check_14effadbe613_7 e = finding check_14effadbe613_7.role true ↔ e.sameCase = true ∧
    e.identity check_14effadbe613_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14effadbe613_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14effadbe613_7.office check_14effadbe613_7.remit = .yes :=
  seen_iff check_14effadbe613_7 e
example : tests check_14effadbe613_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第三十三条（节选）　农业机械化主管部门负责本辖区农业机械事故责任的认定和调解处理。
分句明示机构与承办事项
-/
def check_911b9463b56c_33 : Rule :=
  ⟨"农业机械化主管部门", "负责本辖区农业机械事故责任的认定和调解处理", .responsible⟩
theorem rule_911b9463b56c_33 (e : Evidence) :
    review check_911b9463b56c_33 e = finding check_911b9463b56c_33.role true ↔ e.sameCase = true ∧
    e.identity check_911b9463b56c_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_911b9463b56c_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_911b9463b56c_33.office check_911b9463b56c_33.remit = .yes :=
  seen_iff check_911b9463b56c_33 e
example : tests check_911b9463b56c_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第四条（节选）　村民委员会、居民委员会协助做好相关工作。
分句明示机构与承办事项
-/
def check_1328765c49c7_4 : Rule :=
  ⟨"村民委员会、居民委员会", "协助做好相关工作", .responsible⟩
theorem rule_1328765c49c7_4 (e : Evidence) :
    review check_1328765c49c7_4 e = finding check_1328765c49c7_4.role true ↔ e.sameCase = true ∧
    e.identity check_1328765c49c7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1328765c49c7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1328765c49c7_4.office check_1328765c49c7_4.remit = .yes :=
  seen_iff check_1328765c49c7_4 e
example : tests check_1328765c49c7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第七条（节选）　村民委员会、居民委员会协助做好相关工作。
分句明示机构与承办事项
-/
def check_1328765c49c7_7 : Rule :=
  ⟨"村民委员会、居民委员会", "协助做好相关工作", .responsible⟩
theorem rule_1328765c49c7_7 (e : Evidence) :
    review check_1328765c49c7_7 e = finding check_1328765c49c7_7.role true ↔ e.sameCase = true ∧
    e.identity check_1328765c49c7_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1328765c49c7_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1328765c49c7_7.office check_1328765c49c7_7.remit = .yes :=
  seen_iff check_1328765c49c7_7 e
example : tests check_1328765c49c7_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第三十条（节选）　司法行政部门会同卫生健康行政部门组建医疗纠纷人民调解法学、医学等专家咨询组织，为医疗纠纷调解提供专业咨询。
分句明示机构与承办事项
-/
def check_140d761491b5_30 : Rule :=
  ⟨"司法行政部门", "会同卫生健康行政部门组建医疗纠纷人民调解法学、医学等专家咨询组织，为医疗纠纷调解提供专业咨询", .responsible⟩
theorem rule_140d761491b5_30 (e : Evidence) :
    review check_140d761491b5_30 e = finding check_140d761491b5_30.role true ↔ e.sameCase = true ∧
    e.identity check_140d761491b5_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_140d761491b5_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_140d761491b5_30.office check_140d761491b5_30.remit = .yes :=
  seen_iff check_140d761491b5_30 e
example : tests check_140d761491b5_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第六条（节选）　村民委员会协助乡镇人民政府开展工作。
分句明示机构与承办事项
-/
def check_390bd60ff713_6 : Rule :=
  ⟨"村民委员会", "协助乡镇人民政府开展工作", .responsible⟩
theorem rule_390bd60ff713_6 (e : Evidence) :
    review check_390bd60ff713_6 e = finding check_390bd60ff713_6.role true ↔ e.sameCase = true ∧
    e.identity check_390bd60ff713_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_390bd60ff713_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_390bd60ff713_6.office check_390bd60ff713_6.remit = .yes :=
  seen_iff check_390bd60ff713_6 e
example : tests check_390bd60ff713_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第五条（节选）　人大街道工委在中国共产党街道工作委员会领导下组织街道居民议事组织开展工作，发挥街道辖区内人大代表、人民群众在坚持和发展全过程人民民主中的作用。
分句明示机构与承办事项
-/
def check_123c48696ff8_5 : Rule :=
  ⟨"人大街道工委在中国共产党街道工作委员会", "领导下组织街道居民议事组织开展工作，发挥街道辖区内人大代表、人民群众在坚持和发展全过程人民民主中的作用", .responsible⟩
theorem rule_123c48696ff8_5 (e : Evidence) :
    review check_123c48696ff8_5 e = finding check_123c48696ff8_5.role true ↔ e.sameCase = true ∧
    e.identity check_123c48696ff8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_123c48696ff8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_123c48696ff8_5.office check_123c48696ff8_5.remit = .yes :=
  seen_iff check_123c48696ff8_5 e
example : tests check_123c48696ff8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第三十一条（节选）　教育督导机构和有关部门按照职能分工、管理权限和有关规定，对被督导单位、有关人员进行内部监督和责任追究，实施教育督导问责。
分句明示机构与承办事项
-/
def check_762e8b9b192b_31 : Rule :=
  ⟨"教育督导机构和有关部门", "按照职能分工、管理权限和有关规定，对被督导单位、有关人员进行内部监督和责任追究，实施教育督导问责", .responsible⟩
theorem rule_762e8b9b192b_31 (e : Evidence) :
    review check_762e8b9b192b_31 e = finding check_762e8b9b192b_31.role true ↔ e.sameCase = true ∧
    e.identity check_762e8b9b192b_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_762e8b9b192b_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_762e8b9b192b_31.office check_762e8b9b192b_31.remit = .yes :=
  seen_iff check_762e8b9b192b_31 e
example : tests check_762e8b9b192b_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第七条（节选）　省核应急委员会成员单位以及其他有关部门和单位按照各自职责做好核事故预防和应急工作。
分句明示机构与承办事项
-/
def check_933d4736365f_7 : Rule :=
  ⟨"省核应急委员会成员单位以及其他有关部门和单位", "按照各自职责做好核事故预防和应急工作", .responsible⟩
theorem rule_933d4736365f_7 (e : Evidence) :
    review check_933d4736365f_7 e = finding check_933d4736365f_7.role true ↔ e.sameCase = true ∧
    e.identity check_933d4736365f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_933d4736365f_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_933d4736365f_7.office check_933d4736365f_7.remit = .yes :=
  seen_iff check_933d4736365f_7 e
example : tests check_933d4736365f_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第九条（节选）　运输机场建设项目法人或者机场管理机构负责编制运输机场总体规划。
分句明示机构与承办事项
-/
def check_7995fee0d640_9 : Rule :=
  ⟨"运输机场建设项目法人或者机场管理机构", "负责编制运输机场总体规划", .responsible⟩
theorem rule_7995fee0d640_9 (e : Evidence) :
    review check_7995fee0d640_9 e = finding check_7995fee0d640_9.role true ↔ e.sameCase = true ∧
    e.identity check_7995fee0d640_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7995fee0d640_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7995fee0d640_9.office check_7995fee0d640_9.remit = .yes :=
  seen_iff check_7995fee0d640_9 e
example : tests check_7995fee0d640_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第四条（节选）　长江航运公安机关所属公安机构按照职责分工做好水域治安管理工作。
分句明示机构与承办事项
-/
def check_0ff3dfd51d73_4 : Rule :=
  ⟨"长江航运公安机关所属公安机构", "按照职责分工做好水域治安管理工作", .responsible⟩
theorem rule_0ff3dfd51d73_4 (e : Evidence) :
    review check_0ff3dfd51d73_4 e = finding check_0ff3dfd51d73_4.role true ↔ e.sameCase = true ∧
    e.identity check_0ff3dfd51d73_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0ff3dfd51d73_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0ff3dfd51d73_4.office check_0ff3dfd51d73_4.remit = .yes :=
  seen_iff check_0ff3dfd51d73_4 e
example : tests check_0ff3dfd51d73_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第二十二条（节选）　县级以上地方人民政府及其有关部门根据生物多样性保护需要，制定珍贵、濒危物种的迁地保护方案；
分句明示机构与承办事项
-/
def check_022ee3b00685_22 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门", "根据生物多样性保护需要，制定珍贵、濒危物种的迁地保护方案", .responsible⟩
theorem rule_022ee3b00685_22 (e : Evidence) :
    review check_022ee3b00685_22 e = finding check_022ee3b00685_22.role true ↔ e.sameCase = true ∧
    e.identity check_022ee3b00685_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_022ee3b00685_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_022ee3b00685_22.office check_022ee3b00685_22.remit = .yes :=
  seen_iff check_022ee3b00685_22 e
example : tests check_022ee3b00685_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第三十七条（节选）　卫生健康部门依照相关规定，对产生职业病危害的用人单位按照职业病危害综合风险类别实施分类管理，推行差异化执法，提高监管效能。
分句明示机构与承办事项
-/
def check_c8722aaca1a0_37 : Rule :=
  ⟨"卫生健康部门", "依照相关规定，对产生职业病危害的用人单位按照职业病危害综合风险类别实施分类管理，推行差异化执法，提高监管效能", .responsible⟩
theorem rule_c8722aaca1a0_37 (e : Evidence) :
    review check_c8722aaca1a0_37 e = finding check_c8722aaca1a0_37.role true ↔ e.sameCase = true ∧
    e.identity check_c8722aaca1a0_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c8722aaca1a0_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c8722aaca1a0_37.office check_c8722aaca1a0_37.remit = .yes :=
  seen_iff check_c8722aaca1a0_37 e
example : tests check_c8722aaca1a0_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第六条（节选）　省食品药品安全委员会负责分析本省食品安全形势，研究部署、统筹指导食品安全工作，督促落实食品安全监督管理责任。
分句明示机构与承办事项
-/
def check_62d68ff1a1b0_6 : Rule :=
  ⟨"省食品药品安全委员会", "负责分析本省食品安全形势，研究部署、统筹指导食品安全工作，督促落实食品安全监督管理责任", .responsible⟩
theorem rule_62d68ff1a1b0_6 (e : Evidence) :
    review check_62d68ff1a1b0_6 e = finding check_62d68ff1a1b0_6.role true ↔ e.sameCase = true ∧
    e.identity check_62d68ff1a1b0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62d68ff1a1b0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62d68ff1a1b0_6.office check_62d68ff1a1b0_6.remit = .yes :=
  seen_iff check_62d68ff1a1b0_6 e
example : tests check_62d68ff1a1b0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
