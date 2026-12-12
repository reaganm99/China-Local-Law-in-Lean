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

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文
第五条　公园和广场管理机构应当履行下列职责：
（一）建立健全公园和广场管理的各项制度；
（二）负责公园和广场内的设备、设施和绿化景观的维护和管理，制止破坏公园和广场财物及景观的行为；
（三）做好安全管理、卫生保洁，维护公园和广场的游览秩序；
（四）本条例及园林行政主管部门规定的其他职责。
分项义务 · 「公园和广场管理机构应当履行下列职责：」
-/
def check_d0707bcd21d7_5 := review .obligation 4
theorem rule_d0707bcd21d7_5 (xs : List Item) :
    check_d0707bcd21d7_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d0707bcd21d7_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d0707bcd21d7_5 (List.replicate 4 .yes) = .clear := by decide
example : check_d0707bcd21d7_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_d0707bcd21d7_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文
第二条　本市行政区域内古树名木的保护，适用本条例。
本条例所称古树，是指树龄在一百年以上的树木；名木，是指具有重要历史、文化、景观与科学价值和具有重要纪念意义的树木。
地域和事项 · 「本市行政区域内古树名木的保护，适用本条例。」
-/
def domain_73df2149e8f0_2 : Domain := ⟨"湖南省", "永州市", "古树名木的保护", false⟩
def check_73df2149e8f0_2 := route domain_73df2149e8f0_2
theorem rule_73df2149e8f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_73df2149e8f0_2 p c fact other = .included ↔ territory domain_73df2149e8f0_2 p c ∧
    fact domain_73df2149e8f0_2.subject = .yes ∧ (domain_73df2149e8f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_73df2149e8f0_2 p c fact other
example : check_73df2149e8f0_2 "湖南省" "永州市" (fun _ => .yes) .no = .included := by decide
example : check_73df2149e8f0_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_73df2149e8f0_2 "湖南省" "永州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文
第二条　本市行政区域内农贸市场的规划建设、经营规范、监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内农贸市场的规划建设、经营规范、监督管理等活动，适用本条例。」
-/
def domain_24c5a6cae68f_2 : Domain := ⟨"湖南省", "永州市", "农贸市场的规划建设、经营规范、监督管理等活动", false⟩
def check_24c5a6cae68f_2 := route domain_24c5a6cae68f_2
theorem rule_24c5a6cae68f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_24c5a6cae68f_2 p c fact other = .included ↔ territory domain_24c5a6cae68f_2 p c ∧
    fact domain_24c5a6cae68f_2.subject = .yes ∧ (domain_24c5a6cae68f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_24c5a6cae68f_2 p c fact other
example : check_24c5a6cae68f_2 "湖南省" "永州市" (fun _ => .yes) .no = .included := by decide
example : check_24c5a6cae68f_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_24c5a6cae68f_2 "湖南省" "永州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文
第十四条　场内经营者应当履行下列义务：
（一）按照协议约定，在指定的地点或者区域从事经营活动；
（二）在摊位醒目位置明示营业执照、相关许可证件（自产农产品销售者除外），诚信经营，不得有价格欺诈等违法行为；
（三）使用经检定合格的计量器具，不得弄虚作假、短秤缺量；
（四）向农贸市场开办者提供合格证明、产地证明或者购货凭证（自产农产品销售者仅需提供身份证明），配合农贸市场开办者按照规定开展食用农产品检测；
（五）不得销售不符合食品安全管理规定的食品、食用农产品，按照保证质量安全的要求贮存食品、食用农产品，并配备与之相适应的贮存设施，如实记录食品、食用农产品的名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并按相关规定保存相关记录和凭证；
（六）销售直接入口食品、熟食制品的经营人员，规范使用防尘、防蝇、防鼠、防虫设施设备，穿戴清洁的工作衣、帽、口罩，持有有效健康证等；
（七）不得有使用明火作业、乱拉乱接电线和经营、使用、储存易燃易爆物品等违反消防安全管理规定和危害农贸市场公共安全的行为；
（八）销售物品陈列整齐有序，不得有违规占道、扩摊、搭建或者擅自流动经营等行为；
（九）及时清理店（摊）范围内的垃圾、杂物、积水等，保持店（摊）卫生整洁、物品摆放整齐，不得乱泼污水、乱倒垃圾；
（十）法律、法规的其他规定。
分项义务 · 「场内经营者应当履行下列义务：」
-/
def check_24c5a6cae68f_14 := review .obligation 10
theorem rule_24c5a6cae68f_14 (xs : List Item) :
    check_24c5a6cae68f_14 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_24c5a6cae68f_14 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_24c5a6cae68f_14 (List.replicate 10 .yes) = .clear := by decide
example : check_24c5a6cae68f_14 (List.replicate 10 .unknown) = .pending := by decide
example : check_24c5a6cae68f_14 (List.replicate 9 .no) = .wrongCount := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文
第二条　本条例适用于本市行政区域内的城市建成区以及县级以上人民政府划定并公布的其他实行城市化管理的区域。
地域和事项 · 「本条例适用于本市行政区域内的城市建成区以及县级以上人民政府划定并公布的其他实行城市化管理的区域。」
-/
def domain_4d364b380e72_2 : Domain := ⟨"湖南省", "永州市", "的城市建成区以及县级以上人民政府划定并公布的其他实行城市化管理的区域", false⟩
def check_4d364b380e72_2 := route domain_4d364b380e72_2
theorem rule_4d364b380e72_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d364b380e72_2 p c fact other = .included ↔ territory domain_4d364b380e72_2 p c ∧
    fact domain_4d364b380e72_2.subject = .yes ∧ (domain_4d364b380e72_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d364b380e72_2 p c fact other
example : check_4d364b380e72_2 "湖南省" "永州市" (fun _ => .yes) .no = .included := by decide
example : check_4d364b380e72_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d364b380e72_2 "湖南省" "永州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文
第十一条　责任人应当履行下列责任：
（一）保持责任区内市容整洁，无乱摆设、堆放、搭建、张贴、涂刻等；
（二）保持责任区内环境卫生整洁，无暴露垃圾、粪便、污水和引发病媒生物滋生的其他污染源；
（三）保持责任区内环境卫生设施整洁、完好。
市容和环境卫生责任区的责任人对责任区内违反市容和环境卫生管理规定的行为，有权予以制止、要求行为人清理，并可以向城市管理部门举报。城市管理部门在接到举报后，应当及时处理。
分项义务 · 「责任人应当履行下列责任：」
-/
def check_4d364b380e72_11 := review .obligation 3
theorem rule_4d364b380e72_11 (xs : List Item) :
    check_4d364b380e72_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4d364b380e72_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4d364b380e72_11 (List.replicate 3 .yes) = .clear := by decide
example : check_4d364b380e72_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_4d364b380e72_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文
第十六条　任何单位和个人不得有下列行为：
（一）擅自在街道两侧、城市道路和其他公共场所堆放物料，搭建建（构）筑物或者从事摆酒设宴、生产加工等影响市容和环境卫生的活动；
（二）擅自在道路路沿设置接坡；
（三）擅自在人行道和公共场地上设置停车位、地下室入口或者地锁、水泥墩等障碍物；
临街的经营者不得进行店外经营。
经依法批准临时占用城市道路、公共场地举办文化、公益等活动的，应当按照要求设置环境卫生设施，并在活动结束后及时清除，保持周围市容环境卫生整洁。
分项禁止 · 「任何单位和个人不得有下列行为：」
-/
def check_4d364b380e72_16 := review .prohibition 3
theorem rule_4d364b380e72_16 (xs : List Item) :
    check_4d364b380e72_16 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_4d364b380e72_16 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_4d364b380e72_16 (List.replicate 3 .no) = .clear := by decide
example : check_4d364b380e72_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_4d364b380e72_16 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_3ac8cd2d41a5_2 : Domain := ⟨"湖南省", "永州市", "的文明行为促进及其相关工作", false⟩
def check_3ac8cd2d41a5_2 := route domain_3ac8cd2d41a5_2
theorem rule_3ac8cd2d41a5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3ac8cd2d41a5_2 p c fact other = .included ↔ territory domain_3ac8cd2d41a5_2 p c ∧
    fact domain_3ac8cd2d41a5_2.subject = .yes ∧ (domain_3ac8cd2d41a5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3ac8cd2d41a5_2 p c fact other
example : check_3ac8cd2d41a5_2 "湖南省" "永州市" (fun _ => .yes) .no = .included := by decide
example : check_3ac8cd2d41a5_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3ac8cd2d41a5_2 "湖南省" "永州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文
第二条　本条例适用于本市行政区域内生活垃圾的分类管理及其监督等活动。
地域和事项 · 「本条例适用于本市行政区域内生活垃圾的分类管理及其监督等活动。」
-/
def domain_e5618af11904_2 : Domain := ⟨"湖南省", "永州市", "生活垃圾的分类管理及其监督等活动", false⟩
def check_e5618af11904_2 := route domain_e5618af11904_2
theorem rule_e5618af11904_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e5618af11904_2 p c fact other = .included ↔ territory domain_e5618af11904_2 p c ∧
    fact domain_e5618af11904_2.subject = .yes ∧ (domain_e5618af11904_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e5618af11904_2 p c fact other
example : check_e5618af11904_2 "湖南省" "永州市" (fun _ => .yes) .no = .included := by decide
example : check_e5618af11904_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e5618af11904_2 "湖南省" "永州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文
第十四条　生活垃圾分类管理责任人应当遵守下列规定：
（一）建立生活垃圾分类投放日常管理制度，公示生活垃圾的投放时间、投放地点、投放方式等分类投放要求；
（二）按照相关规定设置生活垃圾分类收集容器、收集设施、收集场所并保持生活垃圾分类收集容器、收集设施、收集场所完好及周边环境整洁；
（三）开展生活垃圾分类宣传，对生活垃圾分类投放行为进行指导、监督，督促投放人分类投放生活垃圾；
（四）劝告、制止不符合生活垃圾分类投放规定的行为，对仍不按照规定分类投放的，报告相关主管部门处理；
（五）将分类的生活垃圾交由具备条件的单位分类收集、分类运输；
（六）法律法规规定的其他义务。
分项义务 · 「生活垃圾分类管理责任人应当遵守下列规定：」
-/
def check_e5618af11904_14 := review .obligation 6
theorem rule_e5618af11904_14 (xs : List Item) :
    check_e5618af11904_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e5618af11904_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e5618af11904_14 (List.replicate 6 .yes) = .clear := by decide
example : check_e5618af11904_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_e5618af11904_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文
第十八条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备符合要求的收集、运输设备，并保持功能完好、标识规范明显、外观整洁；
（二）收集作业后应当将收集容器复位、保洁，并及时将生活垃圾运送至符合规定的转运、暂存、处置场所；
（三）实行密闭运输，运输过程中不得丢弃、遗撒生活垃圾或者滴漏污水；
（四）设置车载在线监测系统，按照规定的时间、路线和要求分类收集、分类运输生活垃圾；
（五）其他有关法律、法规和行业规范、操作规程的规定。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_e5618af11904_18 := review .obligation 5
theorem rule_e5618af11904_18 (xs : List Item) :
    check_e5618af11904_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e5618af11904_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e5618af11904_18 (List.replicate 5 .yes) = .clear := by decide
example : check_e5618af11904_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_e5618af11904_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文
第二十一条　从事生活垃圾处理的单位应当遵守下列规定：
（一）按要求配备生活垃圾处置设备、设施，并保持运行良好、周边环境整洁；
（二）按有关规定、行业规范和技术标准，及时处理生活垃圾；
（三）按规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止二次污染；
（四）按要求定期进行水、气、土壤等环境影响监测，对生活垃圾处理设施的性能和环保指标进行检测、评价，向城市管理和综合执法部门报告检测、评价结果，并按要求向社会公布；
（五）在生活垃圾处置经营协议期内不得擅自停业、歇业；确需停业、歇业的，应当按照经营协议的相关约定及有关规定办理；
（六）建立台账，记录生活垃圾来源、种类、数量、去向等；
（七）法律法规的其他规定。
分项义务 · 「从事生活垃圾处理的单位应当遵守下列规定：」
-/
def check_e5618af11904_21 := review .obligation 7
theorem rule_e5618af11904_21 (xs : List Item) :
    check_e5618af11904_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e5618af11904_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e5618af11904_21 (List.replicate 7 .yes) = .clear := by decide
example : check_e5618af11904_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_e5618af11904_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文
第一条　本市行政区域内城市和建制镇电动自行车的停放、充电等涉及消防安全管理的活动，适用本规定。
地域和事项 · 「本市行政区域内城市和建制镇电动自行车的停放、充电等涉及消防安全管理的活动，适用本规定。」
-/
def domain_eac6d953b157_1 : Domain := ⟨"湖南省", "永州市", "城市和建制镇电动自行车的停放、充电等涉及消防安全管理的活动", false⟩
def check_eac6d953b157_1 := route domain_eac6d953b157_1
theorem rule_eac6d953b157_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eac6d953b157_1 p c fact other = .included ↔ territory domain_eac6d953b157_1 p c ∧
    fact domain_eac6d953b157_1.subject = .yes ∧ (domain_eac6d953b157_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_eac6d953b157_1 p c fact other
example : check_eac6d953b157_1 "湖南省" "永州市" (fun _ => .yes) .no = .included := by decide
example : check_eac6d953b157_1 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eac6d953b157_1 "湖南省" "永州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文
第二条　市、县级人民政府应当加强对电动自行车消防安全管理工作的领导，建立工作督查协调机制，制定规划、建设方案，完善电动自行车停放、充电场所基础设施，督促本级人民政府有关部门和下级人民政府依法履行管理职责。
市、县级人民政府有关部门应当履行下列职责：
（一）消防救援机构负责电动自行车消防安全综合监督管理；
（二）自然资源部门负责电动自行车停放、充电场所建设的规划管理；
（三）住房和城乡建设部门负责指导协调电动自行车停放、充电场所建设，督促物业服务人配合做好物业管理区域内电动自行车消防安全管理；
（四）市场监督管理部门负责电动自行车及其充电器、蓄电池等配套零部件生产、销售和维修的监督管理，开展电动自行车充电设施收费的价格执法；
（五）发展改革、工业和信息化、公安、商务、应急管理、城市管理等有关部门应当在各自职责范围内做好电动自行车消防安全管理。
镇人民政府、街道办事处应当履行电动自行车消防安全管理工作职责，开展电动自行车消防安全巡查巡护、隐患排查、先期处置及火灾防范宣传教育，指导、支持和帮助村（居）民委员会开展群众性的消防工作，督促辖区内单位、物业服务人、村（居）民等落实电动自行车消防安全管理责任。
村（居）民委员会应当协助镇人民政府、街道办事处做好电动自行车消防安全日常巡查和宣传教育工作。
分项义务 · 「市、县级人民政府有关部门应当履行下列职责：」
-/
def check_eac6d953b157_2 := review .obligation 5
theorem rule_eac6d953b157_2 (xs : List Item) :
    check_eac6d953b157_2 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_eac6d953b157_2 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_eac6d953b157_2 (List.replicate 5 .yes) = .clear := by decide
example : check_eac6d953b157_2 (List.replicate 5 .unknown) = .pending := by decide
example : check_eac6d953b157_2 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
