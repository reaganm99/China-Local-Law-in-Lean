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

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文
第二十一条　停车设施经营者应当遵守下列规定：
（一）制定并落实经营服务、车辆停放、安全保障等管理制度和突发事件应急预案；
（二）按照规范设置交通标志、标线；
（三）在显著位置公布停车设施场所名称、开放时间、收费单位、收费依据、收费标准、计费方式、泊位数量以及服务和监督投诉电话等信息；
（四）按照标准收费，出具合法票据；
（五）不得以任何形式将路内停车泊位提供给单位或者个人固定使用；
（六）依法将停车相关信息接入全市统一的停车信息平台；
（七）法律、法规的其他规定。
分项义务 · 「停车设施经营者应当遵守下列规定：」
-/
def check_7701f799edc0_21 := review .obligation 7
theorem rule_7701f799edc0_21 (xs : List Item) :
    check_7701f799edc0_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7701f799edc0_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7701f799edc0_21 (List.replicate 7 .yes) = .clear := by decide
example : check_7701f799edc0_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_7701f799edc0_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第十四条　城市市容和环境卫生责任区的责任人应当履行下列义务：
（一）按照规定配置市容和环境卫生设施，并保持完好；
（二）保持责任区整洁；
（三）对责任区内违反市容和环境卫生管理规定的行为，应当劝说、制止，劝说、制止无效的，应当及时报告城市市容和环境卫生行政主管部门以及有关职能部门依法处理；
（四）法律、法规规定的其他市容和环境卫生责任。
分项义务 · 「城市市容和环境卫生责任区的责任人应当履行下列义务：」
-/
def check_cb7414ef6d48_14 := review .obligation 4
theorem rule_cb7414ef6d48_14 (xs : List Item) :
    check_cb7414ef6d48_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cb7414ef6d48_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cb7414ef6d48_14 (List.replicate 4 .yes) = .clear := by decide
example : check_cb7414ef6d48_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_cb7414ef6d48_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第十五条　建（构）筑物的容貌应当符合下列规定：
（一）具有历史保护价值或者时代特征的建（构）筑物保持其原有的风貌特色；
（二）新建、扩建、改建的建（构）筑物符合规划设计要求，造型、装饰等与周边环境协调，体现古郡新城的融合；
（三）临街建（构）筑物外立面保持整洁和完好，并按照城市容貌标准定期清洗、粉刷、油饰；建（构）筑物外立面破损、污损的，应当及时修复；
（四）临街建筑物的顶部、阳台外、外走廊以及窗外不得设置有碍市容的设施，不得堆放、吊挂有碍市容的物品，不得擅自设置遮雨（阳）棚；设置安全网的，安全网不得超出墙体；
（五）临街建（构）筑物的外立面安装空调设备托架、空调机凝水管道、公用电视接收系统设施应当符合城市容貌标准；依附建筑物设置的电力、通信等线路应当摆放整齐、有序。
分项义务 · 「建（构）筑物的容貌应当符合下列规定：」
-/
def check_cb7414ef6d48_15 := review .obligation 5
theorem rule_cb7414ef6d48_15 (xs : List Item) :
    check_cb7414ef6d48_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cb7414ef6d48_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cb7414ef6d48_15 (List.replicate 5 .yes) = .clear := by decide
example : check_cb7414ef6d48_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_cb7414ef6d48_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第三十七条　在建设工地现场作业的，应当遵守下列规定：
（一）按照规定标准设置围墙、硬质密闭围挡，保持临街立面整洁；
（二）物料堆放整齐，采取覆盖、洒水、湿法作业等抑尘措施；
（三）设置沉淀池，按规定排水，不得污染路面和直接排入城市排水管网；
（四）对施工现场道路进行硬化，并在出口处设置车辆冲洗设施，施工车辆冲洗干净后方可上路行驶；
（五）现场作业结束后，及时清运建筑垃圾，平整场地，保持周边环境清洁。
分项义务 · 「在建设工地现场作业的，应当遵守下列规定：」
-/
def check_cb7414ef6d48_37 := review .obligation 5
theorem rule_cb7414ef6d48_37 (xs : List Item) :
    check_cb7414ef6d48_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cb7414ef6d48_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cb7414ef6d48_37 (List.replicate 5 .yes) = .clear := by decide
