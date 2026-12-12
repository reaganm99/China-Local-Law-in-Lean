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

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文
第五十二条　市、市辖区人民政府应当将南充六合丝厂旧址、南充炼油厂旧址等具有重要历史价值、科研价值、城市记忆的工业遗产进行科学保护和合理利用。
工业遗产建（构）筑物的改造、维护、修复，应当符合下列规定：
（一）对建筑结构进行加固应当运用原有或者相似材料，保存原有风貌，保留时代记忆；
（二）进行合理利用不得破坏建筑整体风貌和结构形式，建筑外立面改造应当与周围环境相协调。
工业遗产由历史文化景观风貌保护名录确定，并向社会公布。
分项义务 · 「工业遗产建（构）筑物的改造、维护、修复，应当符合下列规定：」
-/
def check_cff42ec3936d_52 := review .obligation 2
theorem rule_cff42ec3936d_52 (xs : List Item) :
    check_cff42ec3936d_52 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_cff42ec3936d_52 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_cff42ec3936d_52 (List.replicate 2 .yes) = .clear := by decide
example : check_cff42ec3936d_52 (List.replicate 2 .unknown) = .pending := by decide
example : check_cff42ec3936d_52 (List.replicate 1 .no) = .wrongCount := by decide

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文
第二条　本市行政区域内的文明行为促进工作及其相关活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律法规，践行社会主义核心价值观，维护公序良俗，推动社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作及其相关活动，适用本条例。」
-/
def domain_8d200477b451_2 : Domain := ⟨"四川省", "南充市", "的文明行为促进工作及其相关活动", false⟩
def check_8d200477b451_2 := route domain_8d200477b451_2
theorem rule_8d200477b451_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8d200477b451_2 p c fact other = .included ↔ territory domain_8d200477b451_2 p c ∧
    fact domain_8d200477b451_2.subject = .yes ∧ (domain_8d200477b451_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8d200477b451_2 p c fact other
example : check_8d200477b451_2 "四川省" "南充市" (fun _ => .yes) .no = .included := by decide
example : check_8d200477b451_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8d200477b451_2 "四川省" "南充市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文
第六条　市物业管理主管部门负责本市物业管理活动的指导和监督管理工作，履行下列职责：
（一）制定物业管理规划、标准、规范、制度并组织实施；
（二）组织开展全市物业服务人和物业服务项目负责人信用等级评价；
（三）指导和监督全市建筑物及其附属设施的维修资金的筹集、管理和使用；
（四）负责物业管理信息共享平台的运行、管理和维护；
（五）统筹协调全市物业管理法律、法规和相关政策的培训与宣传工作；
（六）法律、法规规定的其他职责。
县（市、区）物业管理主管部门按照职能职责做好辖区内物业管理的指导和监督管理工作。
分项义务 · 「市物业管理主管部门负责本市物业管理活动的指导和监督管理工作，履行下列职责：」
-/
def check_9f4dbcbcf9e2_6 := review .obligation 6
theorem rule_9f4dbcbcf9e2_6 (xs : List Item) :
    check_9f4dbcbcf9e2_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9f4dbcbcf9e2_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9f4dbcbcf9e2_6 (List.replicate 6 .yes) = .clear := by decide
example : check_9f4dbcbcf9e2_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_9f4dbcbcf9e2_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文
第七条　市、县（市、区）人民政府有关行政主管部门应当在物业管理活动中履行下列职责：
（一）发展和改革主管部门负责制定和调整涉及实行政府指导价的物业服务收费标准；
（二）公安机关负责指导和督促物业服务人落实安全防范措施，监督保安服务活动，推动智慧平安小区建设，依法查处违反治安管理规定的行为；
（三）民政部门负责指导社区居家养老服务设施的建设、维护和管理；
（四）司法行政主管部门负责组织提供物业管理法治宣传教育、法律咨询、人民调解等基本公共法律服务；
（五）自然资源和规划主管部门负责对建设工程及其配套建筑的规划设计以及调整变更的监督管理；
（六）住房和城乡建设主管部门负责二次供水设施建设和日常监管，监督建设单位履行建设工程质量保修责任，依法处理建设工程质量、影响建筑结构和使用安全等行为；
（七）卫生健康主管部门负责指导传染病防治工作，对二次供水、现制现售等生活饮用水的卫生实施监督管理；
（八）市场监督管理部门负责特种设备安全监督管理，依法处理特种设备安全、物业服务收费等违法行为；
（九）城市管理主管部门负责对环境卫生、园林绿化等工作的监督管理，依法查处违法建设、损坏公共绿地、任意弃置垃圾、违规饲养家禽家畜等行为；
（十）人民防空主管部门负责人防工程维护管理的监督检查，依法查处侵占、破坏人防工程等违法行为；
（十一）消防救援机构负责督促和指导落实消防安全职责，依法查处占用、堵塞、封闭疏散通道、安全出口、消防车通道以及车辆违规充电等违法行为。
其他有关行政主管部门按照各自职责，共同做好物业管理相关监督管理工作。
分项义务 · 「市、县（市、区）人民政府有关行政主管部门应当在物业管理活动中履行下列职责：」
-/
def check_9f4dbcbcf9e2_7 := review .obligation 11
theorem rule_9f4dbcbcf9e2_7 (xs : List Item) :
    check_9f4dbcbcf9e2_7 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_9f4dbcbcf9e2_7 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_9f4dbcbcf9e2_7 (List.replicate 11 .yes) = .clear := by decide
example : check_9f4dbcbcf9e2_7 (List.replicate 11 .unknown) = .pending := by decide
example : check_9f4dbcbcf9e2_7 (List.replicate 10 .no) = .wrongCount := by decide

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文
第二十二条　投放管理责任人应当履行下列职责：
（一）按照生活垃圾分类收集设施设备设置规范设置生活垃圾分类收集设施设备，并保持分类收集设施设备正常使用以及周边环境整洁；
（二）建立生活垃圾分类日常管理制度，在醒目位置公示生活垃圾的投放时间、地点、方式以及收运、监督单位名称、联系方式等信息；
（三）将已分类的生活垃圾交由符合规定的单位收集、运输；
（四）开展生活垃圾分类宣传，对生活垃圾分类投放行为进行引导、监督；
（五）建立生活垃圾管理台账，记录责任范围内实际产生的生活垃圾种类、数量、运输单位、去向等情况；
（六）法律、法规规定的其他职责。
分项义务 · 「投放管理责任人应当履行下列职责：」
-/
def check_5c8363c90964_22 := review .obligation 6
theorem rule_5c8363c90964_22 (xs : List Item) :
    check_5c8363c90964_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5c8363c90964_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5c8363c90964_22 (List.replicate 6 .yes) = .clear := by decide
example : check_5c8363c90964_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_5c8363c90964_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文
第二十三条　生活垃圾分类收集、运输单位应当遵守下列规定：
（一）配备并使用符合要求的收集、运输车辆、设备，保持收集、运输设备功能完好、标识规范明显、外观整洁；
（二）按照规定的时间、地点、频次、线路将生活垃圾分类收集、密闭运输至符合规定的转运、处置场所；
（三）对可回收物、有害垃圾和大件生活垃圾实行预约或者定期收集、运输；对厨余垃圾和其他垃圾实行每日定时定点收集、运输；
（四）收集、运输作业后应当将收集容器复位，及时清理收集、运输作业过程中产生的废水、废渣，保持场地环境整洁；
（五）不得将非生活垃圾混入生活垃圾或者将已分类的生活垃圾混合收集、运输；不得沿途随意倾倒、堆放、抛撒、焚烧生活垃圾；
（六）建立管理台账，记录生活垃圾来源、种类、数量、去向、车辆行驶信息等数据；
（七）法律、法规规定的其他要求。
分项义务 · 「生活垃圾分类收集、运输单位应当遵守下列规定：」
-/
def check_5c8363c90964_23 := review .obligation 7
theorem rule_5c8363c90964_23 (xs : List Item) :
    check_5c8363c90964_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5c8363c90964_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5c8363c90964_23 (List.replicate 7 .yes) = .clear := by decide
example : check_5c8363c90964_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_5c8363c90964_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文
第二十五条　生活垃圾处理单位应当遵守下列规定：
（一）按照国家和省有关规定接收和处理生活垃圾；
（二）按照规定配备处理设施设备以及管理、操作人员；
（三）保持生活垃圾处理设施设备正常运行和使用；
（四）处理过程中排放的污水、废气、残渣等污染物，应当符合有关污染物排放标准，并按照规定公开主要污染物排放数据、环境监测等信息；
（五）建立生活垃圾处理台账，按照要求向有关部门报送相关情况；
（六）不得将已经分类收集、运输的生活垃圾混合处理；
（七）法律、法规规定的其他要求。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_5c8363c90964_25 := review .obligation 7
theorem rule_5c8363c90964_25 (xs : List Item) :
    check_5c8363c90964_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5c8363c90964_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5c8363c90964_25 (List.replicate 7 .yes) = .clear := by decide
example : check_5c8363c90964_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_5c8363c90964_25 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
