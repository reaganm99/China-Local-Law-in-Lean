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

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第五条　市、县（市、区）人民政府住房和城乡建设主管部门负责本行政区域内物业管理活动的监督管理，应当履行下列职责：
（一）指导、协助街道办事处、乡镇人民政府组织召开业主大会，成立业主委员会；
（二）物业服务企业服务质量、物业服务招投标、物业服务合同签订的监督管理；
（三）建筑物及其附属设施的维修资金交存、使用的监督管理；
（四）受理、处理对物业服务企业和从业人员的投诉；
（五）指导物业管理行业协会制定和实施自律性规范；
（六）实施物业管理方面的其他监督管理职责。
各类开发区（园区）、城市新区、风景名胜区等管理机构，在其管理区域内，依法承担前款规定的职责。
分项义务 · 「市、县（市、区）人民政府住房和城乡建设主管部门负责本行政区域内物业管理活动的监督管理，应当履行下列职责：」
-/
def check_a7d2d527fada_5 := review .obligation 6
theorem rule_a7d2d527fada_5 (xs : List Item) :
    check_a7d2d527fada_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a7d2d527fada_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a7d2d527fada_5 (List.replicate 6 .yes) = .clear := by decide
example : check_a7d2d527fada_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_a7d2d527fada_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第六条　市、县（市、区）人民政府有关部门在对物业管理活动进行监督管理时应当履行下列职责：
（一）自然资源主管部门负责对列入住宅小区建设项目规划条件和设计方案的基础设施、配套公共服务等设施的规划审查，对住宅装饰装修活动中擅自改变外立面、加层、扩建或者拆改等违反规划的行为予以认定；
（二）城市管理部门履行物业管理区域内的城市管理职责，查处破坏市政公用设施、雨污水错接、漏接、混接至市政管网以及住宅装饰装修中擅自改变外立面、加层、扩建、拆改等违法行为；
（三）公安机关负责对物业管理区域内安全防范工作的监督检查，对业主饲养犬类动物进行监督管理，指导物业管理区域内道路停车管理，查处物业管理区域内违反规定存放易燃、易爆、剧毒、放射性等危险性物品影响公共安全以及影响公共秩序的违法行为；
（四）市场监督管理部门负责物业管理区域内特种设备的安全监察工作，查处物业管理区域内提供虚假资料取得市场主体登记、无照经营、侵害消费者合法权益、价格违法等违法行为；
（五）消防救援机构负责对物业管理区域内消防安全管理的监督检查，查处违反消防安全法律、法规的行为；
（六）生态环境主管部门负责物业管理区域内环境保护监督管理，查处经营性餐饮油烟排放不达标、噪声污染等违法行为；
（七）卫生健康主管部门负责物业管理区域内传染病防治、生活饮用水卫生监督等工作；
（八）人民防空主管部门负责物业管理区域内人防工程建设和维护管理的监督检查，查处侵占、破坏、变相买卖人民防空工程等违法行为；
（九）民政部门负责物业管理区域内社区居家养老服务设施和社区管理服务设施维护管理的监督检查；
（十）财政、审计部门负责对建筑物及其附属设施的维修资金的管理和使用进行监督检查。
供水、供电、供气、通信、有线电视等专业经营单位以及其他有关部门依法履行相应职责。
分项义务 · 「市、县（市、区）人民政府有关部门在对物业管理活动进行监督管理时应当履行下列职责：」
-/
def check_a7d2d527fada_6 := review .obligation 10
theorem rule_a7d2d527fada_6 (xs : List Item) :
    check_a7d2d527fada_6 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_a7d2d527fada_6 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_a7d2d527fada_6 (List.replicate 10 .yes) = .clear := by decide
example : check_a7d2d527fada_6 (List.replicate 10 .unknown) = .pending := by decide
example : check_a7d2d527fada_6 (List.replicate 9 .no) = .wrongCount := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第七条　街道办事处、乡镇人民政府应当建立本辖区物业管理工作制度，明确物业管理工作机构和管理人员，履行下列职责：
（一）指导、协调业主大会成立和业主委员会选举换届，组建物业管理委员会，并指导业主委员会办理相关备案手续；
（二）指导、监督业主大会、业主委员会及其成员、物业管理委员会依法履行职责，撤销其作出的违反法律法规和违背公序良俗的决定；
（三）参加物业承接查验，指导监督物业管理项目的移交和接管；
（四）指导、协调物业服务人依法履行义务，调处物业管理纠纷，统筹协调物业管理活动；
（五）法律、法规规定的其他职责。
居（村）民委员会在街道办事处、乡镇人民政府的指导下开展具体工作，协助处理业主、业主委员会和物业服务人之间的矛盾纠纷；协调解决物业服务人退出和交接过程中出现的问题；发现本区域内违反物业管理规定的行为，应当立即制止，及时向有关部门报告。
分项义务 · 「街道办事处、乡镇人民政府应当建立本辖区物业管理工作制度，明确物业管理工作机构和管理人员，履行下列职责：」
-/
def check_a7d2d527fada_7 := review .obligation 5
theorem rule_a7d2d527fada_7 (xs : List Item) :
    check_a7d2d527fada_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a7d2d527fada_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a7d2d527fada_7 (List.replicate 5 .yes) = .clear := by decide
