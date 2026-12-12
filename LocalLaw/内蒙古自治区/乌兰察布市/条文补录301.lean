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

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文
第三十五条　有下列情形之一的，组织编制机关方可按照规定权限和程序修改城市总体规划、镇总体规划：
（一）上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
（二）行政区划调整确需修改规划的；
（三）因国务院批准重大建设工程确需修改规划的；
（四）经评估确需修改规划的；
（五）城乡规划的审批机关认为应当修改规划的其他情形。
修改城市总体规划、镇总体规划前，组织编制机关应当对原规划的实施情况进行评估，并向原审批机关报告；修改涉及城市总体规划、镇总体规划强制性内容的，应当先向原审批机关提出报告，经同意后，方可编制修改方案。
修改后的城市总体规划、镇总体规划，应当依照本条例第十二条规定的审批程序报批。
列举情形之一 · 「有下列情形之一的，组织编制机关方可按照规定权限和程序修改城市总体规划、镇总体规划：」
-/
def check_4e29d5ce8ad7_35 := review .alternative 5
theorem rule_4e29d5ce8ad7_35 (xs : List Item) :
    check_4e29d5ce8ad7_35 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_4e29d5ce8ad7_35 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_4e29d5ce8ad7_35 (List.replicate 5 .no) = .clear := by decide
example : check_4e29d5ce8ad7_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_4e29d5ce8ad7_35 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文
第十八条　产生生活垃圾的单位、家庭和个人应当按照规定的时间、地点和方式分类投放生活垃圾，不得随意抛弃、倾倒、堆放或者焚烧生活垃圾。投放生活垃圾时应当遵守下列规定：
（一）可回收物投放至可回收物收集容器，也可以交售至回收单位或者回收经营者；
（二）厨余垃圾应当去除纸巾等杂物，投放至厨余垃圾收集容器；
（三）有害垃圾、其他垃圾按照标识分类投放。
分项义务 · 「投放生活垃圾时应当遵守下列规定：」
-/
def check_233a3a071395_18 := review .obligation 3
theorem rule_233a3a071395_18 (xs : List Item) :
    check_233a3a071395_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_233a3a071395_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_233a3a071395_18 (List.replicate 3 .yes) = .clear := by decide
example : check_233a3a071395_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_233a3a071395_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文
第二十一条　从事生活垃圾分类收集、运输的单位应当遵守下列规定：
（一）配备专用车辆和人员，车辆应当密闭、整洁、完好、有明显的生活垃圾类别标识；
（二）按时分类收集生活垃圾并分类运输至规定的转运或者处理场所；
（三）清理作业场地，保持生活垃圾收集设施和周边环境干净整洁；
（四）建立台账记录生活垃圾的来源、种类、数量、去向等信息，并定期向所在地生活垃圾主管部门备案；
（五）不得将已分类投放的生活垃圾混合收集、混合运输；
（六）运输过程中不得沿途丢弃、遗撒生活垃圾或者滴漏渗滤液。
分项义务 · 「从事生活垃圾分类收集、运输的单位应当遵守下列规定：」
-/
def check_233a3a071395_21 := review .obligation 6
theorem rule_233a3a071395_21 (xs : List Item) :
    check_233a3a071395_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_233a3a071395_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_233a3a071395_21 (List.replicate 6 .yes) = .clear := by decide
example : check_233a3a071395_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_233a3a071395_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文
第二十三条　从事生活垃圾处理的单位应当遵守下列规定：
（一）建立应急保障措施，保持生活垃圾处理设施安全运行；
（二）按照技术规范、操作规程和污染控制标准处理生活垃圾；
（三）按照规定及时治理生活垃圾处理过程中产生的污水、废气、废渣、噪声、粉尘等，防止次生污染；
（四）按照国家、自治区有关规定安装使用监测设备，并与所在地生态环境主管部门的监控设备联网，实时监测污染物的排放情况，将污染排放数据实时公开；
（五）建立台账记录所处理生活垃圾的运输单位、种类、时间、数量等信息，并定期向所在地生活垃圾主管部门备案。
分项义务 · 「从事生活垃圾处理的单位应当遵守下列规定：」
-/
def check_233a3a071395_23 := review .obligation 5
theorem rule_233a3a071395_23 (xs : List Item) :
    check_233a3a071395_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_233a3a071395_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_233a3a071395_23 (List.replicate 5 .yes) = .clear := by decide
