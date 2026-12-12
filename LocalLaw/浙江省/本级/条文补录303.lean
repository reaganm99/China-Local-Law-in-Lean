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

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文
第二条　本省行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营及其监督管理活动，适用本规定。
本规定所称的食品小作坊，是指有固定生产加工场所，从业人员较少，生产加工规模小，生产条件简单，从事食品生产加工活动的生产者。
本规定所称的小餐饮店，是指有固定经营场所，使用面积小，经营规模小，经营条件简单，从事餐饮服务的经营者。
本规定所称的小食杂店，是指有固定经营场所，使用面积小，经营规模小，主要销售预包装食品、散装食品的副食品店、小卖部、便利店等经营者。
本规定所称的食品摊贩，是指无固定店铺，销售预包装食品、散装食品或者现场制售食品的经营者。
食品小作坊、小餐饮店、小食杂店和食品摊贩混业经营的，由食品安全监督管理部门按照最高食品安全风险等级，结合经营食品品种主次确定经营类型。
食品小作坊、小餐饮店、小食杂店和食品摊贩的具体认定条件，由省食品安全监督管理部门制定，报省人民政府批准后施行。
地域和事项 · 「本省行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营及其监督管理活动，适用本规定。」
-/
def domain_e8f2963ffbec_2 : Domain := ⟨"浙江省", "", "食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营及其监督管理活动", false⟩
def check_e8f2963ffbec_2 := route domain_e8f2963ffbec_2
theorem rule_e8f2963ffbec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e8f2963ffbec_2 p c fact other = .included ↔ territory domain_e8f2963ffbec_2 p c ∧
    fact domain_e8f2963ffbec_2.subject = .yes ∧ (domain_e8f2963ffbec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e8f2963ffbec_2 p c fact other
example : check_e8f2963ffbec_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_e8f2963ffbec_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e8f2963ffbec_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文
第十条　食品小作坊从事食品生产加工活动应当遵守下列规定：
（一）生产加工设施、设备和生产流程符合食品安全要求和条件；
（二）生产加工区和生活区按照保障食品安全的要求相隔离；
（三）待加工食品与直接入口食品、原料、成品分开存放，避免食品接触有毒物、不洁物；
（四）生产加工场所不得存放有毒、有害物品和个人生活物品；
（五）具有与生产加工食品相适应的冷冻冷藏、防尘、防蝇、防鼠、防虫的设施；
（六）原料、用水和使用的洗涤剂、消毒剂、食品添加剂应当符合相关食品安全国家标准和其他国家标准；
（七）贮存、运输和装卸食品的容器、工具和设备应当安全、无害，保持清洁，防止污染，并符合保证食品安全所需的温度、湿度等特殊要求，不得将食品与有毒、有害物品一同贮存、运输；
（八）城市市容和环境卫生管理、环境保护的相关规定；
（九）国家和省的其他规定。
分项义务 · 「食品小作坊从事食品生产加工活动应当遵守下列规定：」
-/
def check_e8f2963ffbec_10 := review .obligation 9
theorem rule_e8f2963ffbec_10 (xs : List Item) :
    check_e8f2963ffbec_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e8f2963ffbec_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e8f2963ffbec_10 (List.replicate 9 .yes) = .clear := by decide
example : check_e8f2963ffbec_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_e8f2963ffbec_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文
第十三条　小食杂店从事食品经营活动应当遵守下列规定：
（一）具有与经营食品品种、数量相适应的经营、贮存等固定场所、设施和设备，经营场所环境卫生整洁；
（二）用于食品经营的工具、容器、设备等保持清洁卫生，符合食品安全要求；
（三）销售散装食品的，应当采取防尘、防蝇、防鼠、防虫的措施，并在容器、外包装上标明食品名称、生产日期、保质期以及食品生产者的名称、地址、联系方式等；
（四）国家和省的其他规定。
分项义务 · 「小食杂店从事食品经营活动应当遵守下列规定：」
-/
def check_e8f2963ffbec_13 := review .obligation 4
theorem rule_e8f2963ffbec_13 (xs : List Item) :
    check_e8f2963ffbec_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e8f2963ffbec_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e8f2963ffbec_13 (List.replicate 4 .yes) = .clear := by decide
example : check_e8f2963ffbec_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_e8f2963ffbec_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文
第十五条　食品摊贩应当遵守下列规定：
（一）在县（市、区）人民政府和乡镇人民政府、街道办事处划定或者指定的场所、区域、地点和时间内经营；
（二）有符合卫生要求的食品销售、加工和废弃物收集设施；
（三）食品原料、食品添加剂、食品包装材料符合食品安全标准；
（四）用于食品经营的工具、用具、容器、设施等符合卫生要求，防止污染，并不得与其他用具混用；
（五）用水符合国家生活饮用水卫生标准；
（六）按照要求对餐饮具进行清洗、消毒或者使用集中消毒餐饮具；
（七）销售散装直接入口食品的，有防尘、防蝇、防虫的设施；
（八）从业人员保持个人卫生，制作、销售直接入口食品时，穿戴清洁的衣、帽；
（九）国家和省的其他规定。
食品摊贩不得从事网络食品经营。
分项义务 · 「食品摊贩应当遵守下列规定：」
-/
def check_e8f2963ffbec_15 := review .obligation 9
theorem rule_e8f2963ffbec_15 (xs : List Item) :
    check_e8f2963ffbec_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e8f2963ffbec_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e8f2963ffbec_15 (List.replicate 9 .yes) = .clear := by decide
example : check_e8f2963ffbec_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_e8f2963ffbec_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文
第二条　本条例适用于本省行政区域内的饮用水水源保护及相关的管理工作。
本条例所称饮用水水源，是指用于城乡集中式供水的江河、湖泊、水库、山塘等地表水水源和地下水水源。
前款所称集中式供水，是指以公共供水系统向城乡居民提供生活饮用水的供水方式。
地域和事项 · 「本条例适用于本省行政区域内的饮用水水源保护及相关的管理工作。」
-/
def domain_438db5583ffe_2 : Domain := ⟨"浙江省", "", "的饮用水水源保护及相关的管理工作", false⟩
def check_438db5583ffe_2 := route domain_438db5583ffe_2
theorem rule_438db5583ffe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_438db5583ffe_2 p c fact other = .included ↔ territory domain_438db5583ffe_2 p c ∧
    fact domain_438db5583ffe_2.subject = .yes ∧ (domain_438db5583ffe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_438db5583ffe_2 p c fact other
example : check_438db5583ffe_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_438db5583ffe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_438db5583ffe_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文
第二十一条　在饮用水水源一级保护区内，除饮用水水源二级保护区内禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）网箱养殖、投饵式养殖、旅游、游泳、垂钓；
（三）停泊与保护水源无关的船舶；
（四）其他可能污染水源的活动。
在饮用水水源一级保护区内，已经建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府依法责令限期拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除饮用水水源二级保护区内禁止的行为外，还禁止下列行为：」
-/
def check_438db5583ffe_21 := review .prohibition 4
theorem rule_438db5583ffe_21 (xs : List Item) :
    check_438db5583ffe_21 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_438db5583ffe_21 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_438db5583ffe_21 (List.replicate 4 .no) = .clear := by decide
example : check_438db5583ffe_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_438db5583ffe_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文
第二十二条　在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）贮存、堆放可能造成水体污染的固体废弃物和其他污染物；
（四）危险货物水上过驳作业；
（五）冲洗船舶甲板，向水体排放船舶洗舱水、压载水、生活污水等船舶污染物；
（六）使用含磷洗涤剂、农药和化肥。
在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
在饮用水水源二级保护区内，已建成的排放污染物的建设项目，由县级以上人民政府依法责令限期拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为外，还禁止下列行为：」
-/
def check_438db5583ffe_22 := review .prohibition 6
theorem rule_438db5583ffe_22 (xs : List Item) :
    check_438db5583ffe_22 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_438db5583ffe_22 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_438db5583ffe_22 (List.replicate 6 .no) = .clear := by decide
example : check_438db5583ffe_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_438db5583ffe_22 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文
第二十三条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建水上加油站、油库、规模化畜禽养殖场等严重污染水体的建设项目，或者改建增加排污量的建设项目；
（二）设置装卸垃圾、粪便、油类和有毒物品的码头；
（三）运输剧毒物品、危险废物以及国家规定禁止通过内河运输的其他危险化学品；
（四）其他法律、法规禁止污染水体的行为。
饮用水水源准保护区内应当逐步减少污染物的排放量，保证保护区内水质符合规定的标准。
分项禁止 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_438db5583ffe_23 := review .prohibition 4
theorem rule_438db5583ffe_23 (xs : List Item) :
    check_438db5583ffe_23 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_438db5583ffe_23 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_438db5583ffe_23 (List.replicate 4 .no) = .clear := by decide
example : check_438db5583ffe_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_438db5583ffe_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文
第二十四条　日供水规模在二百吨以上的农村饮用水水源，由县（市、区）人民政府水行政主管部门会同生态环境等部门、所在地乡镇人民政府组织划定保护范围，报县（市、区）人民政府批准，并设立警示标志。日供水规模不足二百吨的农村饮用水水源，乡镇人民政府应当督促和指导所在地村民委员会制订水源保护公约，明确保护范围，并设立警示标志。村民委员会应当组织村民保护水源。
农村饮用水水源保护范围内禁止下列行为：
（一）清洗装贮过有毒有害物品的容器、车辆；
（二）使用高毒、高残留农药；
（三）向水体倾倒、排放生活垃圾、污水以及其他可能污染水体的物质；
（四）设置畜禽养殖场、肥料堆积场、厕所；
（五）堆放生活垃圾、工业废料；
（六）其他可能污染水源的活动。
违反本条第二款规定的，当地村民委员会应当予以劝阻，并及时向当地乡镇人民政府或者生态环境主管部门报告；当地乡镇人民政府或者生态环境主管部门应当及时依法处理。
分项禁止 · 「农村饮用水水源保护范围内禁止下列行为：」
-/
def check_438db5583ffe_24 := review .prohibition 6
theorem rule_438db5583ffe_24 (xs : List Item) :
    check_438db5583ffe_24 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_438db5583ffe_24 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_438db5583ffe_24 (List.replicate 6 .no) = .clear := by decide
example : check_438db5583ffe_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_438db5583ffe_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文
第二条　在本省行政区域内从事高新技术研究开发及其产业化和与之相关的活动，适用本条例。
地域和事项 · 「在本省行政区域内从事高新技术研究开发及其产业化和与之相关的活动，适用本条例。」
-/
def domain_1eb9bd6134b5_2 : Domain := ⟨"浙江省", "", "从事高新技术研究开发及其产业化和与之相关的活动", false⟩
def check_1eb9bd6134b5_2 := route domain_1eb9bd6134b5_2
theorem rule_1eb9bd6134b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1eb9bd6134b5_2 p c fact other = .included ↔ territory domain_1eb9bd6134b5_2 p c ∧
    fact domain_1eb9bd6134b5_2.subject = .yes ∧ (domain_1eb9bd6134b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1eb9bd6134b5_2 p c fact other
example : check_1eb9bd6134b5_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_1eb9bd6134b5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1eb9bd6134b5_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第二十二条　民间资金管理企业进行定向集合资金募集的，应当符合下列要求：
（一）主要发起人有持续盈利能力，净资产不得低于二千万元，且出资额不得低于民间资金管理企业注册资本的百分之二十；
（二）主要发起人无不良信用记录，且近三年内无重大违法违规经营行为记录；
（三）有相应的专业管理人员；
（四）有完善的风险管理和内部控制制度；
（五）温州市人民政府规定的其他要求。
分项义务 · 「民间资金管理企业进行定向集合资金募集的，应当符合下列要求：」
-/
def check_4dca232a2ed6_22 := review .obligation 5
theorem rule_4dca232a2ed6_22 (xs : List Item) :
    check_4dca232a2ed6_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4dca232a2ed6_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4dca232a2ed6_22 (List.replicate 5 .yes) = .clear := by decide
example : check_4dca232a2ed6_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_4dca232a2ed6_22 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
