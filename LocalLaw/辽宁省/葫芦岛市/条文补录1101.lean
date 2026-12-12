import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第二十九条（节选）　市、县（市）区精神文明建设工作机构应当建立健全文明创建机制，组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等创建活动。
并列两项任务
-/
def check_23b6aaa64ac6_29 : Rule := ⟨"市、县（市）区精神文明建设工作机构", "建立健全文明创建机制", "组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等创建活动", []⟩
theorem rule_23b6aaa64ac6_29 (x : Record) :
    review check_23b6aaa64ac6_29 x = .missing ↔ gap check_23b6aaa64ac6_29 x :=
  missing_iff check_23b6aaa64ac6_29 x
example : tests check_23b6aaa64ac6_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第三十条（节选）　市、县（市）区人民政府应当加大对文明行为促进工作的投入，建设完善公共交通、垃圾污水处理、公共厕所、停车泊位、无障碍设施等基础设施。
并列两项任务
-/
def check_23b6aaa64ac6_30 : Rule := ⟨"市、县（市）区人民政府", "加大对文明行为促进工作的投入", "建设完善公共交通、垃圾污水处理、公共厕所、停车泊位、无障碍设施等基础设施", []⟩
theorem rule_23b6aaa64ac6_30 (x : Record) :
    review check_23b6aaa64ac6_30 x = .missing ↔ gap check_23b6aaa64ac6_30 x :=
  missing_iff check_23b6aaa64ac6_30 x
example : tests check_23b6aaa64ac6_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第二十五条（节选）　市、县（市）区人民政府应当建立海绵城市建设管理工作考核和绩效评价机制，定期组织检查和评价。
并列两项任务
-/
def check_a7647e004743_25 : Rule := ⟨"市、县（市）区人民政府", "建立海绵城市建设管理工作考核和绩效评价机制", "定期组织检查和评价", []⟩
theorem rule_a7647e004743_25 (x : Record) :
    review check_a7647e004743_25 x = .missing ↔ gap check_a7647e004743_25 x :=
  missing_iff check_a7647e004743_25 x
example : tests check_a7647e004743_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第二十六条（节选）　市、县（市）区人民政府应当加强海绵城市建设相关专业人才队伍建设，鼓励、支持海绵城市建设的科技研究和创新，推广先进技术、工艺、设备和材料，发展海绵城市建设相关产业。
并列四项任务
-/
def check_a7647e004743_26 : Rule := ⟨"市、县（市）区人民政府", "加强海绵城市建设相关专业人才队伍建设", "鼓励、支持海绵城市建设的科技研究和创新", ["推广先进技术、工艺、设备和材料", "发展海绵城市建设相关产业"]⟩
theorem rule_a7647e004743_26 (x : Record) :
    review check_a7647e004743_26 x = .missing ↔ gap check_a7647e004743_26 x :=
  missing_iff check_a7647e004743_26 x
example : tests check_a7647e004743_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第三条（节选）　市、县（市）区人民政府应当加强对渔港和海洋渔业船舶管理工作的领导，建立协同共治机制，推进渔港综合管理改革，保障管理工作所需经费，督促行政管理部门依法履行职责。
并列五项任务
-/
def check_2a5e490a7b2b_3 : Rule := ⟨"市、县（市）区人民政府", "加强对渔港和海洋渔业船舶管理工作的领导", "建立协同共治机制", ["推进渔港综合管理改革", "保障管理工作所需经费", "督促行政管理部门依法履行职责"]⟩
theorem rule_2a5e490a7b2b_3 (x : Record) :
    review check_2a5e490a7b2b_3 x = .missing ↔ gap check_2a5e490a7b2b_3 x :=
  missing_iff check_2a5e490a7b2b_3 x
example : tests check_2a5e490a7b2b_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第三十二条（节选）　市、县（市）区人民政府应当优化道路资源配置，提升道路通行能力，制定并实施电动自行车等非机动车通行道路、停放场所、充电设施等基础设施规划。
并列三项任务
-/
def check_0e10219e9434_32 : Rule := ⟨"市、县（市）区人民政府", "优化道路资源配置", "提升道路通行能力", ["制定并实施电动自行车等非机动车通行道路、停放场所、充电设施等基础设施规划"]⟩
theorem rule_0e10219e9434_32 (x : Record) :
    review check_0e10219e9434_32 x = .missing ↔ gap check_0e10219e9434_32 x :=
  missing_iff check_0e10219e9434_32 x
example : tests check_0e10219e9434_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第三十三条（节选）　道路管理部门应当加强非机动车道养护管理，保障非机动车道通行条件。
并列两项任务
-/
def check_0e10219e9434_33 : Rule := ⟨"道路管理部门", "加强非机动车道养护管理", "保障非机动车道通行条件", []⟩
theorem rule_0e10219e9434_33 (x : Record) :
    review check_0e10219e9434_33 x = .missing ↔ gap check_0e10219e9434_33 x :=
  missing_iff check_0e10219e9434_33 x
example : tests check_0e10219e9434_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第八条（节选）　市、县（市）区人民政府应当建立畜禽养殖污染防治联席会议制度，统筹协调畜禽养殖污染防治重大问题，研究部署联合执法、应急预警、善后处理等工作。
并列三项任务
-/
def check_52fbd9d273eb_8 : Rule := ⟨"市、县（市）区人民政府", "建立畜禽养殖污染防治联席会议制度", "统筹协调畜禽养殖污染防治重大问题", ["研究部署联合执法、应急预警、善后处理等工作"]⟩
theorem rule_52fbd9d273eb_8 (x : Record) :
    review check_52fbd9d273eb_8 x = .missing ↔ gap check_52fbd9d273eb_8 x :=
  missing_iff check_52fbd9d273eb_8 x
example : tests check_52fbd9d273eb_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第二十条（节选）　市、县（市）区人民政府应当制定方案，鼓励、支持利用畜禽养殖废弃物生产有机肥以及建设相关污染防治配套设施。
并列两项任务
-/
def check_52fbd9d273eb_20 : Rule := ⟨"市、县（市）区人民政府", "制定方案", "鼓励、支持利用畜禽养殖废弃物生产有机肥以及建设相关污染防治配套设施", []⟩
theorem rule_52fbd9d273eb_20 (x : Record) :
    review check_52fbd9d273eb_20 x = .missing ↔ gap check_52fbd9d273eb_20 x :=
  missing_iff check_52fbd9d273eb_20 x
example : tests check_52fbd9d273eb_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文节选
第六条（节选）　市、县（市）区、乡（镇）人民政府及有关部门应当组织开展饮用水水源保护的宣传教育，普及饮用水水源保护的法律、法规和科学知识，提高公众参与饮用水水源保护的意识和能力。
并列三项任务
-/
def check_b237cb2ebe48_6 : Rule := ⟨"市、县（市）区、乡（镇）人民政府及有关部门", "组织开展饮用水水源保护的宣传教育", "普及饮用水水源保护的法律、法规和科学知识", ["提高公众参与饮用水水源保护的意识和能力"]⟩
theorem rule_b237cb2ebe48_6 (x : Record) :
    review check_b237cb2ebe48_6 x = .missing ↔ gap check_b237cb2ebe48_6 x :=
  missing_iff check_b237cb2ebe48_6 x
example : tests check_b237cb2ebe48_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