example : check_233a3a071395_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_233a3a071395_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文
第五条　市人民政府所属的两湖保护主管机构负责两湖保护和管理的具体工作，履行下列职责：
（一）贯彻执行国家、自治区和本市有关法律、法规、规章以及方针、政策；
（二）组织两湖保护规划的编制、修订和实施工作，制定和实施两湖保护管理制度；
（三）指导协调两湖自然保护区管理机构做好两湖自然保护区的监督管理工作；协调市以及两湖流域所在地旗县级人民政府所属的自然资源、生态环境、水行政、农牧、林业草原等相关主管部门做好两湖流域的监督管理和行政执法工作；
（四）对两湖流域水体、湿地、草场、林地、耕地状况等进行普查和信息发布；
（五）会同有关主管部门对水环境、水资源、水生态质量进行监测，经市人民政府同意后，将监测结果等信息及时向社会公布；
（六）会同有关主管部门对水污染进行监督检查和综合治理；
（七）水污染源的监督检查，点源、面源污染的防治；
（八）会同有关主管部门建设水源涵养林（草）工程；
（九）法律、法规规定的其他职责。
分项义务 · 「市人民政府所属的两湖保护主管机构负责两湖保护和管理的具体工作，履行下列职责：」
-/
def check_2eef9ef52d6b_5 := review .obligation 9
theorem rule_2eef9ef52d6b_5 (xs : List Item) :
    check_2eef9ef52d6b_5 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_2eef9ef52d6b_5 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_2eef9ef52d6b_5 (List.replicate 9 .yes) = .clear := by decide
example : check_2eef9ef52d6b_5 (List.replicate 9 .unknown) = .pending := by decide
example : check_2eef9ef52d6b_5 (List.replicate 8 .no) = .wrongCount := by decide

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文
第二十四条　在两湖流域不得从事下列行为：
（一）擅自开采地下水；
（二）排放未经处理或者虽经处理尚未达标的工业废水、生活污水以及其他废液；
（三）向河流、湖泊倾倒、填埋废弃物；
（四）在河湖最高水位线以下的滩地和岸坡堆放、存储固体废弃物和其他污染物；
（五）填湖（河）造地、围湖造田、筑坝拦汊以及其他侵占和分割水面的行为；
（六）在所在地人民政府划定的禁牧区内放牧；
（七）在河流湖泊违法新建、改建、扩大排污口，私设暗管排放水污染物；
（八）其他污染水质、侵占水源、破坏水生态的行为。
分项禁止 · 「在两湖流域不得从事下列行为：」
-/
def check_2eef9ef52d6b_24 := review .prohibition 8
theorem rule_2eef9ef52d6b_24 (xs : List Item) :
    check_2eef9ef52d6b_24 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_2eef9ef52d6b_24 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_2eef9ef52d6b_24 (List.replicate 8 .no) = .clear := by decide
example : check_2eef9ef52d6b_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_2eef9ef52d6b_24 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文
第十一条　货物运输源头单位应当遵守下列规定：
（一）落实安全生产主体责任，明确有关从业人员职责，建立并落实责任追究制度；
（二）按照规定应当配置符合国家标准的货物运输计量称重和监控设备，并与治理货物运输车辆超限超载信息平台联网；
（三）对货物装载、计重、开票等有关从业人员进行培训；
（四）对货物运输车辆及驾驶人员的车辆行驶证、道路运输证和道路运输从业资格证进行登记；
（五）建立健全治理超限超载登记、统计和档案管理制度，并按照有关规定向交通运输主管部门报送相关信息；
（六）接受执法人员的监督检查，如实提供有关情况和资料。
分项义务 · 「货物运输源头单位应当遵守下列规定：」
-/
def check_bdf1d6c99213_11 := review .obligation 6
theorem rule_bdf1d6c99213_11 (xs : List Item) :
    check_bdf1d6c99213_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bdf1d6c99213_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bdf1d6c99213_11 (List.replicate 6 .yes) = .clear := by decide
