import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文
第四条　代表议案应当符合下列条件：
（一）由市人民代表大会一个代表团或者代表十人以上联名在议案截止时间前向市人民代表大会提出；
（二）内容属于市人民代表大会职权范围内的事项；
（三）应当有案由、案据和方案。案由应当明确，案据应当合理，方案应当具体可行。制定或者修改地方性法规的议案，应当附法规草案文本或者法规修正案草案文本及其说明，并提供相关资料。
分项义务 · 「代表议案应当符合下列条件：」
-/
def check_14f0b318237e_4 := review .obligation 3
theorem rule_14f0b318237e_4 (xs : List Item) :
    check_14f0b318237e_4 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_14f0b318237e_4 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_14f0b318237e_4 (List.replicate 3 .yes) = .clear := by decide
example : check_14f0b318237e_4 (List.replicate 3 .unknown) = .pending := by decide
example : check_14f0b318237e_4 (List.replicate 2 .no) = .wrongCount := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第三十四条　业主委员会委员不得有下列行为：
（一）挪用、侵占业主的共有财产；
（二）索取、非法收受建设单位、物业服务人或者有利害关系业主提供的利益或者报酬；
（三）利用职务之便要求物业服务人减免物业服务费等有关费用；
（四）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（五）从事损害业主共同利益或者可能影响其公正履行职责的活动。
业主委员会委员违反前款规定的，业主委员会应当提请业主大会终止其委员资格；业主委员会未提请的，由街道办事处、乡镇人民政府调查核实后，责令其暂停履行职责，由业主大会终止其委员资格。
分项禁止 · 「业主委员会委员不得有下列行为：」
-/
def check_038f39fadb8d_34 := review .prohibition 5
theorem rule_038f39fadb8d_34 (xs : List Item) :
    check_038f39fadb8d_34 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_038f39fadb8d_34 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_038f39fadb8d_34 (List.replicate 5 .no) = .clear := by decide
example : check_038f39fadb8d_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_038f39fadb8d_34 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第四十五条　在物业管理活动中，物业服务人应当履行下列义务：
（一）做好物业服务记录，妥善保管物业档案资料、有关账册；
（二）接受有关行政管理部门的监督管理；
（三）接受业主和业主委员会的监督，及时处理业主的投诉、质疑，反馈处理情况，建立投诉化解工作台账；
（四）加强电梯、消防设施等涉及人身安全以及其他有特定要求设施设备的管理，及时委托专业机构检验、维修、养护，协助有关部门做好物业管理区域的安全防范等工作；
（五）对物业管理区域内违反有关治安、环保、消防等法律、法规或者可能损害公共利益、侵害业主权益的行为，及时采取合理措施制止、并向有关行政管理部门报告和协助处理；
（六）建立、完善安全巡查制度和应急处理机制，对突发公共安全事件和安全隐患应当及时向当地人民政府、有关行政管理部门报告，并配合实施应急处置措施和其他管理措施；
（七）法律、法规规定以及物业服务合同约定的其他义务。
分项义务 · 「在物业管理活动中，物业服务人应当履行下列义务：」
-/
def check_038f39fadb8d_45 := review .obligation 7
theorem rule_038f39fadb8d_45 (xs : List Item) :
    check_038f39fadb8d_45 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_038f39fadb8d_45 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_038f39fadb8d_45 (List.replicate 7 .yes) = .clear := by decide