example : check_cb7414ef6d48_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_cb7414ef6d48_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第二条　本条例适用于本市行政区域内的城市道路规划、建设、养护、维修和路政管理。
地域和事项 · 「本条例适用于本市行政区域内的城市道路规划、建设、养护、维修和路政管理。」
-/
def domain_64044345efd6_2 : Domain := ⟨"广西壮族自治区", "贵港市", "的城市道路规划、建设、养护、维修和路政管理", false⟩
def check_64044345efd6_2 := route domain_64044345efd6_2
theorem rule_64044345efd6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64044345efd6_2 p c fact other = .included ↔ territory domain_64044345efd6_2 p c ∧
    fact domain_64044345efd6_2.subject = .yes ∧ (domain_64044345efd6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64044345efd6_2 p c fact other
example : check_64044345efd6_2 "广西壮族自治区" "贵港市" (fun _ => .yes) .no = .included := by decide
example : check_64044345efd6_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64044345efd6_2 "广西壮族自治区" "贵港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第二十九条　经许可临时占用城市道路的，占道单位或者个人应当做好相关安全防护工作，并协助公安机关交通管理部门保障道路安全畅通。
临时占用城市道路进行施工作业的，施工单位应当遵守下列规定：
（一）在通行道口和施工现场周边设置警示标志和夜间警示灯，工程险要处还应当设置安全防护设施；
（二）临时封闭城市道路的，应当按照公安机关交通管理部门的规定向社会发布通告后方可占用施工；
（三）遇下雨等特殊天气时，应当在施工现场周围危险地段设置警示标志，并及时清除积水；
（四）施工用料在批准占用的范围内堆放整齐；
（五）及时清运施工作业留下的物料和垃圾；
（六）法律、法规和规章的其他规定。
经许可临时占用城市道路的，不得损坏城市道路；施工损坏城市道路和其他公共设施的，应当及时修复。
分项义务 · 「临时占用城市道路进行施工作业的，施工单位应当遵守下列规定：」
-/
def check_64044345efd6_29 := review .obligation 6
theorem rule_64044345efd6_29 (xs : List Item) :
    check_64044345efd6_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_64044345efd6_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_64044345efd6_29 (List.replicate 6 .yes) = .clear := by decide
example : check_64044345efd6_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_64044345efd6_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第三十四条　经许可挖掘城市道路的，应当遵守下列规定：
（一）严格按照许可的施工方案、位置、面积、用途及期限挖掘；
（二）在施工现场悬挂挖掘道路许可文件；
（三）在施工现场设置警示标志、围挡等安全防围设施；
（四）施工材料按照许可位置堆放，弃土及时外运，保持道路畅通；
（五）施工污水经沉淀处理后，方可排入市政排水管道；
（六）敷设地下管线的，后敷设的避让先敷设的、压力管道避让自流管道、可弯管道避让不可弯管道，并且按规划埋设深度和管孔数量要求施工；
（七）按照恢复道路施工方案修复道路，修复后的道路应当满足其使用功能和结构安全，且质量不得低于挖掘前的水平；
（八）涉及通行安全、施工安全、施工环保的其他规定。
分项义务 · 「经许可挖掘城市道路的，应当遵守下列规定：」
-/
def check_64044345efd6_34 := review .obligation 8
theorem rule_64044345efd6_34 (xs : List Item) :
    check_64044345efd6_34 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_64044345efd6_34 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_64044345efd6_34 (List.replicate 8 .yes) = .clear := by decide
example : check_64044345efd6_34 (List.replicate 8 .unknown) = .pending := by decide
example : check_64044345efd6_34 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文
第二条　本市行政区域内金田起义遗址的保护、管理和利用等活动，适用本条例。
地域和事项 · 「本市行政区域内金田起义遗址的保护、管理和利用等活动，适用本条例。」
-/
def domain_39860db91a69_2 : Domain := ⟨"广西壮族自治区", "贵港市", "金田起义遗址的保护、管理和利用等活动", false⟩
def check_39860db91a69_2 := route domain_39860db91a69_2
theorem rule_39860db91a69_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_39860db91a69_2 p c fact other = .included ↔ territory domain_39860db91a69_2 p c ∧
    fact domain_39860db91a69_2.subject = .yes ∧ (domain_39860db91a69_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_39860db91a69_2 p c fact other
example : check_39860db91a69_2 "广西壮族自治区" "贵港市" (fun _ => .yes) .no = .included := by decide
example : check_39860db91a69_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_39860db91a69_2 "广西壮族自治区" "贵港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文
第十六条　园林行政主管部门应当做好生态园内的植树绿化、护林防火和林木病虫害防治工作，切实保护好林木植被和动、植物物种的生长、栖息环境，维护生物多样性，任何单位和个人不得有下列行为：
（一）损坏绿地草坪，擅自采摘花草、果实；
（二）擅自砍伐林木、采挖植物；
（三）擅自野外用火；
（四）其他破坏行为。
生态园内应当种植适合本地生长、具有生态特性且有树相和观赏价值的树木、花草。禁止新种植用材林，已有存量的轮伐期不足十年的用材林应当适时进行更植。
分项禁止 · 「园林行政主管部门应当做好生态园内的植树绿化、护林防火和林木病虫害防治工作，切实保护好林木植被和动、植物物种的生长、栖息环境，维护生物多样性，任何单位和个人不得有下列行为：」
-/
def check_75bb43cd6416_16 := review .prohibition 4
theorem rule_75bb43cd6416_16 (xs : List Item) :
    check_75bb43cd6416_16 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_75bb43cd6416_16 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_75bb43cd6416_16 (List.replicate 4 .no) = .clear := by decide
example : check_75bb43cd6416_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_75bb43cd6416_16 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第九条　严格控制电子显示屏广告设施设置。电子显示屏广告设施设置除遵守本条例第八条规定外，还应当遵守下列规定：
（一）不得在道路交叉口视距三角形五十米范围内以及朝向道路来车方向设置；
（二）不得播放声音；
（三）设置在商业街区的，夜间亮度不得超过一千坎德拉/平方米；设置在其他区域的，夜间亮度不得超过四百坎德拉/平方米；
（四）限设区内只能设置公共信息电子显示装置；
（五）开启时间不得早于七时三十分，关闭时间不得超过二十二时三十分。遇重大节日或者重要活动时，市、县（市）人民政府可以适当调整，并向社会公布。
分项义务 · 「电子显示屏广告设施设置除遵守本条例第八条规定外，还应当遵守下列规定：」
-/
def check_25818a237a10_9 := review .obligation 5
theorem rule_25818a237a10_9 (xs : List Item) :
    check_25818a237a10_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_25818a237a10_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_25818a237a10_9 (List.replicate 5 .yes) = .clear := by decide
example : check_25818a237a10_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_25818a237a10_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第十三条　设置招牌应当符合下列规定：
（一）符合招牌设置技术规范要求；
（二）与市容景观和周围环境相协调；
（三）按相关规范配置夜景光源；
（四）不影响建筑物采光、通风、人员疏散和灭火救援等正常功能；
（五）不得占用城市道路、公共绿地等市政公共设施。
除临街第一层经营性用房外，多个单位共用同一建筑物且需设置招牌的，应当由该建筑物的所有人或者管理人在建筑物及其附属设施或者建筑用地范围内的场地上，统一规范设置。
分项义务 · 「设置招牌应当符合下列规定：」
-/
def check_25818a237a10_13 := review .obligation 5
theorem rule_25818a237a10_13 (xs : List Item) :
    check_25818a237a10_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_25818a237a10_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_25818a237a10_13 (List.replicate 5 .yes) = .clear := by decide
example : check_25818a237a10_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_25818a237a10_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文
第二条　本规定适用于本市行政区域内扬尘污染防治及其监督管理活动。
本规定所称的扬尘污染，是指建设工程施工、工业生产、物料堆放和装卸运输、公共场所与道路养护、园林绿化、开矿采石取土等活动以及城市化管理区域内裸露地面在自然力或者人力作用下产生的粉尘颗粒物对大气环境造成的污染。
地域和事项 · 「本规定适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_796a87682c36_2 : Domain := ⟨"广西壮族自治区", "贵港市", "扬尘污染防治及其监督管理活动", false⟩
def check_796a87682c36_2 := route domain_796a87682c36_2
theorem rule_796a87682c36_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_796a87682c36_2 p c fact other = .included ↔ territory domain_796a87682c36_2 p c ∧
    fact domain_796a87682c36_2.subject = .yes ∧ (domain_796a87682c36_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_796a87682c36_2 p c fact other
example : check_796a87682c36_2 "广西壮族自治区" "贵港市" (fun _ => .yes) .no = .included := by decide
example : check_796a87682c36_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_796a87682c36_2 "广西壮族自治区" "贵港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵港市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
原文
第二条　本市行政区域内文明行为促进及其相关工作，适用本规定。
地域和事项 · 「本市行政区域内文明行为促进及其相关工作，适用本规定。」
-/
def domain_5defb0597a9a_2 : Domain := ⟨"广西壮族自治区", "贵港市", "文明行为促进及其相关工作", false⟩
def check_5defb0597a9a_2 := route domain_5defb0597a9a_2
theorem rule_5defb0597a9a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5defb0597a9a_2 p c fact other = .included ↔ territory domain_5defb0597a9a_2 p c ∧
    fact domain_5defb0597a9a_2.subject = .yes ∧ (domain_5defb0597a9a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5defb0597a9a_2 p c fact other
example : check_5defb0597a9a_2 "广西壮族自治区" "贵港市" (fun _ => .yes) .no = .included := by decide
example : check_5defb0597a9a_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5defb0597a9a_2 "广西壮族自治区" "贵港市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵港市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d
原文
第十一条　在禁止燃放区域、地点外，燃放烟花爆竹应当遵守下列规定：
（一）不得向行人、车辆、建筑物、构筑物等投掷烟花爆竹；
（二）不得妨碍行人、车辆安全通行和影响交通秩序；
（三）未经行政许可不得燃放专业燃放类烟花爆竹；
（四）不得采用其他危害公共安全和人身、财产安全的方式燃放。
分项义务 · 「在禁止燃放区域、地点外，燃放烟花爆竹应当遵守下列规定：」
-/
def check_40c5c9fb2cc4_11 := review .obligation 4
theorem rule_40c5c9fb2cc4_11 (xs : List Item) :
    check_40c5c9fb2cc4_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_40c5c9fb2cc4_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_40c5c9fb2cc4_11 (List.replicate 4 .yes) = .clear := by decide
example : check_40c5c9fb2cc4_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_40c5c9fb2cc4_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文
第四条　立法应当遵循下列原则：
（一）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障以中国式现代化全面推进中华民族伟大复兴；
（二）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（三）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；
（四）体现人民的意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（六）倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（七）适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用。
分项义务 · 「立法应当遵循下列原则：」
-/
def check_220289818c48_4 := review .obligation 7
theorem rule_220289818c48_4 (xs : List Item) :
    check_220289818c48_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_220289818c48_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_220289818c48_4 (List.replicate 7 .yes) = .clear := by decide
example : check_220289818c48_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_220289818c48_4 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