example : check_bdf1d6c99213_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_bdf1d6c99213_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文
第二条　在本市行政区域内粉尘污染防治及其监督管理活动，适用本条例。
本条例所称粉尘污染，是指在冶金、化工、电力等工业生产加工、矿产资源开发利用、物料堆放运输、建筑施工以及道路清洁等过程中产生的颗粒物对大气环境造成的污染。
地域和事项 · 「在本市行政区域内粉尘污染防治及其监督管理活动，适用本条例。」
-/
def domain_0caaa235db99_2 : Domain := ⟨"内蒙古自治区", "乌兰察布市", "粉尘污染防治及其监督管理活动", false⟩
def check_0caaa235db99_2 := route domain_0caaa235db99_2
theorem rule_0caaa235db99_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0caaa235db99_2 p c fact other = .included ↔ territory domain_0caaa235db99_2 p c ∧
    fact domain_0caaa235db99_2.subject = .yes ∧ (domain_0caaa235db99_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0caaa235db99_2 p c fact other
example : check_0caaa235db99_2 "内蒙古自治区" "乌兰察布市" (fun _ => .yes) .no = .included := by decide
example : check_0caaa235db99_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0caaa235db99_2 "内蒙古自治区" "乌兰察布市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文
第六条　市人民政府生态环境主管部门对本行政区域内粉尘污染防治实施统一的监督管理，并履行下列职责：
（一）负责组织开展粉尘污染监测；
（二）负责工业企业粉尘污染防治的监督管理；
（三）会同有关部门考核粉尘污染防治目标责任落实情况。
分项义务 · 「市人民政府生态环境主管部门对本行政区域内粉尘污染防治实施统一的监督管理，并履行下列职责：」
-/
def check_0caaa235db99_6 := review .obligation 3
theorem rule_0caaa235db99_6 (xs : List Item) :
    check_0caaa235db99_6 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0caaa235db99_6 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0caaa235db99_6 (List.replicate 3 .yes) = .clear := by decide
example : check_0caaa235db99_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_0caaa235db99_6 (List.replicate 2 .no) = .wrongCount := by decide

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文
第七条　市、旗县级人民政府其他有关部门在各自职责范围内做好粉尘污染防治工作，并履行下列职责：
（一）公安机关交通管理部门负责城区易产生粉尘污染的物料运输货运车辆的准入管理，划定车辆禁行、限行的区域和时间，依法查处相关违法行为；
（二）自然资源主管部门负责矿山生态修复治理工程粉尘污染防治的监督管理；
（三）住房城乡建设主管部门负责建筑施工、建筑垃圾清运、建筑物拆除粉尘污染防治的监督管理；
（四）城市管理主管部门负责城区道路粉尘污染防治的监督管理；
（五）交通运输主管部门负责公路货物运输、装卸粉尘污染防治的监督管理；
（六）市场监督主管部门负责销售领域商品煤质量的监督管理；
（七）园区管委会负责园区内粉尘污染防治的监督管理；
（八）其他相关部门在各自职责范围内做好粉尘污染防治的监督管理。
分项义务 · 「市、旗县级人民政府其他有关部门在各自职责范围内做好粉尘污染防治工作，并履行下列职责：」
-/
def check_0caaa235db99_7 := review .obligation 8
theorem rule_0caaa235db99_7 (xs : List Item) :
    check_0caaa235db99_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0caaa235db99_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0caaa235db99_7 (List.replicate 8 .yes) = .clear := by decide
example : check_0caaa235db99_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_0caaa235db99_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文
第二条　本市行政区域内见义勇为行为的确认、见义勇为人员的奖励和权益保障，适用本条例。
本条例所称见义勇为，是指不负有法定职责、法定义务的人员，为保护国家利益、社会公共利益或者他人的人身、财产安全，制止正在发生的违法犯罪行为或者实施救人、抢险、救灾等行为。
地域和事项 · 「本市行政区域内见义勇为行为的确认、见义勇为人员的奖励和权益保障，适用本条例。」
-/
def domain_9905b1f4c055_2 : Domain := ⟨"内蒙古自治区", "乌兰察布市", "见义勇为行为的确认、见义勇为人员的奖励和权益保障", false⟩
def check_9905b1f4c055_2 := route domain_9905b1f4c055_2
theorem rule_9905b1f4c055_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9905b1f4c055_2 p c fact other = .included ↔ territory domain_9905b1f4c055_2 p c ∧
    fact domain_9905b1f4c055_2.subject = .yes ∧ (domain_9905b1f4c055_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9905b1f4c055_2 p c fact other
example : check_9905b1f4c055_2 "内蒙古自治区" "乌兰察布市" (fun _ => .yes) .no = .included := by decide
example : check_9905b1f4c055_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9905b1f4c055_2 "内蒙古自治区" "乌兰察布市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
