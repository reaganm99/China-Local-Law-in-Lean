import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第十四条（节选）　市、县（区）人民政府应当完善就业创业优惠政策，鼓励、支持、引导高等院校毕业生在本市就业创业。
并列两项任务
-/
def check_23826127f011_14 : Rule := ⟨"市、县（区）人民政府", "完善就业创业优惠政策", "鼓励、支持、引导高等院校毕业生在本市就业创业", []⟩
theorem rule_23826127f011_14 (x : Record) :
    review check_23826127f011_14 x = .missing ↔ gap check_23826127f011_14 x :=
  missing_iff check_23826127f011_14 x
example : tests check_23826127f011_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第三十九条（节选）　市、县（区）人民政府应当建立公共法律服务体系，整合公共法律服务资源，优化公共法律热线服务，推动市、县、乡、村四级公共法律服务平台建设，推进公共法律服务全覆盖。
并列五项任务
-/
def check_23826127f011_39 : Rule := ⟨"市、县（区）人民政府", "建立公共法律服务体系", "整合公共法律服务资源", ["优化公共法律热线服务", "推动市、县、乡、村四级公共法律服务平台建设", "推进公共法律服务全覆盖"]⟩
theorem rule_23826127f011_39 (x : Record) :
    review check_23826127f011_39 x = .missing ↔ gap check_23826127f011_39 x :=
  missing_iff check_23826127f011_39 x
example : tests check_23826127f011_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第二十九条（节选）　农业农村、体育主管部门应当加强乡村体育科普工作，开展运动促进健康宣讲活动，倡导科学健康生活方式。
并列三项任务
-/
def check_0bd4a23a317b_29 : Rule := ⟨"农业农村、体育主管部门", "加强乡村体育科普工作", "开展运动促进健康宣讲活动", ["倡导科学健康生活方式"]⟩
theorem rule_0bd4a23a317b_29 (x : Record) :
    review check_0bd4a23a317b_29 x = .missing ↔ gap check_0bd4a23a317b_29 x :=
  missing_iff check_0bd4a23a317b_29 x
example : tests check_0bd4a23a317b_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第四十条（节选）　体育、民政部门应当鼓励和支持体育组织发展，加大对体育组织扶持力度，规范体育组织管理，提升体育组织的公共服务能力。
并列四项任务
-/
def check_0bd4a23a317b_40 : Rule := ⟨"体育、民政部门", "鼓励和支持体育组织发展", "加大对体育组织扶持力度", ["规范体育组织管理", "提升体育组织的公共服务能力"]⟩
theorem rule_0bd4a23a317b_40 (x : Record) :
    review check_0bd4a23a317b_40 x = .missing ↔ gap check_0bd4a23a317b_40 x :=
  missing_iff check_0bd4a23a317b_40 x
example : tests check_0bd4a23a317b_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第三十八条（节选）　市、县人民代表大会常务委员会和乡（镇）人民代表大会应当加强对城乡规划的监督检查，保障城乡规划法律法规、决议决定在本行政区域的有效实施。
并列两项任务
-/
def check_4a91a1a6dd0d_38 : Rule := ⟨"市、县人民代表大会常务委员会和乡（镇）人民代表大会", "加强对城乡规划的监督检查", "保障城乡规划法律法规、决议决定在本行政区域的有效实施", []⟩
theorem rule_4a91a1a6dd0d_38 (x : Record) :
    review check_4a91a1a6dd0d_38 x = .missing ↔ gap check_4a91a1a6dd0d_38 x :=
  missing_iff check_4a91a1a6dd0d_38 x
example : tests check_4a91a1a6dd0d_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第三十九条（节选）　市、县人民政府应当建立规划监督、城市管理联动机制和信息共享机制，加强对城乡规划监督检查工作的统筹协调。
并列两项任务
-/
def check_4a91a1a6dd0d_39 : Rule := ⟨"市、县人民政府", "建立规划监督、城市管理联动机制和信息共享机制", "加强对城乡规划监督检查工作的统筹协调", []⟩
theorem rule_4a91a1a6dd0d_39 (x : Record) :
    review check_4a91a1a6dd0d_39 x = .missing ↔ gap check_4a91a1a6dd0d_39 x :=
  missing_iff check_4a91a1a6dd0d_39 x
example : tests check_4a91a1a6dd0d_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第四十二条（节选）　城镇容貌和环境卫生主管部门应当加强信息化管理，引导城镇容貌和环境卫生行业配装智能作业车辆以及相关设备，推进城镇容貌和环境卫生工作实现全过程管控和信息化追溯。
并列三项任务
-/
def check_3d281de1720f_42 : Rule := ⟨"城镇容貌和环境卫生主管部门", "加强信息化管理", "引导城镇容貌和环境卫生行业配装智能作业车辆以及相关设备", ["推进城镇容貌和环境卫生工作实现全过程管控和信息化追溯"]⟩
theorem rule_3d281de1720f_42 (x : Record) :
    review check_3d281de1720f_42 x = .missing ↔ gap check_3d281de1720f_42 x :=
  missing_iff check_3d281de1720f_42 x
