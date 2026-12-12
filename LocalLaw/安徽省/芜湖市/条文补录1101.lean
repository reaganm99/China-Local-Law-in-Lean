import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第十二条（节选）　市、县（市）区人民政府及有关部门应当加强产业链群的整体培育，建立健全产业链链长牵头调度和全链条服务保障机制。
并列两项任务
-/
def check_8ab36ce845a7_12 : Rule := ⟨"市、县（市）区人民政府及有关部门", "加强产业链群的整体培育", "建立健全产业链链长牵头调度和全链条服务保障机制", []⟩
theorem rule_8ab36ce845a7_12 (x : Record) :
    review check_8ab36ce845a7_12 x = .missing ↔ gap check_8ab36ce845a7_12 x :=
  missing_iff check_8ab36ce845a7_12 x
example : tests check_8ab36ce845a7_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第十五条（节选）　市、县（市）区人民政府及有关部门应当完善政策措施、强化创新服务，鼓励和支持市场主体拓展创新空间，持续推进产品、技术、商业模式、管理等创新，充分发挥市场主体在推动科技成果转化中的作用。
并列四项任务
-/
def check_8ab36ce845a7_15 : Rule := ⟨"市、县（市）区人民政府及有关部门", "完善政策措施、强化创新服务", "鼓励和支持市场主体拓展创新空间", ["持续推进产品、技术、商业模式、管理等创新", "充分发挥市场主体在推动科技成果转化中的作用"]⟩
theorem rule_8ab36ce845a7_15 (x : Record) :
    review check_8ab36ce845a7_15 x = .missing ↔ gap check_8ab36ce845a7_15 x :=
  missing_iff check_8ab36ce845a7_15 x
example : tests check_8ab36ce845a7_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第十六条（节选）　市、县（市）区人民政府应当培育和发展数字经济新产业、新业态和新模式，拓展数据开发应用场景，引导数字经济与实体经济融合。
并列三项任务
-/
def check_8ab36ce845a7_16 : Rule := ⟨"市、县（市）区人民政府", "培育和发展数字经济新产业、新业态和新模式", "拓展数据开发应用场景", ["引导数字经济与实体经济融合"]⟩
theorem rule_8ab36ce845a7_16 (x : Record) :
    review check_8ab36ce845a7_16 x = .missing ↔ gap check_8ab36ce845a7_16 x :=
  missing_iff check_8ab36ce845a7_16 x
example : tests check_8ab36ce845a7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第二十二条（节选）　市、县（市）区人民政府应当加强文明城市创建工作，建设宜居、宜业、宜游、宜学、宜养、宜创城市。
并列两项任务
-/
def check_8ab36ce845a7_22 : Rule := ⟨"市、县（市）区人民政府", "加强文明城市创建工作", "建设宜居、宜业、宜游、宜学、宜养、宜创城市", []⟩
theorem rule_8ab36ce845a7_22 (x : Record) :
    review check_8ab36ce845a7_22 x = .missing ↔ gap check_8ab36ce845a7_22 x :=
  missing_iff check_8ab36ce845a7_22 x
example : tests check_8ab36ce845a7_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第二十三条（节选）　市、县（市）区人民政府及有关部门应当加强对工商业老字号的保护工作，保护并合理利用物质文化遗产和具有文化价值的近现代建筑，传承和发展芜湖铁画锻制技艺等非物质文化遗产，提升城市软实力。
并列四项任务
-/
def check_8ab36ce845a7_23 : Rule := ⟨"市、县（市）区人民政府及有关部门", "加强对工商业老字号的保护工作", "保护并合理利用物质文化遗产和具有文化价值的近现代建筑", ["传承和发展芜湖铁画锻制技艺等非物质文化遗产", "提升城市软实力"]⟩
theorem rule_8ab36ce845a7_23 (x : Record) :
    review check_8ab36ce845a7_23 x = .missing ↔ gap check_8ab36ce845a7_23 x :=
  missing_iff check_8ab36ce845a7_23 x
