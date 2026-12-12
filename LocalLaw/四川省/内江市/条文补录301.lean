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

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文
第二十七条　甜城湖保护范围内，不得实施下列行为：
（一）破坏、侵占、毁损甜城湖堤防、水闸、护岸等防洪工程和水文、通信设施及防汛备用的器材、物料等；
（二）占用道路、桥梁、人行天桥、地下通道、广场等公共场地摆摊设点、堆放物料及从事经营性活动；
（三）倾倒垃圾、污水、粪便等废弃物或者将废弃物扫入、排入城市排水沟、地下管道；
（四）燃放烟花爆竹；
（五）从车辆内或者建（构）筑物上向外抛掷杂物、废弃物；
（六）随地吐痰、吐口香糖，乱扔烟蒂、纸屑、果皮及食品包装等废弃物，随地便溺；
（七）屋顶、阳台、平台、外走廊及窗外堆放、吊挂影响市容市貌的物品；
（八）乱涂、乱刻、乱画或者擅自张贴各种宣传品；
（九）不及时清除所携带宠物的排泄物；
（十）法律、法规规定的其他违法行为。
分项禁止 · 「甜城湖保护范围内，不得实施下列行为：」
-/
def check_5df02355e17d_27 := review .prohibition 10
theorem rule_5df02355e17d_27 (xs : List Item) :
    check_5df02355e17d_27 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_5df02355e17d_27 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_5df02355e17d_27 (List.replicate 10 .no) = .clear := by decide
