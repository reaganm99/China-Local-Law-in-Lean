import Std

/- 《佛山市扬尘污染防治条例》
佛山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市扬尘污染防治条例»

/- 原文
第三条　扬尘污染防治工作坚持政府主导、预防为主、防治结合、属地管理、公众参与的原则。
-/

/- 扬尘污染防治原则。政府主导、预防为主、防治结合、属地管理、公众参与均为明列原则。 -/
def dustControlPrinciples (governmentLead prevention combined territorial participation : Bool) : Bool := governmentLead && prevention && combined && territorial && participation
theorem dustControlPrinciplesCases : dustControlPrinciples true true true true true = true ∧ dustControlPrinciples true true true true false = false := by decide
example : dustControlPrinciples true true true true true = true := by decide
example : dustControlPrinciples true true true true false = false := by decide

/- 原文
第十三条　建设工程施工单位在施工时，应当采取以下措施：
（一）将扬尘污染防治措施、负责人、扬尘监督管理主管部门、举报方式与途径等信息张贴在施工围挡外围，接受社会监督；
（二）在施工现场配备扬尘污染防治管理人员，按日做好包括覆盖面积、出入洗车次数及持续时间、洒水次数及持续时间等内容的扬尘污染防治措施实施情况记录；
（三）在施工工地周围设置连续硬质密闭围挡或者围墙。施工工地位于城市主要干道、景观地区、繁华区域的，围挡或者围墙高度不低于两百五十厘米；其余区域的，围挡或者围墙高度不低于一百八十厘米。围挡底部设置不低于三十厘米的硬质防溢座。工程竣工验收阶段，需要拆除围挡、围墙及防溢座的，采取有效措施防治扬尘污染；
（四）施工工地出入口通道不得有泥浆、泥土和建筑垃圾；出入口内侧应设置混凝土挠捣的洗车设施和沉淀池，配备高压冲洗装置；确实不具备条件设置混凝土挠捣的洗车设施和沉淀池的，应当设置车辆冲洗设施，确保驶离工地的机动车冲洗干净；
（五）按时对作业的裸露地面进行洒水；四十八小时内不作业的裸露地面采取定时洒水等扬尘污染防治措施；超过四十八小时不作业的，采取覆盖等扬尘污染防治措施；超过三个月不作业的，采取绿化、铺装或者遮盖等扬尘污染防治措施；
（六）在施工工地的出入口、材料堆放区、材料加工区、生活区、主要通道等区域进行硬底化，并安装喷淋设备等扬尘污染防治设施；
（七）在施工工地堆放的砂石等工程材料密闭存放或者覆盖；及时清运建筑土方、工程渣土和建筑垃圾，无法及时清运的，采用封闭式防尘网遮盖，并定时洒水；不得将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的单位运输；
（八）土石方、地下工程、拆除和爆破等易产生扬尘的工程作业时，采取洒水、湿法施工等扬尘污染防治措施；
（九）设置泥浆池、泥浆沟，确保施工作业产生的泥浆不溢流；
（十）在施工工地依法使用袋装水泥或现场搅拌混凝土的，采取封闭、降尘等有效的扬尘污染防治措施；运送散装物料、建筑垃圾和工程渣土的，采取覆盖措施，禁止高空抛掷、扬撒。
-/

/- 第一项公示程序。施工单位在施工围挡外围张贴防治措施、负责人、主管部门及举报方式与途径。 -/
def dustNoticeComplete (outsideFence measures contact authority reportingChannels : Bool) : Bool := outsideFence && measures && contact && authority && reportingChannels
theorem dustNoticeCompleteCases : dustNoticeComplete true true true true true = true ∧ dustNoticeComplete true true true true false = false := by decide
example : dustNoticeComplete true true true true true = true := by decide
example : dustNoticeComplete true true true true false = false := by decide

/- 原文
第十七条　轨道交通工程施工单位在施工时，还应当采取以下措施：
（一）爆破作业时在基坑上部采用密闭式防尘网遮盖，爆破后及时洒水；
（二）混凝土喷射作业时，采取有效扬尘污染防治措施；
（三）回填沟槽，采取覆盖或者洒水等扬尘污染防治措施。
-/

/- 第三项回填沟槽。轨道交通工程回填沟槽时，可以采用覆盖或洒水等扬尘污染防治措施。 -/
def listedBackfillDustMeasure (covering watering : Bool) : Bool := covering || watering
theorem listedBackfillDustMeasureCases : listedBackfillDustMeasure false true = true ∧ listedBackfillDustMeasure false false = false := by decide
example : listedBackfillDustMeasure false true = true := by decide
example : listedBackfillDustMeasure false false = false := by decide

/- 原文
第二十二条　道路绿化的作业单位，应当采取以下措施：
（一）不得在路面裸露堆放泥土，产生的垃圾及时清运，不能及时清运的，采取覆盖等有效扬尘污染防治措施；
（二）树穴在四十八小时内不能栽植的，采取洒水、覆盖等有效扬尘污染防治措施；
（三）道路中心隔离带、分车带及路边绿化时，回填土边缘应当低于路缘石；
（四）裸露地面进行绿化或者透水铺装，绿化带实施翻土施肥、消毒时，应当采取定时洒水等有效扬尘污染防治措施。
-/

/- 第三项道路绿化回填。道路中心隔离带、分车带及路边绿化时，回填土边缘须低于路缘石。 -/
def backfillBelowCurb (soilEdge curbTop : Nat) : Bool := soilEdge < curbTop
theorem backfillBelowCurbCases : backfillBelowCurb 19 20 = true ∧ backfillBelowCurb 20 20 = false := by decide
example : backfillBelowCurb 19 20 = true := by decide
example : backfillBelowCurb 20 20 = false := by decide

/- 原文
第三十四条　企业事业单位和其他生产经营者有下列情形之一的，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）建设工程施工未采取扬尘污染防治措施的；
（二）贮存易产生扬尘的物料未采取扬尘污染防治措施的；
（三）建（构）筑物拆除未采取扬尘污染防治措施的；
-/

/- 按日连续处罚的起算和数额。对应所列行为，已处罚且被责令改正而拒不改正时，从责令改正次日起可以按原处罚数额按日连续处罚。 -/
def dailyDustPenaltyAvailable (listed fined ordered refused : Bool) (elapsedDays originalFine dailyFine : Nat) : Bool := listed && fined && ordered && refused && elapsedDays ≥ 1 && dailyFine == originalFine
theorem dailyDustPenaltyAvailableCases : dailyDustPenaltyAvailable true true true true 1 2000 2000 = true ∧ dailyDustPenaltyAvailable true true true true 0 2000 2000 = false := by decide
example : dailyDustPenaltyAvailable true true true true 1 2000 2000 = true := by decide
example : dailyDustPenaltyAvailable true true true true 0 2000 2000 = false := by decide

end LocalLaw.«广东省».«佛山市».«佛山市扬尘污染防治条例»
