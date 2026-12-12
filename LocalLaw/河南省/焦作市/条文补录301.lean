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

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文
第二条　本市行政区域内中小学校幼儿园的安全管理、学校及其周边安全、应急与事故处置等工作，适用本条例。
本条例所称中小学校幼儿园，包括普通中小学校、特殊教育学校、中等职业学校和幼儿园（以下统称学校）。
地域和事项 · 「本市行政区域内中小学校幼儿园的安全管理、学校及其周边安全、应急与事故处置等工作，适用本条例。」
-/
def domain_f3cca04da104_2 : Domain := ⟨"河南省", "焦作市", "中小学校幼儿园的安全管理、学校及其周边安全、应急与事故处置等工作", false⟩
def check_f3cca04da104_2 := route domain_f3cca04da104_2
theorem rule_f3cca04da104_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f3cca04da104_2 p c fact other = .included ↔ territory domain_f3cca04da104_2 p c ∧
    fact domain_f3cca04da104_2.subject = .yes ∧ (domain_f3cca04da104_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f3cca04da104_2 p c fact other
example : check_f3cca04da104_2 "河南省" "焦作市" (fun _ => .yes) .no = .included := by decide
example : check_f3cca04da104_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f3cca04da104_2 "河南省" "焦作市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文
第八条　学校主管部门对学校安全管理工作履行下列职责：
（一）建立健全学校安全工作责任制度，制定学校安全工作考核目标；
（二）指导学校建立健全安全管理制度，制定和完善安全应急预案，开展安全教育和应急演练；
（三）定期组织学校负责人、安全管理人员等开展安全管理培训；
（四）定期对学校开展安全检查，督促学校消除安全隐患；
（五）预防、处置学生欺凌和暴力行为；
（六）建立学校安全事故责任追究制度，指导、协助学校处理安全事故；
（七）应当履行的其他职责。
分项义务 · 「学校主管部门对学校安全管理工作履行下列职责：」
-/
def check_f3cca04da104_8 := review .obligation 7
theorem rule_f3cca04da104_8 (xs : List Item) :
    check_f3cca04da104_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f3cca04da104_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f3cca04da104_8 (List.replicate 7 .yes) = .clear := by decide
example : check_f3cca04da104_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_f3cca04da104_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文
第九条　公安机关对学校安全管理工作履行下列职责：
（一）按照规定设置警务站或者警务联络室，及时排查、消除学校周边安全隐患；
（二）建立健全学校周边日常巡逻防控制度，加强护学岗建设，科学划设学校周边安全区域，完善高峰勤务机制，维护学校及其周边的治安和交通安全秩序；
（三）在学校门前道路设置交通警示标识，合理施划交通标线，科学设置交通信号灯、减速带等交通安全设施；
（四）检查、指导学校做好网络安全防范和内部安全保卫工作，配合学校开展法治和安全教育；
（五）及时制止和查处危害学校安全的行为，协助处理学校突发事件，参与学校安全事故纠纷的调解和处理；
（六）应当履行的其他职责。
分项义务 · 「公安机关对学校安全管理工作履行下列职责：」
-/
def check_f3cca04da104_9 := review .obligation 6
theorem rule_f3cca04da104_9 (xs : List Item) :
    check_f3cca04da104_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f3cca04da104_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f3cca04da104_9 (List.replicate 6 .yes) = .clear := by decide
example : check_f3cca04da104_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_f3cca04da104_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文
第十条　卫生健康部门对学校安全管理工作履行下列职责：
（一）指导学校开展卫生工作，对学校出现的传染病疫情或者学生群体性健康问题，及时指导学校主管部门或者学校落实疾病预防控制措施；
（二）对学校教学及生活环境、饮用水和游泳池等的卫生状况进行监督检查；
（三）对学校心理健康教育工作给予支持和指导；
（四）应当履行的其他职责。
分项义务 · 「卫生健康部门对学校安全管理工作履行下列职责：」
-/
def check_f3cca04da104_10 := review .obligation 4
theorem rule_f3cca04da104_10 (xs : List Item) :
    check_f3cca04da104_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f3cca04da104_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f3cca04da104_10 (List.replicate 4 .yes) = .clear := by decide
example : check_f3cca04da104_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_f3cca04da104_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文
第十一条　市场监管部门对学校安全管理工作履行下列职责：
（一）加强对学校食品、药品安全工作的监督检查，保障食品、药品符合相关标准和规范；
（二）对学校的特种设备实施重点安全监督检查，配合学校主管部门加强对学校采购产品的质量监督；
（三）应当履行的其他职责。
分项义务 · 「市场监管部门对学校安全管理工作履行下列职责：」
-/
def check_f3cca04da104_11 := review .obligation 3
theorem rule_f3cca04da104_11 (xs : List Item) :
    check_f3cca04da104_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f3cca04da104_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f3cca04da104_11 (List.replicate 3 .yes) = .clear := by decide
example : check_f3cca04da104_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_f3cca04da104_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文
第二条　本市行政区域内中小学校、幼儿园的规划和建设，适用本条例。
本条例所称中小学校、幼儿园，包括全日制小学、初中、普通高中和幼儿园。
地域和事项 · 「本市行政区域内中小学校、幼儿园的规划和建设，适用本条例。」
-/
def domain_ac034c418a84_2 : Domain := ⟨"河南省", "焦作市", "中小学校、幼儿园的规划和建设", false⟩
def check_ac034c418a84_2 := route domain_ac034c418a84_2
theorem rule_ac034c418a84_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac034c418a84_2 p c fact other = .included ↔ territory domain_ac034c418a84_2 p c ∧
    fact domain_ac034c418a84_2.subject = .yes ∧ (domain_ac034c418a84_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac034c418a84_2 p c fact other
example : check_ac034c418a84_2 "河南省" "焦作市" (fun _ => .yes) .no = .included := by decide
example : check_ac034c418a84_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac034c418a84_2 "河南省" "焦作市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文
第八条　城市规划预留中小学校、幼儿园建设用地，应当符合下列标准：
（一）每千人口按二十名普通高中学生配建相应规模普通高中，生均用地面积不低于二十六平方米；
（二）每千人口按四十名初中学生配建相应规模初中，生均用地面积不低于二十六平方米，服务半径不宜大于一千米；
（三）每千人口按八十名小学生配建相应规模小学，生均用地面积不低于二十二平方米，服务半径不宜大于五百米；
（四）每千人口按四十名学龄前儿童配建相应规模幼儿园，生均用地面积不低于十五平方米，服务半径不宜大于三百米。
寄宿制学校每名寄宿生生均用地面积应当增加十平方米以上。
农村地区中小学校、幼儿园布局，由县（市、区）人民政府根据本行政区域内教育资源的实际情况合理确定。
分项义务 · 「城市规划预留中小学校、幼儿园建设用地，应当符合下列标准：」
-/
def check_ac034c418a84_8 := review .obligation 4
theorem rule_ac034c418a84_8 (xs : List Item) :
    check_ac034c418a84_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ac034c418a84_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ac034c418a84_8 (List.replicate 4 .yes) = .clear := by decide
example : check_ac034c418a84_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_ac034c418a84_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文
第二条　本市行政区域内为促进全域旅游发展而开展的规划、建设、管理等活动，适用本条例。
本条例所称全域旅游，是指将本市行政区域作为完整旅游目的地，以旅游业为优势产业，利用自然、文化、科技、生态等旅游资源，统一规划布局、优化公共服务、加强综合管理、实施系统营销，实现区域资源有机整合、相关产业深度融合，促进经济社会全面发展的旅游发展模式。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内为促进全域旅游发展而开展的规划、建设、管理等活动，适用本条例。」
-/
def domain_0c77b42616b3_2 : Domain := ⟨"河南省", "焦作市", "为促进全域旅游发展而开展的规划、建设、管理等活动", false⟩
def check_0c77b42616b3_2 := route domain_0c77b42616b3_2
theorem rule_0c77b42616b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0c77b42616b3_2 p c fact other = .included ↔ territory domain_0c77b42616b3_2 p c ∧
    fact domain_0c77b42616b3_2.subject = .yes ∧ (domain_0c77b42616b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0c77b42616b3_2 p c fact other
example : check_0c77b42616b3_2 "河南省" "焦作市" (fun _ => .yes) .no = .included := by decide
example : check_0c77b42616b3_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0c77b42616b3_2 "河南省" "焦作市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文
第二条　本市行政区域内农村公路交通安全设施的建设管理等活动，适用本条例。
本条例所称农村公路交通安全设施，是指在农村公路以及农村公路与国省道干线平交路口上设置的交通信号灯、交通标志、交通标线、电子技术监控设备、测速显示仪、视线诱导设施、护栏、栏杆、减速丘（带）、凸面镜等用于保障农村公路交通安全畅通的设施。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内农村公路交通安全设施的建设管理等活动，适用本条例。」
-/
def domain_80e786fd73f1_2 : Domain := ⟨"河南省", "焦作市", "农村公路交通安全设施的建设管理等活动", false⟩
def check_80e786fd73f1_2 := route domain_80e786fd73f1_2
theorem rule_80e786fd73f1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80e786fd73f1_2 p c fact other = .included ↔ territory domain_80e786fd73f1_2 p c ∧
    fact domain_80e786fd73f1_2.subject = .yes ∧ (domain_80e786fd73f1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80e786fd73f1_2 p c fact other
example : check_80e786fd73f1_2 "河南省" "焦作市" (fun _ => .yes) .no = .included := by decide
example : check_80e786fd73f1_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80e786fd73f1_2 "河南省" "焦作市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文
第二十八条　在北山从事生产、加工、贮存、运输等易产生扬尘污染活动的，应当符合下列要求：
（一）生产、建设等场地应当采取喷淋、密闭、围挡等防尘措施，场地路面、车辆行驶道路应当进行硬化、清扫、洒水等防尘处理；
（二）堆放易产生扬尘污染的物料、垃圾的，应当采取喷淋、封闭、遮盖等防尘措施；
（三）施工运输车辆应当在除泥、冲洗干净后驶出作业场所，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
分项义务 · 「在北山从事生产、加工、贮存、运输等易产生扬尘污染活动的，应当符合下列要求：」
-/
def check_1083206f7556_28 := review .obligation 3
theorem rule_1083206f7556_28 (xs : List Item) :
    check_1083206f7556_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1083206f7556_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1083206f7556_28 (List.replicate 3 .yes) = .clear := by decide
example : check_1083206f7556_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_1083206f7556_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文
第十九条　依据国土空间规划，对农用地、生态空间、建设用地，以及农用地和未利用地转为建设用地实施分区分类用途管制制度。
国土空间用途管制应当符合下列要求：
（一）严守永久基本农田、生态保护红线、城镇开发边界三条控制线；
（二）严格控制农用地转为建设用地，控制建设用地总量，对耕地实行特殊保护；
（三）严格控制生态空间转换为城镇空间和农业空间，对自然保护地、重要水源地、南水北调水源保护区等实行特殊保护。
分项义务 · 「国土空间用途管制应当符合下列要求：」
-/
def check_ad3f4c51018f_19 := review .obligation 3
theorem rule_ad3f4c51018f_19 (xs : List Item) :
    check_ad3f4c51018f_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ad3f4c51018f_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ad3f4c51018f_19 (List.replicate 3 .yes) = .clear := by decide
example : check_ad3f4c51018f_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_ad3f4c51018f_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文
第二条　本条例适用于本市行政区域内城乡社区的设施建设、治理、服务等活动。
本条例所称城乡社区治理，是指以城乡社区为基本单元，政府、村（居）民委员会、社会组织、村（居）民等各类主体广泛参与，共同推进城乡社区高质量发展、高品质生活、高效能治理、高水平安全的活动。
地域和事项 · 「本条例适用于本市行政区域内城乡社区的设施建设、治理、服务等活动。」
-/
def domain_0adaa575d7d1_2 : Domain := ⟨"河南省", "焦作市", "城乡社区的设施建设、治理、服务等活动", false⟩
def check_0adaa575d7d1_2 := route domain_0adaa575d7d1_2
theorem rule_0adaa575d7d1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0adaa575d7d1_2 p c fact other = .included ↔ territory domain_0adaa575d7d1_2 p c ∧
    fact domain_0adaa575d7d1_2.subject = .yes ∧ (domain_0adaa575d7d1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0adaa575d7d1_2 p c fact other
example : check_0adaa575d7d1_2 "河南省" "焦作市" (fun _ => .yes) .no = .included := by decide
example : check_0adaa575d7d1_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0adaa575d7d1_2 "河南省" "焦作市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文
第二十五条　道路与管线施工在遵守本条例第二十四条规定的同时，应当符合下列规定：
（一）在道路挖掘施工过程中，覆盖破损路面，并采取洒水等措施；
（二）在使用施工机械挖土、装土、堆土、路面切割、破碎等作业时，采取洒水、喷淋等措施；
（三）在使用风钻挖掘地面或者清扫施工现场时，采取洒水等措施。
分项义务 · 「道路与管线施工在遵守本条例第二十四条规定的同时，应当符合下列规定：」
-/
def check_0abe56a7124d_25 := review .obligation 3
theorem rule_0abe56a7124d_25 (xs : List Item) :
    check_0abe56a7124d_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0abe56a7124d_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0abe56a7124d_25 (List.replicate 3 .yes) = .clear := by decide
example : check_0abe56a7124d_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_0abe56a7124d_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文
第二十六条　城市绿化建设和养护作业，在遵守本条例第二十四条规定的同时，应当符合下列规定：
（一）新建、改建、扩建绿化带、树池、花坛等，边缘的覆土不得高于道沿石、树池沿、花坛沿等，绿地造型用土不得裸露；
（二）绿化建设和养护栽植时，待用泥土或者种植后当天不能清运的余土以及二日内未种植的树穴应当进行覆盖。
分项义务 · 「城市绿化建设和养护作业，在遵守本条例第二十四条规定的同时，应当符合下列规定：」
-/
def check_0abe56a7124d_26 := review .obligation 2
theorem rule_0abe56a7124d_26 (xs : List Item) :
    check_0abe56a7124d_26 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_0abe56a7124d_26 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_0abe56a7124d_26 (List.replicate 2 .yes) = .clear := by decide
example : check_0abe56a7124d_26 (List.replicate 2 .unknown) = .pending := by decide
example : check_0abe56a7124d_26 (List.replicate 1 .no) = .wrongCount := by decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文
第十一条　编制大沙河保护综合规划应当遵循下列要求：
（一）符合本市国民经济和社会发展规划、国土空间总体规划、流域综合规划及流域专业规划；
（二）统筹大沙河保护区生态环境保护与经济社会发展；
（三）科学布局生产空间、生活空间、生态空间，兼顾绿化、休闲、健身、娱乐等功能；
（四）合理处理业态发展布局、开发建设项目等与大沙河整体景观风貌之间的关系；
（五）注重历史文化保护与传承，提升大沙河文化品位。
分项义务 · 「编制大沙河保护综合规划应当遵循下列要求：」
-/
def check_dbc64dfbe1ad_11 := review .obligation 5
theorem rule_dbc64dfbe1ad_11 (xs : List Item) :
    check_dbc64dfbe1ad_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dbc64dfbe1ad_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dbc64dfbe1ad_11 (List.replicate 5 .yes) = .clear := by decide
example : check_dbc64dfbe1ad_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_dbc64dfbe1ad_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文
第十五条　大沙河保护区内建设项目，应当符合下列要求：
（一）建设滨河项目，应当符合建筑高度控制和后退距离等要求，保护天际轮廓线，构建协调统一、功能复合的滨水空间；
（二）建设公路、桥梁等，应当避让天鹅、黑鹳、中华秋沙鸭等野生动物栖息地，设置防噪声屏障等降噪设施，消除或者减少对野生动物的不利影响；
（三）建设绿地，应当充分利用乡土植物，合理搭配乔灌木，丰富植物的色彩搭配和层次组合，形成合理的植物群落结构；
（四）建设生态廊道，应当利用现有设施，与农林水利工程、环境治理工程、园林绿化工程等相结合，依托大沙河自然资源与焦作历史人文资源，构建结构合理、功能完善的绿色休闲空间；
（五）建设文化旅游设施，应当加强对大运河（永济渠、小丹河）文化、姓氏根亲文化、名人文化、南水北调焦作精神等文化资源的挖掘、保护和利用，体现本市旅游形象；
（六）建设体育设施，应当合理布局，与周围环境相协调，符合相关技术标准。
分项义务 · 「大沙河保护区内建设项目，应当符合下列要求：」
-/
def check_dbc64dfbe1ad_15 := review .obligation 6
theorem rule_dbc64dfbe1ad_15 (xs : List Item) :
    check_dbc64dfbe1ad_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_dbc64dfbe1ad_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_dbc64dfbe1ad_15 (List.replicate 6 .yes) = .clear := by decide
example : check_dbc64dfbe1ad_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_dbc64dfbe1ad_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文
第三十三条　沿河县（区）人民政府应当履行下列职责：
（一）根据大沙河保护综合规划，制定本行政区域具体实施方案并组织实施；
（二）建立巡查制度，明确巡查的责任单位、责任区域、巡查事项、巡查要求及具体规范；
（三）建立大沙河安全管理制度，配备专职安全管理人员，在危险区域设置必要的防护栏（网）、安全警示标识等规范统一的防护设施；
（四）市人民政府确定的其他职责。
分项义务 · 「沿河县（区）人民政府应当履行下列职责：」
-/
def check_dbc64dfbe1ad_33 := review .obligation 4
theorem rule_dbc64dfbe1ad_33 (xs : List Item) :
    check_dbc64dfbe1ad_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dbc64dfbe1ad_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dbc64dfbe1ad_33 (List.replicate 4 .yes) = .clear := by decide
example : check_dbc64dfbe1ad_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_dbc64dfbe1ad_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文
第三十四条　市大沙河保护协调管理机构应当履行下列职责：
（一）监督大沙河保护综合规划的实施；
（二）制定并组织实施大沙河保护管理制度；
（三）协调相关部门做好大沙河保护工作；
（四）督促相关部门依法查处大沙河保护区内违法违规开发建设和破坏生态环境的行为，对重大、复杂行政执法事项，组织联合执法；
（五）组织开展大沙河保护宣传教育和调查研究，提出政策措施建议。
沿河县（区）大沙河保护协调管理机构负责本行政区域内的大沙河保护组织协调、统筹管理等工作。
分项义务 · 「市大沙河保护协调管理机构应当履行下列职责：」
-/
def check_dbc64dfbe1ad_34 := review .obligation 5
theorem rule_dbc64dfbe1ad_34 (xs : List Item) :
    check_dbc64dfbe1ad_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dbc64dfbe1ad_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dbc64dfbe1ad_34 (List.replicate 5 .yes) = .clear := by decide
example : check_dbc64dfbe1ad_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_dbc64dfbe1ad_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文
第十五条　太极拳保护单位应当履行下列义务：
（一）制定太极拳保护发展计划并组织实施；
（二）收集太极拳的实物、资料，并登记、整理、建档；
（三）保护与太极拳相关的场所、设施等；
（四）开展太极拳宣传推广活动；
（五）为太极拳保护传承活动提供必要条件；
（六）定期向文化和旅游主管部门报告太极拳保护发展工作及专项经费使用情况；
（七）其他与太极拳保护和发展相关的义务。
太极拳保护单位无正当理由不履行前款规定义务的，市、温县人民政府文化和旅游主管部门应当依法取消其太极拳保护单位资格。
分项义务 · 「太极拳保护单位应当履行下列义务：」
-/
def check_39c6edf11b33_15 := review .obligation 7
theorem rule_39c6edf11b33_15 (xs : List Item) :
    check_39c6edf11b33_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_39c6edf11b33_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_39c6edf11b33_15 (List.replicate 7 .yes) = .clear := by decide
example : check_39c6edf11b33_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_39c6edf11b33_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文
第十八条　太极拳代表性传承人应当履行下列义务：
（一）开展太极拳传承活动，培养后继人才；
（二）配合文化和旅游、体育等部门进行太极拳的资源调查和数据库建设；
（三）参加学习培训、交流研讨、展示展演、公益性宣传等活动；
（四）向文化和旅游主管部门报告传承情况，接受文化和旅游主管部门对其传承活动的评估；
（五）其他与太极拳保护和发展相关的义务。
分项义务 · 「太极拳代表性传承人应当履行下列义务：」
-/
def check_39c6edf11b33_18 := review .obligation 5
theorem rule_39c6edf11b33_18 (xs : List Item) :
    check_39c6edf11b33_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_39c6edf11b33_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_39c6edf11b33_18 (List.replicate 5 .yes) = .clear := by decide
example : check_39c6edf11b33_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_39c6edf11b33_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文
第二十一条　产生生活垃圾的单位和个人应当按照规定的时间、地点和方式，将生活垃圾分类投放到有相应标识的收集容器内，禁止随意倾倒、抛撒、堆放或者焚烧。
生活垃圾分类投放应当符合下列规定：
（一）厨余垃圾应当沥出水分后投放；
（二）灯管、家用化学品、电池等易碎或者含有液体的有害垃圾，应当在采取防止破损或者渗漏的措施后投放；
（三）体积大、整体性强或者需要拆分再处理的家具、家电等大件垃圾，应当堆放至指定地点，或者预约再生资源回收经营者上门收集搬运。
禁止将医疗废物、建筑装修垃圾、绿化作业垃圾投放至生活垃圾收集容器内。
分项义务 · 「生活垃圾分类投放应当符合下列规定：」
-/
def check_a155eacb85eb_21 := review .obligation 3
theorem rule_a155eacb85eb_21 (xs : List Item) :
    check_a155eacb85eb_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a155eacb85eb_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a155eacb85eb_21 (List.replicate 3 .yes) = .clear := by decide
example : check_a155eacb85eb_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_a155eacb85eb_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文
第二十三条　生活垃圾分类投放管理责任人应当履行下列责任：
（一）建立生活垃圾分类日常管理制度，公示生活垃圾投放的时间、地点和方式等；
（二）在责任范围内开展生活垃圾分类宣传；
（三）按照规定设置生活垃圾分类收集容器，并定期清洁、维护；
（四）指导、监督责任区内的单位和个人进行生活垃圾分类投放；
（五）将分类后的生活垃圾移交符合要求的收集、运输单位，并做好相关记录；
（六）法律、法规规定的其他职责。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列责任：」
-/
def check_a155eacb85eb_23 := review .obligation 6
theorem rule_a155eacb85eb_23 (xs : List Item) :
    check_a155eacb85eb_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a155eacb85eb_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a155eacb85eb_23 (List.replicate 6 .yes) = .clear := by decide
example : check_a155eacb85eb_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_a155eacb85eb_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文
第二十九条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备相应的收集、运输设备，运输车辆应当做到密闭、完好和整洁，并有明显的生活垃圾分类标志、标识；
（二）按照规定的时间、地点、线路分类收集、运输生活垃圾；
（三）不得将已经分类投放的生活垃圾混合收集、运输；
（四）在运输过程中不得沿途丢弃、遗撒生活垃圾；
（五）建立生活垃圾管理台账，如实记录生活垃圾的来源、类别、数量和去向等情况；
（六）制定应急预案，报所在地的环境卫生主管部门备案；
（七）不得擅自停业、歇业；
（八）其他有关法律、法规的规定。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_a155eacb85eb_29 := review .obligation 8
theorem rule_a155eacb85eb_29 (xs : List Item) :
    check_a155eacb85eb_29 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a155eacb85eb_29 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a155eacb85eb_29 (List.replicate 8 .yes) = .clear := by decide
example : check_a155eacb85eb_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_a155eacb85eb_29 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
