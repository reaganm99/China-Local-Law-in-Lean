import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第二十八条（节选）　市、县（市、区）人民政府和精神文明建设工作机构应当对国家机关、企事业单位、其他组织依照本条例开展文明行为促进工作的情况进行检查和考核，并纳入年度考核体系和精神文明创建工作考评体系。
同案两步履行核对
-/
def check_eb4b1286092b_28 : Rule :=
  ⟨"市、县（市、区）人民政府和精神文明建设工作机构应当", "对国家机关、企事业单位、其他组织依照本条例开展文明行为促进工作的情况进行检查和考核", "并", "纳入年度考核体系和精神文明创建工作考评体系", .must⟩
theorem rule_eb4b1286092b_28 (e : Evidence) :
    review check_eb4b1286092b_28 e = .met ↔ complete check_eb4b1286092b_28 e :=
  met_iff check_eb4b1286092b_28 e
example : tests check_eb4b1286092b_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第三十三条（节选）　在贾鲁河流域从事旅游、水上运动项目等开发活动，应当符合防洪、通航、生态环境保护和水污染防治等要求，不得损害贾鲁河流域生态环境。
同案履行及禁止核对
-/
def check_d6b620e80e3c_33 : Rule :=
  ⟨"在贾鲁河流域从事旅游、水上运动项目等开发活动，应当", "符合防洪、通航、生态环境保护和水污染防治等要求", "不得", "损害贾鲁河流域生态环境", .mustNot⟩
theorem rule_d6b620e80e3c_33 (e : Evidence) :
    review check_d6b620e80e3c_33 e = .met ↔ complete check_d6b620e80e3c_33 e :=
  met_iff check_d6b620e80e3c_33 e
example : tests check_d6b620e80e3c_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第十九条（节选）　高标准农田项目建设应当实行项目法人制、招标投标制、工程监理制、合同管理制、项目公示制，落实工程质量责任终身制、工程质量管理属地责任。
并列行动分别核对
-/
def check_04415d1bb956_19 : Rule :=
  ⟨"高标准农田项目建设应当", "实行项目法人制、招标投标制、工程监理制、合同管理制、项目公示制", "", "落实工程质量责任终身制、工程质量管理属地责任", .must⟩
theorem rule_04415d1bb956_19 (e : Evidence) :
    review check_04415d1bb956_19 e = .met ↔ complete check_04415d1bb956_19 e :=
  met_iff check_04415d1bb956_19 e
example : tests check_04415d1bb956_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
