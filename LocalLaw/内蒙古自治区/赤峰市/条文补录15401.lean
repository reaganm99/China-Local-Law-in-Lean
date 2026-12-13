import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第十四条（节选）　建筑物构筑物拆除施工，除采取本条例第十一条第一项、第二项、第四项、第八项规定的措施外，还应当采取下列扬尘污染防治措施：（一）除可能导致危及施工安全外，拆除施工实行持续加压洒水或者喷淋方式作业；（二）禁止一次性大面积推倒拆除物；人口密集区和临街区域拆除作业，设置防护排架并外挂标准的密目式防尘网；（三）拆除后的建筑垃圾应当当日清运，当日不能清运的，集中堆放并采用密闭式防尘网严密覆盖；（四）法律、法规规定的其他污染防治措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_ae57c8ed8677_14 : Rule :=
  ⟨"建筑物构筑物拆除施工，除采取本条例第十一条第一项、第二项、第四项、第八项规定的措施外，还应当采取下列扬尘污染防治措施：", .duty, ["除可能导致危及施工安全外，拆除施工实行持续加压洒水或者喷淋方式作业", "禁止一次性大面积推倒拆除物；人口密集区和临街区域拆除作业，设置防护排架并外挂标准的密目式防尘网", "拆除后的建筑垃圾应当当日清运，当日不能清运的，集中堆放并采用密闭式防尘网严密覆盖", "法律、法规规定的其他污染防治措施"]⟩
theorem rule_ae57c8ed8677_14 (e : Evidence) :
    confirmed check_ae57c8ed8677_14 e = true ↔ e.sameCase = true ∧ e.common check_ae57c8ed8677_14.head = .yes ∧
      (∃ s ∈ check_ae57c8ed8677_14.items, matched check_ae57c8ed8677_14 e s = true) ∧
      (requiresAll check_ae57c8ed8677_14.mode = true → ∀ s ∈ check_ae57c8ed8677_14.items, accounted check_ae57c8ed8677_14 e s = true) :=
  confirmed_iff check_ae57c8ed8677_14 e
set_option maxRecDepth 4096 in
example : tests check_ae57c8ed8677_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第十六条（节选）　文明旅游，遵守下列行为规范：（一）服从景区景点管理，排队购票，有序观光，维护环境卫生；（二）爱护文物古迹、风景名胜等文化旅游资源，不刻划、涂污、损坏景区景观和旅游设施，不违反规定拍照、录像；（三）不惊吓、伤害动物，合理投喂食物；（四）尊重当地风俗习惯、文化传统和宗教信仰；（五）草原上驾驶车辆应当在公共道路上行驶，保护草原植被；（六）野外宿营、郊游踏青等户外活动，应当自行清理所产生的垃圾；（七）其他旅游的文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_ca1911cce052_16 : Rule :=
  ⟨"文明旅游，遵守下列行为规范：", .candidate, ["服从景区景点管理，排队购票，有序观光，维护环境卫生", "爱护文物古迹、风景名胜等文化旅游资源，不刻划、涂污、损坏景区景观和旅游设施，不违反规定拍照、录像", "不惊吓、伤害动物，合理投喂食物", "尊重当地风俗习惯、文化传统和宗教信仰", "草原上驾驶车辆应当在公共道路上行驶，保护草原植被", "野外宿营、郊游踏青等户外活动，应当自行清理所产生的垃圾", "其他旅游的文明行为规范"]⟩
theorem rule_ca1911cce052_16 (e : Evidence) :
    confirmed check_ca1911cce052_16 e = true ↔ e.sameCase = true ∧ e.common check_ca1911cce052_16.head = .yes ∧
      (∃ s ∈ check_ca1911cce052_16.items, matched check_ca1911cce052_16 e s = true) ∧
      (requiresAll check_ca1911cce052_16.mode = true → ∀ s ∈ check_ca1911cce052_16.items, accounted check_ca1911cce052_16 e s = true) :=
  confirmed_iff check_ca1911cce052_16 e
