import Std

/- 《榆林市文明行为促进条例》
榆林市人民代表大会常务委员会 · 索引公布日 2022-04-26，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
-/

namespace LocalLaw.«陕西省».«榆林市».«榆林市文明行为促进条例»

/- 原文
第九条　在维护公共场所秩序方面，应当遵守下列文明行为规范：
（一）着装整洁得体，言行举止文明有礼，不大声喧哗，不使用低俗语言，不争吵谩骂。
（二）等候服务依次排队，有序礼让；乘坐公共交通工具和升降电梯时先下后上，使用楼梯、扶手电梯或者天桥、地下通道等过街设施时靠右侧通行。
（三）爱护公共设施，不得侵占、损毁或者以不恰当的方式使用公共设施。
（四）在公共场所组织或者开展娱乐、健身等活动，应当遵守公共场所管理者有关活动区域、时段、音量等规定，采取有效措施，防止噪声污染；不得违反规定使用音响器材产生过大音量。乘坐公共交通工具尽量避免产生噪声对周围人员造成干扰。
（五）在英雄烈士纪念设施、爱国主义教育基地等场所瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范。
（六）观看文艺演出、体育比赛等活动，应当注重礼仪，有序出入，文明喝彩，服从管理，随身带走垃圾。
（七）不得违反规定销售、燃放烟花爆竹。
（八）其他维护公共场所秩序的文明行为规范。
-/

/- 第九条第四项公共场所活动。娱乐健身活动须遵守区域、时段和音量规定，并采取有效防噪措施。 -/
def activityCompliant (area time volume prevention : Bool) : Bool :=
  area && time && volume && prevention
theorem noise_prevention_required (a t v : Bool) :
    activityCompliant a t v false = false := by
  simp [activityCompliant]
example : activityCompliant true true true true = true := rfl
example : activityCompliant true false true true = false := rfl

/- 原文
第十条　在维护公共环境卫生方面，应当遵守下列文明行为规范：
（一）维护公共场所干净整洁，不得随地吐痰、便溺，不得乱扔果皮、纸屑、烟头、口香糖、饮料瓶、包装袋等废弃物，不得随意张贴（喷涂）广告、散发传单。
（二）文明如厕，保持公厕卫生。
（三）自觉遵守有关禁止吸烟的规定，不得在室内工作场所、室内公共场所、公共交通工具等禁止吸烟的场所内吸烟；在非禁止吸烟场所吸烟时合理避开他人。
（四）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等呼吸道传染性疾病时佩戴口罩。
（五）履行传染病防治有关义务，主动配合执行预防、控制以及应急措施，如实提供有关情况。
（六）不得非法猎捕、交易、运输和食用野生动物。
（七）参与垃圾减量，减少垃圾生成，做到分类投放。
（八）其他维护公共环境卫生的文明行为规范。
-/

/- 第十条第七项垃圾减量。参与垃圾减量、减少垃圾生成并分类投放。 -/
def wasteConduct (participates reduces sorts : Bool) : Bool :=
  participates && reduces && sorts
theorem sorting_required (p r : Bool) : wasteConduct p r false = false := by
  simp [wasteConduct]
example : wasteConduct true true true = true := rfl
example : wasteConduct true true false = false := rfl

/- 原文
第十六条　在餐桌文明方面，应当遵守下列文明行为规范：
（一）厉行节约，反对浪费。在家庭生活中，按照日常生活实际需要采购、储存和制作食品；外出就餐时，合理点餐、取餐；操办婚丧嫁娶等活动时，按照人数适度安排餐饮。
（二）培养卫生健康的用餐习惯，推行分餐制，使用公筷公勺。
（三）文明饮酒，不劝酒、不拼酒，不酗酒闹事。
餐饮服务经营者主动对消费者进行防止食品浪费提示提醒，在醒目位置张贴或者摆放反食品浪费标识，或者由服务人员提示说明，引导消费者按需适量点餐。
-/

