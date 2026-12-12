import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第九条（节选）　市人民代表大会及其常务委员会应当加强专门委员会和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化。
并列两项任务
-/
def check_6a70113aa015_9 : Rule := ⟨"市人民代表大会及其常务委员会", "加强专门委员会和常务委员会工作机构的立法能力建设", "推进立法人才队伍正规化、专业化、职业化", []⟩
theorem rule_6a70113aa015_9 (x : Record) :
    review check_6a70113aa015_9 x = .missing ↔ gap check_6a70113aa015_9 x :=
  missing_iff check_6a70113aa015_9 x
example : tests check_6a70113aa015_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第四条（节选）　市、区（县）人民政府应当加强大风灾害防御工作的组织协调，建立健全大风灾害应急联动机制和社会响应机制。
并列两项任务
-/
def check_afc1b4cfc2f7_4 : Rule := ⟨"市、区（县）人民政府", "加强大风灾害防御工作的组织协调", "建立健全大风灾害应急联动机制和社会响应机制", []⟩
theorem rule_afc1b4cfc2f7_4 (x : Record) :
    review check_afc1b4cfc2f7_4 x = .missing ↔ gap check_afc1b4cfc2f7_4 x :=
  missing_iff check_afc1b4cfc2f7_4 x
example : tests check_afc1b4cfc2f7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吐鲁番市婚丧事宜移风易俗规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf
原文节选
第五条（节选）　工会、共青团、妇联等人民团体应当发挥自身优势，组织开展婚丧事宜移风易俗主题实践活动。
并列两项任务
-/
def check_80b63f73ca76_5 : Rule := ⟨"工会、共青团、妇联等人民团体", "发挥自身优势", "组织开展婚丧事宜移风易俗主题实践活动", []⟩
theorem rule_80b63f73ca76_5 (x : Record) :
    review check_80b63f73ca76_5 x = .missing ↔ gap check_80b63f73ca76_5 x :=
  missing_iff check_80b63f73ca76_5 x
example : tests check_80b63f73ca76_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吐鲁番市婚丧事宜移风易俗规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf
原文节选
第十条（节选）　殡葬服务机构、殡仪服务人员应当宣传绿色、节约、文明殡葬理念，倡导、推广新型环保丧葬用品。
并列两项任务
-/
def check_80b63f73ca76_10 : Rule := ⟨"殡葬服务机构、殡仪服务人员", "宣传绿色、节约、文明殡葬理念", "倡导、推广新型环保丧葬用品", []⟩
theorem rule_80b63f73ca76_10 (x : Record) :
    review check_80b63f73ca76_10 x = .missing ↔ gap check_80b63f73ca76_10 x :=
  missing_iff check_80b63f73ca76_10 x
example : tests check_80b63f73ca76_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文节选
第十六条（节选）　市、区（县）交通运输、电力、通信等部门和单位应当加强百里风区公路沿线基础设施的防护加固，制定专项防护方案，提高基础设施抗灾能力。
并列三项任务
-/
def check_7881e297d18d_16 : Rule := ⟨"市、区（县）交通运输、电力、通信等部门和单位", "加强百里风区公路沿线基础设施的防护加固", "制定专项防护方案", ["提高基础设施抗灾能力"]⟩
theorem rule_7881e297d18d_16 (x : Record) :
    review check_7881e297d18d_16 x = .missing ↔ gap check_7881e297d18d_16 x :=
  missing_iff check_7881e297d18d_16 x
example : tests check_7881e297d18d_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第七条（节选）　市、区（县）人民政府应当加大对葡萄种植业的扶持力度，鼓励葡萄种植者技术创新，实行标准化、规模化生产；
并列三项任务
-/
def check_c22d4a6dd07b_7 : Rule := ⟨"市、区（县）人民政府", "加大对葡萄种植业的扶持力度", "鼓励葡萄种植者技术创新", ["实行标准化、规模化生产"]⟩
theorem rule_c22d4a6dd07b_7 (x : Record) :
    review check_c22d4a6dd07b_7 x = .missing ↔ gap check_c22d4a6dd07b_7 x :=
  missing_iff check_c22d4a6dd07b_7 x
example : tests check_c22d4a6dd07b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第八条（节选）　市、区（县）林业和草原部门应当制定和完善葡萄栽培管理技术规程，明确葡萄种植管理、有害生物防治、采摘等环节的技术要求。
并列两项任务
-/
def check_c22d4a6dd07b_8 : Rule := ⟨"市、区（县）林业和草原部门", "制定和完善葡萄栽培管理技术规程", "明确葡萄种植管理、有害生物防治、采摘等环节的技术要求", []⟩
theorem rule_c22d4a6dd07b_8 (x : Record) :
    review check_c22d4a6dd07b_8 x = .missing ↔ gap check_c22d4a6dd07b_8 x :=
  missing_iff check_c22d4a6dd07b_8 x
example : tests check_c22d4a6dd07b_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第十二条（节选）　市、区（县）农业农村部门应当制定和完善葡萄晾晒制干技术规程，明确葡萄晾晒制干各环节的技术要求。
并列两项任务
-/
def check_c22d4a6dd07b_12 : Rule := ⟨"市、区（县）农业农村部门", "制定和完善葡萄晾晒制干技术规程", "明确葡萄晾晒制干各环节的技术要求", []⟩
theorem rule_c22d4a6dd07b_12 (x : Record) :
    review check_c22d4a6dd07b_12 x = .missing ↔ gap check_c22d4a6dd07b_12 x :=
  missing_iff check_c22d4a6dd07b_12 x
example : tests check_c22d4a6dd07b_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第二十五条（节选）　市、区（县）林业和草原部门应当加强葡萄栽培的技术培训、指导，提升葡萄种植者生产管理技能，推广有害生物绿色防控技术，推进有害生物专业化统防统治工作。
并列四项任务
-/
def check_c22d4a6dd07b_25 : Rule := ⟨"市、区（县）林业和草原部门", "加强葡萄栽培的技术培训、指导", "提升葡萄种植者生产管理技能", ["推广有害生物绿色防控技术", "推进有害生物专业化统防统治工作"]⟩
theorem rule_c22d4a6dd07b_25 (x : Record) :
    review check_c22d4a6dd07b_25 x = .missing ↔ gap check_c22d4a6dd07b_25 x :=
  missing_iff check_c22d4a6dd07b_25 x
example : tests check_c22d4a6dd07b_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
