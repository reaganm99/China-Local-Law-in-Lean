import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第七条（节选）　市、县（区）林草行政主管部门负责本行政区域义务植树的规划、实施、指导和监督等具体工作：（一）组织起草全民义务植树总体规划、工作方案，报本级绿化委员会批准后组织实施；（二）指导和监督检查全民义务植树相关工作；（三）组织社会各界开展种植纪念树、营造纪念林等义务植树活动；（四）组织开展植树科技研究，推广新技术应用；（五）建设互联网＋全民义务植树网络平台，加强义务植树信息化和数据库建设。
列举事项的分项归属
-/
def check_6ff530eceab7_7 : Rule :=
  ⟨"市、县（区）林草行政主管部门负责本行政区域义务植树的规划、实施、指导和监督等具体工作：", .candidate, ["组织起草全民义务植树总体规划、工作方案，报本级绿化委员会批准后组织实施", "指导和监督检查全民义务植树相关工作", "组织社会各界开展种植纪念树、营造纪念林等义务植树活动", "组织开展植树科技研究，推广新技术应用", "建设互联网＋全民义务植树网络平台，加强义务植树信息化和数据库建设"]⟩
theorem rule_6ff530eceab7_7 (e : Evidence) :
    confirmed check_6ff530eceab7_7 e = true ↔ e.sameCase = true ∧ e.common check_6ff530eceab7_7.head = .yes ∧
      (∃ s ∈ check_6ff530eceab7_7.items, matched check_6ff530eceab7_7 e s = true) ∧
      (requiresAll check_6ff530eceab7_7.mode = true → ∀ s ∈ check_6ff530eceab7_7.items, accounted check_6ff530eceab7_7 e s = true) :=
  confirmed_iff check_6ff530eceab7_7 e
set_option maxRecDepth 4096 in
example : tests check_6ff530eceab7_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第二十五条（节选）　村（居）民委员会在移风易俗促进工作中的职责是：（一）宣传社会主义核心价值观和移风易俗的相关法律法规及政策;（二）召集村（居）民会议，制定和完善村规民约、居民公约，对移风易俗促进工作有关事项的具体标准、村风村貌、制度保障及奖惩作出规定；（三）在县（区）人民政府或者其派出机关、乡（镇）人民政府的指导下，成立红白理事会（以下简称理事会）和道德评议会等群众组织；（四）开展婚育新风进万家、敬老月、小手拉大手等主题实践活动,推进村（社区）敬老爱老、婚丧志愿服务和爱心公益活动，提高和改变基层群众对移风易俗的观念认识；（五）发掘、宣传本村（社区）良好家风家教、喜事简办、厚养薄葬等先进典型；（六）评选本村（社区）移风易俗的先进个人、家庭以及最美家庭、星级文明户等；（七）监督检查理事会等群众组织开展工作的情况。
职责清单中适用项目的记录
-/
def check_80f7b6d93112_25 : Rule :=
  ⟨"村（居）民委员会在移风易俗促进工作中的职责是：", .role, ["宣传社会主义核心价值观和移风易俗的相关法律法规及政策", "召集村（居）民会议，制定和完善村规民约、居民公约，对移风易俗促进工作有关事项的具体标准、村风村貌、制度保障及奖惩作出规定", "在县（区）人民政府或者其派出机关、乡（镇）人民政府的指导下，成立红白理事会（以下简称理事会）和道德评议会等群众组织", "开展婚育新风进万家、敬老月、小手拉大手等主题实践活动,推进村（社区）敬老爱老、婚丧志愿服务和爱心公益活动，提高和改变基层群众对移风易俗的观念认识", "发掘、宣传本村（社区）良好家风家教、喜事简办、厚养薄葬等先进典型", "评选本村（社区）移风易俗的先进个人、家庭以及最美家庭、星级文明户等", "监督检查理事会等群众组织开展工作的情况"]⟩
theorem rule_80f7b6d93112_25 (e : Evidence) :
    confirmed check_80f7b6d93112_25 e = true ↔ e.sameCase = true ∧ e.common check_80f7b6d93112_25.head = .yes ∧
      (∃ s ∈ check_80f7b6d93112_25.items, matched check_80f7b6d93112_25 e s = true) ∧
      (requiresAll check_80f7b6d93112_25.mode = true → ∀ s ∈ check_80f7b6d93112_25.items, accounted check_80f7b6d93112_25 e s = true) :=
  confirmed_iff check_80f7b6d93112_25 e
set_option maxRecDepth 4096 in
example : tests check_80f7b6d93112_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