example : tests check_3d281de1720f_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第二十七条（节选）　市、县（区）人民政府和有关部门单位应当加强公共图书馆、公共阅报栏（屏）、体育场馆、健身活动场所等公共文化体育设施建设，建立健全管理服务制度，提供便捷服务，推动全民阅读、全民健身文明习惯的养成。
并列四项任务
-/
def check_e77ecc27275b_27 : Rule := ⟨"市、县（区）人民政府和有关部门单位", "加强公共图书馆、公共阅报栏（屏）、体育场馆、健身活动场所等公共文化体育设施建设", "建立健全管理服务制度", ["提供便捷服务", "推动全民阅读、全民健身文明习惯的养成"]⟩
theorem rule_e77ecc27275b_27 (x : Record) :
    review check_e77ecc27275b_27 x = .missing ↔ gap check_e77ecc27275b_27 x :=
  missing_iff check_e77ecc27275b_27 x
example : tests check_e77ecc27275b_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第四十一条（节选）　市、县（区）人民政府应当加强公共信用信息系统建设，推进信用信息的公开和共享。
并列两项任务
-/
def check_e77ecc27275b_41 : Rule := ⟨"市、县（区）人民政府", "加强公共信用信息系统建设", "推进信用信息的公开和共享", []⟩
theorem rule_e77ecc27275b_41 (x : Record) :
    review check_e77ecc27275b_41 x = .missing ↔ gap check_e77ecc27275b_41 x :=
  missing_iff check_e77ecc27275b_41 x
example : tests check_e77ecc27275b_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第四条（节选）　市、县（区）人民政府应当加强对海上交通安全工作的领导，建立健全海上交通安全管理工作协调机制，组织各相关部门推进信息共享、情况通报、线索移送、案件会商等工作。
并列三项任务
-/
def check_2e3bed6c48d0_4 : Rule := ⟨"市、县（区）人民政府", "加强对海上交通安全工作的领导", "建立健全海上交通安全管理工作协调机制", ["组织各相关部门推进信息共享、情况通报、线索移送、案件会商等工作"]⟩
theorem rule_2e3bed6c48d0_4 (x : Record) :
    review check_2e3bed6c48d0_4 x = .missing ↔ gap check_2e3bed6c48d0_4 x :=
  missing_iff check_2e3bed6c48d0_4 x
example : tests check_2e3bed6c48d0_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门应当加强海上交通安全的宣传教育，提高全社会的海上交通安全意识。
并列两项任务
-/
def check_2e3bed6c48d0_9 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强海上交通安全的宣传教育", "提高全社会的海上交通安全意识", []⟩
theorem rule_2e3bed6c48d0_9 (x : Record) :
    review check_2e3bed6c48d0_9 x = .missing ↔ gap check_2e3bed6c48d0_9 x :=
  missing_iff check_2e3bed6c48d0_9 x
example : tests check_2e3bed6c48d0_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第三十六条（节选）　海洋开发建设单位、施工单位应当编制海上交通安全保障应急预案，配备应急值守人员、船舶和应急物资等，组织应急演练。
并列三项任务
-/
def check_2e3bed6c48d0_36 : Rule := ⟨"海洋开发建设单位、施工单位", "编制海上交通安全保障应急预案", "配备应急值守人员、船舶和应急物资等", ["组织应急演练"]⟩
theorem rule_2e3bed6c48d0_36 (x : Record) :
    review check_2e3bed6c48d0_36 x = .missing ↔ gap check_2e3bed6c48d0_36 x :=
  missing_iff check_2e3bed6c48d0_36 x
example : tests check_2e3bed6c48d0_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第四十六条（节选）　市、县（区）人民政府应当建立健全海上搜救补偿和奖励制度，安排海上搜救应急保障资金和海上搜救补偿、奖励、演习、培训等资金。
并列两项任务
-/
def check_2e3bed6c48d0_46 : Rule := ⟨"市、县（区）人民政府", "建立健全海上搜救补偿和奖励制度", "安排海上搜救应急保障资金和海上搜救补偿、奖励、演习、培训等资金", []⟩
theorem rule_2e3bed6c48d0_46 (x : Record) :
    review check_2e3bed6c48d0_46 x = .missing ↔ gap check_2e3bed6c48d0_46 x :=
  missing_iff check_2e3bed6c48d0_46 x
