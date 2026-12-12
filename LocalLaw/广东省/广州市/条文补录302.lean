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

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文
第二条　本条例适用于本市行政区域内水资源的规划、开发、利用、节约、保护以及排水、水害防治、水工程管理等水务活动。
地域和事项 · 「本条例适用于本市行政区域内水资源的规划、开发、利用、节约、保护以及排水、水害防治、水工程管理等水务活动。」
-/
def domain_ec3525720597_2 : Domain := ⟨"广东省", "广州市", "水资源的规划、开发、利用、节约、保护以及排水、水害防治、水工程管理等水务活动", false⟩
def check_ec3525720597_2 := route domain_ec3525720597_2
theorem rule_ec3525720597_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ec3525720597_2 p c fact other = .included ↔ territory domain_ec3525720597_2 p c ∧
    fact domain_ec3525720597_2.subject = .yes ∧ (domain_ec3525720597_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ec3525720597_2 p c fact other
example : check_ec3525720597_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_ec3525720597_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ec3525720597_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文
第十三条　水域市容环境卫生责任区的责任人在责任区范围内应当履行下列责任：
（一）确保岸线和房屋、亲水平台等临水建筑物、构筑物、相关设备、设施以及各类船舶、趸船容貌整洁，无乱摆设、乱搭建、乱张贴、乱涂写、乱刻画、乱拉挂、乱堆放；
（二）不得在渔业生产经营水域外定置渔网、渔箱、网簖；
（三）发现市政公用设施、市政绿化植物和其他单位或者个人所有的设备、设施存在倒塌、损坏、污浊、腐蚀、陈旧等不符合城市容貌标准的情形的，及时通知相关行政管理部门或者相关产权人、经营管理人；
（四）确保环境卫生整洁，不得将废弃物排入水体，及时清除暴露的垃圾、粪便、油污、水生植物等废弃物；
（五）按照规定设置与垃圾、粪便产生量相适应的环境卫生设施；
（六）采取设置水面漂浮物拦截装置等措施防止漂浮物流出责任区。
责任人对责任区内违反市容环境卫生管理规定的行为，有权予以制止、要求行为人自行清理，并可以向城市管理行政主管部门报告。城市管理行政主管部门接到报告后，应当及时依法处理。
分项义务 · 「水域市容环境卫生责任区的责任人在责任区范围内应当履行下列责任：」
-/
def check_d3b001ac09d2_13 := review .obligation 6
theorem rule_d3b001ac09d2_13 (xs : List Item) :
    check_d3b001ac09d2_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d3b001ac09d2_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d3b001ac09d2_13 (List.replicate 6 .yes) = .clear := by decide
example : check_d3b001ac09d2_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_d3b001ac09d2_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文
第二十七条　建筑废弃物水上运输不得实施下列行为：
（一）使用开底船，但经海事、港务、水务部门批准用于涉水工程的除外；
（二）向水体非法排放建筑废弃物；
（三）装卸或者运输过程中扬尘或者撒漏建筑废弃物；
（四）破坏、拆除行驶及装卸记录仪或者采取其他方式使其不能正常使用；
（五）其他破坏水域市容环境卫生的行为。
分项禁止 · 「建筑废弃物水上运输不得实施下列行为：」
-/
def check_d3b001ac09d2_27 := review .prohibition 5
theorem rule_d3b001ac09d2_27 (xs : List Item) :
    check_d3b001ac09d2_27 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_d3b001ac09d2_27 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_d3b001ac09d2_27 (List.replicate 5 .no) = .clear := by decide
example : check_d3b001ac09d2_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3b001ac09d2_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文
第七条　流溪河流域管理委员会是市人民政府设立的保护和管理流溪河流域的议事协调机构，由市水务、生态环境、住房和城乡建设、规划和自然资源、城市管理综合执法、农业农村、林业园林、交通运输、公安、文化广电旅游、港务等行政管理部门，海事、电力、电信等单位以及流溪河流域内区人民政府组成，主任由市人民政府负责人担任。
流溪河流域管理委员会负责组织、协调、指导和督促市有关行政管理部门和区人民政府做好流溪河流域的保护和管理工作，履行下列职责：
（一）指导流溪河流域综合规划和干流河道岸线保护与利用规划的编制；
（二）指导、协调跨部门、跨区域的综合执法行动；
（三）协调重大的破坏流溪河流域生态环境等案件的查处；
（四）协调流溪河干支流河道管理范围内村庄和不符合功能区规划的大型项目的搬迁等重大问题；
（五）督促市有关行政管理部门和区人民政府依法履行保护流溪河流域的职责；
（六）市人民政府交办的其他事项。
流溪河流域管理委员会的日常工作由市水务行政主管部门承担。
分项义务 · 「流溪河流域管理委员会负责组织、协调、指导和督促市有关行政管理部门和区人民政府做好流溪河流域的保护和管理工作，履行下列职责：」
-/
def check_d74ff28c1361_7 := review .obligation 6
theorem rule_d74ff28c1361_7 (xs : List Item) :
    check_d74ff28c1361_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d74ff28c1361_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d74ff28c1361_7 (List.replicate 6 .yes) = .clear := by decide
example : check_d74ff28c1361_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_d74ff28c1361_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文
第五十五条　在流溪河流域河道管理范围内，不得实施下列行为：
（一）弃置或者倾倒余泥、余渣、泥浆、垃圾等废弃物；
（二）种植除堤防防护林之外的高秆农作物和树木；
（三）利用船舶、船坞等水上设施侵占河道水域从事餐饮、娱乐等经营活动；
（四）擅自采砂等破坏河床的行为；
（五）擅自占用、填埋、圈围、遮掩、围垦河滩或者水域等妨碍河道行洪的行为；
（六）法律、法规禁止的其他行为。
分项禁止 · 「在流溪河流域河道管理范围内，不得实施下列行为：」
-/
def check_d74ff28c1361_55 := review .prohibition 6
theorem rule_d74ff28c1361_55 (xs : List Item) :
    check_d74ff28c1361_55 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_d74ff28c1361_55 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_d74ff28c1361_55 (List.replicate 6 .no) = .clear := by decide
example : check_d74ff28c1361_55 (List.replicate 6 .unknown) = .pending := by decide
example : check_d74ff28c1361_55 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文
第二条　本规定适用于本市行政区域内的消防和相关应急救援工作。
地域和事项 · 「本规定适用于本市行政区域内的消防和相关应急救援工作。」
-/
def domain_6ed59a425910_2 : Domain := ⟨"广东省", "广州市", "的消防和相关应急救援工作", false⟩
def check_6ed59a425910_2 := route domain_6ed59a425910_2
theorem rule_6ed59a425910_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ed59a425910_2 p c fact other = .included ↔ territory domain_6ed59a425910_2 p c ∧
    fact domain_6ed59a425910_2.subject = .yes ∧ (domain_6ed59a425910_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ed59a425910_2 p c fact other
example : check_6ed59a425910_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_6ed59a425910_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ed59a425910_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文
第二条　本规定适用于本市行政区域内湿地的保护和相关管理活动。
地域和事项 · 「本规定适用于本市行政区域内湿地的保护和相关管理活动。」
-/
def domain_67d15eb20b3b_2 : Domain := ⟨"广东省", "广州市", "湿地的保护和相关管理活动", false⟩
def check_67d15eb20b3b_2 := route domain_67d15eb20b3b_2
theorem rule_67d15eb20b3b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67d15eb20b3b_2 p c fact other = .included ↔ territory domain_67d15eb20b3b_2 p c ∧
    fact domain_67d15eb20b3b_2.subject = .yes ∧ (domain_67d15eb20b3b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67d15eb20b3b_2 p c fact other
example : check_67d15eb20b3b_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_67d15eb20b3b_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67d15eb20b3b_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文
第三十六条　林业、水务、海洋、农业等行政主管部门应当依法确定所管辖重要湿地的管护责任单位，尚未确定管护责任单位的，由该行政主管部门履行管护责任。
管护责任单位负责湿地的日常管理，履行下列职责：
（一）制定、实施湿地保护和管理的各项制度；
（二）组织或者配合有关部门开展湿地资源监测、评估和科学研究工作；
（三）劝阻破坏湿地的违法行为并及时向有关部门报告；
（四）配合有关部门开展湿地宣传、科普教育活动；
（五）其他与湿地保护和管理相关的职责。
分项义务 · 「管护责任单位负责湿地的日常管理，履行下列职责：」
-/
def check_67d15eb20b3b_36 := review .obligation 5
theorem rule_67d15eb20b3b_36 (xs : List Item) :
    check_67d15eb20b3b_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_67d15eb20b3b_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_67d15eb20b3b_36 (List.replicate 5 .yes) = .clear := by decide
example : check_67d15eb20b3b_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_67d15eb20b3b_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文
第五十四条　海珠湿地管理机构及其工作人员有下列行为之一的，由其主管机关或者监察机关责令改正，对管理机构给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本规定第三十六条，未按照规定履行湿地管护责任的；
（二）违反本规定第五十条，未按照规定履行商业活动监督管理职责的；
（三）滥用职权、玩忽职守、徇私舞弊，不依法履行湿地保护法定职责，损害公民、法人或者其他组织合法权益的其他行为。
湿地管护责任单位违反本规定第三十六条，未按照规定履行湿地管护责任的，由其主管机关或者监察机关责令改正，对管护责任单位给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分。
列举情形之一 · 「海珠湿地管理机构及其工作人员有下列行为之一的，由其主管机关或者监察机关责令改正，对管理机构给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_67d15eb20b3b_54 := review .alternative 3
theorem rule_67d15eb20b3b_54 (xs : List Item) :
    check_67d15eb20b3b_54 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_67d15eb20b3b_54 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_67d15eb20b3b_54 (List.replicate 3 .no) = .clear := by decide
example : check_67d15eb20b3b_54 (List.replicate 3 .unknown) = .pending := by decide
example : check_67d15eb20b3b_54 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文
第二十八条　燃气用户及相关单位和个人不得有下列行为：
（一）安装、使用国家明令淘汰或者使用年限已届满的燃气燃烧器具、连接管等配件；
（二）强排式热水器安装、使用不规范；
（三）安装、使用无熄火保护装置的燃气灶具；
（四）向未取得燃气经营许可证的经营者购买燃气；
（五）法律、法规和国家有关标准规范禁止的其他行为。
燃气经营者发现燃气用户或者任何单位和个人有前款行为的，应当告知其立即停止违法行为并及时整改。拒不整改的，燃气经营者应当报告所在区燃气管理部门或者其他有关部门，并可以按照约定采取中止供气等相应的安全保护措施。
分项禁止 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_bec106dd19b2_28 := review .prohibition 5
theorem rule_bec106dd19b2_28 (xs : List Item) :
    check_bec106dd19b2_28 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_bec106dd19b2_28 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_bec106dd19b2_28 (List.replicate 5 .no) = .clear := by decide
example : check_bec106dd19b2_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_bec106dd19b2_28 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文
第三十条　燃气经营者应当对燃气质量和供应安全负责，落实单位安全生产主体责任，履行下列职责：
（一）建立健全并落实全员燃气安全生产责任制，制定并实施燃气安全规章制度、操作规程；
（二）保障燃气安全生产投入，加强燃气安全生产标准化、信息化建设；
（三）构建燃气安全风险分级管控和隐患排查治理双重预防机制，组织开展燃气安全风险和危险源辨识、评估，健全风险防范化解机制，组织开展排查治理并及时消除安全隐患；
（四）制定并实施本单位燃气安全生产教育和培训计划，提高燃气安全生产水平；
（五）法律、法规和国家有关标准规范规定的其他要求。
燃气经营单位的主要负责人落实本单位燃气安全生产第一责任人职责，对本单位的燃气安全生产工作全面负责，其他负责人对职责范围内的燃气安全生产工作负责。
分项义务 · 「燃气经营者应当对燃气质量和供应安全负责，落实单位安全生产主体责任，履行下列职责：」
-/
def check_bec106dd19b2_30 := review .obligation 5
theorem rule_bec106dd19b2_30 (xs : List Item) :
    check_bec106dd19b2_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bec106dd19b2_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bec106dd19b2_30 (List.replicate 5 .yes) = .clear := by decide
example : check_bec106dd19b2_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_bec106dd19b2_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文
第二条　本规定适用于本市行政区域内物业小区电动汽车充电设施的建设和管理活动。
本规定所称物业小区，是指按照城镇统一规划，被城市道路或者自然分界线所围合，在规划红线范围内，实施物业管理，已建成或者部分建成并投入使用的相对独立封闭的住宅群体或者住宅区域。
地域和事项 · 「本规定适用于本市行政区域内物业小区电动汽车充电设施的建设和管理活动。」
-/
def domain_1fe36ad3fe2d_2 : Domain := ⟨"广东省", "广州市", "物业小区电动汽车充电设施的建设和管理活动", false⟩
def check_1fe36ad3fe2d_2 := route domain_1fe36ad3fe2d_2
theorem rule_1fe36ad3fe2d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1fe36ad3fe2d_2 p c fact other = .included ↔ territory domain_1fe36ad3fe2d_2 p c ∧
    fact domain_1fe36ad3fe2d_2.subject = .yes ∧ (domain_1fe36ad3fe2d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1fe36ad3fe2d_2 p c fact other
example : check_1fe36ad3fe2d_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_1fe36ad3fe2d_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1fe36ad3fe2d_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第二条　本条例适用于本市行政区域内物业管理活动及其监督管理。
本条例所称物业管理，是指业主通过自行管理或者选聘物业服务人的形式，对物业服务区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本市行政区域内物业管理活动及其监督管理。」
-/
def domain_0297df22a88d_2 : Domain := ⟨"广东省", "广州市", "物业管理活动及其监督管理", false⟩
def check_0297df22a88d_2 := route domain_0297df22a88d_2
theorem rule_0297df22a88d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0297df22a88d_2 p c fact other = .included ↔ territory domain_0297df22a88d_2 p c ∧
    fact domain_0297df22a88d_2.subject = .yes ∧ (domain_0297df22a88d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0297df22a88d_2 p c fact other
example : check_0297df22a88d_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_0297df22a88d_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0297df22a88d_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第四条　市房屋行政主管部门组织实施本条例，负责本市行政区域内物业管理活动的监督管理工作，具体履行下列职责：
（一）制定本市物业管理相关政策并组织实施；
（二）建立本市物业管理信用制度；
（三）建立、维护本市物业管理信息平台；
（四）负责本市维修资金的监督管理工作；
（五）制定管理规约、业主大会议事规则、物业服务合同等示范文本；
（六）组织开展物业管理相关法律、法规的宣传和培训；
（七）指导和监督区房屋行政主管部门开展物业管理活动的监督管理工作；
（八）指导和监督本市物业服务行业协会开展行业自律和服务工作；
（九）法律、法规等规定的其他职责。
分项义务 · 「市房屋行政主管部门组织实施本条例，负责本市行政区域内物业管理活动的监督管理工作，具体履行下列职责：」
-/
def check_0297df22a88d_4 := review .obligation 9
theorem rule_0297df22a88d_4 (xs : List Item) :
    check_0297df22a88d_4 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_0297df22a88d_4 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_0297df22a88d_4 (List.replicate 9 .yes) = .clear := by decide
example : check_0297df22a88d_4 (List.replicate 9 .unknown) = .pending := by decide
example : check_0297df22a88d_4 (List.replicate 8 .no) = .wrongCount := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第五条　区房屋行政主管部门负责本行政区域内物业管理活动的监督管理工作，具体履行下列职责：
（一）负责依法划定、调整物业服务区域；
（二）监督管理前期物业服务招标投标、物业承接查验、维修资金使用等物业管理活动；
（三）建立和完善业主决策电子投票系统数据库；
（四）依法开展物业管理行政执法工作；
（五）指导镇人民政府、街道办事处和居民委员会开展物业管理相关工作；
（六）组织开展本行政区域内物业管理相关法律、法规的宣传和培训；
（七）法律、法规等规定的其他职责。
分项义务 · 「区房屋行政主管部门负责本行政区域内物业管理活动的监督管理工作，具体履行下列职责：」
-/
def check_0297df22a88d_5 := review .obligation 7
theorem rule_0297df22a88d_5 (xs : List Item) :
    check_0297df22a88d_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0297df22a88d_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0297df22a88d_5 (List.replicate 7 .yes) = .clear := by decide
example : check_0297df22a88d_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_0297df22a88d_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第三十五条　业主委员会是业主大会的执行机构，对全体业主负责，接受业主监督，依法履行下列职责：
（一）组织召开业主大会会议，执行业主大会的决定和决议；
（二）定期向业主大会报告年度物业管理的实施情况、业主委员会履职情况；
（三）拟订物业服务合同草案，并提交业主大会决定；
（四）根据业主大会决定，与续聘或者选聘的物业服务人签订物业服务合同，与解聘的物业服务人进行交接；
（五）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（六）监督管理规约的实施；
（七）将业主大会会议、业主委员会会议的记录，以及履职期间产生和保管的其他文件资料建立档案并妥善保管；
（八）调解因物业使用、维护和管理产生的纠纷；
（九）每半年公布业主委员会委员、候补委员交纳物业服务费、停车服务费的情况；
（十）配合相关行政管理部门和镇人民政府、街道办事处、居民委员会，做好物业服务区域内秩序维护、社区治理和公益宣传等工作，接受相关行政管理部门、镇人民政府、街道办事处、居民委员会的指导和监督；
（十一）法律、法规等规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会是业主大会的执行机构，对全体业主负责，接受业主监督，依法履行下列职责：」
-/
def check_0297df22a88d_35 := review .obligation 11
theorem rule_0297df22a88d_35 (xs : List Item) :
    check_0297df22a88d_35 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_0297df22a88d_35 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_0297df22a88d_35 (List.replicate 11 .yes) = .clear := by decide
example : check_0297df22a88d_35 (List.replicate 11 .unknown) = .pending := by decide
example : check_0297df22a88d_35 (List.replicate 10 .no) = .wrongCount := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第四十二条　业主委员会的委员、候补委员、专职工作人员应当遵守法律、法规和管理规约、业主大会议事规则，不得有下列行为：
（一）挪用、侵占业主共有财产，未按照规定移交属于业主大会和业主委员会的有关财物；
（二）索取、非法收受建设单位、物业服务人或者有利害关系业主提供的利益或者报酬；
（三）利用职务之便要求物业服务人减免物业服务费；
（四）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（五）伪造或者指使他人伪造业主的选票、表决票、书面委托书或者业主签名，冒充业主或者指使他人冒充业主进行电子投票；
（六）未妥善保管会计凭证、会计帐簿、财务会计报告等会计资料，伪造、变造、隐匿、故意销毁会计资料或者不按照规定提供、移交会计资料；
（七）未按照本条例规定刻制、使用、移交业主大会或者业主委员会印章；
（八）损害业主共同利益或者未正当履行其职责的其他行为。
业主委员会的委员、候补委员有本条第一款规定行为之一的，业主委员会应当自发现之日起十日内召开业主委员会会议，作出中止其委员职务的决定，并提请业主大会会议决定终止其委员职务，但已按本条例第四十三条规定自行终止职务的除外。
专职工作人员有本条第一款规定行为之一的，业主委员会应当自发现之日起十日内召开业主委员会会议作出终止其职务的决定，并将决定通告全体业主。
分项禁止 · 「业主委员会的委员、候补委员、专职工作人员应当遵守法律、法规和管理规约、业主大会议事规则，不得有下列行为：」
-/
def check_0297df22a88d_42 := review .prohibition 8
theorem rule_0297df22a88d_42 (xs : List Item) :
    check_0297df22a88d_42 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_0297df22a88d_42 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_0297df22a88d_42 (List.replicate 8 .no) = .clear := by decide
example : check_0297df22a88d_42 (List.replicate 8 .unknown) = .pending := by decide
example : check_0297df22a88d_42 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第四十三条　业主委员会委员、候补委员有下列情形之一的，其委员职务自行终止：
（一）因物业转让等原因丧失业主身份的；
（二）因疾病等原因丧失履行职责能力的；
（三）任职期间被依法追究刑事责任的；
（四）本人以书面形式向业主大会或者业主委员会提出辞职的；
（五）管理规约、业主大会议事规则约定的其他情形。
业主委员会应当及时将委员、候补委员职务终止情况通告全体业主。
列举情形之一 · 「业主委员会委员、候补委员有下列情形之一的，其委员职务自行终止：」
-/
def check_0297df22a88d_43 := review .alternative 5
theorem rule_0297df22a88d_43 (xs : List Item) :
    check_0297df22a88d_43 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_0297df22a88d_43 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_0297df22a88d_43 (List.replicate 5 .no) = .clear := by decide
example : check_0297df22a88d_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_0297df22a88d_43 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第四十四条　业主委员会有下列情形之一，镇人民政府、街道办事处责令其改正但拒不改正，造成严重后果的，镇人民政府、街道办事处可以向业主大会提议罢免业主委员会全体委员，涉嫌违法行为的，应当向相关行政管理部门报告：
（一）不执行业主大会决定；
（二）业主自行管理期间存在安全生产、消防安全隐患；
（三）未按照规定组织召开业主大会会议；
（四）业主大会决定由业主委员会管理维修资金或者共有资金的，未按照规定筹集、使用、管理维修资金或者共有资金；
（五）挪用、侵占维修资金或者共有资金；
（六）违反法律、法规等规定，侵害业主合法权益的其他行为。
列举情形之一 · 「业主委员会有下列情形之一，镇人民政府、街道办事处责令其改正但拒不改正，造成严重后果的，镇人民政府、街道办事处可以向业主大会提议罢免业主委员会全体委员，涉嫌违法行为的，应当向相关行政管理部门报告：」
-/
def check_0297df22a88d_44 := review .alternative 6
theorem rule_0297df22a88d_44 (xs : List Item) :
    check_0297df22a88d_44 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_0297df22a88d_44 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_0297df22a88d_44 (List.replicate 6 .no) = .clear := by decide
example : check_0297df22a88d_44 (List.replicate 6 .unknown) = .pending := by decide
example : check_0297df22a88d_44 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第四十八条　物业管理委员会依法履行下列职责：
（一）负责筹备成立业主委员会；
（二）组织换届选举业主委员会；
（三）组织召开业主大会会议；
（四）根据业主大会的决议、决定，办理物业管理相关事务。
物业管理委员会应当接受镇人民政府、街道办事处与区房屋行政主管部门的指导和监督。
分项义务 · 「物业管理委员会依法履行下列职责：」
-/
def check_0297df22a88d_48 := review .obligation 4
theorem rule_0297df22a88d_48 (xs : List Item) :
    check_0297df22a88d_48 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0297df22a88d_48 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0297df22a88d_48 (List.replicate 4 .yes) = .clear := by decide
example : check_0297df22a88d_48 (List.replicate 4 .unknown) = .pending := by decide
example : check_0297df22a88d_48 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第五十七条　实施承接查验的物业，应当具备下列条件：
（一）通过规划条件核实，取得建设工程竣工验收、消防验收、环境保护验收等合格证明文件；
（二）供水、排水、供电、供气、通信、公共照明、有线电视等设施设备已按照规划设计要求建成，专有部分和共有部分的供水、供电、供气已安装经强制检定合格的独立计量器具，排水管网实现雨污分流，建设单位已依法办理排水手续；
（三）教育、养老、邮政、医疗卫生、文化体育、环境卫生、社区服务、生活垃圾分类投放和收运设施等公共服务设施已按照规划设计要求建成；
（四）道路、绿地和物业服务用房等公共配套设施已按照规划设计要求建成，并满足使用功能要求；
（五）电梯、二次供水、高压供电、消防设施、压力容器、电子监控系统等设施设备取得使用合格证书；
（六）物业使用、维护和管理的相关技术资料完整齐全；
（七）法律、法规等规定的其他条件。
分期开发建设的物业，建设单位和物业服务企业可以根据开发进度，对符合交付使用条件的物业分期承接查验。
分项义务 · 「实施承接查验的物业，应当具备下列条件：」
-/
def check_0297df22a88d_57 := review .obligation 7
theorem rule_0297df22a88d_57 (xs : List Item) :
    check_0297df22a88d_57 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0297df22a88d_57 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0297df22a88d_57 (List.replicate 7 .yes) = .clear := by decide
example : check_0297df22a88d_57 (List.replicate 7 .unknown) = .pending := by decide
example : check_0297df22a88d_57 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第六十五条　物业服务人包括物业服务企业和其他管理人。物业服务人应当遵守下列规定：
（一）按照物业服务合同约定和物业的使用性质，妥善维修、养护、清洁、绿化和经营管理物业服务区域内的业主共有部分，维护物业服务区域内的基本秩序，采取合理措施保护业主的人身、财产安全；
（二）接受业主的监督，并及时答复业主对物业服务情况提出的询问；对业主、物业使用人违反管理规约的行为进行劝阻、制止，并及时报告业主委员会或者物业管理委员会；
（三）对物业服务区域内违反公共秩序、环境卫生、装饰装修、消防安全、房屋安全、垃圾分类、噪声管理、排水管理、动物饲养、卫生防疫等法律、法规的行为，及时采取合理措施制止、向相关行政管理部门报告并协助处理；
（四）配合业主和相关单位做好供水、排水、供电、供气、通信、有线电视、新能源充电桩等相关设施设备的安装、维修、养护和改造工作，做好病媒生物预防控制；
（五）配合镇人民政府、街道办事处、居民委员会做好社会治理相关工作，配合行政管理部门及其委托单位的监督管理工作，接受相关行政管理部门、镇人民政府、街道办事处、居民委员会的指导和监督；
（六）法律、法规等规定的其他职责。
分项义务 · 「物业服务人应当遵守下列规定：」
-/
def check_0297df22a88d_65 := review .obligation 6
theorem rule_0297df22a88d_65 (xs : List Item) :
    check_0297df22a88d_65 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0297df22a88d_65 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0297df22a88d_65 (List.replicate 6 .yes) = .clear := by decide
example : check_0297df22a88d_65 (List.replicate 6 .unknown) = .pending := by decide
example : check_0297df22a88d_65 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第七十一条　物业服务费标准应当保持相对稳定。因物价变动、职工最低工资标准调整等原因，物业服务人需要调整物业服务费标准的，应当遵守下列规定：
（一）委托会计师事务所对上一年度物业项目经营情况进行审计，将审计报告在物业服务区域内显著位置公示三十日以上；
（二）制定调整收费标准的方案，调整方案包括拟调整收费标准的范围和理由，调整后的收费标准、服务内容和服务标准等事项，将调整方案在物业服务区域内显著位置公示三十日以上；
（三）调整方案应当由业主共同决定。
物业服务人违反前款规定的，不得调整物业服务费标准。物业服务人应当将调整物业服务费标准的事项和结果及时报告镇人民政府、街道办事处和居民委员会。
分项义务 · 「因物价变动、职工最低工资标准调整等原因，物业服务人需要调整物业服务费标准的，应当遵守下列规定：」
-/
def check_0297df22a88d_71 := review .obligation 3
theorem rule_0297df22a88d_71 (xs : List Item) :
    check_0297df22a88d_71 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0297df22a88d_71 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0297df22a88d_71 (List.replicate 3 .yes) = .clear := by decide
example : check_0297df22a88d_71 (List.replicate 3 .unknown) = .pending := by decide
example : check_0297df22a88d_71 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第八十六条　相关单位和个人应当维护物业服务区域内建筑物安全，保护共用部位、共用设施设备，维护良好的秩序和环境，不得有下列行为：
（一）损坏或者擅自停用公共消防设施和器材，妨碍公共疏散通道、消防车通道畅通，堵塞安全出口；
（二）未分类排放生活垃圾；
（三）违反法律、法规等规定饲养动物；
（四）擅自变动排水设施、雨污混接、污水直排等违法排水行为；
（五）法律、法规等规定和管理规约禁止的其他行为。
有本条第一款行为之一的，物业服务人、业主委员会有权依照法律、法规等规定以及管理规约、物业服务合同，要求行为人停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失；劝阻、制止无效的，物业服务人、业主委员会应当及时报告相关行政管理部门。相关行政管理部门应当依法及时处理，相关业主和物业使用人应当积极配合。
本条第一款行为侵害业主、物业使用人合法权益的，业主、物业使用人可以依法提起诉讼。业主委员会可以依据管理规约的约定或者业主大会的决定，对侵害业主共同利益的行为提起诉讼。
分项禁止 · 「相关单位和个人应当维护物业服务区域内建筑物安全，保护共用部位、共用设施设备，维护良好的秩序和环境，不得有下列行为：」
-/
def check_0297df22a88d_86 := review .prohibition 5
theorem rule_0297df22a88d_86 (xs : List Item) :
    check_0297df22a88d_86 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_0297df22a88d_86 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_0297df22a88d_86 (List.replicate 5 .no) = .clear := by decide
example : check_0297df22a88d_86 (List.replicate 5 .unknown) = .pending := by decide
example : check_0297df22a88d_86 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文
第三条　本条例适用于本市行政区域内生态公益林的规划、建设、保护和管理等活动。
地域和事项 · 「本条例适用于本市行政区域内生态公益林的规划、建设、保护和管理等活动。」
-/
def domain_94541b94951b_3 : Domain := ⟨"广东省", "广州市", "生态公益林的规划、建设、保护和管理等活动", false⟩
def check_94541b94951b_3 := route domain_94541b94951b_3
theorem rule_94541b94951b_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_94541b94951b_3 p c fact other = .included ↔ territory domain_94541b94951b_3 p c ∧
    fact domain_94541b94951b_3.subject = .yes ∧ (domain_94541b94951b_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_94541b94951b_3 p c fact other
example : check_94541b94951b_3 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_94541b94951b_3 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_94541b94951b_3 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文
第九条　生态公益林规划应当包括下列内容：
（一）规划指导思想、原则、目标；
（二）建设条件分析与评价；
（三）建设总体布局；
（四）分区或分项规划；
（五）环境影响评价；
（六）投资概算与资金筹措；
（七）效益分析与综合评价；
（八）建设进度安排；
（九）规划实施保障措施。
分项义务 · 「生态公益林规划应当包括下列内容：」
-/
def check_94541b94951b_9 := review .obligation 9
theorem rule_94541b94951b_9 (xs : List Item) :
    check_94541b94951b_9 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_94541b94951b_9 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_94541b94951b_9 (List.replicate 9 .yes) = .clear := by decide
example : check_94541b94951b_9 (List.replicate 9 .unknown) = .pending := by decide
example : check_94541b94951b_9 (List.replicate 8 .no) = .wrongCount := by decide

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文
第十九条　生态公益林管护单位应当履行下列职责：
（一）根据生态公益林的分布特点、保护等级和管护难易程度，划定管护责任区；
（二）按照管护面积每一千至三千亩设置一人的标准配备专职护林员，并建立健全专职护林员的业务培训、指导、监督、管理、考核和奖励制度；
（三）宣传林业以及生态公益林管理相关政策法规、森林消防等知识，维护生态公益林标志牌、监测仪器等护林设施以及森林消防标志和设施；
（四）建立防火责任制，划定防火责任区，确定防火责任人，配备防火设施和设备，制止野外违法用火，协助做好重点防火对象的登记和监控，发现火情及时报告；
（五）协助开展造林、抚育、改造和林业有害生物防治等工作；
（六）制止违法采伐、狩猎、建坟、开垦、采石、采砂、采土、损害树木等破坏森林资源的行为并及时向相关部门报告；
（七）履行市、区林业行政主管部门规定的其他职责。
生态公益林管护单位可以将生态公益林的日常养护及其他专业性工作，委托当地集体经济组织或者专业机构承担，签订书面委托合同，并履行监管职责。
分项义务 · 「生态公益林管护单位应当履行下列职责：」
-/
def check_94541b94951b_19 := review .obligation 7
theorem rule_94541b94951b_19 (xs : List Item) :
    check_94541b94951b_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_94541b94951b_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_94541b94951b_19 (List.replicate 7 .yes) = .clear := by decide
example : check_94541b94951b_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_94541b94951b_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文
第二条　本条例适用于本市行政区域内生态环境保护及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内生态环境保护及其相关活动。」
-/
def domain_369481497de3_2 : Domain := ⟨"广东省", "广州市", "生态环境保护及其相关活动", false⟩
def check_369481497de3_2 := route domain_369481497de3_2
theorem rule_369481497de3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_369481497de3_2 p c fact other = .included ↔ territory domain_369481497de3_2 p c ∧
    fact domain_369481497de3_2.subject = .yes ∧ (domain_369481497de3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_369481497de3_2 p c fact other
example : check_369481497de3_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_369481497de3_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_369481497de3_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文
第五十三条　本市推行生态环境保护协议制度。有下列情形之一的，生态环境主管部门可以与排污单位签订生态环境保护协议，明确污染物排放要求以及相应的权利和义务：
（一）生态环境主管部门根据生态环境治理要求，对排污单位提出严于法律、法规和国家、地方有关标准或者排污许可证规定的排放要求的；
（二）排污单位主动提出削减污染物排放要求的；
（三）双方约定的其他情形。
排污单位与生态环境主管部门签订生态环境保护协议并履行约定，实现生态环境保护目标的，应当在环境信用评价中给予加分。
列举情形之一 · 「有下列情形之一的，生态环境主管部门可以与排污单位签订生态环境保护协议，明确污染物排放要求以及相应的权利和义务：」
-/
def check_369481497de3_53 := review .alternative 3
theorem rule_369481497de3_53 (xs : List Item) :
    check_369481497de3_53 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_369481497de3_53 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_369481497de3_53 (List.replicate 3 .no) = .clear := by decide
example : check_369481497de3_53 (List.replicate 3 .unknown) = .pending := by decide
example : check_369481497de3_53 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文
第十五条　生活垃圾分类管理实行管理责任人制度。生活垃圾分类管理责任人按照《广东省城乡生活垃圾处理条例》的相关规定确定。
生活垃圾分类管理责任人应当遵守下列规定：
（一）建立责任区生活垃圾分类投放日常管理制度，并公告不同类别的生活垃圾的投放时间、地点、方式等；
（二）开展生活垃圾分类知识宣传，指导生活垃圾投放人分类投放，并向生活垃圾投放人派发或者在生活垃圾投放点的显著位置张贴宣传生活垃圾分类标准、指南、方法的图文资料；
（三）监督责任区生活垃圾分类投放，对单位或者个人不符合生活垃圾分类投放要求的行为，要求其改正；拒不改正的，应当报告所在地的区城市管理行政主管部门处理；
（四）制止混合已分类投放的生活垃圾的行为；
（五）除可回收物可以直接交售外，有害垃圾、餐厨垃圾和其他垃圾应当移交给有经营权的生活垃圾分类收集单位；
（六）建立生活垃圾分类投放管理台账，记录责任区内产生的生活垃圾类别、数量、去向等情况，并于每月十日前向所在地的镇人民政府、街道办事处报送上月的台账。
分项义务 · 「生活垃圾分类管理责任人应当遵守下列规定：」
-/
def check_b0306e9adc9d_15 := review .obligation 6
theorem rule_b0306e9adc9d_15 (xs : List Item) :
    check_b0306e9adc9d_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b0306e9adc9d_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b0306e9adc9d_15 (List.replicate 6 .yes) = .clear := by decide
example : check_b0306e9adc9d_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_b0306e9adc9d_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文
第三十二条　从事生活垃圾分类处置的单位应当遵守下列规定：
（一）对场（厂）区道路、厂房和垃圾处置设施设备及其辅助设施设备进行定期保养和维护，确保设施设备安全运行，并将年度检修计划报送城市管理行政主管部门备案；
（二）健全安全管理制度，配备安全设施，制定安全应急预案，确保处置设施安全稳定运行；
（三）配备污染物治理设施并保持其正常运行，按照规定及时处理废水、废气、废渣、噪声等，防止对周边环境造成污染；
（四）制定环境监测计划并进行环境监测，委托具有相应检测资质的单位进行环境检测，定期向所在地的区城市管理行政主管部门和生态环境行政管理部门报告监测结果；
（五）在处置设施运营场所安装污染物排放在线监测系统，并保持在线监测系统与城市管理行政主管部门、生态环境行政管理部门的监管系统互联互通；
（六）实时监测污染物的排放情况，实时公开排放的主要污染物的名称、排放方式、排放浓度和总量、超标排放情况，定期公开生活垃圾处置设施的运行情况等；
（七）资源化利用餐饮垃圾和废弃食用油脂形成的产品应当符合质量标准；
（八）建立管理台账，记录每日接收、处置生活垃圾的数量、类别，处置过程中排放的废渣、废水等废弃物，以及餐饮垃圾和废弃食用油脂资源化利用形成的产品质量检验报告、出厂销售流向等情况，并于每月十日前向所在地的区城市管理行政主管部门报送上月的台账；
（九）不得擅自停业、歇业；确需停业、歇业的，应当提前半年向市城市管理行政主管部门提交书面报告，经依法核准后方可停业、歇业；
（十）国家、省、市的其他有关规定。
分项义务 · 「从事生活垃圾分类处置的单位应当遵守下列规定：」
-/
def check_b0306e9adc9d_32 := review .obligation 10
theorem rule_b0306e9adc9d_32 (xs : List Item) :
    check_b0306e9adc9d_32 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_b0306e9adc9d_32 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_b0306e9adc9d_32 (List.replicate 10 .yes) = .clear := by decide
example : check_b0306e9adc9d_32 (List.replicate 10 .unknown) = .pending := by decide
example : check_b0306e9adc9d_32 (List.replicate 9 .no) = .wrongCount := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文
第二十六条　肉菜市场开办者应当履行下列义务：
（一）不得允许未取得营业执照的生猪产品经营者在市场内经营生猪产品；
（二）不得允许生猪产品经营者在市场内经营本条例第二十二条第二款所列的生猪产品；
（三）对市场内所经营生猪产品的来源、数量、品种进行登记；
（四）对市场内生猪产品的经营情况进行检查，制止违法销售生猪产品的行为，并及时向生猪屠宰和生猪产品流通行政主管部门报告；
（五）在市场显著位置设置公示牌，对有关部门认定的在市场内经营非法生猪产品的经营者予以公布。
超市内有领取营业执照独立经营生猪产品的经营者的，超市经营者应当遵守前款规定。
分项义务 · 「肉菜市场开办者应当履行下列义务：」
-/
def check_03f283a6cda7_26 := review .obligation 5
theorem rule_03f283a6cda7_26 (xs : List Item) :
    check_03f283a6cda7_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_03f283a6cda7_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_03f283a6cda7_26 (List.replicate 5 .yes) = .clear := by decide
example : check_03f283a6cda7_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_03f283a6cda7_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文
第二十八条　生猪必须在依法开办的生猪批发市场进行交易，或者直接送屠宰厂（场）屠宰。禁止场外交易。
生猪批发市场开办者应当履行下列义务：
（一）不得允许未取得营业执照的生猪经营者在市场内经营；
（二）不得允许生猪经营者在市场内经营死猪或者没有检疫合格证明的生猪；
（三）对市场内所经营生猪的来源、数量、品种、销售去向以及检疫合格证明的主要内容进行登记；
（四）对市场内生猪经营情况进行检查，制止违法经营生猪的行为，并及时向生猪屠宰和生猪产品流通行政主管部门报告；
（五）在市场显著位置设置公示牌，对有关部门认定的在市场内非法经营生猪的经营者予以公布。
生猪经营者应当建立台账，如实记录由其批发经营的生猪的来源、数量、品种、销售去向以及检疫合格证明的主要内容。生猪批发市场的开办者应当在每月5日前，统一将上月登记的有关信息，如实告知所在地的区生猪屠宰和生猪产品流通行政主管部门或者其派出机构。
分项义务 · 「生猪批发市场开办者应当履行下列义务：」
-/
def check_03f283a6cda7_28 := review .obligation 5
theorem rule_03f283a6cda7_28 (xs : List Item) :
    check_03f283a6cda7_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_03f283a6cda7_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_03f283a6cda7_28 (List.replicate 5 .yes) = .clear := by decide
example : check_03f283a6cda7_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_03f283a6cda7_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文
第二十六条　白云山风景名胜区内，任何单位和个人应当保护风景名胜区的景物、水体、林草植被、野生动物和各项设施，不得实施下列行为：
（一）损坏景观景物和游览、服务、公共交通设施以及其他公共设施；
（二）放养或圈养除旅游观赏和资源保护需要外的禽畜；
（三）攀、折、钉、拴树、竹，践踏、采摘花草；
（四）吸烟、随地丢弃烟头，焚烧垃圾或者在指定地点外烧烤、焚香、生火；
（五）随地吐痰、便溺，随意抛弃瓜果皮核、纸屑及其他生活垃圾；
（六）捕捉、捕杀或伤害鸟和其他野生动物；
（七）在景物和设施上涂污、刻画；
（八）在湖泊、水库、山塘及其他蓄水设施内游泳；
（九）占道经营；
（十）其他损坏景物、公共设施和自然环境的行为。
分项禁止 · 「白云山风景名胜区内，任何单位和个人应当保护风景名胜区的景物、水体、林草植被、野生动物和各项设施，不得实施下列行为：」
-/
def check_3eb914793bf4_26 := review .prohibition 10
theorem rule_3eb914793bf4_26 (xs : List Item) :
    check_3eb914793bf4_26 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_3eb914793bf4_26 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_3eb914793bf4_26 (List.replicate 10 .no) = .clear := by decide
example : check_3eb914793bf4_26 (List.replicate 10 .unknown) = .pending := by decide
example : check_3eb914793bf4_26 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第二条　本条例适用于本市行政区域内社会医疗保险的参保、服务及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内社会医疗保险的参保、服务及其监督管理等活动。」
-/
def domain_c44b958f285e_2 : Domain := ⟨"广东省", "广州市", "社会医疗保险的参保、服务及其监督管理等活动", false⟩
def check_c44b958f285e_2 := route domain_c44b958f285e_2
theorem rule_c44b958f285e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c44b958f285e_2 p c fact other = .included ↔ territory domain_c44b958f285e_2 p c ∧
    fact domain_c44b958f285e_2.subject = .yes ∧ (domain_c44b958f285e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c44b958f285e_2 p c fact other
example : check_c44b958f285e_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_c44b958f285e_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c44b958f285e_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第十三条　参保人员就医发生的医疗费用，由社会医疗保险基金和个人按照规定的比例共同分担。
前款规定的由社会医疗保险基金支付参保人员的医疗费用范围，应当符合下列规定：
（一）国家和省关于基本医疗保险用药范围、诊疗项目范围、医疗服务设施范围和支付标准的规定；
（二）本市根据国家、省有关规定制定的医疗服务设施范围和支付标准的规定；
（三）社会医疗保险法律、法规的有关规定。
分项义务 · 「前款规定的由社会医疗保险基金支付参保人员的医疗费用范围，应当符合下列规定：」
-/
def check_c44b958f285e_13 := review .obligation 3
theorem rule_c44b958f285e_13 (xs : List Item) :
    check_c44b958f285e_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c44b958f285e_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c44b958f285e_13 (List.replicate 3 .yes) = .clear := by decide
example : check_c44b958f285e_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_c44b958f285e_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文
第二条　本条例适用于本市行政区域内开展的社会工作服务及相关的监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内开展的社会工作服务及相关的监督管理活动。」
-/
def domain_6b7cfa451e48_2 : Domain := ⟨"广东省", "广州市", "开展的社会工作服务及相关的监督管理活动", false⟩
def check_6b7cfa451e48_2 := route domain_6b7cfa451e48_2
theorem rule_6b7cfa451e48_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b7cfa451e48_2 p c fact other = .included ↔ territory domain_6b7cfa451e48_2 p c ∧
    fact domain_6b7cfa451e48_2.subject = .yes ∧ (domain_6b7cfa451e48_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b7cfa451e48_2 p c fact other
example : check_6b7cfa451e48_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_6b7cfa451e48_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b7cfa451e48_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文
第二条　本条例适用于本市行政区域内开展科学技术普及的活动。
地域和事项 · 「本条例适用于本市行政区域内开展科学技术普及的活动。」
-/
def domain_4b067e99f7ea_2 : Domain := ⟨"广东省", "广州市", "开展科学技术普及的活动", false⟩
def check_4b067e99f7ea_2 := route domain_4b067e99f7ea_2
theorem rule_4b067e99f7ea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b067e99f7ea_2 p c fact other = .included ↔ territory domain_4b067e99f7ea_2 p c ∧
    fact domain_4b067e99f7ea_2.subject = .yes ∧ (domain_4b067e99f7ea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b067e99f7ea_2 p c fact other
example : check_4b067e99f7ea_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_4b067e99f7ea_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b067e99f7ea_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文
第二条　本条例适用于本市行政区域内科技创新活动。
地域和事项 · 「本条例适用于本市行政区域内科技创新活动。」
-/
def domain_ff3556877d73_2 : Domain := ⟨"广东省", "广州市", "科技创新活动", false⟩
def check_ff3556877d73_2 := route domain_ff3556877d73_2
theorem rule_ff3556877d73_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff3556877d73_2 p c fact other = .included ↔ territory domain_ff3556877d73_2 p c ∧
    fact domain_ff3556877d73_2.subject = .yes ∧ (domain_ff3556877d73_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff3556877d73_2 p c fact other
example : check_ff3556877d73_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_ff3556877d73_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff3556877d73_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文
第八十三条　项目主管部门应当建立科技项目立项审查、评审结果公开制度以及评审专家的遴选、回避、问责制度。
科技项目可以按照项目组织需要，实行专家评审、专家咨询、以赛代评、以投代评等方式与行政决策相结合的立项审查制度。专家评审、咨询意见应当作为科技项目立项的重要参考依据。
评审人员应当遵守相关法律法规，按照公平竞争和诚实信用的原则开展评审、验收、评估、鉴定活动，不得有下列行为：
（一）提供虚假的评审结果或者鉴定结论；
（二）泄露申报单位的商业秘密或者技术秘密；
（三）串通申报单位获取非法利益；
（四）其他损害国家利益和社会公共利益的行为。
评审人员违反前款规定的，由相关行政管理部门记入科研诚信档案，并在五年内不得参与财政资助的科技成果和科技项目评审、验收、评估、鉴定等工作。
分项禁止 · 「评审人员应当遵守相关法律法规，按照公平竞争和诚实信用的原则开展评审、验收、评估、鉴定活动，不得有下列行为：」
-/
def check_ff3556877d73_83 := review .prohibition 4
theorem rule_ff3556877d73_83 (xs : List Item) :
    check_ff3556877d73_83 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_ff3556877d73_83 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_ff3556877d73_83 (List.replicate 4 .no) = .clear := by decide
example : check_ff3556877d73_83 (List.replicate 4 .unknown) = .pending := by decide
example : check_ff3556877d73_83 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广州市绣花式城市治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
原文
第二条　本规定适用于本市行政区域内绣花式城市治理及其相关活动。
本规定所称绣花式城市治理，是指以绣花般的细心、耐心、巧心，在城市规划、建设、管理、服务、安全、环境等领域和环节，落实精细化治理的理念和要求，精准有效地解决人民群众最关心最直接最现实的急难愁盼问题，推动城市品质和人民生活品质综合提升。
推进绣花式城市治理工作应当坚持问题导向，实行计划年度化、任务清单化、落实责任化、监督制度化、奖惩公开化。
地域和事项 · 「本规定适用于本市行政区域内绣花式城市治理及其相关活动。」
-/
def domain_7daeeaac5c0a_2 : Domain := ⟨"广东省", "广州市", "绣花式城市治理及其相关活动", false⟩
def check_7daeeaac5c0a_2 := route domain_7daeeaac5c0a_2
theorem rule_7daeeaac5c0a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7daeeaac5c0a_2 p c fact other = .included ↔ territory domain_7daeeaac5c0a_2 p c ∧
    fact domain_7daeeaac5c0a_2.subject = .yes ∧ (domain_7daeeaac5c0a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7daeeaac5c0a_2 p c fact other
example : check_7daeeaac5c0a_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_7daeeaac5c0a_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7daeeaac5c0a_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第二条　本条例适用于本市行政区域内绿化的规划、建设、保护和管理活动。
地域和事项 · 「本条例适用于本市行政区域内绿化的规划、建设、保护和管理活动。」
-/
def domain_68e198947cb1_2 : Domain := ⟨"广东省", "广州市", "绿化的规划、建设、保护和管理活动", false⟩
def check_68e198947cb1_2 := route domain_68e198947cb1_2
theorem rule_68e198947cb1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68e198947cb1_2 p c fact other = .included ↔ territory domain_68e198947cb1_2 p c ∧
    fact domain_68e198947cb1_2.subject = .yes ∧ (domain_68e198947cb1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_68e198947cb1_2 p c fact other
example : check_68e198947cb1_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_68e198947cb1_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68e198947cb1_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第二条　本规定适用于本市行政区域内非机动车和摩托车的通行、生产、销售以及相关管理活动。
地域和事项 · 「本规定适用于本市行政区域内非机动车和摩托车的通行、生产、销售以及相关管理活动。」
-/
def domain_670724c0a563_2 : Domain := ⟨"广东省", "广州市", "非机动车和摩托车的通行、生产、销售以及相关管理活动", false⟩
def check_670724c0a563_2 := route domain_670724c0a563_2
theorem rule_670724c0a563_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_670724c0a563_2 p c fact other = .included ↔ territory domain_670724c0a563_2 p c ∧
    fact domain_670724c0a563_2.subject = .yes ∧ (domain_670724c0a563_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_670724c0a563_2 p c fact other
example : check_670724c0a563_2 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_670724c0a563_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_670724c0a563_2 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第八条　驾驶非机动车上道路行驶，应当遵守下列规定：
（一）在非机动车道内行驶；在没有划设非机动车道的道路上，自行车在车行道右侧边缘线向左一点五米的范围内行驶，人力三轮车、残疾人机动轮椅车在车行道右侧边缘线向左二点二米的范围内行驶；
（二）不得驶入机动车道，但法定可以借道行驶的情况除外；
（三）不得驶入高速公路、城市快速路、内环路、过江隧道以及其他禁止非机动车通行的区域；
（四）行经人行横道时，减速行驶，遇行人正在通过人行横道的，停车让行；行经没有交通信号的道路时，遇行人横过道路的，应当避让；
（五）转弯前减速慢行，伸手示意，有转向灯的开启转向灯；超越前车时不得妨碍被超越的车辆行驶；
（六）不得实施其他影响安全行驶的行为；
（七）道路交通安全法律、法规的其他通行规定。
分项义务 · 「驾驶非机动车上道路行驶，应当遵守下列规定：」
-/
def check_670724c0a563_8 := review .obligation 7
theorem rule_670724c0a563_8 (xs : List Item) :
    check_670724c0a563_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_670724c0a563_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_670724c0a563_8 (List.replicate 7 .yes) = .clear := by decide
example : check_670724c0a563_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_670724c0a563_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第十七条　非机动车和摩托车的所有人和驾驶人不得实施下列行为：
（一）遇国家机关工作人员依法检查时，拒不停车或者弃车逃避；
（二）在车上安装锐利器物或者可能造成人身伤害的其他装置，阻碍国家机关工作人员依法检查；
（三）以其他方式逃避、阻碍国家机关工作人员依法执行职务。
分项禁止 · 「非机动车和摩托车的所有人和驾驶人不得实施下列行为：」
-/
def check_670724c0a563_17 := review .prohibition 3
theorem rule_670724c0a563_17 (xs : List Item) :
    check_670724c0a563_17 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_670724c0a563_17 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_670724c0a563_17 (List.replicate 3 .no) = .clear := by decide
example : check_670724c0a563_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_670724c0a563_17 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文
第三条　本条例适用于本市行政区域内的预防职务犯罪工作。
地域和事项 · 「本条例适用于本市行政区域内的预防职务犯罪工作。」
-/
def domain_d5f65e098446_3 : Domain := ⟨"广东省", "广州市", "的预防职务犯罪工作", false⟩
def check_d5f65e098446_3 := route domain_d5f65e098446_3
theorem rule_d5f65e098446_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5f65e098446_3 p c fact other = .included ↔ territory domain_d5f65e098446_3 p c ∧
    fact domain_d5f65e098446_3.subject = .yes ∧ (domain_d5f65e098446_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5f65e098446_3 p c fact other
example : check_d5f65e098446_3 "广东省" "广州市" (fun _ => .yes) .no = .included := by decide
example : check_d5f65e098446_3 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5f65e098446_3 "广东省" "广州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文
第六条　开发区设立管理委员会（以下简称管委会），代表市人民政府行使市一级管理权限，负责开发区的规划、建设、发展、管理和服务等工作，并组织实施本条例。
管委会应当依法履行下列职责：
（一）制定和公布开发区行政规范性文件；
（二）编制和实施开发区总体发展规划和各类专项规划；
（三）组织编制开发区国土空间规划，审批详细规划；
（四）对开发区的土地利用实施管理；
（五）负责开发区的产业发展、科技创新、知识产权、招商引资、经济统计和企业服务等工作；
（六）负责开发区的财政、国有资产管理、自然资源、住房和城乡建设、人力资源和社会保障、安全监管等综合管理工作；
（七）国家、省、市依法赋予的其他职责。
管委会及其下设机构可以依托所在地的区人民政府及其有关部门以合署办公等方式实施行政管理。
分项义务 · 「管委会应当依法履行下列职责：」
-/
def check_fcb849798720_6 := review .obligation 7
theorem rule_fcb849798720_6 (xs : List Item) :
    check_fcb849798720_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fcb849798720_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fcb849798720_6 (List.replicate 7 .yes) = .clear := by decide
example : check_fcb849798720_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_fcb849798720_6 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
