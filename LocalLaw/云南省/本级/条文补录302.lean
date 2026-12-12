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

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文
第十五条　有关县级人民政府湖泊管理机构履行下列职责：
（一）宣传和贯彻执行有关法律、法规、规章和政策；
（二）协调、督促有关县级人民政府相关部门和镇人民政府、街道办事处落实湖泊保护治理工作；
（三）按照省人民政府批准的范围和权限以及玉溪市人民政府的规定，相对集中行使部分行政处罚权；
（四）按照规定征收抚仙湖水资源、渔业资源增殖保护等资源有偿使用费；
（五）制定并组织实施抚仙湖渔业发展规划和渔业捕捞控制计划，规定捕捞方式和网具规格；
（六）执行抚仙湖年度水量调度计划；
（七）完成有关县级人民政府和玉溪市人民政府湖泊管理机构交办的其他事项。
分项义务 · 「有关县级人民政府湖泊管理机构履行下列职责：」
-/
def check_825220ef7a38_15 := review .obligation 7
theorem rule_825220ef7a38_15 (xs : List Item) :
    check_825220ef7a38_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_825220ef7a38_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_825220ef7a38_15 (List.replicate 7 .yes) = .clear := by decide
example : check_825220ef7a38_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_825220ef7a38_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文
第二十二条　生态保护缓冲区禁止下列行为：
（一）新建、改建、扩建工业项目；
（二）新建、改建、扩建商品住宅、宾馆、酒店等商业性质的开发项目，新建房屋开展民宿；
（三）新增移民搬迁安置项目、农村居民回迁安置项目（原住居民已拆迁待安置的项目除外）；
（四）改建、扩建移民搬迁安置项目、农村居民回迁安置项目；
（五）新建、改建、扩建排污口（城镇污水集中处理设施排污口除外）；
（六）绿色发展区禁止的行为。
生态保护缓冲区所有搬迁安置项目应当远离抚仙湖水体，并制定严格的环保措施，确保垃圾、污水全收集全处理。
分项禁止 · 「生态保护缓冲区禁止下列行为：」
-/
def check_825220ef7a38_22 := review .prohibition 6
theorem rule_825220ef7a38_22 (xs : List Item) :
    check_825220ef7a38_22 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_825220ef7a38_22 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_825220ef7a38_22 (List.replicate 6 .no) = .clear := by decide
example : check_825220ef7a38_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_825220ef7a38_22 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文
第二十四条　绿色发展区禁止下列行为：
（一）新建、改建、扩建污染环境、高耗水、高耗能、破坏生态平衡和自然景观的项目；
（二）无排污许可证或者违反排污许可证的规定直接或者间接向水体排放废水、污水；
（三）直接或者间接向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物，或者将含有可溶性剧毒废渣直接埋入地下；
（四）损毁或者擅自移动明确抚仙湖保护范围的有关界桩、标识或者抚仙湖保护其他相关标识标牌、环卫设施；
（五）生产、销售、使用杀鼠剂以外的限制使用类农药和含磷洗涤用品；
（六）损坏景物、破坏自然景观和园林植被、古树名木；
（七）生产、销售、使用国家明令禁止或者明令淘汰的一次性发泡塑料餐具、塑料袋等塑料制品；
（八）擅自取水或者违反取水许可规定取水；
（九）毁林、毁草；
（十）畜禽规模养殖；
（十一）新增生猪定点屠宰厂（场）；
（十二）擅自释放或者丢弃外来物种；
（十三）违法猎捕、杀害、买卖野生动物；
（十四）法律、法规禁止的其他行为。
分项禁止 · 「绿色发展区禁止下列行为：」
-/
def check_825220ef7a38_24 := review .prohibition 14
theorem rule_825220ef7a38_24 (xs : List Item) :
    check_825220ef7a38_24 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_825220ef7a38_24 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_825220ef7a38_24 (List.replicate 14 .no) = .clear := by decide
