import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第五条（节选）　县级以上道路运输管理机构的职责：（一）编制出租汽车行业发展规划；（二）制定行业标准和管理制度；（三）培训经营者、从业人员；（四）受理消费者举报、投诉；（五）具体实施出租汽车管理工作的其他职责。
职责清单中适用项目的记录
-/
def check_4f130a964b2d_5 : Rule :=
  ⟨"县级以上道路运输管理机构的职责：", .role, ["编制出租汽车行业发展规划", "制定行业标准和管理制度", "培训经营者、从业人员", "受理消费者举报、投诉", "具体实施出租汽车管理工作的其他职责"]⟩
theorem rule_4f130a964b2d_5 (e : Evidence) :
    confirmed check_4f130a964b2d_5 e = true ↔ e.sameCase = true ∧ e.common check_4f130a964b2d_5.head = .yes ∧
      (∃ s ∈ check_4f130a964b2d_5.items, matched check_4f130a964b2d_5 e s = true) ∧
      (requiresAll check_4f130a964b2d_5.mode = true → ∀ s ∈ check_4f130a964b2d_5.items, accounted check_4f130a964b2d_5 e s = true) :=
  confirmed_iff check_4f130a964b2d_5 e
set_option maxRecDepth 4096 in
example : tests check_4f130a964b2d_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第四十一条（节选）　建设单位办理改变城市绿化规划、城市绿化用地的使用性质或者占用城市绿化用地审批手续，应向市、县（市）园林部门提交下列材料：（一）申请书；（二）自然资源和规划部门批准文件和工程建设项目规划方案；（三）绿地权属人意见；（四）异地补建方案。
逐项要求的履行记录
-/
def check_0e413a032353_41 : Rule :=
  ⟨"建设单位办理改变城市绿化规划、城市绿化用地的使用性质或者占用城市绿化用地审批手续，应向市、县（市）园林部门提交下列材料：", .duty, ["申请书", "自然资源和规划部门批准文件和工程建设项目规划方案", "绿地权属人意见", "异地补建方案"]⟩
theorem rule_0e413a032353_41 (e : Evidence) :
    confirmed check_0e413a032353_41 e = true ↔ e.sameCase = true ∧ e.common check_0e413a032353_41.head = .yes ∧
      (∃ s ∈ check_0e413a032353_41.items, matched check_0e413a032353_41 e s = true) ∧
      (requiresAll check_0e413a032353_41.mode = true → ∀ s ∈ check_0e413a032353_41.items, accounted check_0e413a032353_41 e s = true) :=
  confirmed_iff check_0e413a032353_41 e
set_option maxRecDepth 4096 in
example : tests check_0e413a032353_41 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第十二条（节选）　正定古城保护对象：（一）古城墙、隆兴寺、开元寺、临济寺、广惠寺、天宁寺、府文庙、县文庙、风动碑、崇因寺藏经楼、蕉林书屋、荣国府等各级文物保护单位，以及尚未核定公布为文物保护单位的不可移动文物；（二）隆兴寺历史文化街区、开元寺历史文化街区；（三）南城门及周边历史风貌保护区、燕赵南大街历史风貌保护区、镇州南街历史风貌保护区、府前街历史风貌保护区、西门及王氏双节祠历史风貌保护区；（四）正定古城内恢复建设的阳和楼、府城隍庙等重点建筑；（五）历史建筑、传统民居、古碑石刻、壁画彩绘、古井桥梁、古树名木；（六）历史地名、商业老字号、传统艺术、传统技艺、传统民俗等非物质文化遗产；（七）红色文化遗产及纪念性设施；（八）护城河、常山公园、莲池公园、云居湖公园等已形成景观的生态环境风貌；（九）其他具有保护价值的对象。
列举事项的分项归属
-/
def check_705e708effef_12 : Rule :=
  ⟨"正定古城保护对象：", .candidate, ["古城墙、隆兴寺、开元寺、临济寺、广惠寺、天宁寺、府文庙、县文庙、风动碑、崇因寺藏经楼、蕉林书屋、荣国府等各级文物保护单位，以及尚未核定公布为文物保护单位的不可移动文物", "隆兴寺历史文化街区、开元寺历史文化街区", "南城门及周边历史风貌保护区、燕赵南大街历史风貌保护区、镇州南街历史风貌保护区、府前街历史风貌保护区、西门及王氏双节祠历史风貌保护区", "正定古城内恢复建设的阳和楼、府城隍庙等重点建筑", "历史建筑、传统民居、古碑石刻、壁画彩绘、古井桥梁、古树名木", "历史地名、商业老字号、传统艺术、传统技艺、传统民俗等非物质文化遗产", "红色文化遗产及纪念性设施", "护城河、常山公园、莲池公园、云居湖公园等已形成景观的生态环境风貌", "其他具有保护价值的对象"]⟩
theorem rule_705e708effef_12 (e : Evidence) :
    confirmed check_705e708effef_12 e = true ↔ e.sameCase = true ∧ e.common check_705e708effef_12.head = .yes ∧
      (∃ s ∈ check_705e708effef_12.items, matched check_705e708effef_12 e s = true) ∧
      (requiresAll check_705e708effef_12.mode = true → ∀ s ∈ check_705e708effef_12.items, accounted check_705e708effef_12 e s = true) :=
  confirmed_iff check_705e708effef_12 e
set_option maxRecDepth 4096 in
example : tests check_705e708effef_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
