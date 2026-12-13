import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第二十七条（节选）　（三）历史文化名镇、名村和历史文化街区的建设控制地带内进行新建、扩建等活动的，应当符合保护规划确定的建设控制要求。
触发事实下的义务记录
-/
def check_bf198918c95b_27 : Rule :=
  ⟨"（三）历史文化名镇、名村和历史文化街区的建设控制地带内进行新建、扩建等活动的", "", "符合保护规划确定的建设控制要求", .condition, .duty⟩
theorem rule_bf198918c95b_27 (e : Evidence) :
    review check_bf198918c95b_27 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_bf198918c95b_27.condition = .yes ∧
      e.sameSubject check_bf198918c95b_27.subject = .yes ∧ stageFact check_bf198918c95b_27 e = .yes ∧
      e.occurrence check_bf198918c95b_27.action = .yes :=
  positive_iff check_bf198918c95b_27 e
example : tests check_bf198918c95b_27 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第二十四条（节选）　城市轨道交通建设需要迁移管线或者其他设施的，城市轨道交通经营单位应当与所有权人协商确定迁移方案，所需费用由城市轨道交通经营单位承担。
触发事实下的义务记录
-/
def check_43b306a64e48_24 : Rule :=
  ⟨"城市轨道交通建设需要迁移管线或者其他设施的", "城市轨道交通经营单位", "与所有权人协商确定迁移方案，所需费用由城市轨道交通经营单位承担", .condition, .duty⟩
theorem rule_43b306a64e48_24 (e : Evidence) :
    review check_43b306a64e48_24 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_43b306a64e48_24.condition = .yes ∧
      e.sameSubject check_43b306a64e48_24.subject = .yes ∧ stageFact check_43b306a64e48_24 e = .yes ∧
      e.occurrence check_43b306a64e48_24.action = .yes :=
  positive_iff check_43b306a64e48_24 e
example : tests check_43b306a64e48_24 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第十七条（节选）　登记的房屋为共有的，房屋登记机构应当在房屋所有权证或者登记证明上注明共有人。
触发事实下的义务记录
-/
def check_94a182d77e32_17 : Rule :=
  ⟨"登记的房屋为共有的", "房屋登记机构", "在房屋所有权证或者登记证明上注明共有人", .condition, .duty⟩
theorem rule_94a182d77e32_17 (e : Evidence) :
    review check_94a182d77e32_17 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_94a182d77e32_17.condition = .yes ∧
      e.sameSubject check_94a182d77e32_17.subject = .yes ∧ stageFact check_94a182d77e32_17 e = .yes ∧
      e.occurrence check_94a182d77e32_17.action = .yes :=
  positive_iff check_94a182d77e32_17 e
example : tests check_94a182d77e32_17 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第二十一条（节选）　房屋所有权证、房屋他项权证或者登记证明破损的，权利人可以向房屋登记机构申请换发。
触发事实下的可选路径记录
-/
def check_94a182d77e32_21 : Rule :=
  ⟨"房屋所有权证、房屋他项权证或者登记证明破损的", "权利人", "向房屋登记机构申请换发", .condition, .option⟩
theorem rule_94a182d77e32_21 (e : Evidence) :
    review check_94a182d77e32_21 e = .selected ↔ e.scope = .yes ∧ e.facts check_94a182d77e32_21.condition = .yes ∧
      e.sameSubject check_94a182d77e32_21.subject = .yes ∧ stageFact check_94a182d77e32_21 e = .yes ∧
      e.occurrence check_94a182d77e32_21.action = .yes :=
  positive_iff check_94a182d77e32_21 e
example : tests check_94a182d77e32_21 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第四十一条（节选）　申请注销登记的，应当提交申请书、身份证明或者单位负责人证明和单位资格证明、房屋所有权证。
触发事实下的义务记录
-/
def check_94a182d77e32_41 : Rule :=
  ⟨"申请注销登记的", "", "提交申请书、身份证明或者单位负责人证明和单位资格证明、房屋所有权证", .condition, .duty⟩
theorem rule_94a182d77e32_41 (e : Evidence) :
    review check_94a182d77e32_41 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_94a182d77e32_41.condition = .yes ∧
      e.sameSubject check_94a182d77e32_41.subject = .yes ∧ stageFact check_94a182d77e32_41 e = .yes ∧
      e.occurrence check_94a182d77e32_41.action = .yes :=
  positive_iff check_94a182d77e32_41 e