example : check_038f39fadb8d_45 (List.replicate 7 .unknown) = .pending := by decide
example : check_038f39fadb8d_45 (List.replicate 6 .no) = .wrongCount := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第五十二条　业主、物业使用人和物业服务人使用物业时，不得有下列行为：
（一）擅自改变房屋使用性质；
（二）违反规定进行装饰、装修，损坏或者擅自改变房屋主体、承重结构和门窗位置或外观；
（三）擅自在建（构）筑物上悬挂、张贴物品或者涂写、刻划；
（四）违法搭建建（构）筑物；
（五）侵占、破坏共用部位和共用设施设备；
（六）违反安全标准存放易燃、易爆、剧毒、含有放射性物质等危险性物品；
（七）制造超过规定标准的噪音、振动；
（八）擅自在楼道等业主共有区域堆放物品；
（九）损坏或者擅自停用公共消防设施和器材，妨碍疏散通道、安全出口，占用、堵塞消防通道；
（十）违反规定倾倒垃圾、污水；
（十一）高空抛掷杂物；
（十二）违反规定在楼道、单元大厅等非规定存放点停放电动车、自行车等车辆，以及在以上场所进行电动车充电；
（十三）占用、损坏绿地、树木和绿化设施，擅自改变绿地使用性质和人防工程用途或者结构；
（十四）违反规定饲养动物；
（十五）违反规定或者管理规约停放车辆、擅自设置营业摊点；
（十六）法律、法规规定以及管理规约禁止的其他行为。
分项禁止 · 「业主、物业使用人和物业服务人使用物业时，不得有下列行为：」
-/
def check_038f39fadb8d_52 := review .prohibition 16
theorem rule_038f39fadb8d_52 (xs : List Item) :
    check_038f39fadb8d_52 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_038f39fadb8d_52 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_038f39fadb8d_52 (List.replicate 16 .no) = .clear := by decide
example : check_038f39fadb8d_52 (List.replicate 16 .unknown) = .pending := by decide
example : check_038f39fadb8d_52 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文
第十四条　收集、运输生活垃圾的单位应当遵守下列规定：
（一）按照环境卫生作业标准和作业规范，在规定的时间内及时清扫、收运生活垃圾；
（二）将生活垃圾分类运输至符合规定的转运或者处理场所；
（三）配备使用符合标准的运输车辆密闭化运输生活垃圾，在运输过程中不得丢弃、遗撒垃圾以及滴漏污水；
（四）清扫、收运生活垃圾后，对生活垃圾收集设施及时保洁、复位，清理作业场地，保持生活垃圾收集设施和周边环境的干净整洁；
（五）不得混合收集、运输已分类的生活垃圾；
（六）法律、法规的其他规定。
分项义务 · 「收集、运输生活垃圾的单位应当遵守下列规定：」
-/
def check_266a91480f88_14 := review .obligation 6
theorem rule_266a91480f88_14 (xs : List Item) :
    check_266a91480f88_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_266a91480f88_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_266a91480f88_14 (List.replicate 6 .yes) = .clear := by decide
example : check_266a91480f88_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_266a91480f88_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文
第十七条　建筑垃圾产生、收集、贮存、运输、利用、处置实行全过程联单管理制度，并逐步推进信息化电子联单管理。
建筑垃圾转移联单的格式由环境卫生主管部门制定，应当包括下列内容：
（一）移出单位、承运单位、接受单位信息；
（二）转移建筑垃圾的种类、数量信息；
（三）运输建筑垃圾的时间、路线和运输工具信息。
分项义务 · 「建筑垃圾转移联单的格式由环境卫生主管部门制定，应当包括下列内容：」
-/
def check_266a91480f88_17 := review .obligation 3
theorem rule_266a91480f88_17 (xs : List Item) :
    check_266a91480f88_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_266a91480f88_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_266a91480f88_17 (List.replicate 3 .yes) = .clear := by decide
example : check_266a91480f88_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_266a91480f88_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文
第二十三条　城市垃圾处置单位应当遵守下列规定：
（一）按照规定的分类标准接收、处理；
（二）保持处理设施、设备正常运行，严格按照工程技术规范、操作规程、污染控制标准作业，及时处置垃圾处理过程中产生的废水、废气、废渣等；
（三）建立处理台账，记录运输单位、种类、数量、处理方式、处理结果等；
（四）按照国家有关规定，安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开；
（五）制定应对设施故障、事故等突发事件的应急预案；
（六）有关城市垃圾处理的其他规定。
分项义务 · 「城市垃圾处置单位应当遵守下列规定：」
-/
def check_266a91480f88_23 := review .obligation 6
theorem rule_266a91480f88_23 (xs : List Item) :
    check_266a91480f88_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_266a91480f88_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_266a91480f88_23 (List.replicate 6 .yes) = .clear := by decide
