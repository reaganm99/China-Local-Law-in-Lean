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

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文
第二条　本条例适用于本市行政区域内公园的规划、建设、服务和管理。
本条例所称公园，是指具备良好绿化环境和较完善的服务设施，向公众开放的，具有休憩、健身、游览、娱乐、科普教育、防灾避险等功能的公共场所，包括综合公园、专类公园（动物园、植物园、历史名园、儿童公园等）、社区公园、游园等。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内公园的规划、建设、服务和管理。」
-/
def domain_e469d20e0ef2_2 : Domain := ⟨"河南省", "周口市", "公园的规划、建设、服务和管理", false⟩
def check_e469d20e0ef2_2 := route domain_e469d20e0ef2_2
theorem rule_e469d20e0ef2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e469d20e0ef2_2 p c fact other = .included ↔ territory domain_e469d20e0ef2_2 p c ∧
    fact domain_e469d20e0ef2_2.subject = .yes ∧ (domain_e469d20e0ef2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e469d20e0ef2_2 p c fact other
example : check_e469d20e0ef2_2 "河南省" "周口市" (fun _ => .yes) .no = .included := by decide
example : check_e469d20e0ef2_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e469d20e0ef2_2 "河南省" "周口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文
第十九条　公园管理机构应当履行下列职责：
（一）依据规划和有关规范、标准对公园进行维护和管理，配备相应的管理、技术、保洁、养护和安保人员；
（二）建立健全公园管理制度，根据需要制定公园管理细则和游园须知，并报园林绿化主管部门备案；
（三）保持公园设施和绿化景观良好，引导游客文明游园，维护正常游览秩序；
（四）管理公园内休憩、健身、配套商业服务等活动；
（五）加强公园内生物多样性保护，做好蚊、蝇、鼠、蟑螂、白蚁等病虫害防治；
（六）保护公园内古树名木、文物古迹和历史建筑等；
（七）应当履行的其他职责。
分项义务 · 「公园管理机构应当履行下列职责：」
-/
def check_e469d20e0ef2_19 := review .obligation 7
theorem rule_e469d20e0ef2_19 (xs : List Item) :
    check_e469d20e0ef2_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e469d20e0ef2_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e469d20e0ef2_19 (List.replicate 7 .yes) = .clear := by decide
example : check_e469d20e0ef2_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_e469d20e0ef2_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第十二条　城市市容和环境卫生责任人应当遵循下列规定：
（一）保持市容整洁，无占道经营、店外经营、乱摆乱放、散发广告、违规设置牌匾等行为，无违反规定实施停车、设摊、搭建、张贴、涂写、刻画、吊挂、堆放等行为；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水、渣土和引发病媒生物孳生的其他污染源，水域无明显聚集漂浮物和污染物；
（三）按照规定设置环境卫生设施，保持整洁、完好；
（四）遇有积水、积雪、结冰，及时清除；
（五）对损害城市市容和环境卫生的行为，应当予以劝阻、举报和投诉。
分项义务 · 「城市市容和环境卫生责任人应当遵循下列规定：」
-/
def check_36b59f62c8a6_12 := review .obligation 5
theorem rule_36b59f62c8a6_12 (xs : List Item) :
    check_36b59f62c8a6_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_36b59f62c8a6_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_36b59f62c8a6_12 (List.replicate 5 .yes) = .clear := by decide
example : check_36b59f62c8a6_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_36b59f62c8a6_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第二十九条　城市化管理区域水系应当体现城市风貌，改善城市生态。城市水域应当符合下列要求：
（一）水面无漂浮垃圾、杂物，保持水域清洁；
（二）坡岸、护栏、涵闸、泵站、亲水平台、码头、沿河景观带规划区域等设施的外观与周围环境协调，无违规悬挂物品，无积存污物、垃圾；
（三）各类船舶外观容貌整洁。
分项义务 · 「城市水域应当符合下列要求：」
-/
def check_36b59f62c8a6_29 := review .obligation 3
theorem rule_36b59f62c8a6_29 (xs : List Item) :
    check_36b59f62c8a6_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_36b59f62c8a6_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_36b59f62c8a6_29 (List.replicate 3 .yes) = .clear := by decide
example : check_36b59f62c8a6_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_36b59f62c8a6_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文
第五条　市、县（市、区）精神文明建设指导委员会统筹推进本行政区域内文明行为促进工作。
市、县（市、区）精神文明建设工作机构具体负责本行政区域内的文明行为促进工作，履行下列职责：
（一）拟订文明行为促进工作规划和计划；
（二）指导、协调相关单位开展文明行为促进工作；
（三）督促、检查和评估、通报文明行为促进工作实施情况；
（四）组织开展文明行为先进典型宣传、表彰等活动；
（五）受理并按照规定办理对有关部门履行文明行为促进工作职责的建议、投诉、查处；
（六）其他有关文明行为促进工作。
市、县（市、区）人民政府及有关部门应当按照各自职责做好文明行为促进工作。
乡（镇）人民政府、街道办事处应当按照各自职责和本条例的规定，做好辖区内文明行为促进工作。
村民委员会、居民委员会应当协助做好文明行为促进工作。
分项义务 · 「市、县（市、区）精神文明建设工作机构具体负责本行政区域内的文明行为促进工作，履行下列职责：」
-/
def check_eb4b1286092b_5 := review .obligation 6
theorem rule_eb4b1286092b_5 (xs : List Item) :
    check_eb4b1286092b_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_eb4b1286092b_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_eb4b1286092b_5 (List.replicate 6 .yes) = .clear := by decide
example : check_eb4b1286092b_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_eb4b1286092b_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文
第七条　市人民政府设立的淮阳龙湖管理机构，负责淮阳龙湖保护区的保护、管理、协调等工作。
淮阳龙湖管理机构履行下列职责：
（一）宣传、贯彻执行淮阳龙湖保护相关法律、法规；
（二）依法制定淮阳龙湖保护区各项管理制度；
（三）参与淮阳龙湖保护相关规划的编制、实施；
（四）负责淮阳龙湖保护设施和公共服务设施的建设和维护；
（五）对违反淮阳龙湖保护管理规定的行为进行制止和处理；
（六）其他依法应当由淮阳龙湖管理机构行使的职责。
分项义务 · 「淮阳龙湖管理机构履行下列职责：」
-/
def check_9205a9b4e796_7 := review .obligation 6
theorem rule_9205a9b4e796_7 (xs : List Item) :
    check_9205a9b4e796_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9205a9b4e796_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9205a9b4e796_7 (List.replicate 6 .yes) = .clear := by decide
example : check_9205a9b4e796_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_9205a9b4e796_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文
第十八条　有下列情形之一的，电梯使用单位应当委托具有法定资质的检验机构进行电梯检验或者安全评估：
（一）使用期限超过十五年的；
（二）因水浸、火灾、雷击、地震等灾害，可能影响电梯安全运行的；
（三）电梯主要部件严重损害，或者运行故障率高的；
（四）其他需要进行检验或者安全评估的。
电梯通过检验或者安全评估的，应当办理使用登记证书变更，可以继续使用。
列举情形之一 · 「有下列情形之一的，电梯使用单位应当委托具有法定资质的检验机构进行电梯检验或者安全评估：」
-/
def check_088736a29cc9_18 := review .alternative 4
theorem rule_088736a29cc9_18 (xs : List Item) :
    check_088736a29cc9_18 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_088736a29cc9_18 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_088736a29cc9_18 (List.replicate 4 .no) = .clear := by decide
example : check_088736a29cc9_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_088736a29cc9_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文
第二十条　电梯乘用人应当遵守电梯安全注意事项，不得实施下列行为：
（一）使用明示处于禁止使用状态下的电梯；
（二）在轿厢内吸烟、嬉戏、蹦跳、打闹或者在运行的自动扶梯、自动人行道上逆行以及在其出入口滞留；
（三）强行开启或者阻挡关闭电梯门；
（四）运载超重货物或者使用超过额定载重量的电梯；
（五）非紧急状态下使用紧急停止装置；
（六）拆除、损坏电梯的零部件、通话报警装置、附属设施、安全注意事项或者电梯安全相关的标志、标识；
（七）其他影响电梯安全使用的行为。
分项禁止 · 「电梯乘用人应当遵守电梯安全注意事项，不得实施下列行为：」
-/
def check_088736a29cc9_20 := review .prohibition 7
theorem rule_088736a29cc9_20 (xs : List Item) :
    check_088736a29cc9_20 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_088736a29cc9_20 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_088736a29cc9_20 (List.replicate 7 .no) = .clear := by decide
example : check_088736a29cc9_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_088736a29cc9_20 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文
第二条　本市行政区域内高标准农田建设和保护以及相关活动，适用本条例。
本条例所称高标准农田，是指根据国家和省规定标准，通过实施农田基础设施建设和农田地力提升工程，建成的田块平整、集中连片、设施完善、节水高效、农电配套、适宜耕作、土壤肥沃、生态友好、抗灾能力强，与现代农业生产和经营方式相适应的旱涝保收、稳产高产的耕地。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内高标准农田建设和保护以及相关活动，适用本条例。」
-/
def domain_04415d1bb956_2 : Domain := ⟨"河南省", "周口市", "高标准农田建设和保护以及相关活动", false⟩
def check_04415d1bb956_2 := route domain_04415d1bb956_2
theorem rule_04415d1bb956_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_04415d1bb956_2 p c fact other = .included ↔ territory domain_04415d1bb956_2 p c ∧
    fact domain_04415d1bb956_2.subject = .yes ∧ (domain_04415d1bb956_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_04415d1bb956_2 p c fact other
example : check_04415d1bb956_2 "河南省" "周口市" (fun _ => .yes) .no = .included := by decide
example : check_04415d1bb956_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_04415d1bb956_2 "河南省" "周口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文
第十条　农高区管理委员会（以下简称管委会）是市人民政府的派出机构，履行下列职责：
（一）统筹协调农高区的改革发展和体制机制创新，制定、实施各项管理制度；
（二）承接并行使省、市依法赋予的行政职权事项和相关服务工作；
（三）编制区域内控制性详细规划和相关专项规划，经批准后组织实施；
（四）组织协调区域内重大科技攻关和产业化项目，推动科技体制创新和知识产权制度改革；做好产学研用项目合作和大型科技合作交流相关工作，推动科技创新成果转化，推广先进技术应用；
（五）制定区域内招商引资、投融资、科技金融结合等政策并组织实施；
（六）负责区域内人力资源开发和管理、基础设施建设和管理、企业服务以及相关财政、统计等工作；
（七）依职权应当履行的其他职责。
分项义务 · 「农高区管理委员会（以下简称管委会）是市人民政府的派出机构，履行下列职责：」
-/
def check_35dabc10bc83_10 := review .obligation 7
theorem rule_35dabc10bc83_10 (xs : List Item) :
    check_35dabc10bc83_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_35dabc10bc83_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_35dabc10bc83_10 (List.replicate 7 .yes) = .clear := by decide
example : check_35dabc10bc83_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_35dabc10bc83_10 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
