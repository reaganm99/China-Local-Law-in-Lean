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

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文
第三条　本条例适用于本市行政区域内经苏州市人民政府核定公布的苏州园林以及苏州园林遗址。
地域和事项 · 「本条例适用于本市行政区域内经苏州市人民政府核定公布的苏州园林以及苏州园林遗址。」
-/
def domain_86ca08137400_3 : Domain := ⟨"江苏省", "苏州市", "经苏州市人民政府核定公布的苏州园林以及苏州园林遗址", false⟩
def check_86ca08137400_3 := route domain_86ca08137400_3
theorem rule_86ca08137400_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_86ca08137400_3 p c fact other = .included ↔ territory domain_86ca08137400_3 p c ∧
    fact domain_86ca08137400_3.subject = .yes ∧ (domain_86ca08137400_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_86ca08137400_3 p c fact other
example : check_86ca08137400_3 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_86ca08137400_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_86ca08137400_3 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文
第十三条　园林保护范围内应当遵守下列规定：
（一）不得改变园林原有布局，保持山石水体原貌；
（二）不得任意改建、拆除原有建筑设施，不得擅自新建建筑物、构筑物；
（三）组织的展览、游园活动必须与园林的整体风貌相协调，不得任意设置摊点；
（四）不得擅自设置广告；
（五）城市公用管线不得穿越园林。
分项义务 · 「园林保护范围内应当遵守下列规定：」
-/
def check_86ca08137400_13 := review .obligation 5
theorem rule_86ca08137400_13 (xs : List Item) :
    check_86ca08137400_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_86ca08137400_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_86ca08137400_13 (List.replicate 5 .yes) = .clear := by decide
example : check_86ca08137400_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_86ca08137400_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文
第十四条　园林建设控制地带内应当遵守下列规定：
（一）城市规划行政主管部门在审批建设项目及其设计方案前，应当征求园林主管部门的意见；
（二）禁止搭靠园林建筑设施新建建筑物、构筑物；
（三）新建建筑物、构筑物的形式、高度、体量、色调等必须与园林整体景观相协调，保证视觉空间控制带的畅通和借景效果不受影响；
（四）凡与园林整体景观不协调或者危及园林安全的建筑物、构筑物等，应予整治；
（五）建设施工不得从事危及园林的活动，不得对园林造成损害；
（六）不得超过环境排放标准排放烟尘、有毒有害气体和噪声，不得向园林内排放、渗透污水和倾倒固体废物；
（七）在对公众开放的园林门口五十米范围内设置商业服务网点、户外广告等设施，有关审批机关在审批前，应当征求园林主管部门的意见。
分项义务 · 「园林建设控制地带内应当遵守下列规定：」
-/
def check_86ca08137400_14 := review .obligation 7
theorem rule_86ca08137400_14 (xs : List Item) :
    check_86ca08137400_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_86ca08137400_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_86ca08137400_14 (List.replicate 7 .yes) = .clear := by decide
example : check_86ca08137400_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_86ca08137400_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文
第十五条　具有历史文献记载、文化艺术价值和残存遗迹的苏州园林遗址的保护和管理应当遵守下列规定：
（一）经考证、确认后建立档案，由苏州市人民政府挂牌公布；
（二）划定保护区域；
（三）园林主管部门应与遗址所有者、使用者签订保护责任书，落实保护措施；
（四）不得损害，不得擅自改建、拆除或迁移。
分项义务 · 「具有历史文献记载、文化艺术价值和残存遗迹的苏州园林遗址的保护和管理应当遵守下列规定：」
-/
def check_86ca08137400_15 := review .obligation 4
theorem rule_86ca08137400_15 (xs : List Item) :
    check_86ca08137400_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_86ca08137400_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_86ca08137400_15 (List.replicate 4 .yes) = .clear := by decide
example : check_86ca08137400_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_86ca08137400_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文
第十六条　苏州园林的维修应当遵守下列规定：
（一）谁使用，谁维修；
（二）重大修缮项目的设计、施工方案应报园林主管部门审查；
（三）园林主管部门应对施工单位资质进行审查，对施工质量进行监督。
分项义务 · 「苏州园林的维修应当遵守下列规定：」
-/
def check_86ca08137400_16 := review .obligation 3
theorem rule_86ca08137400_16 (xs : List Item) :
    check_86ca08137400_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_86ca08137400_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_86ca08137400_16 (List.replicate 3 .yes) = .clear := by decide
example : check_86ca08137400_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_86ca08137400_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文
第二十九条　历史城区文物保护单位、古建筑、传统民居中的公有住房承租人应当按照租赁协议承担相应的保护责任，并不得有下列行为：
（一）损毁、破坏房屋；
（二）擅自改建、扩建房屋；
（三）不配合所有权人修缮房屋；
（四）擅自将房屋转租他人；
（五）擅自改变房屋用途；
（六）利用房屋进行非法活动。
住房和城乡建设、文化（文物）等主管部门应当加强对历史城区文物保护单位、古建筑、传统民居中的公有住房所有权人、承租人的监督，督促其履行租赁协议和相应的保护责任。
分项禁止 · 「历史城区文物保护单位、古建筑、传统民居中的公有住房承租人应当按照租赁协议承担相应的保护责任，并不得有下列行为：」
-/
def check_f0485f73fb01_29 := review .prohibition 6
theorem rule_f0485f73fb01_29 (xs : List Item) :
    check_f0485f73fb01_29 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_f0485f73fb01_29 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_f0485f73fb01_29 (List.replicate 6 .no) = .clear := by decide
example : check_f0485f73fb01_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_f0485f73fb01_29 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文
第二条　本条例适用于本市行政区域内的企业、事业单位和其他组织及其具有中专以上学历或者初级以上职称的在职专业技术人员。
地域和事项 · 「本条例适用于本市行政区域内的企业、事业单位和其他组织及其具有中专以上学历或者初级以上职称的在职专业技术人员。」
-/
def domain_2a212e78adea_2 : Domain := ⟨"江苏省", "苏州市", "的企业、事业单位和其他组织及其具有中专以上学历或者初级以上职称的在职专业技术人员", false⟩
def check_2a212e78adea_2 := route domain_2a212e78adea_2
theorem rule_2a212e78adea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2a212e78adea_2 p c fact other = .included ↔ territory domain_2a212e78adea_2 p c ∧
    fact domain_2a212e78adea_2.subject = .yes ∧ (domain_2a212e78adea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2a212e78adea_2 p c fact other
example : check_2a212e78adea_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_2a212e78adea_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2a212e78adea_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文
第十二条　专业技术人员所在单位应当履行下列职责：
（一）制定和实施本单位继续教育计划；
（二）保证专业技术人员学习的时间、经费和其他必要条件；
（三）组织专业技术人员参加相关专业和公共科目的学习培训；
（四）对专业技术人员接受继续教育的情况进行检查和登记。
分项义务 · 「专业技术人员所在单位应当履行下列职责：」
-/
def check_2a212e78adea_12 := review .obligation 4
theorem rule_2a212e78adea_12 (xs : List Item) :
    check_2a212e78adea_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2a212e78adea_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2a212e78adea_12 (List.replicate 4 .yes) = .clear := by decide
example : check_2a212e78adea_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_2a212e78adea_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文
第十三条　专业技术人员有依法接受继续教育的权利，并应当履行下列义务：
（一）遵守继续教育的有关规定；
（二）服从所在单位的学习安排，接受检查、考核；
（三）与所在单位签订继续教育服务合同的，应当履行合同的约定；
（四）主动利用业余时间安排自学，积极参加相关专业和公共科目的学习培训。
分项义务 · 「专业技术人员有依法接受继续教育的权利，并应当履行下列义务：」
-/
def check_2a212e78adea_13 := review .obligation 4
theorem rule_2a212e78adea_13 (xs : List Item) :
    check_2a212e78adea_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2a212e78adea_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2a212e78adea_13 (List.replicate 4 .yes) = .clear := by decide
example : check_2a212e78adea_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_2a212e78adea_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文
第二条　本市行政区域内的中小学校（以下简称学校）在教育教学活动期间或者负有管理责任的范围内中小学生（以下简称学生）人身伤害事故（以下简称伤害事故）的预防与处理，适用本条例。
地域和事项 · 「本市行政区域内的中小学校（以下简称学校）在教育教学活动期间或者负有管理责任的范围内中小学生（以下简称学生）人身伤害事故（以下简称伤害事故）的预防与处理，适用本条例。」
-/
def domain_a34320c337fa_2 : Domain := ⟨"江苏省", "苏州市", "的中小学校（以下简称学校）在教育教学活动期间或者负有管理责任的范围内中小学生（以下简称学生）人身伤害事故（以下简称伤害事故）的预防与处理", false⟩
def check_a34320c337fa_2 := route domain_a34320c337fa_2
theorem rule_a34320c337fa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a34320c337fa_2 p c fact other = .included ↔ territory domain_a34320c337fa_2 p c ∧
    fact domain_a34320c337fa_2.subject = .yes ∧ (domain_a34320c337fa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a34320c337fa_2 p c fact other
example : check_a34320c337fa_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_a34320c337fa_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a34320c337fa_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文
第二条　本市行政区域内中小学生心理健康促进工作以及相关活动，适用本条例。
本条例所称中小学生（以下简称学生）是指普通中小学、中等职业学校（含技工学校）、特殊教育学校、专门学校的学生。
地域和事项 · 「本市行政区域内中小学生心理健康促进工作以及相关活动，适用本条例。」
-/
def domain_fc0418839e1d_2 : Domain := ⟨"江苏省", "苏州市", "中小学生心理健康促进工作以及相关活动", false⟩
def check_fc0418839e1d_2 := route domain_fc0418839e1d_2
theorem rule_fc0418839e1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc0418839e1d_2 p c fact other = .included ↔ territory domain_fc0418839e1d_2 p c ∧
    fact domain_fc0418839e1d_2.subject = .yes ∧ (domain_fc0418839e1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc0418839e1d_2 p c fact other
example : check_fc0418839e1d_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_fc0418839e1d_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc0418839e1d_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文
第六条　镇人民政府负责组织实施本辖区的乡村建设工作，履行下列职责：
（一）编制村庄规划并组织实施；
（二）宅基地审批和监督管理；
（三）依法开展农村住房建设质量安全的监督管理；
（四）乡村风貌动态巡查和管理工作；
（五）开展农村人居环境整治活动；
（六）按照职责分工负责基础设施和公共服务设施的建设和日常管理，依法对负有基础设施和公共服务设施维护管理责任的单位进行指导、监督；
（七）法律、法规规定的其他职责。
分项义务 · 「镇人民政府负责组织实施本辖区的乡村建设工作，履行下列职责：」
-/
def check_c2dd2bc45fb5_6 := review .obligation 7
theorem rule_c2dd2bc45fb5_6 (xs : List Item) :
    check_c2dd2bc45fb5_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c2dd2bc45fb5_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c2dd2bc45fb5_6 (List.replicate 7 .yes) = .clear := by decide
example : check_c2dd2bc45fb5_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_c2dd2bc45fb5_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文
第二条　本市行政区域内人工智能产业发展和应用促进的相关活动，适用本条例。
本条例所称人工智能，是指研究、开发用于模拟、延伸和扩展人的智能的理论、方法、技术及应用系统。
地域和事项 · 「本市行政区域内人工智能产业发展和应用促进的相关活动，适用本条例。」
-/
def domain_0bcad175eeac_2 : Domain := ⟨"江苏省", "苏州市", "人工智能产业发展和应用促进的相关活动", false⟩
def check_0bcad175eeac_2 := route domain_0bcad175eeac_2
theorem rule_0bcad175eeac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0bcad175eeac_2 p c fact other = .included ↔ territory domain_0bcad175eeac_2 p c ∧
    fact domain_0bcad175eeac_2.subject = .yes ∧ (domain_0bcad175eeac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0bcad175eeac_2 p c fact other
example : check_0bcad175eeac_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_0bcad175eeac_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0bcad175eeac_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文
第十六条　法律、法规实施机关有下列行为之一的，常务委员会责令其限期改正，并可以建议有关机关依照管理权限对有关责任人员给予批评或者行政处分：
（一）推拖、拒绝或者妨碍执法检查的；
（二）隐瞒真实情况或者故意提供虚假情况的；
（三）阻挠反映情况或者对反映情况者打击报复的；
（四）不执行常务委员会有关决议、决定的；
（五）不办理或者无正当理由拖延办理常务委员会审议意见和执法检查报告提出的处理意见，又不报告说明的。
对由人民代表大会选举或者常务委员会任命的人员，有前款行为之一且情节严重的，可以依法罢免或者撤销其职务。
列举情形之一 · 「法律、法规实施机关有下列行为之一的，常务委员会责令其限期改正，并可以建议有关机关依照管理权限对有关责任人员给予批评或者行政处分：」
-/
def check_b3983d5759e7_16 := review .alternative 5
theorem rule_b3983d5759e7_16 (xs : List Item) :
    check_b3983d5759e7_16 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b3983d5759e7_16 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b3983d5759e7_16 (List.replicate 5 .no) = .clear := by decide
example : check_b3983d5759e7_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_b3983d5759e7_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_2395f509a9ed_2 : Domain := ⟨"江苏省", "苏州市", "优化营商环境工作", false⟩
def check_2395f509a9ed_2 := route domain_2395f509a9ed_2
theorem rule_2395f509a9ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2395f509a9ed_2 p c fact other = .included ↔ territory domain_2395f509a9ed_2 p c ∧
    fact domain_2395f509a9ed_2.subject = .yes ∧ (domain_2395f509a9ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2395f509a9ed_2 p c fact other
example : check_2395f509a9ed_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_2395f509a9ed_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2395f509a9ed_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文
第二条　本市行政区域内促进低空经济发展的相关活动，适用本条例。
本条例所称低空经济，是以低空飞行活动为牵引，辐射带动低空航空器研发、生产、销售以及低空飞行活动相关的基础设施建设运营、飞行保障、衍生综合服务等领域融合发展的综合性经济形态。
地域和事项 · 「本市行政区域内促进低空经济发展的相关活动，适用本条例。」
-/
def domain_5960372a926a_2 : Domain := ⟨"江苏省", "苏州市", "促进低空经济发展的相关活动", false⟩
def check_5960372a926a_2 := route domain_5960372a926a_2
theorem rule_5960372a926a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5960372a926a_2 p c fact other = .included ↔ territory domain_5960372a926a_2 p c ∧
    fact domain_5960372a926a_2.subject = .yes ∧ (domain_5960372a926a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5960372a926a_2 p c fact other
example : check_5960372a926a_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_5960372a926a_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5960372a926a_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第五条　物业管理行政主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）制定物业管理相关政策、规范并组织实施；
（二）建立、完善物业管理分级培训体系，组织开展物业管理相关法律、法规和政策的宣传和业务培训；
（三）加强对物业服务人的监督管理，督促其提高物业服务质量，依法开展物业管理行政执法工作；
（四）指导和监督住宅专项维修资金的筹集、管理和使用工作；
（五）指导和监督物业服务行业协会开展行业自律和服务工作；
（六）实施物业管理方面的其他监督管理职责。
市物业管理行政主管部门应当建立物业管理监管服务信息平台、业主决策电子投票系统；制定业主大会议事规则、业主委员会工作规则、临时管理规约、管理规约和前期物业服务合同等示范文本。
县级市（区）物业管理行政主管部门负责指导和协助镇人民政府（街道办事处）、居（村）民委员会开展物业管理相关工作。
发展和改革、公安、民政、财政、住房和城乡建设、自然资源和规划、生态环境、园林和绿化、城市管理、交通运输、水务、应急管理、市场监督管理、消防救援等部门和机构，按照各自职责，负责物业管理活动的有关监督管理工作，并依法开展行政执法工作。
分项义务 · 「物业管理行政主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_fe2ad679a073_5 := review .obligation 6
theorem rule_fe2ad679a073_5 (xs : List Item) :
    check_fe2ad679a073_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fe2ad679a073_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fe2ad679a073_5 (List.replicate 6 .yes) = .clear := by decide
example : check_fe2ad679a073_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_fe2ad679a073_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第六条　镇人民政府（街道办事处）具体负责本辖区内物业管理工作的指导、协调和监督，履行下列职责：
（一）组织、指导、监督本辖区内设立业主大会、选举业主委员会和换届选举，办理相关备案手续；
（二）指导和监督业主大会、业主委员会依法履行职责；
（三）指导和监督物业服务人依法履行义务；
（四）提供物业管理法律咨询服务，调解、处理物业管理纠纷，协调物业管理各方的关系；
（五）建立物业应急服务保障机制；
（六）协同县级市（区）物业管理行政主管部门指导和监督辖区内物业承接查验、物业管理项目的移交和接管工作；
（七）法律、法规规定的其他职责。
镇人民政府（街道办事处）负责落实县级市（区）人民政府依法采取的应急处置措施和其他管理措施，指导物业服务人、业主委员会开展应对工作，并给予物资和资金支持。
居（村）民委员会应当对设立业主大会和选举业主委员会给予指导和协助，配合镇人民政府（街道办事处）做好物业管理的相关工作。
建立健全社区（村）党组织领导的居（村）民委员会、业主委员会、物业服务人、业主等共同参与的住宅区治理架构，推动物业管理创新，促进物业管理与基层社会治理深度融合。
分项义务 · 「镇人民政府（街道办事处）具体负责本辖区内物业管理工作的指导、协调和监督，履行下列职责：」
-/
def check_fe2ad679a073_6 := review .obligation 7
theorem rule_fe2ad679a073_6 (xs : List Item) :
    check_fe2ad679a073_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fe2ad679a073_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fe2ad679a073_6 (List.replicate 7 .yes) = .clear := by decide
example : check_fe2ad679a073_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_fe2ad679a073_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第十八条　业主委员会是业主大会的执行机构，执行业主大会的决定事项，对全体业主负责，接受业主监督，履行下列职责：
（一）召集业主大会会议，报告业主委员会履职、财务收支情况和物业管理实施的情况；
（二）根据业主大会决定，与选聘或者续聘的物业服务人签订并履行物业服务合同，监督和协助物业服务人履行物业服务合同，并可以委托第三方评估机构对物业服务人履约情况开展评估；
（三）督促业主交纳住宅专项维修资金，及时足额支付物业费，对逾期不支付的督促其限期支付；
（四）拟订业主共有部分经营管理方案以及收益的管理、使用和分配方案并报业主大会决定，监督物业服务人对业主共有部分的经营和使用情况；
（五）制定重大维修工程项目年度计划，监督公共事务管理制度的执行，协调、处理涉及物业管理的公共事务；
（六）制定档案和印章管理制度，制作和保管会议记录、共有部分档案、会计凭证、会计账簿、财务报表等有关文件，并建立相关档案；
（七）听取业主的意见和建议，监督管理规约的实施；
（八）协助镇人民政府（街道办事处）调解处理物业管理纠纷；
（九）法律、法规规定和业主大会赋予的其他职责。
业主委员会不得阻挠业主大会行使职权，不得拒不执行业主大会决定，未经业主大会决定不得擅自与物业服务人签订或者解除物业服务合同。
业主大会可以按照业主大会议事规则的规定，设立业主监事会或者监事，监督业主委员会的工作。
分项义务 · 「业主委员会是业主大会的执行机构，执行业主大会的决定事项，对全体业主负责，接受业主监督，履行下列职责：」
-/
def check_fe2ad679a073_18 := review .obligation 9
theorem rule_fe2ad679a073_18 (xs : List Item) :
    check_fe2ad679a073_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_fe2ad679a073_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_fe2ad679a073_18 (List.replicate 9 .yes) = .clear := by decide
example : check_fe2ad679a073_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_fe2ad679a073_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第二十五条　业主委员会成员不得有下列行为：
（一）阻挠业主大会行使职权，拒绝执行业主大会决定；
（二）违反规定使用或者转移、隐匿、毁弃业主大会、业主委员会印章；
（三）转移、隐匿、篡改、毁弃有关文件、资料；
（四）未经业主大会决定，擅自以业主委员会的名义与物业服务人签订或者解除物业服务合同；
（五）索取、收受物业服务人或者相关单位、个人财物或者其他利益；
（六）挪用或者侵占住宅专项维修资金、公共收益等业主共有财产。
业主委员会成员有前款行为之一的，按照业主大会议事规则提请业主大会决定是否予以罢免。
经专有部分占建筑物总面积百分之二十以上且占总人数百分之二十以上业主联名书面提议罢免业主委员会成员资格的，应当按照业主大会议事规则提请业主大会决定是否予以罢免。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_fe2ad679a073_25 := review .prohibition 6
theorem rule_fe2ad679a073_25 (xs : List Item) :
    check_fe2ad679a073_25 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_fe2ad679a073_25 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_fe2ad679a073_25 (List.replicate 6 .no) = .clear := by decide
example : check_fe2ad679a073_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_fe2ad679a073_25 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第二十九条　物业管理区域有下列情形之一的，可以由镇人民政府（街道办事处）及时组织成立物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经镇人民政府（街道办事处）指导后仍不能成立的；
（三）业主委员会长期不能正常履职，需要重新选举业主委员会，经镇人民政府（街道办事处）多次指导后仍不能选举产生新一届业主委员会的。
物业管理委员会可以由镇人民政府（街道办事处）、公安派出所、城市管理部门、社区（村）党组织、居（村）民委员会、建设单位、业主成员等组成，一般为七至十一人的单数。物业管理委员会主任一般由业主成员担任；由非业主成员担任的，应当在业主成员中明确一名副主任，承担日常事务。
镇人民政府（街道办事处）应当将物业管理委员会成立情况在物业管理区域内显著位置公示，并告知县级市（区）物业管理行政主管部门。
列举情形之一 · 「物业管理区域有下列情形之一的，可以由镇人民政府（街道办事处）及时组织成立物业管理委员会：」
-/
def check_fe2ad679a073_29 := review .alternative 3
theorem rule_fe2ad679a073_29 (xs : List Item) :
    check_fe2ad679a073_29 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_fe2ad679a073_29 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_fe2ad679a073_29 (List.replicate 3 .no) = .clear := by decide
example : check_fe2ad679a073_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_fe2ad679a073_29 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第四十六条　物业服务人不得有下列行为：
（一）擅自改变物业服务用房和物业共用部位、共用设施设备的用途；
（二）擅自占用、挖掘物业管理区域内道路或者场地，损害业主共同利益；
（三）擅自利用物业共用部位、共用设施设备进行经营；
（四）物业服务合同终止时，拒不退出物业管理区域或者不按照规定移交物业服务用房和有关财物、资料；
（五）擅自退出物业管理区域等违反物业服务合同的行为；
（六）采取停止供电、供水、供热、供燃气等方式催交物业费；
（七）出售、泄露或者非法提供、使用业主、物业使用人信息；
（八）强制业主、物业使用人通过指纹、人脸识别等生物信息方式使用共用设施设备；
（九）骗取、挪用或者侵占住宅专项维修资金、公共收益等业主共有财产；
（十）其他违反法律、法规规定和合同约定的行为。
处理业主、物业使用人的个人信息应当依法进行并确保信息安全。
分项禁止 · 「物业服务人不得有下列行为：」
-/
def check_fe2ad679a073_46 := review .prohibition 10
theorem rule_fe2ad679a073_46 (xs : List Item) :
    check_fe2ad679a073_46 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_fe2ad679a073_46 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_fe2ad679a073_46 (List.replicate 10 .no) = .clear := by decide
example : check_fe2ad679a073_46 (List.replicate 10 .unknown) = .pending := by decide
example : check_fe2ad679a073_46 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第二条　本市行政区域内公共汽车客运的规划、建设、运营以及相关的监督管理等活动，适用本条例。
本条例所称公共汽车客运，是指利用符合有关规定和标准的公共汽车车辆和客运服务设施，按照核准的线路、编号、站点、时间、票价运营，为公众提供出行服务的活动。
本条例所称公共汽车客运服务设施，是指保障公共汽车客运服务的场站和公共汽车专用油气电供配设施以及其他相关设施。场站包括停车场、维修保养场、首末站、中途站、枢纽站、站务用房等相关设施。
地域和事项 · 「本市行政区域内公共汽车客运的规划、建设、运营以及相关的监督管理等活动，适用本条例。」
-/
def domain_b348a4d7de94_2 : Domain := ⟨"江苏省", "苏州市", "公共汽车客运的规划、建设、运营以及相关的监督管理等活动", false⟩
def check_b348a4d7de94_2 := route domain_b348a4d7de94_2
theorem rule_b348a4d7de94_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b348a4d7de94_2 p c fact other = .included ↔ territory domain_b348a4d7de94_2 p c ∧
    fact domain_b348a4d7de94_2.subject = .yes ∧ (domain_b348a4d7de94_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b348a4d7de94_2 p c fact other
example : check_b348a4d7de94_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_b348a4d7de94_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b348a4d7de94_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第十六条　交通运输主管部门对公共汽车客运服务设施实施统一管理，履行下列职责：
（一）制定场站管理规范和管理要求；
（二）会同有关产权单位确定公共汽车客运服务设施的日常管理单位；
（三）督促有关产权单位和日常管理单位对公共汽车客运服务设施进行日常维护保养，保证其技术、安全性能符合相关标准；
（四）协调有关单位处理公共汽车客运服务设施建设、管理、变动的相关问题。
分项义务 · 「交通运输主管部门对公共汽车客运服务设施实施统一管理，履行下列职责：」
-/
def check_b348a4d7de94_16 := review .obligation 4
theorem rule_b348a4d7de94_16 (xs : List Item) :
    check_b348a4d7de94_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b348a4d7de94_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b348a4d7de94_16 (List.replicate 4 .yes) = .clear := by decide
example : check_b348a4d7de94_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_b348a4d7de94_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第三十一条　经营者应当遵守下列规定：
（一）按照规定设置醒目的头牌、腰牌、尾牌；
（二）保持运营车辆整洁、设施完好；
（三）在车厢内部醒目位置设置运营线路图、价格表、乘车规则、禁烟标志和投诉电话；
（四）装有空调设施的车辆在显著位置设置温度计，定期维护车辆空调设施，按照规定开启空调或者换气设施；
（五）设置老、幼、病、残、孕和怀抱婴幼儿的乘客等爱心专座；
（六）在无人售票车辆上配置符合规定的投币箱、电子读卡机、移动支付设备等服务设施；
（七）法律、法规的其他规定。
经营者应当按照规定配备车辆智能化运营调度设施，并及时向交通运输主管部门提供运营数据。
分项义务 · 「经营者应当遵守下列规定：」
-/
def check_b348a4d7de94_31 := review .obligation 7
theorem rule_b348a4d7de94_31 (xs : List Item) :
    check_b348a4d7de94_31 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b348a4d7de94_31 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b348a4d7de94_31 (List.replicate 7 .yes) = .clear := by decide
example : check_b348a4d7de94_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_b348a4d7de94_31 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第三十五条　乘客享有获得安全、便捷客运服务的权利。
经营者及其从业人员有下列情形之一的，乘客可以拒绝支付或者要求退回车费：
（一）未明码标价或者未按照核定票价收费的；
（二）不提供合法有效车票的；
（三）空调车辆未按照规定开启空调或者换气设施的；
（四）装有电子读卡机等服务设施的车辆因电子读卡机等服务设施未开启或者发生故障，无法使用电子乘车卡的；
（五）法律、法规规定的其他情形。
车辆运营中发生故障不能正常行驶时，乘客有权要求驾驶员、乘务员及时安排换乘同线路同方向的车辆，无法安排的，乘客有权要求按照原价退还车费。
列举情形之一 · 「经营者及其从业人员有下列情形之一的，乘客可以拒绝支付或者要求退回车费：」
-/
def check_b348a4d7de94_35 := review .alternative 5
theorem rule_b348a4d7de94_35 (xs : List Item) :
    check_b348a4d7de94_35 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b348a4d7de94_35 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b348a4d7de94_35 (List.replicate 5 .no) = .clear := by decide
example : check_b348a4d7de94_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_b348a4d7de94_35 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第四十三条　禁止下列危害公共汽车运营安全、扰乱乘车秩序的行为：
（一）擅自驾驶、非法拦截或者强行上下公共汽车；
（二）在场站及其出入口通道擅自停放车辆、堆放杂物或者摆摊设点等；
（三）殴打、辱骂、拉拽驾驶员或者抢控方向盘、变速杆等驾驶操纵装置以及其他妨碍驾驶员的正常驾驶；
（四）违反规定进入公交专用道；
（五）擅自操作有警示标志的公共汽车按钮、开关装置，非紧急状态下动用应急或者安全装置；
（六）妨碍乘客正常上下车；
（七）携带管制刀具或者易燃、易爆、有毒等违禁物品；
（八）法律、法规规定的其他危害公共汽车运营安全、扰乱乘车秩序的行为。
在公共汽车站点以及距离站点三十米以内的路段，除正在执行任务的特种车辆外，禁止其他车辆停放。
经营者及其从业人员接到报告或者发现上述行为时，应当及时制止；制止无效的，及时报告公安机关处理。
分项禁止 · 「禁止下列危害公共汽车运营安全、扰乱乘车秩序的行为：」
-/
def check_b348a4d7de94_43 := review .prohibition 8
theorem rule_b348a4d7de94_43 (xs : List Item) :
    check_b348a4d7de94_43 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_b348a4d7de94_43 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_b348a4d7de94_43 (List.replicate 8 .no) = .clear := by decide
example : check_b348a4d7de94_43 (List.replicate 8 .unknown) = .pending := by decide
example : check_b348a4d7de94_43 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文
第二条　本市行政区域内公路的规划、建设、养护、经营、使用和管理，适用本条例。
本条例所称公路，包括公路桥梁、公路隧道、公路涵洞、公路渡口。
公路按照其在公路路网中的地位分为国道、省道、县道、乡道、村道，按照技术等级分为高速公路、一级公路、二级公路、三级公路和四级公路。
地域和事项 · 「本市行政区域内公路的规划、建设、养护、经营、使用和管理，适用本条例。」
-/
def domain_730129860432_2 : Domain := ⟨"江苏省", "苏州市", "公路的规划、建设、养护、经营、使用和管理", false⟩
def check_730129860432_2 := route domain_730129860432_2
theorem rule_730129860432_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_730129860432_2 p c fact other = .included ↔ territory domain_730129860432_2 p c ∧
    fact domain_730129860432_2.subject = .yes ∧ (domain_730129860432_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_730129860432_2 p c fact other
example : check_730129860432_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_730129860432_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_730129860432_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第二十条　养犬个人携带犬只外出的，应当遵守下列规定：
（一）为犬只挂犬牌；
（二）由完全民事行为能力人束一点五米以内的牵引带牵领，或者怀抱、装入犬袋犬笼；
（三）主动避让老年人、残疾人、孕妇和未成年人；
（四）乘坐电梯避开高峰时间，并采取怀抱、装入犬袋犬笼或者戴犬嘴套等措施主动避让他人；
（五）即时清除犬只粪便。
单位饲养的护卫犬只不得离开护卫场所。因免疫、诊疗等原因需要离开护卫场所的，养犬人应当将其装入犬袋犬笼。
养犬人未依照本条例规定有效约束犬只，致使犬只危害交通安全，造成交通事故的，应当依法承担相应的民事责任，犬只伤亡责任由养犬人自负。
分项义务 · 「养犬个人携带犬只外出的，应当遵守下列规定：」
-/
def check_62377885dc7e_20 := review .obligation 5
theorem rule_62377885dc7e_20 (xs : List Item) :
    check_62377885dc7e_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_62377885dc7e_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_62377885dc7e_20 (List.replicate 5 .yes) = .clear := by decide
example : check_62377885dc7e_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_62377885dc7e_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文
第二十五条　旅游船艇应当符合有关法律、法规的规定和有关国家标准或者行业标准的要求。
地方海事管理机构应当根据国家、省、市的有关规定加强对旅游船艇的管理。
尚未列入船舶登记范围内的旅游船艇从事水上旅客运输、旅游、娱乐活动，应当符合下列要求：
（一）具有制造企业的产品合格证或者有关行政部门、行业协会的技术检验、检测证明；
（二）需要专人操作的，应当配备符合规定的船员；
（三）在地方海事管理机构划定的水域范围内活动。
分项义务 · 「尚未列入船舶登记范围内的旅游船艇从事水上旅客运输、旅游、娱乐活动，应当符合下列要求：」
-/
def check_633b3e8c3d07_25 := review .obligation 3
theorem rule_633b3e8c3d07_25 (xs : List Item) :
    check_633b3e8c3d07_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_633b3e8c3d07_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_633b3e8c3d07_25 (List.replicate 3 .yes) = .clear := by decide
example : check_633b3e8c3d07_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_633b3e8c3d07_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文
第七条　古城墙的使用、管理单位为古城墙的保护管理责任人；没有使用、管理单位的古城墙，由姑苏区人民政府确定管理单位，管理单位为保护管理责任人。
保护管理责任人履行下列职责：
（一）负责古城墙的巡查和保洁等日常工作；
（二）负责古城墙养护和维修；
（三）负责古城墙本体监测数据的采集、上传，并制定应急预案；
（四）负责管理范围内的绿化养护；
（五）古城墙保护的其他日常工作。
姑苏区人民政府应当与保护管理责任人签订保护协议，明确保护管理的内容和责任。
分项义务 · 「保护管理责任人履行下列职责：」
-/
def check_1c723a84d3c9_7 := review .obligation 5
theorem rule_1c723a84d3c9_7 (xs : List Item) :
    check_1c723a84d3c9_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1c723a84d3c9_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1c723a84d3c9_7 (List.replicate 5 .yes) = .clear := by decide
example : check_1c723a84d3c9_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_1c723a84d3c9_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文
第八条　古建筑保护管理责任人应当履行下列职责：
（一）按照古建筑保护的要求进行日常养护、修缮；
（二）落实防火、防盗等安全措施；
（三）接受文物行政主管部门有关古建筑保护的业务指导和培训。
分项义务 · 「古建筑保护管理责任人应当履行下列职责：」
-/
def check_f7da12695197_8 := review .obligation 3
theorem rule_f7da12695197_8 (xs : List Item) :
    check_f7da12695197_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f7da12695197_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f7da12695197_8 (List.replicate 3 .yes) = .clear := by decide
example : check_f7da12695197_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_f7da12695197_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文
第二条　本条例适用于本市行政区域内的古树名木保护管理。
地域和事项 · 「本条例适用于本市行政区域内的古树名木保护管理。」
-/
def domain_1df5fb211bee_2 : Domain := ⟨"江苏省", "苏州市", "的古树名木保护管理", false⟩
def check_1df5fb211bee_2 := route domain_1df5fb211bee_2
theorem rule_1df5fb211bee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1df5fb211bee_2 p c fact other = .included ↔ territory domain_1df5fb211bee_2 p c ∧
    fact domain_1df5fb211bee_2.subject = .yes ∧ (domain_1df5fb211bee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1df5fb211bee_2 p c fact other
example : check_1df5fb211bee_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_1df5fb211bee_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1df5fb211bee_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文
第二条　本条例适用于本市行政区域内地名的命名、更名、使用、标志设置及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内地名的命名、更名、使用、标志设置及相关管理活动。」
-/
def domain_6990b51241d3_2 : Domain := ⟨"江苏省", "苏州市", "地名的命名、更名、使用、标志设置及相关管理活动", false⟩
def check_6990b51241d3_2 := route domain_6990b51241d3_2
theorem rule_6990b51241d3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6990b51241d3_2 p c fact other = .included ↔ territory domain_6990b51241d3_2 p c ∧
    fact domain_6990b51241d3_2.subject = .yes ∧ (domain_6990b51241d3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6990b51241d3_2 p c fact other
example : check_6990b51241d3_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_6990b51241d3_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6990b51241d3_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文
第二条　本市行政区域内的城市更新活动及其监督管理，适用本条例。
本条例所称城市更新，是指对城市空间形态和城市功能的优化调整和持续完善，具体包括：
（一）既有建筑安全隐患消除；
（二）市政基础设施和公共服务设施完善；
（三）老旧住区宜居改善；
（四）低效产业用地提质增效；
（五）历史文化保护传承；
（六）城市生态空间修复；
（七）城市数字化智慧化提升；
（八）国家和省、市确定的其他城市更新活动。
地域和事项 · 「本市行政区域内的城市更新活动及其监督管理，适用本条例。」
-/
def domain_58fa8103b34b_2 : Domain := ⟨"江苏省", "苏州市", "的城市更新活动及其监督管理", false⟩
def check_58fa8103b34b_2 := route domain_58fa8103b34b_2
theorem rule_58fa8103b34b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_58fa8103b34b_2 p c fact other = .included ↔ territory domain_58fa8103b34b_2 p c ∧
    fact domain_58fa8103b34b_2.subject = .yes ∧ (domain_58fa8103b34b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_58fa8103b34b_2 p c fact other
example : check_58fa8103b34b_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_58fa8103b34b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_58fa8103b34b_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文
第十五条　实施城市更新项目应当遵守下列要求：
（一）消除既有建筑各类安全隐患，提升抗震、消防安全性能，持续改善建筑功能；
（二）完善城市防洪、防涝、防灾等设施，提升城市安全水平和防范重大风险能力；
（三）推进老旧管线改造升级，推动地下综合管廊、多功能杆、公共充电桩、物流快递设施等新型集约化基础设施建设；
（四）加强公共停车场（库）建设，推进轨道交通场站与周边地区一体化更新建设；
（五）落实无障碍环境建设要求，推进全龄友好型城市建设；
（六）推动既有多层住宅增设电梯，完善公共服务设施，健全长效服务管理机制；
（七）落实节约集约用地要求，统筹地上地下空间一体化、集约化提升改造，提高城市空间资源利用效率；
（八）推动老旧工业区、老旧街区、传统商业设施等存量空间资源提质增效，优化城市产业布局；
（九）落实历史文化名城保护要求，延续城市、城区、街区的历史肌理和建筑特色风貌；
（十）推进城市生态空间修复和环境治理，落实公园城市建设要求，加强城市绿地系统、慢行系统、滨水空间建设，促进周边自然、文化、体育、商业、休闲的融合发展；
（十一）落实绿色低碳、智能建造要求，发挥绿色建筑集约发展效应，促进建筑垃圾源头减量和资源化利用；
（十二）完善城市信息基础设施，推动数字技术创新与集成运用，推进智慧城市建设；
（十三）国家和省、市规定的其他要求。
市住房和城乡建设、自然资源和规划部门应当会同工业和信息化、园林和绿化管理、城市管理、交通运输、水务、文化广电和旅游（文物）、数据（政务服务）等部门，依据前款规定制定城市更新导则，明确更新导向、技术规范等，指导城市更新项目实施。
分项义务 · 「实施城市更新项目应当遵守下列要求：」
-/
def check_58fa8103b34b_15 := review .obligation 13
theorem rule_58fa8103b34b_15 (xs : List Item) :
    check_58fa8103b34b_15 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_58fa8103b34b_15 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_58fa8103b34b_15 (List.replicate 13 .yes) = .clear := by decide
example : check_58fa8103b34b_15 (List.replicate 13 .unknown) = .pending := by decide
example : check_58fa8103b34b_15 (List.replicate 12 .no) = .wrongCount := by decide

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文
第五条　县级市、区法治建设议事协调机构统筹推进本行政区域内的法治建设工作，履行下列职责：
（一）落实国家和省、市关于法治建设的决策部署；
（二）研究制定法治建设工作规划、计划，部署法治建设重要工作任务；
（三）协调本行政区域内跨部门、跨领域法治建设工作的重大问题；
（四）健全法治督察、评价等法治建设推进机制；
（五）协调处理法治建设其他工作。
法治建设议事协调机构下设办公室，负责法治建设议事协调机构日常工作。
法治建设议事协调机构专项工作协调小组，负责专项领域内的法治建设工作。
法治建设议事协调机构应当根据工作需要，确定有关单位作为成员，并实行动态调整。
分项义务 · 「县级市、区法治建设议事协调机构统筹推进本行政区域内的法治建设工作，履行下列职责：」
-/
def check_e1b40d7d1d8a_5 := review .obligation 5
theorem rule_e1b40d7d1d8a_5 (xs : List Item) :
    check_e1b40d7d1d8a_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e1b40d7d1d8a_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e1b40d7d1d8a_5 (List.replicate 5 .yes) = .clear := by decide
example : check_e1b40d7d1d8a_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_e1b40d7d1d8a_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文
第二十九条　工业企业安全生产专职网格员履行下列职责：
（一）宣传安全生产法律、法规、规章和方针政策；
（二）采集、登记、核实网格内工业企业的安全生产信息；
（三）开展网格安全生产巡查并及时报告发现的事故隐患和安全生产违法行为；
（四）向镇人民政府、街道办事处，以及开发区、工业园区、港区、风景区等功能区的管理机构反馈工业企业的意见建议；
（五）县级市（区）人民政府决定通过网格开展的其他事项。
工业企业安全生产专职网格员不得从事行政许可、行政处罚、行政强制等依法应当由行政执法人员实施的行政执法事项。
分项义务 · 「工业企业安全生产专职网格员履行下列职责：」
-/
def check_a9176b608e05_29 := review .obligation 5
theorem rule_a9176b608e05_29 (xs : List Item) :
    check_a9176b608e05_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a9176b608e05_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a9176b608e05_29 (List.replicate 5 .yes) = .clear := by decide
example : check_a9176b608e05_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_a9176b608e05_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文
第二条　本市行政区域内客运出租汽车的经营服务及其监督管理活动，适用本条例。
本条例所称客运出租汽车，包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
地域和事项 · 「本市行政区域内客运出租汽车的经营服务及其监督管理活动，适用本条例。」
-/
def domain_b777bb285ffe_2 : Domain := ⟨"江苏省", "苏州市", "客运出租汽车的经营服务及其监督管理活动", false⟩
def check_b777bb285ffe_2 := route domain_b777bb285ffe_2
theorem rule_b777bb285ffe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b777bb285ffe_2 p c fact other = .included ↔ territory domain_b777bb285ffe_2 p c ∧
    fact domain_b777bb285ffe_2.subject = .yes ∧ (domain_b777bb285ffe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b777bb285ffe_2 p c fact other
example : check_b777bb285ffe_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_b777bb285ffe_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b777bb285ffe_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文
第十三条　申请从事巡游车经营的企业，应当符合下列条件：
（一）取得规定数量的车辆经营权；
（二）有经营场所、管理机构和管理人员；
（三）有健全的经营管理制度、安全生产管理制度和服务质量保障制度；
（四）法律、法规、部门规章规定的其他条件。
持有巡游车车辆经营权但尚未取得道路运输经营许可证的自然人，在与持有道路运输经营许可证的客运出租汽车服务企业签订服务协议后，可以从事巡游车经营。
分项义务 · 「申请从事巡游车经营的企业，应当符合下列条件：」
-/
def check_b777bb285ffe_13 := review .obligation 4
theorem rule_b777bb285ffe_13 (xs : List Item) :
    check_b777bb285ffe_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b777bb285ffe_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b777bb285ffe_13 (List.replicate 4 .yes) = .clear := by decide
example : check_b777bb285ffe_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_b777bb285ffe_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文
第十五条　申请巡游车道路运输证或者网约车运输证的车辆，应当符合下列条件：
（一）具有本市机动车号牌的七座及以下乘用车，车辆使用性质登记为出租客运或者预约出租客运；
（二）车辆符合安全和环保标准，参数、性能、车况等符合交通运输部门有关运营规定；
（三）安装具有行驶记录功能的车辆卫星定位装置、视频监控、应急报警装置等车载终端设备；
（四）法律、法规、部门规章规定的其他条件。
巡游车和网约车车辆的具体标准和运营要求，由市交通运输部门另行制定。
分项义务 · 「申请巡游车道路运输证或者网约车运输证的车辆，应当符合下列条件：」
-/
def check_b777bb285ffe_15 := review .obligation 4
theorem rule_b777bb285ffe_15 (xs : List Item) :
    check_b777bb285ffe_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b777bb285ffe_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b777bb285ffe_15 (List.replicate 4 .yes) = .clear := by decide
example : check_b777bb285ffe_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_b777bb285ffe_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文
第二十四条　客运出租汽车驾驶员在运营时，应当遵守下列规定：
（一）做好运营前行车安全检查，保持车辆设施、设备、标识完好；
（二）衣着整洁，语言文明，行为规范，礼貌服务；
（三）保持车身外观整洁，车内干净卫生、无异味；
（四）不得拒载、途中甩客、故意绕道行驶；
（五）未经乘客同意不得搭载其他人员；
（六）按照规定使用车载终端设备，车载终端设备发生故障、损坏的，应当及时排除故障；
（七）法律、法规规定的其他要求。
分项义务 · 「客运出租汽车驾驶员在运营时，应当遵守下列规定：」
-/
def check_b777bb285ffe_24 := review .obligation 7
theorem rule_b777bb285ffe_24 (xs : List Item) :
    check_b777bb285ffe_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b777bb285ffe_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b777bb285ffe_24 (List.replicate 7 .yes) = .clear := by decide
example : check_b777bb285ffe_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_b777bb285ffe_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文
第二条　本市行政区域内的居家养老服务及其监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内的居家养老服务及其监督管理工作，适用本条例。」
-/
def domain_1eea07e43284_2 : Domain := ⟨"江苏省", "苏州市", "的居家养老服务及其监督管理工作", false⟩
def check_1eea07e43284_2 := route domain_1eea07e43284_2
theorem rule_1eea07e43284_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1eea07e43284_2 p c fact other = .included ↔ territory domain_1eea07e43284_2 p c ∧
    fact domain_1eea07e43284_2.subject = .yes ∧ (domain_1eea07e43284_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1eea07e43284_2 p c fact other
example : check_1eea07e43284_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_1eea07e43284_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1eea07e43284_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文
第七条　市和县级市（区）人民政府在居家养老服务中应当履行下列职责：
（一）将居家养老服务工作纳入国民经济和社会发展规划、计划；
（二）统筹规划、组织建设居家养老服务设施，定期对规划实施情况进行评估、检查，并向同级人民代表大会常务委员会报告；
（三）保障居家养老服务经费；
（四）完善与居家养老服务相关的社会保障制度；
（五）制定居家养老服务产业发展政策；
（六）对相关部门和下一级人民政府履行居家养老服务工作职责的情况进行监督、检查、考核，建立责任追究制度。
分项义务 · 「市和县级市（区）人民政府在居家养老服务中应当履行下列职责：」
-/
def check_1eea07e43284_7 := review .obligation 6
theorem rule_1eea07e43284_7 (xs : List Item) :
    check_1eea07e43284_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1eea07e43284_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1eea07e43284_7 (List.replicate 6 .yes) = .clear := by decide
example : check_1eea07e43284_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_1eea07e43284_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第二条　本市行政区域内市政设施的规划、建设、使用、养护、维修及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内市政设施的规划、建设、使用、养护、维修及其监督管理活动，适用本条例。」
-/
def domain_8cac99031325_2 : Domain := ⟨"江苏省", "苏州市", "市政设施的规划、建设、使用、养护、维修及其监督管理活动", false⟩
def check_8cac99031325_2 := route domain_8cac99031325_2
theorem rule_8cac99031325_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8cac99031325_2 p c fact other = .included ↔ territory domain_8cac99031325_2 p c ∧
    fact domain_8cac99031325_2.subject = .yes ∧ (domain_8cac99031325_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8cac99031325_2 p c fact other
example : check_8cac99031325_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_8cac99031325_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8cac99031325_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第二十三条　经批准挖掘城市道路的单位和个人，应当遵守下列规定：
（一）挖掘施工开工前，应当查明现有地下管线的埋设情况；
（二）在挖掘现场悬挂《挖掘道路许可证》，按证实施，不得擅自变更；
（三）挖掘现场设置明显的安全警示标志和围栏等安全防护设施；
（四）横穿主干道的挖掘施工，应当在夜间或者交通空闲的时间进行，挖掘单位应当配合公安机关交通管理部门维持交通秩序；
（五）影响行人和非机动车通行的，应当设置临时通道；
（六）挖掘城市道路超过三百米的，应当分段施工；
（七）挖掘施工中损坏地下管线、与地下管线发生冲突或者发现不明地下管线时，应当立即停止施工，采取相应措施，并报请市政设施主管部门和相关管线所有人或者管理人处理；
（八）挖掘施工可能影响消防、防洪或者造成其他危害后果的，应当报告有关部门并采取相应防范补救措施；
（九）遇到文物、测量标志等设施时，应当报告相关行政主管部门，并及时采取保护措施，不得移位、损坏、填没；
（十）及时清运挖掘产生的渣土，工程完成后按照规定回填夯实，及时清理现场、拆除临时设施。
分项义务 · 「经批准挖掘城市道路的单位和个人，应当遵守下列规定：」
-/
def check_8cac99031325_23 := review .obligation 10
theorem rule_8cac99031325_23 (xs : List Item) :
    check_8cac99031325_23 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_8cac99031325_23 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_8cac99031325_23 (List.replicate 10 .yes) = .clear := by decide
example : check_8cac99031325_23 (List.replicate 10 .unknown) = .pending := by decide
example : check_8cac99031325_23 (List.replicate 9 .no) = .wrongCount := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第二十六条　车辆、船舶通过桥涵，应当遵守下列规定：
（一）对设有限载、限高、限宽等标志的，应当按照标志规定行驶；
（二）超过限制通行标志规定的机动车需要通过桥涵时，应当向市政设施行政主管部门申报，经批准并采取安全防范措施后按照指定时间、方式通过；
（三）船舶应当谨慎行驶，因碰撞等原因损坏桥涵设施的，船舶所有人或者使用人应当主动、及时向市政设施行政主管部门报告，涉及通航水域的，还应当向地方海事管理机构报告。
在城市高架道路、立体交叉桥、隧道内，禁止行人、非机动车，以及货车、摩托车和其他对桥涵安全有直接影响的机动车通行。市、县级市人民政府另有规定的除外。
分项义务 · 「车辆、船舶通过桥涵，应当遵守下列规定：」
-/
def check_8cac99031325_26 := review .obligation 3
theorem rule_8cac99031325_26 (xs : List Item) :
    check_8cac99031325_26 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8cac99031325_26 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8cac99031325_26 (List.replicate 3 .yes) = .clear := by decide
example : check_8cac99031325_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_8cac99031325_26 (List.replicate 2 .no) = .wrongCount := by decide

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文
第二条　本条例适用于本市行政区域内市民体育健身活动及其管理。
地域和事项 · 「本条例适用于本市行政区域内市民体育健身活动及其管理。」
-/
def domain_36d476ebea05_2 : Domain := ⟨"江苏省", "苏州市", "市民体育健身活动及其管理", false⟩
def check_36d476ebea05_2 := route domain_36d476ebea05_2
theorem rule_36d476ebea05_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_36d476ebea05_2 p c fact other = .included ↔ territory domain_36d476ebea05_2 p c ∧
    fact domain_36d476ebea05_2.subject = .yes ∧ (domain_36d476ebea05_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_36d476ebea05_2 p c fact other
example : check_36d476ebea05_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_36d476ebea05_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_36d476ebea05_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文
第二条　本市行政区域内的平安建设及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的平安建设及其监督管理活动，适用本条例。」
-/
def domain_9dab65973c46_2 : Domain := ⟨"江苏省", "苏州市", "的平安建设及其监督管理活动", false⟩
def check_9dab65973c46_2 := route domain_9dab65973c46_2
theorem rule_9dab65973c46_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9dab65973c46_2 p c fact other = .included ↔ territory domain_9dab65973c46_2 p c ∧
    fact domain_9dab65973c46_2.subject = .yes ∧ (domain_9dab65973c46_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9dab65973c46_2 p c fact other
example : check_9dab65973c46_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_9dab65973c46_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9dab65973c46_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文
第六条　市、县级市（区）平安建设组织协调机构统筹推进本行政区域内的平安建设工作，履行下列职责：
（一）宣传和组织实施平安建设相关法律、法规和决议、决定；
（二）制定并组织实施平安建设规划、年度工作计划，研究、解决平安建设重大问题；
（三）指导、督促成员单位落实平安建设领导责任制和目标管理责任制；
（四）建立和实施平安建设考核奖惩制度；
（五）定期向同级党委和上级平安建设组织协调机构报告工作；
（六）协调处理平安建设其他事项。
平安建设组织协调机构下设办公室，负责平安建设组织协调机构的日常工作。
平安建设组织协调机构下设专项工作协调小组，负责专项领域内的平安建设工作。
分项义务 · 「市、县级市（区）平安建设组织协调机构统筹推进本行政区域内的平安建设工作，履行下列职责：」
-/
def check_9dab65973c46_6 := review .obligation 6
theorem rule_9dab65973c46_6 (xs : List Item) :
    check_9dab65973c46_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9dab65973c46_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9dab65973c46_6 (List.replicate 6 .yes) = .clear := by decide
example : check_9dab65973c46_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_9dab65973c46_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文
第四十九条　平安建设组织协调机构在监督检查中发现有下列情形之一的，应当按照规定采取通报、约谈、督办等形式进行督导，督促被监督检查单位限期整改：
（一）不重视平安建设，相关工作措施落实不力，基层基础工作薄弱，区域以及系统或者行业内重大安全隐患整改不力，社会矛盾纠纷比较突出的；
（二）在较短时间内连续发生重大刑事案件或者群体性事件、公共安全事件的；
（三）平安建设工作考核评价不合格、不达标的；
（四）对公众反映强烈的社会治安和公共安全问题没有及时采取有效应对措施的；
（五）其他需要督促整改的情形。
被监督检查单位应当立即采取措施进行整改。整改情况应当纳入工作评议、考核记录，作为考核依据。
列举情形之一 · 「平安建设组织协调机构在监督检查中发现有下列情形之一的，应当按照规定采取通报、约谈、督办等形式进行督导，督促被监督检查单位限期整改：」
-/
def check_9dab65973c46_49 := review .alternative 5
theorem rule_9dab65973c46_49 (xs : List Item) :
    check_9dab65973c46_49 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_9dab65973c46_49 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_9dab65973c46_49 (List.replicate 5 .no) = .clear := by decide
example : check_9dab65973c46_49 (List.replicate 5 .unknown) = .pending := by decide
example : check_9dab65973c46_49 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文
第二条　本市行政区域内慈善促进工作及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内慈善促进工作及其相关活动，适用本条例。」
-/
def domain_e5161a844eab_2 : Domain := ⟨"江苏省", "苏州市", "慈善促进工作及其相关活动", false⟩
def check_e5161a844eab_2 := route domain_e5161a844eab_2
theorem rule_e5161a844eab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e5161a844eab_2 p c fact other = .included ↔ territory domain_e5161a844eab_2 p c ∧
    fact domain_e5161a844eab_2.subject = .yes ∧ (domain_e5161a844eab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e5161a844eab_2 p c fact other
example : check_e5161a844eab_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_e5161a844eab_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e5161a844eab_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文
第十六条　不需要申领建筑工程施工许可证的房屋结构改造，涉及在楼面结构层开凿、扩大洞口，拆除或者部分拆除房屋中抗震、防火措施以外的非承重墙体的，房屋所有权人、管理单位或者房屋使用人应当在施工前向房屋所在地的县级市（区）住房城乡建设部门申请房屋结构改造安全行政许可。
在农村宅基地自建自住房屋上有本条第一款规定行为的，可以不办理房屋结构改造安全行政许可。
申请房屋结构改造安全行政许可应当提交下列材料：
（一）行政许可申请书；
（二）申请人身份证明；
（三）不动产权属证书或者其他确认权利的有效证明；
（四）房屋使用人申请的，提交房屋使用安全责任人同意的书面证明；
（五）涉及共用部位的，提交共用人同意的书面证明；
（六）房屋原设计单位或者其他具有相应资质的设计单位出具的房屋结构改造设计方案，或者房屋安全鉴定机构出具的鉴定文书。
分项义务 · 「申请房屋结构改造安全行政许可应当提交下列材料：」
-/
def check_5d58f81c4c83_16 := review .obligation 6
theorem rule_5d58f81c4c83_16 (xs : List Item) :
    check_5d58f81c4c83_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5d58f81c4c83_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5d58f81c4c83_16 (List.replicate 6 .yes) = .clear := by decide
example : check_5d58f81c4c83_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_5d58f81c4c83_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文
第二十九条　有下列情形之一的，应当委托房屋安全鉴定机构进行房屋安全鉴定：
（一）超过房屋设计使用年限，需要继续使用的；
（二）遭受地面沉陷、地震、台风、洪涝等重大自然灾害损坏，或者因火灾、爆炸等事故造成一定区域内房屋受损，需要继续使用的；
（三）无建设工程质量监督手续已投入使用，未确定其安全性的；
（四）在房屋上增设大型广告牌、水箱、水池、铁塔、花园、游泳池等设施设备的；
（五）因施工、堆物、撞击等行为，导致房屋出现裂缝、变形、不均匀沉降等现象，需要继续使用的；
（六）公共场所房屋超过房屋设计使用年限一半或者改变原设计用途影响公共安全，并且五年内未作房屋安全鉴定的；
（七）在农村宅基地上自建的房屋用于出租、改变用途，并且涉及公共安全的；
（八）其他依法应当进行房屋安全鉴定的。
前款规定的房屋安全鉴定，应当整体委托鉴定。其中，第二项的鉴定由房屋所在地的镇人民政府、街道办事处委托；第四项、第五项的鉴定由行为实施人委托；其他项的鉴定，由房屋使用安全责任人委托。
房屋所在地的镇人民政府、街道办事处发现房屋存在应当委托鉴定情形的，应当及时通知房屋使用安全责任人或者相关责任人委托鉴定。紧急情况下，镇人民政府、街道办事处应当主动协助房屋使用安全责任人或者相关责任人委托鉴定。
有本条第一款规定情形的房屋办理交易过户，或者办理特种行业、娱乐场所、电影院、消防、户外广告设置、大型群众性活动等行政许可事项时，有关部门应当书面告知申请人委托房屋安全鉴定。
列举情形之一 · 「有下列情形之一的，应当委托房屋安全鉴定机构进行房屋安全鉴定：」
-/
def check_5d58f81c4c83_29 := review .alternative 8
theorem rule_5d58f81c4c83_29 (xs : List Item) :
    check_5d58f81c4c83_29 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_5d58f81c4c83_29 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_5d58f81c4c83_29 (List.replicate 8 .no) = .clear := by decide
example : check_5d58f81c4c83_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_5d58f81c4c83_29 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文
第二条　本市行政区域内的教育督导工作以及相关活动，适用本条例。
本条例所称教育督导，是指市和县级市、区人民政府依法对教育工作及其有关工作进行监督、检查、评估和指导的活动。
地域和事项 · 「本市行政区域内的教育督导工作以及相关活动，适用本条例。」
-/
def domain_841d0bc83b42_2 : Domain := ⟨"江苏省", "苏州市", "的教育督导工作以及相关活动", false⟩
def check_841d0bc83b42_2 := route domain_841d0bc83b42_2
theorem rule_841d0bc83b42_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_841d0bc83b42_2 p c fact other = .included ↔ territory domain_841d0bc83b42_2 p c ∧
    fact domain_841d0bc83b42_2.subject = .yes ∧ (domain_841d0bc83b42_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_841d0bc83b42_2 p c fact other
example : check_841d0bc83b42_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_841d0bc83b42_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_841d0bc83b42_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文
第十五条　督学有下列情形之一的，应当回避：
（一）与督导事项有利害关系；
（二）是被督导单位负责人的近亲属；
（三）子女、孙子女、外孙子女在被督导单位就读；
（四）是被督导单位工作人员，或者从被督导单位离职不满三年；
（五）可能影响客观公正实施教育督导的其他情形。
督学本人或者被督导单位发现存在前款规定情形，应当向教育督导机构提出回避申请。教育督导机构收到回避申请或者发现督学存在应当回避情形的，应当决定回避。
列举情形之一 · 「督学有下列情形之一的，应当回避：」
-/
def check_841d0bc83b42_15 := review .alternative 5
theorem rule_841d0bc83b42_15 (xs : List Item) :
    check_841d0bc83b42_15 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_841d0bc83b42_15 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_841d0bc83b42_15 (List.replicate 5 .no) = .clear := by decide
example : check_841d0bc83b42_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_841d0bc83b42_15 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文
第二条　本市行政区域内数据处理，数据发展和应用，数据要素市场培育，数据促进和保障，数据安全管理等活动，适用本条例。
地域和事项 · 「本市行政区域内数据处理，数据发展和应用，数据要素市场培育，数据促进和保障，数据安全管理等活动，适用本条例。」
-/
def domain_d4fabcc0b2f3_2 : Domain := ⟨"江苏省", "苏州市", "数据处理，数据发展和应用，数据要素市场培育，数据促进和保障，数据安全管理等活动", false⟩
def check_d4fabcc0b2f3_2 := route domain_d4fabcc0b2f3_2
theorem rule_d4fabcc0b2f3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d4fabcc0b2f3_2 p c fact other = .included ↔ territory domain_d4fabcc0b2f3_2 p c ∧
    fact domain_d4fabcc0b2f3_2.subject = .yes ∧ (domain_d4fabcc0b2f3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d4fabcc0b2f3_2 p c fact other
example : check_d4fabcc0b2f3_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_d4fabcc0b2f3_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d4fabcc0b2f3_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第二条　本市行政区域内文明行为促进工作及其相关活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领良好社会风尚，推动新时代社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为促进工作及其相关活动，适用本条例。」
-/
def domain_92cac1c3cecb_2 : Domain := ⟨"江苏省", "苏州市", "文明行为促进工作及其相关活动", false⟩
def check_92cac1c3cecb_2 := route domain_92cac1c3cecb_2
theorem rule_92cac1c3cecb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_92cac1c3cecb_2 p c fact other = .included ↔ territory domain_92cac1c3cecb_2 p c ∧
    fact domain_92cac1c3cecb_2.subject = .yes ∧ (domain_92cac1c3cecb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_92cac1c3cecb_2 p c fact other
example : check_92cac1c3cecb_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_92cac1c3cecb_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_92cac1c3cecb_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第六条　市、县级市（区）精神文明建设指导委员会负责统筹推进文明行为促进工作，完善工作制度和机制，制定工作规划、计划，协调解决重大问题。
市、县级市（区）精神文明建设指导委员会办公室负责本级精神文明建设指导委员会日常工作，履行下列工作职责：
（一）指导协调相关部门、单位开展文明行为促进工作；
（二）组织实施文明行为促进工作考评，督促检查文明行为促进工作落实情况；
（三）推进不文明行为重点治理；
（四）定期组织开展文明指数测评；
（五）开展社会主义核心价值观、文明行为规范等宣传和工作经验交流活动；
（六）办理对文明行为促进工作的建议、投诉；
（七）法律、法规规定的其他职责。
教育、互联网信息管理、公安、城市管理、自然资源和规划、住房和城乡建设、交通运输、卫生健康、市场监督管理、农业农村、商务、文化广电和旅游、民政等部门，应当按照各自职责做好文明行为促进工作。
分项义务 · 「市、县级市（区）精神文明建设指导委员会办公室负责本级精神文明建设指导委员会日常工作，履行下列工作职责：」
-/
def check_92cac1c3cecb_6 := review .obligation 7
theorem rule_92cac1c3cecb_6 (xs : List Item) :
    check_92cac1c3cecb_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_92cac1c3cecb_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_92cac1c3cecb_6 (List.replicate 7 .yes) = .clear := by decide
example : check_92cac1c3cecb_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_92cac1c3cecb_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第十二条　在公共场所秩序方面，应当遵守下列文明行为规范：
（一）着装整洁，言行得体；
（二）按照安全线等引导标识依次排队，等候服务；
（三）有序乘坐公共交通工具，并主动为有需要帮助的乘客让座；
（四）使用手机等电子设备时按照规定保持静音或者控制外放音量；
（五）观看电影、演出、展览和比赛时，遵守礼仪规范和场馆秩序，服从现场管理，并保持场地整洁，有序进场、退场；
（六）合理选择场地、设备和时间进行娱乐、健身活动，并遵守环境噪声污染防治有关规定；
（七）爱护并合理使用公共设施；
（八）遇到突发事件时，服从现场指挥，配合各项应急处置措施；
（九）其他公共场所秩序文明行为规范。
分项义务 · 「在公共场所秩序方面，应当遵守下列文明行为规范：」
-/
def check_92cac1c3cecb_12 := review .obligation 9
theorem rule_92cac1c3cecb_12 (xs : List Item) :
    check_92cac1c3cecb_12 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_92cac1c3cecb_12 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_92cac1c3cecb_12 (List.replicate 9 .yes) = .clear := by decide
example : check_92cac1c3cecb_12 (List.replicate 9 .unknown) = .pending := by decide
example : check_92cac1c3cecb_12 (List.replicate 8 .no) = .wrongCount := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第十三条　在公共环境卫生方面，应当遵守下列文明行为规范：
（一）爱护公共环境卫生，保持干净、整洁；
（二）按照规定分类投放生活垃圾；
（三）按照规定饲养宠物、为宠物接种疫苗，携带宠物外出时采取使用牵引带等安全措施，即时清理宠物粪便；
（四）在非禁止吸烟场所吸烟时合理避开他人；
（五）在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩；
（六）根据疫情防控规定，依法配合相关检验检疫、隔离治疗、健康管理等措施，如实提供有关情况；
（七）其他公共环境卫生文明行为规范。
分项义务 · 「在公共环境卫生方面，应当遵守下列文明行为规范：」
-/
def check_92cac1c3cecb_13 := review .obligation 7
theorem rule_92cac1c3cecb_13 (xs : List Item) :
    check_92cac1c3cecb_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_92cac1c3cecb_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_92cac1c3cecb_13 (List.replicate 7 .yes) = .clear := by decide
example : check_92cac1c3cecb_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_92cac1c3cecb_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第十四条　在道路交通安全方面，应当遵守下列文明行为规范：
（一）按照交通信号灯、交通标志、交通标线指示和交通警察指挥通行；
（二）主动让行执行紧急任务的警车、救护车、消防车、工程救险车；
（三）驾驶车辆经过积水路段时低速行驶，防止积水溅起影响他人；
（四）按照规定驾驶、乘坐摩托车、电动自行车；
（五）行人通过没有交通信号灯、人行横道的路口应当确认安全后通过；
（六）其他道路交通安全文明行为规范。
分项义务 · 「在道路交通安全方面，应当遵守下列文明行为规范：」
-/
def check_92cac1c3cecb_14 := review .obligation 6
theorem rule_92cac1c3cecb_14 (xs : List Item) :
    check_92cac1c3cecb_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_92cac1c3cecb_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_92cac1c3cecb_14 (List.replicate 6 .yes) = .clear := by decide
example : check_92cac1c3cecb_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_92cac1c3cecb_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第十五条　在旅游方面，应当遵守下列文明行为规范：
（一）遵守旅游文明行为公约和旅游场所管理规定，服从管理；
（二）爱护文物古迹、自然景观、旅游设施，维护旅游场所环境卫生；
（三）尊重旅游目的地宗教信仰、风俗习惯、文化传统；
（四）出境旅游时遵守出境旅游文明行为指南和旅游目的地法律、法规，展现中华民族传统美德，维护国家荣誉和利益；
（五）其他文明旅游行为规范。
分项义务 · 「在旅游方面，应当遵守下列文明行为规范：」
-/
def check_92cac1c3cecb_15 := review .obligation 5
theorem rule_92cac1c3cecb_15 (xs : List Item) :
    check_92cac1c3cecb_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_92cac1c3cecb_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_92cac1c3cecb_15 (List.replicate 5 .yes) = .clear := by decide
example : check_92cac1c3cecb_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_92cac1c3cecb_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第十六条　在绿色环保生活方面，应当遵守下列文明行为规范：
（一）参加植树造林、护林、养绿护绿等活动；
（二）优先选择公共交通工具、非机动车、步行等绿色出行方式；
（三）节约水、电、气等资源；
（四）珍惜粮食，适量备餐、点餐，杜绝浪费；
（五）提倡分餐制、使用公勺公筷，文明饮酒；
（六）减少或者不使用一次性用品，节约使用办公用品；
（七）其他绿色环保生活文明行为规范。
分项义务 · 「在绿色环保生活方面，应当遵守下列文明行为规范：」
-/
def check_92cac1c3cecb_16 := review .obligation 7
theorem rule_92cac1c3cecb_16 (xs : List Item) :
    check_92cac1c3cecb_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_92cac1c3cecb_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_92cac1c3cecb_16 (List.replicate 7 .yes) = .clear := by decide
example : check_92cac1c3cecb_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_92cac1c3cecb_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第十七条　在网络文明方面，应当遵守下列文明行为规范：
（一）维护安全、健康、清朗的网络环境；
（二）文明互动，理性表达，尊重他人权利；
（三）自觉抵制互联网违法和不良信息；
（四）按照未成年人网络保护要求，引导未成年人正确用网和提高安全防范意识；
（五）其他网络文明行为规范。
分项义务 · 「在网络文明方面，应当遵守下列文明行为规范：」
-/
def check_92cac1c3cecb_17 := review .obligation 5
theorem rule_92cac1c3cecb_17 (xs : List Item) :
    check_92cac1c3cecb_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_92cac1c3cecb_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_92cac1c3cecb_17 (List.replicate 5 .yes) = .clear := by decide
example : check_92cac1c3cecb_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_92cac1c3cecb_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第十八条　在城乡社区公共文明方面，应当遵守下列文明行为规范：
（一）遵守居民公约、村规民约、管理规约，配合居民委员会、村民委员会、物业服务企业依法依规开展工作；
（二）邻里和睦相处、互敬互助，依法、友善处理矛盾纠纷；
（三）装饰装修时遵守作业、作息时间和环境噪声污染防治等有关规定；
（四）使用家用电器、乐器或者进行其他室内娱乐、体育锻炼活动时，控制音量和采取其他有效措施，避免干扰他人正常生活、工作、学习；
（五）主动采取措施防止建筑物的附属物、悬挂物或者搁置物坠落；
（六）在规定区域内为车辆充电；
（七）其他城乡社区公共文明行为规范。
分项义务 · 「在城乡社区公共文明方面，应当遵守下列文明行为规范：」
-/
def check_92cac1c3cecb_18 := review .obligation 7
theorem rule_92cac1c3cecb_18 (xs : List Item) :
    check_92cac1c3cecb_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_92cac1c3cecb_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_92cac1c3cecb_18 (List.replicate 7 .yes) = .clear := by decide
example : check_92cac1c3cecb_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_92cac1c3cecb_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第十九条　在职业精神方面，应当遵守下列文明行为规范：
（一）培育职业精神，热爱本职工作，履行岗位职责；
（二）遵守单位规章制度，保守工作秘密，维护单位集体荣誉；
（三）注重创新创造，推动技能传承；
（四）坚持诚实守信，为服务对象提供优质服务；
（五）乐于助人，主动承担社会责任；
（六）其他职业文明行为规范。
分项义务 · 「在职业精神方面，应当遵守下列文明行为规范：」
-/
def check_92cac1c3cecb_19 := review .obligation 6
theorem rule_92cac1c3cecb_19 (xs : List Item) :
    check_92cac1c3cecb_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_92cac1c3cecb_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_92cac1c3cecb_19 (List.replicate 6 .yes) = .clear := by decide
example : check_92cac1c3cecb_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_92cac1c3cecb_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第二十条　在文明家庭建设方面，应当遵守下列文明行为规范：
（一）弘扬家庭美德，树立和传承优良家风和家训；
（二）履行抚养、赡养、扶养义务；
（三）家庭成员互敬互爱、和睦相处、平等相待，支持彼此事业，共同承担家务；
（四）孝敬长辈，给予老年人陪伴和精神慰藉；
（五）尊重未成年人人格尊严，保护未成年人隐私权和个人信息，保障未成年人合法权益；
（六）关爱未成年人健康成长，重视言传身教，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯；
（七）其他家庭文明行为规范。
分项义务 · 「在文明家庭建设方面，应当遵守下列文明行为规范：」
-/
def check_92cac1c3cecb_20 := review .obligation 7
theorem rule_92cac1c3cecb_20 (xs : List Item) :
    check_92cac1c3cecb_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_92cac1c3cecb_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_92cac1c3cecb_20 (List.replicate 7 .yes) = .clear := by decide
example : check_92cac1c3cecb_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_92cac1c3cecb_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第二十一条　在移风易俗方面，应当遵守下列文明行为规范：
（一）节俭办理婚丧和生日庆典等事宜，提倡不收礼金；
（二）提倡海葬、树葬、花坛葬、草坪葬等生态殡葬方式，不在公共场所抛洒、焚烧丧葬用品；
（三）提倡网上祭扫、鲜花祭扫、集体祭扫等祭扫方式；
（四）其他移风易俗文明行为规范。
分项义务 · 「在移风易俗方面，应当遵守下列文明行为规范：」
-/
def check_92cac1c3cecb_21 := review .obligation 4
theorem rule_92cac1c3cecb_21 (xs : List Item) :
    check_92cac1c3cecb_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_92cac1c3cecb_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_92cac1c3cecb_21 (List.replicate 4 .yes) = .clear := by decide
example : check_92cac1c3cecb_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_92cac1c3cecb_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文
第二条　本市行政区域内旅游者的旅游活动和旅游的规划编制、产业促进、基础设施建设、公共服务、经营规范、权益保护、安全以及相关的监督管理，适用本条例。
地域和事项 · 「本市行政区域内旅游者的旅游活动和旅游的规划编制、产业促进、基础设施建设、公共服务、经营规范、权益保护、安全以及相关的监督管理，适用本条例。」
-/
def domain_9154d71e5356_2 : Domain := ⟨"江苏省", "苏州市", "旅游者的旅游活动和旅游的规划编制、产业促进、基础设施建设、公共服务、经营规范、权益保护、安全以及相关的监督管理", false⟩
def check_9154d71e5356_2 := route domain_9154d71e5356_2
theorem rule_9154d71e5356_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9154d71e5356_2 p c fact other = .included ↔ territory domain_9154d71e5356_2 p c ∧
    fact domain_9154d71e5356_2.subject = .yes ∧ (domain_9154d71e5356_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9154d71e5356_2 p c fact other
example : check_9154d71e5356_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_9154d71e5356_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9154d71e5356_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文
第三条　本市行政区域内档案的收集、整理、保护、利用和管理，适用本条例。
地域和事项 · 「本市行政区域内档案的收集、整理、保护、利用和管理，适用本条例。」
-/
def domain_3bcc3d766935_3 : Domain := ⟨"江苏省", "苏州市", "档案的收集、整理、保护、利用和管理", false⟩
def check_3bcc3d766935_3 := route domain_3bcc3d766935_3
theorem rule_3bcc3d766935_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3bcc3d766935_3 p c fact other = .included ↔ territory domain_3bcc3d766935_3 p c ∧
    fact domain_3bcc3d766935_3.subject = .yes ∧ (domain_3bcc3d766935_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_3bcc3d766935_3 p c fact other
example : check_3bcc3d766935_3 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_3bcc3d766935_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3bcc3d766935_3 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文
第十三条　市、县级市（区）、镇（街道）人民政府应当设立河长制工作机构，履行下列职责：
（一）负责河长制工作的组织实施，研究制定相关管理规定，安排年度工作任务；
（二）负责总河长、河长确定事项的督促落实，对河长制工作和河长履职情况进行检查、评价，协调处理跨界河道相关河长制工作；
（三）承担河长履职专业培训和技术指导工作，组织建立河长管理信息系统；
（四）总河长、河长交办的其他事项。
分项义务 · 「市、县级市（区）、镇（街道）人民政府应当设立河长制工作机构，履行下列职责：」
-/
def check_11feb2690c8f_13 := review .obligation 4
theorem rule_11feb2690c8f_13 (xs : List Item) :
    check_11feb2690c8f_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_11feb2690c8f_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_11feb2690c8f_13 (List.replicate 4 .yes) = .clear := by decide
example : check_11feb2690c8f_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_11feb2690c8f_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文
第二条　本市行政区域内的洞庭山碧螺春茶的保护和管理及相关活动，适用本条例。
本条例所称洞庭山碧螺春茶，是指制茶的幼嫩芽叶采自本市东山镇（洞庭东山）、金庭镇（洞庭西山），种植模式以茶果复合系统为主，茶树品种以洞庭山群体小叶种为主或者选用经审定的良种进行繁育、栽培的茶树，采用鲜叶拣剔、高温杀青、热揉成形、搓团显毫、文火干燥等制作工艺，具有纤细多毫、卷曲呈螺、嫩香持久、滋味鲜醇、回味甘甜主要品质特征的绿茶。
本条例所称茶果复合系统，是指以茶树为主，在茶园中嵌种枇杷、柑橘、杨梅、板栗、梅树等果树的农业生产系统。
地域和事项 · 「本市行政区域内的洞庭山碧螺春茶的保护和管理及相关活动，适用本条例。」
-/
def domain_00c0b51e63f3_2 : Domain := ⟨"江苏省", "苏州市", "的洞庭山碧螺春茶的保护和管理及相关活动", false⟩
def check_00c0b51e63f3_2 := route domain_00c0b51e63f3_2
theorem rule_00c0b51e63f3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_00c0b51e63f3_2 p c fact other = .included ↔ territory domain_00c0b51e63f3_2 p c ∧
    fact domain_00c0b51e63f3_2.subject = .yes ∧ (domain_00c0b51e63f3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_00c0b51e63f3_2 p c fact other
example : check_00c0b51e63f3_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_00c0b51e63f3_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_00c0b51e63f3_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文
第二条　在本市行政区域内开展生态补偿活动，适用本条例。
地域和事项 · 「在本市行政区域内开展生态补偿活动，适用本条例。」
-/
def domain_e4caa582a66f_2 : Domain := ⟨"江苏省", "苏州市", "开展生态补偿活动", false⟩
def check_e4caa582a66f_2 := route domain_e4caa582a66f_2
theorem rule_e4caa582a66f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4caa582a66f_2 p c fact other = .included ↔ territory domain_e4caa582a66f_2 p c ∧
    fact domain_e4caa582a66f_2.subject = .yes ∧ (domain_e4caa582a66f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4caa582a66f_2 p c fact other
example : check_e4caa582a66f_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_e4caa582a66f_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4caa582a66f_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第二条　本市行政区域内电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急救援和监督管理等活动，适用本条例。
本条例所称电梯，是指按照国家规定的特种设备目录确定的电梯，包括乘客电梯、载货电梯、自动扶梯和自动人行道等。
地域和事项 · 「本市行政区域内电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急救援和监督管理等活动，适用本条例。」
-/
def domain_e4260a4354b5_2 : Domain := ⟨"江苏省", "苏州市", "电梯的选型配置、生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急救援和监督管理等活动", false⟩
def check_e4260a4354b5_2 := route domain_e4260a4354b5_2
theorem rule_e4260a4354b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4260a4354b5_2 p c fact other = .included ↔ territory domain_e4260a4354b5_2 p c ∧
    fact domain_e4260a4354b5_2.subject = .yes ∧ (domain_e4260a4354b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4260a4354b5_2 p c fact other
example : check_e4260a4354b5_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_e4260a4354b5_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4260a4354b5_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第二十一条　物业服务企业作为电梯使用单位的，还应当遵守下列规定：
（一）在物业服务合同中约定电梯安全使用管理和修理、改造、更新、安全评估等费用的筹集、使用方面的权利、义务和责任；
（二）电梯发生故障影响正常使用，或者经检验存在事故隐患的，及时向电梯所有权人或者业主委员会报告；
（三）在物业管理区域的显著位置及时公开电梯更新、重大修理、改造、动用维修资金等重大事项相关信息。
分项义务 · 「物业服务企业作为电梯使用单位的，还应当遵守下列规定：」
-/
def check_e4260a4354b5_21 := review .obligation 3
theorem rule_e4260a4354b5_21 (xs : List Item) :
    check_e4260a4354b5_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e4260a4354b5_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e4260a4354b5_21 (List.replicate 3 .yes) = .clear := by decide
example : check_e4260a4354b5_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_e4260a4354b5_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《苏州市禁止开山采石条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
原文
第二条　在本市行政区域内对山体进行开采砂、石、土的活动，适用本条例。
地域和事项 · 「在本市行政区域内对山体进行开采砂、石、土的活动，适用本条例。」
-/
def domain_c9844a72defe_2 : Domain := ⟨"江苏省", "苏州市", "对山体进行开采砂、石、土的活动", false⟩
def check_c9844a72defe_2 := route domain_c9844a72defe_2
theorem rule_c9844a72defe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c9844a72defe_2 p c fact other = .included ↔ territory domain_c9844a72defe_2 p c ∧
    fact domain_c9844a72defe_2.subject = .yes ∧ (domain_c9844a72defe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c9844a72defe_2 p c fact other
example : check_c9844a72defe_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_c9844a72defe_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c9844a72defe_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文
第二条　本市行政区域内禁止燃放烟花爆竹及相关监督管理活动，适用本条例。
本条例所称烟花爆竹，是指用火药制成的，能产生烟光、声响的各种烟花、鞭炮和礼花弹等制品。
地域和事项 · 「本市行政区域内禁止燃放烟花爆竹及相关监督管理活动，适用本条例。」
-/
def domain_0e1e336e9ed1_2 : Domain := ⟨"江苏省", "苏州市", "禁止燃放烟花爆竹及相关监督管理活动", false⟩
def check_0e1e336e9ed1_2 := route domain_0e1e336e9ed1_2
theorem rule_0e1e336e9ed1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e1e336e9ed1_2 p c fact other = .included ↔ territory domain_0e1e336e9ed1_2 p c ∧
    fact domain_0e1e336e9ed1_2.subject = .yes ∧ (domain_0e1e336e9ed1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e1e336e9ed1_2 p c fact other
example : check_0e1e336e9ed1_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_0e1e336e9ed1_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e1e336e9ed1_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文
第二条　本市行政区域内的科技创新促进活动，适用本条例。
地域和事项 · 「本市行政区域内的科技创新促进活动，适用本条例。」
-/
def domain_89dce6e46fe9_2 : Domain := ⟨"江苏省", "苏州市", "的科技创新促进活动", false⟩
def check_89dce6e46fe9_2 := route domain_89dce6e46fe9_2
theorem rule_89dce6e46fe9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_89dce6e46fe9_2 p c fact other = .included ↔ territory domain_89dce6e46fe9_2 p c ∧
    fact domain_89dce6e46fe9_2.subject = .yes ∧ (domain_89dce6e46fe9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_89dce6e46fe9_2 p c fact other
example : check_89dce6e46fe9_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_89dce6e46fe9_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_89dce6e46fe9_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文
第二条　本市行政区域内精神卫生服务体系建设、全民心理健康促进、精神障碍预防和治疗、精神障碍患者康复等活动，适用本条例。
地域和事项 · 「本市行政区域内精神卫生服务体系建设、全民心理健康促进、精神障碍预防和治疗、精神障碍患者康复等活动，适用本条例。」
-/
def domain_d5bf01dbb330_2 : Domain := ⟨"江苏省", "苏州市", "精神卫生服务体系建设、全民心理健康促进、精神障碍预防和治疗、精神障碍患者康复等活动", false⟩
def check_d5bf01dbb330_2 := route domain_d5bf01dbb330_2
theorem rule_d5bf01dbb330_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5bf01dbb330_2 p c fact other = .included ↔ territory domain_d5bf01dbb330_2 p c ∧
    fact domain_d5bf01dbb330_2.subject = .yes ∧ (domain_d5bf01dbb330_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5bf01dbb330_2 p c fact other
example : check_d5bf01dbb330_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_d5bf01dbb330_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5bf01dbb330_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文
第二十条　精神障碍患者的监护人应当依法确定。监护人应当履行下列职责：
（一）参加相关培训，提升精神卫生知识水平，增强患者护理和自我保护以及意外事件预防、应对、处置能力；
（二）妥善看护未住院治疗的精神障碍患者，防止其伤害自身、危害他人或者社会；
（三）为无能力办理住院、出院手续的精神障碍患者办理相关手续；
（四）按照医嘱督促、协助精神障碍患者按时服药、接受随访或者治疗；
（五）协助精神障碍患者接受康复治疗、进行康复训练和职业技能训练；
（六）患者出现危害公共安全、危害他人安全或者有伤害自身行为的，及时报告所在地公安机关和村民委员会、居民委员会，协助做好应急处置；
（七）法律、法规规定的其他责任。
分项义务 · 「监护人应当履行下列职责：」
-/
def check_d5bf01dbb330_20 := review .obligation 7
theorem rule_d5bf01dbb330_20 (xs : List Item) :
    check_d5bf01dbb330_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d5bf01dbb330_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d5bf01dbb330_20 (List.replicate 7 .yes) = .clear := by decide
example : check_d5bf01dbb330_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_d5bf01dbb330_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文
第二十九条　设立心理咨询机构的，应当依法办理相应手续。
心理咨询机构及其从业人员应当遵守下列规定：
（一）实行心理咨询机构从业人员实名服务；
（二）向接受咨询服务者告知心理咨询服务的性质以及相关的权利和义务；
（三）未经接受咨询服务者同意，不得对咨询过程进行录音、录像，确实需要进行案例讨论或者采用案例进行教学、科研的，应当隐去可能据以辨认接受咨询服务者身份的有关信息；
（四）发现接受咨询服务者可能患有精神障碍的，应当建议其到精神卫生医疗机构就诊；
（五）心理咨询从业人员定期参加卫生健康行政部门组织的免费规范化培训。
鼓励建立心理咨询服务行业组织。心理咨询服务行业组织应当建立管理制度和服务规范，对成员进行业务指导，督促成员依法开展心理咨询服务活动，引导行业健康发展。卫生健康行政部门应当对心理咨询服务行业组织的建立和活动开展进行指导和管理。
分项义务 · 「心理咨询机构及其从业人员应当遵守下列规定：」
-/
def check_d5bf01dbb330_29 := review .obligation 5
theorem rule_d5bf01dbb330_29 (xs : List Item) :
    check_d5bf01dbb330_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d5bf01dbb330_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d5bf01dbb330_29 (List.replicate 5 .yes) = .clear := by decide
example : check_d5bf01dbb330_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_d5bf01dbb330_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文
第二条　本市行政区域内节约用水及其相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内节约用水及其相关监督管理活动，适用本条例。」
-/
def domain_768ada05973f_2 : Domain := ⟨"江苏省", "苏州市", "节约用水及其相关监督管理活动", false⟩
def check_768ada05973f_2 := route domain_768ada05973f_2
theorem rule_768ada05973f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_768ada05973f_2 p c fact other = .included ↔ territory domain_768ada05973f_2 p c ∧
    fact domain_768ada05973f_2.subject = .yes ∧ (domain_768ada05973f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_768ada05973f_2 p c fact other
example : check_768ada05973f_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_768ada05973f_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_768ada05973f_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文
第三十条　在车站、车厢或者其他轨道交通设施内，禁止下列行为：
（一）擅自从事销售、派发印刷品、广告宣传等活动；
（二）堆放杂物或者停放车辆；
（三）随意涂写、刻画、张贴或者悬挂物品；
（四）吸烟，随地吐痰、便溺，乱扔口香糖、果皮、纸屑等废弃物；
（五）乞讨、卖艺、躺卧、捡拾废旧物品；
（六）在车厢内饮食；
（七）携带自行车、电动车、燃油助力车、充气气球等物品进站、乘车；
（八）使用滑轮鞋、滑板等进站、乘车；
（九）携带活畜（符合规定的导盲犬除外）、活禽，以及其他妨碍轨道交通运营的动物进站、乘车；
（十）其他影响轨道交通公共场所和设施容貌、环境卫生、运营秩序的行为。
分项禁止 · 「在车站、车厢或者其他轨道交通设施内，禁止下列行为：」
-/
def check_b805f67a0e0e_30 := review .prohibition 10
theorem rule_b805f67a0e0e_30 (xs : List Item) :
    check_b805f67a0e0e_30 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_b805f67a0e0e_30 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_b805f67a0e0e_30 (List.replicate 10 .no) = .clear := by decide
example : check_b805f67a0e0e_30 (List.replicate 10 .unknown) = .pending := by decide
example : check_b805f67a0e0e_30 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第二十六条　上道路行驶的机动车应当符合下列规定：
（一）车窗不得使用镜面反光遮阳膜；
（二）不得在汽车外车身放置、粘贴影响交通安全的物品；
（三）使用统一的号牌固封装置，不得使用可变式、可更换号牌装置；
（四）不得在号牌上安装、喷涂、粘贴反光材料，号牌变形、残缺、褪色及字迹模糊的，及时申请换领；
（五）临时号牌粘贴在汽车前、后窗规定位置；
（六）客运车辆、校车、危险货物运输车辆、工程运输车辆、重型载货汽车、半挂牵引车应当安装和使用符合国家标准的具有行驶记录功能和卫星定位功能的装置，相关道路运输单位应当对其车辆运行情况进行实时监控，并保证其信息监控系统与有关道路交通安全管理部门的监控设施、设备实时连通；
（七）不得拆除消音装置；
（八）摩托车不得安装棚架装置；
（九）法律、法规的其他规定。
上道路行驶的非机动车不得拼装，不得加装车篷、车厢等改变外形结构影响行驶安全的装置。
分项义务 · 「上道路行驶的机动车应当符合下列规定：」
-/
def check_8c99fac24514_26 := review .obligation 9
theorem rule_8c99fac24514_26 (xs : List Item) :
    check_8c99fac24514_26 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8c99fac24514_26 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8c99fac24514_26 (List.replicate 9 .yes) = .clear := by decide
example : check_8c99fac24514_26 (List.replicate 9 .unknown) = .pending := by decide
example : check_8c99fac24514_26 (List.replicate 8 .no) = .wrongCount := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第二十九条　道路运输单位应当制定、落实车辆和驾驶人安全管理制度，并履行下列职责：
（一）明确道路交通安全管理员；
（二）定期查验驾驶人驾驶资格；
（三）督促驾驶人及时纠正和处理道路交通安全违法行为；
（四）加强对驾驶人的道路交通安全知识、心理健康知识的宣传教育；
（五）发现行驶中的运输车辆存在超速、超载、超限、超员或者驾驶人疲劳驾驶等影响道路交通安全情形的，应当及时提醒纠正；
（六）对车辆安全隐患进行排查和消除；
（七）协助有关部门处理道路交通事故。
道路运输单位发现驾驶人吸食、注射毒品或者长期服用依赖性精神药品成瘾尚未戒除的，或者有器质性心脏病、癫痫病、美尼尔氏症、眩晕症、癔病、震颤麻痹、精神病、痴呆以及影响肢体活动的神经系统疾病等妨碍安全驾驶疾病的，不得安排其从事机动车驾驶，并向公安机关交通管理部门报告。
分项义务 · 「道路运输单位应当制定、落实车辆和驾驶人安全管理制度，并履行下列职责：」
-/
def check_8c99fac24514_29 := review .obligation 7
theorem rule_8c99fac24514_29 (xs : List Item) :
    check_8c99fac24514_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8c99fac24514_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8c99fac24514_29 (List.replicate 7 .yes) = .clear := by decide
example : check_8c99fac24514_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_8c99fac24514_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第三十二条　公交专用车道通行应当遵守下列规定：
（一）公共汽车在公交专用车道内通行，遇到转弯或者遇有障碍时，可以临时借用其他车道行驶，转弯或者超越障碍后应当及时驶回公交专用车道；
（二）校车在接送中小学生、幼儿时，可以在公交专用车道行驶；
（三）单位接送职工的大型客车，在接送职工上下班时，可以借用指定的公交专用车道行驶；
（四）正在执行紧急任务的警车、消防救援车、救护车、工程救险车，可以借用公交专用车道行驶；
（五）未设置单独右转弯车道的，其他车辆应当按照交通标志、交通标线借用公交专用车道右转弯；
（六）遇特殊情况时，在交通警察指挥下，其他车辆可以借用公交专用车道行驶。
分项义务 · 「公交专用车道通行应当遵守下列规定：」
-/
def check_8c99fac24514_32 := review .obligation 6
theorem rule_8c99fac24514_32 (xs : List Item) :
    check_8c99fac24514_32 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8c99fac24514_32 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8c99fac24514_32 (List.replicate 6 .yes) = .clear := by decide
example : check_8c99fac24514_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_8c99fac24514_32 (List.replicate 5 .no) = .wrongCount := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第三十三条　机动车在城市快速路上通行，除遵守法律、行政法规和省地方性法规有关通行规定外，还应当遵守下列规定：
（一）除遇有障碍、发生故障等必须停车的情况外，禁止停车、上下人员、装卸货物或者检修车辆；
（二）除清障救援车辆外，禁止其他车辆拖曳故障车、事故车；
（三）清障救援车辆在执行清障救援任务时，应当开启标志灯具和危险报警闪光灯，并设置必要的安全警戒区。
在城市快速路上，车辆发生故障无法移动、妨碍其他车辆正常通行的，驾驶人应当立即报警并采取必要的警示措施。公安机关交通管理部门应当立即通知清障单位将故障车免费拖移至城市快速路以外不妨碍道路交通的地点。
本条例所称城市快速路，是指设有中央分隔带，采用立体交叉与控制出入，供车辆以较快速度行驶的城市道路。
分项义务 · 「机动车在城市快速路上通行，除遵守法律、行政法规和省地方性法规有关通行规定外，还应当遵守下列规定：」
-/
def check_8c99fac24514_33 := review .obligation 3
theorem rule_8c99fac24514_33 (xs : List Item) :
    check_8c99fac24514_33 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8c99fac24514_33 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8c99fac24514_33 (List.replicate 3 .yes) = .clear := by decide
example : check_8c99fac24514_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_8c99fac24514_33 (List.replicate 2 .no) = .wrongCount := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第三十六条　在道路上驾驶非机动车，应当遵守下列规定：
（一）不得以手持方式使用电子设备，或者有其他妨碍安全驾驶非机动车的行为，乘车人应当正向骑坐并不得撑伞；
（二）行经有交通信号灯控制的路口，应当依次通行，遇有先被放行的车辆、行人尚未通过路口的，让其先行；
（三）经过公交站台、学校、医院等路段时，应当减速慢行，注意避让行人；
（四）行经人行横道时，应当减速慢行，遇行人正在通过人行横道时，应当停车让行；
（五）通过设有危险标志的路段时，应当减速慢行或者下车推行；
（六）驾驶残疾人机动轮椅车应当携带准驾证、残疾人证；
（七）驾驶、乘坐电动自行车应当按照规定佩戴安全头盔；
（八）法律、法规的其他规定。
分项义务 · 「在道路上驾驶非机动车，应当遵守下列规定：」
-/
def check_8c99fac24514_36 := review .obligation 8
theorem rule_8c99fac24514_36 (xs : List Item) :
    check_8c99fac24514_36 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8c99fac24514_36 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8c99fac24514_36 (List.replicate 8 .yes) = .clear := by decide
example : check_8c99fac24514_36 (List.replicate 8 .unknown) = .pending := by decide
example : check_8c99fac24514_36 (List.replicate 7 .no) = .wrongCount := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第四十六条　有下列情形之一的，公安机关交通管理部门应当通过移动互联网应用程序、手机短信或者邮寄等方式提醒在本市注册登记的机动车所有人、管理人或者驾驶人：
（一）道路交通安全违法行为记分达九分以上的；
（二）交通技术监控设备记录的同一车辆在同一地点的同一道路交通安全违法行为达三次的，但违反交通信号灯和超速等严重道路交通安全违法行为除外；
（三）逾期未办理驾驶证审验、换发手续的；
（四）逾期未办理车辆安全技术检验手续的；
（五）机动车临近报废期的；
（六）其他需要告知的事项。
列举情形之一 · 「有下列情形之一的，公安机关交通管理部门应当通过移动互联网应用程序、手机短信或者邮寄等方式提醒在本市注册登记的机动车所有人、管理人或者驾驶人：」
-/
def check_8c99fac24514_46 := review .alternative 6
theorem rule_8c99fac24514_46 (xs : List Item) :
    check_8c99fac24514_46 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_8c99fac24514_46 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_8c99fac24514_46 (List.replicate 6 .no) = .clear := by decide
example : check_8c99fac24514_46 (List.replicate 6 .unknown) = .pending := by decide
example : check_8c99fac24514_46 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文
第二条　本市行政区域内长江防洪工程的管理，适用本条例。
本条例所称长江防洪工程，是指宣泄和抵御长江洪水的堤防、涵、闸、泵站等各类建筑物、构筑物及辅助设施（以下简称防洪工程）。
地域和事项 · 「本市行政区域内长江防洪工程的管理，适用本条例。」
-/
def domain_0f3546ea7ea9_2 : Domain := ⟨"江苏省", "苏州市", "长江防洪工程的管理", false⟩
def check_0f3546ea7ea9_2 := route domain_0f3546ea7ea9_2
theorem rule_0f3546ea7ea9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f3546ea7ea9_2 p c fact other = .included ↔ territory domain_0f3546ea7ea9_2 p c ∧
    fact domain_0f3546ea7ea9_2.subject = .yes ∧ (domain_0f3546ea7ea9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f3546ea7ea9_2 p c fact other
example : check_0f3546ea7ea9_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_0f3546ea7ea9_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f3546ea7ea9_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文
第十三条　相关政府履行下列职责：
（一）明确相应的保护机构，具体负责阳澄湖水源水质保护工作；
（二）组织实施阳澄湖水源水质保护计划；
（三）采取有效措施，优化产业结构，发展绿色经济；
（四）严格控制工业污染、城镇生活污染，防治农业面源污染，实现水质控制目标；
（五）加强阳澄湖水源水质保护基础设施建设；
（六）组织开展集中式供水水源地达标建设管理以及蓝藻打捞、水草管护；
（七）法律、法规规定的其他职责。
相关政府应当定期向同级人民代表大会常务委员会和市人民政府报告保护工作情况。
分项义务 · 「相关政府履行下列职责：」
-/
def check_82c769c05924_13 := review .obligation 7
theorem rule_82c769c05924_13 (xs : List Item) :
    check_82c769c05924_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_82c769c05924_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_82c769c05924_13 (List.replicate 7 .yes) = .clear := by decide
example : check_82c769c05924_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_82c769c05924_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文
第十四条　市生态环境主管部门履行下列职责：
（一）制定阳澄湖水质控制目标，对保护区内污染源实施重点污染物排放总量控制；
（二）依法审批建设项目生态环境影响报告书、生态环境影响报告表；
（三）依法负责保护区内排污口设置审批、登记和监督管理；
（四）依法查处排放、倾倒、处置工业废水或者危险废物等违法行为；
（五）开展湖体和主要入湖河道水质监测、重点污染源监督性监测、养殖尾水排放监测，完善水质自动监测系统；
（六）开展阳澄湖蓝藻监测预警，研究富营养化治理等措施对策；
（七）法律、法规规定的其他职责。
分项义务 · 「市生态环境主管部门履行下列职责：」
-/
def check_82c769c05924_14 := review .obligation 7
theorem rule_82c769c05924_14 (xs : List Item) :
    check_82c769c05924_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_82c769c05924_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_82c769c05924_14 (List.replicate 7 .yes) = .clear := by decide
example : check_82c769c05924_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_82c769c05924_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文
第十五条　市自然资源和规划部门履行下列职责：
（一）按照国土空间规划，对保护区内自然资源开发和利用，以及国土空间开发保护工作实施监督管理；
（二）依据阳澄湖保护区控制性规划，对一、二级保护区内的建设项目依法进行统一规划管理；
（三）组织实施保护区内有关国土空间重要生态系统保护和修复重大工程；
（四）法律、法规规定的其他职责。
分项义务 · 「市自然资源和规划部门履行下列职责：」
-/
def check_82c769c05924_15 := review .obligation 4
theorem rule_82c769c05924_15 (xs : List Item) :
    check_82c769c05924_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_82c769c05924_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_82c769c05924_15 (List.replicate 4 .yes) = .clear := by decide
example : check_82c769c05924_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_82c769c05924_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文
第十六条　市水务部门履行下列职责：
（一）实施保护区内的取水许可；
（二）参与建设项目生态环境影响报告书、生态环境影响报告表的水环境影响论证；
（三）编制阳澄湖岸线利用和保护规划，监督岸线开发利用，督促、指导生态岸线建设；
（四）制定水量分配调度方案和区域调水方案，调度沿江水闸的引排运行，保障阳澄湖湖体生态和饮用水水源地水量供给；
（五）负责饮用水供水水质情况监测，与市生态环境主管部门共享主要入湖河道流量、湖体水位等水文数据监测信息；
（六）负责指导保护区内城镇、农村生活污水收集和处理等基础设施规划、建设和运行；
（七）组织指导蓝藻的巡查、打捞和处置工作；
（八）指导水环境治理和水生态修复工作；
（九）制定供水突发事件应急预案；
（十）依法查处擅自圈围水域、改变堤坝功能、利用滩地等违法行为；
（十一）法律、法规规定的其他职责。
分项义务 · 「市水务部门履行下列职责：」
-/
def check_82c769c05924_16 := review .obligation 11
theorem rule_82c769c05924_16 (xs : List Item) :
    check_82c769c05924_16 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_82c769c05924_16 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_82c769c05924_16 (List.replicate 11 .yes) = .clear := by decide
example : check_82c769c05924_16 (List.replicate 11 .unknown) = .pending := by decide
example : check_82c769c05924_16 (List.replicate 10 .no) = .wrongCount := by decide

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文
第十七条　市农业农村部门履行下列职责：
（一）依法确定种植、养殖规模，指导农业生产经营者科学种植、养殖，科学合理安全使用农业投入品，指导农业固体废物回收利用体系建设；
（二）开展水产养殖尾水治理，确保尾水达标排放；
（三）监督管理阳澄湖围栏围网养殖规模和范围以及取得行政许可的渔业养殖活动，定期巡查养殖投入品；
（四）查处保护区内非法捕捞和违法养殖行为；
（五）开展阳澄湖鱼类资源调查和评估，科学调控鱼类种群；
（六）法律、法规规定的其他职责。
分项义务 · 「市农业农村部门履行下列职责：」
-/
def check_82c769c05924_17 := review .obligation 6
theorem rule_82c769c05924_17 (xs : List Item) :
    check_82c769c05924_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_82c769c05924_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_82c769c05924_17 (List.replicate 6 .yes) = .clear := by decide
example : check_82c769c05924_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_82c769c05924_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文
第二十四条　在一级保护区内除禁止第二十二条、第二十三条规定的行为外，还禁止下列行为：
（一）新建、改建、扩建与取水设施以及保护水源无关的一切建设项目；
（二）设置排污口；
（三）在滩地、堤坡种植农作物；
（四）航行、停靠船舶、排筏，执行公务的除外；
（五）放养畜禽，设置鱼罾、鱼簖或者以其他方式从事渔业捕捞，进行围网、网栏和网箱养殖等渔业活动；
（六）旅游、游泳、垂钓以及其他可能污染饮用水水体的活动；
（七）法律、法规禁止的其他行为。
分项禁止 · 「在一级保护区内除禁止第二十二条、第二十三条规定的行为外，还禁止下列行为：」
-/
def check_82c769c05924_24 := review .prohibition 7
theorem rule_82c769c05924_24 (xs : List Item) :
    check_82c769c05924_24 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_82c769c05924_24 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_82c769c05924_24 (List.replicate 7 .no) = .clear := by decide
example : check_82c769c05924_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_82c769c05924_24 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文
第二十八条　保护区内直接或者间接向水体排放水污染物的单位，应当遵守下列规定：
（一）按照国家规定制定突发生态环境事件应急预案，报生态环境等有关部门备案；
（二）建立、健全污染防治责任制度，明确单位负责人和相关人员的责任，接受有关部门的监督检查；
（三）当发生事故或者其他突发生态环境事件，造成或者可能造成水体污染的，应当立即启动突发生态环境事件应急预案，采取隔离等应急措施，防止或者消除污染，并按照有关规定报告市人民政府、相关政府或者生态环境主管部门；
（四）改建、扩建项目应当削减污染物排放量，污染防治设施处理能力不得低于相应生产系统的污染物产生量；
（五）法律、法规规定的其他要求。
分项义务 · 「保护区内直接或者间接向水体排放水污染物的单位，应当遵守下列规定：」
-/
def check_82c769c05924_28 := review .obligation 5
theorem rule_82c769c05924_28 (xs : List Item) :
    check_82c769c05924_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_82c769c05924_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_82c769c05924_28 (List.replicate 5 .yes) = .clear := by decide
example : check_82c769c05924_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_82c769c05924_28 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
