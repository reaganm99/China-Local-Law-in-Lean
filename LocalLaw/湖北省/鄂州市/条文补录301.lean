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

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文
第十七条　携带犬只外出，应当遵守下列规定：
（一）为犬只佩戴犬牌，束长度不超过一点五米的犬链（绳），并由完全民事行为能力人牵领，避让他人；
（二）乘坐电梯或者上下楼梯时，应当避开乘坐电梯或者上下楼梯的高峰时间，具体时间由物业服务企业等住宅小区管理组织确定；
（三）进入开放式广场、公园，应当避开人群聚集区域；
（四）不得乘坐公共交通工具，但是乘坐出租汽车经驾驶人、同乘人员同意的除外；
（五）进入电梯、出租汽车等密闭空间或者开放式广场、公园、绿道等人员密集场所的，应当为犬只佩戴嘴套或者将犬只装入犬袋、犬笼，防止犬只伤人、传播疫病；
（六）即时清除犬只粪便；
（七）法律、法规的其他规定。
分项义务 · 「携带犬只外出，应当遵守下列规定：」
-/
def check_ed78a2cbabdc_17 := review .obligation 7
theorem rule_ed78a2cbabdc_17 (xs : List Item) :
    check_ed78a2cbabdc_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ed78a2cbabdc_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ed78a2cbabdc_17 (List.replicate 7 .yes) = .clear := by decide
example : check_ed78a2cbabdc_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_ed78a2cbabdc_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文
第二十二条　销售犬只或者在一般管理区从事犬只经营性养殖等应当遵守下列规定：
（一）具备良好的排污设施、隔音设施等，并符合国家规定的防疫条件；
（二）养殖、交易场所不得设在住宅小区、商住楼以及其他人口密集区域；
（三）建立健全消毒制度并严格执行；
（四）犬只品种符合公安机关和农业农村主管部门规定；
（五）销售的犬只应当具有犬只免疫证明和检疫证明；
（六）不得流动经营，不得干扰他人正常生活，不得影响公共秩序、市容环境卫生；
（七）法律、法规的其他规定。
分项义务 · 「销售犬只或者在一般管理区从事犬只经营性养殖等应当遵守下列规定：」
-/
def check_ed78a2cbabdc_22 := review .obligation 7
theorem rule_ed78a2cbabdc_22 (xs : List Item) :
    check_ed78a2cbabdc_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ed78a2cbabdc_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ed78a2cbabdc_22 (List.replicate 7 .yes) = .clear := by decide