/- 第十六条餐饮经营者提示方式。经营者可在醒目位置张贴或摆放标识，或者由服务人员提示说明。 -/
def usesReminderMethod (posted displayed prominent staff : Bool) : Bool :=
  ((posted || displayed) && prominent) || staff
theorem staff_reminder_suffices (p d v : Bool) :
    usesReminderMethod p d v true = true := by
  simp [usesReminderMethod]
example : usesReminderMethod true false true false = true := rfl
example : usesReminderMethod true false false false = false := rfl

/- 原文
第十八条　公民应当文明就医，尊重和配合医疗卫生人员工作，遵守诊疗制度和医疗卫生服务秩序，不得侮辱、诽谤、威胁、殴打医疗卫生人员，通过合法途径解决医疗纠纷，不得在医疗场所聚众闹事。
医疗卫生人员应当遵守行业规范，恪守医德，关心爱护并平等对待患者，尊重患者人格尊严，保护患者隐私。
-/

/- 第十八条医疗纠纷处理秩序。医疗纠纷通过合法途径解决，且不得在医疗场所聚众闹事。 -/
def disputeConductCompliant (lawfulRoute groupDisruption : Bool) : Bool :=
  lawfulRoute && !groupDisruption
theorem disruption_precludes_compliance (lawful : Bool) :
    disputeConductCompliant lawful true = false := by
  simp [disputeConductCompliant]
example : disputeConductCompliant true false = true := rfl
example : disputeConductCompliant true true = false := rfl

/- 原文
第二十一条　在践行社会主义核心价值观，弘扬社会正气方面，倡导下列文明行为：
（一）积极参与文化教育、生态环保、赛会服务、社会治理等志愿服务活动；
（二）积极参与扶贫、济困、扶老、助残、救孤、助学、赈灾、医疗救助等公益活动；
（三）无偿献血，捐献造血干细胞、人体组织、人体器官、遗体；
（四）其他弘扬社会正气的文明行为。
-/

/- 第二十一条第一项所列志愿服务。倡导参与文化教育、生态环保、赛会服务和社会治理志愿服务。 -/
def listedVolunteerService (education environment events governance : Bool) : Bool :=
  education || environment || events || governance
theorem environmental_volunteering_encouraged (e s g : Bool) :
    listedVolunteerService e true s g = true := by
  simp [listedVolunteerService]
example : listedVolunteerService false true false false = true := rfl
example : listedVolunteerService false false false false = false := rfl

/- 原文
第二十七条　市、县（市、区）人民政府及其有关部门应当加强与文明行为促进工作有关的公共服务设施的规划、建设和管理：
（一）道路、桥梁、公共交通工具、公交站牌、电子监控、标志标线等交通设施；
（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；
（三）盲道、坡道、电梯等无障碍设施；
（四）公共厕所、垃圾分类投放箱及其指示、标识牌等公共环卫设施；
（五）图书馆、博物馆、科技馆、爱国主义教育基地等公共文化设施；
（六）公园、广场、居民区等场所的休闲健身娱乐设施；
（七）居住小区、街道、楼宇、门牌等地名标志、标识；
（八）社会主义核心价值观主题景观、文明行为引导标识、法治宣传栏和公益广告宣传等设施；
（九）其他与文明行为促进工作有关的公共服务设施。
-/

/- 第二十七条第三至五项公共服务设施。政府及有关部门加强无障碍、公共环卫及公共文化设施的规划、建设和管理。 -/
inductive FacilityWork where
  | planning | construction | management | sale
def coveredFacilityWork (accessibility sanitation culture : Bool) (work : FacilityWork) : Bool :=
  (accessibility || sanitation || culture) &&
    (match work with | .sale => false | _ => true)
theorem accessibility_planning_covered (s c : Bool) :
    coveredFacilityWork true s c .planning = true := rfl
example : coveredFacilityWork false true false .management = true := rfl
example : coveredFacilityWork true false false .sale = false := rfl

end LocalLaw.«陕西省».«榆林市».«榆林市文明行为促进条例»
