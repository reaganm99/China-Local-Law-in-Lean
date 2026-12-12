import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第五条（节选）　度假区内的组织和个人，应当遵守法律、法规和本条例，不得损害国家和社会公共利益。
同案履行及禁止核对
-/
def check_12f93dcd5b03_5 : Rule :=
  ⟨"度假区内的组织和个人，应当", "遵守法律、法规和本条例", "不得", "损害国家和社会公共利益", .mustNot⟩
theorem rule_12f93dcd5b03_5 (e : Evidence) :
    review check_12f93dcd5b03_5 e = .met ↔ complete check_12f93dcd5b03_5 e :=
  met_iff check_12f93dcd5b03_5 e
example : tests check_12f93dcd5b03_5 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第四条（节选）　保税区内的单位和个人必须遵守法律、法规和本条例，不得损害国家和社会公共利益。
同案履行及禁止核对
-/
def check_c92b2b524862_4 : Rule :=
  ⟨"保税区内的单位和个人必须", "遵守法律、法规和本条例", "不得", "损害国家和社会公共利益", .mustNot⟩
theorem rule_c92b2b524862_4 (e : Evidence) :
    review check_c92b2b524862_4 e = .met ↔ complete check_c92b2b524862_4 e :=
  met_iff check_c92b2b524862_4 e
example : tests check_c92b2b524862_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第十六条（节选）　新区应当培育科技创新服务体系，支持研发设计、信用、法律、保险、知识产权、信息咨询、人才服务、软件和信息技术、资产评估、审计、会计、国际标准认证等服务组织在新区建立机构和开展业务。
并列行动分别核对
-/
def check_434b2668630b_16 : Rule :=
  ⟨"新区应当", "培育科技创新服务体系", "", "支持研发设计、信用、法律、保险、知识产权、信息咨询、人才服务、软件和信息技术、资产评估、审计、会计、国际标准认证等服务组织在新区建立机构和开展业务", .must⟩
theorem rule_434b2668630b_16 (e : Evidence) :
    review check_434b2668630b_16 e = .met ↔ complete check_434b2668630b_16 e :=
  met_iff check_434b2668630b_16 e
example : tests check_434b2668630b_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