example : check_ed78a2cbabdc_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_ed78a2cbabdc_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文
第二条　本条例适用于本市行政区域内建筑垃圾的产生和收集、贮存、运输、利用、处置等处理活动及其监督管理。
本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及装修房屋过程中产生的弃土、弃料和其他固体废物。
地域和事项 · 「本条例适用于本市行政区域内建筑垃圾的产生和收集、贮存、运输、利用、处置等处理活动及其监督管理。」
-/
def domain_e953b6735b21_2 : Domain := ⟨"湖北省", "鄂州市", "建筑垃圾的产生和收集、贮存、运输、利用、处置等处理活动及其监督管理", false⟩
def check_e953b6735b21_2 := route domain_e953b6735b21_2
theorem rule_e953b6735b21_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e953b6735b21_2 p c fact other = .included ↔ territory domain_e953b6735b21_2 p c ∧
    fact domain_e953b6735b21_2.subject = .yes ∧ (domain_e953b6735b21_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e953b6735b21_2 p c fact other
example : check_e953b6735b21_2 "湖北省" "鄂州市" (fun _ => .yes) .no = .included := by decide
example : check_e953b6735b21_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e953b6735b21_2 "湖北省" "鄂州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文
第十七条　装修垃圾产生单位和个人应当遵守下列规定：
（一）装修前将装修时间、地点、规模等信息告知管理责任人；
（二）将装修垃圾分类袋装、捆绑，投放至装修垃圾收集点；
（三）不得将装修垃圾混入生活垃圾暂存、收运，有害垃圾应当投放至有害垃圾收集容器；
（四）法律、法规的其他规定。
城市管理主管部门和乡镇人民政府、街道办事处应当对装修垃圾产生单位和个人投放、清运装修垃圾给予指导、服务和监督。
分项义务 · 「装修垃圾产生单位和个人应当遵守下列规定：」
-/
def check_e953b6735b21_17 := review .obligation 4
theorem rule_e953b6735b21_17 (xs : List Item) :
    check_e953b6735b21_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e953b6735b21_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e953b6735b21_17 (List.replicate 4 .yes) = .clear := by decide
example : check_e953b6735b21_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_e953b6735b21_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文
第二十五条　建筑垃圾利用和处置单位应当遵守下列规定：
（一）按照规定接收、堆放建筑垃圾，不得擅自接收工业固体废物、生活垃圾、危险废物等固体废物；
（二）按照规定使用技术检测监控设备，记录车辆出入、卸载、称重以及建筑垃圾类型等检测监控信息，实时传输至建筑垃圾管理综合信息平台；
（三）对出场车辆进行清洁冲洗，制止车轮带泥、车体挂泥的车辆出场上路；
（四）法律、法规的其他规定。
分项义务 · 「建筑垃圾利用和处置单位应当遵守下列规定：」
-/
def check_e953b6735b21_25 := review .obligation 4
theorem rule_e953b6735b21_25 (xs : List Item) :
    check_e953b6735b21_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e953b6735b21_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e953b6735b21_25 (List.replicate 4 .yes) = .clear := by decide
example : check_e953b6735b21_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_e953b6735b21_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第二条　本市行政区域内的户外广告和招牌设置及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的户外广告和招牌设置及其监督管理活动，适用本条例。」
-/
def domain_4cf09c1a358b_2 : Domain := ⟨"湖北省", "鄂州市", "的户外广告和招牌设置及其监督管理活动", false⟩
def check_4cf09c1a358b_2 := route domain_4cf09c1a358b_2
theorem rule_4cf09c1a358b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4cf09c1a358b_2 p c fact other = .included ↔ territory domain_4cf09c1a358b_2 p c ∧
    fact domain_4cf09c1a358b_2.subject = .yes ∧ (domain_4cf09c1a358b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4cf09c1a358b_2 p c fact other
example : check_4cf09c1a358b_2 "湖北省" "鄂州市" (fun _ => .yes) .no = .included := by decide
example : check_4cf09c1a358b_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4cf09c1a358b_2 "湖北省" "鄂州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第十条　户外广告设置专项规划应当包括下列内容：
（一）明确禁止、限制和允许设置户外广告的区域、道路和建（构）筑物等；
（二）户外广告布局、种类、总量、密度的控制原则；
（三）户外广告设置的地点、位置、形式、规模、规格、色彩、材料、音量、照明等具体要求；
（四）公益广告设置点位、总量。
分项义务 · 「户外广告设置专项规划应当包括下列内容：」
-/
def check_4cf09c1a358b_10 := review .obligation 4
theorem rule_4cf09c1a358b_10 (xs : List Item) :
    check_4cf09c1a358b_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4cf09c1a358b_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4cf09c1a358b_10 (List.replicate 4 .yes) = .clear := by decide
example : check_4cf09c1a358b_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_4cf09c1a358b_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染，是指在建设工程施工、建（构）筑物的装饰装修与拆除、物料装卸、运输与堆放、公共场所和道路保洁、园林绿化和养护作业、矿产资源开采、预拌混凝土和预拌砂浆生产等活动中以及裸露地面产生的粉尘颗粒物对大气造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_07c1cb5ad336_2 : Domain := ⟨"湖北省", "鄂州市", "扬尘污染防治及其监督管理活动", false⟩
def check_07c1cb5ad336_2 := route domain_07c1cb5ad336_2
theorem rule_07c1cb5ad336_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_07c1cb5ad336_2 p c fact other = .included ↔ territory domain_07c1cb5ad336_2 p c ∧
    fact domain_07c1cb5ad336_2.subject = .yes ∧ (domain_07c1cb5ad336_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_07c1cb5ad336_2 p c fact other
example : check_07c1cb5ad336_2 "湖北省" "鄂州市" (fun _ => .yes) .no = .included := by decide
example : check_07c1cb5ad336_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_07c1cb5ad336_2 "湖北省" "鄂州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_abfb1bdaf2ed_2 : Domain := ⟨"湖北省", "鄂州市", "的文明行为促进工作", false⟩
def check_abfb1bdaf2ed_2 := route domain_abfb1bdaf2ed_2
theorem rule_abfb1bdaf2ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_abfb1bdaf2ed_2 p c fact other = .included ↔ territory domain_abfb1bdaf2ed_2 p c ∧
    fact domain_abfb1bdaf2ed_2.subject = .yes ∧ (domain_abfb1bdaf2ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_abfb1bdaf2ed_2 p c fact other
example : check_abfb1bdaf2ed_2 "湖北省" "鄂州市" (fun _ => .yes) .no = .included := by decide
example : check_abfb1bdaf2ed_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_abfb1bdaf2ed_2 "湖北省" "鄂州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文
第四条　市、区（开发区）精神文明建设委员会统一领导本区域内的文明行为促进工作。
市、区（开发区）精神文明建设工作部门具体负责本区域内文明行为促进工作，履行下列职责：
（一）制定文明行为促进工作五年规划和年度计划；
（二）建立健全文明建设目标责任制和考评制度；
（三）指导、协调相关单位开展文明行为促进工作；
（四）受理并按照规定办理有关建议、投诉；
（五）定期评估和报告本条例的实施情况；
（六）其他有关文明行为促进工作。
分项义务 · 「市、区（开发区）精神文明建设工作部门具体负责本区域内文明行为促进工作，履行下列职责：」
-/
def check_abfb1bdaf2ed_4 := review .obligation 6
theorem rule_abfb1bdaf2ed_4 (xs : List Item) :
    check_abfb1bdaf2ed_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_abfb1bdaf2ed_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_abfb1bdaf2ed_4 (List.replicate 6 .yes) = .clear := by decide
example : check_abfb1bdaf2ed_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_abfb1bdaf2ed_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文
第二条　本条例适用于本市行政区域内的湖泊（含水库，下同）保护、利用和管理。
地域和事项 · 「本条例适用于本市行政区域内的湖泊（含水库，下同）保护、利用和管理。」
-/
def domain_2def3514f422_2 : Domain := ⟨"湖北省", "鄂州市", "的湖泊（含水库，下同）保护、利用和管理", false⟩
def check_2def3514f422_2 := route domain_2def3514f422_2
theorem rule_2def3514f422_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2def3514f422_2 p c fact other = .included ↔ territory domain_2def3514f422_2 p c ∧
    fact domain_2def3514f422_2.subject = .yes ∧ (domain_2def3514f422_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2def3514f422_2 p c fact other
example : check_2def3514f422_2 "湖北省" "鄂州市" (fun _ => .yes) .no = .included := by decide
example : check_2def3514f422_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2def3514f422_2 "湖北省" "鄂州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文
第六条　市、区人民政府相关部门对湖泊保护履行下列监督管理职责：
（一）水行政主管部门是本行政区域内湖泊保护的主管部门，负责拟定湖泊保护规划，统筹湖泊保护、利用和日常管理监督，协调跨区域湖泊保护纠纷，依法查处侵占、破坏湖泊资源的违法行为等；
（二）生态环境主管部门负责湖泊污染监督管理，拟定湖泊污染防治规划，水污染综合治理与监督，依法查处污染湖泊的违法行为等；
（三）自然资源和城乡建设主管部门负责湖泊保护区、控制区内土地资源的合理开发、利用的监督管理和湖泊控制区内建设项目的规划监督管理，负责湖泊湿地保护生态修复、生物多样性保护等，依法查处湖泊保护范围内违法采石、采矿、取土行为和违反规划的建设行为等；
（四）农业农村主管部门负责湖泊流域内农业（畜牧业）面源污染防治监督管理和渔业养殖的监督管理等，依法查处湖泊水域范围内违法养殖行为等；
（五）公安机关负责对涉湖违法犯罪行为的查处。
发展改革、财政、住房和城市更新、交通运输、城市管理、旅游等其他主管部门按照各自职责做好湖泊保护工作。
分项义务 · 「市、区人民政府相关部门对湖泊保护履行下列监督管理职责：」
-/
def check_2def3514f422_6 := review .obligation 5
theorem rule_2def3514f422_6 (xs : List Item) :
    check_2def3514f422_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2def3514f422_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2def3514f422_6 (List.replicate 5 .yes) = .clear := by decide
example : check_2def3514f422_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_2def3514f422_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文
第二条　本条例适用于本市行政区域内现代物流业的规划建设、培育发展、服务保障活动。
地域和事项 · 「本条例适用于本市行政区域内现代物流业的规划建设、培育发展、服务保障活动。」
-/
def domain_f56d63836b01_2 : Domain := ⟨"湖北省", "鄂州市", "现代物流业的规划建设、培育发展、服务保障活动", false⟩
def check_f56d63836b01_2 := route domain_f56d63836b01_2
theorem rule_f56d63836b01_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f56d63836b01_2 p c fact other = .included ↔ territory domain_f56d63836b01_2 p c ∧
    fact domain_f56d63836b01_2.subject = .yes ∧ (domain_f56d63836b01_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f56d63836b01_2 p c fact other
example : check_f56d63836b01_2 "湖北省" "鄂州市" (fun _ => .yes) .no = .included := by decide
example : check_f56d63836b01_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f56d63836b01_2 "湖北省" "鄂州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文
第二条　本条例适用于本市行政区域内餐饮服务业油烟污染防治及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内餐饮服务业油烟污染防治及其监督管理。」
-/
def domain_641d34ee6e63_2 : Domain := ⟨"湖北省", "鄂州市", "餐饮服务业油烟污染防治及其监督管理", false⟩
def check_641d34ee6e63_2 := route domain_641d34ee6e63_2
theorem rule_641d34ee6e63_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_641d34ee6e63_2 p c fact other = .included ↔ territory domain_641d34ee6e63_2 p c ∧
    fact domain_641d34ee6e63_2.subject = .yes ∧ (domain_641d34ee6e63_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_641d34ee6e63_2 p c fact other
example : check_641d34ee6e63_2 "湖北省" "鄂州市" (fun _ => .yes) .no = .included := by decide
example : check_641d34ee6e63_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_641d34ee6e63_2 "湖北省" "鄂州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
