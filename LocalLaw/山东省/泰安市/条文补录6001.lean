import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第三十一条（节选）　非机动车和二轮摩托车应当有序停放在非机动车停放点，不得影响道路通行安全和市容环境秩序。
同案履行及禁止核对
-/
def check_7604100afbcc_31 : Rule :=
  ⟨"非机动车和二轮摩托车应当", "有序停放在非机动车停放点", "不得", "影响道路通行安全和市容环境秩序", .mustNot⟩
theorem rule_7604100afbcc_31 (e : Evidence) :
    review check_7604100afbcc_31 e = .met ↔ complete check_7604100afbcc_31 e :=
  met_iff check_7604100afbcc_31 e
example : tests check_7604100afbcc_31 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第十七条（节选）　大汶口文化遗址建设控制地带内的建设工程，其高度、体量、外观、色调应当符合遗址保护有关规定，不得破坏遗址历史风貌和自然环境。
同案履行及禁止核对
-/
def check_99aad82d84eb_17 : Rule :=
  ⟨"大汶口文化遗址建设控制地带内的建设工程，其高度、体量、外观、色调应当", "符合遗址保护有关规定", "不得", "破坏遗址历史风貌和自然环境", .mustNot⟩
theorem rule_99aad82d84eb_17 (e : Evidence) :
    review check_99aad82d84eb_17 e = .met ↔ complete check_99aad82d84eb_17 e :=
  met_iff check_99aad82d84eb_17 e
example : tests check_99aad82d84eb_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第二十五条（节选）　市、大运河沿线县（区）人民政府及其有关主管部门和新闻媒体应当做好大运河文化遗产保护的宣传展示工作，宣传大运河文化遗产的历史文化价值。
并列行动分别核对
-/
def check_ac8b46ac042b_25 : Rule :=
  ⟨"市、大运河沿线县（区）人民政府及其有关主管部门和新闻媒体应当", "做好大运河文化遗产保护的宣传展示工作", "", "宣传大运河文化遗产的历史文化价值", .must⟩
theorem rule_ac8b46ac042b_25 (e : Evidence) :
    review check_ac8b46ac042b_25 e = .met ↔ complete check_ac8b46ac042b_25 e :=
  met_iff check_ac8b46ac042b_25 e
example : tests check_ac8b46ac042b_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第十五条（节选）　因举办大型文化、旅游、体育、公益活动或者各类展销会、交易会等活动，需利用实物造型、悬挂物、充气装置等载体，或者在城镇建（构）筑物和其他设施上设置临时大型户外广告设施的，举办人应当在活动举办十个工作日前向所在地具有相应审批权限的行政审批服务或城市管理行政主管部门办理户外广告设施临时设置许可证，并按照规定提交相关申报材料。
同案两步履行核对
-/
def check_95b86cd61084_15 : Rule :=
  ⟨"因举办大型文化、旅游、体育、公益活动或者各类展销会、交易会等活动，需利用实物造型、悬挂物、充气装置等载体，或者在城镇建（构）筑物和其他设施上设置临时大型户外广告设施的，举办人应当", "在活动举办十个工作日前向所在地具有相应审批权限的行政审批服务或城市管理行政主管部门办理户外广告设施临时设置许可证", "并", "按照规定提交相关申报材料", .must⟩
theorem rule_95b86cd61084_15 (e : Evidence) :
    review check_95b86cd61084_15 e = .met ↔ complete check_95b86cd61084_15 e :=
  met_iff check_95b86cd61084_15 e
example : tests check_95b86cd61084_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第十八条（节选）　设置非大型户外广告设施和招牌，应当按照专项规划、实施方案、技术规范和有关法律法规进行设置，并接受所在地城市管理行政主管部门的指导和事后监督管理。
同案两步履行核对
-/
def check_95b86cd61084_18 : Rule :=
  ⟨"设置非大型户外广告设施和招牌，应当", "按照专项规划、实施方案、技术规范和有关法律法规进行设置", "并", "接受所在地城市管理行政主管部门的指导和事后监督管理", .must⟩
theorem rule_95b86cd61084_18 (e : Evidence) :
    review check_95b86cd61084_18 e = .met ↔ complete check_95b86cd61084_18 e :=
  met_iff check_95b86cd61084_18 e
example : tests check_95b86cd61084_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
