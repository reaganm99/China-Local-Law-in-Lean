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

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文
第二条　本办法适用于本市行政区域内在宅基地上新建、改建、扩建、翻建的农村自建房屋的质量和监督管理。
地域和事项 · 「本办法适用于本市行政区域内在宅基地上新建、改建、扩建、翻建的农村自建房屋的质量和监督管理。」
-/
def domain_853157b2be41_2 : Domain := ⟨"山西省", "阳泉市", "在宅基地上新建、改建、扩建、翻建的农村自建房屋的质量和监督管理", false⟩
def check_853157b2be41_2 := route domain_853157b2be41_2
theorem rule_853157b2be41_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_853157b2be41_2 p c fact other = .included ↔ territory domain_853157b2be41_2 p c ∧
    fact domain_853157b2be41_2.subject = .yes ∧ (domain_853157b2be41_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_853157b2be41_2 p c fact other
example : check_853157b2be41_2 "山西省" "阳泉市" (fun _ => .yes) .no = .included := by decide
example : check_853157b2be41_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_853157b2be41_2 "山西省" "阳泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文
第二条　本市行政区域内从事城市供水、使用城市供水、城市节约用水及其相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内从事城市供水、使用城市供水、城市节约用水及其相关监督管理活动，适用本条例。」
-/
def domain_f00cbfab531b_2 : Domain := ⟨"山西省", "阳泉市", "从事城市供水、使用城市供水、城市节约用水及其相关监督管理活动", false⟩
def check_f00cbfab531b_2 := route domain_f00cbfab531b_2
theorem rule_f00cbfab531b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f00cbfab531b_2 p c fact other = .included ↔ territory domain_f00cbfab531b_2 p c ∧
    fact domain_f00cbfab531b_2.subject = .yes ∧ (domain_f00cbfab531b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f00cbfab531b_2 p c fact other
example : check_f00cbfab531b_2 "山西省" "阳泉市" (fun _ => .yes) .no = .included := by decide
example : check_f00cbfab531b_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f00cbfab531b_2 "山西省" "阳泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文
第二十二条　任何单位和个人不得实施下列行为：
（一）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接；
（二）擅自将自建设施供水管网系统与城市公共供水管网系统连接；
（三）在城市公共供水管道上直接装泵抽水；
（四）盗用或者转供城市公共供水；
（五）擅自改变用水性质；
（六）擅自改装、拆除或者迁移城市供水设施；
（七）擅自改装或者故意损坏用水计量设施；
（八）阻碍抄表计量；
（九）法律、法规规定的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_f00cbfab531b_22 := review .prohibition 9
theorem rule_f00cbfab531b_22 (xs : List Item) :
    check_f00cbfab531b_22 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_f00cbfab531b_22 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_f00cbfab531b_22 (List.replicate 9 .no) = .clear := by decide
example : check_f00cbfab531b_22 (List.replicate 9 .unknown) = .pending := by decide
example : check_f00cbfab531b_22 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文
第二条　本条例适用于本市行政区域内城市绿化的规划、建设、保护和管理。
地域和事项 · 「本条例适用于本市行政区域内城市绿化的规划、建设、保护和管理。」
-/
def domain_6b9dbf899700_2 : Domain := ⟨"山西省", "阳泉市", "城市绿化的规划、建设、保护和管理", false⟩
def check_6b9dbf899700_2 := route domain_6b9dbf899700_2
theorem rule_6b9dbf899700_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b9dbf899700_2 p c fact other = .included ↔ territory domain_6b9dbf899700_2 p c ∧
    fact domain_6b9dbf899700_2.subject = .yes ∧ (domain_6b9dbf899700_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b9dbf899700_2 p c fact other
example : check_6b9dbf899700_2 "山西省" "阳泉市" (fun _ => .yes) .no = .included := by decide
example : check_6b9dbf899700_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b9dbf899700_2 "山西省" "阳泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文
第十四条　城市规划区内工程建设项目配套绿化工程设计方案（含工程建设项目绿化用地面积）按照基本建设程序审批时，应当有城市绿化行政主管部门参加审查。
申请配套绿化工程设计方案审查时，应当提交下列材料：
（一）申请表；
（二）设计单位的《风景园林工程设计资质证书》；
（三）绿化工程设计方案；
（四）建设用地规划许可证和附图；
（五）项目选址意见书。
工程建设单位应当按照批准的绿化工程设计方案组织施工，不得擅自更改设计方案；确实需要更改时，应当经原批准机关审批，但不得减少绿化面积和降低绿化标准。
分项义务 · 「申请配套绿化工程设计方案审查时，应当提交下列材料：」
-/
def check_6b9dbf899700_14 := review .obligation 5
theorem rule_6b9dbf899700_14 (xs : List Item) :
    check_6b9dbf899700_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6b9dbf899700_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6b9dbf899700_14 (List.replicate 5 .yes) = .clear := by decide
example : check_6b9dbf899700_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_6b9dbf899700_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文
第三十条　任何单位和个人未经批准不得砍伐或者移植树木。
有下列情形之一的，经市、县（区）行政审批服务管理部门批准可以砍伐：
（一）严重影响居住安全，且无移植价值的；
（二）妨碍交通、对人身安全或者其他设施构成威胁，且无移植价值的；
（三）发生检疫性病虫害的；
（四）树龄、树容已达到更新期的；
（五）因抢险救灾或者处理突发事件确实需要的；
（六）因树木生长抚育需要，且无移植价值的。
有下列情形之一的，经市、县（区）行政审批服务管理部门批准可以移植：
严重影响居住安全的；
对人身安全或者其他设施构成威胁的；
因城市建设或者其他特殊需要的。
列举情形之一 · 「有下列情形之一的，经市、县（区）行政审批服务管理部门批准可以砍伐：」
-/
def check_6b9dbf899700_30 := review .alternative 6
theorem rule_6b9dbf899700_30 (xs : List Item) :
    check_6b9dbf899700_30 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_6b9dbf899700_30 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_6b9dbf899700_30 (List.replicate 6 .no) = .clear := by decide
example : check_6b9dbf899700_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_6b9dbf899700_30 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文
第二条　本条例适用于本市行政区域内的文明行为促进及其相关工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进及其相关工作。」
-/
def domain_4a9ba984cbda_2 : Domain := ⟨"山西省", "阳泉市", "的文明行为促进及其相关工作", false⟩
def check_4a9ba984cbda_2 := route domain_4a9ba984cbda_2
theorem rule_4a9ba984cbda_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a9ba984cbda_2 p c fact other = .included ↔ territory domain_4a9ba984cbda_2 p c ∧
    fact domain_4a9ba984cbda_2.subject = .yes ∧ (domain_4a9ba984cbda_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a9ba984cbda_2 p c fact other
example : check_4a9ba984cbda_2 "山西省" "阳泉市" (fun _ => .yes) .no = .included := by decide
example : check_4a9ba984cbda_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a9ba984cbda_2 "山西省" "阳泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文
第二十一条　在维护医疗秩序方面，应当遵守下列文明行为规范：
（一）遵守各项诊疗服务制度；
（二）尊重和配合医护人员工作；
（三）通过合法途径解决医疗纠纷；
（四）其他维护医疗秩序的文明行为规范。
分项义务 · 「在维护医疗秩序方面，应当遵守下列文明行为规范：」
-/
def check_4a9ba984cbda_21 := review .obligation 4
theorem rule_4a9ba984cbda_21 (xs : List Item) :
    check_4a9ba984cbda_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4a9ba984cbda_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4a9ba984cbda_21 (List.replicate 4 .yes) = .clear := by decide
example : check_4a9ba984cbda_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_4a9ba984cbda_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文
第二十三条　旅游应当遵守下列行为规范：
（一）尊重当地风俗习惯、文化传统，尊重英雄人物和历史文化名人；
（二）爱护文物古迹、风景名胜、旅游设施；
（三）服从景区、景点工作人员引导和管理；
（四）其他维护旅游秩序的文明行为规范。
分项义务 · 「旅游应当遵守下列行为规范：」
-/
def check_4a9ba984cbda_23 := review .obligation 4
theorem rule_4a9ba984cbda_23 (xs : List Item) :
    check_4a9ba984cbda_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4a9ba984cbda_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4a9ba984cbda_23 (List.replicate 4 .yes) = .clear := by decide
example : check_4a9ba984cbda_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_4a9ba984cbda_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文
第十八条　智能网联汽车测试和示范应用主体开展示范运营活动，应当具备下列条件：
（一）具备相应的道路运输经营资质；
（二）具备与经营业务相适应并经检测合格的车辆；
（三）具有相对固定的运营线路及运营时段；
（四）测试安全员、驾驶人符合相应的道路运输从业条件；
（五）具有健全的安全生产管理制度。
示范运营主体凭经确认的示范运营安全性自我声明、有效期内的临时行驶车号牌、运营方案以及其他相关材料，向相关主管部门申请办理相关车辆营运证件。
取得前款规定的车辆营运证件的，可以利用智能网联汽车从事示范运营活动，并可以收费。依法纳入政府定价范围的收费实行政府定价或者政府指导价，其他收费实行市场调节价。收费标准应当在运营方案中载明，面向不特定对象收费的，收费标准应当向社会公示。
分项义务 · 「智能网联汽车测试和示范应用主体开展示范运营活动，应当具备下列条件：」
-/
def check_682d85304e29_18 := review .obligation 5
theorem rule_682d85304e29_18 (xs : List Item) :
    check_682d85304e29_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_682d85304e29_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_682d85304e29_18 (List.replicate 5 .yes) = .clear := by decide
example : check_682d85304e29_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_682d85304e29_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文
第十三条　从事机动车发动机、机动车污染控制装置维修的单位应当遵守下列规定：
（一）按照机动车排放污染防治的要求和有关技术规范、标准进行维修，使维修后的机动车达到规定的排放标准，并提供相应的维修服务质量保证；
（二）与交通运输主管部门联网，实时传输维修车辆的机动车号牌、车辆识别代号、排放达标维修项目等信息，记录并备份维修情况；
（三）建立完整的维修档案，并实行档案电子化管理；
（四）法律、法规规定的其他情形。
分项义务 · 「从事机动车发动机、机动车污染控制装置维修的单位应当遵守下列规定：」
-/
def check_206f65518703_13 := review .obligation 4
theorem rule_206f65518703_13 (xs : List Item) :
    check_206f65518703_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_206f65518703_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_206f65518703_13 (List.replicate 4 .yes) = .clear := by decide
example : check_206f65518703_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_206f65518703_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第二条　本条例适用于本市行政区域内的物业管理及其监督活动。
本条例所称物业管理，是指业主通过选聘物业服务人管理的方式，对物业管理区域内的建筑物、构筑物及其附属设施设备和相关场地进行维修、养护、管理，维护环境卫生以及相关秩序活动。
本条例所称物业服务人，包括物业服务企业和其他管理人。
地域和事项 · 「本条例适用于本市行政区域内的物业管理及其监督活动。」
-/
def domain_464a96bedbd1_2 : Domain := ⟨"山西省", "阳泉市", "的物业管理及其监督活动", false⟩
def check_464a96bedbd1_2 := route domain_464a96bedbd1_2
theorem rule_464a96bedbd1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_464a96bedbd1_2 p c fact other = .included ↔ territory domain_464a96bedbd1_2 p c ∧
    fact domain_464a96bedbd1_2.subject = .yes ∧ (domain_464a96bedbd1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_464a96bedbd1_2 p c fact other
example : check_464a96bedbd1_2 "山西省" "阳泉市" (fun _ => .yes) .no = .included := by decide
example : check_464a96bedbd1_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_464a96bedbd1_2 "山西省" "阳泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第十六条　业主委员会是业主大会的执行机构，由业主大会选举产生。业主委员会由五至十五人单数组成，每届任期为三至五年，可以连选连任。任期内委员出现空缺，应当及时召开业主大会补足。任期届满的三个月前，应当书面报告物业所在地街道办事处或者乡（镇）人民政府。
业主委员会执行业主大会的决定事项，并履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（四）监督管理规约的实施；
（五）法律、法规规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会执行业主大会的决定事项，并履行下列职责：」
-/
def check_464a96bedbd1_16 := review .obligation 5
theorem rule_464a96bedbd1_16 (xs : List Item) :
    check_464a96bedbd1_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_464a96bedbd1_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_464a96bedbd1_16 (List.replicate 5 .yes) = .clear := by decide
example : check_464a96bedbd1_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_464a96bedbd1_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第二十条　业主委员会委员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）转移、隐匿、毁弃或者拒绝、拖延提供物业管理活动形成的文件资料；
（三）擅自使用业主大会、业主委员会印章；
（四）索取、非法收受建设单位、物业服务人或者有利害关系业主提供的不正当利益或者报酬；
（五）泄露业主信息；
（六）组织、煽动业主进行违法活动；
（七）其他侵害业主合法权益的行为。
业主委员会委员违反前款规定的，经业主委员会会议决定暂停其委员职务，同时提请业主大会会议决定终止其委员职务，并将结果在物业管理区域内显著位置公告。
分项禁止 · 「业主委员会委员不得有下列行为：」
-/
def check_464a96bedbd1_20 := review .prohibition 7
theorem rule_464a96bedbd1_20 (xs : List Item) :
    check_464a96bedbd1_20 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_464a96bedbd1_20 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_464a96bedbd1_20 (List.replicate 7 .no) = .clear := by decide
example : check_464a96bedbd1_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_464a96bedbd1_20 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第二十三条　物业管理委员会负责组织业主共同决定物业管理事项，主要履行下列职责：
（一）推动符合条件的物业管理区域成立业主大会、选举产生业主委员会；
（二）召集业主大会会议，报告物业管理委员会年度履职情况；
（三）组织业主依法选聘、解聘物业服务人，与解聘的物业服务人进行交接；
（四）拟定物业共有部分、共有资金使用与管理办法；
（五）协助处理维修资金的使用相关工作以及组织维修资金的补交、续交；
（六）及时了解业主和物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同，督促物业服务人对物业服务中存在的问题进行整改，督促业主交纳物业费用；
（七）组织业主制定或者修改管理规约、议事规则，监督管理规约的实施，对业主和物业使用人违反管理规约的行为进行制止；
（八）制作和保管会议记录、共有部分的档案、会计凭证和账簿、财务报表等有关文件；
（九）定期向业主通报工作情况，每年公示物业管理委员会成员中业主代表应当交纳的物业费用情况；
（十）协调解决因物业使用、维护和管理产生的纠纷；
（十一）配合行政执法部门在物业管理区域内开展的执法管理工作；
（十二）配合、支持居（村）民委员会依法履行职责，并接受其指导和监督；
（十三）业主大会或者业主共同决定赋予的其他职责。
分项义务 · 「物业管理委员会负责组织业主共同决定物业管理事项，主要履行下列职责：」
-/
def check_464a96bedbd1_23 := review .obligation 13
theorem rule_464a96bedbd1_23 (xs : List Item) :
    check_464a96bedbd1_23 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_464a96bedbd1_23 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_464a96bedbd1_23 (List.replicate 13 .yes) = .clear := by decide
example : check_464a96bedbd1_23 (List.replicate 13 .unknown) = .pending := by decide
example : check_464a96bedbd1_23 (List.replicate 12 .no) = .wrongCount := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第四十条　物业服务人不得实施下列行为：
（一）违反物业服务合同减少服务内容，降低服务标准，擅自设置收费项目和提高收费标准；
（二）将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；
（三）擅自利用业主共有部分开展经营活动；
（四）挪用、侵占业主共有部分收益；
（五）泄露业主信息；
（六）采取停止供水、供电、供气、供热或者变相限制服务等方式催交物业费；
（七）其他损害业主合法权益的行为。
分项禁止 · 「物业服务人不得实施下列行为：」
-/
def check_464a96bedbd1_40 := review .prohibition 7
theorem rule_464a96bedbd1_40 (xs : List Item) :
    check_464a96bedbd1_40 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_464a96bedbd1_40 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_464a96bedbd1_40 (List.replicate 7 .no) = .clear := by decide
example : check_464a96bedbd1_40 (List.replicate 7 .unknown) = .pending := by decide
example : check_464a96bedbd1_40 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第四十七条　物业管理区域内禁止下列行为：
（一）损坏房屋承重结构和主体结构；
（二）违法搭建建筑物和构筑物；
（三）擅自改变按照规划建设的公共建筑和共用设施用途；
（四）侵占绿地、毁坏绿化植物和绿化设施；
（五）从建筑物中抛掷物品；
（六）违反有关规定堆放易燃、易爆、剧毒、放射性、腐蚀性物品，排放有毒有害物质；
（七）超过规定标准排放噪音；
（八）占用、堵塞、封闭疏散通道、安全出口、消防车通道或者有其他妨碍安全疏散行为；
（九）在高层民用建筑公共门厅、疏散通道、楼梯间、安全出口停放电动自行车或者为电动自行车充电，将电动自行车载入载人电梯；
（十）违反规定饲养动物；
（十一）擅自设置营业摊点；
（十二）擅自在物业共用部分、共用设施设备上安装、放置、悬挂、张贴物品或者涂写、刻划；
（十三）法律、法规、规章和管理规约禁止的其他行为。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_464a96bedbd1_47 := review .prohibition 13
theorem rule_464a96bedbd1_47 (xs : List Item) :
    check_464a96bedbd1_47 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_464a96bedbd1_47 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_464a96bedbd1_47 (List.replicate 13 .no) = .clear := by decide
example : check_464a96bedbd1_47 (List.replicate 13 .unknown) = .pending := by decide
example : check_464a96bedbd1_47 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第二条　本市行政区域内电动自行车的生产、销售、维修、登记、通行、停放、充电及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、维修、登记、通行、停放、充电及相关管理活动，适用本条例。」
-/
def domain_6d4f4192b9b5_2 : Domain := ⟨"山西省", "阳泉市", "电动自行车的生产、销售、维修、登记、通行、停放、充电及相关管理活动", false⟩
def check_6d4f4192b9b5_2 := route domain_6d4f4192b9b5_2
theorem rule_6d4f4192b9b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d4f4192b9b5_2 p c fact other = .included ↔ territory domain_6d4f4192b9b5_2 p c ∧
    fact domain_6d4f4192b9b5_2.subject = .yes ∧ (domain_6d4f4192b9b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d4f4192b9b5_2 p c fact other
example : check_6d4f4192b9b5_2 "山西省" "阳泉市" (fun _ => .yes) .no = .included := by decide
example : check_6d4f4192b9b5_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d4f4192b9b5_2 "山西省" "阳泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第十一条　电动自行车销售者，应当遵守下列规定：
（一）建立进货台账和实名制销售台账；
（二）在销售场所醒目位置公示所销售电动自行车符合国家标准并获得强制性产品认证的相关信息，承诺符合登记上牌条件；
（三）向消费者提供产品合格证和购车发票，并在发票中载明所销售的电动自行车的品牌、型号、整车编码、电动机编码。
分项义务 · 「电动自行车销售者，应当遵守下列规定：」
-/
def check_6d4f4192b9b5_11 := review .obligation 3
theorem rule_6d4f4192b9b5_11 (xs : List Item) :
    check_6d4f4192b9b5_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6d4f4192b9b5_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6d4f4192b9b5_11 (List.replicate 3 .yes) = .clear := by decide
example : check_6d4f4192b9b5_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_6d4f4192b9b5_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第十三条　任何单位和个人不得从事下列行为：
（一）拼装电动自行车；
（二）拆除或者改变电动自行车的限速装置；
（三）改装电动机、蓄电池等动力系统部件；
（四）加装车篷、强光灯等影响驾驶安全的装置，但后座加装儿童安全座椅的除外；
（五）销售拼装、非法改装和加装的电动自行车；
（六）法律、法规规定的其他情形。
分项禁止 · 「任何单位和个人不得从事下列行为：」
-/
def check_6d4f4192b9b5_13 := review .prohibition 6
theorem rule_6d4f4192b9b5_13 (xs : List Item) :
    check_6d4f4192b9b5_13 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_6d4f4192b9b5_13 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_6d4f4192b9b5_13 (List.replicate 6 .no) = .clear := by decide
example : check_6d4f4192b9b5_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_6d4f4192b9b5_13 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文
第四条　市、县（区）人民政府市场监督管理部门负责本行政区域内电梯安全监督管理工作，履行下列职责：
（一）对电梯生产、经营、使用、维护保养单位和检验、检测机构实施监督检查；
（二）对电梯的产品质量、运行状况、维护保养质量、定期检验、自行检测情况和远程监测系统运行情况进行监督抽查，并将抽查情况向社会公示；
（三）对公众聚集场所、故障频率高、投诉多和投入使用超过十五年的电梯实施重点监督检查；
（四）构建电梯安全综合监管平台；
（五）按照规定组织调查处理电梯事故；
（六）指导电梯应急救援队伍建设。
市、县（区）人民政府住房和城乡建设、财政、公安、教育、商务、文化和旅游、应急管理、行政审批服务管理等部门和消防救援机构按照各自职责，做好电梯安全监督管理相关工作。
分项义务 · 「市、县（区）人民政府市场监督管理部门负责本行政区域内电梯安全监督管理工作，履行下列职责：」
-/
def check_5b0652b90ba5_4 := review .obligation 6
theorem rule_5b0652b90ba5_4 (xs : List Item) :
    check_5b0652b90ba5_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5b0652b90ba5_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5b0652b90ba5_4 (List.replicate 6 .yes) = .clear := by decide
example : check_5b0652b90ba5_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_5b0652b90ba5_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文
第二十二条　电梯有下列情形之一的，电梯使用单位应当委托电梯检验、检测等机构进行安全评估：
（一）投入使用超过十五年；
（二）因电梯故障导致人员伤亡；
（三）故障频率高影响正常使用；
（四）涉及使用安全投诉多；
（五）遭受水浸、火灾、雷击等灾害影响；
（六）需要安全评估的其他情形。
电梯使用单位应当根据评估结果确定电梯继续使用或者进行改造、修理、更新、报废。
列举情形之一 · 「电梯有下列情形之一的，电梯使用单位应当委托电梯检验、检测等机构进行安全评估：」
-/
def check_5b0652b90ba5_22 := review .alternative 6
theorem rule_5b0652b90ba5_22 (xs : List Item) :
    check_5b0652b90ba5_22 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_5b0652b90ba5_22 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_5b0652b90ba5_22 (List.replicate 6 .no) = .clear := by decide
example : check_5b0652b90ba5_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_5b0652b90ba5_22 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文
第十四条　红色文化资源保护责任人应当履行下列责任：
（一）进行日常保养、维护；
（二）落实安全防护措施，及时消除自然、人为因素引起的安全隐患；
（三）发现重大险情或者隐患，立即向有关部门报告并采取相应抢救保护措施；
（四）发现破坏红色文化资源行为的，及时制止、保护现场，并向有关部门报告；
（五）配合有关部门进行日常检查和宣传教育；
（六）法律、法规规定的其他保护责任。
分项义务 · 「红色文化资源保护责任人应当履行下列责任：」
-/
def check_c71f2b232db9_14 := review .obligation 6
theorem rule_c71f2b232db9_14 (xs : List Item) :
    check_c71f2b232db9_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c71f2b232db9_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c71f2b232db9_14 (List.replicate 6 .yes) = .clear := by decide
example : check_c71f2b232db9_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_c71f2b232db9_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文
第二十七条　在道路上驾驶机动车，应当遵守下列规定：
（一）同方向设有二条以上机动车道的，低速载货汽车、三轮汽车、摩托车、拖拉机、轮式自行机械车，在最右侧机动车道行驶；
（二）行经人行横道时，应当减速行驶，遇到行人通过人行横道或者小学生列队横过车行道时，应当停车让行；
（三）夜间在有照明的城市道路上行驶时，不得违规使用远光灯；在限制车辆夜间通行的路段和禁止鸣笛的区域,限制通行和禁止鸣笛；
（四）驾驶二轮摩托车时不得在驾驶人身前载人或者攀扶其他车辆，后座乘车人不得侧坐，摩托车之间不得相互追逐，不得飙车；
（五）载客汽车车厢内放置物品，不得遮挡车窗，不得从车窗、车门以及后备箱处凸出到车身以外；
（六）不得有赤脚、穿拖鞋、穿跟高四厘米以上高跟鞋或者以手持方式拨打、接听电话等妨碍安全驾驶的行为；
（七）变更车道时应当让所借车道内行驶的车辆或者行人先行；
（八）右转弯时应当让同方向直行的行人或者直行、左转弯的非机动车先行；
（九）牵引故障机动车的，在最右侧机动车道行驶；
（十）行经交通堵塞路段，应当在本车道内依次缓慢通行，不得穿插、超越等候的车辆。
分项义务 · 「在道路上驾驶机动车，应当遵守下列规定：」
-/
def check_aaa2613985c0_27 := review .obligation 10
theorem rule_aaa2613985c0_27 (xs : List Item) :
    check_aaa2613985c0_27 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_aaa2613985c0_27 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_aaa2613985c0_27 (List.replicate 10 .yes) = .clear := by decide
example : check_aaa2613985c0_27 (List.replicate 10 .unknown) = .pending := by decide
example : check_aaa2613985c0_27 (List.replicate 9 .no) = .wrongCount := by decide

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文
第二十八条　机动车停放，应当遵守下列规定：
（一）在停车场或者交通标志、标线规定的道路停车泊位内停放，危险货物运输车辆必须在指定的停车区域停放；
（二）在道路停车泊位内，依次按顺行方向停放，车身不得超出停车泊位；
（三）借道进出停车场或者道路停车泊位的，不得妨碍其他车辆或者行人通行；
（四）机动车违反规定长期占用道路停车泊位的，道路停车泊位的管理者可以告知机动车所有人限期移出。
分项义务 · 「机动车停放，应当遵守下列规定：」
-/
def check_aaa2613985c0_28 := review .obligation 4
theorem rule_aaa2613985c0_28 (xs : List Item) :
    check_aaa2613985c0_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_aaa2613985c0_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_aaa2613985c0_28 (List.replicate 4 .yes) = .clear := by decide
example : check_aaa2613985c0_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_aaa2613985c0_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文
第二十九条　机动车在停车场以外未施划停车泊位的道路上临时停车，应当遵守下列规定：
（一）驾驶人不得离开机动车，停车时间不得超过九十秒钟，妨碍交通时应当迅速驶离；
（二）按顺行方向，车身右侧距道路边缘不得超过三十厘米，夜间或者遇风、雨、雪、雾等低能见度气象条件时，应当开启示廓灯、后位灯；
（三）在设有出租汽车站点的路段，出租汽车在站点靠右侧路边顺序停车上下乘客；
（四）公交车、进出市区的营运客车驶入停靠站，应当在停靠站一侧不得超过五十厘米单排靠边停车，不得待客、揽客和在停靠站以外地点上下乘客。
分项义务 · 「机动车在停车场以外未施划停车泊位的道路上临时停车，应当遵守下列规定：」
-/
def check_aaa2613985c0_29 := review .obligation 4
theorem rule_aaa2613985c0_29 (xs : List Item) :
    check_aaa2613985c0_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_aaa2613985c0_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_aaa2613985c0_29 (List.replicate 4 .yes) = .clear := by decide
example : check_aaa2613985c0_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_aaa2613985c0_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文
第三十一条　驾驶自行车、电动自行车、残疾人机动（电动）轮椅车等非机动车和行人上道路通行，应当遵守下列规定：
（一）按照交通信号通行；遇有交通警察现场指挥时，应当按照交通警察的指挥通行；在没有交通信号的道路上，应当在确保安全、畅通的原则下通行；
（二）成年人驾驶自行车、电动自行车可以载一名十二周岁以下的儿童，未成年人驾驶自行车不得载人；
（三）残疾人机动（电动）轮椅车不得载人，但二级以上残疾人驾驶机动（电动）轮椅车可以搭乘一名陪护人员；残疾人机动（电动）轮椅车附载货物时，应当符合交通安全的有关规定；
（四）不得在交叉路口、车行道上拦车、带路、乞讨、散发广告、兜售物品；过往车辆的驾乘人员不得接受、购买或者施舍；
（五）妥善看管携带的宠物，不得妨碍道路交通安全。
分项义务 · 「驾驶自行车、电动自行车、残疾人机动（电动）轮椅车等非机动车和行人上道路通行，应当遵守下列规定：」
-/
def check_aaa2613985c0_31 := review .obligation 5
theorem rule_aaa2613985c0_31 (xs : List Item) :
    check_aaa2613985c0_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aaa2613985c0_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aaa2613985c0_31 (List.replicate 5 .yes) = .clear := by decide
example : check_aaa2613985c0_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_aaa2613985c0_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文
第二条　本规定适用于本市行政区域内野外用火监督管理活动。
本规定所称野外用火，是指人为在野外利用可燃物进行燃烧的行为，分为生产性野外用火和非生产性野外用火。
地域和事项 · 「本规定适用于本市行政区域内野外用火监督管理活动。」
-/
def domain_f817f495db3f_2 : Domain := ⟨"山西省", "阳泉市", "野外用火监督管理活动", false⟩
def check_f817f495db3f_2 := route domain_f817f495db3f_2
theorem rule_f817f495db3f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f817f495db3f_2 p c fact other = .included ↔ territory domain_f817f495db3f_2 p c ∧
    fact domain_f817f495db3f_2.subject = .yes ∧ (domain_f817f495db3f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f817f495db3f_2 p c fact other
example : check_f817f495db3f_2 "山西省" "阳泉市" (fun _ => .yes) .no = .included := by decide
example : check_f817f495db3f_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f817f495db3f_2 "山西省" "阳泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文
第二条　本市行政区域内的集中供热规划、设计、建设、经营、管理和用热活动，适用本条例。
地域和事项 · 「本市行政区域内的集中供热规划、设计、建设、经营、管理和用热活动，适用本条例。」
-/
def domain_574e8e95fe28_2 : Domain := ⟨"山西省", "阳泉市", "的集中供热规划、设计、建设、经营、管理和用热活动", false⟩
def check_574e8e95fe28_2 := route domain_574e8e95fe28_2
theorem rule_574e8e95fe28_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_574e8e95fe28_2 p c fact other = .included ↔ territory domain_574e8e95fe28_2 p c ∧
    fact domain_574e8e95fe28_2.subject = .yes ∧ (domain_574e8e95fe28_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_574e8e95fe28_2 p c fact other
example : check_574e8e95fe28_2 "山西省" "阳泉市" (fun _ => .yes) .no = .included := by decide
example : check_574e8e95fe28_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_574e8e95fe28_2 "山西省" "阳泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文
第二十二条　供热企业应当履行下列义务：
（一）严格执行安全生产、生态环境保护法律法规和行业安全生产标准规范，保障集中供热系统正常运行；
（二）设置并公开服务电话，及时处理热用户反映的问题，为热用户提供规范服务；
（三）做好供热前准备工作，并在供热设施注水前通知热用户；
（四）采取短信通知、张贴公告、媒体发布等方式提醒热用户检查室内供热设施；
（五）建立并妥善保管热用户档案，定期向热用户提供室内供热设施检查服务，发现存在隐患时，应当书面告知热用户及时消除或者接受热用户委托进行维修，保修期内的维修费用由建设单位承担，保修期外的维修费用由热用户承担；
（六）建立巡查制度，对管理范围内供热设施进行定期检查，并做好记录，及时消除安全隐患；
（七）设立固定测温点，并将测温数据报供热行政主管部门备案；建立智慧供热管理系统，利用网络化、大数据技术信息平台，对集中供热实行远程调控、统一管理；
（八）接受供热行政主管部门对其经营活动、服务情况以及设施安全的监督检查；
（九）法律、法规规定的其他义务。
分项义务 · 「供热企业应当履行下列义务：」
-/
def check_574e8e95fe28_22 := review .obligation 9
theorem rule_574e8e95fe28_22 (xs : List Item) :
    check_574e8e95fe28_22 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_574e8e95fe28_22 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_574e8e95fe28_22 (List.replicate 9 .yes) = .clear := by decide
example : check_574e8e95fe28_22 (List.replicate 9 .unknown) = .pending := by decide
example : check_574e8e95fe28_22 (List.replicate 8 .no) = .wrongCount := by decide

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文
第二条　本市行政区域内非物质文化遗产的调查、认定、记录、建档、研究、传承等保护、保存以及管理活动，适用本条例。
地域和事项 · 「本市行政区域内非物质文化遗产的调查、认定、记录、建档、研究、传承等保护、保存以及管理活动，适用本条例。」
-/
def domain_3fc70492ab2d_2 : Domain := ⟨"山西省", "阳泉市", "非物质文化遗产的调查、认定、记录、建档、研究、传承等保护、保存以及管理活动", false⟩
def check_3fc70492ab2d_2 := route domain_3fc70492ab2d_2
theorem rule_3fc70492ab2d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3fc70492ab2d_2 p c fact other = .included ↔ territory domain_3fc70492ab2d_2 p c ∧
    fact domain_3fc70492ab2d_2.subject = .yes ∧ (domain_3fc70492ab2d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3fc70492ab2d_2 p c fact other
example : check_3fc70492ab2d_2 "山西省" "阳泉市" (fun _ => .yes) .no = .included := by decide
example : check_3fc70492ab2d_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3fc70492ab2d_2 "山西省" "阳泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
