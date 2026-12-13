import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第十三条（节选）　市、县（区）人民政府卫生健康部门应当做好下列居家养老服务工作：（一）为老年人免费建立电子健康档案，每年为六十五周岁以上老年人免费提供包括体检在内的健康管理服务；（二）支持有条件的医疗机构为居家老年人开展上门巡诊服务或者设立家庭病床；（三）督促基层医疗卫生机构为居家老年人提供医疗、护理、康复和保健等服务；（四）指导居家养老服务机构内设医疗卫生机构开展服务工作；（五）职责范围内的其他居家养老服务工作。
连续编号分项核对·逐项要求的履行记录
-/
def check_1904fff16654_13 : Rule :=
  ⟨"市、县（区）人民政府卫生健康部门应当做好下列居家养老服务工作：", .duty, ["为老年人免费建立电子健康档案，每年为六十五周岁以上老年人免费提供包括体检在内的健康管理服务", "支持有条件的医疗机构为居家老年人开展上门巡诊服务或者设立家庭病床", "督促基层医疗卫生机构为居家老年人提供医疗、护理、康复和保健等服务", "指导居家养老服务机构内设医疗卫生机构开展服务工作", "职责范围内的其他居家养老服务工作"]⟩
theorem rule_1904fff16654_13 (e : Evidence) :
    confirmed check_1904fff16654_13 e = true ↔ e.sameCase = true ∧ e.common check_1904fff16654_13.head = .yes ∧
      (∃ s ∈ check_1904fff16654_13.items, matched check_1904fff16654_13 e s = true) ∧
      (requiresAll check_1904fff16654_13.mode = true → ∀ s ∈ check_1904fff16654_13.items, accounted check_1904fff16654_13 e s = true) :=
  confirmed_iff check_1904fff16654_13 e
set_option maxRecDepth 4096 in
example : tests check_1904fff16654_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第十条（节选）　鼓励下列文明行为：（一）采取适当的、与自身能力相适应的方式实施见义勇为；（二）十八周岁至五十五周岁的健康公民自愿献血；（三）依法开展扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善活动；（四）在支教助学、卫生健康、生态环境保护、赛会服务、法律服务、文明创建、文明旅游等方面依法开展志愿服务活动；（五）依法开展文明行为宣传活动；（六）其他应当鼓励的文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_aa450d498e0e_10 : Rule :=
  ⟨"鼓励下列文明行为：", .candidate, ["采取适当的、与自身能力相适应的方式实施见义勇为", "十八周岁至五十五周岁的健康公民自愿献血", "依法开展扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善活动", "在支教助学、卫生健康、生态环境保护、赛会服务、法律服务、文明创建、文明旅游等方面依法开展志愿服务活动", "依法开展文明行为宣传活动", "其他应当鼓励的文明行为"]⟩
theorem rule_aa450d498e0e_10 (e : Evidence) :
    confirmed check_aa450d498e0e_10 e = true ↔ e.sameCase = true ∧ e.common check_aa450d498e0e_10.head = .yes ∧
      (∃ s ∈ check_aa450d498e0e_10.items, matched check_aa450d498e0e_10 e s = true) ∧
      (requiresAll check_aa450d498e0e_10.mode = true → ∀ s ∈ check_aa450d498e0e_10.items, accounted check_aa450d498e0e_10 e s = true) :=
  confirmed_iff check_aa450d498e0e_10 e
set_option maxRecDepth 4096 in
example : tests check_aa450d498e0e_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第十四条（节选）　重点治理下列不文明行为：（一）从建筑物中抛掷物品；（二）非法食用野生动物；（三）驾驶机动车不礼让行人、乱停车，驾驶非机动车闯红灯，行人乱穿马路、闯红灯；（四）违规摆摊设点、占道经营、出店经营；（五）随意张贴、喷涂小广告；（六）违规露天烧烤、排放油烟、倾倒污水；（七）圈占公共绿地、毁绿种菜；（八）在小区公共区域私搭乱建、私拉乱接管线、违规焚烧冥纸冥币，在楼道内堆放杂物、给电动自行车充电；（九）在村庄周围随意倾倒、堆放生活垃圾；（十）在营销宣传、文体娱乐、喜事、丧事等活动中产生噪声污染，干扰他人正常工作、学习和生活；（十一）在室内公共场所或者公共交通工具内吸烟；（十二）其他应当重点治理的不文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_aa450d498e0e_14 : Rule :=
  ⟨"重点治理下列不文明行为：", .candidate, ["从建筑物中抛掷物品", "非法食用野生动物", "驾驶机动车不礼让行人、乱停车，驾驶非机动车闯红灯，行人乱穿马路、闯红灯", "违规摆摊设点、占道经营、出店经营", "随意张贴、喷涂小广告", "违规露天烧烤、排放油烟、倾倒污水", "圈占公共绿地、毁绿种菜", "在小区公共区域私搭乱建、私拉乱接管线、违规焚烧冥纸冥币，在楼道内堆放杂物、给电动自行车充电", "在村庄周围随意倾倒、堆放生活垃圾", "在营销宣传、文体娱乐、喜事、丧事等活动中产生噪声污染，干扰他人正常工作、学习和生活", "在室内公共场所或者公共交通工具内吸烟", "其他应当重点治理的不文明行为"]⟩
theorem rule_aa450d498e0e_14 (e : Evidence) :
    confirmed check_aa450d498e0e_14 e = true ↔ e.sameCase = true ∧ e.common check_aa450d498e0e_14.head = .yes ∧
      (∃ s ∈ check_aa450d498e0e_14.items, matched check_aa450d498e0e_14 e s = true) ∧
      (requiresAll check_aa450d498e0e_14.mode = true → ∀ s ∈ check_aa450d498e0e_14.items, accounted check_aa450d498e0e_14 e s = true) :=
  confirmed_iff check_aa450d498e0e_14 e
set_option maxRecDepth 4096 in
example : tests check_aa450d498e0e_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
