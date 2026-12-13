import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第十二条（节选）　维护公共场所秩序，自觉遵守下列文明行为要求：（一）遵守公共礼仪，着装整洁，言行举止得体；（二）在公共场所不大声喧哗，控制手机等电子设备音量和其他声响；（三）乘坐公共交通工具，有序上下，主动为有需要的乘客让座；（四）等候服务依次排队，乘坐电梯先出后进，上下楼梯靠右行走；（五）观看文艺演出、体育比赛，尊重演职员、运动员、教练员、裁判员和其他观众，遵守场馆秩序，爱护场馆设施；（六）开展露天演出、商业促销、广场舞、健步走等活动，应当选择合适时间、地点，控制音量，不干扰他人正常生活；（七）其他维护公共场所秩序的文明行为要求。
连续编号分项核对·列举事项的分项归属
-/
def check_31e7b31fb763_12 : Rule :=
  ⟨"维护公共场所秩序，自觉遵守下列文明行为要求：", .candidate, ["遵守公共礼仪，着装整洁，言行举止得体", "在公共场所不大声喧哗，控制手机等电子设备音量和其他声响", "乘坐公共交通工具，有序上下，主动为有需要的乘客让座", "等候服务依次排队，乘坐电梯先出后进，上下楼梯靠右行走", "观看文艺演出、体育比赛，尊重演职员、运动员、教练员、裁判员和其他观众，遵守场馆秩序，爱护场馆设施", "开展露天演出、商业促销、广场舞、健步走等活动，应当选择合适时间、地点，控制音量，不干扰他人正常生活", "其他维护公共场所秩序的文明行为要求"]⟩
theorem rule_31e7b31fb763_12 (e : Evidence) :
    confirmed check_31e7b31fb763_12 e = true ↔ e.sameCase = true ∧ e.common check_31e7b31fb763_12.head = .yes ∧
      (∃ s ∈ check_31e7b31fb763_12.items, matched check_31e7b31fb763_12 e s = true) ∧
      (requiresAll check_31e7b31fb763_12.mode = true → ∀ s ∈ check_31e7b31fb763_12.items, accounted check_31e7b31fb763_12 e s = true) :=
  confirmed_iff check_31e7b31fb763_12 e
set_option maxRecDepth 4096 in
example : tests check_31e7b31fb763_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第十九条（节选）　维护家庭和谐，自觉遵守下列文明行为要求：（一）注重家风家教，敬老爱幼，互相帮助；（二）夫妻和睦，互相忠实，互相尊重，互相关爱；（三）关心爱护未成年人健康成长，家长以身作则、言传身教，引导青少年养成文明行为习惯；（四）与邻为善，守望相助，互谅互让，构建和谐邻里关系；（五）文明节俭操办喜庆丧祭等事宜，避免攀比和铺张浪费；（六）其他维护家庭和谐的文明行为要求。
连续编号分项核对·列举事项的分项归属
-/
def check_31e7b31fb763_19 : Rule :=
  ⟨"维护家庭和谐，自觉遵守下列文明行为要求：", .candidate, ["注重家风家教，敬老爱幼，互相帮助", "夫妻和睦，互相忠实，互相尊重，互相关爱", "关心爱护未成年人健康成长，家长以身作则、言传身教，引导青少年养成文明行为习惯", "与邻为善，守望相助，互谅互让，构建和谐邻里关系", "文明节俭操办喜庆丧祭等事宜，避免攀比和铺张浪费", "其他维护家庭和谐的文明行为要求"]⟩
theorem rule_31e7b31fb763_19 (e : Evidence) :
    confirmed check_31e7b31fb763_19 e = true ↔ e.sameCase = true ∧ e.common check_31e7b31fb763_19.head = .yes ∧
      (∃ s ∈ check_31e7b31fb763_19.items, matched check_31e7b31fb763_19 e s = true) ∧
      (requiresAll check_31e7b31fb763_19.mode = true → ∀ s ∈ check_31e7b31fb763_19.items, accounted check_31e7b31fb763_19 e s = true) :=
  confirmed_iff check_31e7b31fb763_19 e
set_option maxRecDepth 4096 in
example : tests check_31e7b31fb763_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第二十条（节选）　禁止下列影响公共环境、卫生的不文明行为:（一）随地吐痰、便溺，乱扔果皮、烟蒂、纸屑、塑料包装物等废弃物；（二）违反规定抛撒、焚烧垃圾、衣物和冥纸冥币，违反规定散发、张贴小广告；（三）违反规定露天焚烧秸秆、落叶等产生烟尘污染的物质；（四）违反规定倾倒污水、垃圾、粪便；（五）违反规定在午间、夜间进行产生噪声污染，影响他人正常工作、生活的房屋装修等活动；（六）在城市建筑物、构筑物和设施以及树木上涂写、刻画，或者未经批准悬挂、张贴宣传品；（七）从建筑物中抛掷物品；（八）占用城市道路、街巷经营机动车修理、清洗业务；违反规定在城市道路范围内和公共场地开办集贸市场、摆摊设点、出店经营、堆放物料，搭建建筑物、构筑物或者其他设施；（九）毁林毁绿、损坏绿化设施；（十）非法猎捕、交易、运输、食用野生动物；（十一）违反规定采挖、买卖大别山野生兰花、野生映山红等；（十二）其他影响公共环境、卫生的不文明行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_31e7b31fb763_20 : Rule :=
  ⟨"禁止下列影响公共环境、卫生的不文明行为:", .prohibited, ["随地吐痰、便溺，乱扔果皮、烟蒂、纸屑、塑料包装物等废弃物", "违反规定抛撒、焚烧垃圾、衣物和冥纸冥币，违反规定散发、张贴小广告", "违反规定露天焚烧秸秆、落叶等产生烟尘污染的物质", "违反规定倾倒污水、垃圾、粪便", "违反规定在午间、夜间进行产生噪声污染，影响他人正常工作、生活的房屋装修等活动", "在城市建筑物、构筑物和设施以及树木上涂写、刻画，或者未经批准悬挂、张贴宣传品", "从建筑物中抛掷物品", "占用城市道路、街巷经营机动车修理、清洗业务；违反规定在城市道路范围内和公共场地开办集贸市场、摆摊设点、出店经营、堆放物料，搭建建筑物、构筑物或者其他设施", "毁林毁绿、损坏绿化设施", "非法猎捕、交易、运输、食用野生动物", "违反规定采挖、买卖大别山野生兰花、野生映山红等", "其他影响公共环境、卫生的不文明行为"]⟩
theorem rule_31e7b31fb763_20 (e : Evidence) :
    confirmed check_31e7b31fb763_20 e = true ↔ e.sameCase = true ∧ e.common check_31e7b31fb763_20.head = .yes ∧
      (∃ s ∈ check_31e7b31fb763_20.items, matched check_31e7b31fb763_20 e s = true) ∧
      (requiresAll check_31e7b31fb763_20.mode = true → ∀ s ∈ check_31e7b31fb763_20.items, accounted check_31e7b31fb763_20 e s = true) :=
  confirmed_iff check_31e7b31fb763_20 e
set_option maxRecDepth 4096 in
example : tests check_31e7b31fb763_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