example : tests check_94a182d77e32_41 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第四十四条（节选）　因人民法院、仲裁委员会生效的法律文书或者人民政府生效的征收决定致使房屋所有权灭失的，房屋登记机构应当依据生效的法律文书或者征收决定，将注销事项记载于房屋登记簿，收回原房屋所有权证或者公告作废。
触发事实下的义务记录
-/
def check_94a182d77e32_44 : Rule :=
  ⟨"因人民法院、仲裁委员会生效的法律文书或者人民政府生效的征收决定致使房屋所有权灭失的", "房屋登记机构", "依据生效的法律文书或者征收决定，将注销事项记载于房屋登记簿，收回原房屋所有权证或者公告作废", .condition, .duty⟩
theorem rule_94a182d77e32_44 (e : Evidence) :
    review check_94a182d77e32_44 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_94a182d77e32_44.condition = .yes ∧
      e.sameSubject check_94a182d77e32_44.subject = .yes ∧ stageFact check_94a182d77e32_44 e = .yes ∧
      e.occurrence check_94a182d77e32_44.action = .yes :=
  positive_iff check_94a182d77e32_44 e
example : tests check_94a182d77e32_44 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第五十一条（节选）　在建房屋在抵押期间竣工的，抵押人在办理房屋所有权初始登记时，房屋登记机构应当在房屋登记簿上载明在建房屋抵押已转为现房抵押，向抵押人颁发房屋所有权证，并向抵押权人换发房屋他项权证。
办理场合下的义务记录
-/
def check_94a182d77e32_51 : Rule :=
  ⟨"在建房屋在抵押期间竣工的，抵押人在办理房屋所有权初始登记时", "房屋登记机构", "在房屋登记簿上载明在建房屋抵押已转为现房抵押，向抵押人颁发房屋所有权证，并向抵押权人换发房屋他项权证", .during, .duty⟩
theorem rule_94a182d77e32_51 (e : Evidence) :
    review check_94a182d77e32_51 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_94a182d77e32_51.condition = .yes ∧
      e.sameSubject check_94a182d77e32_51.subject = .yes ∧ stageFact check_94a182d77e32_51 e = .yes ∧
      e.occurrence check_94a182d77e32_51.action = .yes :=
  positive_iff check_94a182d77e32_51 e
example : tests check_94a182d77e32_51 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第十五条（节选）　相关房屋所有权发生转让时，应当将增设电梯及运行维修费分担协议告知受让人。
办理场合下的义务记录
-/
def check_42993a6cb260_15 : Rule :=
  ⟨"相关房屋所有权发生转让时", "", "将增设电梯及运行维修费分担协议告知受让人", .during, .duty⟩
theorem rule_42993a6cb260_15 (e : Evidence) :
    review check_42993a6cb260_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_42993a6cb260_15.condition = .yes ∧
      e.sameSubject check_42993a6cb260_15.subject = .yes ∧ stageFact check_42993a6cb260_15 e = .yes ∧
      e.occurrence check_42993a6cb260_15.action = .yes :=
  positive_iff check_42993a6cb260_15 e
example : tests check_42993a6cb260_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第十三条（节选）　不动产登记机构在办理不动产首次登记时，应当将物业管理区域内依法属于业主共有的道路、绿地、其他公共场所、公用设施和物业服务用房等建（构）筑物及其占用范围内的建设用地使用权一并在不动产登记簿上登记为业主共有。
办理场合下的义务记录
-/
def check_6a0924ef5b6d_13 : Rule :=
  ⟨"不动产登记机构在办理不动产首次登记时", "", "将物业管理区域内依法属于业主共有的道路、绿地、其他公共场所、公用设施和物业服务用房等建（构）筑物及其占用范围内的建设用地使用权一并在不动产登记簿上登记为业主共有", .during, .duty⟩
theorem rule_6a0924ef5b6d_13 (e : Evidence) :
    review check_6a0924ef5b6d_13 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_6a0924ef5b6d_13.condition = .yes ∧
      e.sameSubject check_6a0924ef5b6d_13.subject = .yes ∧ stageFact check_6a0924ef5b6d_13 e = .yes ∧
      e.occurrence check_6a0924ef5b6d_13.action = .yes :=
  positive_iff check_6a0924ef5b6d_13 e
example : tests check_6a0924ef5b6d_13 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

end LocalLaw.Supplement