example : check_266a91480f88_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_266a91480f88_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文
第十一条　佛宫寺释迦塔的保护范围核心区为佛宫寺现有围墙以内。
在佛宫寺释迦塔的保护范围核心区内，禁止下列行为：
（一）随意丢弃果皮、纸屑等垃圾；
（二）携带明火，吸烟；
（三）燃香焚表；
（四）涂污、刻划、损坏文物；
（五）擅自移动、破坏佛宫寺释迦塔的保护标志；
（六）擅自修复、复制、拓印、拍摄佛宫寺释迦塔的石刻、彩塑、壁画等；
（七）法律、法规禁止的其他行为。
在佛宫寺释迦塔文物保护范围内不得进行任何与考古、文物保护措施无关的建设工程，不得进行任何影响佛宫寺释迦塔文物本体及其环境的安全性、完整性的活动。
分项禁止 · 「在佛宫寺释迦塔的保护范围核心区内，禁止下列行为：」
-/
def check_f3dfb5f6dd55_11 := review .prohibition 7
theorem rule_f3dfb5f6dd55_11 (xs : List Item) :
    check_f3dfb5f6dd55_11 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_f3dfb5f6dd55_11 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_f3dfb5f6dd55_11 (List.replicate 7 .no) = .clear := by decide
example : check_f3dfb5f6dd55_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_f3dfb5f6dd55_11 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文
第二条　本市行政区域内扬尘污染防治及其监督管理活动，适用本条例。
本条例所称扬尘污染，是指矿山开采、建设工程施工、建（构）筑物拆除、物料运输与堆存等活动以及因土地裸露产生的粉尘颗粒对大气环境造成的污染。
地域和事项 · 「本市行政区域内扬尘污染防治及其监督管理活动，适用本条例。」
-/
def domain_3aa44e4adc25_2 : Domain := ⟨"山西省", "朔州市", "扬尘污染防治及其监督管理活动", false⟩
def check_3aa44e4adc25_2 := route domain_3aa44e4adc25_2
theorem rule_3aa44e4adc25_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3aa44e4adc25_2 p c fact other = .included ↔ territory domain_3aa44e4adc25_2 p c ∧
    fact domain_3aa44e4adc25_2.subject = .yes ∧ (domain_3aa44e4adc25_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3aa44e4adc25_2 p c fact other
example : check_3aa44e4adc25_2 "山西省" "朔州市" (fun _ => .yes) .no = .included := by decide
example : check_3aa44e4adc25_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3aa44e4adc25_2 "山西省" "朔州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第三条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_6584c37034c1_3 : Domain := ⟨"山西省", "朔州市", "的文明行为促进及其相关工作", false⟩
def check_6584c37034c1_3 := route domain_6584c37034c1_3
theorem rule_6584c37034c1_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6584c37034c1_3 p c fact other = .included ↔ territory domain_6584c37034c1_3 p c ∧
    fact domain_6584c37034c1_3.subject = .yes ∧ (domain_6584c37034c1_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_6584c37034c1_3 p c fact other
example : check_6584c37034c1_3 "山西省" "朔州市" (fun _ => .yes) .no = .included := by decide
example : check_6584c37034c1_3 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6584c37034c1_3 "山西省" "朔州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第九条　在公共环境卫生方面，应当遵守下列文明行为规范：
（一）维护公共场所干净、整洁；
（二）在非禁止吸烟场所吸烟时避开他人；
（三）文明如厕，及时冲洗，自觉保持清洁卫生；
（四）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时自觉佩戴口罩；
（五）患有传染病时，主动配合相关检验、隔离治疗等措施，如实提供有关情况；
（六）应当遵守的其他维护公共环境卫生方面的文明行为规范。
分项义务 · 「在公共环境卫生方面，应当遵守下列文明行为规范：」
-/
def check_6584c37034c1_9 := review .obligation 6
theorem rule_6584c37034c1_9 (xs : List Item) :
    check_6584c37034c1_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6584c37034c1_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6584c37034c1_9 (List.replicate 6 .yes) = .clear := by decide
example : check_6584c37034c1_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_6584c37034c1_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第十条　在公共场所秩序方面，应当遵守下列文明行为规范：
（一）遵守公共礼仪，在公共场合衣着得体，言谈举止文明；
（二）等候服务依次排队，有序礼让；
（三）乘坐电梯先下后上，上下楼梯靠右侧通行；
（四）娱乐、健身时合理使用场地、设施、设备，避免干扰他人；
（五）在纪念馆、图书馆、博物馆、文化馆、体育馆、科技馆、美术馆、影剧院等公共场所，遵守场所管理规定、秩序和礼仪规范；
（六）应当遵守的其他维护公共场所秩序方面的文明行为规范。
分项义务 · 「在公共场所秩序方面，应当遵守下列文明行为规范：」
-/
def check_6584c37034c1_10 := review .obligation 6
theorem rule_6584c37034c1_10 (xs : List Item) :
    check_6584c37034c1_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6584c37034c1_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6584c37034c1_10 (List.replicate 6 .yes) = .clear := by decide
example : check_6584c37034c1_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_6584c37034c1_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第十一条　在交通安全秩序方面，应当遵守下列文明行为规范：
（一）机动车在通过没有交通信号灯的路口、斑马线时，礼让、避让行人；
（二）乘坐公共交通工具时，先下后上，主动为老、幼、病、残、孕和怀抱婴儿的乘客让座，维护驾驶员安全驾驶；
（三）爱护互联网共享车辆，规范有序使用和停放；
（四）驾驶车辆低速通过积水路段，防止积水溅污他人；
（五）车辆上下乘客时规范停靠；
（六）机动车驾驶人及乘车人下车时，主动观察车辆侧方和后方通行状况，避免妨碍他人通行；
（七）驾驶机动车规范使用灯光和喇叭；
（八）驾驶机动车主动避让执行紧急任务的警车、消防车、救护车、工程抢险车等特种车辆；
（九）应当遵守的其他维护交通安全秩序方面的文明行为规范。
分项义务 · 「在交通安全秩序方面，应当遵守下列文明行为规范：」
-/
def check_6584c37034c1_11 := review .obligation 9
theorem rule_6584c37034c1_11 (xs : List Item) :
    check_6584c37034c1_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_6584c37034c1_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_6584c37034c1_11 (List.replicate 9 .yes) = .clear := by decide
example : check_6584c37034c1_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_6584c37034c1_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第十二条　在文明旅游方面，应当遵守下列文明行为规范：
（一）尊重当地风俗习惯；
（二）遵守景区景点秩序，服从管理；
（三）爱护文物古迹；
（四）爱护景区景点公共设施、花草树木，维护景区环境；
（五）应当遵守的其他文明旅游方面的文明行为规范。
分项义务 · 「在文明旅游方面，应当遵守下列文明行为规范：」
-/
def check_6584c37034c1_12 := review .obligation 5
theorem rule_6584c37034c1_12 (xs : List Item) :
    check_6584c37034c1_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6584c37034c1_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6584c37034c1_12 (List.replicate 5 .yes) = .clear := by decide
example : check_6584c37034c1_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_6584c37034c1_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第十三条　在文明观赏方面，应当遵守下列文明行为规范：
（一）观看体育比赛、文艺演出时，尊重运动员、教练员、裁判员、演职人员和其他观众，文明喝彩助威；
（二）爱护场馆设施、展品，遵守关于拍照、录音、录像的规定；
（三）离开时随身带走垃圾；
（四）应当遵守的其他文明观赏方面的文明行为规范。
分项义务 · 「在文明观赏方面，应当遵守下列文明行为规范：」
-/
def check_6584c37034c1_13 := review .obligation 4
theorem rule_6584c37034c1_13 (xs : List Item) :
    check_6584c37034c1_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6584c37034c1_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6584c37034c1_13 (List.replicate 4 .yes) = .clear := by decide
example : check_6584c37034c1_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_6584c37034c1_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第十四条　在网络文明方面，应当遵守下列文明行为规范：
（一）弘扬正能量，争做新时代好网民；
（二）文明互动，理性表达，不发表侮辱、诽谤、威胁他人的言论；
（三）拒绝网络暴力，保护个人隐私；
（四）抵制网络谣言和不良信息，不造谣、不信谣、不传谣；
（五）尊重他人原创版权，杜绝侵权行为；
（六）应当遵守的其他维护网络文明方面的文明行为规范。
分项义务 · 「在网络文明方面，应当遵守下列文明行为规范：」
-/
def check_6584c37034c1_14 := review .obligation 6
theorem rule_6584c37034c1_14 (xs : List Item) :
    check_6584c37034c1_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6584c37034c1_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6584c37034c1_14 (List.replicate 6 .yes) = .clear := by decide
example : check_6584c37034c1_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_6584c37034c1_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第十五条　在绿色环保、健康生活方面，应当遵守下列文明行为规范：
（一）节约水、电、气等公共资源；
（二）爱护园林绿化及其设施，自觉遵守园林、公园、广场等公共场所管理规定；
（三）按需点餐，餐后主动打包，避免和杜绝浪费现象的发生；
（四）应当遵守的其他维护绿色环保、健康生活方面的文明行为规范。
分项义务 · 「在绿色环保、健康生活方面，应当遵守下列文明行为规范：」
-/
def check_6584c37034c1_15 := review .obligation 4
theorem rule_6584c37034c1_15 (xs : List Item) :
    check_6584c37034c1_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6584c37034c1_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6584c37034c1_15 (List.replicate 4 .yes) = .clear := by decide
example : check_6584c37034c1_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_6584c37034c1_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文
第二条　本市行政区域内桑干河流域的生态修复与保护及其监督管理等活动，适用本条例。
本条例所称桑干河流域，是指桑干河干流、支流和水库形成的集水区域所涉及的朔城区、平鲁区、怀仁市、山阴县、应县、右玉县的相关行政区域。
地域和事项 · 「本市行政区域内桑干河流域的生态修复与保护及其监督管理等活动，适用本条例。」
-/
def domain_adbd0f335c7d_2 : Domain := ⟨"山西省", "朔州市", "桑干河流域的生态修复与保护及其监督管理等活动", false⟩
def check_adbd0f335c7d_2 := route domain_adbd0f335c7d_2
theorem rule_adbd0f335c7d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_adbd0f335c7d_2 p c fact other = .included ↔ territory domain_adbd0f335c7d_2 p c ∧
    fact domain_adbd0f335c7d_2.subject = .yes ∧ (domain_adbd0f335c7d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_adbd0f335c7d_2 p c fact other
example : check_adbd0f335c7d_2 "山西省" "朔州市" (fun _ => .yes) .no = .included := by decide
example : check_adbd0f335c7d_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_adbd0f335c7d_2 "山西省" "朔州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文
第二条　本市行政区域内电动自行车的生产、销售、登记、道路通行及其消防安全等相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、登记、道路通行及其消防安全等相关管理活动，适用本条例。」
-/
def domain_1ccf96265737_2 : Domain := ⟨"山西省", "朔州市", "电动自行车的生产、销售、登记、道路通行及其消防安全等相关管理活动", false⟩
def check_1ccf96265737_2 := route domain_1ccf96265737_2
theorem rule_1ccf96265737_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1ccf96265737_2 p c fact other = .included ↔ territory domain_1ccf96265737_2 p c ∧
    fact domain_1ccf96265737_2.subject = .yes ∧ (domain_1ccf96265737_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1ccf96265737_2 p c fact other
example : check_1ccf96265737_2 "山西省" "朔州市" (fun _ => .yes) .no = .included := by decide
example : check_1ccf96265737_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1ccf96265737_2 "山西省" "朔州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文
第十一条　任何单位和个人不得有下列行为：
（一）拼装电动自行车；
（二）在电动自行车上改装动力装置、改动电动自行车限速装置；
（三）在电动自行车上搭篷、安装挂架、加装或者改装座位（儿童座椅除外）等改变电动自行车外形结构；
（四）在电动自行车上安装高分贝喇叭、音响等设备；
（五）销售拼装、加装、改装的电动自行车。
分项禁止 · 「任何单位和个人不得有下列行为：」
-/
def check_1ccf96265737_11 := review .prohibition 5
theorem rule_1ccf96265737_11 (xs : List Item) :
    check_1ccf96265737_11 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_1ccf96265737_11 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_1ccf96265737_11 (List.replicate 5 .no) = .clear := by decide
example : check_1ccf96265737_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_1ccf96265737_11 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文
第二十四条　驾驶电动自行车，应当遵守下列规定：
（一）驾驶人应当年满16周岁；
（二）按照规定安装号牌和随车携带行驶证；
（三）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥或者交通协管人员引导；
（四）在路段上横过机动车道，应当下车推行；有人行横道或者行人过街设施的，应当从人行横道或者行人过街设施通过；没有人行横道、没有行人过街设施，在确认安全后直行通过；
（五）在非机动车道内行驶；没有非机动车道的，靠车行道右侧行驶；
（六）行驶受阻不能正常行驶时，在可以通行和确保安全的情况下，可临时借用相邻的车道行驶，待行车道正常后应当立即返回规定行驶的车道；
（七）成年人驾驶电动自行车可以搭载一名12周岁以下儿童；年满16周岁的未成年人驾驶电动自行车不得搭载人员；
（八）电动自行车载物，高度从地面起不得超过1.5米，宽度左右各不得超出车把0.15米，长度前端不得超出车轮，后端不得超出车身0.3米；
（九）法律法规规定的其他应当遵守的规定。
分项义务 · 「驾驶电动自行车，应当遵守下列规定：」
-/
def check_1ccf96265737_24 := review .obligation 9
theorem rule_1ccf96265737_24 (xs : List Item) :
    check_1ccf96265737_24 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1ccf96265737_24 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1ccf96265737_24 (List.replicate 9 .yes) = .clear := by decide
example : check_1ccf96265737_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_1ccf96265737_24 (List.replicate 8 .no) = .wrongCount := by decide

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文
第十四条　神头泉域重点保护区为：北部以担水沟断层为界，该断层位于洪涛山前，长约32米，为一走向近东西的导水断层，上盘为第四系松散层，下盘为奥陶系灰岩，自西向东由耿庄-神西-耿庄断层与马邑断层交汇处，长约11.5千米。东部以马邑断层为界，为一走向北北东的阶梯状阻水断层组。自北向南由上述两断层交汇处-小泊泉-郭家窑，长约4.5千米。西部以规划的城市大型供水水源地-耿庄水源地以西为界。自西向南由担水沟-耿庄，长约3.0千米。南部以神头二电厂南部为界。自西向东由耿庄-安庄南-神头电厂南-郭家窑，长约12千米。重点保护区面积50平方千米，包括神头泉群、神头电厂水源地、耿庄水源地及神头电厂。
在神头泉域重点保护区内，禁止下列行为：
（一）擅自挖泉、截流、引水、开采地下水；
（二）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（三）将已污染含水层与未污染含水层的地下水混合开采；
（四）倾倒、排放、堆放工业废渣、城镇垃圾和其他废弃物；
（五）倾倒、排放工业废水、生活污水；
（六）采煤、开矿、开山采石；
（七）擅自在泉水出露带从事餐饮服务、畜禽水产养殖等经营活动；
（八）擅自在泉水出露带设置旅游娱乐等设施；
（九）法律、法规禁止从事的其他行为。
前款第二项规定的建设项目，属于国家、省大型建设项目和重点工程因地形原因无法避让，或者重要民生工程确需经过或者进入泉域重点保护区，经专家充分论证采取严格保护措施后不会对泉域水资源造成污染和影响，由省人民政府水行政主管部门决定批准的除外。
分项禁止 · 「在神头泉域重点保护区内，禁止下列行为：」
-/
def check_06ea2ab4fc2d_14 := review .prohibition 9
theorem rule_06ea2ab4fc2d_14 (xs : List Item) :
    check_06ea2ab4fc2d_14 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_06ea2ab4fc2d_14 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_06ea2ab4fc2d_14 (List.replicate 9 .no) = .clear := by decide
example : check_06ea2ab4fc2d_14 (List.replicate 9 .unknown) = .pending := by decide
example : check_06ea2ab4fc2d_14 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文
第十五条　在神头泉域范围内，应当遵守下列规定：
（一）控制开采岩溶地下水；
（二）控制利用孔隙裂隙地下水；
（三）限制新建、改建、扩建高耗水的建设项目；
（四）不得利用河道、渗坑、渗井、废弃钻孔、裂隙等排放工业废水、生活污水，倾倒污物、废渣和生活垃圾；
（五）法律、法规的其他规定。
分项义务 · 「在神头泉域范围内，应当遵守下列规定：」
-/
def check_06ea2ab4fc2d_15 := review .obligation 5
theorem rule_06ea2ab4fc2d_15 (xs : List Item) :
    check_06ea2ab4fc2d_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_06ea2ab4fc2d_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_06ea2ab4fc2d_15 (List.replicate 5 .yes) = .clear := by decide
example : check_06ea2ab4fc2d_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_06ea2ab4fc2d_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文
第二条　本市行政区域内长城及古堡的保护、管理、研究、利用等活动，适用本条例。
本条例所称长城，包括长城的墙体、城堡、关隘、烽火台、敌楼、壕堑等；本条例所称古堡，是指历史上形成的军堡、民堡、商堡。
地域和事项 · 「本市行政区域内长城及古堡的保护、管理、研究、利用等活动，适用本条例。」
-/
def domain_daef48505913_2 : Domain := ⟨"山西省", "朔州市", "长城及古堡的保护、管理、研究、利用等活动", false⟩
def check_daef48505913_2 := route domain_daef48505913_2
theorem rule_daef48505913_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_daef48505913_2 p c fact other = .included ↔ territory domain_daef48505913_2 p c ∧
    fact domain_daef48505913_2.subject = .yes ∧ (domain_daef48505913_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_daef48505913_2 p c fact other
example : check_daef48505913_2 "山西省" "朔州市" (fun _ => .yes) .no = .included := by decide
example : check_daef48505913_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_daef48505913_2 "山西省" "朔州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文
第十五条　在饮用水水源二级保护区内，除本条例第十四条规定的情形外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目或者其他设施；
（二）影响水源补给的活动以及与饮用水供水无关的勘查、开采活动；
（三）丢弃农药、农药包装物或者清洗施药器械；
（四）倾倒、堆放、储存危险化学品和有毒有害废弃物；
（五）建设工业固体废物、粪便和易溶、有毒有害废弃物的贮存、处置的设施、场所和生活垃圾堆放场、填埋场、转运站；
（六）建设畜禽养殖场、养殖小区或者从事其他污染水源的养殖；
（七）采矿、采石（砂）、经营性取土；
（八）建立墓地或者掩埋、弃置动物尸体；
（九）未做防渗漏处理输送污水的沟渠、坑塘、输油（气）管道等穿越保护区；
（十）其他可能污染饮用水水源二级保护区的行为。
对已建成的排放污染物的建设项目，由市、县（市、区）人民政府责令限期拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，除本条例第十四条规定的情形外，还禁止下列行为：」
-/
def check_98f323d8612d_15 := review .prohibition 10
theorem rule_98f323d8612d_15 (xs : List Item) :
    check_98f323d8612d_15 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_98f323d8612d_15 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_98f323d8612d_15 (List.replicate 10 .no) = .clear := by decide
example : check_98f323d8612d_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_98f323d8612d_15 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文
第十六条　在饮用水水源一级保护区内，除本条例第十四条、第十五条规定的情形外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）倾倒、堆放工业废渣、废液、垃圾、粪便、油类和其他有害废弃物；
（三）从事农牧业活动；
（四）从事网箱养殖、垂钓、放生、旅游、游泳、水上训练或者其他可能污染饮用水水体的活动；
（五）输送污水的沟渠、管道及输油管道穿越；
（六）设置旅游、娱乐设施或者餐饮服务项目；
（七）其他可能污染饮用水水源一级保护区的行为。
对已经建成的与供水设施和保护水源无关的建设项目，由市、县（市、区）人民政府责令限期拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除本条例第十四条、第十五条规定的情形外，还禁止下列行为：」
-/
def check_98f323d8612d_16 := review .prohibition 7
theorem rule_98f323d8612d_16 (xs : List Item) :
    check_98f323d8612d_16 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_98f323d8612d_16 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_98f323d8612d_16 (List.replicate 7 .no) = .clear := by decide
example : check_98f323d8612d_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_98f323d8612d_16 (List.replicate 6 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