example : tests check_2e3bed6c48d0_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第七条（节选）　市、沿海县（区）人民政府应当加强海岸带保护的科学研究和先进技术的推广应用工作，提升海岸带保护的能力和水平。
并列两项任务
-/
def check_1613ce2759a8_7 : Rule := ⟨"市、沿海县（区）人民政府", "加强海岸带保护的科学研究和先进技术的推广应用工作", "提升海岸带保护的能力和水平", []⟩
theorem rule_1613ce2759a8_7 (x : Record) :
    review check_1613ce2759a8_7 x = .missing ↔ gap check_1613ce2759a8_7 x :=
  missing_iff check_1613ce2759a8_7 x
example : tests check_1613ce2759a8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第十四条（节选）　市、沿海县（区）人民政府及有关部门应当加强海岸带保护规划实施管理，保障规划落实。
并列两项任务
-/
def check_1613ce2759a8_14 : Rule := ⟨"市、沿海县（区）人民政府及有关部门", "加强海岸带保护规划实施管理", "保障规划落实", []⟩
theorem rule_1613ce2759a8_14 (x : Record) :
    review check_1613ce2759a8_14 x = .missing ↔ gap check_1613ce2759a8_14 x :=
  missing_iff check_1613ce2759a8_14 x
example : tests check_1613ce2759a8_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第九条（节选）　市、县（区）人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制，鼓励单位和个人在生产、生活中减少生活垃圾的产生，促进资源节约和循环利用。
并列三项任务
-/
def check_6c99f1471f73_9 : Rule := ⟨"市、县（区）人民政府", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制", "鼓励单位和个人在生产、生活中减少生活垃圾的产生", ["促进资源节约和循环利用"]⟩
theorem rule_6c99f1471f73_9 (x : Record) :
    review check_6c99f1471f73_9 x = .missing ↔ gap check_6c99f1471f73_9 x :=
  missing_iff check_6c99f1471f73_9 x
example : tests check_6c99f1471f73_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第三十四条（节选）　市、县（区）人民政府应当建立和完善生活垃圾分类监督检查制度，加强对生活垃圾分类投放义务人、管理责任人和收集、运输、处理单位相关活动的监督检查。
并列两项任务
-/
def check_6c99f1471f73_34 : Rule := ⟨"市、县（区）人民政府", "建立和完善生活垃圾分类监督检查制度", "加强对生活垃圾分类投放义务人、管理责任人和收集、运输、处理单位相关活动的监督检查", []⟩
theorem rule_6c99f1471f73_34 (x : Record) :
    review check_6c99f1471f73_34 x = .missing ↔ gap check_6c99f1471f73_34 x :=
  missing_iff check_6c99f1471f73_34 x
example : tests check_6c99f1471f73_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第七条（节选）　市、县（区）人民政府应当建立用水总量和用水强度控制目标体系，实行区域年度用水总量和用水强度控制制度。
并列两项任务
-/
def check_106482520aac_7 : Rule := ⟨"市、县（区）人民政府", "建立用水总量和用水强度控制目标体系", "实行区域年度用水总量和用水强度控制制度", []⟩
theorem rule_106482520aac_7 (x : Record) :
    review check_106482520aac_7 x = .missing ↔ gap check_106482520aac_7 x :=
  missing_iff check_106482520aac_7 x
example : tests check_106482520aac_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第十一条（节选）　市、县（区）人民政府应当完善各类水资源的计量监控设施体系，建立水资源节约集约利用与保护相统一的水资源智慧化管理平台。
并列两项任务
-/
def check_106482520aac_11 : Rule := ⟨"市、县（区）人民政府", "完善各类水资源的计量监控设施体系", "建立水资源节约集约利用与保护相统一的水资源智慧化管理平台", []⟩
theorem rule_106482520aac_11 (x : Record) :
    review check_106482520aac_11 x = .missing ↔ gap check_106482520aac_11 x :=
  missing_iff check_106482520aac_11 x
example : tests check_106482520aac_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第二十一条（节选）　市、县（区）人民政府应当充分发挥河湖拦蓄设施、蓄滞洪工程、水库库容空间作用，提升雨洪水收集和利用能力。
并列两项任务
-/
def check_106482520aac_21 : Rule := ⟨"市、县（区）人民政府", "充分发挥河湖拦蓄设施、蓄滞洪工程、水库库容空间作用", "提升雨洪水收集和利用能力", []⟩
theorem rule_106482520aac_21 (x : Record) :
    review check_106482520aac_21 x = .missing ↔ gap check_106482520aac_21 x :=
  missing_iff check_106482520aac_21 x
example : tests check_106482520aac_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第二十二条（节选）　市、县（区）人民政府应当鼓励节水技术创新研发，加快节水科技成果转化，推进节水示范基地和海水利用示范基地建设。
并列三项任务
-/
def check_106482520aac_22 : Rule := ⟨"市、县（区）人民政府", "鼓励节水技术创新研发", "加快节水科技成果转化", ["推进节水示范基地和海水利用示范基地建设"]⟩
theorem rule_106482520aac_22 (x : Record) :
    review check_106482520aac_22 x = .missing ↔ gap check_106482520aac_22 x :=
  missing_iff check_106482520aac_22 x
