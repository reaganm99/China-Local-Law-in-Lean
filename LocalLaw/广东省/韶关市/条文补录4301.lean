import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第十二条（节选）　公民在公共场所应当言行举止文明，自觉遵守下列文明行为规范：（一）上下楼梯靠右侧通行，乘坐电梯先出后进；（二）等候服务时依次排队；（三）接打电话时轻言细语；（四）不以语言、侮辱性动作挑衅他人；（五）参加展览会、博览会和观看文艺演出、体育比赛等活动时，注重礼仪，用语文明，服从管理，维护场地整洁；（六）参加健身、广场舞、演唱会等群众性文体活动时，尊重他人合法权益，做到不扰民；（七）遇有公共突发事件时听从应急指挥；（八）其他公共秩序文明行为。
逐项履行核对
-/
def check_f2c5ccbe066d_12 : Rule := ⟨.duty, "公民在公共场所应当言行举止文明，自觉遵守下列文明行为规范：", ["上下楼梯靠右侧通行，乘坐电梯先出后进", "等候服务时依次排队", "接打电话时轻言细语", "不以语言、侮辱性动作挑衅他人", "参加展览会、博览会和观看文艺演出、体育比赛等活动时，注重礼仪，用语文明，服从管理，维护场地整洁", "参加健身、广场舞、演唱会等群众性文体活动时，尊重他人合法权益，做到不扰民", "遇有公共突发事件时听从应急指挥", "其他公共秩序文明行为"]⟩
theorem rule_f2c5ccbe066d_12 (e : Evidence) (k : Nat) (s : String) (h : check_f2c5ccbe066d_12.items[k]? = some s) :
    (review check_f2c5ccbe066d_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f2c5ccbe066d_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f2c5ccbe066d_12 e k s h, applicable check_f2c5ccbe066d_12 e k s h⟩
example : probes check_f2c5ccbe066d_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第十六条（节选）　公民应当践行低碳、环保、绿色的生活方式，文明健康生活，自觉遵守下列文明行为规范：（一）节约粮食、水、电、煤、燃油、天然气和其他公共资源；（二）文明用餐，不酗酒不劝酒，使用公筷公勺，采用分餐的健康卫生饮食方式；（三）摒弃滥食野生动物的行为，不非法食用、买卖野生动物及其制品；（四）节俭办理婚嫁喜庆事宜，拒绝奢华和浪费；（五）文明简约殡葬、祭祀，不随意焚烧、抛撒、处置祭祀物品；（六）按照规定分类投放垃圾，主动减少日常生活废弃物对环境造成的污染；（七）自觉抵制黄、赌、毒、封建迷信等行为；（八）其他健康文明生活行为。
逐项履行核对
-/
def check_f2c5ccbe066d_16 : Rule := ⟨.duty, "公民应当践行低碳、环保、绿色的生活方式，文明健康生活，自觉遵守下列文明行为规范：", ["节约粮食、水、电、煤、燃油、天然气和其他公共资源", "文明用餐，不酗酒不劝酒，使用公筷公勺，采用分餐的健康卫生饮食方式", "摒弃滥食野生动物的行为，不非法食用、买卖野生动物及其制品", "节俭办理婚嫁喜庆事宜，拒绝奢华和浪费", "文明简约殡葬、祭祀，不随意焚烧、抛撒、处置祭祀物品", "按照规定分类投放垃圾，主动减少日常生活废弃物对环境造成的污染", "自觉抵制黄、赌、毒、封建迷信等行为", "其他健康文明生活行为"]⟩
theorem rule_f2c5ccbe066d_16 (e : Evidence) (k : Nat) (s : String) (h : check_f2c5ccbe066d_16.items[k]? = some s) :
    (review check_f2c5ccbe066d_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f2c5ccbe066d_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f2c5ccbe066d_16 e k s h, applicable check_f2c5ccbe066d_16 e k s h⟩
example : probes check_f2c5ccbe066d_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第十七条（节选）　公民应当文明出行，自觉遵守下列文明行为规范：（一）乘坐公共交通车辆时，不得将宠物带上车，不在车内抛杂物，不大声交谈、播放视频音频等；（二）在公共交通车辆上主动给老、弱、病、残、孕、怀抱婴儿者等乘客让座，不霸占座位；（三）驾驶车辆不得互相追逐竞驶；（四）驾驶车辆慢速通过人行横道，友善礼让行人；（五）驾驶车辆慢速通过积水路段；（六）电动摩托车、电动自行车骑乘人员应当佩戴头盔；（七）车辆停放有序，服从管理；（八）行人应当走斑马线，穿行道路时不使用手机、嬉戏等；（九）其他出行文明行为。
逐项履行核对
-/
def check_f2c5ccbe066d_17 : Rule := ⟨.duty, "公民应当文明出行，自觉遵守下列文明行为规范：", ["乘坐公共交通车辆时，不得将宠物带上车，不在车内抛杂物，不大声交谈、播放视频音频等", "在公共交通车辆上主动给老、弱、病、残、孕、怀抱婴儿者等乘客让座，不霸占座位", "驾驶车辆不得互相追逐竞驶", "驾驶车辆慢速通过人行横道，友善礼让行人", "驾驶车辆慢速通过积水路段", "电动摩托车、电动自行车骑乘人员应当佩戴头盔", "车辆停放有序，服从管理", "行人应当走斑马线，穿行道路时不使用手机、嬉戏等", "其他出行文明行为"]⟩
theorem rule_f2c5ccbe066d_17 (e : Evidence) (k : Nat) (s : String) (h : check_f2c5ccbe066d_17.items[k]? = some s) :
    (review check_f2c5ccbe066d_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f2c5ccbe066d_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f2c5ccbe066d_17 e k s h, applicable check_f2c5ccbe066d_17 e k s h⟩
example : probes check_f2c5ccbe066d_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第十九条（节选）　公民应当文明旅游，自觉遵守下列文明行为规范：（一）遵守旅游文明行为指南和公约，尊重当地文化习俗和宗教信仰；（二）服从景区景点管理，爱护旅游公共设施，不破坏、损毁文物古迹等文化旅游资源；（三）爱护景区景点的环境卫生，保护生态环境，自觉将垃圾投入指定地点；（四）其他旅游文明行为。
逐项履行核对
-/
def check_f2c5ccbe066d_19 : Rule := ⟨.duty, "公民应当文明旅游，自觉遵守下列文明行为规范：", ["遵守旅游文明行为指南和公约，尊重当地文化习俗和宗教信仰", "服从景区景点管理，爱护旅游公共设施，不破坏、损毁文物古迹等文化旅游资源", "爱护景区景点的环境卫生，保护生态环境，自觉将垃圾投入指定地点", "其他旅游文明行为"]⟩
theorem rule_f2c5ccbe066d_19 (e : Evidence) (k : Nat) (s : String) (h : check_f2c5ccbe066d_19.items[k]? = some s) :
    (review check_f2c5ccbe066d_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f2c5ccbe066d_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f2c5ccbe066d_19 e k s h, applicable check_f2c5ccbe066d_19 e k s h⟩
example : probes check_f2c5ccbe066d_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第二十一条（节选）　公民应当参与农村乡风文明建设，自觉遵守下列乡村文明行为规范：（一）遵守村规民约，见贤思齐，移风易俗，摒弃陈规陋习；（二）尊敬长辈，赡养、孝敬、关爱父母和老人；（三）男女平等，尊重老人、妇女、儿童的合法权益；（四）保持房屋周边卫生、整洁，不随意堆放垃圾、农家肥、土石、柴草等杂物；（五）不在公路上晒粮或堆放物品；（六）科学合理处置农用薄膜、农作物秸秆等农业生产废弃物；（七）自觉保护古树、古民居、古村落等乡村人文和自然资源；（八）其他乡村文明行为。
逐项履行核对
-/
def check_f2c5ccbe066d_21 : Rule := ⟨.duty, "公民应当参与农村乡风文明建设，自觉遵守下列乡村文明行为规范：", ["遵守村规民约，见贤思齐，移风易俗，摒弃陈规陋习", "尊敬长辈，赡养、孝敬、关爱父母和老人", "男女平等，尊重老人、妇女、儿童的合法权益", "保持房屋周边卫生、整洁，不随意堆放垃圾、农家肥、土石、柴草等杂物", "不在公路上晒粮或堆放物品", "科学合理处置农用薄膜、农作物秸秆等农业生产废弃物", "自觉保护古树、古民居、古村落等乡村人文和自然资源", "其他乡村文明行为"]⟩
theorem rule_f2c5ccbe066d_21 (e : Evidence) (k : Nat) (s : String) (h : check_f2c5ccbe066d_21.items[k]? = some s) :
    (review check_f2c5ccbe066d_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f2c5ccbe066d_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f2c5ccbe066d_21 e k s h, applicable check_f2c5ccbe066d_21 e k s h⟩
example : probes check_f2c5ccbe066d_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
