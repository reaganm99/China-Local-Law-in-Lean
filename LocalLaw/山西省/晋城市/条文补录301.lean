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

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文
第二条　本市行政区域内全域旅游的规划、产业发展、服务保障、监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内全域旅游的规划、产业发展、服务保障、监督管理等活动，适用本条例。」
-/
def domain_97b272618250_2 : Domain := ⟨"山西省", "晋城市", "全域旅游的规划、产业发展、服务保障、监督管理等活动", false⟩
def check_97b272618250_2 := route domain_97b272618250_2
theorem rule_97b272618250_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97b272618250_2 p c fact other = .included ↔ territory domain_97b272618250_2 p c ∧
    fact domain_97b272618250_2.subject = .yes ∧ (domain_97b272618250_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97b272618250_2 p c fact other
example : check_97b272618250_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_97b272618250_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97b272618250_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文
第二条　本条例适用于本市行政区域内全民健身场地设施的规划、建设、使用、维护及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内全民健身场地设施的规划、建设、使用、维护及其监督管理活动。」
-/
def domain_3d0e9796345c_2 : Domain := ⟨"山西省", "晋城市", "全民健身场地设施的规划、建设、使用、维护及其监督管理活动", false⟩
def check_3d0e9796345c_2 := route domain_3d0e9796345c_2
theorem rule_3d0e9796345c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d0e9796345c_2 p c fact other = .included ↔ territory domain_3d0e9796345c_2 p c ∧
    fact domain_3d0e9796345c_2.subject = .yes ∧ (domain_3d0e9796345c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d0e9796345c_2 p c fact other
example : check_3d0e9796345c_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_3d0e9796345c_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d0e9796345c_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文
第二十二条　全民健身场地设施管理维护责任单位应当履行下列职责：
（一）建立全民健身场地设施安全管理制度和服务制度；
（二）公示服务项目、开放时间、收费标准和联系方式等事项；
（三）在醒目位置标明设施的使用方法、注意事项以及安全警示标志；
（四）使用符合国家标准的设施，并定期检查、维护，保证设施的安全完好和正常使用；
（五）向未成年人、老年人、残疾人开放的设施，应当根据未成年人、老年人、残疾人的生理和心理特点采取必要的安全防护措施；
（六）其他依法应当履行的职责。
全民健身场地设施管理维护责任单位应当按照规定配备必要的急救设施，并定期开展急救技能培训。
分项义务 · 「全民健身场地设施管理维护责任单位应当履行下列职责：」
-/
def check_3d0e9796345c_22 := review .obligation 6
theorem rule_3d0e9796345c_22 (xs : List Item) :
    check_3d0e9796345c_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3d0e9796345c_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3d0e9796345c_22 (List.replicate 6 .yes) = .clear := by decide
example : check_3d0e9796345c_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_3d0e9796345c_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文
第二条　本条例适用于本市行政区域内公共交通的规划、建设、运营以及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内公共交通的规划、建设、运营以及相关监督管理活动。」
-/
def domain_efc1c5e5ae5d_2 : Domain := ⟨"山西省", "晋城市", "公共交通的规划、建设、运营以及相关监督管理活动", false⟩
def check_efc1c5e5ae5d_2 := route domain_efc1c5e5ae5d_2
theorem rule_efc1c5e5ae5d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_efc1c5e5ae5d_2 p c fact other = .included ↔ territory domain_efc1c5e5ae5d_2 p c ∧
    fact domain_efc1c5e5ae5d_2.subject = .yes ∧ (domain_efc1c5e5ae5d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_efc1c5e5ae5d_2 p c fact other
example : check_efc1c5e5ae5d_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_efc1c5e5ae5d_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_efc1c5e5ae5d_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文
第二十四条　公共交通经营企业应当遵守下列规定：
（一）执行相关行业标准、规范；
（二）按照规定的线路、时间、站点、班次组织运营；
（三）执行规定的票价标准并公布；
（四）对从业人员进行全员安全培训和职业素质培训；
（五）建立智能化信息管理系统；
（六）及时向相关部门提供所需的信息和数据；
（七）对特殊人群减免票价；
（八）执行政府指令性任务；
（九）依法应当遵守的其他规定。
分项义务 · 「公共交通经营企业应当遵守下列规定：」
-/
def check_efc1c5e5ae5d_24 := review .obligation 9
theorem rule_efc1c5e5ae5d_24 (xs : List Item) :
    check_efc1c5e5ae5d_24 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_efc1c5e5ae5d_24 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_efc1c5e5ae5d_24 (List.replicate 9 .yes) = .clear := by decide
example : check_efc1c5e5ae5d_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_efc1c5e5ae5d_24 (List.replicate 8 .no) = .wrongCount := by decide

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文
第二条　本条例适用于本市行政区域内养老服务及其监督管理工作。
本条例所称养老服务，是指在家庭成员承担赡养、扶助和保护义务的基础上，由政府和社会为老年人提供的生活照料、家政服务、健康管理、康复护理、文体娱乐、精神慰藉、紧急救援、临终关怀等服务。
地域和事项 · 「本条例适用于本市行政区域内养老服务及其监督管理工作。」
-/
def domain_63739f6a5d7f_2 : Domain := ⟨"山西省", "晋城市", "养老服务及其监督管理工作", false⟩
def check_63739f6a5d7f_2 := route domain_63739f6a5d7f_2
theorem rule_63739f6a5d7f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_63739f6a5d7f_2 p c fact other = .included ↔ territory domain_63739f6a5d7f_2 p c ∧
    fact domain_63739f6a5d7f_2.subject = .yes ∧ (domain_63739f6a5d7f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_63739f6a5d7f_2 p c fact other
example : check_63739f6a5d7f_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_63739f6a5d7f_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_63739f6a5d7f_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文
第七十一条　市人民代表大会及其常务委员会制定的法规有下列情形之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县级人民代表大会常务委员会，可以向市人民代表大会常务委员会书面提出立法解释要求：
（一）法规的规定需要进一步明确具体含义的；
（二）法规制定后出现新的情况，需要明确适用依据的。
列举情形之一 · 「市人民代表大会及其常务委员会制定的法规有下列情形之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县级人民代表大会常务委员会，可以向市人民代表大会常务委员会书面提出立法解释要求：」
-/
def check_a4984693d1e8_71 := review .alternative 2
theorem rule_a4984693d1e8_71 (xs : List Item) :
    check_a4984693d1e8_71 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_a4984693d1e8_71 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_a4984693d1e8_71 (List.replicate 2 .no) = .clear := by decide
example : check_a4984693d1e8_71 (List.replicate 2 .unknown) = .pending := by decide
example : check_a4984693d1e8_71 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文
第二条　本条例适用于本市行政区域内城市供水、用水及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市供水、用水及相关监督管理活动。」
-/
def domain_5800c291cb21_2 : Domain := ⟨"山西省", "晋城市", "城市供水、用水及相关监督管理活动", false⟩
def check_5800c291cb21_2 := route domain_5800c291cb21_2
theorem rule_5800c291cb21_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5800c291cb21_2 p c fact other = .included ↔ territory domain_5800c291cb21_2 p c ∧
    fact domain_5800c291cb21_2.subject = .yes ∧ (domain_5800c291cb21_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5800c291cb21_2 p c fact other
example : check_5800c291cb21_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_5800c291cb21_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5800c291cb21_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第四条　市、县（市、区）人民政府履行下列职责：
（一）统一领导本行政区域内的城市绿化工作；
（二）制定本行政区域内城市绿化发展目标，建立、实施城市绿化目标责任制；
（三）将城市绿化经费列入财政预算；
（四）鼓励和支持城市绿化科学研究，发展乡土及本地宜生植物，推广病虫害绿色防控技术，促进绿化科技成果转化应用；
（五）建立绿化活动的部门联动和协调机制；
（六）法律、法规规定的其他绿化职责。
分项义务 · 「市、县（市、区）人民政府履行下列职责：」
-/
def check_2d6f0502d85c_4 := review .obligation 6
theorem rule_2d6f0502d85c_4 (xs : List Item) :
    check_2d6f0502d85c_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2d6f0502d85c_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2d6f0502d85c_4 (List.replicate 6 .yes) = .clear := by decide
example : check_2d6f0502d85c_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_2d6f0502d85c_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第二十六条　城市树木有下列情形之一的，城市绿化主管部门应当组织鉴定，并通知督促树木的所有者或者管理者聘请城市绿化专业队伍及时砍伐处理：
（一）发生病虫害无法挽救和自然枯死；
（二）长势极度衰弱，无观赏和保留价值，主干腐朽随时有倾倒危险；
（三）严重倾斜妨碍交通，危害建筑物、构筑物和人身安全；
（四）严重影响身体健康。
树木砍伐处理后应当及时补栽与规划相符合的树木。
列举情形之一 · 「城市树木有下列情形之一的，城市绿化主管部门应当组织鉴定，并通知督促树木的所有者或者管理者聘请城市绿化专业队伍及时砍伐处理：」
-/
def check_2d6f0502d85c_26 := review .alternative 4
theorem rule_2d6f0502d85c_26 (xs : List Item) :
    check_2d6f0502d85c_26 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_2d6f0502d85c_26 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_2d6f0502d85c_26 (List.replicate 4 .no) = .clear := by decide
example : check_2d6f0502d85c_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_2d6f0502d85c_26 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文
第二条　本条例适用于本市行政区域内的基层医疗卫生机构的医疗卫生服务及相应的监督管理活动。
本条例所称基层医疗卫生机构，是指社区卫生服务中心、乡镇卫生院、社区卫生服务站、村卫生室。
地域和事项 · 「本条例适用于本市行政区域内的基层医疗卫生机构的医疗卫生服务及相应的监督管理活动。」
-/
def domain_e566fd6e885a_2 : Domain := ⟨"山西省", "晋城市", "的基层医疗卫生机构的医疗卫生服务及相应的监督管理活动", false⟩
def check_e566fd6e885a_2 := route domain_e566fd6e885a_2
theorem rule_e566fd6e885a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e566fd6e885a_2 p c fact other = .included ↔ territory domain_e566fd6e885a_2 p c ∧
    fact domain_e566fd6e885a_2.subject = .yes ∧ (domain_e566fd6e885a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e566fd6e885a_2 p c fact other
example : check_e566fd6e885a_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_e566fd6e885a_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e566fd6e885a_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_4a6dbf91c731_2 : Domain := ⟨"山西省", "晋城市", "大气污染防治及其监督管理活动", false⟩
def check_4a6dbf91c731_2 := route domain_4a6dbf91c731_2
theorem rule_4a6dbf91c731_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a6dbf91c731_2 p c fact other = .included ↔ territory domain_4a6dbf91c731_2 p c ∧
    fact domain_4a6dbf91c731_2.subject = .yes ∧ (domain_4a6dbf91c731_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a6dbf91c731_2 p c fact other
example : check_4a6dbf91c731_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_4a6dbf91c731_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a6dbf91c731_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文
第十三条　重点保护区以外的泉域保护范围内，应当遵守下列规定：
（一）控制利用孔隙裂隙地下水和岩溶地下水开采；
（二）在岩溶地下水超采区，加快替代水源工程建设，实施关井压采；
（三）永久封堵废弃岩溶地下水井、废弃钻井、废弃煤层气钻孔；
（四）严格控制新建、改建、扩建耗水量大的建设项目；
（五）不得利用渗坑、渗井、溶洞、废弃钻孔等排放工业废水、污水，倾倒有毒有害物质、废渣和垃圾；
（六）不得将生活污水、再生水用于地下作业。
分项义务 · 「重点保护区以外的泉域保护范围内，应当遵守下列规定：」
-/
def check_9391715c42a3_13 := review .obligation 6
theorem rule_9391715c42a3_13 (xs : List Item) :
    check_9391715c42a3_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9391715c42a3_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9391715c42a3_13 (List.replicate 6 .yes) = .clear := by decide
example : check_9391715c42a3_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_9391715c42a3_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文
第十四条　在重点保护区内，除遵守第十三条规定外，还不得有下列行为：
（一）擅自打井、挖泉、截流、引水；
（二）将已污染含水层与未污染含水层的地下水混合开采；
（三）采煤、采煤层气、开矿、开山采石和兴建地下工程；
（四）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（五）排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（六）排放、倾倒工业废水、生活污水；
（七）法律、法规禁止从事的其他行为。
前款第四项规定的建设项目，属于国家、省大型建设项目和重点工程因地形原因无法避让，或者重要民生工程确需经过或者进入泉域重点保护区，经专家充分论证采取严格保护措施后不会对泉域水资源造成污染和影响，由省人民政府水行政主管部门决定批准的除外。
分项禁止 · 「在重点保护区内，除遵守第十三条规定外，还不得有下列行为：」
-/
def check_9391715c42a3_14 := review .prohibition 7
theorem rule_9391715c42a3_14 (xs : List Item) :
    check_9391715c42a3_14 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_9391715c42a3_14 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_9391715c42a3_14 (List.replicate 7 .no) = .clear := by decide
example : check_9391715c42a3_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_9391715c42a3_14 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及其相关活动。」
-/
def domain_e810d1c5a589_2 : Domain := ⟨"山西省", "晋城市", "的文明行为促进工作及其相关活动", false⟩
def check_e810d1c5a589_2 := route domain_e810d1c5a589_2
theorem rule_e810d1c5a589_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e810d1c5a589_2 p c fact other = .included ↔ territory domain_e810d1c5a589_2 p c ∧
    fact domain_e810d1c5a589_2.subject = .yes ∧ (domain_e810d1c5a589_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e810d1c5a589_2 p c fact other
example : check_e810d1c5a589_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_e810d1c5a589_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e810d1c5a589_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文
第十条　公民应当遵守公共环境文明行为规范，不得实施下列行为：
（一）在禁止吸烟的场所内吸烟；
（二）非法张贴、涂写、刻画及挂置宣传物品；
（三）随地吐痰、便溺、扔烟蒂、倾倒污水、丢弃垃圾；
（四）违反规定燃放烟花爆竹；
（五）携犬出户不由成年人牵领，不使用两米以内的牵引带牵领，或者不及时清理犬只排泄物；
（六）在城市居民生活区饲养家禽、家畜等动物，在城乡居民区饲养大型犬、烈性犬等宠物，携带大型犬、烈性犬出入公共场所以及其他人员密集场所；
（七）私自搭建建筑物或者构筑物；
（八）乱拉电线供电动车充电；
（九）在学校、医院、科研单位、图书馆等噪声敏感建筑物集中区域以及住宅小区内，在上午6:30-8:00之外、晚上18:00-21:30之外的时间，播放音响音量超过60分贝，进行广场舞等宣传娱乐活动；
（十）其他损害公共环境的不文明行为。
分项禁止 · 「公民应当遵守公共环境文明行为规范，不得实施下列行为：」
-/
def check_e810d1c5a589_10 := review .prohibition 10
theorem rule_e810d1c5a589_10 (xs : List Item) :
    check_e810d1c5a589_10 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_e810d1c5a589_10 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_e810d1c5a589_10 (List.replicate 10 .no) = .clear := by decide
example : check_e810d1c5a589_10 (List.replicate 10 .unknown) = .pending := by decide
example : check_e810d1c5a589_10 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文
第十一条　公民应当遵守公共秩序文明行为规范，不得实施下列行为：
（一）在建筑物的阳台外、窗外、屋顶、平台等空间堆放、吊挂危害安全的物品；
（二）从建筑物、构筑物等向外抛掷物品；
（三）房屋装修妨碍他人正常生活、学习和工作；
（四）违反规定占道施工；
（五）违规摆摊设点、占道经营、店外经营；
（六）占用或者堵塞盲道、疏散通道、安全出口、消防通道、应急通道；
（七）不在划定的车位有序停放车辆；
（八）损毁或者侵占交通设施、文化体育娱乐设施、旅游设施、绿化设施、无障碍设施等公共设施；
（九）在公共场所停放遗体、搭设灵棚、举办丧事等活动；
（十）观看文艺演出、体育比赛，影响他人或者影响演出、比赛正常进行；
（十一）其他危害公共秩序的不文明行为。
分项禁止 · 「公民应当遵守公共秩序文明行为规范，不得实施下列行为：」
-/
def check_e810d1c5a589_11 := review .prohibition 11
theorem rule_e810d1c5a589_11 (xs : List Item) :
    check_e810d1c5a589_11 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_e810d1c5a589_11 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_e810d1c5a589_11 (List.replicate 11 .no) = .clear := by decide
example : check_e810d1c5a589_11 (List.replicate 11 .unknown) = .pending := by decide
example : check_e810d1c5a589_11 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文
第十二条　公民应当遵守交通文明行为规范，不得实施下列行为：
（一）驾驶或者乘坐机动车时，向车外抛洒物品；
（二）驾驶机动车、非机动车时，违反交通管制规定强行通行，不听劝阻；
（三）行人不服从交通警察指挥，违反道路交通信号指示横穿道路，违反道路通行规定在机动车道、非机动车道上行走或者跨越、倚坐道路隔离设施；
（四）机动车、非机动车驾驶人和行人不避让执行紧急任务的警车、消防车、救护车、工程抢险车等车辆；
（五）乘坐公共交通工具时，将身体部位或携带物品伸出窗外；
（六）在车行道内兜售、发送物品或者乞讨；
（七）移动、涂改交通设施；
（八）其他违反交通文明规范的不文明行为。
分项禁止 · 「公民应当遵守交通文明行为规范，不得实施下列行为：」
-/
def check_e810d1c5a589_12 := review .prohibition 8
theorem rule_e810d1c5a589_12 (xs : List Item) :
    check_e810d1c5a589_12 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_e810d1c5a589_12 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_e810d1c5a589_12 (List.replicate 8 .no) = .clear := by decide
example : check_e810d1c5a589_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_e810d1c5a589_12 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文
第三十四条　停车人应当遵守下列规定：
（一）服从管理人员指挥，停车入位；
（二）按规定缴纳停车费用；
（三）不得损坏停车设施、设备；
（四）不得违法停放载有易燃、易爆、有毒、有害等危险品的机动车；
（五）不得占用、堵塞、封闭消防通道；
（六）不得在盲道、公交站点及设置有禁止停车标志、标线的路段停放；
（七）在限时免费停放的道路临时停车泊位按照规定时间要求停车；
（八）法律、法规规定的其他要求。
分项义务 · 「停车人应当遵守下列规定：」
-/
def check_75f9b2eea2da_34 := review .obligation 8
theorem rule_75f9b2eea2da_34 (xs : List Item) :
    check_75f9b2eea2da_34 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_75f9b2eea2da_34 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_75f9b2eea2da_34 (List.replicate 8 .yes) = .clear := by decide
example : check_75f9b2eea2da_34 (List.replicate 8 .unknown) = .pending := by decide
example : check_75f9b2eea2da_34 (List.replicate 7 .no) = .wrongCount := by decide

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文
第二条　本条例适用于本市行政区域内民宿促进、经营和监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内民宿促进、经营和监督管理等活动。」
-/
def domain_2f93ba61a67d_2 : Domain := ⟨"山西省", "晋城市", "民宿促进、经营和监督管理等活动", false⟩
def check_2f93ba61a67d_2 := route domain_2f93ba61a67d_2
theorem rule_2f93ba61a67d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2f93ba61a67d_2 p c fact other = .included ↔ territory domain_2f93ba61a67d_2 p c ∧
    fact domain_2f93ba61a67d_2.subject = .yes ∧ (domain_2f93ba61a67d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2f93ba61a67d_2 p c fact other
example : check_2f93ba61a67d_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_2f93ba61a67d_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2f93ba61a67d_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文
第二条　本条例适用于本市行政区域内海绵城市的规划建设、运行维护和监督管理等活动。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划建设、运行维护和监督管理等活动。」
-/
def domain_018d9e7c0ba6_2 : Domain := ⟨"山西省", "晋城市", "海绵城市的规划建设、运行维护和监督管理等活动", false⟩
def check_018d9e7c0ba6_2 := route domain_018d9e7c0ba6_2
theorem rule_018d9e7c0ba6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_018d9e7c0ba6_2 p c fact other = .included ↔ territory domain_018d9e7c0ba6_2 p c ∧
    fact domain_018d9e7c0ba6_2.subject = .yes ∧ (domain_018d9e7c0ba6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_018d9e7c0ba6_2 p c fact other
example : check_018d9e7c0ba6_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_018d9e7c0ba6_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_018d9e7c0ba6_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文
第十六条　海绵城市设施应当与建设工程项目主体工程同步设计、同步施工、同步验收、同步交付使用。建设、设计、施工、监理等单位应当遵守下列规定：
（一）建设单位应当在设计招标文件中明确海绵城市建设相关要求；
（二）设计单位在项目方案设计、初步设计和施工图设计中应当设置海绵城市建设专篇；
（三）施工单位应当严格按图施工，对海绵城市建设使用的原材料、半成品、构配件和设备进行检验，隐蔽工程在隐蔽前应当通知建设单位和建设工程质量监督机构进行检查；
（四）监理单位应当依照法律法规以及设计文件、建设工程承包合同，对施工质量实施监理。
分项义务 · 「建设、设计、施工、监理等单位应当遵守下列规定：」
-/
def check_018d9e7c0ba6_16 := review .obligation 4
theorem rule_018d9e7c0ba6_16 (xs : List Item) :
    check_018d9e7c0ba6_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_018d9e7c0ba6_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_018d9e7c0ba6_16 (List.replicate 4 .yes) = .clear := by decide
example : check_018d9e7c0ba6_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_018d9e7c0ba6_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文
第七条　湿地公园管理机构具体负责湿地公园的保护管理工作，依法履行下列职责：
（一）宣传贯彻湿地保护和管理的有关法律、法规；
（二）组织编制湿地公园相关规划并组织实施；
（三）制定实施湿地公园保护和管理制度；
（四）组织开展湿地资源调查和动态监测；
（五）组织开展安全和应急管理工作；
（六）法律、法规规定的其他职责。
分项义务 · 「湿地公园管理机构具体负责湿地公园的保护管理工作，依法履行下列职责：」
-/
def check_2b42f313ba9f_7 := review .obligation 6
theorem rule_2b42f313ba9f_7 (xs : List Item) :
    check_2b42f313ba9f_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2b42f313ba9f_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2b42f313ba9f_7 (List.replicate 6 .yes) = .clear := by decide
example : check_2b42f313ba9f_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_2b42f313ba9f_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第二条　本市行政区域内的物业管理及相关监督管理活动，适用本条例。
本条例所称物业管理，是指业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，对物业管理区域内的建筑物以及配套的设施设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和秩序的活动。
地域和事项 · 「本市行政区域内的物业管理及相关监督管理活动，适用本条例。」
-/
def domain_c1de956f4ed7_2 : Domain := ⟨"山西省", "晋城市", "的物业管理及相关监督管理活动", false⟩
def check_c1de956f4ed7_2 := route domain_c1de956f4ed7_2
theorem rule_c1de956f4ed7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c1de956f4ed7_2 p c fact other = .included ↔ territory domain_c1de956f4ed7_2 p c ∧
    fact domain_c1de956f4ed7_2.subject = .yes ∧ (domain_c1de956f4ed7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c1de956f4ed7_2 p c fact other
example : check_c1de956f4ed7_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_c1de956f4ed7_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c1de956f4ed7_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第六条　街道办事处、乡（镇）人民政府负责统筹、协调、监督本辖区内物业管理活动，履行下列职责：
（一）组织、指导设立业主大会、选举业主委员会、组建物业管理委员会，并办理备案手续；
（二）监督业主委员会、物业管理委员会和物业服务人履行职责，组织开展物业服务质量评价；
（三）建立业主委员会换届审计制度；
（四）监管物业管理区域公共收益收支情况；
（五）指导物业承接查验，督促项目有序交接，监督物业服务人规范管理和使用物业管理区域公共资产；
（六）建立健全居住社区综合治理工作制度，协调解决物业管理重点难点问题。
居（村）民委员会应当协助街道办事处、乡（镇）人民政府建立健全物业管理机制，参与监督管理辖区内物业管理活动。
分项义务 · 「街道办事处、乡（镇）人民政府负责统筹、协调、监督本辖区内物业管理活动，履行下列职责：」
-/
def check_c1de956f4ed7_6 := review .obligation 6
theorem rule_c1de956f4ed7_6 (xs : List Item) :
    check_c1de956f4ed7_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c1de956f4ed7_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c1de956f4ed7_6 (List.replicate 6 .yes) = .clear := by decide
example : check_c1de956f4ed7_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_c1de956f4ed7_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文
第三十条　生活垃圾分类管理责任人应当遵守下列规定：
（一）建立生活垃圾分类日常管理制度；
（二）在责任范围内开展生活垃圾分类知识宣传，指定专人负责指导、监督单位和个人进行生活垃圾分类；
（三）按照相关规定设置生活垃圾分类收集容器，保持收集容器完好，并及时清洗、消毒杀菌；
（四）明确不同种类生活垃圾的投放时间、地点，分类收集、贮存生活垃圾；
（五）将达到分类标准的生活垃圾交由符合要求的单位收集、运输，并与其签订生活垃圾收集运输服务合同；
（六）纠正不符合生活垃圾分类投放要求的行为。
分项义务 · 「生活垃圾分类管理责任人应当遵守下列规定：」
-/
def check_f9da8cd4ec11_30 := review .obligation 6
theorem rule_f9da8cd4ec11_30 (xs : List Item) :
    check_f9da8cd4ec11_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f9da8cd4ec11_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f9da8cd4ec11_30 (List.replicate 6 .yes) = .clear := by decide
example : check_f9da8cd4ec11_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_f9da8cd4ec11_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文
第三十三条　产生生活垃圾的单位和个人是生活垃圾分类投放的责任主体，应当履行生活垃圾分类投放义务。
生活垃圾分类投放应当遵守下列规定：
（一）可回收物应当投放至可回收物收集容器或者交售给再生资源回收经营者；
（二）有害垃圾、其他垃圾应当分别投放至相应标识的生活垃圾回收站点或者生活垃圾收集容器；
（三）厨余垃圾应当滤出水分后投放至厨余垃圾收集容器；
（四）家具、废旧电器等体积大、整体性强，或者需要拆分再处理的大件垃圾，应当放置于指定区域；
（五）装修垃圾应当装袋并且按照规定的时间、地点和要求单独堆放；
（六）不得随意倾倒、抛洒、堆放或者焚烧生活垃圾。
分项义务 · 「生活垃圾分类投放应当遵守下列规定：」
-/
def check_f9da8cd4ec11_33 := review .obligation 6
theorem rule_f9da8cd4ec11_33 (xs : List Item) :
    check_f9da8cd4ec11_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f9da8cd4ec11_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f9da8cd4ec11_33 (List.replicate 6 .yes) = .clear := by decide
example : check_f9da8cd4ec11_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_f9da8cd4ec11_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文
第三十九条　生活垃圾的收集、运输单位，应当遵守下列规定：
（一）使用符合国家规定和本市生活垃圾类别标志、标识的密闭化车辆，防止污水滴漏、扬尘等；
（二）按照规定的时间、地点、路线，将生活垃圾分类收集、运输至指定场所；
（三）收集、运输过程中不得沿途丢弃、遗撒生活垃圾；
（四）按照生活垃圾分类管理部门的规定，如实记录收集的生活垃圾类别、数量和运输去向；
（五）将收集、运输的生活垃圾交由具备相应资质条件的单位进行无害化处理；
（六）其他有关法律、法规的规定和行业规范、操作规程。
分项义务 · 「生活垃圾的收集、运输单位，应当遵守下列规定：」
-/
def check_f9da8cd4ec11_39 := review .obligation 6
theorem rule_f9da8cd4ec11_39 (xs : List Item) :
    check_f9da8cd4ec11_39 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f9da8cd4ec11_39 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f9da8cd4ec11_39 (List.replicate 6 .yes) = .clear := by decide
example : check_f9da8cd4ec11_39 (List.replicate 6 .unknown) = .pending := by decide
example : check_f9da8cd4ec11_39 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文
第四十三条　生活垃圾处理单位，应当遵守下列规定：
（一）按照国家、省有关规定和技术标准，配备处理设施设备，保持设施设备正常运行；
（二）按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止二次污染；
（三）按照处理经营协议，接收交付处理的生活垃圾；
（四）如实记录接收处理的生活垃圾来源、种类、数量以及再生产品的品种、数量等信息；
（五）法律、法规的其他规定。
鼓励生活垃圾处理单位投保环境污染责任保险。
分项义务 · 「生活垃圾处理单位，应当遵守下列规定：」
-/
def check_f9da8cd4ec11_43 := review .obligation 5
theorem rule_f9da8cd4ec11_43 (xs : List Item) :
    check_f9da8cd4ec11_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f9da8cd4ec11_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f9da8cd4ec11_43 (List.replicate 5 .yes) = .clear := by decide
example : check_f9da8cd4ec11_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_f9da8cd4ec11_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第二条　本条例适用于本市行政区域内电动车的生产、销售、维修、登记、通行以及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内电动车的生产、销售、维修、登记、通行以及相关管理活动。」
-/
def domain_148d9875ddd9_2 : Domain := ⟨"山西省", "晋城市", "电动车的生产、销售、维修、登记、通行以及相关管理活动", false⟩
def check_148d9875ddd9_2 := route domain_148d9875ddd9_2
theorem rule_148d9875ddd9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_148d9875ddd9_2 p c fact other = .included ↔ territory domain_148d9875ddd9_2 p c ∧
    fact domain_148d9875ddd9_2.subject = .yes ∧ (domain_148d9875ddd9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_148d9875ddd9_2 p c fact other
example : check_148d9875ddd9_2 "山西省" "晋城市" (fun _ => .yes) .no = .included := by decide
example : check_148d9875ddd9_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_148d9875ddd9_2 "山西省" "晋城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第十条　任何单位和个人不得实施下列行为：
（一）改装或者改动电动机，使其超过原车出厂设置的额定功率；
（二）改装或者拆除限速装置、脚踏骑行设备；
（三）拆除车速提示音装置；
（四）加装蓄电池或者更换不符合原车出厂设置额定电压的蓄电池；
（五）加装伞架、车篷；
（六）擅自喷涂、安装、使用特种车辆专用或者与其相类似的标志图案、警报器、标志灯具；
（七）其他影响通行安全的拼装、改装、加装行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_148d9875ddd9_10 := review .prohibition 7
theorem rule_148d9875ddd9_10 (xs : List Item) :
    check_148d9875ddd9_10 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_148d9875ddd9_10 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_148d9875ddd9_10 (List.replicate 7 .no) = .clear := by decide
example : check_148d9875ddd9_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_148d9875ddd9_10 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第二十四条　驾驶电动车上道路行驶时，应当遵守下列规定：
（一）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥或者交通协管员引导；
（二）遵守通行路段、通行时间的管理规定；
（三）保持制动器、后视镜、夜间照明灯、反光装置等安全设施性能状况良好；
（四）转弯时让直行车辆和行人优先通行；
（五）转弯时，应当开启转向灯，没有转向灯的，应当在确保安全的前提下转弯；遇有雾、霾、雨等低能见度或者夜间行驶，应当开启照明装置；
（六）行经人行横道时减速慢行,遇行人正在通过人行横道的,停车让行；电动自行车在人行道、人行横道上，应当下车推行；
（七）电动自行车应当在非机动车道行驶，在没有划设非机动车道的道路上应当靠车行道的右侧行驶；
（八）因非机动车道被占用无法在本车道内行驶的电动自行车,可以在受阻的路段借用相邻的机动车道行驶,并在驶过被占用路段后迅速驶回非机动车道；
（九）电动自行车在非机动车道内行驶时速不得超过十五公里；其他电动车按限速标志、标线行驶；
（十）法律、法规关于电动车道路通行的其他规定。
分项义务 · 「驾驶电动车上道路行驶时，应当遵守下列规定：」
-/
def check_148d9875ddd9_24 := review .obligation 10
theorem rule_148d9875ddd9_24 (xs : List Item) :
    check_148d9875ddd9_24 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_148d9875ddd9_24 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_148d9875ddd9_24 (List.replicate 10 .yes) = .clear := by decide
example : check_148d9875ddd9_24 (List.replicate 10 .unknown) = .pending := by decide
example : check_148d9875ddd9_24 (List.replicate 9 .no) = .wrongCount := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第二十七条　电动车载人载物应当遵守下列规定：
（一）未成年人驾驶电动自行车不得载人；
（二）成年人驾驶电动自行车只能搭载一名十六周岁以下未成年人，搭载六周岁以下未成年人的应当使用安全座椅；
（三）乘坐电动自行车、电动普通两轮摩托车、电动轻便两轮摩托车应当正向骑坐；
（四）电动车载物应当符合核定的载质量，严禁超载，载物的长、宽、高不得违反装载要求，不得遗洒、飘散载运物。
分项义务 · 「电动车载人载物应当遵守下列规定：」
-/
def check_148d9875ddd9_27 := review .obligation 4
theorem rule_148d9875ddd9_27 (xs : List Item) :
    check_148d9875ddd9_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_148d9875ddd9_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_148d9875ddd9_27 (List.replicate 4 .yes) = .clear := by decide
example : check_148d9875ddd9_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_148d9875ddd9_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文
第二十条　电梯乘用人应当遵守电梯安全使用说明和安全注意事项，不得实施下列行为：
（一）使用明示处于禁止使用状态下的电梯；
（二）在电梯轿厢内嬉戏、蹦跳、打闹或者在运行的自动扶梯、自动人行道上逆行、攀爬；
（三）强行开启或者阻挡关闭电梯层门、轿厢门；
（四）拆除、损坏电梯的零部件、通话报警装置、附属设施、安全注意事项或者电梯安全相关的标志、标识；
（五）用乘客电梯运载电动自行车、电动摩托车或者其蓄电池；
（六）超过额定载荷使用电梯；
（七）非紧急状态下使用紧急停止装置；
（八）携带犬只使用电梯时，未采取收紧犬绳或者怀抱犬只等方式主动避让他人；
（九）携带易燃易爆物品、危险物质或者其他可能影响电梯安全的物品；
（十）其他影响电梯安全、文明使用的行为。
监护人应当对被监护人安全、文明使用电梯履行监护职责。
分项禁止 · 「电梯乘用人应当遵守电梯安全使用说明和安全注意事项，不得实施下列行为：」
-/
def check_902c95b2f951_20 := review .prohibition 10
theorem rule_902c95b2f951_20 (xs : List Item) :
    check_902c95b2f951_20 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_902c95b2f951_20 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_902c95b2f951_20 (List.replicate 10 .no) = .clear := by decide
example : check_902c95b2f951_20 (List.replicate 10 .unknown) = .pending := by decide
example : check_902c95b2f951_20 (List.replicate 9 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