example : check_5df02355e17d_27 (List.replicate 10 .unknown) = .pending := by decide
example : check_5df02355e17d_27 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文
第二条　本条例适用于本市行政区域内城市建成区以及市、县级人民政府划定实行城市化管理的其他区域。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及市、县级人民政府划定实行城市化管理的其他区域。」
-/
def domain_3a2a65458642_2 : Domain := ⟨"四川省", "内江市", "城市建成区以及市、县级人民政府划定实行城市化管理的其他区域", false⟩
def check_3a2a65458642_2 := route domain_3a2a65458642_2
theorem rule_3a2a65458642_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a2a65458642_2 p c fact other = .included ↔ territory domain_3a2a65458642_2 p c ∧
    fact domain_3a2a65458642_2.subject = .yes ∧ (domain_3a2a65458642_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a2a65458642_2 p c fact other
example : check_3a2a65458642_2 "四川省" "内江市" (fun _ => .yes) .no = .included := by decide
example : check_3a2a65458642_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a2a65458642_2 "四川省" "内江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文
第二十条　海绵城市设施运行维护单位应当采取下列措施：
（一）建立健全海绵城市设施的运行维护管理制度和操作规程；
（二）明确运行维护人员，对海绵城市设施定期巡查，及时维修养护；
（三）建立海绵城市设施运行维护台账，及时将相关信息接入海绵城市建设管理信息系统。
分项义务 · 「海绵城市设施运行维护单位应当采取下列措施：」
-/
def check_d9e259300634_20 := review .obligation 3
theorem rule_d9e259300634_20 (xs : List Item) :
    check_d9e259300634_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d9e259300634_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d9e259300634_20 (List.replicate 3 .yes) = .clear := by decide
example : check_d9e259300634_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_d9e259300634_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文
第二十二条　禁止实施下列危害海绵城市设施的行为：
（一）向雨水管网、雨水检查井和其他海绵城市设施内排入污水或者倾倒垃圾、渣土、施工泥浆、粪便等废弃物；
（二）擅自挖掘、拆改、侵占、损毁海绵城市设施；
（三）其他危害海绵城市设施的行为。
因工程建设需要，确需挖掘、拆改、占用海绵城市设施的，建设单位应当报经负责该设施运行维护管理的相关主管部门、所有权人、使用人或者其委托的单位同意，并承担恢复海绵城市设施功能的责任，保证项目所在地排水分区雨水年径流总量控制率总体保持不变。
分项禁止 · 「禁止实施下列危害海绵城市设施的行为：」
-/
def check_d9e259300634_22 := review .prohibition 3
theorem rule_d9e259300634_22 (xs : List Item) :
    check_d9e259300634_22 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_d9e259300634_22 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_d9e259300634_22 (List.replicate 3 .no) = .clear := by decide
example : check_d9e259300634_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_d9e259300634_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文
第二条　本市行政区域内生活垃圾的设施规划建设、源头减量、分类投放、收集、运输、处理及其监督管理等活动，适用本条例。
本条例所称生活垃圾，是指日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物。
本市生活垃圾按照国家标准分为可回收物、有害垃圾、厨余垃圾和其他垃圾四类。
工业固体废物、危险废物、建筑垃圾、农业固体废物、园林绿化垃圾、动物尸骸、粪便、市政污泥等，按照其他有关法律、法规、规章的规定进行管理。
地域和事项 · 「本市行政区域内生活垃圾的设施规划建设、源头减量、分类投放、收集、运输、处理及其监督管理等活动，适用本条例。」
-/
def domain_d0bb90d4f38e_2 : Domain := ⟨"四川省", "内江市", "生活垃圾的设施规划建设、源头减量、分类投放、收集、运输、处理及其监督管理等活动", false⟩
def check_d0bb90d4f38e_2 := route domain_d0bb90d4f38e_2
theorem rule_d0bb90d4f38e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d0bb90d4f38e_2 p c fact other = .included ↔ territory domain_d0bb90d4f38e_2 p c ∧
    fact domain_d0bb90d4f38e_2.subject = .yes ∧ (domain_d0bb90d4f38e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d0bb90d4f38e_2 p c fact other
example : check_d0bb90d4f38e_2 "四川省" "内江市" (fun _ => .yes) .no = .included := by decide
example : check_d0bb90d4f38e_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d0bb90d4f38e_2 "四川省" "内江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文
第二十三条　生活垃圾分类投放管理责任人应当履行下列职责：
（一）建立生活垃圾分类投放日常管理制度，公告不同类别生活垃圾的投放地点、方式等；
（二）开展生活垃圾分类知识宣传，引导投放人分类投放生活垃圾；
（三）根据生活垃圾产生量和分类方法，规范设置生活垃圾分类投放点及收集容器，并加强维护管理，保持整洁完好，标识统一；
（四）将已经分类的生活垃圾交由符合规定的单位收集、运输；
（五）对不按照规定分类投放生活垃圾或者翻拣、混合已分类生活垃圾的行为予以劝告，劝告无效的，报告城市管理行政主管部门及时处理。
管理责任人履行职责时，相关单位、家庭和个人应当予以配合。
鼓励管理责任人建立生活垃圾分类投放的激励机制，促进和引导投放人正确分类投放生活垃圾。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列职责：」
-/
def check_d0bb90d4f38e_23 := review .obligation 5
theorem rule_d0bb90d4f38e_23 (xs : List Item) :
    check_d0bb90d4f38e_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d0bb90d4f38e_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d0bb90d4f38e_23 (List.replicate 5 .yes) = .clear := by decide
example : check_d0bb90d4f38e_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_d0bb90d4f38e_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文
第二十六条　生活垃圾收集、运输单位应当遵守下列规定：
（一）根据生活垃圾的类别、数量、作业时间等要求，配备相应的运输车辆和作业人员；
（二）使用密闭运输车辆，保持车辆外观整洁，车身喷涂明显的生活垃圾类别标识，为运输车辆安装定位和监控设备，并与市、县（市、区）生活垃圾分类管理信息平台联网；
（三）与管理责任人协商确定收集、运输时间，对可回收物、有害垃圾和大件生活垃圾实行预约或者定期收集、运输；
（四）对有害垃圾收集至回收站点后，按照危险废物管理的规定进行处理；
（五）对厨余垃圾和其他垃圾实行定点收集；
（六）建立管理台账，如实记录生活垃圾来源、类别、数量、去向等情况，并定期向城市管理行政主管部门报告；
（七）发现管理责任人交付的生活垃圾不符合分类规定的，应当要求改正；拒不改正的，向城市管理行政主管部门报告；
（八）将生活垃圾分类运输至符合规定的转运、处理场所，不得将已分类的生活垃圾混装混运，不得在运输过程中沿途丢弃、遗撒生活垃圾。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_d0bb90d4f38e_26 := review .obligation 8
theorem rule_d0bb90d4f38e_26 (xs : List Item) :
    check_d0bb90d4f38e_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d0bb90d4f38e_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d0bb90d4f38e_26 (List.replicate 8 .yes) = .clear := by decide
example : check_d0bb90d4f38e_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_d0bb90d4f38e_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文
第二十七条　生活垃圾处理单位应当遵守下列规定：
（一）配备相应处理设施及管理人员，保证设施正常运行；
（二）安装生活垃圾处理计量和监控设备；
（三）建立管理台账，记录每日处理生活垃圾的来源、类别、数量、处理方式等情况；
（四）发现运输单位交付的生活垃圾不符合分类规定的，应当要求改正；拒不改正的，报告城市管理行政主管部门及时处理；
（五）不得将已分类的生活垃圾混合处理；
（六）按照规定对生活垃圾处理过程中产生的污水、废气、废渣、粉尘等进行处理，依法向社会公开主要污染物排放数据及环境影响监测信息。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_d0bb90d4f38e_27 := review .obligation 6
theorem rule_d0bb90d4f38e_27 (xs : List Item) :
    check_d0bb90d4f38e_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d0bb90d4f38e_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d0bb90d4f38e_27 (List.replicate 6 .yes) = .clear := by decide
example : check_d0bb90d4f38e_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_d0bb90d4f38e_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文
第二条　本市行政区域内的石窟石刻的保护、管理、研究和利用，适用本条例。
本条例所称石窟石刻，是指核定公布为文物保护单位的石窟寺和古石刻及其附属文物，以及其他文物保护单位中的石窟寺和古石刻。
地域和事项 · 「本市行政区域内的石窟石刻的保护、管理、研究和利用，适用本条例。」
-/
def domain_6023f0a55c06_2 : Domain := ⟨"四川省", "内江市", "的石窟石刻的保护、管理、研究和利用", false⟩
def check_6023f0a55c06_2 := route domain_6023f0a55c06_2
theorem rule_6023f0a55c06_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6023f0a55c06_2 p c fact other = .included ↔ territory domain_6023f0a55c06_2 p c ∧
    fact domain_6023f0a55c06_2.subject = .yes ∧ (domain_6023f0a55c06_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6023f0a55c06_2 p c fact other
example : check_6023f0a55c06_2 "四川省" "内江市" (fun _ => .yes) .no = .included := by decide
example : check_6023f0a55c06_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6023f0a55c06_2 "四川省" "内江市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
