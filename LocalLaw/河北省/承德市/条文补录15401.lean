import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第九条（节选）　公民应当文明生活，自觉遵守下列规定：（一）注重家庭、家教和家风建设，尊敬长辈，履行赡养义务，关心照料和看望老年人；（二）文明就餐，使用公勺公筷，不酗酒，不食用法律、法规禁止食用的野生动物；（三）操办婚丧喜庆事宜，不铺张浪费，不大操大办；（四）绿色低碳生活，节约使用水、电、油、气等资源，分类投放生活垃圾；（五）携犬出户应当束犬链并主动避让他人，及时清理犬只粪便，不携带导盲犬以外的犬只进入公共场所或乘坐公共交通工具；（六）居民区楼道内，不堆放物料及其他物品，不影响他人生活；（七）妥善处置物品，不从建筑物、构筑物内向城市公共管理空间抛掷物品；（八）规范电动车停放充电，不在建筑物内的共用通道、楼梯间、安全出口处等公共区域停放电动车或者为电动车充电；（九）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_f63ef00251ed_9 : Rule :=
  ⟨"公民应当文明生活，自觉遵守下列规定：", .duty, ["注重家庭、家教和家风建设，尊敬长辈，履行赡养义务，关心照料和看望老年人", "文明就餐，使用公勺公筷，不酗酒，不食用法律、法规禁止食用的野生动物", "操办婚丧喜庆事宜，不铺张浪费，不大操大办", "绿色低碳生活，节约使用水、电、油、气等资源，分类投放生活垃圾", "携犬出户应当束犬链并主动避让他人，及时清理犬只粪便，不携带导盲犬以外的犬只进入公共场所或乘坐公共交通工具", "居民区楼道内，不堆放物料及其他物品，不影响他人生活", "妥善处置物品，不从建筑物、构筑物内向城市公共管理空间抛掷物品", "规范电动车停放充电，不在建筑物内的共用通道、楼梯间、安全出口处等公共区域停放电动车或者为电动车充电", "法律、法规的其他规定"]⟩
theorem rule_f63ef00251ed_9 (e : Evidence) :
    confirmed check_f63ef00251ed_9 e = true ↔ e.sameCase = true ∧ e.common check_f63ef00251ed_9.head = .yes ∧
      (∃ s ∈ check_f63ef00251ed_9.items, matched check_f63ef00251ed_9 e s = true) ∧
      (requiresAll check_f63ef00251ed_9.mode = true → ∀ s ∈ check_f63ef00251ed_9.items, accounted check_f63ef00251ed_9 e s = true) :=
  confirmed_iff check_f63ef00251ed_9 e
set_option maxRecDepth 4096 in
example : tests check_f63ef00251ed_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第三十一条（节选）　下列场所的机动车停放服务收费，实行政府定价管理：（一）机场、码头、车站、公交枢纽站、政府定价管理的旅游景区（点）等规划配套建设具有自然垄断经营性质的停车场；（二）公益医疗机构、公办学校、体育馆、图书馆、博物馆、文化宫、青少年宫、公园等公益机构规划配套建设或内设的停车场；（三）政府财政性资金、城市建设投资公司全额投资建设的停车场；（四）依法划定的城市道路停车泊位。
连续编号分项核对·列举事项的分项归属
-/
def check_7715a93d7ca0_31 : Rule :=
  ⟨"下列场所的机动车停放服务收费，实行政府定价管理：", .candidate, ["机场、码头、车站、公交枢纽站、政府定价管理的旅游景区（点）等规划配套建设具有自然垄断经营性质的停车场", "公益医疗机构、公办学校、体育馆、图书馆、博物馆、文化宫、青少年宫、公园等公益机构规划配套建设或内设的停车场", "政府财政性资金、城市建设投资公司全额投资建设的停车场", "依法划定的城市道路停车泊位"]⟩
theorem rule_7715a93d7ca0_31 (e : Evidence) :
    confirmed check_7715a93d7ca0_31 e = true ↔ e.sameCase = true ∧ e.common check_7715a93d7ca0_31.head = .yes ∧
      (∃ s ∈ check_7715a93d7ca0_31.items, matched check_7715a93d7ca0_31 e s = true) ∧
      (requiresAll check_7715a93d7ca0_31.mode = true → ∀ s ∈ check_7715a93d7ca0_31.items, accounted check_7715a93d7ca0_31 e s = true) :=
  confirmed_iff check_7715a93d7ca0_31 e