set_option maxRecDepth 4096 in
example : tests check_ca1911cce052_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第二十二条（节选）　建设文明村镇，遵守下列行为规范：（一）遵守村规民约，倡导移风易俗，反对铺张浪费，革除陈规陋习，不参加封建迷信和邪教、非法宗教等活动；（二）保持街道和庭院环境卫生整洁，不乱堆柴草、土石、粪便、垃圾等；圈养家畜家禽，保持圈舍卫生；（三）使用符合国家强制性标准的农用地膜，及时捡拾、回收，不随意弃置、掩埋或者焚烧；（四）有效利用农作物秸秆，不露天焚烧秸秆，不烧荒；（五）不在公路、村道、巷道上打场晒粮，不挤占公路设施摆摊设点；（六）其他村镇建设的文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_ca1911cce052_22 : Rule :=
  ⟨"建设文明村镇，遵守下列行为规范：", .candidate, ["遵守村规民约，倡导移风易俗，反对铺张浪费，革除陈规陋习，不参加封建迷信和邪教、非法宗教等活动", "保持街道和庭院环境卫生整洁，不乱堆柴草、土石、粪便、垃圾等；圈养家畜家禽，保持圈舍卫生", "使用符合国家强制性标准的农用地膜，及时捡拾、回收，不随意弃置、掩埋或者焚烧", "有效利用农作物秸秆，不露天焚烧秸秆，不烧荒", "不在公路、村道、巷道上打场晒粮，不挤占公路设施摆摊设点", "其他村镇建设的文明行为规范"]⟩
theorem rule_ca1911cce052_22 (e : Evidence) :
    confirmed check_ca1911cce052_22 e = true ↔ e.sameCase = true ∧ e.common check_ca1911cce052_22.head = .yes ∧
      (∃ s ∈ check_ca1911cce052_22.items, matched check_ca1911cce052_22 e s = true) ∧
      (requiresAll check_ca1911cce052_22.mode = true → ∀ s ∈ check_ca1911cce052_22.items, accounted check_ca1911cce052_22 e s = true) :=
  confirmed_iff check_ca1911cce052_22 e
set_option maxRecDepth 4096 in
example : tests check_ca1911cce052_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第二十五条（节选）　国家机关和窗口服务单位应当文明服务，遵守下列行为规范：（一）制定并实施文明服务规范，提升服务水平，不冷淡、不生硬；简化办事程序，提高办事效率，不拖拉、不推诿；（二）优化营商环境，招商引资承诺应当符合法律政策规定，不因领导人员变化违约失信；（三）净化政务服务环境，保障办事群众的合法权益，不得通过有偿代办牟取非法利益；（四）国家机关和窗口服务单位的工作人员，应当使用文明规范用语，主动热情，态度诚恳，服务周到；（五）其他单位建设的文明行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_ca1911cce052_25 : Rule :=
  ⟨"国家机关和窗口服务单位应当文明服务，遵守下列行为规范：", .duty, ["制定并实施文明服务规范，提升服务水平，不冷淡、不生硬；简化办事程序，提高办事效率，不拖拉、不推诿", "优化营商环境，招商引资承诺应当符合法律政策规定，不因领导人员变化违约失信", "净化政务服务环境，保障办事群众的合法权益，不得通过有偿代办牟取非法利益", "国家机关和窗口服务单位的工作人员，应当使用文明规范用语，主动热情，态度诚恳，服务周到", "其他单位建设的文明行为规范"]⟩
theorem rule_ca1911cce052_25 (e : Evidence) :
    confirmed check_ca1911cce052_25 e = true ↔ e.sameCase = true ∧ e.common check_ca1911cce052_25.head = .yes ∧
      (∃ s ∈ check_ca1911cce052_25.items, matched check_ca1911cce052_25 e s = true) ∧
      (requiresAll check_ca1911cce052_25.mode = true → ∀ s ∈ check_ca1911cce052_25.items, accounted check_ca1911cce052_25 e s = true) :=
  confirmed_iff check_ca1911cce052_25 e
set_option maxRecDepth 4096 in
example : tests check_ca1911cce052_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
