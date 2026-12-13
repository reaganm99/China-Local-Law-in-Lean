import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第十四条（节选）　代表建议、批评和意见在交办前可以通过信息化系统或者纸质件提出撤回。
可选行为记录
-/
def check_f8b6c7fc22d6_14 : Rule :=
  ⟨"代表建议、批评和意见在交办前", "通过信息化系统或者纸质件提出撤回", .ordinary⟩
theorem rule_f8b6c7fc22d6_14 (e : Evidence) :
    (review check_f8b6c7fc22d6_14 e = success check_f8b6c7fc22d6_14.mode ↔
      e.scope check_f8b6c7fc22d6_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f8b6c7fc22d6_14 e = .yes ∧ e.actionRecord check_f8b6c7fc22d6_14.action = .yes) ∧
    (review check_f8b6c7fc22d6_14 e = .unused ↔
      e.scope check_f8b6c7fc22d6_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f8b6c7fc22d6_14 e, unused_iff check_f8b6c7fc22d6_14 e⟩
example : tests check_f8b6c7fc22d6_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第三十九条（节选）　各区人民代表大会代表建议、批评和意见的办理工作，可以参照本办法执行。
可选行为记录
-/
def check_f8b6c7fc22d6_39 : Rule :=
  ⟨"各区人民代表大会代表建议、批评和意见的办理工作，", "参照本办法执行", .ordinary⟩
theorem rule_f8b6c7fc22d6_39 (e : Evidence) :
    (review check_f8b6c7fc22d6_39 e = success check_f8b6c7fc22d6_39.mode ↔
      e.scope check_f8b6c7fc22d6_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f8b6c7fc22d6_39 e = .yes ∧ e.actionRecord check_f8b6c7fc22d6_39.action = .yes) ∧
    (review check_f8b6c7fc22d6_39 e = .unused ↔
      e.scope check_f8b6c7fc22d6_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f8b6c7fc22d6_39 e, unused_iff check_f8b6c7fc22d6_39 e⟩
example : tests check_f8b6c7fc22d6_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第三十五条（节选）　常务委员会会议对法规案进行审议一般采用分组会议审议方式进行，也可以采用联组会议或者全体会议审议。
可选行为记录
-/
def check_1da5582e4105_35 : Rule :=
  ⟨"常务委员会会议对法规案进行审议一般采用分组会议审议方式进行，也", "采用联组会议或者全体会议审议", .ordinary⟩
theorem rule_1da5582e4105_35 (e : Evidence) :
    (review check_1da5582e4105_35 e = success check_1da5582e4105_35.mode ↔
      e.scope check_1da5582e4105_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1da5582e4105_35 e = .yes ∧ e.actionRecord check_1da5582e4105_35.action = .yes) ∧
    (review check_1da5582e4105_35 e = .unused ↔
      e.scope check_1da5582e4105_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1da5582e4105_35 e, unused_iff check_1da5582e4105_35 e⟩
example : tests check_1da5582e4105_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第十五条（节选）　劳动者本人要求安排补休的，用人单位可以安排补休而不支付加班工资，补休时间不少于加班时间的三倍。
可选行为记录
-/
def check_6a04c9e59538_15 : Rule :=
  ⟨"劳动者本人要求安排补休的，用人单位", "安排补休而不支付加班工资，补休时间不少于加班时间的三倍", .ordinary⟩
theorem rule_6a04c9e59538_15 (e : Evidence) :
    (review check_6a04c9e59538_15 e = success check_6a04c9e59538_15.mode ↔
      e.scope check_6a04c9e59538_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6a04c9e59538_15 e = .yes ∧ e.actionRecord check_6a04c9e59538_15.action = .yes) ∧
    (review check_6a04c9e59538_15 e = .unused ↔
      e.scope check_6a04c9e59538_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6a04c9e59538_15 e, unused_iff check_6a04c9e59538_15 e⟩
example : tests check_6a04c9e59538_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第八条（节选）　海域使用权可以通过申请或者出让的方式取得。
可选行为记录
-/
def check_f2cb1e6fbf80_8 : Rule :=
  ⟨"海域使用权", "通过申请或者出让的方式取得", .ordinary⟩
theorem rule_f2cb1e6fbf80_8 (e : Evidence) :
    (review check_f2cb1e6fbf80_8 e = success check_f2cb1e6fbf80_8.mode ↔
      e.scope check_f2cb1e6fbf80_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f2cb1e6fbf80_8 e = .yes ∧ e.actionRecord check_f2cb1e6fbf80_8.action = .yes) ∧
    (review check_f2cb1e6fbf80_8 e = .unused ↔
      e.scope check_f2cb1e6fbf80_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f2cb1e6fbf80_8 e, unused_iff check_f2cb1e6fbf80_8 e⟩
example : tests check_f2cb1e6fbf80_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第十四条（节选）　生态环境主管部门和其他负有生态环境保护监督管理职能的部门可以对生态环境问题突出并造成不良影响的相关企业，约谈企业法定代表人或者负责人，要求其采取措施及时改正。
可选行为记录
-/
def check_993539fdd7ec_14 : Rule :=
  ⟨"生态环境主管部门和其他负有生态环境保护监督管理职能的部门", "对生态环境问题突出并造成不良影响的相关企业，约谈企业法定代表人或者负责人，要求其采取措施及时改正", .ordinary⟩
theorem rule_993539fdd7ec_14 (e : Evidence) :
    (review check_993539fdd7ec_14 e = success check_993539fdd7ec_14.mode ↔
      e.scope check_993539fdd7ec_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_993539fdd7ec_14 e = .yes ∧ e.actionRecord check_993539fdd7ec_14.action = .yes) ∧
    (review check_993539fdd7ec_14 e = .unused ↔
      e.scope check_993539fdd7ec_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_993539fdd7ec_14 e, unused_iff check_993539fdd7ec_14 e⟩
example : tests check_993539fdd7ec_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
