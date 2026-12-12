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

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第二十四条　养犬人应当遵守下列规定：
（一）不得占用住宅小区楼顶、通道、绿化带等公共区域饲养犬只；
（二）防止犬吠影响他人正常生活；
（三）不得放任、驱使犬只恐吓、伤害他人；
（四）不得遗弃、虐待犬只；
（五）不得实施违反法律法规规定的其他养犬行为。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_f16a70cecd1a_24 := review .obligation 5
theorem rule_f16a70cecd1a_24 (xs : List Item) :
    check_f16a70cecd1a_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f16a70cecd1a_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f16a70cecd1a_24 (List.replicate 5 .yes) = .clear := by decide
example : check_f16a70cecd1a_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_f16a70cecd1a_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文
第二十四条　农村生活垃圾收集、转运应当遵守下列规定：
（一）定期清运；
（二）对已经分类的生活垃圾分装运输；
（三）运输车辆应当采取密闭措施，防止运输过程中扬洒、遗漏垃圾以及滴漏污水；
（四）及时清理作业场地，保持生活垃圾中转站、生活垃圾收集转运场所及其周边环境干净整洁；
（五）法律、法规有关生活垃圾收集、转运的其他规定。
分项义务 · 「农村生活垃圾收集、转运应当遵守下列规定：」
-/
def check_6b618fdf92f3_24 := review .obligation 5
theorem rule_6b618fdf92f3_24 (xs : List Item) :
    check_6b618fdf92f3_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6b618fdf92f3_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6b618fdf92f3_24 (List.replicate 5 .yes) = .clear := by decide
example : check_6b618fdf92f3_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_6b618fdf92f3_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文
第二十六条　在农村生活垃圾治理方面，不得有下列行为：
（一）在非指定地点倾倒、抛撒、堆放或者焚烧生活垃圾；
（二）擅自拆除、迁移、改建、停用农村生活垃圾收集转运处置设施、场所或者改变其用途；
（三）法律、法规禁止的其他行为。
禁止随意将城市生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向农村倾倒、填埋。
分项禁止 · 「在农村生活垃圾治理方面，不得有下列行为：」
-/
def check_6b618fdf92f3_26 := review .prohibition 3
theorem rule_6b618fdf92f3_26 (xs : List Item) :
    check_6b618fdf92f3_26 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_6b618fdf92f3_26 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_6b618fdf92f3_26 (List.replicate 3 .no) = .clear := by decide