example : tests check_8ab36ce845a7_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第八条（节选）　公安、农业农村、城市管理等部门应当公布举报、投诉电话，及时处理涉及养犬问题的举报、投诉，并告知处理结果。
并列三项任务
-/
def check_4442d830991b_8 : Rule := ⟨"公安、农业农村、城市管理等部门", "公布举报、投诉电话", "及时处理涉及养犬问题的举报、投诉", ["并告知处理结果"]⟩
theorem rule_4442d830991b_8 (x : Record) :
    review check_4442d830991b_8 x = .missing ↔ gap check_4442d830991b_8 x :=
  missing_iff check_4442d830991b_8 x
example : tests check_4442d830991b_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第二十二条（节选）　市、县（区）人民政府民政部门应当加强对居家养老服务机构的监督管理，建立居家养老服务机构诚信档案。
并列两项任务
-/
def check_1904fff16654_22 : Rule := ⟨"市、县（区）人民政府民政部门", "加强对居家养老服务机构的监督管理", "建立居家养老服务机构诚信档案", []⟩
theorem rule_1904fff16654_22 (x : Record) :
    review check_1904fff16654_22 x = .missing ↔ gap check_1904fff16654_22 x :=
  missing_iff check_1904fff16654_22 x
example : tests check_1904fff16654_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第五条（节选）　市、县（市）区人民政府应当加强建筑垃圾污染环境的防治，建立建筑垃圾分类处理制度，并加强建筑垃圾管理方面的社会信用体系建设。
并列三项任务
-/
def check_307eb7b3cb39_5 : Rule := ⟨"市、县（市）区人民政府", "加强建筑垃圾污染环境的防治", "建立建筑垃圾分类处理制度", ["并加强建筑垃圾管理方面的社会信用体系建设"]⟩
theorem rule_307eb7b3cb39_5 (x : Record) :
    review check_307eb7b3cb39_5 x = .missing ↔ gap check_307eb7b3cb39_5 x :=
  missing_iff check_307eb7b3cb39_5 x
example : tests check_307eb7b3cb39_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第七条（节选）　建筑企业及相关行业协会应当加强对从业人员的教育和培训，提高其资源节约和回收利用意识。
并列两项任务
-/
def check_307eb7b3cb39_7 : Rule := ⟨"建筑企业及相关行业协会", "加强对从业人员的教育和培训", "提高其资源节约和回收利用意识", []⟩
theorem rule_307eb7b3cb39_7 (x : Record) :
    review check_307eb7b3cb39_7 x = .missing ↔ gap check_307eb7b3cb39_7 x :=
  missing_iff check_307eb7b3cb39_7 x
example : tests check_307eb7b3cb39_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对房屋使用安全管理工作的领导，协调处理房屋使用安全管理中的重大问题，组织实施房屋使用安全应急处置，保障房屋使用安全管理工作经费。
并列四项任务
-/
def check_c2db54eb4bf2_4 : Rule := ⟨"市、县（市）区人民政府", "加强对房屋使用安全管理工作的领导", "协调处理房屋使用安全管理中的重大问题", ["组织实施房屋使用安全应急处置", "保障房屋使用安全管理工作经费"]⟩
theorem rule_c2db54eb4bf2_4 (x : Record) :
    review check_c2db54eb4bf2_4 x = .missing ↔ gap check_c2db54eb4bf2_4 x :=
  missing_iff check_c2db54eb4bf2_4 x
example : tests check_c2db54eb4bf2_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第十五条（节选）　市、县（市）区人民政府应当建立不文明行为综合治理机制，组织开展不文明行为治理工作。
并列两项任务
-/
def check_aa450d498e0e_15 : Rule := ⟨"市、县（市）区人民政府", "建立不文明行为综合治理机制", "组织开展不文明行为治理工作", []⟩
theorem rule_aa450d498e0e_15 (x : Record) :
    review check_aa450d498e0e_15 x = .missing ↔ gap check_aa450d498e0e_15 x :=
  missing_iff check_aa450d498e0e_15 x