example : check_a7d2d527fada_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_a7d2d527fada_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第二十四条　业主应当履行下列义务：
（一）遵守临时管理规约、管理规约和业主大会议事规则；
（二）遵守物业管理区域内共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的制度要求；
（三）执行业主大会的决定和业主大会授权业主委员会或者物业管理委员会作出的决定；
（四）配合物业服务人实施物业管理；
（五）按照规定交纳建筑物及其附属设施的维修资金；
（六）按照约定支付物业费；
（七）遵守国家、省、市有关房屋装饰装修的规定，履行房屋安全使用责任；
（八）分类投放生活垃圾；
（九）法律法规规定的其他义务。
业主对建筑物专有部分以外的共有部分，享有权利，承担义务；不得以放弃权利为由不履行义务。
分项义务 · 「业主应当履行下列义务：」
-/
def check_a7d2d527fada_24 := review .obligation 9
theorem rule_a7d2d527fada_24 (xs : List Item) :
    check_a7d2d527fada_24 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a7d2d527fada_24 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a7d2d527fada_24 (List.replicate 9 .yes) = .clear := by decide
example : check_a7d2d527fada_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_a7d2d527fada_24 (List.replicate 8 .no) = .wrongCount := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第三十一条　业主大会筹备组中的业主代表，以及业主委员会成员应当符合下列条件：
（一）具有完全民事行为能力；
（二）热心公益事业，责任心强，公道正派，廉洁自律，具有一定的组织能力和文化水平；
（三）遵守有关法律、法规，遵守业主大会议事规则、管理规约或者临时管理规约；
鼓励和支持符合条件的中共党员、人大代表、政协委员、居（村）民委员会成员通过法定程序成为业主代表、物业管理委员会成员、业主委员会成员。
鼓励具有法律、财务、建筑等专业知识的业主通过法定程序成为业主委员会成员。
分项义务 · 「业主大会筹备组中的业主代表，以及业主委员会成员应当符合下列条件：」
-/
def check_a7d2d527fada_31 := review .obligation 3
theorem rule_a7d2d527fada_31 (xs : List Item) :
    check_a7d2d527fada_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a7d2d527fada_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a7d2d527fada_31 (List.replicate 3 .yes) = .clear := by decide
example : check_a7d2d527fada_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_a7d2d527fada_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第三十五条　有下列情形之一的，街道办事处、乡镇人民政府可以组建物业管理委员会：
（一）不具备成立业主大会条件；
（二）具备成立业主大会条件，但是确有困难未成立；
（三）业主大会成立后，未能选举产生业主委员会。
物业管理委员会作为临时机构，代行业主大会和业主委员会职责，并推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
物业管理委员会由市、县（市、区）人民政府住房和城乡建设主管部门、街道办事处、乡镇人民政府、居（村）民委员会、业主代表等七人以上单数组成，其中业主代表不少于物业管理委员会委员人数的二分之一。物业管理委员会主任由街道办事处、乡镇人民政府指定人员担任。
物业管理委员会组建及管理的具体办法，由市人民政府住房和城乡建设主管部门制定。
列举情形之一 · 「有下列情形之一的，街道办事处、乡镇人民政府可以组建物业管理委员会：」
-/
def check_a7d2d527fada_35 := review .alternative 3
theorem rule_a7d2d527fada_35 (xs : List Item) :
    check_a7d2d527fada_35 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_a7d2d527fada_35 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_a7d2d527fada_35 (List.replicate 3 .no) = .clear := by decide