set_option maxRecDepth 4096 in
example : tests check_7715a93d7ca0_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第六条（节选）　其职责是：（一）宣传、贯彻、实施有关法律、法规和规章；（二）统一规划、部署、协调和指导本行政区域内的爱国卫生工作；（三）组织实施爱国卫生工作监督检查，考核鉴定和效果评价；（四）动员全社会参加爱国卫生活动，指导创建卫生城市、卫生县城和卫生村镇，指导农村改水改厕，组织开展全民健康教育，消除病媒虫害和控制吸烟等工作；（五）组织开展爱国卫生工作交流和科学研究；（六）承办同级人民政府交办的其他爱国卫生工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_aab4eb1745e5_6 : Rule :=
  ⟨"其职责是：", .role, ["宣传、贯彻、实施有关法律、法规和规章", "统一规划、部署、协调和指导本行政区域内的爱国卫生工作", "组织实施爱国卫生工作监督检查，考核鉴定和效果评价", "动员全社会参加爱国卫生活动，指导创建卫生城市、卫生县城和卫生村镇，指导农村改水改厕，组织开展全民健康教育，消除病媒虫害和控制吸烟等工作", "组织开展爱国卫生工作交流和科学研究", "承办同级人民政府交办的其他爱国卫生工作"]⟩
theorem rule_aab4eb1745e5_6 (e : Evidence) :
    confirmed check_aab4eb1745e5_6 e = true ↔ e.sameCase = true ∧ e.common check_aab4eb1745e5_6.head = .yes ∧
      (∃ s ∈ check_aab4eb1745e5_6.items, matched check_aab4eb1745e5_6 e s = true) ∧
      (requiresAll check_aab4eb1745e5_6.mode = true → ∀ s ∈ check_aab4eb1745e5_6.items, accounted check_aab4eb1745e5_6 e s = true) :=
  confirmed_iff check_aab4eb1745e5_6 e
set_option maxRecDepth 4096 in
example : tests check_aab4eb1745e5_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第十条（节选）　本市公民倡导下列文明健康、绿色环保的生活方式：（一）保持个人卫生和室内卫生，主动学习健康知识，养成健康生活方式；（二）维护公共场所卫生，不随地吐痰、不乱扔垃圾、不在禁止吸烟的场所（区域）吸烟，科学佩戴口罩，定期开展卫生大扫除，绿化美化环境；（三）开展生活垃圾分类，倡导绿色低碳出行，减少使用一次性餐具，聚餐使用公勺公筷；（四）人与自然和谐共生，不食用、不购买国家和省重点保护野生动物及其制品，保护生态环境。
连续编号分项核对·列举事项的分项归属
-/
def check_aab4eb1745e5_10 : Rule :=
  ⟨"本市公民倡导下列文明健康、绿色环保的生活方式：", .candidate, ["保持个人卫生和室内卫生，主动学习健康知识，养成健康生活方式", "维护公共场所卫生，不随地吐痰、不乱扔垃圾、不在禁止吸烟的场所（区域）吸烟，科学佩戴口罩，定期开展卫生大扫除，绿化美化环境", "开展生活垃圾分类，倡导绿色低碳出行，减少使用一次性餐具，聚餐使用公勺公筷", "人与自然和谐共生，不食用、不购买国家和省重点保护野生动物及其制品，保护生态环境"]⟩
theorem rule_aab4eb1745e5_10 (e : Evidence) :
    confirmed check_aab4eb1745e5_10 e = true ↔ e.sameCase = true ∧ e.common check_aab4eb1745e5_10.head = .yes ∧
      (∃ s ∈ check_aab4eb1745e5_10.items, matched check_aab4eb1745e5_10 e s = true) ∧
      (requiresAll check_aab4eb1745e5_10.mode = true → ∀ s ∈ check_aab4eb1745e5_10.items, accounted check_aab4eb1745e5_10 e s = true) :=
  confirmed_iff check_aab4eb1745e5_10 e
set_option maxRecDepth 4096 in
example : tests check_aab4eb1745e5_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
