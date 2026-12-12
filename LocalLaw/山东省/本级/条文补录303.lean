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

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文
第二条　本省行政区域内风景名胜区的设立、规划、保护、利用和管理，适用本条例。
本条例所称风景名胜区，是指具有观赏、文化或者科学价值，自然景观、人文景观比较集中，环境优美，可供人们游览或者进行科学、文化活动的区域。
风景名胜区划分为国家级风景名胜区和省级风景名胜区。
地域和事项 · 「本省行政区域内风景名胜区的设立、规划、保护、利用和管理，适用本条例。」
-/
def domain_9e65b85b63f3_2 : Domain := ⟨"山东省", "", "风景名胜区的设立、规划、保护、利用和管理", false⟩
def check_9e65b85b63f3_2 := route domain_9e65b85b63f3_2
theorem rule_9e65b85b63f3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e65b85b63f3_2 p c fact other = .included ↔ territory domain_9e65b85b63f3_2 p c ∧
    fact domain_9e65b85b63f3_2.subject = .yes ∧ (domain_9e65b85b63f3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e65b85b63f3_2 p c fact other
example : check_9e65b85b63f3_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_9e65b85b63f3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e65b85b63f3_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文
第十二条　省级风景名胜区有下列情形之一的，由省住房城乡建设主管部门给予警示，责令限期整改，依法追究责任，并向社会公开：
（一）自风景名胜区设立之日起二年内未完成风景名胜区总体规划编制的；
（二）风景名胜资源遭受严重破坏或者濒临灭失风险的；
（三）所在地县级以上人民政府及其有关部门未履行法定监督职责造成严重后果的；
（四）存在其他重大违法违规行为或者其他严重问题的。
被警示的风景名胜区完成整改或者整改期限届满，省住房城乡建设主管部门应当组织进行评估；对未达到整改要求的，报请省人民政府予以撤销。
国家级风景名胜区的警示和撤销按照国家有关规定执行。
列举情形之一 · 「省级风景名胜区有下列情形之一的，由省住房城乡建设主管部门给予警示，责令限期整改，依法追究责任，并向社会公开：」
-/
def check_9e65b85b63f3_12 := review .alternative 4
theorem rule_9e65b85b63f3_12 (xs : List Item) :
    check_9e65b85b63f3_12 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_9e65b85b63f3_12 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_9e65b85b63f3_12 (List.replicate 4 .no) = .clear := by decide
example : check_9e65b85b63f3_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_9e65b85b63f3_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文
第十四条　风景名胜区应当自设立之日起二年内编制完成总体规划。风景名胜区总体规划应当包括下列内容：
（一）界定风景名胜区和核心景区的范围边界，根据需要划定外围保护地带；
（二）明确风景名胜资源的类型和特色，评价资源价值和等级；
（三）确定生态资源保护措施、重大建设项目布局、开发利用强度；
（四）划定风景名胜区的功能结构和空间布局；
（五）明确禁止开发和限制开发的范围；
（六）核定风景名胜区的游客容量；
（七）风景游赏、基础设施、居民点协调等专项规划。
风景名胜区总体规划应当确定需要编制详细规划的区域，提出详细规划编制应当执行的重要控制指标或者要求。
分项义务 · 「风景名胜区总体规划应当包括下列内容：」
-/
def check_9e65b85b63f3_14 := review .obligation 7
theorem rule_9e65b85b63f3_14 (xs : List Item) :
    check_9e65b85b63f3_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9e65b85b63f3_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9e65b85b63f3_14 (List.replicate 7 .yes) = .clear := by decide
example : check_9e65b85b63f3_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_9e65b85b63f3_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第二十九条　餐饮配送应当遵守下列规定：
（一）使用符合食品安全标准的餐具、饮具和包装材料；
（二）配送食品的容器和设备应当安全、无害，并定期清洁、消毒；
（三）容器和包装应当严密，避免食品受到污染；
（四）符合保证食品安全所需的温度、食用时限等特殊要求；
（五）法律、法规规定的其他要求。
分项义务 · 「餐饮配送应当遵守下列规定：」
-/
def check_715ec9a2c2e1_29 := review .obligation 5
theorem rule_715ec9a2c2e1_29 (xs : List Item) :
    check_715ec9a2c2e1_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_715ec9a2c2e1_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_715ec9a2c2e1_29 (List.replicate 5 .yes) = .clear := by decide
example : check_715ec9a2c2e1_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_715ec9a2c2e1_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第三十五条　食用农产品集中交易市场开办者应当遵守下列规定：
（一）建立入场销售者档案并及时更新，档案信息保存期限不得少于入场销售者停止销售后六个月；
（二）按照食用农产品类别实行分区销售，为入场销售者提供符合食品安全要求的环境、设施、设备等经营条件，定期检查维护并如实记录；
（三）查验食用农产品的承诺达标合格证等产品质量合格证明，无法提供的，应当进行抽样检验或者快速检测；法律、行政法规对畜禽产品的质量合格证明有特别规定的，适用其规定；
（四）发现入场销售者有食品安全违法行为的，及时按照国家有关规定处理，并向所在地县级人民政府食品安全监督管理部门报告；
（五）公示本市场食品安全管理制度、食品安全管理人员、投诉举报电话、食用农产品抽样检验信息和不合格食用农产品处理结果等信息。
鼓励食用农产品集中交易市场开办者采取措施增强抽样检验或者快速检测能力，为农民销售自产食用农产品提供便利。
分项义务 · 「食用农产品集中交易市场开办者应当遵守下列规定：」
-/
def check_715ec9a2c2e1_35 := review .obligation 5
theorem rule_715ec9a2c2e1_35 (xs : List Item) :
    check_715ec9a2c2e1_35 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_715ec9a2c2e1_35 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_715ec9a2c2e1_35 (List.replicate 5 .yes) = .clear := by decide
example : check_715ec9a2c2e1_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_715ec9a2c2e1_35 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第三十六条　食用农产品销售者对其销售的食用农产品的质量安全负责，应当遵守下列规定：
（一）采购食用农产品的，索取并留存食用农产品承诺达标合格证等证明；
（二）销售的食用农产品对温度、湿度等有特殊要求的，应当具备保温、冷藏或者冷冻等设施设备，并保持有效运行；
（三）对销售的食用农产品定期检查，及时清理腐败变质、霉变生虫或者感官性状异常的食用农产品；
（四）加工、销售即食食用农产品的，应当采取有效措施防止被污染；
（五）保持销售和贮存场所环境整洁。
分项义务 · 「食用农产品销售者对其销售的食用农产品的质量安全负责，应当遵守下列规定：」
-/
def check_715ec9a2c2e1_36 := review .obligation 5
theorem rule_715ec9a2c2e1_36 (xs : List Item) :
    check_715ec9a2c2e1_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_715ec9a2c2e1_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_715ec9a2c2e1_36 (List.replicate 5 .yes) = .clear := by decide
example : check_715ec9a2c2e1_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_715ec9a2c2e1_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第三十九条　网络食品交易第三方平台提供者应当遵守下列规定：
（一）对入网食品经营者进行实名登记；
（二）与入网食品经营者签订食品安全协议，明确食品安全责任；
（三）建立入网食品经营者档案，记录入网食品经营者的基本情况、食品安全管理人员等信息；
（四）对平台上的食品经营行为以及信息进行抽查和监测；
（五）按照规定记录、保存食品交易信息；
（六）督促入网餐饮服务提供者使用封签等方式对配送的食品进行密封；
（七）加强对送餐人员的食品安全知识教育和相关培训；
（八）及时制止入网食品经营者的食品安全违法行为，按照规定或者约定采取停止网络交易平台服务等措施，并向所在地的县级人民政府食品安全监督管理部门报告；
（九）法律、法规规定的其他要求。
分项义务 · 「网络食品交易第三方平台提供者应当遵守下列规定：」
-/
def check_715ec9a2c2e1_39 := review .obligation 9
theorem rule_715ec9a2c2e1_39 (xs : List Item) :
    check_715ec9a2c2e1_39 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_715ec9a2c2e1_39 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_715ec9a2c2e1_39 (List.replicate 9 .yes) = .clear := by decide
example : check_715ec9a2c2e1_39 (List.replicate 9 .unknown) = .pending := by decide
example : check_715ec9a2c2e1_39 (List.replicate 8 .no) = .wrongCount := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第六十条　食品生产经营者、网络食品交易第三方平台提供者、集中交易市场开办者等有下列情形之一的，县级以上人民政府食品安全监督管理部门可以对其法定代表人或者主要负责人进行责任约谈：
（一）发生食品安全问题，可能引发食品安全风险蔓延的；
（二）未及时妥善处理投诉举报的食品安全问题，造成社会影响的；
（三）未及时采取有效措施排查、消除食品安全隐患的；
（四）配备的食品安全管理人员未履行相应义务的。
责任约谈情况和整改情况应当纳入食品安全信用档案。
列举情形之一 · 「食品生产经营者、网络食品交易第三方平台提供者、集中交易市场开办者等有下列情形之一的，县级以上人民政府食品安全监督管理部门可以对其法定代表人或者主要负责人进行责任约谈：」
-/
def check_715ec9a2c2e1_60 := review .alternative 4
theorem rule_715ec9a2c2e1_60 (xs : List Item) :
    check_715ec9a2c2e1_60 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_715ec9a2c2e1_60 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_715ec9a2c2e1_60 (List.replicate 4 .no) = .clear := by decide
example : check_715ec9a2c2e1_60 (List.replicate 4 .unknown) = .pending := by decide
example : check_715ec9a2c2e1_60 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第十五条　食品小作坊从事食品生产加工活动，除遵守本条例第二章的规定外，还应当符合下列要求：
（一）具有与生产加工的食品品种、数量、质量要求相适应的场所，生产加工区域与生活区域相分离；
（二）具有与保证食品安全相适应的生产加工设备或者设施；
（三）具有合理的设备布局和工艺流程，加工生、熟食品的用具、容器分开使用，避免待加工食品与直接入口食品、原料和成品的交叉污染。
分项义务 · 「食品小作坊从事食品生产加工活动，除遵守本条例第二章的规定外，还应当符合下列要求：」
-/
def check_9ca261700e48_15 := review .obligation 3
theorem rule_9ca261700e48_15 (xs : List Item) :
    check_9ca261700e48_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9ca261700e48_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9ca261700e48_15 (List.replicate 3 .yes) = .clear := by decide
example : check_9ca261700e48_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_9ca261700e48_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第十六条　食品小作坊向所在地县（市、区）人民政府食品药品监督管理部门申请登记，应当提交下列材料：
（一）登记表；
（二）营业执照复印件；
（三）申请人身份证明复印件；
（四）工艺流程图或者说明；
（五）从业人员健康证明。
分项义务 · 「食品小作坊向所在地县（市、区）人民政府食品药品监督管理部门申请登记，应当提交下列材料：」
-/
def check_9ca261700e48_16 := review .obligation 5
theorem rule_9ca261700e48_16 (xs : List Item) :
    check_9ca261700e48_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9ca261700e48_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9ca261700e48_16 (List.replicate 5 .yes) = .clear := by decide
example : check_9ca261700e48_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_9ca261700e48_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第二十二条　小餐饮从事食品经营活动，除遵守本条例第二章的规定外，还应当符合下列要求：
（一）具有保证食品安全的固定场所和设备、设施；
（二）加工生、熟食品的用具、容器有明显的区分标识，分开使用，避免交叉污染；
（三）提供安全、无毒、清洁的餐具、饮具。
分项义务 · 「小餐饮从事食品经营活动，除遵守本条例第二章的规定外，还应当符合下列要求：」
-/
def check_9ca261700e48_22 := review .obligation 3
theorem rule_9ca261700e48_22 (xs : List Item) :
    check_9ca261700e48_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9ca261700e48_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9ca261700e48_22 (List.replicate 3 .yes) = .clear := by decide
example : check_9ca261700e48_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_9ca261700e48_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第二十三条　小餐饮向所在地县（市、区）人民政府食品药品监督管理部门申请登记，应当提交下列材料：
（一）登记表；
（二）营业执照复印件；
（三）申请人身份证明复印件；
（四）从业人员健康证明。
分项义务 · 「小餐饮向所在地县（市、区）人民政府食品药品监督管理部门申请登记，应当提交下列材料：」
-/
def check_9ca261700e48_23 := review .obligation 4
theorem rule_9ca261700e48_23 (xs : List Item) :
    check_9ca261700e48_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ca261700e48_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ca261700e48_23 (List.replicate 4 .yes) = .clear := by decide
example : check_9ca261700e48_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ca261700e48_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文
第二条　在本省行政区域内从事高新技术研究、开发及其产业化和与之相关的活动，适用本条例。
地域和事项 · 「在本省行政区域内从事高新技术研究、开发及其产业化和与之相关的活动，适用本条例。」
-/
def domain_320154dd1bad_2 : Domain := ⟨"山东省", "", "从事高新技术研究、开发及其产业化和与之相关的活动", false⟩
def check_320154dd1bad_2 := route domain_320154dd1bad_2
theorem rule_320154dd1bad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_320154dd1bad_2 p c fact other = .included ↔ territory domain_320154dd1bad_2 p c ∧
    fact domain_320154dd1bad_2.subject = .yes ∧ (domain_320154dd1bad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_320154dd1bad_2 p c fact other
example : check_320154dd1bad_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_320154dd1bad_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_320154dd1bad_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文
第二条　本条例适用于本省行政区域内的黄河河道，包括黄河干流及其河口、蓄滞洪区以及大汶河下游河道。
地域和事项 · 「本条例适用于本省行政区域内的黄河河道，包括黄河干流及其河口、蓄滞洪区以及大汶河下游河道。」
-/
def domain_538932b88f87_2 : Domain := ⟨"山东省", "", "的黄河河道，包括黄河干流及其河口、蓄滞洪区以及大汶河下游河道", false⟩
def check_538932b88f87_2 := route domain_538932b88f87_2
theorem rule_538932b88f87_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_538932b88f87_2 p c fact other = .included ↔ territory domain_538932b88f87_2 p c ∧
    fact domain_538932b88f87_2.subject = .yes ∧ (domain_538932b88f87_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_538932b88f87_2 p c fact other
example : check_538932b88f87_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_538932b88f87_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_538932b88f87_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文
第二条　本省行政区域内的黄河干流、大汶河下游、黄河蓄滞洪区的防汛工作，适用本条例。
前款所称防汛，包括防洪和防凌。
地域和事项 · 「本省行政区域内的黄河干流、大汶河下游、黄河蓄滞洪区的防汛工作，适用本条例。」
-/
def domain_cf0311615987_2 : Domain := ⟨"山东省", "", "的黄河干流、大汶河下游、黄河蓄滞洪区的防汛工作", false⟩
def check_cf0311615987_2 := route domain_cf0311615987_2
theorem rule_cf0311615987_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cf0311615987_2 p c fact other = .included ↔ territory domain_cf0311615987_2 p c ∧
    fact domain_cf0311615987_2.subject = .yes ∧ (domain_cf0311615987_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cf0311615987_2 p c fact other
example : check_cf0311615987_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_cf0311615987_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cf0311615987_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文
第三十一条　将齐长城点段辟为参观游览区，应当符合下列条件：
（一）符合齐长城保护规划的要求；
（二）安全状况适宜社会公众参观游览；
（三）有明确的保护机构，已依法划定保护范围、建设控制地带，并已设立保护标识、建立保护档案。
将齐长城点段辟为参观游览区，应当依法核定旅游容量指标。
分项义务 · 「将齐长城点段辟为参观游览区，应当符合下列条件：」
-/
def check_9b110b0239be_31 := review .obligation 3
theorem rule_9b110b0239be_31 (xs : List Item) :
    check_9b110b0239be_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9b110b0239be_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9b110b0239be_31 (List.replicate 3 .yes) = .clear := by decide
example : check_9b110b0239be_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_9b110b0239be_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文
第十三条　在泰山风景名胜区内禁止下列行为：
（一）在岱顶零点六平方公里范围内新建、扩建工程项目；
（二）开山、采石、挖土、取沙、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的行为；
（三）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（四）刻划、涂污、踩踏、攀爬文物古迹、景物或者设施；
（五）携带火种进入核心景区，在禁火期、禁火区内吸烟、点火、烧香、燃放烟花爆竹或者孔明灯等；
（六）乱扔垃圾；
（七）砍伐或者损毁古树名木；
（八）捕猎野生动物和采集珍贵野生植物；
（九）进入未开放区域；
（十）捡拾带离山石；
（十一）在主要景点设置商业广告；
（十二）其他破坏风景名胜资源的行为。
泰山风景名胜区内涉及文物保护、自然保护区管理以及其他自然资源保护、利用、管理的，应当同时执行国家和省有关法律、法规的规定。
分项禁止 · 「在泰山风景名胜区内禁止下列行为：」
-/
def check_d05e811d8f05_13 := review .prohibition 12
theorem rule_d05e811d8f05_13 (xs : List Item) :
    check_d05e811d8f05_13 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_d05e811d8f05_13 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_d05e811d8f05_13 (List.replicate 12 .no) = .clear := by decide
example : check_d05e811d8f05_13 (List.replicate 12 .unknown) = .pending := by decide
example : check_d05e811d8f05_13 (List.replicate 11 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
