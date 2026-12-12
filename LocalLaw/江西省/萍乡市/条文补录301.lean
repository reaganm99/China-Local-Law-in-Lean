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

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文
第二条　本市行政区域内企业科技创新促进工作及相关活动，适用本条例。
地域和事项 · 「本市行政区域内企业科技创新促进工作及相关活动，适用本条例。」
-/
def domain_4d6c492a59f3_2 : Domain := ⟨"江西省", "萍乡市", "企业科技创新促进工作及相关活动", false⟩
def check_4d6c492a59f3_2 := route domain_4d6c492a59f3_2
theorem rule_4d6c492a59f3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d6c492a59f3_2 p c fact other = .included ↔ territory domain_4d6c492a59f3_2 p c ∧
    fact domain_4d6c492a59f3_2.subject = .yes ∧ (domain_4d6c492a59f3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d6c492a59f3_2 p c fact other
example : check_4d6c492a59f3_2 "江西省" "萍乡市" (fun _ => .yes) .no = .included := by decide
example : check_4d6c492a59f3_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d6c492a59f3_2 "江西省" "萍乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第三十二条　市容环境卫生、建设等部门应当根据本部门的职责，加强对建设单位和施工单位防止扬尘责任的监督管理。
建设单位和施工单位应当履行下列义务：
（一）在施工工地公示扬尘污染防治措施、负责人、扬尘监督管理主管部门等信息；
（二）实行封闭施工，施工现场应当按照相关规范设置围挡（墙）及其符合城市容貌标准的公益广告，高层建筑应当使用密目式立网；
（三）及时清运工程渣土、建筑垃圾，确需在场地内临时堆存的，应当采用密闭式防尘网遮盖，市政设施小型维修临时开挖产生的渣土、垃圾，应当袋装清运；
（四）保持工地进出道路硬化，设置车辆冲洗平台，保持进出车辆整洁、干净；
（五）配备防风、喷淋等降尘设备，合理设置排污设施，不得将渣土、泥浆等废弃物直接排入城镇排水管网；
（六）工程竣工后应当及时拆除施工临时设施，清理和平整场地，修复因施工损坏的周边市政公用设施、绿地等；
（七）在城市规划区运输和处置建筑垃圾，应当经市容环境卫生主管部门同意，并按指定的时间、线路清运，倾倒到指定的消纳场所。
对暂时不能开工的建设用地的裸露地面，应当进行覆盖；超过三个月的，应当设置围挡，并进行绿化、铺装或者遮盖。
分项义务 · 「建设单位和施工单位应当履行下列义务：」
-/
def check_8af785fc3947_32 := review .obligation 7
theorem rule_8af785fc3947_32 (xs : List Item) :
    check_8af785fc3947_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8af785fc3947_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8af785fc3947_32 (List.replicate 7 .yes) = .clear := by decide
example : check_8af785fc3947_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_8af785fc3947_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文
第十六条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目，改建建设项目增加排污量；
（二）使用剧毒、高毒和高残留农药；
（三）使用炸鱼、毒鱼、电鱼等禁用的捕捞方法、禁用的渔具捕杀各种水生动物；
（四）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物；
（五）随意弃置动物尸体；
（六）进行人工增殖放流时，向水体投放不符合生态要求的水生生物物种；
（七）设置畜禽养殖场、养殖小区；
（八）破坏水源涵养林、护岸林、与水源保护相关植被的活动；
（九）法律、法规规定的其他禁止行为。
准保护区内禁止的行为，在一级保护区和二级保护区内同时禁止。
分项禁止 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_14375d131758_16 := review .prohibition 9
theorem rule_14375d131758_16 (xs : List Item) :
    check_14375d131758_16 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_14375d131758_16 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_14375d131758_16 (List.replicate 9 .no) = .clear := by decide
example : check_14375d131758_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_14375d131758_16 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文
第十七条　在饮用水水源二级保护区内，禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）未按照规定采取防止污染饮用水水体措施从事网箱养殖、旅游、餐饮、洗车等活动；
（四）法律、法规规定的其他禁止行为。
二级保护区内禁止的行为，在一级保护区内同时禁止。
分项禁止 · 「在饮用水水源二级保护区内，禁止下列行为：」
-/
def check_14375d131758_17 := review .prohibition 4
theorem rule_14375d131758_17 (xs : List Item) :
    check_14375d131758_17 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_14375d131758_17 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_14375d131758_17 (List.replicate 4 .no) = .clear := by decide
example : check_14375d131758_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_14375d131758_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文
第二条　本市行政区域内的文明行为促进活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规的规定，践行社会主义核心价值观，符合社会主义道德要求和公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进活动，适用本条例。」
-/
def domain_2555d66fe92e_2 : Domain := ⟨"江西省", "萍乡市", "的文明行为促进活动", false⟩
def check_2555d66fe92e_2 := route domain_2555d66fe92e_2
theorem rule_2555d66fe92e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2555d66fe92e_2 p c fact other = .included ↔ territory domain_2555d66fe92e_2 p c ∧
    fact domain_2555d66fe92e_2.subject = .yes ∧ (domain_2555d66fe92e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2555d66fe92e_2 p c fact other
example : check_2555d66fe92e_2 "江西省" "萍乡市" (fun _ => .yes) .no = .included := by decide
example : check_2555d66fe92e_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2555d66fe92e_2 "江西省" "萍乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文
第十一条　在维护公共环境卫生方面，应当遵守下列文明行为规范：
（一）绿色低碳生活；
（二）不在禁止区域和时段燃放烟花爆竹；
（三）爱护花草树木，不破坏草坪、绿篱、花卉、树木、植被等公共绿地和绿化设施；
（四）不食用野生动物，不非法买卖野生动物及其制品；
（五）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时主动佩戴口罩；
（六）其他维护公共环境卫生的文明行为规范。
分项义务 · 「在维护公共环境卫生方面，应当遵守下列文明行为规范：」
-/
def check_2555d66fe92e_11 := review .obligation 6
theorem rule_2555d66fe92e_11 (xs : List Item) :
    check_2555d66fe92e_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2555d66fe92e_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2555d66fe92e_11 (List.replicate 6 .yes) = .clear := by decide
example : check_2555d66fe92e_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_2555d66fe92e_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文
第十二条　在维护交通安全秩序方面，应当遵守下列文明行为规范：
（一）驾驶机动车、非机动车，按照道路标志、标线行驶，不插队，不逆行；
（二）驾驶机动车时不使用电话和上网；
（三）机动车、非机动车、行人主动避让应急车辆；
（四）不干扰驾驶员安全驾驶；
（五）爱护共享交通工具及相关设施，使用后在规定地点有序停放；
（六）其他维护交通安全秩序的文明行为规范。
分项义务 · 「在维护交通安全秩序方面，应当遵守下列文明行为规范：」
-/
def check_2555d66fe92e_12 := review .obligation 6
theorem rule_2555d66fe92e_12 (xs : List Item) :
    check_2555d66fe92e_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2555d66fe92e_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2555d66fe92e_12 (List.replicate 6 .yes) = .clear := by decide
example : check_2555d66fe92e_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_2555d66fe92e_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文
第十三条　在维护社区和谐方面，应当遵守下列文明行为规范：
（一）有序停放车辆，不妨碍其他车辆和人员通行，不堵塞他人车库门，不占用他人停车位；
（二）家庭聚会娱乐、房屋装修等不影响他人正常生活；
（三）不违反规定饲养家禽、家畜和宠物；
（四）其他维护社区和谐文明的行为规范。
分项义务 · 「在维护社区和谐方面，应当遵守下列文明行为规范：」
-/
def check_2555d66fe92e_13 := review .obligation 4
theorem rule_2555d66fe92e_13 (xs : List Item) :
    check_2555d66fe92e_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2555d66fe92e_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2555d66fe92e_13 (List.replicate 4 .yes) = .clear := by decide
example : check_2555d66fe92e_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_2555d66fe92e_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文
第十四条　在维护乡村文明方面，应当遵守下列文明行为规范：
（一）保持街道、院落整洁；
（二）家禽家畜集中圈养，及时清理粪便；
（三）不在公路上打场晒粮、堆放杂物；
（四）不违反规定垂钓、用电或者用药捕鱼；
（五）不违反规定建造坟墓；
（六）其他维护乡村文明规范的行为规范。
分项义务 · 「在维护乡村文明方面，应当遵守下列文明行为规范：」
-/
def check_2555d66fe92e_14 := review .obligation 6
theorem rule_2555d66fe92e_14 (xs : List Item) :
    check_2555d66fe92e_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2555d66fe92e_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2555d66fe92e_14 (List.replicate 6 .yes) = .clear := by decide
example : check_2555d66fe92e_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_2555d66fe92e_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文
第十五条　在维护网络文明方面，应当遵守下列文明行为规范：
（一）自觉维护网络安全和秩序，文明上网，诚信用网，理性表达，有序参与； 
（二）自觉抵制网络谣言和不良信息，不编造、发布和传播虚假、低俗、淫秽、暴力信息； 
（三）不泄露他人隐私和个人信息；
（四）其他维护网络文明的行为规范。
分项义务 · 「在维护网络文明方面，应当遵守下列文明行为规范：」
-/
def check_2555d66fe92e_15 := review .obligation 4
theorem rule_2555d66fe92e_15 (xs : List Item) :
    check_2555d66fe92e_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2555d66fe92e_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2555d66fe92e_15 (List.replicate 4 .yes) = .clear := by decide
example : check_2555d66fe92e_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_2555d66fe92e_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《萍乡市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150
原文
第二条　本市行政区域内烟花爆竹的燃放管理，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹的燃放管理，适用本条例。」
-/
def domain_ffe1cc57d4f3_2 : Domain := ⟨"江西省", "萍乡市", "烟花爆竹的燃放管理", false⟩
def check_ffe1cc57d4f3_2 := route domain_ffe1cc57d4f3_2
theorem rule_ffe1cc57d4f3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ffe1cc57d4f3_2 p c fact other = .included ↔ territory domain_ffe1cc57d4f3_2 p c ∧
    fact domain_ffe1cc57d4f3_2.subject = .yes ∧ (domain_ffe1cc57d4f3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ffe1cc57d4f3_2 p c fact other
example : check_ffe1cc57d4f3_2 "江西省" "萍乡市" (fun _ => .yes) .no = .included := by decide
example : check_ffe1cc57d4f3_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ffe1cc57d4f3_2 "江西省" "萍乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文
第二十六条　餐饮行业燃气用户除遵守本条例第二十五条规定外，还应当遵守下列规定：
（一）不得在地下室、人员密集场所的用餐区、城区范围内建筑面积三百平方米以上餐饮场所的厨房等不具备安全条件的场所使用瓶装燃气；
（二）使用瓶装燃气应当与燃气经营者签订安全供气合同，并留存购气凭证；
（三）安装燃气泄漏报警装置，配备干粉灭火器等能保证正常使用的消防器材；
（四）定期进行燃气安全检查，做好检查记录，并制定燃气安全应急处置方案。
分项义务 · 「餐饮行业燃气用户除遵守本条例第二十五条规定外，还应当遵守下列规定：」
-/
def check_481862debaf4_26 := review .obligation 4
theorem rule_481862debaf4_26 (xs : List Item) :
    check_481862debaf4_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_481862debaf4_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_481862debaf4_26 (List.replicate 4 .yes) = .clear := by decide
example : check_481862debaf4_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_481862debaf4_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文
第二条　本市行政区域内的爱国卫生工作及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内的爱国卫生工作及其监督管理，适用本条例。」
-/
def domain_76e8e76704ba_2 : Domain := ⟨"江西省", "萍乡市", "的爱国卫生工作及其监督管理", false⟩
def check_76e8e76704ba_2 := route domain_76e8e76704ba_2
theorem rule_76e8e76704ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76e8e76704ba_2 p c fact other = .included ↔ territory domain_76e8e76704ba_2 p c ∧
    fact domain_76e8e76704ba_2.subject = .yes ∧ (domain_76e8e76704ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_76e8e76704ba_2 p c fact other
example : check_76e8e76704ba_2 "江西省" "萍乡市" (fun _ => .yes) .no = .included := by decide
example : check_76e8e76704ba_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76e8e76704ba_2 "江西省" "萍乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文
第二条　在本市行政区域内开展萍水河—渌水流域协同保护工作，适用本条例。
地域和事项 · 「在本市行政区域内开展萍水河—渌水流域协同保护工作，适用本条例。」
-/
def domain_b17670554fed_2 : Domain := ⟨"江西省", "萍乡市", "开展萍水河—渌水流域协同保护工作", false⟩
def check_b17670554fed_2 := route domain_b17670554fed_2
theorem rule_b17670554fed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b17670554fed_2 p c fact other = .included ↔ territory domain_b17670554fed_2 p c ∧
    fact domain_b17670554fed_2.subject = .yes ∧ (domain_b17670554fed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b17670554fed_2 p c fact other
example : check_b17670554fed_2 "江西省" "萍乡市" (fun _ => .yes) .no = .included := by decide
example : check_b17670554fed_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b17670554fed_2 "江西省" "萍乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文
第二条　本市行政区域内从事雷电灾害防御活动，适用本条例。
本条例所称雷电灾害防御，是指防御和减轻雷电灾害的活动，包括雷电和雷电灾害的研究、监测、预报预警、防护、风险评估、安全检查和雷电灾害防御知识宣传教育以及雷电灾害的调查、鉴定等。
地域和事项 · 「本市行政区域内从事雷电灾害防御活动，适用本条例。」
-/
def domain_b44bc086ec0b_2 : Domain := ⟨"江西省", "萍乡市", "从事雷电灾害防御活动", false⟩
def check_b44bc086ec0b_2 := route domain_b44bc086ec0b_2
theorem rule_b44bc086ec0b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b44bc086ec0b_2 p c fact other = .included ↔ territory domain_b44bc086ec0b_2 p c ∧
    fact domain_b44bc086ec0b_2.subject = .yes ∧ (domain_b44bc086ec0b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b44bc086ec0b_2 p c fact other
example : check_b44bc086ec0b_2 "江西省" "萍乡市" (fun _ => .yes) .no = .included := by decide
example : check_b44bc086ec0b_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b44bc086ec0b_2 "江西省" "萍乡市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