example : check_825220ef7a38_24 (List.replicate 14 .unknown) = .pending := by decide
example : check_825220ef7a38_24 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文
第二条　本省行政区域内的招标投标活动及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内的招标投标活动及其监督管理，适用本条例。」
-/
def domain_9f542fa7761f_2 : Domain := ⟨"云南省", "", "的招标投标活动及其监督管理", false⟩
def check_9f542fa7761f_2 := route domain_9f542fa7761f_2
theorem rule_9f542fa7761f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f542fa7761f_2 p c fact other = .included ↔ territory domain_9f542fa7761f_2 p c ∧
    fact domain_9f542fa7761f_2.subject = .yes ∧ (domain_9f542fa7761f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f542fa7761f_2 p c fact other
example : check_9f542fa7761f_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_9f542fa7761f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f542fa7761f_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文
第四十二条　评标专家在评标活动中，依法对投标文件独立进行评审，评审意见不受任何单位和个人的干预。评标专家参加评标活动可以依法取得劳务报酬。
评标专家应当履行下列义务：
（一）客观、公正地评标；
（二）对评标项目保密；
（三）在中标结果确定之前，不得与投标人及其利害关系人私下接触；
（四）不得收受招标人、投标人及其利害关系人财物或者其他利益；
（五）对本人提出的评审意见承担相应的法律责任；
（六）依法提出回避申请；
（七）对行政主管部门的监督、检查活动予以协助和配合。
分项义务 · 「评标专家应当履行下列义务：」
-/
def check_9f542fa7761f_42 := review .obligation 7
theorem rule_9f542fa7761f_42 (xs : List Item) :
    check_9f542fa7761f_42 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9f542fa7761f_42 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9f542fa7761f_42 (List.replicate 7 .yes) = .clear := by decide
example : check_9f542fa7761f_42 (List.replicate 7 .unknown) = .pending := by decide
example : check_9f542fa7761f_42 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文
第二条　本省行政区域内水泥、预拌混凝土和预拌砂浆的生产、销售、运输、使用及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内水泥、预拌混凝土和预拌砂浆的生产、销售、运输、使用及其监督管理，适用本条例。」
-/
def domain_8d5c6e2b6953_2 : Domain := ⟨"云南省", "", "水泥、预拌混凝土和预拌砂浆的生产、销售、运输、使用及其监督管理", false⟩
def check_8d5c6e2b6953_2 := route domain_8d5c6e2b6953_2
theorem rule_8d5c6e2b6953_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8d5c6e2b6953_2 p c fact other = .included ↔ territory domain_8d5c6e2b6953_2 p c ∧
    fact domain_8d5c6e2b6953_2.subject = .yes ∧ (domain_8d5c6e2b6953_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8d5c6e2b6953_2 p c fact other
example : check_8d5c6e2b6953_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_8d5c6e2b6953_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8d5c6e2b6953_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文
第九条　州（市）政府所在地和有条件的县（市、区）、乡（镇）政府所在地以及省级以上各类开发区、产业园区的建设工程禁止现场搅拌混凝土，并分期分批禁止现场搅拌砂浆。
有下列情形之一的，可以现场搅拌混凝土、砂浆：
（一）因交通运输条件限制，预拌混凝土、预拌砂浆专用车辆无法到达施工现场的；
（二）需要使用特种混凝土、特种砂浆，预拌混凝土、预拌砂浆生产企业无法供应的；
（三）施工现场30公里范围内没有预拌混凝土、预拌砂浆供应的；
（四）建设工程混凝土使用总量200立方米以下或者砂浆使用总量100立方米以下的。
禁止现场搅拌混凝土、砂浆的具体实施办法，由州（市）、县（市、区）人民政府制定并向社会公布。
列举情形之一 · 「有下列情形之一的，可以现场搅拌混凝土、砂浆：」
-/
def check_8d5c6e2b6953_9 := review .alternative 4
theorem rule_8d5c6e2b6953_9 (xs : List Item) :
    check_8d5c6e2b6953_9 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8d5c6e2b6953_9 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8d5c6e2b6953_9 (List.replicate 4 .no) = .clear := by decide
example : check_8d5c6e2b6953_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_8d5c6e2b6953_9 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文
第二十四条　本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的建设工程应当符合下列规定：
（一）设计单位应当在设计文件的建筑节能和环保专篇中注明使用散装水泥、预拌混凝土和预拌砂浆的要求，未注明的，施工图设计文件审查机构不得审查通过；
（二）建设单位和施工单位应当在工程招标、投标文件以及建设工程施工合同中，列明使用散装水泥、预拌混凝土和预拌砂浆的等级和数量，并按照要求进行施工；
（三）监理单位应当对工程施工中使用散装水泥、预拌混凝土和预拌砂浆情况进行监理；
（四）建设工程项目竣工验收时，应当将项目使用散装水泥、预拌混凝土和预拌砂浆的应用情况作为竣工验收的内容，并出具专项验收报告。
分项义务 · 「本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的建设工程应当符合下列规定：」
-/
def check_8d5c6e2b6953_24 := review .obligation 4
theorem rule_8d5c6e2b6953_24 (xs : List Item) :
    check_8d5c6e2b6953_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8d5c6e2b6953_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8d5c6e2b6953_24 (List.replicate 4 .yes) = .clear := by decide
example : check_8d5c6e2b6953_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_8d5c6e2b6953_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文
第二条　本省行政区域内涉及旅游的资源保护、开发建设、经营活动和监督管理及服务，适用本条例。
地域和事项 · 「本省行政区域内涉及旅游的资源保护、开发建设、经营活动和监督管理及服务，适用本条例。」
-/
def domain_2b4b74dd4243_2 : Domain := ⟨"云南省", "", "涉及旅游的资源保护、开发建设、经营活动和监督管理及服务", false⟩
def check_2b4b74dd4243_2 := route domain_2b4b74dd4243_2
theorem rule_2b4b74dd4243_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b4b74dd4243_2 p c fact other = .included ↔ territory domain_2b4b74dd4243_2 p c ∧
    fact domain_2b4b74dd4243_2.subject = .yes ∧ (domain_2b4b74dd4243_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b4b74dd4243_2 p c fact other
example : check_2b4b74dd4243_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_2b4b74dd4243_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b4b74dd4243_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文
第六条　省无线电管理机构履行下列职责：
（一）贯彻实施无线电管理的法律、法规，制定全省无线电事业发展规划、频率规划和具体管理规定，负责无线电管理工作的行政执法和监督检查；
（二）负责全省无线电频谱资源和无线电台址地面资源的管理，审批无线电台的设置、使用，核发《中华人民共和国无线电台执照》（以下简称无线电台执照）；依照国家规定的标准和程序收取无线电频率占用费等费用；
（三）负责无线电监测工作；
（四）协调处理无线电管理事宜，指导设台单位的无线电管理工作；
（五）组织实施无线电管制；
（六）提供无线电技术咨询和人员培训服务。
分项义务 · 「省无线电管理机构履行下列职责：」
-/
def check_aeea00442006_6 := review .obligation 6
theorem rule_aeea00442006_6 (xs : List Item) :
    check_aeea00442006_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aeea00442006_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aeea00442006_6 (List.replicate 6 .yes) = .clear := by decide
example : check_aeea00442006_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_aeea00442006_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文
第七条　地、州、市无线电管理机构履行下列职责：
（一）贯彻实施无线电管理的法律、法规，负责无线电管理工作的行政执法和监督检查；
（二）审查无线电台的建设布局和台址；
（三）按照权限审批无线电台的设置、使用，核发无线电台执照；
（四）受省无线电管理机构的委托，依照国家有关规定收取无线电频率占用费；
（五）实施无线电监测；
（六）提供无线电技术咨询和人员培训服务。
分项义务 · 「地、州、市无线电管理机构履行下列职责：」
-/
def check_aeea00442006_7 := review .obligation 6
theorem rule_aeea00442006_7 (xs : List Item) :
    check_aeea00442006_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aeea00442006_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aeea00442006_7 (List.replicate 6 .yes) = .clear := by decide
example : check_aeea00442006_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_aeea00442006_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文
第十一条　玉溪市人民政府承担星云湖保护治理主体责任，履行下列职责：
（一）制定促进星云湖保护治理、产业转型、绿色发展的政策措施；
（二）部署星云湖保护治理工作，组织实施星云湖保护治理目标责任、评估考核、责任追究等制度；
（三）批准星云湖流域国土空间保护和科学利用专项规划、水环境保护治理规划等相关规划；
（四）负责星云湖水资源调度；
（五）统筹安排星云湖保护治理项目建设和资金使用；
（六）组织领导所属部门和江川区人民政府履行星云湖保护治理职责；
（七）法律、法规和省人民政府规定的其他职责。
分项义务 · 「玉溪市人民政府承担星云湖保护治理主体责任，履行下列职责：」
-/
def check_ca9129c41251_11 := review .obligation 7
theorem rule_ca9129c41251_11 (xs : List Item) :
    check_ca9129c41251_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ca9129c41251_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ca9129c41251_11 (List.replicate 7 .yes) = .clear := by decide
example : check_ca9129c41251_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_ca9129c41251_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文
第十二条　江川区人民政府统筹推进星云湖流域生态环境保护与经济社会的协调发展，具体落实星云湖保护工作，履行下列职责：
（一）编制星云湖流域国土空间保护和科学利用专项规划、水环境保护治理规划等相关规划，报玉溪市人民政府批准后实施；
（二）编制星云湖水资源年度调度计划和取水总量控制计划，报玉溪市人民政府批准后实施；
（三）制定规划管控、资源保护和管理、生态环境治理、污染防治、生态修复、监管执法等方面的具体措施，并组织实施；
（四）制定并组织实施星云湖渔业发展规划；
（五）组织领导所属部门、星云湖流域内乡（镇）人民政府、街道办事处履行星云湖保护和管理职责；
（六）法律、法规和玉溪市人民政府规定的其他职责。
分项义务 · 「江川区人民政府统筹推进星云湖流域生态环境保护与经济社会的协调发展，具体落实星云湖保护工作，履行下列职责：」
-/
def check_ca9129c41251_12 := review .obligation 6
theorem rule_ca9129c41251_12 (xs : List Item) :
    check_ca9129c41251_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ca9129c41251_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ca9129c41251_12 (List.replicate 6 .yes) = .clear := by decide
example : check_ca9129c41251_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_ca9129c41251_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文
第十三条　星云湖流域内的乡（镇）人民政府、街道办事处应当加强星云湖的保护，实施网格化、精细化管理，履行下列职责：
（一）落实星云湖保护治理的相关规划、方案和措施；
（二）协助开展星云湖保护行政执法工作，制止并配合查处有关违法行为；
（三）防治面源污染、控制星云湖及入湖河道沿岸污染源；
（四）按照规定处置污水、生活垃圾及其他固体废物；
（五）负责辖区内入湖河道、沟渠、滩地等区域的日常管护；
（六）法律、法规和江川区人民政府规定的其他职责。
鼓励星云湖流域内的村（居）民委员会将星云湖保护纳入村规民约、居民公约，引导村（居）民遵守相关法律法规，参与星云湖保护。
分项义务 · 「星云湖流域内的乡（镇）人民政府、街道办事处应当加强星云湖的保护，实施网格化、精细化管理，履行下列职责：」
-/
def check_ca9129c41251_13 := review .obligation 6
theorem rule_ca9129c41251_13 (xs : List Item) :
    check_ca9129c41251_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ca9129c41251_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ca9129c41251_13 (List.replicate 6 .yes) = .clear := by decide
example : check_ca9129c41251_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_ca9129c41251_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文
第十四条　玉溪市人民政府湖泊管理机构履行下列职责：
（一）宣传和贯彻执行有关法律、法规、规章和政策；
（二）审查、监督实施星云湖流域国土空间保护和科学利用专项规划、水环境保护治理规划等相关规划；
（三）审查生态保护核心区的建设项目；
（四）按照省人民政府批准的范围和权限以及玉溪市人民政府的规定，查处重大或者跨县（市、区）违法行为；
（五）研究制定星云湖保护治理目标任务，协调、督促玉溪市人民政府有关部门和江川区人民政府履行星云湖保护职责，对江川区人民政府湖泊管理机构进行业务指导和监督检查；
（六）组织开展星云湖保护治理调查分析、科学研究，为玉溪市人民政府提供决策建议；
（七）玉溪市人民政府规定的其他职责。
分项义务 · 「玉溪市人民政府湖泊管理机构履行下列职责：」
-/
def check_ca9129c41251_14 := review .obligation 7
theorem rule_ca9129c41251_14 (xs : List Item) :
    check_ca9129c41251_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ca9129c41251_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ca9129c41251_14 (List.replicate 7 .yes) = .clear := by decide
example : check_ca9129c41251_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_ca9129c41251_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文
第十五条　江川区人民政府湖泊管理机构履行下列职责：
（一）宣传和贯彻执行有关法律、法规、规章和政策；
（二）协调、督促江川区人民政府有关部门和乡（镇）人民政府、街道办事处落实湖泊保护治理工作；
（三）按照省人民政府批准的范围和权限以及玉溪市人民政府的规定，在生态保护核心区相对集中行使部分行政处罚权；
（四）按照规定征收星云湖水资源、渔业资源增殖保护等资源有偿使用费；
（五）制定并组织实施星云湖渔业捕捞控制计划；
（六）完成江川区人民政府和玉溪市人民政府湖泊管理机构交办的其他事项。
分项义务 · 「江川区人民政府湖泊管理机构履行下列职责：」
-/
def check_ca9129c41251_15 := review .obligation 6
theorem rule_ca9129c41251_15 (xs : List Item) :
    check_ca9129c41251_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ca9129c41251_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ca9129c41251_15 (List.replicate 6 .yes) = .clear := by decide
example : check_ca9129c41251_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_ca9129c41251_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文
第二十四条　绿色发展区禁止下列行为：
（一）通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物；
（二）向入湖河道、沟渠、城镇排水管网排放超过国家、地方水污染物排放标准或者超过重点水污染物排放总量控制指标的水污染物；
（三）向入湖河道、沟渠、水库排放、倾倒、填埋油类、酸液、碱液、剧毒废液（渣）等；
（四）在入湖河道、沟渠、水库最高水位线以下的滩地和岸坡倾倒、堆放、贮存、填埋固体废弃物或者其他污染物，丢弃或者填埋病死动物、病害动物产品；
（五）在入湖河道、沟渠、水库内丢弃农药、农药包装物，清洗施药器械；
（六）向农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等；
（七）随意倾倒、堆放、填埋废弃菜叶等农业废弃物；
（八）生产、销售、使用含磷洗涤用品和国家明令禁止或者明令淘汰的一次性发泡塑料餐具、塑料袋；
（九）经营、使用杀鼠剂以外的限制使用类农药；
（十）违反规定处置生活垃圾，倾倒粪便或者直排畜禽养殖粪污；
（十一）侵占湿地、水库，擅自填堵、覆盖河道；
（十二）新增采矿、选矿；
（十三）开山、采石、挖砂、取土、毁林毁草；
（十四）擅自取水或者违反取水许可规定取水；
（十五）擅自释放或者丢弃外来物种；
（十六）法律、法规禁止的其他行为。
星云湖流域内原建成的磷化工等工矿企业和其他项目，应当严格管控，不得扩大原有矿山规模，采取措施防治污染，提升环保标准，确保污染物排放达到规定标准。
分项禁止 · 「绿色发展区禁止下列行为：」
-/
def check_ca9129c41251_24 := review .prohibition 16
theorem rule_ca9129c41251_24 (xs : List Item) :
    check_ca9129c41251_24 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_ca9129c41251_24 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_ca9129c41251_24 (List.replicate 16 .no) = .clear := by decide
example : check_ca9129c41251_24 (List.replicate 16 .unknown) = .pending := by decide
example : check_ca9129c41251_24 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文
第九条　昭阳区人民政府在保护区设立管理机构，具体负责保护区的管理工作，履行下列职责：
（一）宣传贯彻执行有关法律、法规和本条例；
（二）组织编制保护区规划，经批准后实施；
（三）组织或者协助有关部门和机构开展与黑颈鹤有关的科学研究，加强生态旅游管理，开展黑颈鹤保护和湿地研究的国际、国内合作项目；
（四）调查和监测黑颈鹤及亚高山湿地等自然资源变化情况并建立档案，开展黑颈鹤等鸟类疾病监测和栖息地环境监测活动；
（五）依法集中行使与黑颈鹤和湿地保护有关的部分行政处罚权，具体方案由昭阳区人民政府拟定，报昭通市人民政府批准后实施；
（六）昭阳区人民政府交办的与保护有关的其他事项。
分项义务 · 「昭阳区人民政府在保护区设立管理机构，具体负责保护区的管理工作，履行下列职责：」
-/
def check_073a43434952_9 := review .obligation 6
theorem rule_073a43434952_9 (xs : List Item) :
    check_073a43434952_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_073a43434952_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_073a43434952_9 (List.replicate 6 .yes) = .clear := by decide
example : check_073a43434952_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_073a43434952_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第十三条　建设工程产生的建筑垃圾、渣土、泥浆等废弃物，由建设单位按照相关规定处置。
运输建筑垃圾、渣土、泥浆的车辆，应当遵守下列规定：
（一）密闭运输；
（二）不得车轮带泥行驶；
（三）不得沿途泼洒；
（四）按照规定的时间和线路运送到指定场地。
分项义务 · 「运输建筑垃圾、渣土、泥浆的车辆，应当遵守下列规定：」
-/
def check_9374027db797_13 := review .obligation 4
theorem rule_9374027db797_13 (xs : List Item) :
    check_9374027db797_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9374027db797_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9374027db797_13 (List.replicate 4 .yes) = .clear := by decide
example : check_9374027db797_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_9374027db797_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第二十五条　市容和环境卫生责任人在责任区内应当履行下列责任：
（一）按照规定设置环境卫生设施，并保持整洁、完好；
（二）按照责任分工定时清扫、保洁，及时清理垃圾；
（三）保持市容整洁，无乱停车、乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；
（四）市容和环境卫生管理规定以及责任书约定的其他责任。
分项义务 · 「市容和环境卫生责任人在责任区内应当履行下列责任：」
-/
def check_9374027db797_25 := review .obligation 4
theorem rule_9374027db797_25 (xs : List Item) :
    check_9374027db797_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9374027db797_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9374027db797_25 (List.replicate 4 .yes) = .clear := by decide
example : check_9374027db797_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_9374027db797_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文
第四十一条　在城市建成区医院、学校、科研单位、公共场所、住宅及周边区域，禁止下列行为：
（一）在晚10点至晨6点之间进行产生环境噪声污染的建筑施工、装修和加工活动；
（二）在商业经营活动中使用边界噪声超标准的设备、设施；
（三）在公共场所或家庭室内进行严重影响周围居民生活的娱乐、健身等活动；
（四）高考、中考等重大社会活动期间，产生噪声污染的行为；
（五）其他产生噪声污染的行为。
前款第一项规定因特殊需要必须连续作业的，应当经环保行政主管部门批准，并尽可能采取措施降低噪声污染。
分项禁止 · 「在城市建成区医院、学校、科研单位、公共场所、住宅及周边区域，禁止下列行为：」
-/
def check_1b5e79f708cb_41 := review .prohibition 5
theorem rule_1b5e79f708cb_41 (xs : List Item) :
    check_1b5e79f708cb_41 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_1b5e79f708cb_41 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_1b5e79f708cb_41 (List.replicate 5 .no) = .clear := by decide
example : check_1b5e79f708cb_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_1b5e79f708cb_41 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文
第九条　国家机关的机构设置和调整的方案应当包括下列事项：
（一）设置和调整的依据、必要性和可行性；
（二）机构的名称、规格、职责和隶属关系；
（三）与相关机构的职能划分；
（四）内设机构的名称、规格和职责；
（五）人员编制。
分项义务 · 「国家机关的机构设置和调整的方案应当包括下列事项：」
-/
def check_9e3bf129cc3b_9 := review .obligation 5
theorem rule_9e3bf129cc3b_9 (xs : List Item) :
    check_9e3bf129cc3b_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9e3bf129cc3b_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9e3bf129cc3b_9 (List.replicate 5 .yes) = .clear := by decide
example : check_9e3bf129cc3b_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_9e3bf129cc3b_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文
第十六条　公共事务管理职能的配置应当符合下列要求：
（一）国家机关的行政管理职能与企业事业单位、社会中介组织的管理职能分开；
（二）权力和职责相协调；
（三）相同或者相近的职能由一个部门承担，确需由两个以上部门共同承担的，应当明确主办部门和协办部门。
分项义务 · 「公共事务管理职能的配置应当符合下列要求：」
-/
def check_9e3bf129cc3b_16 := review .obligation 3
theorem rule_9e3bf129cc3b_16 (xs : List Item) :
    check_9e3bf129cc3b_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9e3bf129cc3b_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9e3bf129cc3b_16 (List.replicate 3 .yes) = .clear := by decide
example : check_9e3bf129cc3b_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_9e3bf129cc3b_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文
第二十条　县级以上机构编制管理机关根据机构职能的变化情况可以对人员编制进行调整。人员编制调整方案应当包括下列事项：
（一）调整的依据、必要性和可行性；
（二）机构承担的职能及人员编制的现状；
（三）调整后的人员编制。
分项义务 · 「人员编制调整方案应当包括下列事项：」
-/
def check_9e3bf129cc3b_20 := review .obligation 3
theorem rule_9e3bf129cc3b_20 (xs : List Item) :
    check_9e3bf129cc3b_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9e3bf129cc3b_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9e3bf129cc3b_20 (List.replicate 3 .yes) = .clear := by decide
example : check_9e3bf129cc3b_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_9e3bf129cc3b_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文
第十一条　玉溪市人民政府承担杞麓湖保护治理主体责任，履行下列职责：
（一）批准杞麓湖流域国土空间保护和科学利用专项规划、水环境保护治理规划等相关规划；
（二）组织领导玉溪市人民政府有关部门和通海县人民政府履行杞麓湖保护治理职责；
（三）安排下达杞麓湖保护治理目标任务，组织实施杞麓湖保护目标责任、评估考核、责任追究等制度；
（四）统筹协调杞麓湖保护治理项目建设和资金使用；
（五）法律、法规和省人民政府规定的其他职责。
分项义务 · 「玉溪市人民政府承担杞麓湖保护治理主体责任，履行下列职责：」
-/
def check_3987c82b6028_11 := review .obligation 5
theorem rule_3987c82b6028_11 (xs : List Item) :
    check_3987c82b6028_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3987c82b6028_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3987c82b6028_11 (List.replicate 5 .yes) = .clear := by decide
example : check_3987c82b6028_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_3987c82b6028_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文
第十二条　通海县人民政府对杞麓湖流域实行统一保护、统一规划、统一管理、统一利用，履行下列职责：
（一）统筹推进杞麓湖流域生态环境保护与经济社会的协调发展；
（二）编制杞麓湖流域国土空间保护和科学利用专项规划、水环境保护治理规划等相关规划，报玉溪市人民政府批准后实施；
（三）编制杞麓湖水资源年度调度计划和取水总量控制计划，报玉溪市人民政府批准后实施；
（四）制定和组织实施规划管控、资源保护和管理、生态环境治理、污染防治、生态修复、监管执法等方面的具体措施，落实目标责任；
（五）制定并组织实施杞麓湖渔业发展规划和渔业捕捞控制计划，报玉溪市人民政府批准后实施；
（六）组织落实治污水、治农业面源污染、治垃圾、改善湖泊水生态工作；
（七）督促通海县人民政府有关部门、流域内乡（镇）人民政府、街道办事处履行杞麓湖保护和管理职责；
（八）法律、法规和玉溪市人民政府规定的其他职责。
分项义务 · 「通海县人民政府对杞麓湖流域实行统一保护、统一规划、统一管理、统一利用，履行下列职责：」
-/
def check_3987c82b6028_12 := review .obligation 8
theorem rule_3987c82b6028_12 (xs : List Item) :
    check_3987c82b6028_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3987c82b6028_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3987c82b6028_12 (List.replicate 8 .yes) = .clear := by decide
example : check_3987c82b6028_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_3987c82b6028_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文
第十三条　杞麓湖流域内的乡（镇）人民政府、街道办事处履行下列职责：
（一）实施杞麓湖保护治理的相关规划、方案和措施；
（二）协助开展杞麓湖保护行政执法工作，制止并配合查处有关违法行为；
（三）防治面源污染、控制杞麓湖及入湖河道沿岸污染源；
（四）按照规定处理污水、生活垃圾及其他固体废物；
（五）负责入湖河道、沟渠、湖岸、滩地等区域的日常管护、巡查检查和保洁工作；
（六）法律、法规和通海县人民政府规定的其他事项。
鼓励杞麓湖流域内的村（居）民委员会将杞麓湖保护纳入村规民约、居民公约，引导村（居）民遵守相关法律法规，参与杞麓湖保护。
分项义务 · 「杞麓湖流域内的乡（镇）人民政府、街道办事处履行下列职责：」
-/
def check_3987c82b6028_13 := review .obligation 6
theorem rule_3987c82b6028_13 (xs : List Item) :
    check_3987c82b6028_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3987c82b6028_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3987c82b6028_13 (List.replicate 6 .yes) = .clear := by decide
example : check_3987c82b6028_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_3987c82b6028_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文
第十四条　玉溪市人民政府湖泊管理机构履行下列职责：
（一）宣传和贯彻执行有关法律、法规、规章和政策，制定有关管理制度和措施；
（二）审查、监督实施杞麓湖流域国土空间保护和科学利用专项规划、水环境保护治理规划等相关规划；
（三）审查生态保护核心区的建设项目；
（四）按照省人民政府批准的范围和权限以及玉溪市人民政府的规定，查处重大或者跨县（市、区）违法行为；
（五）研究制定杞麓湖保护治理目标任务，协调、督促玉溪市人民政府有关部门和通海县人民政府履行杞麓湖保护职责，对通海县人民政府湖泊管理机构进行业务指导和监督检查；
（六）组织开展杞麓湖保护治理调查分析、科学研究，为玉溪市人民政府提供决策建议；
（七）玉溪市人民政府规定的其他职责。
分项义务 · 「玉溪市人民政府湖泊管理机构履行下列职责：」
-/
def check_3987c82b6028_14 := review .obligation 7
theorem rule_3987c82b6028_14 (xs : List Item) :
    check_3987c82b6028_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3987c82b6028_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3987c82b6028_14 (List.replicate 7 .yes) = .clear := by decide
example : check_3987c82b6028_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_3987c82b6028_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文
第十五条　通海县人民政府湖泊管理机构履行下列职责：
（一）宣传和贯彻执行有关法律、法规、规章和政策，制定有关管理制度和措施；
（二）协调、督促通海县人民政府有关部门和流域内乡（镇）人民政府、街道办事处落实湖泊保护治理工作；
（三）按照省人民政府批准的范围和权限以及玉溪市人民政府的规定，在生态保护核心区相对集中行使部分行政处罚权；
（四）按照规定征收杞麓湖水资源、渔业资源增殖保护等资源有偿使用费；
（五）通海县人民政府和玉溪市人民政府湖泊管理机构交办的其他事项。
分项义务 · 「通海县人民政府湖泊管理机构履行下列职责：」
-/
def check_3987c82b6028_15 := review .obligation 5
theorem rule_3987c82b6028_15 (xs : List Item) :
    check_3987c82b6028_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3987c82b6028_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3987c82b6028_15 (List.replicate 5 .yes) = .clear := by decide
example : check_3987c82b6028_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_3987c82b6028_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文
第二条　本省行政区域内林地的保护、管理、开发和利用，适用本条例。
地域和事项 · 「本省行政区域内林地的保护、管理、开发和利用，适用本条例。」
-/
def domain_728fa0ad8392_2 : Domain := ⟨"云南省", "", "林地的保护、管理、开发和利用", false⟩
def check_728fa0ad8392_2 := route domain_728fa0ad8392_2
theorem rule_728fa0ad8392_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_728fa0ad8392_2 p c fact other = .included ↔ territory domain_728fa0ad8392_2 p c ∧
    fact domain_728fa0ad8392_2.subject = .yes ∧ (domain_728fa0ad8392_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_728fa0ad8392_2 p c fact other
example : check_728fa0ad8392_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_728fa0ad8392_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_728fa0ad8392_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文
第十二条　申请林地权属登记，应当提交下列材料：
（一）林地权属登记申请；
（二）申请人身份证明；
（三）有关林地权属证明材料。
分项义务 · 「申请林地权属登记，应当提交下列材料：」
-/
def check_728fa0ad8392_12 := review .obligation 3
theorem rule_728fa0ad8392_12 (xs : List Item) :
    check_728fa0ad8392_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_728fa0ad8392_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_728fa0ad8392_12 (List.replicate 3 .yes) = .clear := by decide
example : check_728fa0ad8392_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_728fa0ad8392_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文
第十九条　申请变更登记或者注销登记，应当提交下列材料：
（一）林地权属变更或者注销申请；
（二）林权证；
（三）当事人身份证明；
（四）林地权属变更或者消灭的有关证明材料。
分项义务 · 「申请变更登记或者注销登记，应当提交下列材料：」
-/
def check_728fa0ad8392_19 := review .obligation 4
theorem rule_728fa0ad8392_19 (xs : List Item) :
    check_728fa0ad8392_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_728fa0ad8392_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_728fa0ad8392_19 (List.replicate 4 .yes) = .clear := by decide
example : check_728fa0ad8392_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_728fa0ad8392_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文
第八条　县级以上档案主管部门主管本行政区域内的档案工作，履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策；
（二）制定档案事业发展规划和档案工作制度规范，并组织实施；
（三）监督、指导档案馆和机关、团体、企业事业单位以及其他组织的档案工作；
（四）开展档案工作监督检查，依法查处档案违法行为；
（五）组织、指导档案理论和科学技术研究、档案信息化建设，开展档案宣传教育以及档案工作人员培训；
（六）法律、法规规定的其他职责。
分项义务 · 「县级以上档案主管部门主管本行政区域内的档案工作，履行下列职责：」
-/
def check_771023c484ae_8 := review .obligation 6
theorem rule_771023c484ae_8 (xs : List Item) :
    check_771023c484ae_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_771023c484ae_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_771023c484ae_8 (List.replicate 6 .yes) = .clear := by decide
example : check_771023c484ae_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_771023c484ae_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文
第十九条　森林防火期内，在森林防火区从事烧灰积肥，烧地（田）埂、甘蔗地、秸秆、牧草地，烧荒烧炭等野外农事用火的单位和个人，应当向所在地村（居）民委员会提出申请，由村（居）民委员会报乡（镇）人民政府、街道办事处批准。
经批准进行野外农事用火的，应当符合下列要求：
（一）森林火险等级在三级以下（含三级）；
（二）有专人监管用火现场；
（三）用火后彻底清灭余火；
（四）有其他必要的防火措施。
分项义务 · 「经批准进行野外农事用火的，应当符合下列要求：」
-/
def check_329dec0875f5_19 := review .obligation 4
theorem rule_329dec0875f5_19 (xs : List Item) :
    check_329dec0875f5_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_329dec0875f5_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_329dec0875f5_19 (List.replicate 4 .yes) = .clear := by decide
example : check_329dec0875f5_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_329dec0875f5_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文
第二十一条　森林防火期内，在森林防火区禁止下列行为：
（一）吸烟、烧纸、烧香；
（二）烧蜂、烧山狩猎；
（三）烤火、野炊、使用火把照明；
（四）燃放烟花爆竹和孔明灯；
（五）焚烧垃圾；
（六）其他非生产性用火。
在前款规定的时间和区域内，因民俗活动需要特殊野外用火的，由县级人民政府另行规定。
分项禁止 · 「森林防火期内，在森林防火区禁止下列行为：」
-/
def check_329dec0875f5_21 := review .prohibition 6
theorem rule_329dec0875f5_21 (xs : List Item) :
    check_329dec0875f5_21 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_329dec0875f5_21 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_329dec0875f5_21 (List.replicate 6 .no) = .clear := by decide
example : check_329dec0875f5_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_329dec0875f5_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文
第十五条　下列人员的遗体火化，除由丧属或者接待单位提交医疗机构或者公安机关出具的证明外，还应当提交下列材料：
（一）是港澳居民的，提交丧属或者香港、澳门特别行政区政府驻京办事处的书面申请；
（二）是台湾同胞的，提交丧属、接待单位或者台湾事务部门的书面申请；
（三）是华侨的，提交丧属、接待单位、侨务部门的书面申请；
（四）是外国人的，提交丧属或者所属国家驻华使领馆的书面申请。
港澳台同胞、华侨、外国人的遗体、骸骨或者骨灰需要运往国（境）外的，由省人民政府民政部门会同相关部门按照国家有关规定办理。
港澳台同胞、华侨、外国人的其他殡葬事宜，按照国家有关规定办理。
分项义务 · 「下列人员的遗体火化，除由丧属或者接待单位提交医疗机构或者公安机关出具的证明外，还应当提交下列材料：」
-/
def check_4491ad461c80_15 := review .obligation 4
theorem rule_4491ad461c80_15 (xs : List Item) :
    check_4491ad461c80_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4491ad461c80_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4491ad461c80_15 (List.replicate 4 .yes) = .clear := by decide
example : check_4491ad461c80_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_4491ad461c80_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第二条　本条例适用于本省行政区域内民用运输机场（包括军民合用机场的民用部分）（以下简称机场）的保护及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内民用运输机场（包括军民合用机场的民用部分）（以下简称机场）的保护及其相关活动。」
-/
def domain_bbc689f75d0d_2 : Domain := ⟨"云南省", "", "民用运输机场（包括军民合用机场的民用部分）（以下简称机场）的保护及其相关活动", false⟩
def check_bbc689f75d0d_2 := route domain_bbc689f75d0d_2
theorem rule_bbc689f75d0d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bbc689f75d0d_2 p c fact other = .included ↔ territory domain_bbc689f75d0d_2 p c ∧
    fact domain_bbc689f75d0d_2.subject = .yes ∧ (domain_bbc689f75d0d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bbc689f75d0d_2 p c fact other
example : check_bbc689f75d0d_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_bbc689f75d0d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bbc689f75d0d_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文
第二条　本省行政区域内的气象灾害防御活动，适用本条例。
本条例所称气象灾害防御，是指对干旱、暴雨（雪）、寒潮、雷电、冰雹、低温、霜冻、连阴雨、大风、大雾和高温等造成的气象灾害开展监测、预报、预警、调查、评估、研究和防灾、减灾的活动。
因气象因素引发的衍生、次生灾害的防御工作，适用有关法律、法规的规定。
地域和事项 · 「本省行政区域内的气象灾害防御活动，适用本条例。」
-/
def domain_f9edccf1ee61_2 : Domain := ⟨"云南省", "", "的气象灾害防御活动", false⟩
def check_f9edccf1ee61_2 := route domain_f9edccf1ee61_2
theorem rule_f9edccf1ee61_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9edccf1ee61_2 p c fact other = .included ↔ territory domain_f9edccf1ee61_2 p c ∧
    fact domain_f9edccf1ee61_2.subject = .yes ∧ (domain_f9edccf1ee61_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9edccf1ee61_2 p c fact other
example : check_f9edccf1ee61_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_f9edccf1ee61_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9edccf1ee61_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文
第二十五条　县级以上人民政府应当加强气象监测网络建设，并履行下列职责：
（一）加快移动应急观测系统、应急通信保障系统建设；
（二）建立气象灾害立体观测网，加强天气雷达、乡（镇）自动气象站和偏远山区、地质灾害多发点、监测站点稀疏区的监测设施建设；
（三）加密对暴雨、雷电、冰雹易发地的气象监测网络布点，实现灾害易发区乡村的监测设施全覆盖；
（四）加强粮食和烟叶等重点经济作物主产区、重点林区、生态保护重点区、水资源开发利用和保护重点区的旱情监测。
交通运输、通信管理等有关部门和单位应当加强交通和通信干线、重要输电线路沿线、重要输油（气）设施、重要水利工程、重点经济开发区、重点林区和旅游区等项目和区域的气象监测设施建设。
分项义务 · 「县级以上人民政府应当加强气象监测网络建设，并履行下列职责：」
-/
def check_f9edccf1ee61_25 := review .obligation 4
theorem rule_f9edccf1ee61_25 (xs : List Item) :
    check_f9edccf1ee61_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f9edccf1ee61_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f9edccf1ee61_25 (List.replicate 4 .yes) = .clear := by decide
example : check_f9edccf1ee61_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_f9edccf1ee61_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文
第十三条　县级以上水行政主管部门在水利工程监督管理工作中履行下列职责：
（一）宣传、贯彻执行有关法律、法规；
（二）监督、指导下级水行政主管部门或者水利工程管理单位的水利工程管理工作；
（三）建立水利工程监督检查和评价制度，定期对水利工程的日常管理、安全运行等情况进行监督检查；
（四）法律、法规规定的其他职责。
分项义务 · 「县级以上水行政主管部门在水利工程监督管理工作中履行下列职责：」
-/
def check_9b95c1a0a03f_13 := review .obligation 4
theorem rule_9b95c1a0a03f_13 (xs : List Item) :
    check_9b95c1a0a03f_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9b95c1a0a03f_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9b95c1a0a03f_13 (List.replicate 4 .yes) = .clear := by decide
example : check_9b95c1a0a03f_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_9b95c1a0a03f_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文
第十四条　水利工程管理单位应当履行下列职责：
（一）贯彻执行有关法律、法规；
（二）制定管理规则和操作规程，编制应急预案，开展工程安全检查、监测和资料整编工作；
（三）计划供水，计收水费；
（四）做好蓄水、调度和防汛抗旱等工作；
（五）维护水利工程，保持工程设施正常运行；
（六）法律、法规规定的其他职责。
分项义务 · 「水利工程管理单位应当履行下列职责：」
-/
def check_9b95c1a0a03f_14 := review .obligation 6
theorem rule_9b95c1a0a03f_14 (xs : List Item) :
    check_9b95c1a0a03f_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9b95c1a0a03f_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9b95c1a0a03f_14 (List.replicate 6 .yes) = .clear := by decide
example : check_9b95c1a0a03f_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_9b95c1a0a03f_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文
第十九条　生产建设单位实施水土保持方案时，应当遵守下列规定：
（一）控制地表扰动和植被损坏范围，减少占地面积；
（二）对占用土地的地表土分层剥离，并收集、堆存和再利用；
（三）对具备移植条件的原生植物进行移植。
分项义务 · 「生产建设单位实施水土保持方案时，应当遵守下列规定：」
-/
def check_abd02babb14d_19 := review .obligation 3
theorem rule_abd02babb14d_19 (xs : List Item) :
    check_abd02babb14d_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_abd02babb14d_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_abd02babb14d_19 (List.replicate 3 .yes) = .clear := by decide
example : check_abd02babb14d_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_abd02babb14d_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文
第十一条　县人民政府履行下列职责：
（一）统筹推进泸沽湖保护与经济社会的协调发展；
（二）组织编制泸沽湖流域国土空间保护和科学利用专项规划以及其他专项规划；
（三）协调、督促有关职能部门履行泸沽湖保护和管理职责；
（四）负责落实泸沽湖保护和管理的重大决策事项；
（五）法律、法规规定的其他职责。
分项义务 · 「县人民政府履行下列职责：」
-/
def check_73344a18beca_11 := review .obligation 5
theorem rule_73344a18beca_11 (xs : List Item) :
    check_73344a18beca_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_73344a18beca_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_73344a18beca_11 (List.replicate 5 .yes) = .clear := by decide
example : check_73344a18beca_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_73344a18beca_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文
第十二条　泸沽湖管理机构履行下列职责：
（一）宣传和贯彻执行有关法律、法规、规章和政策；
（二）制定泸沽湖保护和管理措施，报经批准后实施；
（三）组织实施泸沽湖流域国土空间保护和科学利用专项规划以及其他专项规划；
（四）建设以及维护保护管理设施；
（五）依法对新建、改建和扩建项目进行审核，并对建设活动进行监督检查；
（六）组织泸沽湖保护、治理、开发、利用的科学研究；
（七）按照依法批准的范围和权限，在流域内相对集中行使部分行政处罚权；
（八）建立侵占湖体、违法占地、违法建设等日常巡查和执法责任制度，及时制止违法行为；
（九）与相关部门共同实施自然资源、旅游文化资源的调查登记、保护开发和利用管理；
（十）开展珍贵、濒危野生动植物等自然资源和古树名木的保护工作；
（十一）负责民族传统文化保护工作；
（十二）落实云南、四川两省协同保护治理泸沽湖的具体工作。
分项义务 · 「泸沽湖管理机构履行下列职责：」
-/
def check_73344a18beca_12 := review .obligation 12
theorem rule_73344a18beca_12 (xs : List Item) :
    check_73344a18beca_12 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_73344a18beca_12 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_73344a18beca_12 (List.replicate 12 .yes) = .clear := by decide
example : check_73344a18beca_12 (List.replicate 12 .unknown) = .pending := by decide
example : check_73344a18beca_12 (List.replicate 11 .no) = .wrongCount := by decide

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文
第十三条　镇人民政府履行下列职责：
（一）配合实施泸沽湖保护治理的相关规划、方案和措施；
（二）协助开展泸沽湖保护行政执法工作，配合查处有关违法行为；
（三）防治面源污染、控制泸沽湖及入湖河道沿岸污染源；
（四）负责入湖河道、沟渠的管护和社区保洁工作；
（五）按照规定处理污水、生活垃圾和其他固体废物；
（六）法律、法规规定的其他职责。
镇人民政府指导村民委员会做好泸沽湖保护工作，鼓励在村规民约中对泸沽湖保护作出规定。
分项义务 · 「镇人民政府履行下列职责：」
-/
def check_73344a18beca_13 := review .obligation 6
theorem rule_73344a18beca_13 (xs : List Item) :
    check_73344a18beca_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_73344a18beca_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_73344a18beca_13 (List.replicate 6 .yes) = .clear := by decide
example : check_73344a18beca_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_73344a18beca_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文
第二十条　生态保护核心区禁止下列行为：
（一）新建、改建、扩建建（构）筑物或者设施，符合本条例第十九条规定的除外；
（二）填湖、围湖、建鱼塘等非法侵占河湖水域，或者违法利用、占用河湖岸线；
（三）网箱、围栏（网）养殖；
（四）电鱼、毒鱼、炸鱼；
（五）在湖内游泳；
（六）在泸沽湖水体清洗车辆、宠物、畜禽、农产品、生产生活用具和其他可能污染水体的物品；
（七）搭棚、摆摊、烧烤、野炊、露营；
（八）生态保护缓冲区禁止的行为。
分项禁止 · 「生态保护核心区禁止下列行为：」
-/
def check_73344a18beca_20 := review .prohibition 8
theorem rule_73344a18beca_20 (xs : List Item) :
    check_73344a18beca_20 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_73344a18beca_20 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_73344a18beca_20 (List.replicate 8 .no) = .clear := by decide
example : check_73344a18beca_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_73344a18beca_20 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文
第二十七条　绿色发展区禁止下列行为：
（一）砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙、取土、打井、修坟立碑等活动，开山、开荒等破坏景观、植被、地形地貌的活动；
（二）建设严重污染环境、破坏资源或者自然景观的项目；
（三）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（四）生产、销售、使用杀鼠剂以外的限制使用类农药和含磷洗涤用品；
（五）向入湖河道、沟渠倾倒粪便、污水，丢弃农药、农药包装物；
（六）向入湖河道、沟渠、河道岸坡以及湖泊滩地排放、倾倒和填埋油类、酸液、碱液、剧毒废液废渣；
（七）随意倾倒、填埋、抛撒、堆放或者焚烧垃圾以及丢弃畜禽尸体等废弃物；
（八）畜禽规模养殖；
（九）擅自释放或者丢弃外来物种，种植不符合生态要求的生物物种；
（十）损毁防汛、水文、水利、气象、环境监测等设施；
（十一）损毁或者擅自移动界桩、标识；
（十二）酒吧、歌舞娱乐、音像店、棋牌室等经营场所产生超过国家规定的环境噪声排放标准的边界噪声；
（十三）擅自取水或者违反取水许可规定取水；
（十四）法律、法规禁止的其他行为。
分项禁止 · 「绿色发展区禁止下列行为：」
-/
def check_73344a18beca_27 := review .prohibition 14
theorem rule_73344a18beca_27 (xs : List Item) :
    check_73344a18beca_27 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_73344a18beca_27 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_73344a18beca_27 (List.replicate 14 .no) = .clear := by decide
example : check_73344a18beca_27 (List.replicate 14 .unknown) = .pending := by decide
example : check_73344a18beca_27 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第十条　县级以上消防救援机构履行下列职责：
（一）参与编制城乡消防规划；
（二）依法实施消防行政许可和消防监督管理，查处消防安全违法行为；
（三）依法统一组织、指挥火灾扑救，调查、处理火灾事故，统计火灾损失；
（四）依照国家规定承担重大灾害事故和其他以抢救人员生命为主的应急救援工作；
（五）对消防产品的使用实施监督管理；
（六）对承担消防监督管理职责的部门、其他消防队伍及公安派出所进行业务指导；
（七）开展日常消防安全宣传教育，为学校指派消防辅导员；
（八）对消防安全专业培训工作、消防职业技能鉴定工作和从事消防技术服务的单位、个人进行监督管理；
（九）法律、法规规定的其他职责。
公安派出所依照规定进行消防监督检查，并对规定范围内的公众聚集场所实施消防安全检查。具体办法由省公安机关制定。
分项义务 · 「县级以上消防救援机构履行下列职责：」
-/
def check_0495550ab552_10 := review .obligation 9
theorem rule_0495550ab552_10 (xs : List Item) :
    check_0495550ab552_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_0495550ab552_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_0495550ab552_10 (List.replicate 9 .yes) = .clear := by decide
example : check_0495550ab552_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_0495550ab552_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文
第十三条　昆明市人民政府承担滇池保护治理主体责任，统筹推进滇池流域生态环境保护与经济社会的协调发展，履行下列职责：
（一）组织编制滇池保护规划、实施方案并统筹实施；
（二）批准滇池流域国土空间保护和科学利用专项规划并统筹实施；
（三）指导、协调、督促所属部门和县级人民政府履行滇池保护职责；
（四）安排下达滇池保护治理目标任务，组织实施滇池保护目标责任制、评估考核制、责任追究制；
（五）组织实施重点水污染物排放总量控制制度；
（六）组织编制滇池流域水资源优化调度方案；
（七）管理滇池保护专项资金的使用；
（八）统筹安排城镇污水集中处理设施及配套管网的建设和管理；
（九）法律、法规和省人民政府规定的其他职责。
滇池流域内的各开发（度假）区管理委员会应当按照规定做好管理范围内滇池保护有关工作。
分项义务 · 「昆明市人民政府承担滇池保护治理主体责任，统筹推进滇池流域生态环境保护与经济社会的协调发展，履行下列职责：」
-/
def check_d6c95ee6fdca_13 := review .obligation 9
theorem rule_d6c95ee6fdca_13 (xs : List Item) :
    check_d6c95ee6fdca_13 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_d6c95ee6fdca_13 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_d6c95ee6fdca_13 (List.replicate 9 .yes) = .clear := by decide
example : check_d6c95ee6fdca_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_d6c95ee6fdca_13 (List.replicate 8 .no) = .wrongCount := by decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文
第十四条　五华区、盘龙区、官渡区、西山区、呈贡区、晋宁区人民政府（以下简称有关县级人民政府）在本行政区域内履行下列职责：
（一）指导、协调、督促所属部门和乡（镇）人民政府、街道办事处履行滇池保护职责；
（二）具体实施滇池保护规划、实施方案和主要污染物排放总量控制计划，制定具体保护措施，落实目标责任；
（三）组织建设和管理城镇污水集中处理设施及配套管网；
（四）制定入湖河道综合治理方案，组织实施河道截污、清淤、生态修复、保洁等工作；
（五）制定并实施入湖面源污染控制措施；
（六）建立城乡生活污水、垃圾处理制度和收集处置系统；
（七）组织实施生态修复工作，建设和保护湿地、林地；
（八）法律、法规和昆明市人民政府规定的其他职责。
分项义务 · 「五华区、盘龙区、官渡区、西山区、呈贡区、晋宁区人民政府（以下简称有关县级人民政府）在本行政区域内履行下列职责：」
-/
def check_d6c95ee6fdca_14 := review .obligation 8
theorem rule_d6c95ee6fdca_14 (xs : List Item) :
    check_d6c95ee6fdca_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d6c95ee6fdca_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d6c95ee6fdca_14 (List.replicate 8 .yes) = .clear := by decide
example : check_d6c95ee6fdca_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_d6c95ee6fdca_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文
第十五条　滇池流域内的乡（镇）人民政府、街道办事处（以下简称有关乡（镇）人民政府、街道办事处）在本行政区域内履行下列职责：
（一）落实滇池保护相关计划和措施；
（二）落实入湖河道综合治理年度计划；
（三）防治面源污染；
（四）按照规定处理污水、生活垃圾及其他固体废物；
（五）承担入湖河道、湖滨生态带的日常管护、巡查检查工作，制止并协助查处违法行为。
滇池流域内的村（居）民委员会协助开展滇池保护工作，及时上报所发现的污染或者破坏湖泊生态环境的行为；鼓励将滇池保护内容纳入村规民约、居民公约，引导村（居）民遵守有关法律、法规，参与滇池保护。
分项义务 · 「滇池流域内的乡（镇）人民政府、街道办事处（以下简称有关乡（镇）人民政府、街道办事处）在本行政区域内履行下列职责：」
-/
def check_d6c95ee6fdca_15 := review .obligation 5
theorem rule_d6c95ee6fdca_15 (xs : List Item) :
    check_d6c95ee6fdca_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d6c95ee6fdca_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d6c95ee6fdca_15 (List.replicate 5 .yes) = .clear := by decide
example : check_d6c95ee6fdca_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_d6c95ee6fdca_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文
第十七条　昆明市滇池管理部门履行下列职责：
（一）宣传和贯彻执行有关法律、法规、规章和政策，对县级滇池管理部门实行业务指导，统筹、协调、督促市级有关部门履行滇池保护职责；
（二）编制滇池保护规划、实施方案并组织实施；
（三）编制滇池流域国土空间保护和科学利用专项规划；
（四）参与其他部门负责的滇池保护相关规划编制；
（五）统筹落实滇池保护治理目标任务；
（六）负责滇池水位调控；
（七）按照本条例规定对有关项目、活动提出意见；
（八）组织开展滇池保护的科学研究；
（九）管理滇池渔业船舶，实施捕捞许可制度，组织实施滇池水生生物保护措施；
（十）负责滇池水域水上交通安全及船舶污染水体防治工作，发放船舶入湖许可证；
（十一）参与建立滇池水环境质量、水生态监测网络，开展系统监测；
（十二）组织开展滇池水面保洁，统筹协调有关县级人民政府开展入湖河道水环境整治工作；
（十三）昆明市人民政府规定的其他职责。
有关县级人民政府滇池管理部门应当根据本级人民政府规定的职责，做好滇池保护的有关工作。
分项义务 · 「昆明市滇池管理部门履行下列职责：」
-/
def check_d6c95ee6fdca_17 := review .obligation 13
theorem rule_d6c95ee6fdca_17 (xs : List Item) :
    check_d6c95ee6fdca_17 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_d6c95ee6fdca_17 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_d6c95ee6fdca_17 (List.replicate 13 .yes) = .clear := by decide
example : check_d6c95ee6fdca_17 (List.replicate 13 .unknown) = .pending := by decide
example : check_d6c95ee6fdca_17 (List.replicate 12 .no) = .wrongCount := by decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文
第二十三条　生态保护核心区禁止下列行为：
（一）新建、改建、扩建建（构）筑物、设施，符合本条例第二十二条规定的除外；
（二）非法侵占水域，或者违法利用、占用河湖岸线；
（三）在划定区域外搭棚、摆摊、设点经营；
（四）露营、野炊、烧烤、篝火；
（五）使用机动船、电动拖网或者污染水体的设施捕捞；
（六）围堰、网箱、围网养殖，暂养水生生物；
（七）擅自采捞对净化水质有益的水草、底栖生物和其他水生生物；
（八）投放外来物种或者其他非本地物种种质资源；
（九）在滇池水体清洗车辆、宠物、畜禽、农产品、生产生活用具和其他可能污染水体的物品；
（十）生态保护缓冲区禁止的行为。
分项禁止 · 「生态保护核心区禁止下列行为：」
-/
def check_d6c95ee6fdca_23 := review .prohibition 10
theorem rule_d6c95ee6fdca_23 (xs : List Item) :
    check_d6c95ee6fdca_23 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_d6c95ee6fdca_23 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_d6c95ee6fdca_23 (List.replicate 10 .no) = .clear := by decide
example : check_d6c95ee6fdca_23 (List.replicate 10 .unknown) = .pending := by decide
example : check_d6c95ee6fdca_23 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第十七条　申请燃气经营许可证的企业，应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源；
（三）有符合国家标准的燃气生产、储气、输配、供应、计量、安全等设施；
（四）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（五）企业主要负责人、安全生产管理人员和储运、服务人员职业技能符合国家标准或者经专业培训并考核合格；
（六）法律、行政法规规定的其他条件。
燃气经营许可证由燃气设施所在地的州（市）、县（市、区）燃气管理部门核发。
已取得燃气经营许可证的燃气经营企业，应当每年向燃气管理部门报送上一年度企业报告。
燃气经营企业从事气瓶充装活动的，应当依法取得气瓶充装许可证。气瓶充装许可证由省市场监督管理部门核发。
分项义务 · 「申请燃气经营许可证的企业，应当具备下列条件：」
-/
def check_945afbc0a546_17 := review .obligation 6
theorem rule_945afbc0a546_17 (xs : List Item) :
    check_945afbc0a546_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_945afbc0a546_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_945afbc0a546_17 (List.replicate 6 .yes) = .clear := by decide
example : check_945afbc0a546_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_945afbc0a546_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文
第三十八条　补水工程设施产权单位负责补水工程设施的保护和管理工作，主要履行下列职责：
（一）宣传贯彻有关法律、法规；
（二）负责补水工程设施、设备的管理和运行维护，保持工程设备完好，确保工程设施正常运行；
（三）按照规程规范，做好工程巡视、检查、观测和资料的整理工作；
（四）负责德泽水库、干河泵站、输水设施的运行调度和灾害抢险工作；
（五）组织拟定德泽水库、干河泵站、输水设施的突发事件应急预案。
分项义务 · 「补水工程设施产权单位负责补水工程设施的保护和管理工作，主要履行下列职责：」
-/
def check_2acda9c27ecf_38 := review .obligation 5
theorem rule_2acda9c27ecf_38 (xs : List Item) :
    check_2acda9c27ecf_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2acda9c27ecf_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2acda9c27ecf_38 (List.replicate 5 .yes) = .clear := by decide
example : check_2acda9c27ecf_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_2acda9c27ecf_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第三十五条　驾驶非机动车应当遵守下列规定：
（一）不得逆向行驶或者以危险方式载人；
（二）时速不高于15公里；
（三）转弯时提前示意或者开启转向灯；
（四）不得以手持方式使用电话；
（五）遇行人通过人行横道时，应当停车或者减速避让；
（六）电动自行车只能载1名未成年人，16周岁以下的未成年人不得驾驶电动自行车。
分项义务 · 「驾驶非机动车应当遵守下列规定：」
-/
def check_b9e686adc1df_35 := review .obligation 6
theorem rule_b9e686adc1df_35 (xs : List Item) :
    check_b9e686adc1df_35 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b9e686adc1df_35 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b9e686adc1df_35 (List.replicate 6 .yes) = .clear := by decide
example : check_b9e686adc1df_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_b9e686adc1df_35 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文
第二条　本省行政区域内的生态环境保护及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内的生态环境保护及其监督管理活动，适用本条例。」
-/
def domain_7c44ac69deaa_2 : Domain := ⟨"云南省", "", "的生态环境保护及其监督管理活动", false⟩
def check_7c44ac69deaa_2 := route domain_7c44ac69deaa_2
theorem rule_7c44ac69deaa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c44ac69deaa_2 p c fact other = .included ↔ territory domain_7c44ac69deaa_2 p c ∧
    fact domain_7c44ac69deaa_2.subject = .yes ∧ (domain_7c44ac69deaa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c44ac69deaa_2 p c fact other
example : check_7c44ac69deaa_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_7c44ac69deaa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c44ac69deaa_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文
第二条　本省行政区域内电信设施的建设和保护活动，适用本条例。
本条例所称电信设施，是指为社会公众提供电信服务并实现电信功能的通信交换、传输设备及其配套设施，包括通信机房、基站、光（电）缆、管道、杆（塔）、分线箱（盒）、交接箱（间）、节点设备等。
法律、行政法规对电信设施建设和保护已有规定的，从其规定。
地域和事项 · 「本省行政区域内电信设施的建设和保护活动，适用本条例。」
-/
def domain_8c89f888c171_2 : Domain := ⟨"云南省", "", "电信设施的建设和保护活动", false⟩
def check_8c89f888c171_2 := route domain_8c89f888c171_2
theorem rule_8c89f888c171_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c89f888c171_2 p c fact other = .included ↔ territory domain_8c89f888c171_2 p c ∧
    fact domain_8c89f888c171_2.subject = .yes ∧ (domain_8c89f888c171_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c89f888c171_2 p c fact other
example : check_8c89f888c171_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_8c89f888c171_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c89f888c171_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第二十四条　禁止任何单位和个人在架空电力线路杆塔、拉线基础保护区内取土、挖沙、采石、打桩、钻探、开挖或者倾倒腐蚀性化学物品。
在电力设施保护区以外，进行可能危及架空电力线路杆塔、拉线基础安全的作业时，应当遵守下列规定：
（一）预留人员、车辆通行的道路，以适应电力设施的维护、检修和事故抢修；
（二）不得影响基础的稳定，可能导致基础不稳定的，应当修筑符合技术标准或者安全要求的加固护坡；
（三）不得损害电力设施接地装置或者改变其埋设深度。
分项义务 · 「在电力设施保护区以外，进行可能危及架空电力线路杆塔、拉线基础安全的作业时，应当遵守下列规定：」
-/
def check_b5cedd6ce132_24 := review .obligation 3
theorem rule_b5cedd6ce132_24 (xs : List Item) :
    check_b5cedd6ce132_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b5cedd6ce132_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b5cedd6ce132_24 (List.replicate 3 .yes) = .clear := by decide
example : check_b5cedd6ce132_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_b5cedd6ce132_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第二十四条　探矿权转让应当具备下列条件：
（一）自勘查许可证颁发之日起满两年并完成国家规定的最低勘查投入，或者发现可供进一步勘查、开采的矿产资源；
（二）按国家规定已经缴纳探矿权有偿取得的费用；
（三）探矿权属无争议；
（四）国务院地质矿产行政主管部门和省人民政府规定的其他条件。
转让探矿权应将勘查许可证规定的全部勘查区块一次性转让。
分项义务 · 「探矿权转让应当具备下列条件：」
-/
def check_6f9021159113_24 := review .obligation 4
theorem rule_6f9021159113_24 (xs : List Item) :
    check_6f9021159113_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6f9021159113_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6f9021159113_24 (List.replicate 4 .yes) = .clear := by decide
example : check_6f9021159113_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_6f9021159113_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第二十五条　采矿权转让应当具备下列条件：
（一）已经取得采矿权的矿山企业因企业合并、分立、与他人合资、合作经营，或者因企业资产出售以及有其他变更企业资产产权的情况而需要变更采矿权主体；
（二）矿山投入采矿生产一年以上；
（三）按国家规定已经缴纳资源税、采矿权有偿取得的费用、矿产资源补偿费；
（四）采矿权属无争议；
（五）国务院地质矿产行政主管部门和省人民政府规定的其他条件。
采矿权转让的受让人应当具备采矿权人的资质条件。
分项义务 · 「采矿权转让应当具备下列条件：」
-/
def check_6f9021159113_25 := review .obligation 5
theorem rule_6f9021159113_25 (xs : List Item) :
    check_6f9021159113_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6f9021159113_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6f9021159113_25 (List.replicate 5 .yes) = .clear := by decide
example : check_6f9021159113_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_6f9021159113_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文
第二条　本省行政区域内基本养老保险费、基本医疗保险费、失业保险费、工伤保险费、生育保险费（以下统称社会保险费）的征收和缴纳，适用本条例。
本条例所称缴费单位、缴费个人，是指依照有关法律、法规和国务院的规定，应当缴纳社会保险费的单位和个人。
地域和事项 · 「本省行政区域内基本养老保险费、基本医疗保险费、失业保险费、工伤保险费、生育保险费（以下统称社会保险费）的征收和缴纳，适用本条例。」
-/
def domain_86cf78450574_2 : Domain := ⟨"云南省", "", "基本养老保险费、基本医疗保险费、失业保险费、工伤保险费、生育保险费（以下统称社会保险费）的征收和缴纳", false⟩
def check_86cf78450574_2 := route domain_86cf78450574_2
theorem rule_86cf78450574_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_86cf78450574_2 p c fact other = .included ↔ territory domain_86cf78450574_2 p c ∧
    fact domain_86cf78450574_2.subject = .yes ∧ (domain_86cf78450574_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_86cf78450574_2 p c fact other
example : check_86cf78450574_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_86cf78450574_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_86cf78450574_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文
第二条　本省行政区域内社会信用信息管理、守信激励和失信惩戒、信用主体权益保护、信用服务行业规范发展和社会信用
环境建设等活动，适用本条例。
地域和事项 · 「本省行政区域内社会信用信息管理、守信激励和失信惩戒、信用主体权益保护、信用服务行业规范发展和社会信用环境建设等活动，适用本条例。」
-/
def domain_646339c1cae0_2 : Domain := ⟨"云南省", "", "社会信用信息管理、守信激励和失信惩戒、信用主体权益保护、信用服务行业规范发展和社会信用环境建设等活动", false⟩
def check_646339c1cae0_2 := route domain_646339c1cae0_2
theorem rule_646339c1cae0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_646339c1cae0_2 p c fact other = .included ↔ territory domain_646339c1cae0_2 p c ∧
    fact domain_646339c1cae0_2.subject = .yes ∧ (domain_646339c1cae0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_646339c1cae0_2 p c fact other
example : check_646339c1cae0_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_646339c1cae0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_646339c1cae0_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文
第四十条　国家机关和法律、法规授权的具有管理公共事务职能的组织、市场信用信息提供单位、市场信用服务机构及其工作人员，不得实施下列行为：
（一）非法采集、归集、公开、共享、查询、使用社会信用信息；
（二）泄露、篡改、毁损、窃取、出售或者非法提供社会信用信息；
（三）非法获取、传播、利用社会信用信息谋取私利；
（四）法律、法规禁止的其他行为。
分项禁止 · 「国家机关和法律、法规授权的具有管理公共事务职能的组织、市场信用信息提供单位、市场信用服务机构及其工作人员，不得实施下列行为：」
-/
def check_646339c1cae0_40 := review .prohibition 4
theorem rule_646339c1cae0_40 (xs : List Item) :
    check_646339c1cae0_40 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_646339c1cae0_40 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_646339c1cae0_40 (List.replicate 4 .no) = .clear := by decide
example : check_646339c1cae0_40 (List.replicate 4 .unknown) = .pending := by decide
example : check_646339c1cae0_40 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文
第二条　本省行政区域内的社会科学普及活动，适用本条例。
本条例所称社会科学普及，是指采取公众易于认知、理解、接受和参与的方式，普及社会科学知识，倡导科学方法，传播科学思想，传承人类文明，弘扬人文精神的公益活动。
地域和事项 · 「本省行政区域内的社会科学普及活动，适用本条例。」
-/
def domain_60ebaf5d7016_2 : Domain := ⟨"云南省", "", "的社会科学普及活动", false⟩
def check_60ebaf5d7016_2 := route domain_60ebaf5d7016_2
theorem rule_60ebaf5d7016_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_60ebaf5d7016_2 p c fact other = .included ↔ territory domain_60ebaf5d7016_2 p c ∧
    fact domain_60ebaf5d7016_2.subject = .yes ∧ (domain_60ebaf5d7016_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_60ebaf5d7016_2 p c fact other
example : check_60ebaf5d7016_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_60ebaf5d7016_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_60ebaf5d7016_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文
第四条　县级以上社会科学界联合会或者负责社会科学普及工作的机构（以下简称社科联或者社会科学普及机构），履行下列职责：
（一）拟订并组织实施社会科学普及规划、计划和政策措施；
（二）组织、指导单位和个人开展社会科学普及活动；
（三）负责社会科学普及工作的综合协调、监督检查；
（四）组织社会科学普及研究、人才培训和对外合作交流；
（五）法律法规规定的其他职责。
分项义务 · 「县级以上社会科学界联合会或者负责社会科学普及工作的机构（以下简称社科联或者社会科学普及机构），履行下列职责：」
-/
def check_60ebaf5d7016_4 := review .obligation 5
theorem rule_60ebaf5d7016_4 (xs : List Item) :
    check_60ebaf5d7016_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_60ebaf5d7016_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_60ebaf5d7016_4 (List.replicate 5 .yes) = .clear := by decide
example : check_60ebaf5d7016_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_60ebaf5d7016_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第二条　本省行政区域内的禁毒宣传教育、毒品管制、戒毒管理和服务、禁毒国际合作、禁毒保障等工作，适用本条例。
地域和事项 · 「本省行政区域内的禁毒宣传教育、毒品管制、戒毒管理和服务、禁毒国际合作、禁毒保障等工作，适用本条例。」
-/
def domain_0b7bf317dc4a_2 : Domain := ⟨"云南省", "", "的禁毒宣传教育、毒品管制、戒毒管理和服务、禁毒国际合作、禁毒保障等工作", false⟩
def check_0b7bf317dc4a_2 := route domain_0b7bf317dc4a_2
theorem rule_0b7bf317dc4a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b7bf317dc4a_2 p c fact other = .included ↔ territory domain_0b7bf317dc4a_2 p c ∧
    fact domain_0b7bf317dc4a_2.subject = .yes ∧ (domain_0b7bf317dc4a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b7bf317dc4a_2 p c fact other
example : check_0b7bf317dc4a_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_0b7bf317dc4a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b7bf317dc4a_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第五条　县级以上人民政府设立禁毒委员会。禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作，具体履行下列职责：
（一）拟定禁毒工作规划、计划和政策措施；
（二）建立健全禁毒协调合作机制和联席会议、信息共享等制度；
（三）指导、督促禁毒委员会成员单位和下一级政府履行禁毒工作职责，并组织考核；
（四）确定禁毒重点整治地区并督促整治；
（五）组织评估毒情形势，协调解决禁毒工作中的重大问题；
（六）组织制定专门场所、关爱机构、戒毒康复等场所的管理制度和保障措施；
（七）上级禁毒委员会和本级人民政府交办的其他禁毒工作。
禁毒委员会设立办公室，配备工作人员，负责日常工作。
乡镇人民政府、街道办事处根据需要可以设立禁毒工作领导协调机构，履行相应职责。
分项义务 · 「禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作，具体履行下列职责：」
-/
def check_0b7bf317dc4a_5 := review .obligation 7
theorem rule_0b7bf317dc4a_5 (xs : List Item) :
    check_0b7bf317dc4a_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0b7bf317dc4a_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0b7bf317dc4a_5 (List.replicate 7 .yes) = .clear := by decide
example : check_0b7bf317dc4a_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_0b7bf317dc4a_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第三十八条　社区戒毒（康复）工作人员履行下列职责：
（一）针对社区戒毒（康复）人员吸食毒品种类、吸毒成瘾程度等情况制定帮教和戒毒计划，实行动态管控；
（二）督促社区戒毒（康复）人员履行社区戒毒（康复）协议，对其进行禁毒法制宣传教育、劝导和心理辅导，给予帮扶；
（三）协助公安机关对社区戒毒（康复）人员是否吸毒进行检测；
（四）社区戒毒（康复）工作领导小组交办的其他工作。
分项义务 · 「社区戒毒（康复）工作人员履行下列职责：」
-/
def check_0b7bf317dc4a_38 := review .obligation 4
theorem rule_0b7bf317dc4a_38 (xs : List Item) :
    check_0b7bf317dc4a_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0b7bf317dc4a_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0b7bf317dc4a_38 (List.replicate 4 .yes) = .clear := by decide
example : check_0b7bf317dc4a_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_0b7bf317dc4a_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文
第十一条　永胜县人民政府组织实施程海的保护、管理工作，履行下列职责：
（一）统筹推进程海流域生态保护与经济社会的协调发展；
（二）组织编制程海流域国土空间保护和科学利用专项规划及其他专项规划；
（三）指导、协调、督促有关部门和乡（镇）人民政府履行程海保护和管理职责；
（四）落实程海保护和管理的重大决策事项；
（五）制定程海具体保护措施，落实目标责任；
（六）组织有关部门建立联合执法协作机制，开展联合执法；
（七）法律、法规和丽江市人民政府规定的其他职责。
分项义务 · 「永胜县人民政府组织实施程海的保护、管理工作，履行下列职责：」
-/
def check_aa0082819e1f_11 := review .obligation 7
theorem rule_aa0082819e1f_11 (xs : List Item) :
    check_aa0082819e1f_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_aa0082819e1f_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_aa0082819e1f_11 (List.replicate 7 .yes) = .clear := by decide
example : check_aa0082819e1f_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_aa0082819e1f_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文
第十二条　程海管理机构具体负责程海保护、管理工作，履行下列职责：
（一）宣传和贯彻执行有关法律、法规、规章和政策；
（二）负责程海保护的日常管理工作和执法监督；
（三）统筹协调有关部门履行程海保护职责；
（四）按照依法批准的范围和权限，在生态保护核心区、生态保护缓冲区相对集中行使渔政、水政、生态环境保护等方面的部分行政处罚权；
（五）永胜县人民政府规定的其他职责。
分项义务 · 「程海管理机构具体负责程海保护、管理工作，履行下列职责：」
-/
def check_aa0082819e1f_12 := review .obligation 5
theorem rule_aa0082819e1f_12 (xs : List Item) :
    check_aa0082819e1f_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aa0082819e1f_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aa0082819e1f_12 (List.replicate 5 .yes) = .clear := by decide
example : check_aa0082819e1f_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_aa0082819e1f_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文
第十三条　有关乡（镇）人民政府履行下列职责：
（一）实施程海保护治理的相关规划、方案和措施；
（二）协助开展程海保护行政执法工作，制止并配合查处有关违法行为；
（三）防治面源污染、控制程海及入湖河道沿岸污染源；
（四）按照规定处理污水、生活垃圾及其他固体废物；
（五）负责入湖河道、沟渠的管护和保洁工作；
（六）负责动员、组织辖区内的公民参与程海保护；
（七）法律、法规和永胜县人民政府规定的其他职责。
有关乡（镇）人民政府指导村民委员会做好程海保护工作，鼓励在村规民约中对程海保护作出规定。
分项义务 · 「有关乡（镇）人民政府履行下列职责：」
-/
def check_aa0082819e1f_13 := review .obligation 7
theorem rule_aa0082819e1f_13 (xs : List Item) :
    check_aa0082819e1f_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_aa0082819e1f_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_aa0082819e1f_13 (List.replicate 7 .yes) = .clear := by decide
example : check_aa0082819e1f_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_aa0082819e1f_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文
第十九条　生态保护核心区禁止下列行为：
（一）新建、改建、扩建建（构）筑物、设施，符合本条例第十八条规定的除外；
（二）围湖造地、建鱼塘、围垦等非法侵占河湖水域，或者违法利用、占用河湖岸线；
（三）在水生生物保护区内从事生产性捕捞，在其他水域禁捕期间从事天然渔业资源的生产性捕捞；
（四）采取电鱼、毒鱼、炸鱼等方式捕捞；
（五）网箱、围栏（网）养殖；
（六）在程海水域养殖、投放外来物种或者其他非本地物种种质资源；
（七）放牧；
（八）在湖岸滩地搭棚、摆摊、设点经营、野炊、露营；
（九）违反规定垂钓；
（十）使用泡沫制品、轮胎、塑料渔船等简易浮动设施载人入湖；
（十一）在程海水体、入湖河道清洗车辆、宠物、畜禽、农产品、生产生活用具和其他可能污染水体的物品；
（十二）生态保护缓冲区禁止的行为。
分项禁止 · 「生态保护核心区禁止下列行为：」
-/
def check_aa0082819e1f_19 := review .prohibition 12
theorem rule_aa0082819e1f_19 (xs : List Item) :
    check_aa0082819e1f_19 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_aa0082819e1f_19 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_aa0082819e1f_19 (List.replicate 12 .no) = .clear := by decide
example : check_aa0082819e1f_19 (List.replicate 12 .unknown) = .pending := by decide
example : check_aa0082819e1f_19 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文
第二十二条　生态保护缓冲区禁止下列行为：
（一）新建或者擅自改建、扩建建（构）筑物，符合本条例第二十一条规定的除外；
（二）新设、改设、扩大入河排污口；
（三）畜禽规模养殖；
（四）运输、存储危险化学品；
（五）绿色发展区禁止的行为。
分项禁止 · 「生态保护缓冲区禁止下列行为：」
-/
def check_aa0082819e1f_22 := review .prohibition 5
theorem rule_aa0082819e1f_22 (xs : List Item) :
    check_aa0082819e1f_22 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_aa0082819e1f_22 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_aa0082819e1f_22 (List.replicate 5 .no) = .clear := by decide
example : check_aa0082819e1f_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_aa0082819e1f_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文
第二条　本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动，适用本条例。
地域和事项 · 「本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动，适用本条例。」
-/
def domain_52075afc5d6d_2 : Domain := ⟨"云南省", "", "突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动", false⟩
def check_52075afc5d6d_2 := route domain_52075afc5d6d_2
theorem rule_52075afc5d6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_52075afc5d6d_2 p c fact other = .included ↔ territory domain_52075afc5d6d_2 p c ∧
    fact domain_52075afc5d6d_2.subject = .yes ∧ (domain_52075afc5d6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_52075afc5d6d_2 p c fact other
example : check_52075afc5d6d_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_52075afc5d6d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_52075afc5d6d_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文
第二条　本省行政区域内的红十字会工作及其相关活动，适用本条例。
地域和事项 · 「本省行政区域内的红十字会工作及其相关活动，适用本条例。」
-/
def domain_73c3d006b287_2 : Domain := ⟨"云南省", "", "的红十字会工作及其相关活动", false⟩
def check_73c3d006b287_2 := route domain_73c3d006b287_2
theorem rule_73c3d006b287_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_73c3d006b287_2 p c fact other = .included ↔ territory domain_73c3d006b287_2 p c ∧
    fact domain_73c3d006b287_2.subject = .yes ∧ (domain_73c3d006b287_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_73c3d006b287_2 p c fact other
example : check_73c3d006b287_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_73c3d006b287_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_73c3d006b287_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文
第十四条　纳西族东巴文化代表性项目的代表性传承人和纳西族东巴文化代表性项目的保护单位应当履行下列义务：
（一）培养传承人；
（二）保存与纳西族东巴文化相关的知识、技艺以及相关的原始资料、实物、建筑物、古村寨、民俗活动场所、传习所、展示场所等；
（三）开展传承、展演和传播纳西族东巴文化活动；
（四）配合有关部门进行纳西族东巴文化调查和研究。
分项义务 · 「纳西族东巴文化代表性项目的代表性传承人和纳西族东巴文化代表性项目的保护单位应当履行下列义务：」
-/
def check_74fbb3b67dc7_14 := review .obligation 4
theorem rule_74fbb3b67dc7_14 (xs : List Item) :
    check_74fbb3b67dc7_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_74fbb3b67dc7_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_74fbb3b67dc7_14 (List.replicate 4 .yes) = .clear := by decide
example : check_74fbb3b67dc7_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_74fbb3b67dc7_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文
第二条　本省行政区域内老年人权益保障及其有关工作，适用本条例。
本条例所称老年人是指60周岁以上的公民。
地域和事项 · 「本省行政区域内老年人权益保障及其有关工作，适用本条例。」
-/
def domain_7f478852bd49_2 : Domain := ⟨"云南省", "", "老年人权益保障及其有关工作", false⟩
def check_7f478852bd49_2 := route domain_7f478852bd49_2
theorem rule_7f478852bd49_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7f478852bd49_2 p c fact other = .included ↔ territory domain_7f478852bd49_2 p c ∧
    fact domain_7f478852bd49_2.subject = .yes ∧ (domain_7f478852bd49_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7f478852bd49_2 p c fact other
example : check_7f478852bd49_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_7f478852bd49_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7f478852bd49_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文
第二条　本省行政区域内艾滋病防治及其监督管理工作，适用本条例。
地域和事项 · 「本省行政区域内艾滋病防治及其监督管理工作，适用本条例。」
-/
def domain_e18947a3f914_2 : Domain := ⟨"云南省", "", "艾滋病防治及其监督管理工作", false⟩
def check_e18947a3f914_2 := route domain_e18947a3f914_2
theorem rule_e18947a3f914_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e18947a3f914_2 p c fact other = .included ↔ territory domain_e18947a3f914_2 p c ∧
    fact domain_e18947a3f914_2.subject = .yes ∧ (domain_e18947a3f914_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e18947a3f914_2 p c fact other
example : check_e18947a3f914_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_e18947a3f914_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e18947a3f914_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文
第二条　本省行政区域内的节约用水及其管理活动，适用本条例。
地域和事项 · 「本省行政区域内的节约用水及其管理活动，适用本条例。」
-/
def domain_61bb90e5f8bb_2 : Domain := ⟨"云南省", "", "的节约用水及其管理活动", false⟩
def check_61bb90e5f8bb_2 := route domain_61bb90e5f8bb_2
theorem rule_61bb90e5f8bb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_61bb90e5f8bb_2 p c fact other = .included ↔ territory domain_61bb90e5f8bb_2 p c ∧
    fact domain_61bb90e5f8bb_2.subject = .yes ∧ (domain_61bb90e5f8bb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_61bb90e5f8bb_2 p c fact other
example : check_61bb90e5f8bb_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_61bb90e5f8bb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_61bb90e5f8bb_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文
第二条　在本省行政区域内从事花卉产业及其相关活动，适用本条例。
地域和事项 · 「在本省行政区域内从事花卉产业及其相关活动，适用本条例。」
-/
def domain_a9c82b6ba4c4_2 : Domain := ⟨"云南省", "", "从事花卉产业及其相关活动", false⟩
def check_a9c82b6ba4c4_2 := route domain_a9c82b6ba4c4_2
theorem rule_a9c82b6ba4c4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a9c82b6ba4c4_2 p c fact other = .included ↔ territory domain_a9c82b6ba4c4_2 p c ∧
    fact domain_a9c82b6ba4c4_2.subject = .yes ∧ (domain_a9c82b6ba4c4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a9c82b6ba4c4_2 p c fact other
example : check_a9c82b6ba4c4_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_a9c82b6ba4c4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a9c82b6ba4c4_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文
第六条　省人民政府花卉产业行业管理的机构（以下简称省花卉产业管理机构），履行下列职责：
（一）宣传贯彻有关花卉产业的法律、法规；
（二）组织编制省花卉产业发展总体规划，并组织实施；
（三）制定提出有关花卉产业发展的政策措施；
（四）协助有关部门制定花卉行业技术标准；
（五）分析全省花卉产业发展态势和市场趋势，发布产业发展信息，受理登录、发布地方特色花卉品种，提供咨询及相关服务；
（六）组织、指导花卉交易市场建设、花卉科研、技术推广、技能培训、标准化种植、培育和开拓花卉市场；
（七）负责省级花卉产业发展专项资金的管理和使用；
（八）指导州（市）、县（市、区）花卉产业发展工作和有关花卉组织的业务工作；
（九）协助处理花卉产业涉外事务，参与国际交流与合作；
（十）省人民政府规定的其他职责。
分项义务 · 「省人民政府花卉产业行业管理的机构（以下简称省花卉产业管理机构），履行下列职责：」
-/
def check_a9c82b6ba4c4_6 := review .obligation 10
theorem rule_a9c82b6ba4c4_6 (xs : List Item) :
    check_a9c82b6ba4c4_6 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_a9c82b6ba4c4_6 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_a9c82b6ba4c4_6 (List.replicate 10 .yes) = .clear := by decide
example : check_a9c82b6ba4c4_6 (List.replicate 10 .unknown) = .pending := by decide
example : check_a9c82b6ba4c4_6 (List.replicate 9 .no) = .wrongCount := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文
第二条　本省行政区域内行业协会的成立、变更、终止、开展活动以及监督管理，适用本条例。
地域和事项 · 「本省行政区域内行业协会的成立、变更、终止、开展活动以及监督管理，适用本条例。」
-/
def domain_a92ef30ec1ab_2 : Domain := ⟨"云南省", "", "行业协会的成立、变更、终止、开展活动以及监督管理", false⟩
def check_a92ef30ec1ab_2 := route domain_a92ef30ec1ab_2
theorem rule_a92ef30ec1ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a92ef30ec1ab_2 p c fact other = .included ↔ territory domain_a92ef30ec1ab_2 p c ∧
    fact domain_a92ef30ec1ab_2.subject = .yes ∧ (domain_a92ef30ec1ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a92ef30ec1ab_2 p c fact other
example : check_a92ef30ec1ab_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_a92ef30ec1ab_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a92ef30ec1ab_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省补选省、自治州、设区的市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761ecdb187afa
原文
第三条　省、自治州、设区的市人民代表大会代表（以下简称代表）有下列情形之一，其代表资格终止：
（一）迁出或者调离本行政区域的；
（二）辞职或者责令辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
代表去世的，其代表资格自然终止。
列举情形之一 · 「省、自治州、设区的市人民代表大会代表（以下简称代表）有下列情形之一，其代表资格终止：」
-/
def check_e154f41831cd_3 := review .alternative 7
theorem rule_e154f41831cd_3 (xs : List Item) :
    check_e154f41831cd_3 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_e154f41831cd_3 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_e154f41831cd_3 (List.replicate 7 .no) = .clear := by decide
example : check_e154f41831cd_3 (List.replicate 7 .unknown) = .pending := by decide
example : check_e154f41831cd_3 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文
第八条　任何单位和个人不得有下列行为：
（一）移动、损毁、涂改、刻划界碑（桩）；
（二）破坏有国界辅助标志物、方位物或者界河护岸作用的树木、植被和相关设施；
（三）改变或者可能改变国界线走向、影响或者有可能影响界河稳定的；
（四）在界河进行炸鱼、毒鱼、淘金、采沙、超标排污，或者在界河中的沙洲、岛屿上砍伐树木、挖沙取石；
（五）私自开通或者扩建边境通道、便道，在界河上私开渡口、私设码头；
（六）在与邻国签订的协议、协定禁止范围内设置危险化学品存储设施及危险废物处置场所；
（七）在中越国界线我方一侧30米、中老国界线我方一侧100米、中缅国界线我方一侧10米范围内新建永久性建筑或者设施，与邻国商定同意的除外；
（八）在中越国界线我方一侧1000米、中老和中缅国界线我方一侧500米范围内烧荒；
（九）其他改变边界现状的行为。
分项禁止 · 「任何单位和个人不得有下列行为：」
-/
def check_7c834a18e29e_8 := review .prohibition 9
theorem rule_7c834a18e29e_8 (xs : List Item) :
    check_7c834a18e29e_8 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_7c834a18e29e_8 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_7c834a18e29e_8 (List.replicate 9 .no) = .clear := by decide
example : check_7c834a18e29e_8 (List.replicate 9 .unknown) = .pending := by decide
example : check_7c834a18e29e_8 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文
第二条　本省行政区域内违法建筑的处置，适用本规定。
本规定所称的违法建筑是指违反城乡规划管理法律、法规的建筑物、构筑物，包括城镇违法建筑和乡村违法建筑；城镇违法建筑是指在城市、镇规划区内未取得建设工程规划许可证、临时建设工程规划许可证或者未按照许可内容进行建设的建筑，以及超过批准期限未拆除的城镇临时建筑；乡村违法建筑是指在乡、村庄（含镇辖村）规划区内未取得乡村建设规划许可或者未按照许可内容进行建设的建筑。
违反土地管理、林业、水利、交通运输、环境保护、安全生产等法律、法规的建筑，由有关部门依照相关法律、法规的规定处置。
地域和事项 · 「本省行政区域内违法建筑的处置，适用本规定。」
-/
def domain_4ed51133e6c5_2 : Domain := ⟨"云南省", "", "违法建筑的处置", false⟩
def check_4ed51133e6c5_2 := route domain_4ed51133e6c5_2
theorem rule_4ed51133e6c5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ed51133e6c5_2 p c fact other = .included ↔ territory domain_4ed51133e6c5_2 p c ∧
    fact domain_4ed51133e6c5_2.subject = .yes ∧ (domain_4ed51133e6c5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ed51133e6c5_2 p c fact other
example : check_4ed51133e6c5_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_4ed51133e6c5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ed51133e6c5_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第十四条　上道路行驶的机动车，应当遵守下列规定：
（一）载货汽车和半挂牵引车的车门上应当按规定喷涂单位或者乡（镇）政府、街道办事处的名称以及核定载质量等内容，载货汽车及挂车车厢后部，应当按照规定喷涂放大的本车号牌，字样应当规范、清晰、完整；
（二）随车配备灭火器具、故障车警告标志等；
（三）不得加装、使用妨碍交通安全的灯具、高音喇叭、大功率音响等装置，或者拆除消音装置，或者违反规定在车辆上加装搭载人员的设备；
（四）不得在车身玻璃部位喷涂、粘贴广告和标识（法定标识除外），不得在车身设置和播放动态、活动广告或者使用强反光材料，不得喷涂、粘贴影响交通技术监控信息接收的材料。
分项义务 · 「上道路行驶的机动车，应当遵守下列规定：」
-/
def check_3448b42a8954_14 := review .obligation 4
theorem rule_3448b42a8954_14 (xs : List Item) :
    check_3448b42a8954_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3448b42a8954_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3448b42a8954_14 (List.replicate 4 .yes) = .clear := by decide
example : check_3448b42a8954_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_3448b42a8954_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第二十一条　从事客运的企业，应当遵守下列规定：
（一）设立交通安全机构，落实安全生产行业标准，建立、健全客运交通安全规章制度，对本企业车辆及进入客运站、场的营运客运车辆实施安全管理；
（二）落实从业人员岗位的客运交通安全责任；
（三）落实客运车辆的日常检验、维护和检测；
（四）建立和完善客运车辆驾驶人的交通违法、事故和不良嗜好档案记录，落实客运车辆驾驶人交通安全宣传教育；
（五）排查和整改本企业存在的客运交通安全隐患；
（六）落实客运交通安全经费投入。
分项义务 · 「从事客运的企业，应当遵守下列规定：」
-/
def check_3448b42a8954_21 := review .obligation 6
theorem rule_3448b42a8954_21 (xs : List Item) :
    check_3448b42a8954_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3448b42a8954_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3448b42a8954_21 (List.replicate 6 .yes) = .clear := by decide
example : check_3448b42a8954_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_3448b42a8954_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第三十二条　道路养护施工单位、环卫部门、交通设施主管部门在道路上作业，除遵守本条例第三十一条的规定外，还应当遵守下列规定：
（一）作业时间应当避开道路交通流量高峰期；
（二）作业车辆、机械应当有明显的标志图案并持续开启示警灯和危险报警闪光灯，按照顺行方向行驶。
分项义务 · 「道路养护施工单位、环卫部门、交通设施主管部门在道路上作业，除遵守本条例第三十一条的规定外，还应当遵守下列规定：」
-/
def check_3448b42a8954_32 := review .obligation 2
theorem rule_3448b42a8954_32 (xs : List Item) :
    check_3448b42a8954_32 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_3448b42a8954_32 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_3448b42a8954_32 (List.replicate 2 .yes) = .clear := by decide
example : check_3448b42a8954_32 (List.replicate 2 .unknown) = .pending := by decide
example : check_3448b42a8954_32 (List.replicate 1 .no) = .wrongCount := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第三十八条　机动车在道路上行驶应当遵守下列规定：
（一）不得在划有中心单实线、中心双实线的路段上横穿、掉头、压线行驶、越线行驶或者左转弯；
（二）通过交叉路口时，应当减速慢行；
（三）遇放行信号时，应当让前一放行信号中尚未通行完毕的车辆先行；
（四）在进入没有交通信号控制的路口前，应当减速或者停车瞭望，让右方道路的直行车先行，同为直行车辆的，应当让右方道路的车辆先行；
（五）驶出环形路口的机动车辆应当提前开启右转向灯驶入相应车道，内侧车辆变更车道驶出环形路口的，外侧车辆和准备进入环形路口的机动车辆应当让行；
（六）进出与学校及单位、村、镇连接的路口时，应当减速、观察瞭望，避让其他车辆和行人；
（七）在道路同方向划有2条以上机动车道的，左侧为快速车道，右侧为慢速车道，在快速车道行驶的机动车应当按照快速车道规定的速度行驶，未达到快速车道规定的行驶速度的，应当在慢速车道行驶；
（八）清障车、牵引车在道路上拖移、牵引机动车，应当在最右侧车道上行驶。
分项义务 · 「机动车在道路上行驶应当遵守下列规定：」
-/
def check_3448b42a8954_38 := review .obligation 8
theorem rule_3448b42a8954_38 (xs : List Item) :
    check_3448b42a8954_38 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3448b42a8954_38 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3448b42a8954_38 (List.replicate 8 .yes) = .clear := by decide
example : check_3448b42a8954_38 (List.replicate 8 .unknown) = .pending := by decide
example : check_3448b42a8954_38 (List.replicate 7 .no) = .wrongCount := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第三十九条　机动车借道或者变道行驶应当遵守下列规定：
（一）让行人和原车道内行驶的车辆先行；
（二）不得妨碍原车道内行驶的机动车正常行驶；
（三）按照规定应当在专用车道内通行的车辆遇前方有道路障碍时，可以借用相邻车道通行，通过障碍后，应当立即驶回专用车道；
（四）慢速车道的车辆在不妨碍快速车道的车辆正常行驶时，允许借道超车，但超车后应当立即返回原车道；
（五）不得一次连续变更两条以上车道；
（六）设有导向车道的，应当提前进入导向车道，不得在导向车道内变更车道；
（七）行经多相位信号控制路口或者渠化路口时，应当提前驶入相应车道，不得违反标志标线规定变更车道；
（八）左右两侧车道的车辆向同一车道变更时，右侧车道的车辆让左侧车道的车辆先行。
分项义务 · 「机动车借道或者变道行驶应当遵守下列规定：」
-/
def check_3448b42a8954_39 := review .obligation 8
theorem rule_3448b42a8954_39 (xs : List Item) :
    check_3448b42a8954_39 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3448b42a8954_39 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3448b42a8954_39 (List.replicate 8 .yes) = .clear := by decide
example : check_3448b42a8954_39 (List.replicate 8 .unknown) = .pending := by decide
example : check_3448b42a8954_39 (List.replicate 7 .no) = .wrongCount := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第四十条　机动车在道路上停放、临时停车应当遵守下列规定：
（一）在划有停车泊位的路段，应当在停车泊位内停放；
（二）按顺行方向，车身紧靠道路右侧边缘线；
（三）设有站点的，不得在站点外临时停车上下乘客，不准在站点修理车辆或者停车候客，未设站点的，靠道路右侧顺行方向临时停车上下乘客；
（四）机动车在道路上临时停车，应当开启危险报警闪光灯；
（五）在隧道内行驶或者夜间临时停车的，还应当开启前照灯、示廓灯和后位灯。
分项义务 · 「机动车在道路上停放、临时停车应当遵守下列规定：」
-/
def check_3448b42a8954_40 := review .obligation 5
theorem rule_3448b42a8954_40 (xs : List Item) :
    check_3448b42a8954_40 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3448b42a8954_40 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3448b42a8954_40 (List.replicate 5 .yes) = .clear := by decide
example : check_3448b42a8954_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_3448b42a8954_40 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第四十一条　机动车驾驶人在道路上驾驶机动车，应当遵守下列规定：
（一）使用安全带，并保持齐备、完好；
（二）提醒乘坐人员使用安全带或者戴安全头盔；
（三）不得有拨打、接听手持电话或者查看、发送手机信息，观看影像资料、吸烟、赤足和穿拖鞋等妨碍安全驾驶的行为；
（四）实习期内的驾驶人驾驶机动车，在道路最右侧车道行驶。
分项义务 · 「机动车驾驶人在道路上驾驶机动车，应当遵守下列规定：」
-/
def check_3448b42a8954_41 := review .obligation 4
theorem rule_3448b42a8954_41 (xs : List Item) :
    check_3448b42a8954_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3448b42a8954_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3448b42a8954_41 (List.replicate 4 .yes) = .clear := by decide
example : check_3448b42a8954_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_3448b42a8954_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第四十六条　驾驶非机动车应当遵守下列规定：
（一）与前方和相邻的车辆保持安全距离，在与行人混行的道路上避让行人；
（二）遇交通阻塞时不得在其他排队等候或者缓慢行驶的车辆之间穿行；
（三）横过机动车道的路段应当下车推行；
（四）不得拴系、牵引动物；
（五）不得在车行道上逗留；
（六）除确需借道通行外，禁止驶入机动车道内行驶；
（七）禁止逆向行驶；
（八）禁止双手离车把；
（九）禁止在人行道、过街通道（天桥）、人行横道上骑行；
（十）自行车不得附载身高超过1.2米的人员，自行车载人应当设有安全防护座椅。
分项义务 · 「驾驶非机动车应当遵守下列规定：」
-/
def check_3448b42a8954_46 := review .obligation 10
theorem rule_3448b42a8954_46 (xs : List Item) :
    check_3448b42a8954_46 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_3448b42a8954_46 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_3448b42a8954_46 (List.replicate 10 .yes) = .clear := by decide
example : check_3448b42a8954_46 (List.replicate 10 .unknown) = .pending := by decide
example : check_3448b42a8954_46 (List.replicate 9 .no) = .wrongCount := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第四十八条　乘车人应当遵守下列规定：
（一）不得在机动车等候放行信号或者车辆未停稳时上下机动车；
（二）禁止从车窗上下机动车；
（三）机动车发生故障或者发生道路交通事故不能行驶时，除参与紧急救险外，应当迅速离开车辆和车行道，撤离至安全地带；
（四）按规定使用安全带；
（五）乘坐摩托车时，应当正向骑坐并且戴安全头盔。
分项义务 · 「乘车人应当遵守下列规定：」
-/
def check_3448b42a8954_48 := review .obligation 5
theorem rule_3448b42a8954_48 (xs : List Item) :
    check_3448b42a8954_48 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3448b42a8954_48 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3448b42a8954_48 (List.replicate 5 .yes) = .clear := by decide
example : check_3448b42a8954_48 (List.replicate 5 .unknown) = .pending := by decide
example : check_3448b42a8954_48 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第五十条　机动车在高速公路上行驶，应当遵守下列规定：
（一）按照车道规定的行驶车速行驶，除超车外，禁止低速车辆占用快速车道行驶；
（二）除遇障碍或者发生交通事故外，不得停车上下乘客或者装卸货物；
（三）遇前方道路受阻、车辆停车排队等候或者车辆缓慢行驶时，应当开启危险报警闪光灯，不得在应急车道上行驶或者停车；
（四）因交通事故，施援、清障车辆及人员需要上高速公路实施救援、清障作业的，应当服从公安机关交通管理部门或者现场交通警察的指挥。
重型、中型载货汽车除超车外，应当靠道路最右侧行车道或者慢车道行驶。
分项义务 · 「机动车在高速公路上行驶，应当遵守下列规定：」
-/
def check_3448b42a8954_50 := review .obligation 4
theorem rule_3448b42a8954_50 (xs : List Item) :
    check_3448b42a8954_50 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3448b42a8954_50 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3448b42a8954_50 (List.replicate 4 .yes) = .clear := by decide
example : check_3448b42a8954_50 (List.replicate 4 .unknown) = .pending := by decide
example : check_3448b42a8954_50 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文
第二条　本省行政区域内邮政设施规划与建设、邮政服务与保障、邮政市场监督管理及其相关活动，适用本条例。
地域和事项 · 「本省行政区域内邮政设施规划与建设、邮政服务与保障、邮政市场监督管理及其相关活动，适用本条例。」
-/
def domain_5332dcce0624_2 : Domain := ⟨"云南省", "", "邮政设施规划与建设、邮政服务与保障、邮政市场监督管理及其相关活动", false⟩
def check_5332dcce0624_2 := route domain_5332dcce0624_2
theorem rule_5332dcce0624_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5332dcce0624_2 p c fact other = .included ↔ territory domain_5332dcce0624_2 p c ∧
    fact domain_5332dcce0624_2.subject = .yes ∧ (domain_5332dcce0624_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5332dcce0624_2 p c fact other
example : check_5332dcce0624_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_5332dcce0624_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5332dcce0624_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文
第十三条　在铁路线路安全保护区内，禁止实施下列危害铁路安全的行为：
（一）烧荒、放养牲畜、种植影响铁路线路安全和行车瞭望的树木等植物；
（二）排污，倾倒垃圾、渣土以及其他危害铁路安全的物质；
（三）焚烧草木、垃圾、祭品等容易产生烟雾、粉尘、火焰的物质；
（四）燃放烟花爆竹；
（五）法律、行政法规规定的其他危害铁路安全的行为。
分项禁止 · 「在铁路线路安全保护区内，禁止实施下列危害铁路安全的行为：」
-/
def check_89d26a5e34bd_13 := review .prohibition 5
theorem rule_89d26a5e34bd_13 (xs : List Item) :
    check_89d26a5e34bd_13 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_89d26a5e34bd_13 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_89d26a5e34bd_13 (List.replicate 5 .no) = .clear := by decide
example : check_89d26a5e34bd_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_89d26a5e34bd_13 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文
第十九条　禁止实施下列危害铁路桥梁、涵洞安全的行为：
（一）在铁路桥梁下修建、搭建影响铁路安全的建（构）筑物；
（二）堆放影响铁路桥梁、涵洞安全和排水的物品；
（三）在铁路桥梁、涵洞外侧起向外各200米范围内打井取水；
（四）破坏下穿铁路桥梁、涵洞的道路限高、限宽设施；
（五）法律、行政法规规定的其他危害铁路桥梁、涵洞安全的行为。
分项禁止 · 「禁止实施下列危害铁路桥梁、涵洞安全的行为：」
-/
def check_89d26a5e34bd_19 := review .prohibition 5
theorem rule_89d26a5e34bd_19 (xs : List Item) :
    check_89d26a5e34bd_19 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_89d26a5e34bd_19 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_89d26a5e34bd_19 (List.replicate 5 .no) = .clear := by decide
example : check_89d26a5e34bd_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_89d26a5e34bd_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文
第三十四条　禁止实施下列危害铁路运营安全和站车秩序的行为：
（一）干扰、阻挠进站安全检查或者列车车门开启、关闭，强行通过或者阻塞检票通道；
（二）不服从指引，在车站、列车内滞留；
（三）擅自跨越站台，进入铁路线路以及其他禁止通行区域；
（四）擅自进入列车司机室、机械室、设备管理和行车调度等工作区域和场所；
（五）擅自使用或者触发车站、列车的消防、应急等安全设备；
（六）擅自搭接、使用铁路供电、供水设备；
（七）法律、行政法规规定的其他危害铁路运营安全和站车秩序的行为。
分项禁止 · 「禁止实施下列危害铁路运营安全和站车秩序的行为：」
-/
def check_89d26a5e34bd_34 := review .prohibition 7
theorem rule_89d26a5e34bd_34 (xs : List Item) :
    check_89d26a5e34bd_34 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_89d26a5e34bd_34 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_89d26a5e34bd_34 (List.replicate 7 .no) = .clear := by decide
example : check_89d26a5e34bd_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_89d26a5e34bd_34 (List.replicate 6 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
