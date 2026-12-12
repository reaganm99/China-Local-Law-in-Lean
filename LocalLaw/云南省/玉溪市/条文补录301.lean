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

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文
第二十八条　农村垃圾的日常管理应当遵守下列规定：
（一）定点投放、定期清运，对已经分类的生活垃圾分装运输；
（二）运输车辆应当采取密闭措施，防止运输过程中丢弃、扬撒、遗漏垃圾以及滴漏污水；
（三）及时清理作业场地，保持生活垃圾中转站、收集转运房（点）和周边环境干净整洁；
（四）法律、法规的其他规定。
分项义务 · 「农村垃圾的日常管理应当遵守下列规定：」
-/
def check_2d4b794c1475_28 := review .obligation 4
theorem rule_2d4b794c1475_28 (xs : List Item) :
    check_2d4b794c1475_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2d4b794c1475_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2d4b794c1475_28 (List.replicate 4 .yes) = .clear := by decide
example : check_2d4b794c1475_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_2d4b794c1475_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文
第二条　本市行政区域内的城市更新活动及其监督管理，适用本条例。
本条例所称城市更新，是指对城市建成区内城市空间形态和城市功能持续完善和优化调整的活动。具体包括：
（一）以保障老旧小区、城中村、城郊结合部等房屋安全，提升居住品质为主的居住类城市更新；
（二）以推动老旧厂区、低效产业园区、老旧低效楼宇、传统商业设施等存量空间资源提质增效为主的产业类城市更新；
（三）以提升完善市政基础设施、公共服务设施、公共安全设施，保障安全、补齐短板为主的设施类城市更新；
（四）以提升绿色空间、滨水空间、慢行系统等环境品质为主的公共空间类城市更新；
（五）以统筹存量资源配置，优化功能布局，实现片区可持续发展的区域综合性城市更新；
（六）市、县（市、区）人民政府确定的其他城市更新活动。
地域和事项 · 「本市行政区域内的城市更新活动及其监督管理，适用本条例。」
-/
def domain_bf961083adc0_2 : Domain := ⟨"云南省", "玉溪市", "的城市更新活动及其监督管理", false⟩
def check_bf961083adc0_2 := route domain_bf961083adc0_2
theorem rule_bf961083adc0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bf961083adc0_2 p c fact other = .included ↔ territory domain_bf961083adc0_2 p c ∧
    fact domain_bf961083adc0_2.subject = .yes ∧ (domain_bf961083adc0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bf961083adc0_2 p c fact other
example : check_bf961083adc0_2 "云南省" "玉溪市" (fun _ => .yes) .no = .included := by decide
example : check_bf961083adc0_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bf961083adc0_2 "云南省" "玉溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_ebc49b155cab_2 : Domain := ⟨"云南省", "玉溪市", "的文明行为促进及其相关工作", false⟩
def check_ebc49b155cab_2 := route domain_ebc49b155cab_2
theorem rule_ebc49b155cab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ebc49b155cab_2 p c fact other = .included ↔ territory domain_ebc49b155cab_2 p c ∧
    fact domain_ebc49b155cab_2.subject = .yes ∧ (domain_ebc49b155cab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ebc49b155cab_2 p c fact other
example : check_ebc49b155cab_2 "云南省" "玉溪市" (fun _ => .yes) .no = .included := by decide
example : check_ebc49b155cab_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ebc49b155cab_2 "云南省" "玉溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文
第二条　本市行政区域内易门铜矿国家工业遗产的保护和利用，适用本条例。
本条例所称的易门铜矿国家工业遗产（以下简称工业遗产）是指经国家工业和信息化主管部门认定的具有较高历史、科技、社会和艺术价值的工业遗存。
本条例所称的工业遗产核心物项是指代表工业遗产主要特征的物质遗存和非物质遗存。物质遗存包括厂房、车间、桥梁、专家楼、电影院、重型铁板给矿机等生产储运设施，与工业相关的管理和科研场所、其他生活服务设施及构筑物和机器设备、生产工具等；非物质遗存包括生产工艺、规章制度、企业文化、工业精神等。
地域和事项 · 「本市行政区域内易门铜矿国家工业遗产的保护和利用，适用本条例。」
-/
def domain_b6de7b4ee791_2 : Domain := ⟨"云南省", "玉溪市", "易门铜矿国家工业遗产的保护和利用", false⟩
def check_b6de7b4ee791_2 := route domain_b6de7b4ee791_2
theorem rule_b6de7b4ee791_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b6de7b4ee791_2 p c fact other = .included ↔ territory domain_b6de7b4ee791_2 p c ∧
    fact domain_b6de7b4ee791_2.subject = .yes ∧ (domain_b6de7b4ee791_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b6de7b4ee791_2 p c fact other
example : check_b6de7b4ee791_2 "云南省" "玉溪市" (fun _ => .yes) .no = .included := by decide
example : check_b6de7b4ee791_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b6de7b4ee791_2 "云南省" "玉溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文
第十条　市、县（区）人民政府森林防火指挥机构应当履行下列职责：
（一）宣传贯彻落实有关森林防火的法律、法规和政策；
（二）检查和督促本行政区域内的森林防火工作；
（三）制定森林防火工作计划和措施，健全完善森林火灾预防、扑救以及保障制度；
（四）指导森林消防队伍建设，组织森林防火专业人员技能培训和应急演练，推广使用森林火灾预防、扑救的先进技术和设备；
（五）及时启动本级处置森林火灾应急预案，制定扑火方案，统一组织和指挥扑救森林火灾；
（六）火情监测、火险预测预报，协调解决森林防火工作中的有关问题；
（七）其他应当由森林防火指挥机构履行的职责。
乡（镇）人民政府、街道办事处森林防火指挥机构参照前款规定履行相关职责。
分项义务 · 「市、县（区）人民政府森林防火指挥机构应当履行下列职责：」
-/
def check_0fb1064fbee3_10 := review .obligation 7
theorem rule_0fb1064fbee3_10 (xs : List Item) :
    check_0fb1064fbee3_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0fb1064fbee3_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0fb1064fbee3_10 (List.replicate 7 .yes) = .clear := by decide
example : check_0fb1064fbee3_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_0fb1064fbee3_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文
第十一条　有森林防火任务的单位，应当履行下列职责：
（一）开展森林防火安全知识宣传教育活动；
（二）确定森林防火责任区和责任人；
（三）制定野外火源管控措施；
（四）定期检查维护森林防火基础设施、设备和宣传标志；
（五）定期进行森林防火安全检查，及时消除火灾隐患。
分项义务 · 「有森林防火任务的单位，应当履行下列职责：」
-/
def check_0fb1064fbee3_11 := review .obligation 5
theorem rule_0fb1064fbee3_11 (xs : List Item) :
    check_0fb1064fbee3_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0fb1064fbee3_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0fb1064fbee3_11 (List.replicate 5 .yes) = .clear := by decide
example : check_0fb1064fbee3_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_0fb1064fbee3_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文
第二十九条　森林防火期内，在森林防火区因农事生产等特殊情况确需野外用火的，应当向所在地村（居）民委员会提出申请，报乡（镇）人民政府、街道办事处批准，并报县（区）人民政府森林防火指挥机构备案。
经批准野外用火的单位和个人，应当符合下列要求：
（一）森林火险等级在三级以下；
（二）有专人负责和必要的防火措施；
（三）组织扑火人员，配备灭火工具；
（四）用火时专人看守，用火后彻底熄灭；
（五）在规定的时间、地点、范围内进行。
分项义务 · 「经批准野外用火的单位和个人，应当符合下列要求：」
-/
def check_0fb1064fbee3_29 := review .obligation 5
theorem rule_0fb1064fbee3_29 (xs : List Item) :
    check_0fb1064fbee3_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0fb1064fbee3_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0fb1064fbee3_29 (List.replicate 5 .yes) = .clear := by decide
example : check_0fb1064fbee3_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_0fb1064fbee3_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文
第十四条　通海古城、河西历史文化名镇以及传统村落的保护，应当遵守下列规定：
（一）保持秀山、通海古城、杞麓湖构成的山、城、湖一体的历史自然景观环境，维持景观视线通廊，严格控制建设强度、建筑高度和形态；
（二）保持历史文化街区和历史文化名镇的整体格局和特色风貌；
（三）保持与传统村落相依存的自然山水格局、农业生态景观。
分项义务 · 「通海古城、河西历史文化名镇以及传统村落的保护，应当遵守下列规定：」
-/
def check_6b0a80e7f27c_14 := review .obligation 3
theorem rule_6b0a80e7f27c_14 (xs : List Item) :
    check_6b0a80e7f27c_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6b0a80e7f27c_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6b0a80e7f27c_14 (List.replicate 3 .yes) = .clear := by decide
example : check_6b0a80e7f27c_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_6b0a80e7f27c_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文
第二条　本条例适用于本市行政区域内集中式饮用水水源地的保护和管理。
本条例所称集中式饮用水水源地，是指进入输水管网送到用户和供水人口一般大于1000人的在用、备用和规划水源地，包括地表水和地下水饮用水水源地。
地域和事项 · 「本条例适用于本市行政区域内集中式饮用水水源地的保护和管理。」
-/
def domain_db6e3f0fe175_2 : Domain := ⟨"云南省", "玉溪市", "集中式饮用水水源地的保护和管理", false⟩
def check_db6e3f0fe175_2 := route domain_db6e3f0fe175_2
theorem rule_db6e3f0fe175_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_db6e3f0fe175_2 p c fact other = .included ↔ territory domain_db6e3f0fe175_2 p c ∧
    fact domain_db6e3f0fe175_2.subject = .yes ∧ (domain_db6e3f0fe175_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_db6e3f0fe175_2 p c fact other
example : check_db6e3f0fe175_2 "云南省" "玉溪市" (fun _ => .yes) .no = .included := by decide
example : check_db6e3f0fe175_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_db6e3f0fe175_2 "云南省" "玉溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文
第二十七条　保护责任人履行下列职责：
（一）学习宣传文物、革命英烈、革命遗址保护有关法律、法规；
（二）进行日常管理与维护；
（三）采取防火、防盗、防涝、防坍塌等安全措施，发现重大安全隐患，立即向有关部门报告并采取相应抢救保护措施；
（四）配合有关部门进行日常监测、监督检查等工作；
（五）法律、法规规定的其他保护责任。
分项义务 · 「保护责任人履行下列职责：」
-/
def check_5db6512e4cd0_27 := review .obligation 5
theorem rule_5db6512e4cd0_27 (xs : List Item) :
    check_5db6512e4cd0_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5db6512e4cd0_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5db6512e4cd0_27 (List.replicate 5 .yes) = .clear := by decide
example : check_5db6512e4cd0_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_5db6512e4cd0_27 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