example : check_a7d2d527fada_35 (List.replicate 3 .unknown) = .pending := by decide
example : check_a7d2d527fada_35 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第四十条　物业服务人应当履行下列义务：
（一）按照物业服务合同和国家、省、市有关物业服务的规范提供物业服务；
（二）按照物业服务合同约定，定期对物业的共用部位和电梯、视频监控系统、防雷装置、人防设备、消防设施和器材等共用设施设备进行养护、维修，并将物业的共用部位、共用设施设备的使用方法、维护要求、注意事项等在物业管理区域内显著位置予以公示；
（三）做好物业维修、养护、更新及其费用收支记录，妥善保管物业档案资料和有关财务账册，为业主、物业使用人提供免费查询服务；
（四）按照法律、法规规定和物业服务合同约定，落实消防、安防人员和措施，确保消防、安防监控设施正常使用，并协助有关部门做好物业管理区域内的安全防范工作；
（五）负责业主共有道路及其他公共场地的清扫保洁，负责物业管理区域内的垃圾清运，指导、监督业主和物业使用人进行生活垃圾分类，维护物业管理区域的环境卫生；
（六）对物业管理区域内违法搭建建筑物、构筑物、侵占和破坏绿化设施、市政公用设施、环卫设施、排水设施及破坏环境卫生等行为，进行劝导、采取合理措施制止并及时向有关部门报告；
（七）实行二十四小时值班制，建立和完善物业服务工作应急预案，及时处理物业服务中的突发事件及其他日常纠纷；
（八）听取业主委员会、业主的意见，改进和完善物业服务；
（九）配合行政执法机关、街道办事处、乡镇人民政府和居（村）民委员会做好社区管理相关工作；
（十）法律、法规规定的其他义务。
物业服务人未履行或者不完全履行物业服务合同约定以及相关行业规范确定的义务，造成公共绿地、林木、电梯等业主共有物业损毁，损害业主共同利益的，业主、业主委员会可以要求物业服务人承担继续履行、采取补救措施或者赔偿损失等违约责任。
分项义务 · 「物业服务人应当履行下列义务：」
-/
def check_a7d2d527fada_40 := review .obligation 10
theorem rule_a7d2d527fada_40 (xs : List Item) :
    check_a7d2d527fada_40 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_a7d2d527fada_40 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_a7d2d527fada_40 (List.replicate 10 .yes) = .clear := by decide
example : check_a7d2d527fada_40 (List.replicate 10 .unknown) = .pending := by decide
example : check_a7d2d527fada_40 (List.replicate 9 .no) = .wrongCount := by decide

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文
第十八条　场内经营者应当遵守下列规定：
（一）亮照、亮证经营；
（二）在固定摊位从事经营，不得占用公共区域经营、扩摊经营；
（三）履行食品安全责任；
（四）使用检定合格且与经营事项相适应的计量器具；
（五）按照规定保存产地证明或者购货凭证、合格证明文件；
（六）接触直接入口食品、熟食制品的经营者应当取得健康证明，配备（戴）防护设施设备；
（七）不得销售法律、法规禁止销售的野生动植物及其制品；
（八）法律、法规规定的其他事项。
分项义务 · 「场内经营者应当遵守下列规定：」
-/
def check_b3ff1089132b_18 := review .obligation 8
theorem rule_b3ff1089132b_18 (xs : List Item) :
    check_b3ff1089132b_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b3ff1089132b_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b3ff1089132b_18 (List.replicate 8 .yes) = .clear := by decide
