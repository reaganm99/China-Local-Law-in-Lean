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

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文
第二条　本市行政区域内供电设施规划、建设、保护及相关监督管理活动，适用本条例。
本条例所称供电设施，是指已建或者在建的用于供电用途的变电设施、电力线路设施、电力通信设施及有关辅助设施。其中，产权分界点电源侧为供电设施，负荷侧为受电设施。
地域和事项 · 「本市行政区域内供电设施规划、建设、保护及相关监督管理活动，适用本条例。」
-/
def domain_0ce5bdf6fc37_2 : Domain := ⟨"广东省", "肇庆市", "供电设施规划、建设、保护及相关监督管理活动", false⟩
def check_0ce5bdf6fc37_2 := route domain_0ce5bdf6fc37_2
theorem rule_0ce5bdf6fc37_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ce5bdf6fc37_2 p c fact other = .included ↔ territory domain_0ce5bdf6fc37_2 p c ∧
    fact domain_0ce5bdf6fc37_2.subject = .yes ∧ (domain_0ce5bdf6fc37_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ce5bdf6fc37_2 p c fact other
example : check_0ce5bdf6fc37_2 "广东省" "肇庆市" (fun _ => .yes) .no = .included := by decide
example : check_0ce5bdf6fc37_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ce5bdf6fc37_2 "广东省" "肇庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文
第二条　本市行政区域内农村人居环境治理及其有关管理活动，适用本条例。
本条例所称农村人居环境治理，是指以村庄规划、农房建设管控、生活垃圾管理、生活污水治理、厕所改造、村庄美化绿化等为主要内容，对农村人居环境进行规划、建设、管理和监督等活动。
地域和事项 · 「本市行政区域内农村人居环境治理及其有关管理活动，适用本条例。」
-/
def domain_2049b3595901_2 : Domain := ⟨"广东省", "肇庆市", "农村人居环境治理及其有关管理活动", false⟩
def check_2049b3595901_2 := route domain_2049b3595901_2
theorem rule_2049b3595901_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2049b3595901_2 p c fact other = .included ↔ territory domain_2049b3595901_2 p c ∧
    fact domain_2049b3595901_2.subject = .yes ∧ (domain_2049b3595901_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2049b3595901_2 p c fact other
example : check_2049b3595901_2 "广东省" "肇庆市" (fun _ => .yes) .no = .included := by decide
example : check_2049b3595901_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2049b3595901_2 "广东省" "肇庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文
第十一条　有下列情形之一的，乡镇人民政府可以依法向原审批机关提出修改村庄规划的申请：
（一）因省和市、县（市、区）国土空间总体规划发生变化，需要修改的；
（二）村庄规划经依法评估，确需修改的；
（三）因村民、村民小组、村民委员会提出村庄规划修改建议，乡镇人民政府认为确有必要修改的；
（四）法律、法规规定的其他情形。
修改村庄规划申请获得批准后，依照规划编制和审批的程序执行。
列举情形之一 · 「有下列情形之一的，乡镇人民政府可以依法向原审批机关提出修改村庄规划的申请：」
-/
def check_2049b3595901_11 := review .alternative 4
theorem rule_2049b3595901_11 (xs : List Item) :
    check_2049b3595901_11 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_2049b3595901_11 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_2049b3595901_11 (List.replicate 4 .no) = .clear := by decide
example : check_2049b3595901_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_2049b3595901_11 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文
第三十四条　运行维护单位在农村生活污水处理设施运行维护管理中应当履行下列事项：
（一）全面巡查检查污水收集管网、格栅、窨井、化粪池、调节池、处理工艺主体和出水井等构筑物，发现存在损坏情形，及时修复；检查各类井盖的完整性、安全性；
（二）对污水收集管网、格栅、窨井、化粪池、调节池、出水井进行清渣清淤维护；
（三）检查水泵、风机等机电设备及电力电缆运行情况，发现故障及时维修更换；
（四）建立运行工作台账，对进出水水量、水质进行观察记录，并定期对出水水质进行监测，发现异常及时进行排查检修；
（五）对因地质灾害等情况而出现可能影响处理设施正常运行的问题，及时处理，并向乡镇人民政府（街道办事处）或者县（市、区）污水处理设施主管部门报告。
分项义务 · 「运行维护单位在农村生活污水处理设施运行维护管理中应当履行下列事项：」
-/
def check_2049b3595901_34 := review .obligation 5
theorem rule_2049b3595901_34 (xs : List Item) :
    check_2049b3595901_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2049b3595901_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2049b3595901_34 (List.replicate 5 .yes) = .clear := by decide
example : check_2049b3595901_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_2049b3595901_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文
第三十六条　单位和个人应当遵守生活污水处理的相关规定，不得从事下列行为：
（一）向河道、湖泊、水库、沟渠等水体直接排放污水、粪便；
（二）向公共场所、村庄道路倾倒生活污水；
（三）破坏污水管网或者生活污水处理设施；
（四）擅自闲置、关闭污水处理设施，或者不按相关技术规范处理生活污水；
（五）其他影响生活污水处理的行为。
分项禁止 · 「单位和个人应当遵守生活污水处理的相关规定，不得从事下列行为：」
-/
def check_2049b3595901_36 := review .prohibition 5
theorem rule_2049b3595901_36 (xs : List Item) :
    check_2049b3595901_36 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_2049b3595901_36 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_2049b3595901_36 (List.replicate 5 .no) = .clear := by decide
example : check_2049b3595901_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_2049b3595901_36 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文
第二条　本条例适用于本市行政区域内的城市建成区以及由市、县（市、区）人民政府确定并公布实行城市化管理的其他区域。
地域和事项 · 「本条例适用于本市行政区域内的城市建成区以及由市、县（市、区）人民政府确定并公布实行城市化管理的其他区域。」
-/
def domain_6d9a4a2ff15a_2 : Domain := ⟨"广东省", "肇庆市", "的城市建成区以及由市、县（市、区）人民政府确定并公布实行城市化管理的其他区域", false⟩
def check_6d9a4a2ff15a_2 := route domain_6d9a4a2ff15a_2
theorem rule_6d9a4a2ff15a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d9a4a2ff15a_2 p c fact other = .included ↔ territory domain_6d9a4a2ff15a_2 p c ∧
    fact domain_6d9a4a2ff15a_2.subject = .yes ∧ (domain_6d9a4a2ff15a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d9a4a2ff15a_2 p c fact other
example : check_6d9a4a2ff15a_2 "广东省" "肇庆市" (fun _ => .yes) .no = .included := by decide
example : check_6d9a4a2ff15a_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d9a4a2ff15a_2 "广东省" "肇庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文
第十四条　市容和环境卫生责任区的责任人应当履行下列责任：
（一）保持市容整洁，无乱摆卖、乱搭建、乱张贴、乱堆放、乱停放、乱拉挂等行为；
（二）保持环境卫生整洁，按时清扫保洁，按照分类投放垃圾并及时清运；无鼠蚊蝇蟑等病媒生物孳生地，无违法饲养畜禽；
（三）保持绿化和环卫设施完好、整洁，无侵占、破坏绿化及设施行为。
对在责任区内违反市容和环境卫生管理规定的行为，责任人应当劝阻、制止；不能有效制止的，及时报告有关部门依法处理。
分项义务 · 「市容和环境卫生责任区的责任人应当履行下列责任：」
-/
def check_6d9a4a2ff15a_14 := review .obligation 3
theorem rule_6d9a4a2ff15a_14 (xs : List Item) :
    check_6d9a4a2ff15a_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6d9a4a2ff15a_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6d9a4a2ff15a_14 (List.replicate 3 .yes) = .clear := by decide
example : check_6d9a4a2ff15a_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_6d9a4a2ff15a_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文
第十三条　城市生活垃圾分类管理责任人应当按照法律法规和相关行政管理部门的指导要求履行下列职责：
（一）建立生活垃圾分类日常管理制度，记录生活垃圾的种类和去向，并接受相关行政管理部门的监督检查；
（二）公布垃圾分类投放指引、预约清运方式，开展生活垃圾分类知识宣传，指导并督促检查单位和个人开展生活垃圾分类；
（三）按照标准、规范设置生活垃圾分类收集容器，并保持收集容器整洁卫生和正常使用；
（四）制定分类投放方案，明确责任区域内生活垃圾投放的时间、地点，并组织责任区域内分类收集工作；
（五）劝阻不按照分类规定投放生活垃圾，或者混合收集、运输已分类的生活垃圾的行为，对不听劝阻的，立即报告所在地县（市、区）人民政府环境卫生主管部门；
（六）将生活垃圾交由符合规定的单位收集、运输、处理。
管理责任人可以采取购买服务等方式做好前款规定相关工作，但不免除其管理责任。
管理责任人按照规定履行职责的，有关单位和个人应当予以配合。
分项义务 · 「城市生活垃圾分类管理责任人应当按照法律法规和相关行政管理部门的指导要求履行下列职责：」
-/
def check_6b16d6615c3e_13 := review .obligation 6
theorem rule_6b16d6615c3e_13 (xs : List Item) :
    check_6b16d6615c3e_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6b16d6615c3e_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6b16d6615c3e_13 (List.replicate 6 .yes) = .clear := by decide
example : check_6b16d6615c3e_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_6b16d6615c3e_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文
第十六条　从事城市生活垃圾收集、运输和处理的单位应当符合下列要求：
（一）按照规定具备相应的资质、技术、设施、设备、资金等条件；
（二）实行台账制度，完整记录生活垃圾类别、数量、去向等信息，其中，从事餐厨垃圾的收集、运输和处理的，实行联单管理制度并按照规定报送所在地的县（市、区）人民政府环境卫生主管部门；
（三）发现生活垃圾不符合分类要求的，应当要求前一分类环节责任人按照规定进行分类，并及时报告所在地的县（市、区）人民政府环境卫生主管部门。
分项义务 · 「从事城市生活垃圾收集、运输和处理的单位应当符合下列要求：」
-/
def check_6b16d6615c3e_16 := review .obligation 3
theorem rule_6b16d6615c3e_16 (xs : List Item) :
    check_6b16d6615c3e_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6b16d6615c3e_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6b16d6615c3e_16 (List.replicate 3 .yes) = .clear := by decide
example : check_6b16d6615c3e_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_6b16d6615c3e_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文
第十八条　城市生活垃圾分类运输时间应当避让道路交通高峰时段，减少对市民生活的影响。
从事城市生活垃圾运输的单位应当遵守下列规定：
（一）相应配备符合规定的专门生产作业人员，保障运输车辆安全生产作业；
（二）生活垃圾运输车辆应当具有整体密闭性，并按照规定在车身标示所载生活垃圾的类别；在运输过程中全程密闭，不得沿途丢弃、扬撒、遗漏生活垃圾；
（三）按照规定安装生产作业在线监控，并接入市、县（市、区）人民政府环境卫生主管部门监控系统，确保在线监控设备正常运行；
（四）禁止将已分类的生活垃圾混合运输，禁止将危险废物、医疗废物、工业固体废物、建筑垃圾、农业固体废物等混入生活垃圾运输。
分项义务 · 「从事城市生活垃圾运输的单位应当遵守下列规定：」
-/
def check_6b16d6615c3e_18 := review .obligation 4
theorem rule_6b16d6615c3e_18 (xs : List Item) :
    check_6b16d6615c3e_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6b16d6615c3e_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6b16d6615c3e_18 (List.replicate 4 .yes) = .clear := by decide
example : check_6b16d6615c3e_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_6b16d6615c3e_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文
第十九条　生活垃圾处理单位按照规定分类处理垃圾，应当遵守下列规定：
（一）可回收物交由资源化利用企业进行回收利用；
（二）厨余垃圾采用生化处理技术、产沼、堆肥以及其他资源化利用或者无害化方式处理，禁止畜禽养殖场、养殖小区利用未经无害化处理的厨余垃圾饲喂畜禽；
（三）有害垃圾按照国家危险废物管理等有关规定进行无害化处理；
（四）其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理。
体积较大的废弃物品应当先拆分，再按照前款要求处理。
分项义务 · 「生活垃圾处理单位按照规定分类处理垃圾，应当遵守下列规定：」
-/
def check_6b16d6615c3e_19 := review .obligation 4
theorem rule_6b16d6615c3e_19 (xs : List Item) :
    check_6b16d6615c3e_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6b16d6615c3e_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6b16d6615c3e_19 (List.replicate 4 .yes) = .clear := by decide
example : check_6b16d6615c3e_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_6b16d6615c3e_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文
第二条　本条例适用于本市行政区域内扬尘污染的预防、治理、监督和管理。
本条例所称扬尘污染，是指各类施工工地，铺装与未铺装路面，广场及停车场，各类露天堆场、货场、采矿采石场，城区裸土地面，清扫保洁，绿化作业，物料混合、装卸、传送与运输等场所和活动所产生的空气颗粒物对大气造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染的预防、治理、监督和管理。」
-/
def domain_7915c59f7f4d_2 : Domain := ⟨"广东省", "肇庆市", "扬尘污染的预防、治理、监督和管理", false⟩
def check_7915c59f7f4d_2 := route domain_7915c59f7f4d_2
theorem rule_7915c59f7f4d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7915c59f7f4d_2 p c fact other = .included ↔ territory domain_7915c59f7f4d_2 p c ∧
    fact domain_7915c59f7f4d_2.subject = .yes ∧ (domain_7915c59f7f4d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7915c59f7f4d_2 p c fact other
example : check_7915c59f7f4d_2 "广东省" "肇庆市" (fun _ => .yes) .no = .included := by decide
example : check_7915c59f7f4d_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7915c59f7f4d_2 "广东省" "肇庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文
第十九条　建设单位应当履行下列职责：
（一）将扬尘污染防治费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任；
（二）依法进行生态环境影响评价的，在建设项目生态环境影响评价文件中，应当包括扬尘污染的评价内容和防治措施；
（三）在招标文件中要求投标人制定施工现场扬尘污染防治措施；
（四）监督施工单位落实扬尘污染防治措施，监督监理单位落实扬尘污染防治监管责任。
分项义务 · 「建设单位应当履行下列职责：」
-/
def check_7915c59f7f4d_19 := review .obligation 4
theorem rule_7915c59f7f4d_19 (xs : List Item) :
    check_7915c59f7f4d_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7915c59f7f4d_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7915c59f7f4d_19 (List.replicate 4 .yes) = .clear := by decide
example : check_7915c59f7f4d_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_7915c59f7f4d_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文
第二条　本市行政区域内的文明行为规范、促进和保障工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为规范、促进和保障工作，适用本条例。」
-/
def domain_72aa8655c830_2 : Domain := ⟨"广东省", "肇庆市", "的文明行为规范、促进和保障工作", false⟩
def check_72aa8655c830_2 := route domain_72aa8655c830_2
theorem rule_72aa8655c830_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_72aa8655c830_2 p c fact other = .included ↔ territory domain_72aa8655c830_2 p c ∧
    fact domain_72aa8655c830_2.subject = .yes ∧ (domain_72aa8655c830_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_72aa8655c830_2 p c fact other
example : check_72aa8655c830_2 "广东省" "肇庆市" (fun _ => .yes) .no = .included := by decide
example : check_72aa8655c830_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_72aa8655c830_2 "广东省" "肇庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文
第五条　市人民政府设置的星湖风景名胜区管理机构负责七星岩景区的保护、利用和统一管理工作，履行下列职责：
（一）宣传贯彻有关法律、法规和政策；
（二）协助编制和参与实施星湖风景名胜区规划；
（三）保护景区内文物、历史建筑、风景名胜资源及其生态环境；
（四）组织合理开发利用风景名胜资源；
（五）建设、维护和管理景区基础及配套设施，改善游览服务条件；
（六）制定景区的游览、观光等公共守则，负责景区内游览秩序、环境卫生、商业和服务业的日常管理；
（七）负责景区内的安全工作，定期检查景区内的安全设施，保障游人的人身安全；
（八）负责协调、处理景区与有关单位、居民的关系；
（九）负责景区档案资料的收集、保存、查询和利用；
（十）市人民政府依法赋予的其他职责。
分项义务 · 「市人民政府设置的星湖风景名胜区管理机构负责七星岩景区的保护、利用和统一管理工作，履行下列职责：」
-/
def check_ee056cda4e03_5 := review .obligation 10
theorem rule_ee056cda4e03_5 (xs : List Item) :
    check_ee056cda4e03_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_ee056cda4e03_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_ee056cda4e03_5 (List.replicate 10 .yes) = .clear := by decide
example : check_ee056cda4e03_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_ee056cda4e03_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文
第二条　本条例适用于本市行政区域内暴雨灾害防御活动。
本条例所称暴雨灾害，是指暴雨及其引发的洪水、山洪、地质灾害、城市内涝、农田渍涝等灾害。
地域和事项 · 「本条例适用于本市行政区域内暴雨灾害防御活动。」
-/
def domain_05738ec084b0_2 : Domain := ⟨"广东省", "肇庆市", "暴雨灾害防御活动", false⟩
def check_05738ec084b0_2 := route domain_05738ec084b0_2
theorem rule_05738ec084b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_05738ec084b0_2 p c fact other = .included ↔ territory domain_05738ec084b0_2 p c ∧
    fact domain_05738ec084b0_2.subject = .yes ∧ (domain_05738ec084b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_05738ec084b0_2 p c fact other
example : check_05738ec084b0_2 "广东省" "肇庆市" (fun _ => .yes) .no = .included := by decide
example : check_05738ec084b0_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_05738ec084b0_2 "广东省" "肇庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第二十一条　管道燃气经营企业应当遵守下列规定：
（一）在燃气经营许可证规定的范围内经营；
（二）按照国家有关规范和标准定期巡查、检测、维修、维护燃气设施，保障燃气设施安全运行；
（三）保障燃气计量装置经检定合格并处于有效期内；
（四）接受相关部门对经营成本、产品和服务质量的监督管理；
（五）法律、法规的其他规定。
分项义务 · 「管道燃气经营企业应当遵守下列规定：」
-/
def check_bffdb70d1a41_21 := review .obligation 5
theorem rule_bffdb70d1a41_21 (xs : List Item) :
    check_bffdb70d1a41_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bffdb70d1a41_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bffdb70d1a41_21 (List.replicate 5 .yes) = .clear := by decide
example : check_bffdb70d1a41_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_bffdb70d1a41_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第三十条　车用燃气经营企业应当遵守下列规定：
（一）按照规定存放槽车或者储气瓶组等储气设施，在规定场地内对车用气瓶加气，并在加气前对气瓶状况和装置进行检查；
（二）不得充装无气瓶使用登记证或者与使用登记信息不一致的车用气瓶；
（三）不得充装车用气瓶以外的其他装置；
（四）不得在燃气泄漏、燃气压力异常、发生火灾、雷暴天气等危险情况下加气或者卸气；
（五）法律、法规的其他规定。
分项义务 · 「车用燃气经营企业应当遵守下列规定：」
-/
def check_bffdb70d1a41_30 := review .obligation 5
theorem rule_bffdb70d1a41_30 (xs : List Item) :
    check_bffdb70d1a41_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bffdb70d1a41_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bffdb70d1a41_30 (List.replicate 5 .yes) = .clear := by decide
example : check_bffdb70d1a41_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_bffdb70d1a41_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第三十二条　燃气经营企业不得实施下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十）充装、供应气液双相瓶装燃气；
（十一）向地下或者半地下建筑物、高层建筑用户供应瓶装燃气；
（十二）法律、法规和国家有关标准规范禁止的其他行为。
分项禁止 · 「燃气经营企业不得实施下列行为：」
-/
def check_bffdb70d1a41_32 := review .prohibition 12
theorem rule_bffdb70d1a41_32 (xs : List Item) :
    check_bffdb70d1a41_32 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_bffdb70d1a41_32 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_bffdb70d1a41_32 (List.replicate 12 .no) = .clear := by decide
example : check_bffdb70d1a41_32 (List.replicate 12 .unknown) = .pending := by decide
example : check_bffdb70d1a41_32 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第三十四条　燃气用户以及相关单位和个人不得实施下列行为：
（一）自行拆卸、维修、改装气瓶阀门或者清除气瓶内的残液；
（二）气瓶与气瓶互相过气；
（三）给残液量超过规定的气瓶充装燃气，用储罐、槽车直接向气瓶充装燃气；
（四）加热、摔、砸气瓶，使用燃气时倒卧气瓶；
（五）在同一用气场所安装两套供气系统或者使用两种以上燃气；
（六）使用超期限未检验、检验不合格、无技术档案或者报废的气瓶充装的燃气；
（七）发现燃气设施或者用气设备异常、燃气泄漏、意外停气时，在现场打电话或者启闭可能产生火花的各类装置；
（八）法律、法规和国家有关标准规范禁止的其他行为。
分项禁止 · 「燃气用户以及相关单位和个人不得实施下列行为：」
-/
def check_bffdb70d1a41_34 := review .prohibition 8
theorem rule_bffdb70d1a41_34 (xs : List Item) :
    check_bffdb70d1a41_34 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_bffdb70d1a41_34 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_bffdb70d1a41_34 (List.replicate 8 .no) = .clear := by decide
example : check_bffdb70d1a41_34 (List.replicate 8 .unknown) = .pending := by decide
example : check_bffdb70d1a41_34 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第三十五条　使用燃气的餐饮经营单位应当加强对本单位人员燃气安全知识、技能的培训，提高燃气安全意识，除应当遵守本条例第三十四条规定外，还应当遵守下列规定：
（一）不得使用气液双相瓶装燃气，不得违规使用瓶组供气；
（二）室内餐饮场所应当规范安装具备燃气泄漏报警和自动切断等功能的可燃气体报警装置并确保正常使用，逐步接入燃气信息化监督管理平台。
鼓励餐饮场所使用管道燃气，餐饮经营单位不得在人员密集的室内使用瓶装燃气。
分项义务 · 「使用燃气的餐饮经营单位应当加强对本单位人员燃气安全知识、技能的培训，提高燃气安全意识，除应当遵守本条例第三十四条规定外，还应当遵守下列规定：」
-/
def check_bffdb70d1a41_35 := review .obligation 2
theorem rule_bffdb70d1a41_35 (xs : List Item) :
    check_bffdb70d1a41_35 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_bffdb70d1a41_35 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_bffdb70d1a41_35 (List.replicate 2 .yes) = .clear := by decide
example : check_bffdb70d1a41_35 (List.replicate 2 .unknown) = .pending := by decide
example : check_bffdb70d1a41_35 (List.replicate 1 .no) = .wrongCount := by decide

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文
第二条　本条例适用于本市行政区域内端砚石资源的保护、勘查、开采及其相关管理活动。
本条例所称端砚石资源，是指主要分布于肇庆市北岭山脉、烂柯山脉、羚山山脉以及七星岩，用于砚台及衍生工艺品制作，由特定地质作用形成的含铁质水云母绢云母板岩（俗称紫端）、水云母绢云母板岩（俗称绿端）、白云质大理岩（产于七星岩，俗称白端）等不同岩石资源的总称。
地域和事项 · 「本条例适用于本市行政区域内端砚石资源的保护、勘查、开采及其相关管理活动。」
-/
def domain_a743344a668c_2 : Domain := ⟨"广东省", "肇庆市", "端砚石资源的保护、勘查、开采及其相关管理活动", false⟩
def check_a743344a668c_2 := route domain_a743344a668c_2
theorem rule_a743344a668c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a743344a668c_2 p c fact other = .included ↔ territory domain_a743344a668c_2 p c ∧
    fact domain_a743344a668c_2.subject = .yes ∧ (domain_a743344a668c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a743344a668c_2 p c fact other
example : check_a743344a668c_2 "广东省" "肇庆市" (fun _ => .yes) .no = .included := by decide
example : check_a743344a668c_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a743344a668c_2 "广东省" "肇庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
