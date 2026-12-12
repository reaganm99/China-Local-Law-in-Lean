import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第十七条（节选）　市、县（区）人民政府和有关部门应当完善政策措施，强化创新服务，加大科技创新投入，引导企业以及其他社会力量投入创新创业活动。
并列四项任务
-/
def check_8c9207a71c16_17 : Rule := ⟨"市、县（区）人民政府和有关部门", "完善政策措施", "强化创新服务", ["加大科技创新投入", "引导企业以及其他社会力量投入创新创业活动"]⟩
theorem rule_8c9207a71c16_17 (x : Record) :
    review check_8c9207a71c16_17 x = .missing ↔ gap check_8c9207a71c16_17 x :=
  missing_iff check_8c9207a71c16_17 x
example : tests check_8c9207a71c16_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第四条（节选）　市、县（区）人民政府应当加强对黄山传统名茶保护和管理工作的领导，建立健全协调机制，研究解决黄山传统名茶保护和管理中的重大问题。
并列三项任务
-/
def check_804c3d8efeb6_4 : Rule := ⟨"市、县（区）人民政府", "加强对黄山传统名茶保护和管理工作的领导", "建立健全协调机制", ["研究解决黄山传统名茶保护和管理中的重大问题"]⟩
theorem rule_804c3d8efeb6_4 (x : Record) :
    review check_804c3d8efeb6_4 x = .missing ↔ gap check_804c3d8efeb6_4 x :=
  missing_iff check_804c3d8efeb6_4 x
example : tests check_804c3d8efeb6_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第六条（节选）　市、县（区）茶叶（业）协会应当加强行业自律管理，开展团体标准制定、品质评价、技术成果评价、知识产权保护、品牌推介、技能培训与竞赛等工作，引导会员依法诚信生产经营，维护生产经营者和消费者合法权益。
并列四项任务
-/
def check_804c3d8efeb6_6 : Rule := ⟨"市、县（区）茶叶（业）协会", "加强行业自律管理", "开展团体标准制定、品质评价、技术成果评价、知识产权保护、品牌推介、技能培训与竞赛等工作", ["引导会员依法诚信生产经营", "维护生产经营者和消费者合法权益"]⟩
theorem rule_804c3d8efeb6_6 (x : Record) :
    review check_804c3d8efeb6_6 x = .missing ↔ gap check_804c3d8efeb6_6 x :=
  missing_iff check_804c3d8efeb6_6 x
example : tests check_804c3d8efeb6_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第八条（节选）　市、县（区）人民政府和有关部门应当加强茶文化、茶产业、茶科技的宣传和推广，发布有关黄山传统名茶保护和管理的信息。
并列两项任务
-/
def check_804c3d8efeb6_8 : Rule := ⟨"市、县（区）人民政府和有关部门", "加强茶文化、茶产业、茶科技的宣传和推广", "发布有关黄山传统名茶保护和管理的信息", []⟩
theorem rule_804c3d8efeb6_8 (x : Record) :
    review check_804c3d8efeb6_8 x = .missing ↔ gap check_804c3d8efeb6_8 x :=
  missing_iff check_804c3d8efeb6_8 x
example : tests check_804c3d8efeb6_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第十五条（节选）　市、县（区）人民政府应当支持低产低效茶园改造，推广林、茶、草并存的生态立体种植模式。
并列两项任务
-/
def check_804c3d8efeb6_15 : Rule := ⟨"市、县（区）人民政府", "支持低产低效茶园改造", "推广林、茶、草并存的生态立体种植模式", []⟩
theorem rule_804c3d8efeb6_15 (x : Record) :
    review check_804c3d8efeb6_15 x = .missing ↔ gap check_804c3d8efeb6_15 x :=
  missing_iff check_804c3d8efeb6_15 x
