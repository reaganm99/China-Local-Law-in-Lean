import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第九条（节选）　市、县（区）人民政府应当建立健全企业研究开发投入激励机制，支持企业加大研究开发投入，提升科技创新能力；
并列三项任务
-/
def check_4d6c492a59f3_9 : Rule := ⟨"市、县（区）人民政府", "建立健全企业研究开发投入激励机制", "支持企业加大研究开发投入", ["提升科技创新能力"]⟩
theorem rule_4d6c492a59f3_9 (x : Record) :
    review check_4d6c492a59f3_9 x = .missing ↔ gap check_4d6c492a59f3_9 x :=
  missing_iff check_4d6c492a59f3_9 x
example : tests check_4d6c492a59f3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第十四条（节选）　市、县（区）人民政府应当支持企业加强跨区域协同创新，建立产学研用协同创新机制，加强与长三角、粤港澳大湾区、长株潭等地区的创新资源对接，深化跨区域科技创新合作，促进创新要素自由流动与共享。
并列五项任务
-/
def check_4d6c492a59f3_14 : Rule := ⟨"市、县（区）人民政府", "支持企业加强跨区域协同创新", "建立产学研用协同创新机制", ["加强与长三角、粤港澳大湾区、长株潭等地区的创新资源对接", "深化跨区域科技创新合作", "促进创新要素自由流动与共享"]⟩
theorem rule_4d6c492a59f3_14 (x : Record) :
    review check_4d6c492a59f3_14 x = .missing ↔ gap check_4d6c492a59f3_14 x :=
  missing_iff check_4d6c492a59f3_14 x
example : tests check_4d6c492a59f3_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第十五条（节选）　市、县（区）人民政府应当组织推进数字技术创新，建立与数字经济发展相适应的技术创新体系，支持企业开展数字化转型和技术改造。
并列三项任务
-/
def check_4d6c492a59f3_15 : Rule := ⟨"市、县（区）人民政府", "组织推进数字技术创新", "建立与数字经济发展相适应的技术创新体系", ["支持企业开展数字化转型和技术改造"]⟩
theorem rule_4d6c492a59f3_15 (x : Record) :
    review check_4d6c492a59f3_15 x = .missing ↔ gap check_4d6c492a59f3_15 x :=
  missing_iff check_4d6c492a59f3_15 x
example : tests check_4d6c492a59f3_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第十九条（节选）　市、县（区）人民政府应当健全科技人才培养、使用、流动、评价、激励、保障机制，重点支持科技创新领军人才、青年科技人才、高层次专业技术人才等人才队伍建设。
并列两项任务
-/
def check_4d6c492a59f3_19 : Rule := ⟨"市、县（区）人民政府", "健全科技人才培养、使用、流动、评价、激励、保障机制", "重点支持科技创新领军人才、青年科技人才、高层次专业技术人才等人才队伍建设", []⟩
theorem rule_4d6c492a59f3_19 (x : Record) :
    review check_4d6c492a59f3_19 x = .missing ↔ gap check_4d6c492a59f3_19 x :=
  missing_iff check_4d6c492a59f3_19 x
example : tests check_4d6c492a59f3_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第二十二条（节选）　市、县（区）人民政府和有关部门应当加强知识产权保护，实施高价值专利培育计划，建立健全知识产权风险预警和快速协同保护机制，完善知识产权纠纷多元化解决机制，依法查处知识产权侵权行为。
并列五项任务
-/
def check_4d6c492a59f3_22 : Rule := ⟨"市、县（区）人民政府和有关部门", "加强知识产权保护", "实施高价值专利培育计划", ["建立健全知识产权风险预警和快速协同保护机制", "完善知识产权纠纷多元化解决机制", "依法查处知识产权侵权行为"]⟩
theorem rule_4d6c492a59f3_22 (x : Record) :
    review check_4d6c492a59f3_22 x = .missing ↔ gap check_4d6c492a59f3_22 x :=
  missing_iff check_4d6c492a59f3_22 x
example : tests check_4d6c492a59f3_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第二十四条（节选）　市人民政府、芦溪县人民政府应当建立饮用水水源突发环境事件应急机制，组织编制应急预案，做好饮用水水源突发环境事件预警和防控工作。
并列三项任务
-/
def check_14375d131758_24 : Rule := ⟨"市人民政府、芦溪县人民政府", "建立饮用水水源突发环境事件应急机制", "组织编制应急预案", ["做好饮用水水源突发环境事件预警和防控工作"]⟩
theorem rule_14375d131758_24 (x : Record) :
    review check_14375d131758_24 x = .missing ↔ gap check_14375d131758_24 x :=
  missing_iff check_14375d131758_24 x
example : tests check_14375d131758_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第六条（节选）　发展改革、应急管理、自然资源、公安、市场监督管理、城市管理、生态环境、交通运输等部门应当依法履行各自职责，做好燃气管理的相关工作。
并列两项任务
-/
def check_481862debaf4_6 : Rule := ⟨"发展改革、应急管理、自然资源、公安、市场监督管理、城市管理、生态环境、交通运输等部门", "依法履行各自职责", "做好燃气管理的相关工作", []⟩
theorem rule_481862debaf4_6 (x : Record) :
    review check_481862debaf4_6 x = .missing ↔ gap check_481862debaf4_6 x :=
  missing_iff check_481862debaf4_6 x
example : tests check_481862debaf4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文节选
第六条（节选）　机关、企业事业单位和其他组织应当建立卫生管理制度，明确专（兼）职爱国卫生工作人员，组织本单位人员参加爱国卫生活动，并接受所在地爱卫会的指导和监督检查。
并列四项任务
-/
def check_76e8e76704ba_6 : Rule := ⟨"机关、企业事业单位和其他组织", "建立卫生管理制度", "明确专（兼）职爱国卫生工作人员", ["组织本单位人员参加爱国卫生活动", "并接受所在地爱卫会的指导和监督检查"]⟩
theorem rule_76e8e76704ba_6 (x : Record) :
    review check_76e8e76704ba_6 x = .missing ↔ gap check_76e8e76704ba_6 x :=
  missing_iff check_76e8e76704ba_6 x
example : tests check_76e8e76704ba_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文节选
第十二条（节选）　市、县（区）人民政府应当推进农贸市场合理布局和标准化建设，推进老旧农贸市场升级改造，维护市场周边环境。
并列三项任务
-/
def check_76e8e76704ba_12 : Rule := ⟨"市、县（区）人民政府", "推进农贸市场合理布局和标准化建设", "推进老旧农贸市场升级改造", ["维护市场周边环境"]⟩
theorem rule_76e8e76704ba_12 (x : Record) :
    review check_76e8e76704ba_12 x = .missing ↔ gap check_76e8e76704ba_12 x :=
  missing_iff check_76e8e76704ba_12 x
example : tests check_76e8e76704ba_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
