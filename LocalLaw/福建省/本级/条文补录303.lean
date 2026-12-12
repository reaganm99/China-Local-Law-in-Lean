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

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文
第三十条　县级以上人大财经委向本级人大常委会提出关于预算调整方案的审查结果报告。
审查结果报告应当包括下列内容：
（一）对预算调整方案是否符合预算法作出评价；
（二）预算调整收入和支出基本情况；
（三）对调整的项目和资金安排等事项是否合理作出评价；
（四）对本级人大常委会批准预算调整方案提出建议；
（五）对执行调整后的预算提出意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_d4eef2272051_30 := review .obligation 5
theorem rule_d4eef2272051_30 (xs : List Item) :
    check_d4eef2272051_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d4eef2272051_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d4eef2272051_30 (List.replicate 5 .yes) = .clear := by decide
example : check_d4eef2272051_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_d4eef2272051_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文
第二条　本省行政区域内风景名胜区的设立、规划、保护、利用和管理，适用本条例。
地域和事项 · 「本省行政区域内风景名胜区的设立、规划、保护、利用和管理，适用本条例。」
-/
def domain_73e408255b19_2 : Domain := ⟨"福建省", "", "风景名胜区的设立、规划、保护、利用和管理", false⟩
def check_73e408255b19_2 := route domain_73e408255b19_2
theorem rule_73e408255b19_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_73e408255b19_2 p c fact other = .included ↔ territory domain_73e408255b19_2 p c ∧
    fact domain_73e408255b19_2.subject = .yes ∧ (domain_73e408255b19_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_73e408255b19_2 p c fact other
example : check_73e408255b19_2 "福建省" "" (fun _ => .yes) .no = .included := by decide
example : check_73e408255b19_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_73e408255b19_2 "福建省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第二十六条　食品交易会和展销会举办者应当在举办日的三日前向举办地县级人民政府食品安全监督管理部门备案，报告举办地点、举办时间、经营范围、经营规模、管理措施以及举办者和食品经营者情况等信息，并履行下列职责：
（一）在与食品经营者签订的合同中明确食品安全保证义务；
（二）建立食品安全管理制度；
（三）查验从事接触直接入口食品工作的从业人员健康证明；
（四）记录食品经营者的基本情况；
（五）及时发布食品安全管理信息和食品安全监督管理部门要求发布的信息；
（六）按照食品与非食品、生食与熟食、鲜活产品与其他食品、待加工食品与无包装的直接入口食品分开的原则，合理划定功能区域，分类设置摊位；
（七）设置必要的检验和消毒、杀菌、清洁、防腐、防尘等设施，根据需要配备冷冻、冷藏等设备设施；
（八）协助、配合食品安全监督管理部门开展监督管理工作。
集中交易市场开办者、柜台出租者除履行前款规定的各项职责外，还应当建立风险自查和信息报告制度，并督促食品经营者建立并执行食品安全相关制度，记录主要进货渠道、经营品种品牌和供货商状况等信息。
分项义务 · 「食品交易会和展销会举办者应当在举办日的三日前向举办地县级人民政府食品安全监督管理部门备案，报告举办地点、举办时间、经营范围、经营规模、管理措施以及举办者和食品经营者情况等信息，并履行下列职责：」
-/
def check_13c31f72871c_26 := review .obligation 8
theorem rule_13c31f72871c_26 (xs : List Item) :
    check_13c31f72871c_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_13c31f72871c_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_13c31f72871c_26 (List.replicate 8 .yes) = .clear := by decide
example : check_13c31f72871c_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_13c31f72871c_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第三十一条　从事餐具、饮具集中消毒服务单位应当遵守下列规定：
（一）使用符合质量安全标准的洗涤剂、包装材料、消毒剂等相关产品；
（二）使用符合国家生活饮用水卫生标准的水进行清洗；
（三）集中消毒后的餐具、饮具经逐批检验合格后方可出厂；
（四）建立生产经营记录，保存期限不得少于产品保质期满后六个月；
（五）独立包装上应当标注消毒单位名称、地址、联系方式、消毒日期以及使用期限等信息；
（六）从业者应当持有健康证明；
（七）法律、法规和国家有关强制性标准规定的其他要求。
分项义务 · 「从事餐具、饮具集中消毒服务单位应当遵守下列规定：」
-/
def check_13c31f72871c_31 := review .obligation 7
theorem rule_13c31f72871c_31 (xs : List Item) :
    check_13c31f72871c_31 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_13c31f72871c_31 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_13c31f72871c_31 (List.replicate 7 .yes) = .clear := by decide
example : check_13c31f72871c_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_13c31f72871c_31 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第三十八条　水产品生产者应当遵守下列规定：
（一）建立水产品质量安全管理制度，合理安排养殖密度，水产品养殖用水应当符合国家规定的养殖用水水质标准；
（二）禁止使用假冒、伪劣的渔用饲料和饲料添加剂、渔药，以及含有违禁药物的水质改良剂、底质改良剂，禁止在饲料和养殖水体中添加激素类药品和其他违禁药品、化学物质；
（三）对养殖场所内发生的渔业疫病应当及时采取控制措施，并向所在地县级人民政府海洋与渔业行政部门报告；
（四）对病死的养殖水生动物、植物及时进行无害化处理。
分项义务 · 「水产品生产者应当遵守下列规定：」
-/
def check_13c31f72871c_38 := review .obligation 4
theorem rule_13c31f72871c_38 (xs : List Item) :
    check_13c31f72871c_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_13c31f72871c_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_13c31f72871c_38 (List.replicate 4 .yes) = .clear := by decide
example : check_13c31f72871c_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_13c31f72871c_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第三十九条　食用农产品集中交易市场开办者应当履行下列职责：
（一）建立食用农产品安全管理制度，配备安全管理人员和专业技术人员，组织食品安全知识培训，开展日常检查工作；
（二）查验并留存入场销售者的社会信用代码或者身份证复印件，建立入场食用农产品销售者档案，记录销售者和食用农产品的信息，保存期限不得少于销售者停止销售后的六个月；
（三）按照食用农产品类别实行分区销售，保证销售和贮存食用农产品的环境、设施、设备等符合食用农产品安全要求；
（四）在显著位置公示食用农产品安全管理制度、抽样检验结果、不合格食用农产品处理情况、投诉举报电话等信息。
分项义务 · 「食用农产品集中交易市场开办者应当履行下列职责：」
-/
def check_13c31f72871c_39 := review .obligation 4
theorem rule_13c31f72871c_39 (xs : List Item) :
    check_13c31f72871c_39 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_13c31f72871c_39 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_13c31f72871c_39 (List.replicate 4 .yes) = .clear := by decide
example : check_13c31f72871c_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_13c31f72871c_39 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第四十条　食用农产品批发市场开办者除履行前条规定的职责外，还应当履行下列职责：
（一）配备与其规模相适应的检验设备和检验人员，或者委托具有法定资质的检验机构，对进入该市场销售的食用农产品进行抽样检验或者快速检测；
（二）与入场销售者签订食用农产品质量安全协议；
（三）印制统一格式的销售凭证。
分项义务 · 「食用农产品批发市场开办者除履行前条规定的职责外，还应当履行下列职责：」
-/
def check_13c31f72871c_40 := review .obligation 3
theorem rule_13c31f72871c_40 (xs : List Item) :
    check_13c31f72871c_40 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_13c31f72871c_40 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_13c31f72871c_40 (List.replicate 3 .yes) = .clear := by decide
example : check_13c31f72871c_40 (List.replicate 3 .unknown) = .pending := by decide
example : check_13c31f72871c_40 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第六十一条　食品摊贩应当符合下列要求：
（一）在划定的临时经营区域和规定的时段从事食品经营；
（二）按照食品摊贩信息登记公示卡所载明的登记范围从事经营活动；
（三）配有防雨、防尘、防蝇、防鼠、防污染等设施以及废弃物容器；
（四）具有符合食品卫生条件的制作食品和售货的亭、棚、车、台等设施；
（五）需要在现场对食品或者工具、容器进行清洗的，应当配备具有给排水条件的清洁设施或者设备；
（六）从事接触直接入口食品工作的从业人员应当取得健康证明。
分项义务 · 「食品摊贩应当符合下列要求：」
-/
def check_13c31f72871c_61 := review .obligation 6
theorem rule_13c31f72871c_61 (xs : List Item) :
    check_13c31f72871c_61 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_13c31f72871c_61 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_13c31f72871c_61 (List.replicate 6 .yes) = .clear := by decide
example : check_13c31f72871c_61 (List.replicate 6 .unknown) = .pending := by decide
example : check_13c31f72871c_61 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