example : tests check_804c3d8efeb6_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文节选
第十四条（节选）　市、县（区）人民政府农业行政主管部门应当加强对农药使用的管理和指导，建立健全农药安全使用的培训指导制度。
并列两项任务
-/
def check_d8cbff785e51_14 : Rule := ⟨"市、县（区）人民政府农业行政主管部门", "加强对农药使用的管理和指导", "建立健全农药安全使用的培训指导制度", []⟩
theorem rule_d8cbff785e51_14 (x : Record) :
    review check_d8cbff785e51_14 x = .missing ↔ gap check_d8cbff785e51_14 x :=
  missing_iff check_d8cbff785e51_14 x
example : tests check_d8cbff785e51_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第四条（节选）　市、县（区）人民政府应当加强组织领导，建立长效机制，统筹协调制止餐饮浪费工作，并保障经费。
并列四项任务
-/
def check_68630ddc37b0_4 : Rule := ⟨"市、县（区）人民政府", "加强组织领导", "建立长效机制", ["统筹协调制止餐饮浪费工作", "并保障经费"]⟩
theorem rule_68630ddc37b0_4 (x : Record) :
    review check_68630ddc37b0_4 x = .missing ↔ gap check_68630ddc37b0_4 x :=
  missing_iff check_68630ddc37b0_4 x
example : tests check_68630ddc37b0_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第十九条（节选）　市、县（区）文化和旅游主管部门应当加强对旅游景区、星级饭店、民宿、旅行社经营管理人员和导游人员的教育培训，加强对游客的引导和提醒，促进相关企业切实履行节俭用餐的社会责任。
并列三项任务
-/
def check_68630ddc37b0_19 : Rule := ⟨"市、县（区）文化和旅游主管部门", "加强对旅游景区、星级饭店、民宿、旅行社经营管理人员和导游人员的教育培训", "加强对游客的引导和提醒", ["促进相关企业切实履行节俭用餐的社会责任"]⟩
theorem rule_68630ddc37b0_19 (x : Record) :
    review check_68630ddc37b0_19 x = .missing ↔ gap check_68630ddc37b0_19 x :=
  missing_iff check_68630ddc37b0_19 x
example : tests check_68630ddc37b0_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第十六条（节选）　市、区人民政府应当改善屯溪老街保护范围内电力设施，推进安全用电。
并列两项任务
-/
def check_0a4f9a15755d_16 : Rule := ⟨"市、区人民政府", "改善屯溪老街保护范围内电力设施", "推进安全用电", []⟩
theorem rule_0a4f9a15755d_16 (x : Record) :
    review check_0a4f9a15755d_16 x = .missing ↔ gap check_0a4f9a15755d_16 x :=
  missing_iff check_0a4f9a15755d_16 x
example : tests check_0a4f9a15755d_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第十五条（节选）　古建筑保护责任人应当加强日常消防安全管理，履行消防安全职责，配备必要的消防安全设施设备，完善消防安全技术措施。
并列四项任务
-/
def check_3fbcb742542d_15 : Rule := ⟨"古建筑保护责任人", "加强日常消防安全管理", "履行消防安全职责", ["配备必要的消防安全设施设备", "完善消防安全技术措施"]⟩
theorem rule_3fbcb742542d_15 (x : Record) :
    review check_3fbcb742542d_15 x = .missing ↔ gap check_3fbcb742542d_15 x :=
  missing_iff check_3fbcb742542d_15 x
example : tests check_3fbcb742542d_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第十五条（节选）　公民、法人和其他组织应当妥善保管其合法收藏的徽州文书档案，接受档案主管部门的指导。
并列两项任务
-/
def check_29a86f92f04e_15 : Rule := ⟨"公民、法人和其他组织", "妥善保管其合法收藏的徽州文书档案", "接受档案主管部门的指导", []⟩
theorem rule_29a86f92f04e_15 (x : Record) :
    review check_29a86f92f04e_15 x = .missing ↔ gap check_29a86f92f04e_15 x :=
  missing_iff check_29a86f92f04e_15 x