example : tests check_106482520aac_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第二十九条（节选）　自然资源和规划、农业农村、海洋发展和渔业等部门应当加强对鸟类迁徙通道、鱼类洄游通道和濒危动植物资源的保护，强化外来入侵物种防控，保护和提高生物多样性。
并列三项任务
-/
def check_5658314f30bb_29 : Rule := ⟨"自然资源和规划、农业农村、海洋发展和渔业等部门", "加强对鸟类迁徙通道、鱼类洄游通道和濒危动植物资源的保护", "强化外来入侵物种防控", ["保护和提高生物多样性"]⟩
theorem rule_5658314f30bb_29 (x : Record) :
    review check_5658314f30bb_29 x = .missing ↔ gap check_5658314f30bb_29 x :=
  missing_iff check_5658314f30bb_29 x
example : tests check_5658314f30bb_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第三十七条（节选）　市、县（区）人民政府应当加大重点风沙区、宜林荒滩荒地、主要河流道路沿线等重要生态区域生态修复力度，组织实施国土绿化工程，提高森林覆盖率。
并列三项任务
-/
def check_5658314f30bb_37 : Rule := ⟨"市、县（区）人民政府", "加大重点风沙区、宜林荒滩荒地、主要河流道路沿线等重要生态区域生态修复力度", "组织实施国土绿化工程", ["提高森林覆盖率"]⟩
theorem rule_5658314f30bb_37 (x : Record) :
    review check_5658314f30bb_37 x = .missing ↔ gap check_5658314f30bb_37 x :=
  missing_iff check_5658314f30bb_37 x
example : tests check_5658314f30bb_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第三十八条（节选）　市、县（区）人民政府应当组织开展公益林的抚育和改造，完善水利设施、改良土壤状况，提高林地质量和森林生态系统服务功能。
并列三项任务
-/
def check_5658314f30bb_38 : Rule := ⟨"市、县（区）人民政府", "组织开展公益林的抚育和改造", "完善水利设施、改良土壤状况", ["提高林地质量和森林生态系统服务功能"]⟩
theorem rule_5658314f30bb_38 (x : Record) :
    review check_5658314f30bb_38 x = .missing ↔ gap check_5658314f30bb_38 x :=
  missing_iff check_5658314f30bb_38 x
example : tests check_5658314f30bb_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第四十一条（节选）　市、县（区）人民政府应当采取自然恢复与人工修复相结合的措施，改善重盐碱地和风沙化严重区域的生态功能。
并列两项任务
-/
def check_5658314f30bb_41 : Rule := ⟨"市、县（区）人民政府", "采取自然恢复与人工修复相结合的措施", "改善重盐碱地和风沙化严重区域的生态功能", []⟩
theorem rule_5658314f30bb_41 (x : Record) :
    review check_5658314f30bb_41 x = .missing ↔ gap check_5658314f30bb_41 x :=
  missing_iff check_5658314f30bb_41 x
example : tests check_5658314f30bb_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第四十八条（节选）　市、县（区）人民政府应当建立生态产品价值实现机制，完善财政、产业、金融、投资、资源环境等多种政策措施，培育形成多元化的生态产品价值实现路径。
并列三项任务
-/
def check_5658314f30bb_48 : Rule := ⟨"市、县（区）人民政府", "建立生态产品价值实现机制", "完善财政、产业、金融、投资、资源环境等多种政策措施", ["培育形成多元化的生态产品价值实现路径"]⟩
theorem rule_5658314f30bb_48 (x : Record) :
    review check_5658314f30bb_48 x = .missing ↔ gap check_5658314f30bb_48 x :=
  missing_iff check_5658314f30bb_48 x
example : tests check_5658314f30bb_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第五十一条（节选）　市、县（区）人民政府及其有关部门应当推进生态领域科技创新，采取产学研联合等方式，支持盐碱地改良、适应性林草新品种研发等生态保护与修复科学技术研究开发和推广应用。
并列三项任务
-/
def check_5658314f30bb_51 : Rule := ⟨"市、县（区）人民政府及其有关部门", "推进生态领域科技创新", "采取产学研联合等方式", ["支持盐碱地改良、适应性林草新品种研发等生态保护与修复科学技术研究开发和推广应用"]⟩
theorem rule_5658314f30bb_51 (x : Record) :
    review check_5658314f30bb_51 x = .missing ↔ gap check_5658314f30bb_51 x :=
  missing_iff check_5658314f30bb_51 x
example : tests check_5658314f30bb_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
