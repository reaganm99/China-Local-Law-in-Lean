import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第十二条（节选）　重点管理区内个人养犬应当符合下列条件:（一）具有本市常住户口或者居住本市的合法证明;（二）具有完全民事行为能力;（三）具有固定独户住所;（四）犬只符合规定的要求，未列入禁养名录;（五）取得合法有效的犬只免疫证明。
逐项履行核对
-/
def check_9ef7b94ca5c5_12 : Rule := ⟨.duty, "重点管理区内个人养犬应当符合下列条件:", ["具有本市常住户口或者居住本市的合法证明", "具有完全民事行为能力", "具有固定独户住所", "犬只符合规定的要求，未列入禁养名录", "取得合法有效的犬只免疫证明"]⟩
theorem rule_9ef7b94ca5c5_12 (e : Evidence) (k : Nat) (s : String) (h : check_9ef7b94ca5c5_12.items[k]? = some s) :
    (review check_9ef7b94ca5c5_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9ef7b94ca5c5_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_9ef7b94ca5c5_12 e k s h, applicable check_9ef7b94ca5c5_12 e k s h⟩
example : probes check_9ef7b94ca5c5_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第十三条（节选）　重点管理区内单位养犬应当符合下列条件:（一）用于仓库、施工场地看护或者其他合理用途;（二）具有单位合法主体资格;（三）具有健全的养犬管理制度，配备管理人员;（四）具有犬笼、犬舍、围墙等圈养设施;（五）犬只符合规定的要求，未列入禁养名录;（六）取得合法有效的犬只免疫证明。
逐项履行核对
-/
def check_9ef7b94ca5c5_13 : Rule := ⟨.duty, "重点管理区内单位养犬应当符合下列条件:", ["用于仓库、施工场地看护或者其他合理用途", "具有单位合法主体资格", "具有健全的养犬管理制度，配备管理人员", "具有犬笼、犬舍、围墙等圈养设施", "犬只符合规定的要求，未列入禁养名录", "取得合法有效的犬只免疫证明"]⟩
theorem rule_9ef7b94ca5c5_13 (e : Evidence) (k : Nat) (s : String) (h : check_9ef7b94ca5c5_13.items[k]? = some s) :
    (review check_9ef7b94ca5c5_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9ef7b94ca5c5_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_9ef7b94ca5c5_13 e k s h, applicable check_9ef7b94ca5c5_13 e k s h⟩
example : probes check_9ef7b94ca5c5_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第三十条（节选）　用户享有下列权利：（一）安全、连续用水；（二）使用符合国家规定标准的水；（三）查询用水业务办理、用水量、水质、水价和水费信息；（四）对供水服务有异议的，可以向城市供水行政主管部门或者城市供水专业经营单位投诉；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_b2664fadfd5f_30 : Rule := ⟨.right, "用户享有下列权利：", ["安全、连续用水", "使用符合国家规定标准的水", "查询用水业务办理、用水量、水质、水价和水费信息", "对供水服务有异议的，可以向城市供水行政主管部门或者城市供水专业经营单位投诉", "法律、法规规定的其他权利"]⟩
theorem rule_b2664fadfd5f_30 (e : Evidence) (k : Nat) (s : String) (h : check_b2664fadfd5f_30.items[k]? = some s) :
    (review check_b2664fadfd5f_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b2664fadfd5f_30 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_b2664fadfd5f_30 e k s h, applicable check_b2664fadfd5f_30 e k s h⟩
example : probes check_b2664fadfd5f_30 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第三十四条（节选）　施工单位应当制定具体的扬尘污染防治实施方案，落实下列扬尘污染防治措施：（一）在施工工地设置硬质封闭围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面等有效防尘降尘措施；（二）在施工工地公示扬尘污染防治措施、负责人及扬尘监督管理主管部门等信息；（三）在施工工地出口设置冲洗车辆设施和沉淀过滤设施，施工车辆冲洗干净后方可上路行驶；（四）建筑土方、工程渣土、建筑垃圾应当及时清运，在场地内堆存的，应当采用密闭式防尘网遮盖，工程渣土、建筑垃圾应当进行资源化处理；（五）道路挖掘施工过程中，应当采取洒水、覆盖等措施防治扬尘污染，道路挖掘施工完成后及时修复路面；（六）在建筑物、构筑物上运送散装物料，应当采用密闭方式清运，禁止高空抛掷、扬撒；（七）施工现场铺贴各类瓷砖、石板材等装饰块件的，禁止采用干式方法进行切割；（八）法律法规规定的其他应当采取的扬尘污染防治措施。
逐项履行核对
-/
def check_68710c08cc61_34 : Rule := ⟨.duty, "施工单位应当制定具体的扬尘污染防治实施方案，落实下列扬尘污染防治措施：", ["在施工工地设置硬质封闭围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面等有效防尘降尘措施", "在施工工地公示扬尘污染防治措施、负责人及扬尘监督管理主管部门等信息", "在施工工地出口设置冲洗车辆设施和沉淀过滤设施，施工车辆冲洗干净后方可上路行驶", "建筑土方、工程渣土、建筑垃圾应当及时清运，在场地内堆存的，应当采用密闭式防尘网遮盖，工程渣土、建筑垃圾应当进行资源化处理", "道路挖掘施工过程中，应当采取洒水、覆盖等措施防治扬尘污染，道路挖掘施工完成后及时修复路面", "在建筑物、构筑物上运送散装物料，应当采用密闭方式清运，禁止高空抛掷、扬撒", "施工现场铺贴各类瓷砖、石板材等装饰块件的，禁止采用干式方法进行切割", "法律法规规定的其他应当采取的扬尘污染防治措施"]⟩
theorem rule_68710c08cc61_34 (e : Evidence) (k : Nat) (s : String) (h : check_68710c08cc61_34.items[k]? = some s) :
    (review check_68710c08cc61_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_68710c08cc61_34 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_68710c08cc61_34 e k s h, applicable check_68710c08cc61_34 e k s h⟩
example : probes check_68710c08cc61_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第八条（节选）　公民应当自觉遵守下列交通文明行为规范：（一）乘坐公共交通工具，应当遵守乘坐规则，自觉排队，主动为老幼病残孕和携带婴幼儿的乘客让座，不携带宠物，不食用或者携带散发异味的物品；（二）驾驶机动车辆应当礼让行人，通过积水路段减速慢行，不强行变道加塞，不以手持方式使用电话，不违反规定使用灯光、喇叭，不影响公交车辆停靠站点，驾乘人员不向车外抛撒物品，不乱停乱放阻碍交通；（三）驾驶非机动车辆应当在非机动车道上行驶或者靠车行道的右侧行驶，不违规载人载物，不多车并排行驶，不抢行、不逆行，电动自行车驾乘人员应当规范佩戴安全头盔；（四）行人应当在人行道内行走，没有人行道的靠右侧行走，通过路口或者横过道路，应当走人行横道或者过街设施，有交通信号指示灯的按照交通信号指示及时安全通行，不闯红灯，不跨越道路隔离设施；（五）机动车、非机动车驾驶人和行人应当主动为执行紧急任务的军车、警车、消防车、救护车、工程救险车让行；（六）不在车行道内兜售、发放物品；（七）法律、法规规定的其他交通文明行为规范。
逐项履行核对
-/
def check_e77ecc27275b_8 : Rule := ⟨.duty, "公民应当自觉遵守下列交通文明行为规范：", ["乘坐公共交通工具，应当遵守乘坐规则，自觉排队，主动为老幼病残孕和携带婴幼儿的乘客让座，不携带宠物，不食用或者携带散发异味的物品", "驾驶机动车辆应当礼让行人，通过积水路段减速慢行，不强行变道加塞，不以手持方式使用电话，不违反规定使用灯光、喇叭，不影响公交车辆停靠站点，驾乘人员不向车外抛撒物品，不乱停乱放阻碍交通", "驾驶非机动车辆应当在非机动车道上行驶或者靠车行道的右侧行驶，不违规载人载物，不多车并排行驶，不抢行、不逆行，电动自行车驾乘人员应当规范佩戴安全头盔", "行人应当在人行道内行走，没有人行道的靠右侧行走，通过路口或者横过道路，应当走人行横道或者过街设施，有交通信号指示灯的按照交通信号指示及时安全通行，不闯红灯，不跨越道路隔离设施", "机动车、非机动车驾驶人和行人应当主动为执行紧急任务的军车、警车、消防车、救护车、工程救险车让行", "不在车行道内兜售、发放物品", "法律、法规规定的其他交通文明行为规范"]⟩
theorem rule_e77ecc27275b_8 (e : Evidence) (k : Nat) (s : String) (h : check_e77ecc27275b_8.items[k]? = some s) :
    (review check_e77ecc27275b_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e77ecc27275b_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e77ecc27275b_8 e k s h, applicable check_e77ecc27275b_8 e k s h⟩
example : probes check_e77ecc27275b_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第九条（节选）　公民应当自觉遵守下列生态文明行为规范：（一）保护生态环境，减少污染物排放，分类投放垃圾，积极参加植树造林、护林防火、养绿护绿、保护野生动植物等活动；（二）践行绿色低碳生活方式，鼓励使用节能、节水和可循环利用的产品；（三）节约粮食、水、电、燃油、燃气等资源，反对浪费，适量点餐，合理消费；（四）法律、法规规定的其他生态文明行为规范。
逐项履行核对
-/
def check_e77ecc27275b_9 : Rule := ⟨.duty, "公民应当自觉遵守下列生态文明行为规范：", ["保护生态环境，减少污染物排放，分类投放垃圾，积极参加植树造林、护林防火、养绿护绿、保护野生动植物等活动", "践行绿色低碳生活方式，鼓励使用节能、节水和可循环利用的产品", "节约粮食、水、电、燃油、燃气等资源，反对浪费，适量点餐，合理消费", "法律、法规规定的其他生态文明行为规范"]⟩
theorem rule_e77ecc27275b_9 (e : Evidence) (k : Nat) (s : String) (h : check_e77ecc27275b_9.items[k]? = some s) :
    (review check_e77ecc27275b_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e77ecc27275b_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e77ecc27275b_9 e k s h, applicable check_e77ecc27275b_9 e k s h⟩
example : probes check_e77ecc27275b_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第十条（节选）　公民应当自觉遵守下列社区文明行为规范：（一）团结邻里，守望相助，敬老爱幼，关爱空巢老人、残疾人和外来务工人员未成年子女；（二）爱护公共环境，积极参与楼院、社区的绿化、美化活动，不毁绿种植农作物，不乱堆乱放垃圾，不乱搭乱建；（三）文明依法饲养犬只，不违反规定在城市建成区饲养家禽家畜；（四）爱护和合理使用公共设施设备，不私拉乱扯电力、通讯线路，不在公共空间堆放杂物，不在楼道为电动车辆充电；（五）有序停放车辆，不妨碍他人通行，不占用、堵塞、封闭疏散通道、安全出口、消防通道，不堵塞他人车库门，不占用他人停车位；（六）不从建筑物中抛掷物品；（七）房屋装修时，不影响房屋安全，不妨碍他人正常生活、学习和工作，减少噪声、粉尘等环境污染；（八）法律、法规规定的其他社区文明行为规范。
逐项履行核对
-/
def check_e77ecc27275b_10 : Rule := ⟨.duty, "公民应当自觉遵守下列社区文明行为规范：", ["团结邻里，守望相助，敬老爱幼，关爱空巢老人、残疾人和外来务工人员未成年子女", "爱护公共环境，积极参与楼院、社区的绿化、美化活动，不毁绿种植农作物，不乱堆乱放垃圾，不乱搭乱建", "文明依法饲养犬只，不违反规定在城市建成区饲养家禽家畜", "爱护和合理使用公共设施设备，不私拉乱扯电力、通讯线路，不在公共空间堆放杂物，不在楼道为电动车辆充电", "有序停放车辆，不妨碍他人通行，不占用、堵塞、封闭疏散通道、安全出口、消防通道，不堵塞他人车库门，不占用他人停车位", "不从建筑物中抛掷物品", "房屋装修时，不影响房屋安全，不妨碍他人正常生活、学习和工作，减少噪声、粉尘等环境污染", "法律、法规规定的其他社区文明行为规范"]⟩
theorem rule_e77ecc27275b_10 (e : Evidence) (k : Nat) (s : String) (h : check_e77ecc27275b_10.items[k]? = some s) :
    (review check_e77ecc27275b_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e77ecc27275b_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e77ecc27275b_10 e k s h, applicable check_e77ecc27275b_10 e k s h⟩
example : probes check_e77ecc27275b_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第十一条（节选）　公民应当自觉遵守下列乡村文明行为规范：（一）遵守村规民约，树立文明乡风，养成文明健康生活方式；（二）保持房前屋后卫生、整洁，不随意堆放垃圾、粪便、土石、柴草等杂物；（三）圈养家禽家畜，保持圈舍卫生，不影响周边生活环境；（四）不在公路打场晒粮；（五）科学处置农用薄膜、农作物秸秆等农业废弃物，防止农业面源污染，倡导秸秆还田，禁止露天焚烧；（六）法律、法规规定的其他乡村文明行为规范。
逐项履行核对
-/
def check_e77ecc27275b_11 : Rule := ⟨.duty, "公民应当自觉遵守下列乡村文明行为规范：", ["遵守村规民约，树立文明乡风，养成文明健康生活方式", "保持房前屋后卫生、整洁，不随意堆放垃圾、粪便、土石、柴草等杂物", "圈养家禽家畜，保持圈舍卫生，不影响周边生活环境", "不在公路打场晒粮", "科学处置农用薄膜、农作物秸秆等农业废弃物，防止农业面源污染，倡导秸秆还田，禁止露天焚烧", "法律、法规规定的其他乡村文明行为规范"]⟩
theorem rule_e77ecc27275b_11 (e : Evidence) (k : Nat) (s : String) (h : check_e77ecc27275b_11.items[k]? = some s) :
    (review check_e77ecc27275b_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e77ecc27275b_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e77ecc27275b_11 e k s h, applicable check_e77ecc27275b_11 e k s h⟩
example : probes check_e77ecc27275b_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第十二条（节选）　公民应当自觉遵守下列家庭文明行为规范：（一）家庭成员之间互相扶持，和睦相处，培育、传承和弘扬良好家风家训，积极践行爱国爱家、相亲相爱、向上向善、共建共享的社会主义家庭文明新风尚；（二）尊敬长辈，赡养老人，鼓励晚辈对长辈的精神陪伴；（三）夫妻和睦，平等相待，勤俭持家；（四）父母或者其他监护人应当正确履行对未成年人的监护职责和抚养义务，关心爱护未成年人健康成长，帮助养成文明行为习惯；（五）不实施家庭暴力，不虐待、遗弃家庭成员；（六）法律、法规规定的其他家庭文明行为规范。
逐项履行核对
-/
def check_e77ecc27275b_12 : Rule := ⟨.duty, "公民应当自觉遵守下列家庭文明行为规范：", ["家庭成员之间互相扶持，和睦相处，培育、传承和弘扬良好家风家训，积极践行爱国爱家、相亲相爱、向上向善、共建共享的社会主义家庭文明新风尚", "尊敬长辈，赡养老人，鼓励晚辈对长辈的精神陪伴", "夫妻和睦，平等相待，勤俭持家", "父母或者其他监护人应当正确履行对未成年人的监护职责和抚养义务，关心爱护未成年人健康成长，帮助养成文明行为习惯", "不实施家庭暴力，不虐待、遗弃家庭成员", "法律、法规规定的其他家庭文明行为规范"]⟩
theorem rule_e77ecc27275b_12 (e : Evidence) (k : Nat) (s : String) (h : check_e77ecc27275b_12.items[k]? = some s) :
    (review check_e77ecc27275b_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e77ecc27275b_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e77ecc27275b_12 e k s h, applicable check_e77ecc27275b_12 e k s h⟩
example : probes check_e77ecc27275b_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