example : tests check_29a86f92f04e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第十六条（节选）　市、县（区）档案主管部门、文化和旅游部门应当组织开展徽州文书档案保护工作的监督检查，依法查处违法行为。
并列两项任务
-/
def check_29a86f92f04e_16 : Rule := ⟨"市、县（区）档案主管部门、文化和旅游部门", "组织开展徽州文书档案保护工作的监督检查", "依法查处违法行为", []⟩
theorem rule_29a86f92f04e_16 (x : Record) :
    review check_29a86f92f04e_16 x = .missing ↔ gap check_29a86f92f04e_16 x :=
  missing_iff check_29a86f92f04e_16 x
example : tests check_29a86f92f04e_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第二十四条（节选）　市、县（区）国家综合档案馆以及其他馆藏机构应当加强徽州文书档案研究，开展展陈活动，传承和弘扬优秀徽州文化。
并列三项任务
-/
def check_29a86f92f04e_24 : Rule := ⟨"市、县（区）国家综合档案馆以及其他馆藏机构", "加强徽州文书档案研究", "开展展陈活动", ["传承和弘扬优秀徽州文化"]⟩
theorem rule_29a86f92f04e_24 (x : Record) :
    review check_29a86f92f04e_24 x = .missing ↔ gap check_29a86f92f04e_24 x :=
  missing_iff check_29a86f92f04e_24 x
example : tests check_29a86f92f04e_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第二十五条（节选）　市、县（区）文化和旅游部门应当加强与徽州文书档案馆藏机构的合作，推动文化旅游融合发展，扩大徽州文书档案的文化影响力。
并列三项任务
-/
def check_29a86f92f04e_25 : Rule := ⟨"市、县（区）文化和旅游部门", "加强与徽州文书档案馆藏机构的合作", "推动文化旅游融合发展", ["扩大徽州文书档案的文化影响力"]⟩
theorem rule_29a86f92f04e_25 (x : Record) :
    review check_29a86f92f04e_25 x = .missing ↔ gap check_29a86f92f04e_25 x :=
  missing_iff check_29a86f92f04e_25 x
example : tests check_29a86f92f04e_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第九条（节选）　市、县（区）人民政府应当加强传统村落基础设施和民宿配套公共服务设施建设，鼓励各类资本创新投资建设模式。
并列两项任务
-/
def check_2b9aee0fd7bf_9 : Rule := ⟨"市、县（区）人民政府", "加强传统村落基础设施和民宿配套公共服务设施建设", "鼓励各类资本创新投资建设模式", []⟩
theorem rule_2b9aee0fd7bf_9 (x : Record) :
    review check_2b9aee0fd7bf_9 x = .missing ↔ gap check_2b9aee0fd7bf_9 x :=
  missing_iff check_2b9aee0fd7bf_9 x
example : tests check_2b9aee0fd7bf_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第十三条（节选）　市、县（区）人民政府应当制定民宿专业人才引进和培养政策，扶持含旅游人才培养专业的高等学校、中等职业学校与民宿经营者合作设立民宿人才培训、创业基地，加强民宿从业人员教育培训，提高民宿从业人员综合素质。
并列四项任务
-/
def check_2b9aee0fd7bf_13 : Rule := ⟨"市、县（区）人民政府", "制定民宿专业人才引进和培养政策", "扶持含旅游人才培养专业的高等学校、中等职业学校与民宿经营者合作设立民宿人才培训、创业基地", ["加强民宿从业人员教育培训", "提高民宿从业人员综合素质"]⟩
theorem rule_2b9aee0fd7bf_13 (x : Record) :
    review check_2b9aee0fd7bf_13 x = .missing ↔ gap check_2b9aee0fd7bf_13 x :=
  missing_iff check_2b9aee0fd7bf_13 x
example : tests check_2b9aee0fd7bf_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