example : tests check_aa450d498e0e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第二十条（节选）　市、县（市）区人民政府应当加强河道管理执法机构和队伍建设，完善工作保障。
并列两项任务
-/
def check_f9994dfa1545_20 : Rule := ⟨"市、县（市）区人民政府", "加强河道管理执法机构和队伍建设", "完善工作保障", []⟩
theorem rule_f9994dfa1545_20 (x : Record) :
    review check_f9994dfa1545_20 x = .missing ↔ gap check_f9994dfa1545_20 x :=
  missing_iff check_f9994dfa1545_20 x
example : tests check_f9994dfa1545_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第六条（节选）　市、县（市）区人民政府应当鼓励、支持海绵城市科学技术研究，加强人才队伍建设，推广应用先进适用的技术、工艺、设备和材料。
并列三项任务
-/
def check_20a3838f59d5_6 : Rule := ⟨"市、县（市）区人民政府", "鼓励、支持海绵城市科学技术研究", "加强人才队伍建设", ["推广应用先进适用的技术、工艺、设备和材料"]⟩
theorem rule_20a3838f59d5_6 (x : Record) :
    review check_20a3838f59d5_6 x = .missing ↔ gap check_20a3838f59d5_6 x :=
  missing_iff check_20a3838f59d5_6 x
example : tests check_20a3838f59d5_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文节选
第十七条（节选）　市、县（市）区人民政府有关部门应当加强饮用水质量监督以及饮用水卫生设施的建设、维护和管理，推进城乡供水一体化，保障饮用水安全。
并列三项任务
-/
def check_01d12d6e9bbe_17 : Rule := ⟨"市、县（市）区人民政府有关部门", "加强饮用水质量监督以及饮用水卫生设施的建设、维护和管理", "推进城乡供水一体化", ["保障饮用水安全"]⟩
theorem rule_01d12d6e9bbe_17 (x : Record) :
    review check_01d12d6e9bbe_17 x = .missing ↔ gap check_01d12d6e9bbe_17 x :=
  missing_iff check_01d12d6e9bbe_17 x
example : tests check_01d12d6e9bbe_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第七条（节选）　市、县（市）区、镇人民政府应当加强农村生活垃圾污染环境的防治，保护和改善农村人居环境。
并列两项任务
-/
def check_2488ea1ba969_7 : Rule := ⟨"市、县（市）区、镇人民政府", "加强农村生活垃圾污染环境的防治", "保护和改善农村人居环境", []⟩
theorem rule_2488ea1ba969_7 (x : Record) :
    review check_2488ea1ba969_7 x = .missing ↔ gap check_2488ea1ba969_7 x :=
  missing_iff check_2488ea1ba969_7 x
example : tests check_2488ea1ba969_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第六条（节选）　特种设备（电梯）行业协会应当加强行业自律，配合有关部门做好电梯安全管理工作。
并列两项任务
-/
def check_6ff06faa899d_6 : Rule := ⟨"特种设备（电梯）行业协会", "加强行业自律", "配合有关部门做好电梯安全管理工作", []⟩
theorem rule_6ff06faa899d_6 (x : Record) :
    review check_6ff06faa899d_6 x = .missing ↔ gap check_6ff06faa899d_6 x :=
  missing_iff check_6ff06faa899d_6 x
example : tests check_6ff06faa899d_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第七条（节选）　市、县（区）人民政府及有关部门、新闻媒体和中小学校应当加强电梯安全宣传、教育，普及电梯安全知识。
并列两项任务
-/
def check_6ff06faa899d_7 : Rule := ⟨"市、县（区）人民政府及有关部门、新闻媒体和中小学校", "加强电梯安全宣传、教育", "普及电梯安全知识", []⟩
theorem rule_6ff06faa899d_7 (x : Record) :
    review check_6ff06faa899d_7 x = .missing ↔ gap check_6ff06faa899d_7 x :=
  missing_iff check_6ff06faa899d_7 x
example : tests check_6ff06faa899d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