example : check_b3ff1089132b_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_b3ff1089132b_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第二条　本条例适用于本市行政区域内城市建成区以及县级以上人民政府划定并公布实行城市管理的区域。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及县级以上人民政府划定并公布实行城市管理的区域。」
-/
def domain_55eb2ab81a46_2 : Domain := ⟨"江西省", "宜春市", "城市建成区以及县级以上人民政府划定并公布实行城市管理的区域", false⟩
def check_55eb2ab81a46_2 := route domain_55eb2ab81a46_2
theorem rule_55eb2ab81a46_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_55eb2ab81a46_2 p c fact other = .included ↔ territory domain_55eb2ab81a46_2 p c ∧
    fact domain_55eb2ab81a46_2.subject = .yes ∧ (domain_55eb2ab81a46_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_55eb2ab81a46_2 p c fact other
example : check_55eb2ab81a46_2 "江西省" "宜春市" (fun _ => .yes) .no = .included := by decide
example : check_55eb2ab81a46_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_55eb2ab81a46_2 "江西省" "宜春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第十条　城市市容和环境卫生责任人应当履行下列职责：
（一）保持责任区内市容整洁，无违反规定搭建、堆放、设摊、停车、张贴、涂写、刻画、吊挂、泼洒等行为；
（二）保持责任区内环境卫生整洁，无暴露垃圾、渣土、粪便、污水，无恶臭污染等；
（三）保持环境卫生设施整洁、完好；
（四）与城市市容和环境卫生主管部门约定的城市市容和环境卫生责任；
（五）法律、法规、规章规定的其他市容环境卫生责任。
责任人应当对责任区内违反城市市容和环境卫生管理规定的行为予以劝阻；劝阻无效的，应当向城市市容和环境卫生主管部门报告。
分项义务 · 「城市市容和环境卫生责任人应当履行下列职责：」
-/
def check_55eb2ab81a46_10 := review .obligation 5
theorem rule_55eb2ab81a46_10 (xs : List Item) :
    check_55eb2ab81a46_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_55eb2ab81a46_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_55eb2ab81a46_10 (List.replicate 5 .yes) = .clear := by decide
example : check_55eb2ab81a46_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_55eb2ab81a46_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第二十九条　车辆运输煤炭、土方、砂石、水泥、垃圾、灰浆等散装、流体物料的，应当遵守下列规定：
（一）采取密闭或者其他措施，防止遗撒；
（二）不得车轮带泥行驶；
（三）法律、法规规定的其他要求。
分项义务 · 「车辆运输煤炭、土方、砂石、水泥、垃圾、灰浆等散装、流体物料的，应当遵守下列规定：」
-/
def check_55eb2ab81a46_29 := review .obligation 3
theorem rule_55eb2ab81a46_29 (xs : List Item) :
    check_55eb2ab81a46_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_55eb2ab81a46_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_55eb2ab81a46_29 (List.replicate 3 .yes) = .clear := by decide
example : check_55eb2ab81a46_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_55eb2ab81a46_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文
第二条　本市行政区域内文明行为促进活动，适用本条例。
地域和事项 · 「本市行政区域内文明行为促进活动，适用本条例。」
-/
def domain_380079c54302_2 : Domain := ⟨"江西省", "宜春市", "文明行为促进活动", false⟩
def check_380079c54302_2 := route domain_380079c54302_2
theorem rule_380079c54302_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_380079c54302_2 p c fact other = .included ↔ territory domain_380079c54302_2 p c ∧
    fact domain_380079c54302_2.subject = .yes ∧ (domain_380079c54302_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_380079c54302_2 p c fact other
example : check_380079c54302_2 "江西省" "宜春市" (fun _ => .yes) .no = .included := by decide
example : check_380079c54302_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_380079c54302_2 "江西省" "宜春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文
第十七条　开采温汤地热水资源应当遵守下列规定：
(一)依法取得采矿许可证和取水许可证；
(二)在核定的限量范围内取水；
(三)符合井点总体布局和取水层位的要求，不得擅自变更井位、井径和井深；
(四)按照国家技术标准安装取水计量设施，并保证计量设施正常运行。
分项义务 · 「开采温汤地热水资源应当遵守下列规定：」
-/
def check_5d64c4002b64_17 := review .obligation 4
theorem rule_5d64c4002b64_17 (xs : List Item) :
    check_5d64c4002b64_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5d64c4002b64_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5d64c4002b64_17 (List.replicate 4 .yes) = .clear := by decide
example : check_5d64c4002b64_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_5d64c4002b64_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文
第二条　本条例适用于本市行政区域内的爱国卫生工作。
地域和事项 · 「本条例适用于本市行政区域内的爱国卫生工作。」
-/
def domain_1657d9fc1d42_2 : Domain := ⟨"江西省", "宜春市", "的爱国卫生工作", false⟩
def check_1657d9fc1d42_2 := route domain_1657d9fc1d42_2
theorem rule_1657d9fc1d42_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1657d9fc1d42_2 p c fact other = .included ↔ territory domain_1657d9fc1d42_2 p c ∧
    fact domain_1657d9fc1d42_2.subject = .yes ∧ (domain_1657d9fc1d42_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1657d9fc1d42_2 p c fact other
example : check_1657d9fc1d42_2 "江西省" "宜春市" (fun _ => .yes) .no = .included := by decide
example : check_1657d9fc1d42_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1657d9fc1d42_2 "江西省" "宜春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文
第三十三条　从事生活垃圾分类处置的单位应当遵守下列规定：
（一）按照国家有关规定接收和分类处置生活垃圾；
（二）保证生活垃圾处置设施设备正常运行；
（三）处置过程中排放的污水、废气、残渣等污染物，应当符合国家、省和本市有关污染物排放标准；
（四）按照国家有关标准监测污染物排放情况，并按照要求提交监测报告；
（五）建立环境信息公开制度，定期向社会公开年度环境报告书、生活垃圾处置设施主要污染物排放数据、环境检测等信息；
（六）制定应急方案，应对设施故障、事故等突发事件；
（七）未经批准不得擅自关闭、闲置或者拆除生活垃圾处置设施、场所；
（八）国家、省、市的其他有关规定。
分项义务 · 「从事生活垃圾分类处置的单位应当遵守下列规定：」
-/
def check_7f6cc3eec192_33 := review .obligation 8
theorem rule_7f6cc3eec192_33 (xs : List Item) :
    check_7f6cc3eec192_33 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7f6cc3eec192_33 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7f6cc3eec192_33 (List.replicate 8 .yes) = .clear := by decide
example : check_7f6cc3eec192_33 (List.replicate 8 .unknown) = .pending := by decide
example : check_7f6cc3eec192_33 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
