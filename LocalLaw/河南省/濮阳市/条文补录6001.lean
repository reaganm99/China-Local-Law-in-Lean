import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第二十七条（节选）　住宅区的物业服务企业或者其他管理人应当完善物业管理区域内停车管理制度，维护车辆停放秩序。
并列行动分别核对
-/
def check_7ae6a03363fe_27 : Rule :=
  ⟨"住宅区的物业服务企业或者其他管理人应当", "完善物业管理区域内停车管理制度", "", "维护车辆停放秩序", .must⟩
theorem rule_7ae6a03363fe_27 (e : Evidence) :
    review check_7ae6a03363fe_27 e = .met ↔ complete check_7ae6a03363fe_27 e :=
  met_iff check_7ae6a03363fe_27 e
example : tests check_7ae6a03363fe_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第二十条（节选）　公共资源交易项目单位和竞得人，应当依法按照交易文件的要求及时签订合同，不得另行签订背离合同实质性内容的其他协议。
同案履行及禁止核对
-/
def check_93f837e9c1b0_20 : Rule :=
  ⟨"公共资源交易项目单位和竞得人，应当", "依法按照交易文件的要求及时签订合同", "不得", "另行签订背离合同实质性内容的其他协议", .mustNot⟩
theorem rule_93f837e9c1b0_20 (e : Evidence) :
    review check_93f837e9c1b0_20 e = .met ↔ complete check_93f837e9c1b0_20 e :=
  met_iff check_93f837e9c1b0_20 e
example : tests check_93f837e9c1b0_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第三十一条（节选）　建设单位在招标文件中应当要求投标人制定施工现场扬尘污染防治措施，并列入评审内容。
同案两步履行核对
-/
def check_2a5cc839d0b2_31 : Rule :=
  ⟨"建设单位在招标文件中应当", "要求投标人制定施工现场扬尘污染防治措施", "并", "列入评审内容", .must⟩
theorem rule_2a5cc839d0b2_31 (e : Evidence) :
    review check_2a5cc839d0b2_31 e = .met ↔ complete check_2a5cc839d0b2_31 e :=
  met_iff check_2a5cc839d0b2_31 e
example : tests check_2a5cc839d0b2_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第十一条（节选）　对分期开发的住宅区项目，居家社区养老服务设施应当与首期住宅建设项目同步建成交付使用，不得拆分。
同案履行及禁止核对
-/
def check_5d1db6630303_11 : Rule :=
  ⟨"对分期开发的住宅区项目，居家社区养老服务设施应当", "与首期住宅建设项目同步建成交付使用", "不得", "拆分", .mustNot⟩
theorem rule_5d1db6630303_11 (e : Evidence) :
    review check_5d1db6630303_11 e = .met ↔ complete check_5d1db6630303_11 e :=
  met_iff check_5d1db6630303_11 e
example : tests check_5d1db6630303_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