example : check_6b618fdf92f3_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_6b618fdf92f3_26 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文
第二条　本条例适用于本市行政区域内历史建筑和历史文化街区的保护和管理。
本条例所称历史建筑，是指经市、县（市）人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建（构）筑物。
本条例所称历史文化街区，是指经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域。
地域和事项 · 「本条例适用于本市行政区域内历史建筑和历史文化街区的保护和管理。」
-/
def domain_08d775fd3901_2 : Domain := ⟨"四川省", "绵阳市", "历史建筑和历史文化街区的保护和管理", false⟩
def check_08d775fd3901_2 := route domain_08d775fd3901_2
theorem rule_08d775fd3901_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_08d775fd3901_2 p c fact other = .included ↔ territory domain_08d775fd3901_2 p c ∧
    fact domain_08d775fd3901_2.subject = .yes ∧ (domain_08d775fd3901_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_08d775fd3901_2 p c fact other
example : check_08d775fd3901_2 "四川省" "绵阳市" (fun _ => .yes) .no = .included := by decide
example : check_08d775fd3901_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_08d775fd3901_2 "四川省" "绵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文
第三十六条　在历史文化街区核心保护范围内进行建设等活动，应当符合下列规定：
（一）延续和保持街区空间格局和建筑原有的立面、色彩；
（二）不得进行新建、扩建活动，但是新建、扩建必要的基础设施和公共服务设施除外；
（三）对现有建（构）筑物进行改建时，应当保持或者恢复其历史文化风貌；
（四）对现有道路进行改建时，不得破坏原有的道路格局和景观特征；
（五）拆除历史建筑以外的建（构）筑物或者其他设施的，应当经市、县（市）城乡规划主管部门会同同级文物主管部门批准；
（六）历史文化街区保护规划、控制性详细规划规定的其他要求。
分项义务 · 「在历史文化街区核心保护范围内进行建设等活动，应当符合下列规定：」
-/
def check_08d775fd3901_36 := review .obligation 6
theorem rule_08d775fd3901_36 (xs : List Item) :
    check_08d775fd3901_36 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_08d775fd3901_36 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_08d775fd3901_36 (List.replicate 6 .yes) = .clear := by decide
example : check_08d775fd3901_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_08d775fd3901_36 (List.replicate 5 .no) = .wrongCount := by decide

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文
第二十一条　保护名录公布后，市人民政府文物主管部门应当会同相关行政主管部门建立历史文化遗址保护档案。
保护档案应当包括下列内容：
（一）基本信息，包括名称、权利属性、保护类别、地理位置、所属时代、历史沿革、风貌特征、保护价值等；
（二）保护范围、建设控制地带；
（三）维护、修缮和使用要求；
（四）合理利用指引。
分项义务 · 「保护档案应当包括下列内容：」
-/
def check_c2bddb678f07_21 := review .obligation 4
theorem rule_c2bddb678f07_21 (xs : List Item) :
    check_c2bddb678f07_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c2bddb678f07_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c2bddb678f07_21 (List.replicate 4 .yes) = .clear := by decide
example : check_c2bddb678f07_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_c2bddb678f07_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文
第二十条　道路临时停车泊位有下列情形之一的，应当及时调整或者撤除：
（一）道路交通状况发生变化，停车泊位影响行人、车辆正常通行；
（二）周边停车场所投入使用并且可以满足停车需要；
（三）城市基础设施或者其他公共设施建设需要；
（四）其他需要调整或者撤除的情形。
调整或者撤除道路临时停车泊位的，公安机关交通管理部门应当在七日前向社会公告，因交通管制以及其他紧急情况依法需要即时调整或者撤除的除外。
道路临时停车泊位撤除后，设置主体应当及时恢复道路原状。
列举情形之一 · 「道路临时停车泊位有下列情形之一的，应当及时调整或者撤除：」
-/
def check_cf3157517ad5_20 := review .alternative 4
theorem rule_cf3157517ad5_20 (xs : List Item) :
    check_cf3157517ad5_20 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_cf3157517ad5_20 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_cf3157517ad5_20 (List.replicate 4 .no) = .clear := by decide
example : check_cf3157517ad5_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_cf3157517ad5_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文
第二十四条　机动车停车设施经营者应当遵守下列规定：
（一）制定并落实车辆停放、环境卫生、配套设施和地面或者路面维护保养等制度；
（二）在停车设施出入口的显著位置公示停车设施标志、服务项目、定价方式、收费依据、收费标准、车位数量、免收停车费情况、监督电话和应急情况处置流程；
（三）按照公示的标准进行收费并提供收费凭证或者票据；
（四）引导车辆有序进出和停放，维护停车秩序；
（五）保障无障碍停车泊位和新能源车专用停车泊位的规范使用；
（六）执行关于免收停车费的规定；
（七）法律、法规的其他规定。
利用人民防空工程停放车辆，应当遵守人民防空工程管理的法律、法规，不得影响其战时防护和应急避险功能。
分项义务 · 「机动车停车设施经营者应当遵守下列规定：」
-/
def check_cf3157517ad5_24 := review .obligation 7
theorem rule_cf3157517ad5_24 (xs : List Item) :
    check_cf3157517ad5_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_cf3157517ad5_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_cf3157517ad5_24 (List.replicate 7 .yes) = .clear := by decide
example : check_cf3157517ad5_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_cf3157517ad5_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文
第二十五条　配建停车场应当按照规划用途使用。禁止下列行为：
（一）擅自将配建停车场改作他用；
（二）擅自减少机动车停车泊位数量；
（三）擅自减少非机动车停放使用面积。
本条例施行前，已经建成的配建停车场存在前款情形的，市、县（市）人民政府应当组织有关责任人限期整改，恢复停车规划用途。
分项禁止 · 「禁止下列行为：」
-/
def check_cf3157517ad5_25 := review .prohibition 3
theorem rule_cf3157517ad5_25 (xs : List Item) :
    check_cf3157517ad5_25 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_cf3157517ad5_25 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_cf3157517ad5_25 (List.replicate 3 .no) = .clear := by decide
example : check_cf3157517ad5_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_cf3157517ad5_25 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文
第三十条　在道路临时停车泊位停放机动车，应当遵守下列规定：
（一）听从交通警察指挥，服从道路停车泊位员引导；
（二）在允许停放时段停放车辆；
（三）按照停车泊位标识方向或者道路顺行方向停放车辆；
（四）按照停车位标线在停车泊位内停放车辆；
（五）其他有关道路交通秩序和道路停车泊位使用的规定。
分项义务 · 「在道路临时停车泊位停放机动车，应当遵守下列规定：」
-/
def check_cf3157517ad5_30 := review .obligation 5
theorem rule_cf3157517ad5_30 (xs : List Item) :
    check_cf3157517ad5_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cf3157517ad5_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cf3157517ad5_30 (List.replicate 5 .yes) = .clear := by decide
example : check_cf3157517ad5_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_cf3157517ad5_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第十八条　城市道路及公共设施的容貌应当符合下列规定：
（一）道路路面平坦、完好，路缘石整齐、无缺损，无障碍设施畅通、完好；
（二）交通护栏、隔离设施、交通指示牌、防护墙、声屏障和照明、排水等设施保持整洁、完好、有效；
（三）道路上设置的检查井、水箅子、窨井盖、箱盖等保持齐全、完好、正位；
（四）报刊亭、信息亭、电话亭、候车亭、岗亭、邮政信箱、箱式变电间、通信交接箱等公用设施保持完好、整洁。
城市道路及公共设施污损、缺失、移位的，责任人应当及时清洁、修复、更换。
分项义务 · 「城市道路及公共设施的容貌应当符合下列规定：」
-/
def check_76429ab315e3_18 := review .obligation 4
theorem rule_76429ab315e3_18 (xs : List Item) :
    check_76429ab315e3_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_76429ab315e3_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_76429ab315e3_18 (List.replicate 4 .yes) = .clear := by decide
example : check_76429ab315e3_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_76429ab315e3_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第三十二条　设置招牌，应当符合下列规定：
（一）不影响规划审批的建筑物正常间距；
（二）不影响建筑物采光、通风和消防救援等正常功能；
（三）与市容景观和周围环境相协调；
（四）按规定配置夜景光源；
（五）不得利用招牌推介产品或者发布经营服务信息；
（六）不得利用建筑物楼顶；
（七）不得占用城市道路、公共绿地等市政公共设施；
（八）符合城市容貌标准、招牌设置技术规范要求。
除临街底层经营性用房外，多个单位共用同一建筑物且需设置招牌的，应当由该建筑物的所有人或者管理人在建筑物内统一规划、集中设置。
分项义务 · 「设置招牌，应当符合下列规定：」
-/
def check_76429ab315e3_32 := review .obligation 8
theorem rule_76429ab315e3_32 (xs : List Item) :
    check_76429ab315e3_32 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_76429ab315e3_32 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_76429ab315e3_32 (List.replicate 8 .yes) = .clear := by decide
example : check_76429ab315e3_32 (List.replicate 8 .unknown) = .pending := by decide
example : check_76429ab315e3_32 (List.replicate 7 .no) = .wrongCount := by decide

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文
第二条　本市行政区域内文明行为的规范、不文明行为的治理和文明行为的保障与促进工作，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，恪守社会主义道德，维护公序良俗，尊重他人合法权利，体现社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为的规范、不文明行为的治理和文明行为的保障与促进工作，适用本条例。」
-/
def domain_b44bda08991f_2 : Domain := ⟨"四川省", "绵阳市", "文明行为的规范、不文明行为的治理和文明行为的保障与促进工作", false⟩
def check_b44bda08991f_2 := route domain_b44bda08991f_2
theorem rule_b44bda08991f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b44bda08991f_2 p c fact other = .included ↔ territory domain_b44bda08991f_2 p c ∧
    fact domain_b44bda08991f_2.subject = .yes ∧ (domain_b44bda08991f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b44bda08991f_2 p c fact other
example : check_b44bda08991f_2 "四川省" "绵阳市" (fun _ => .yes) .no = .included := by decide
example : check_b44bda08991f_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b44bda08991f_2 "四川省" "绵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文
第七条　市、县（市、区）人民政府有关行政主管部门应当在物业服务管理活动中履行下列职责：
（一）市场监督管理主管部门负责对电梯等特种设备的使用、检验、检测和物业服务收费进行监督检查，依法查处涉及特种设备安全和物业服务收费等违法行为；
（二）公安机关负责指导和督促物业服务人落实安全防范措施，依法查处产生社会生活噪音等违反治安管理行为；
（三）消防救援机构负责指导和督促物业服务人履行消防安全职责，依法查处占用、堵塞、封闭疏散通道、安全出口、消防车通道等违法行为；
（四）城市管理主管部门负责对市容环境卫生工作的监督管理，依法查处违法建设、乱设摊点、乱贴乱画、损坏公共绿地、违规饲养家禽家畜等行为；
（五）自然资源和规划主管部门负责对建设工程及其配套建筑的规划设计及调整变更的监督管理；
（六）生态环境主管部门负责指导环境保护工作，依法查处有关环境污染等违法行为；
（七）园林绿化主管部门负责树木砍伐、移植等监督管理；
（八）人民防空主管部门负责人防工程建设和维护管理的监督检查，依法查处侵占、破坏、变相买卖人防工程等违法行为；
（九）发展改革主管部门负责制定和调整涉及实行政府指导价的物业服务收费标准；
（十）司法行政主管部门负责指导物业管理矛盾纠纷的人民调解，促进和谐社区建设；
（十一）卫生健康主管部门负责指导传染病防治工作，对二次供水、现制现售饮用水等生活饮用水的卫生监督管理；
（十二）水利主管部门负责指导节约用水和防洪应急抢险等相关工作；
（十三）民政部门负责指导社区加强社区居家养老服务设施和社区管理服务设施的维护管理。
其他有关行政主管部门按照各自职责，共同做好物业管理相关监督管理工作。
县（市、区）人民政府应当在各物业服务区域内显著位置公布有关行政主管部门负责的执法事项、联系单位、举报电话。
分项义务 · 「市、县（市、区）人民政府有关行政主管部门应当在物业服务管理活动中履行下列职责：」
-/
def check_f64256987074_7 := review .obligation 13
theorem rule_f64256987074_7 (xs : List Item) :
    check_f64256987074_7 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_f64256987074_7 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_f64256987074_7 (List.replicate 13 .yes) = .clear := by decide
example : check_f64256987074_7 (List.replicate 13 .unknown) = .pending := by decide
example : check_f64256987074_7 (List.replicate 12 .no) = .wrongCount := by decide

end LocalLaw.Supplement
