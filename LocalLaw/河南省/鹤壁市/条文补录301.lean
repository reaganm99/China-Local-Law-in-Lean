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

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文
第二条　本市行政区域内传统村落的规划、建设、管理和利用等，适用本条例。
地域和事项 · 「本市行政区域内传统村落的规划、建设、管理和利用等，适用本条例。」
-/
def domain_dae0d98ef92d_2 : Domain := ⟨"河南省", "鹤壁市", "传统村落的规划、建设、管理和利用等", false⟩
def check_dae0d98ef92d_2 := route domain_dae0d98ef92d_2
theorem rule_dae0d98ef92d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dae0d98ef92d_2 p c fact other = .included ↔ territory domain_dae0d98ef92d_2 p c ∧
    fact domain_dae0d98ef92d_2.subject = .yes ∧ (domain_dae0d98ef92d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dae0d98ef92d_2 p c fact other
example : check_dae0d98ef92d_2 "河南省" "鹤壁市" (fun _ => .yes) .no = .included := by decide
example : check_dae0d98ef92d_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dae0d98ef92d_2 "河南省" "鹤壁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文
第八条　传统村落所在地村民委员会履行下列职责：
（一）参与编制和配合实施传统村落保护发展规划；
（二）宣传传统村落保护相关法律、法规，增强村民传统村落保护意识；
（三）劝阻和制止违反传统村落保护规定的行为，并及时向乡（镇）人民政府、街道办事处报告。
分项义务 · 「传统村落所在地村民委员会履行下列职责：」
-/
def check_dae0d98ef92d_8 := review .obligation 3
theorem rule_dae0d98ef92d_8 (xs : List Item) :
    check_dae0d98ef92d_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_dae0d98ef92d_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_dae0d98ef92d_8 (List.replicate 3 .yes) = .clear := by decide
example : check_dae0d98ef92d_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_dae0d98ef92d_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文
第六条　市、县、区城市管理主管部门依法确定的公园管理机构履行下列职责：
（一）执行安全管理制度，落实安全管理措施；
（二）保持园林绿化景观和园容园貌良好；
（三）定期对各类设施设备进行检查维护，并保障其正常使用；
（四）管理公园游憩健身、文化娱乐和配套服务等活动；
（五）维护正常游览秩序，制止损坏设施、破坏景观的行为；
（六）其他应当履行的职责。
分项义务 · 「市、县、区城市管理主管部门依法确定的公园管理机构履行下列职责：」
-/
def check_5c0c15245c16_6 := review .obligation 6
theorem rule_5c0c15245c16_6 (xs : List Item) :
    check_5c0c15245c16_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5c0c15245c16_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5c0c15245c16_6 (List.replicate 6 .yes) = .clear := by decide
example : check_5c0c15245c16_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_5c0c15245c16_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文
第八条　编制公园体系规划应当符合下列要求：
（一）一刻钟生活圈建设规范；
（二）结合水环境治理、废弃地生态修复、老旧小区改造规划建设公园；
（三）与城市道路、交通等基础设施相协调，合理设置停车场、预留公交车停靠站点，并保障公园内交通微循环与城市绿道绿廊等慢行交通系统有效衔接；
（四）科学布局防灾避险、人民防空和地下空间开发利用；
（五）优先选择具有文化内涵和地方特色的区域；
（六）法律、法规规定的其他要求。
分项义务 · 「编制公园体系规划应当符合下列要求：」
-/
def check_5c0c15245c16_8 := review .obligation 6
theorem rule_5c0c15245c16_8 (xs : List Item) :
    check_5c0c15245c16_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5c0c15245c16_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5c0c15245c16_8 (List.replicate 6 .yes) = .clear := by decide
example : check_5c0c15245c16_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_5c0c15245c16_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文
第二条　本市行政区域内卫河流域的水生态保护、水灾害防治及其监督管理等活动，适用本条例。
本条例所称卫河流域，是指本市境内卫河干流及其淇河、共产主义渠等支流汇水面积内的水域和陆域。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内卫河流域的水生态保护、水灾害防治及其监督管理等活动，适用本条例。」
-/
def domain_856b8d6d6417_2 : Domain := ⟨"河南省", "鹤壁市", "卫河流域的水生态保护、水灾害防治及其监督管理等活动", false⟩
def check_856b8d6d6417_2 := route domain_856b8d6d6417_2
theorem rule_856b8d6d6417_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_856b8d6d6417_2 p c fact other = .included ↔ territory domain_856b8d6d6417_2 p c ∧
    fact domain_856b8d6d6417_2.subject = .yes ∧ (domain_856b8d6d6417_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_856b8d6d6417_2 p c fact other
example : check_856b8d6d6417_2 "河南省" "鹤壁市" (fun _ => .yes) .no = .included := by decide
example : check_856b8d6d6417_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_856b8d6d6417_2 "河南省" "鹤壁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文
第十三条　城市生活垃圾分类管理责任人应当履行下列职责：
（一）建立生活垃圾分类日常管理制度，公示生活垃圾投放的时间、地点和方式等；
（二）在责任范围内开展生活垃圾分类宣传；
（三）按照规定设置生活垃圾分类收集容器，并定期清洁、维护；
（四）引导责任区内的单位和个人进行生活垃圾分类投放；
（五）将生活垃圾交由符合要求的企业收集、运输，签订运输服务合同，并做好相关记录；
（六）法律、法规规定的其他职责。
分项义务 · 「城市生活垃圾分类管理责任人应当履行下列职责：」
-/
def check_2c08dbbbb647_13 := review .obligation 6
theorem rule_2c08dbbbb647_13 (xs : List Item) :
    check_2c08dbbbb647_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2c08dbbbb647_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2c08dbbbb647_13 (List.replicate 6 .yes) = .clear := by decide
example : check_2c08dbbbb647_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_2c08dbbbb647_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文
第十四条　城市生活垃圾的投放、收集和处理应当遵守下列规定：
（一）可回收物投放至可回收物收集容器、收集场所，管理责任人对可回收物实行定期或者预约收集、运输至垃圾分拣中心或者暂存中心，交由再生资源回收利用企业处理；
（二）有害垃圾投放至有害垃圾收集容器，或者交给有害垃圾回收站点，管理责任人对有害垃圾实行预约收集或者暂存至有害垃圾暂存中心，由具备相应资质的企业按照规定进行资源化利用或者无害化处理；
（三）厨余垃圾投放至厨余垃圾收集容器，管理责任人实行每日收集、运输至生活垃圾转运站或者处理场所，由具备相应资质的企业进行资源化、无害化处理；
（四）其他垃圾投放至其他垃圾收集容器，管理责任人实行每日收集、运输至生活垃圾转运站或者处理场所，由具备相应资质的企业采用焚烧发电等方式进行无害化处理。
禁止将不同种类的生活垃圾混合投放。
分项义务 · 「城市生活垃圾的投放、收集和处理应当遵守下列规定：」
-/
def check_2c08dbbbb647_14 := review .obligation 4
theorem rule_2c08dbbbb647_14 (xs : List Item) :
    check_2c08dbbbb647_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2c08dbbbb647_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2c08dbbbb647_14 (List.replicate 4 .yes) = .clear := by decide
example : check_2c08dbbbb647_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_2c08dbbbb647_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文
第十七条　城市生活垃圾收集、运输企业应当遵守下列规定：
（一）配备符合要求的绿色环保运输车辆，有明显的标志；
（二）按照规定的时段、地点、路线分类收集、运输生活垃圾，不得混装混运；
（三）运输过程中不得随意倾倒、丢弃、遗撒、滴漏；
（四）建立管理台账，制定应急预案，并按规定向环境卫生主管部门报备；
（五）不得擅自停业、停运；
（六）其他有关城市生活垃圾分类收集、运输的规定。
分项义务 · 「城市生活垃圾收集、运输企业应当遵守下列规定：」
-/
def check_2c08dbbbb647_17 := review .obligation 6
theorem rule_2c08dbbbb647_17 (xs : List Item) :
    check_2c08dbbbb647_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2c08dbbbb647_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2c08dbbbb647_17 (List.replicate 6 .yes) = .clear := by decide
example : check_2c08dbbbb647_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_2c08dbbbb647_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文
第十八条　生活垃圾中转站应当遵守下列规定：
（一）保持生活垃圾设施设备完好，作业场地和周边环境干净整洁；
（二）设置消毒、杀虫、杀鼠等装置，并定期消杀；
（三）设置交通指示、烟火管制指示等安全标志；
（四）法律、法规以及相关技术规范规定的其他事项。
分项义务 · 「生活垃圾中转站应当遵守下列规定：」
-/
def check_2c08dbbbb647_18 := review .obligation 4
theorem rule_2c08dbbbb647_18 (xs : List Item) :
    check_2c08dbbbb647_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2c08dbbbb647_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2c08dbbbb647_18 (List.replicate 4 .yes) = .clear := by decide
example : check_2c08dbbbb647_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_2c08dbbbb647_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文
第二条　本市行政区域内居家社区养老服务及其监督管理活动，适用本条例。
本条例所称居家社区养老服务，是指以家庭为基础，以社区（村）为依托，由政府提供的基本公共服务、企业事业单位和社会组织提供的专业化服务、基层群众性自治组织和志愿者提供的公益服务组成，满足老年人需求的养老服务。
居家社区养老服务主要包括下列内容：
（一）生活照料、助餐、助浴、助洁、助行、代缴代购等日常生活服务；
（二）居家护理、健康管理、医疗康复、安宁疗护等健康护理服务；
（三）关怀访视、心理咨询、情绪疏导等精神慰藉服务；
（四）法律咨询、识骗防骗宣传、人民调解、法律援助等法律服务；
（五）安全指导、紧急救援等安全保障服务；
（六）教育培训、文化娱乐、体育健身、休闲养生等服务；
（七）其他适合老年人的服务。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内居家社区养老服务及其监督管理活动，适用本条例。」
-/
def domain_cf4b205d10d3_2 : Domain := ⟨"河南省", "鹤壁市", "居家社区养老服务及其监督管理活动", false⟩
def check_cf4b205d10d3_2 := route domain_cf4b205d10d3_2
theorem rule_cf4b205d10d3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cf4b205d10d3_2 p c fact other = .included ↔ territory domain_cf4b205d10d3_2 p c ∧
    fact domain_cf4b205d10d3_2.subject = .yes ∧ (domain_cf4b205d10d3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cf4b205d10d3_2 p c fact other
example : check_cf4b205d10d3_2 "河南省" "鹤壁市" (fun _ => .yes) .no = .included := by decide
example : check_cf4b205d10d3_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cf4b205d10d3_2 "河南省" "鹤壁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文
第二条　本市行政区域内的循环经济生态城市建设，适用本条例。
本条例所称循环经济生态城市建设，是指为实现循环经济生态城市发展而从事的资源再利用、节能减排、海绵城市建设及其相关活动。
本条例未作规定的，适用有关法律、法规规定。
地域和事项 · 「本市行政区域内的循环经济生态城市建设，适用本条例。」
-/
def domain_815670e9a2aa_2 : Domain := ⟨"河南省", "鹤壁市", "的循环经济生态城市建设", false⟩
def check_815670e9a2aa_2 := route domain_815670e9a2aa_2
theorem rule_815670e9a2aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_815670e9a2aa_2 p c fact other = .included ↔ territory domain_815670e9a2aa_2 p c ∧
    fact domain_815670e9a2aa_2.subject = .yes ∧ (domain_815670e9a2aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_815670e9a2aa_2 p c fact other
example : check_815670e9a2aa_2 "河南省" "鹤壁市" (fun _ => .yes) .no = .included := by decide
example : check_815670e9a2aa_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_815670e9a2aa_2 "河南省" "鹤壁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文
第十八条　在淇河堤防和护堤地内禁止下列行为：
（一）种植农作物；
（二）晾晒粮食、堆放物料；
（三）挖窖、葬坟；
（四）建设房屋以及其他固定或者临时建（构）筑物；
（五）其他影响堤防安全的行为。
除执行紧急任务的警车、消防车、救护车、工程抢险车和河务管理车辆外，禁止其他机动车在淇河步道上通行。
分项禁止 · 「在淇河堤防和护堤地内禁止下列行为：」
-/
def check_b57c8a14ed80_18 := review .prohibition 5
theorem rule_b57c8a14ed80_18 (xs : List Item) :
    check_b57c8a14ed80_18 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_b57c8a14ed80_18 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_b57c8a14ed80_18 (List.replicate 5 .no) = .clear := by decide
example : check_b57c8a14ed80_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_b57c8a14ed80_18 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《鹤壁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f
原文
第二条　本市行政区域内社会治安综合治理工作，适用本条例。
地域和事项 · 「本市行政区域内社会治安综合治理工作，适用本条例。」
-/
def domain_5b8ddd52f0e3_2 : Domain := ⟨"河南省", "鹤壁市", "社会治安综合治理工作", false⟩
def check_5b8ddd52f0e3_2 := route domain_5b8ddd52f0e3_2
theorem rule_5b8ddd52f0e3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5b8ddd52f0e3_2 p c fact other = .included ↔ territory domain_5b8ddd52f0e3_2 p c ∧
    fact domain_5b8ddd52f0e3_2.subject = .yes ∧ (domain_5b8ddd52f0e3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5b8ddd52f0e3_2 p c fact other
example : check_5b8ddd52f0e3_2 "河南省" "鹤壁市" (fun _ => .yes) .no = .included := by decide
example : check_5b8ddd52f0e3_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5b8ddd52f0e3_2 "河南省" "鹤壁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文
第十二条　在辛村遗址保护范围内，禁止下列行为：
（一）擅自移动、拆除保护标志和界桩；
（二）损坏文物保护设施；
（三）打井、采砂；
（四）擅自取土以及开挖基坑、基槽、沟渠等；
（五）种植危害遗址安全的深根系植物；
（六)其他影响遗址安全的行为。
前款规定的危害遗址安全的深根系植物名录由市人民政府制定并公布。因限制种植给单位或者个人合法权益造成损失的，依法给予补偿。
分项禁止 · 「在辛村遗址保护范围内，禁止下列行为：」
-/
def check_1caf5587da9b_12 := review .prohibition 6
theorem rule_1caf5587da9b_12 (xs : List Item) :
    check_1caf5587da9b_12 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_1caf5587da9b_12 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_1caf5587da9b_12 (List.replicate 6 .no) = .clear := by decide
example : check_1caf5587da9b_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_1caf5587da9b_12 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
