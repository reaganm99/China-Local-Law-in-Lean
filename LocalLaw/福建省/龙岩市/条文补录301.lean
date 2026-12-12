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

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文
第二条　本市行政区域内各类中小学校（含全日制小学、初中、普通高中、中等职业学校、特殊教育学校）、幼儿园的规划建设，适用本条例。
地域和事项 · 「本市行政区域内各类中小学校（含全日制小学、初中、普通高中、中等职业学校、特殊教育学校）、幼儿园的规划建设，适用本条例。」
-/
def domain_7629b2acbbe3_2 : Domain := ⟨"福建省", "龙岩市", "各类中小学校（含全日制小学、初中、普通高中、中等职业学校、特殊教育学校）、幼儿园的规划建设", false⟩
def check_7629b2acbbe3_2 := route domain_7629b2acbbe3_2
theorem rule_7629b2acbbe3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7629b2acbbe3_2 p c fact other = .included ↔ territory domain_7629b2acbbe3_2 p c ∧
    fact domain_7629b2acbbe3_2.subject = .yes ∧ (domain_7629b2acbbe3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7629b2acbbe3_2 p c fact other
example : check_7629b2acbbe3_2 "福建省" "龙岩市" (fun _ => .yes) .no = .included := by decide
example : check_7629b2acbbe3_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7629b2acbbe3_2 "福建省" "龙岩市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文
第二条　本市行政区域内农村人居环境治理及其有关管理活动，适用本条例。
地域和事项 · 「本市行政区域内农村人居环境治理及其有关管理活动，适用本条例。」
-/
def domain_3599a8bb4526_2 : Domain := ⟨"福建省", "龙岩市", "农村人居环境治理及其有关管理活动", false⟩
def check_3599a8bb4526_2 := route domain_3599a8bb4526_2
theorem rule_3599a8bb4526_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3599a8bb4526_2 p c fact other = .included ↔ territory domain_3599a8bb4526_2 p c ∧
    fact domain_3599a8bb4526_2.subject = .yes ∧ (domain_3599a8bb4526_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3599a8bb4526_2 p c fact other
example : check_3599a8bb4526_2 "福建省" "龙岩市" (fun _ => .yes) .no = .included := by decide
example : check_3599a8bb4526_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3599a8bb4526_2 "福建省" "龙岩市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文
第三十三条　农村垃圾的收集、转运应当遵守下列规定：
（一）定期清运；
（二）对已经分类的生活垃圾分装运输；
（三）采取密闭等措施防止运输过程中丢弃、扬撒、遗漏垃圾以及滴漏污水；
（四）及时清理作业场地，保持生活垃圾中转站、生活垃圾收集转运场所及其周边环境干净整洁；
（五）法律、法规有关垃圾收集、转运的其他规定。
分项义务 · 「农村垃圾的收集、转运应当遵守下列规定：」
-/
def check_3599a8bb4526_33 := review .obligation 5
theorem rule_3599a8bb4526_33 (xs : List Item) :
    check_3599a8bb4526_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3599a8bb4526_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3599a8bb4526_33 (List.replicate 5 .yes) = .clear := by decide
example : check_3599a8bb4526_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_3599a8bb4526_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文
第四十四条　任何单位和个人都应当自觉维护水体清洁，不得实施下列行为：
（一）向河道、水库、沟渠等水体排放粪便、污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物；
（二）向公共场所、村庄道路倾倒生活污水；
（三）损毁污水管网和污水处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物；
（四）擅自闲置、关闭污水处理设施；
（五）其他影响水体清洁的行为。
分项禁止 · 「任何单位和个人都应当自觉维护水体清洁，不得实施下列行为：」
-/
def check_3599a8bb4526_44 := review .prohibition 5
theorem rule_3599a8bb4526_44 (xs : List Item) :
    check_3599a8bb4526_44 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_3599a8bb4526_44 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_3599a8bb4526_44 (List.replicate 5 .no) = .clear := by decide
example : check_3599a8bb4526_44 (List.replicate 5 .unknown) = .pending := by decide
example : check_3599a8bb4526_44 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文
第六条　漳平市人民政府奇和洞遗址保护管理机构具体负责遗址的保护、管理、研究和利用工作，履行下列职责：
（一）负责奇和洞遗址保护规划的具体实施；
（二）保护遗址安全和环境风貌，防火防盗、治理水患、加固危岩，防范水蚀风化等灾害发生；
（三）监测、维护古人类生产生活区域的文物本体；
（四）依法展示出土文物和有关资料，开展学术研究和科普宣传教育，建立遗址信息数据库，向社会提供遗址信息展示服务；
（五）开展日常巡查，及时发现、制止破坏遗址及其环境风貌的行为；
（六）依法配合遗址的考古发掘，会同有关部门对遗址内考古发掘活动进行监督；
（七）其他与遗址保护有关的工作。
分项义务 · 「漳平市人民政府奇和洞遗址保护管理机构具体负责遗址的保护、管理、研究和利用工作，履行下列职责：」
-/
def check_dc40a8f26159_6 := review .obligation 7
theorem rule_dc40a8f26159_6 (xs : List Item) :
    check_dc40a8f26159_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_dc40a8f26159_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_dc40a8f26159_6 (List.replicate 7 .yes) = .clear := by decide
example : check_dc40a8f26159_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_dc40a8f26159_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文
第二条　本条例适用于本市行政区域内林长制的实施。
本条例所称林长制，是指各级林长负责领导、组织、协调责任区域内森林资源保护发展工作的制度。
责任区域内涉及湿地、草地、自然保护地等相关资源保护发展工作的，由林长统筹协调相关责任部门予以落实。
地域和事项 · 「本条例适用于本市行政区域内林长制的实施。」
-/
def domain_76674ea6bbe2_2 : Domain := ⟨"福建省", "龙岩市", "林长制的实施", false⟩
def check_76674ea6bbe2_2 := route domain_76674ea6bbe2_2
theorem rule_76674ea6bbe2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76674ea6bbe2_2 p c fact other = .included ↔ territory domain_76674ea6bbe2_2 p c ∧
    fact domain_76674ea6bbe2_2.subject = .yes ∧ (domain_76674ea6bbe2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_76674ea6bbe2_2 p c fact other
example : check_76674ea6bbe2_2 "福建省" "龙岩市" (fun _ => .yes) .no = .included := by decide
example : check_76674ea6bbe2_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76674ea6bbe2_2 "福建省" "龙岩市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文
第二条　本市行政区域内实施河长制，适用本条例。
地域和事项 · 「本市行政区域内实施河长制，适用本条例。」
-/
def domain_7a4ff55686e5_2 : Domain := ⟨"福建省", "龙岩市", "实施河长制", false⟩
def check_7a4ff55686e5_2 := route domain_7a4ff55686e5_2
theorem rule_7a4ff55686e5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7a4ff55686e5_2 p c fact other = .included ↔ territory domain_7a4ff55686e5_2 p c ∧
    fact domain_7a4ff55686e5_2.subject = .yes ∧ (domain_7a4ff55686e5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7a4ff55686e5_2 p c fact other
example : check_7a4ff55686e5_2 "福建省" "龙岩市" (fun _ => .yes) .no = .included := by decide
example : check_7a4ff55686e5_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7a4ff55686e5_2 "福建省" "龙岩市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文
第九条　市级河长具体履行下列职责：
（一）组织领导责任河湖的管理、保护和治理工作；
（二）协调和督促相关部门和下级人民政府解决责任河湖管理、保护和治理的重大问题；
（三）组织对责任河湖开展巡查工作；
（四）推动建立区域间协调联动机制，协调上下游、左右岸实行联防联控；
（五）完成上级河长和本级总河长交办的实施河长制的其他工作事项。
分项义务 · 「市级河长具体履行下列职责：」
-/
def check_7a4ff55686e5_9 := review .obligation 5
theorem rule_7a4ff55686e5_9 (xs : List Item) :
    check_7a4ff55686e5_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7a4ff55686e5_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7a4ff55686e5_9 (List.replicate 5 .yes) = .clear := by decide
example : check_7a4ff55686e5_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_7a4ff55686e5_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文
第十条　县级河长具体履行下列职责：
（一）协调解决责任河湖管理、保护和治理的重大问题；
（二）部署开展责任河湖的专项治理工作；
（三）组织对责任河湖开展巡查工作；
（四）推动建立部门联动机制，督促相关部门和乡（镇）人民政府、街道办事处处理和解决责任河湖出现的问题，依法查处相关违法行为；
（五）完成上级河长和本级总河长交办的实施河长制的其他工作事项。
分项义务 · 「县级河长具体履行下列职责：」
-/
def check_7a4ff55686e5_10 := review .obligation 5
theorem rule_7a4ff55686e5_10 (xs : List Item) :
    check_7a4ff55686e5_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7a4ff55686e5_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7a4ff55686e5_10 (List.replicate 5 .yes) = .clear := by decide
example : check_7a4ff55686e5_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_7a4ff55686e5_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文
第十一条　乡级河长具体履行下列职责：
（一）协调和督促责任河湖管理、保护和治理具体工作任务的实施，对责任河湖进行巡查，及时处理发现的问题；
（二）对超出职责范围无权处理的问题，履行报告职责；
（三）对村级河长工作进行监督指导；
（四）完成上级河长交办的实施河长制的其他工作事项。
分项义务 · 「乡级河长具体履行下列职责：」
-/
def check_7a4ff55686e5_11 := review .obligation 4
theorem rule_7a4ff55686e5_11 (xs : List Item) :
    check_7a4ff55686e5_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7a4ff55686e5_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7a4ff55686e5_11 (List.replicate 4 .yes) = .clear := by decide
example : check_7a4ff55686e5_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_7a4ff55686e5_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文
第十二条　村级河长协助乡（镇）人民政府、街道办事处开展河湖管理、保护和治理相关工作，履行下列职责：
（一）对责任河湖开展巡查；
（二）对村（居）民开展河湖保护的宣传教育；
（三）督促落实责任水域日常保洁、护堤护岸日常巡查等工作任务；
（四）劝阻、制止危害河湖的相关违法行为，对劝阻、制止无效的，履行报告职责；
（五）协助乡（镇）人民政府、街道办事处做好河湖管理、保护和治理的其他职责。
分项义务 · 「村级河长协助乡（镇）人民政府、街道办事处开展河湖管理、保护和治理相关工作，履行下列职责：」
-/
def check_7a4ff55686e5_12 := review .obligation 5
theorem rule_7a4ff55686e5_12 (xs : List Item) :
    check_7a4ff55686e5_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7a4ff55686e5_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7a4ff55686e5_12 (List.replicate 5 .yes) = .clear := by decide
example : check_7a4ff55686e5_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_7a4ff55686e5_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文
第十三条　各级河道警长是其责任河湖的公安责任人，具体履行下列职责：
（一）参与本行政区域水资源保护和水环境综合治理工作，协助本级河长开展河湖管理、保护和治理相关工作；
（二）整合协调各警种资源，牵头做好信息流转、情报会商等工作，加强与相关职能部门的沟通联系和协作配合；
（三）组织、指导、协调和监督责任河湖内涉水治安案件和涉嫌犯罪案件的查处工作；
（四）配合所在地党委、政府排查化解因治水工作引发的不稳定因素；
（五）组织开展责任河湖周边区域及村（居）的日常治安巡查，依法维护治水工作现场治安秩序；
（六）配合职能部门宣传涉水法律法规知识；
（七）完成本级河长和上级河道警长交办的实施河长制的其他涉警工作事项。
分项义务 · 「各级河道警长是其责任河湖的公安责任人，具体履行下列职责：」
-/
def check_7a4ff55686e5_13 := review .obligation 7
theorem rule_7a4ff55686e5_13 (xs : List Item) :
    check_7a4ff55686e5_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7a4ff55686e5_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7a4ff55686e5_13 (List.replicate 7 .yes) = .clear := by decide
example : check_7a4ff55686e5_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_7a4ff55686e5_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文
第十四条　市、县（市、区）、乡（镇、街道）应当按照国家、省、市有关规定逐级设立河长制工作机构，具体履行下列职责：
（一）负责实施河长制工作的指导、协调，开展政策研究，制定实施河长制的具体管理规定；
（二）协助本级总河长、副总河长、河长开展河湖管理、保护和治理工作，督促、协调落实总河长、河长确定的事项；
（三）按照规定受理下一级河长对责任水域存在问题或者相关违法行为的报告，协助河长协调处理跨行政区域上下游、左右岸水域管理、保护和治理工作；
（四）负责协调调度和分办督办，会同有关责任单位按照流域、区域梳理问题清单，督促相关责任单位落实整改，实行问题清单销号管理；
（五）具体承担对本级人民政府相关主管部门和下一级河长工作的监督和考核；
（六）开展河长制相关宣传培训和技术指导工作；
（七）组织建立河湖管理保护信息平台；
（八）完成本级总河长、副总河长、河长交办的实施河长制的其他工作事项。
分项义务 · 「市、县（市、区）、乡（镇、街道）应当按照国家、省、市有关规定逐级设立河长制工作机构，具体履行下列职责：」
-/
def check_7a4ff55686e5_14 := review .obligation 8
theorem rule_7a4ff55686e5_14 (xs : List Item) :
    check_7a4ff55686e5_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7a4ff55686e5_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7a4ff55686e5_14 (List.replicate 8 .yes) = .clear := by decide
example : check_7a4ff55686e5_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_7a4ff55686e5_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第十一条　招牌设置应当遵守下列规定：
（一）不得利用建（构）筑物屋顶设置；
（二）不得影响建（构）筑物的通风、采光、逃生和消防救援等正常功能；
（三）不得妨碍市政公共设施、消防设施、消防安全标志、应急疏散标志、无障碍设施的使用；
（四）不得危及招牌设置载体安全；
（五）不得破坏城乡景观、建（构）筑物外观或者损害城乡容貌；
（六）不得妨碍他人正常生产生活；
（七）法律、法规规定的其他要求。
连锁经营机构和有关部门认定的老字号店面设置招牌的，可以沿用统一的设计风格和色调，并与建（构）筑物外立面造型、街区文化特色、周边景观相协调。
招牌设置地点不在设置人的办公、生产经营场所或者用地范围的，纳入户外广告管理。
分项义务 · 「招牌设置应当遵守下列规定：」
-/
def check_3da722b0da77_11 := review .obligation 7
theorem rule_3da722b0da77_11 (xs : List Item) :
    check_3da722b0da77_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3da722b0da77_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3da722b0da77_11 (List.replicate 7 .yes) = .clear := by decide
example : check_3da722b0da77_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_3da722b0da77_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_87d2ab12bcb9_2 : Domain := ⟨"福建省", "龙岩市", "扬尘污染防治及其监督管理活动", false⟩
def check_87d2ab12bcb9_2 := route domain_87d2ab12bcb9_2
theorem rule_87d2ab12bcb9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87d2ab12bcb9_2 p c fact other = .included ↔ territory domain_87d2ab12bcb9_2 p c ∧
    fact domain_87d2ab12bcb9_2.subject = .yes ∧ (domain_87d2ab12bcb9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87d2ab12bcb9_2 p c fact other
example : check_87d2ab12bcb9_2 "福建省" "龙岩市" (fun _ => .yes) .no = .included := by decide
example : check_87d2ab12bcb9_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87d2ab12bcb9_2 "福建省" "龙岩市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_6e514d429798_2 : Domain := ⟨"福建省", "龙岩市", "的文明行为促进及其相关工作", false⟩
def check_6e514d429798_2 := route domain_6e514d429798_2
theorem rule_6e514d429798_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6e514d429798_2 p c fact other = .included ↔ territory domain_6e514d429798_2 p c ∧
    fact domain_6e514d429798_2.subject = .yes ∧ (domain_6e514d429798_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6e514d429798_2 p c fact other
example : check_6e514d429798_2 "福建省" "龙岩市" (fun _ => .yes) .no = .included := by decide
example : check_6e514d429798_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6e514d429798_2 "福建省" "龙岩市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文
第五条　市、县（市、区）精神文明建设指导委员会统一领导本行政区域内的文明行为促进工作。
市、县（市、区）精神文明建设工作指导机构具体负责本行政区域内文明行为促进工作，履行下列职责：
（一）拟定文明行为促进工作规划、计划；
（二）建立健全精神文明建设目标责任制和考评制度；
（三）指导、协调、检查、考核和通报文明行为促进工作；
（四）督促有关单位查处不文明行为；
（五）总结推广文明行为先进典型和经验；
（六）法律、法规和上级有关部门规定的其他职责。
分项义务 · 「市、县（市、区）精神文明建设工作指导机构具体负责本行政区域内文明行为促进工作，履行下列职责：」
-/
def check_6e514d429798_5 := review .obligation 6
theorem rule_6e514d429798_5 (xs : List Item) :
    check_6e514d429798_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6e514d429798_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6e514d429798_5 (List.replicate 6 .yes) = .clear := by decide
example : check_6e514d429798_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_6e514d429798_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文
第二条　本条例适用于本市行政区域内暴雨及其引发的洪水、山洪、城乡积涝、滑坡、泥石流等灾害的预警、响应及其相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内暴雨及其引发的洪水、山洪、城乡积涝、滑坡、泥石流等灾害的预警、响应及其相关管理活动。」
-/
def domain_26d719a891ec_2 : Domain := ⟨"福建省", "龙岩市", "暴雨及其引发的洪水、山洪、城乡积涝、滑坡、泥石流等灾害的预警、响应及其相关管理活动", false⟩
def check_26d719a891ec_2 := route domain_26d719a891ec_2
theorem rule_26d719a891ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_26d719a891ec_2 p c fact other = .included ↔ territory domain_26d719a891ec_2 p c ∧
    fact domain_26d719a891ec_2.subject = .yes ∧ (domain_26d719a891ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_26d719a891ec_2 p c fact other
example : check_26d719a891ec_2 "福建省" "龙岩市" (fun _ => .yes) .no = .included := by decide
example : check_26d719a891ec_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_26d719a891ec_2 "福建省" "龙岩市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文
第二十条　汀江流域内禁止从事下列行为：
（一）非法侵占水域从事餐饮、娱乐等经营活动；
（二）向水体丢弃动物尸体、倾倒垃圾；
（三）向水体倾倒危险废物或者排放油类、酸液、碱液、剧毒废液；
（四）在饮用水水源保护区和河道内丢弃农药、农药包装物或者清洗施药器械；
（五）法律、法规规定的其他禁止行为。
禁止在干流岸线一公里范围内新建化工园区。已建化工项目应当依法采取技术防范措施，防止污染汀江流域水环境。已建化工项目逐步外迁至化工园区。
除以提升安全、生态环境保护水平为目的的改建、扩建以外，禁止在干流岸线三公里或者一重山范围内、一级支流岸线一公里或者一重山范围内新建、改建、扩建生活垃圾填埋场和尾矿库。已建化工园区、危险废物处置场、生活垃圾填埋场和尾矿库应当配套建设污染防治设施，防止渗滤液渗透和流失，并对地下水水质进行监测。
分项禁止 · 「汀江流域内禁止从事下列行为：」
-/
def check_e2176cbef33e_20 := review .prohibition 5
theorem rule_e2176cbef33e_20 (xs : List Item) :
    check_e2176cbef33e_20 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_e2176cbef33e_20 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_e2176cbef33e_20 (List.replicate 5 .no) = .clear := by decide
example : check_e2176cbef33e_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_e2176cbef33e_20 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文
第二条　本市行政区域内烟花爆竹的燃放及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹的燃放及其相关管理活动，适用本条例。」
-/
def domain_8d50c6508339_2 : Domain := ⟨"福建省", "龙岩市", "烟花爆竹的燃放及其相关管理活动", false⟩
def check_8d50c6508339_2 := route domain_8d50c6508339_2
theorem rule_8d50c6508339_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8d50c6508339_2 p c fact other = .included ↔ territory domain_8d50c6508339_2 p c ∧
    fact domain_8d50c6508339_2.subject = .yes ∧ (domain_8d50c6508339_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8d50c6508339_2 p c fact other
example : check_8d50c6508339_2 "福建省" "龙岩市" (fun _ => .yes) .no = .included := by decide
example : check_8d50c6508339_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8d50c6508339_2 "福建省" "龙岩市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文
第十四条　燃放烟花爆竹应当遵守下列规定：
（一）不得向他人、车辆、建筑物、化粪池、地下管网、公共绿地投掷烟花爆竹；
（二）不得妨碍行人、车辆安全通行；
（三）不得将点燃的烟花爆竹对准和指向容易引起燃烧、爆炸的物品；
（四）不得使用无人机搭载燃放烟花爆竹；
（五）不得采用其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
分项义务 · 「燃放烟花爆竹应当遵守下列规定：」
-/
def check_8d50c6508339_14 := review .obligation 5
theorem rule_8d50c6508339_14 (xs : List Item) :
    check_8d50c6508339_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8d50c6508339_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8d50c6508339_14 (List.replicate 5 .yes) = .clear := by decide
example : check_8d50c6508339_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_8d50c6508339_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第二条　本条例适用于本市行政区域内的电动自行车生产、销售、登记、通行、停放、充换电以及相关管理活动。
本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能的两轮自行车。
地域和事项 · 「本条例适用于本市行政区域内的电动自行车生产、销售、登记、通行、停放、充换电以及相关管理活动。」
-/
def domain_0d4b833aeb67_2 : Domain := ⟨"福建省", "龙岩市", "的电动自行车生产、销售、登记、通行、停放、充换电以及相关管理活动", false⟩
def check_0d4b833aeb67_2 := route domain_0d4b833aeb67_2
theorem rule_0d4b833aeb67_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d4b833aeb67_2 p c fact other = .included ↔ territory domain_0d4b833aeb67_2 p c ∧
    fact domain_0d4b833aeb67_2.subject = .yes ∧ (domain_0d4b833aeb67_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d4b833aeb67_2 p c fact other
example : check_0d4b833aeb67_2 "福建省" "龙岩市" (fun _ => .yes) .no = .included := by decide
example : check_0d4b833aeb67_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d4b833aeb67_2 "福建省" "龙岩市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第九条　电动自行车销售者，应当遵守下列规定：
（一）建立进货台账和销售台账；
（二）履行进货查验义务，核验电动自行车合格证明和其他标识；
（三）在销售场所醒目位置公示所销售电动自行车符合国家标准并获得强制性产品认证的相关信息，承诺符合登记上牌条件；
（四）向消费者提供产品合格证和购车发票，并在发票中载明所销售电动自行车的品牌、型号、整车编码、电动机编码等相关信息，告知电动自行车安全驾驶知识和注意事项。
本条例施行后购置的电动自行车因不符合强制性国家标准或者未获得强制性产品认证而不能登记上牌的，消费者可以要求销售者退货或者换货。
分项义务 · 「电动自行车销售者，应当遵守下列规定：」
-/
def check_0d4b833aeb67_9 := review .obligation 4
theorem rule_0d4b833aeb67_9 (xs : List Item) :
    check_0d4b833aeb67_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0d4b833aeb67_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0d4b833aeb67_9 (List.replicate 4 .yes) = .clear := by decide
example : check_0d4b833aeb67_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_0d4b833aeb67_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第十八条　驾驶电动自行车，应当遵守下列规定：
（一）驾驶人以及乘坐人员规范佩戴安全头盔；
（二）按照规定悬挂号牌，保持号牌清晰、完整；
（三）按照交通信号灯、交通标志、交通标线通行，服从交通指挥；
（四）在非机动车道内行驶，没有非机动车道的，靠车行道的右侧行驶；
（五）在夜间或者遇有雨、雾、雪、沙尘等低能见度情况行驶时，开启照明装置，减速慢行；
（六）行经人行横道时，减速行驶；遇行人正在通过人行横道，停车让行；行经没有交通信号的道路时，遇行人横过道路，应当避让；
（七）载物的长、宽、高符合法定标准；
（八）法律、法规规定的其他情形。
分项义务 · 「驾驶电动自行车，应当遵守下列规定：」
-/
def check_0d4b833aeb67_18 := review .obligation 8
theorem rule_0d4b833aeb67_18 (xs : List Item) :
    check_0d4b833aeb67_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0d4b833aeb67_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0d4b833aeb67_18 (List.replicate 8 .yes) = .clear := by decide
example : check_0d4b833aeb67_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_0d4b833aeb67_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第十九条　驾驶电动自行车，不得有下列行为：
（一）醉酒驾驶；
（二）超速行驶、逆向行驶或者追逐竞驶；
（三）牵引动物、以手持方式使用通讯工具、双手离把或者单手扶持行驶；
（四）故意遮挡、污损或者不按照规定安装号牌；
（五）使用伪造、变造或者其他电动自行车的号牌、行驶证；
（六）驾驶拼装、加装、改装的电动自行车；
（七）法律、法规禁止的其他行为。
不符合强制性国家标准的电动自行车，不得上道路行驶。
分项禁止 · 「驾驶电动自行车，不得有下列行为：」
-/
def check_0d4b833aeb67_19 := review .prohibition 7
theorem rule_0d4b833aeb67_19 (xs : List Item) :
    check_0d4b833aeb67_19 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_0d4b833aeb67_19 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_0d4b833aeb67_19 (List.replicate 7 .no) = .clear := by decide
example : check_0d4b833aeb67_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_0d4b833aeb67_19 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第二十三条　电动自行车应当使用符合用电安全要求的充电设施充电。电动自行车集中停放、充电场所的消防设施应当保持完好有效。
在单位、住宅区内使用电动自行车，不得有下列行为：
（一）在公共门厅、疏散通道、安全出口、楼梯间、地下汽车停车位停放；
（二）携带电动自行车及其电池进入电梯轿厢；
（三）违反用电安全要求私拉电线和插座为电动自行车充电；
（四）违反消防安全规定在非集中充电的室内场所为电动自行车充电。
对违反前款规定的行为，村民委员会、居民委员会、主管单位、物业服务人、业主委员会和业主有权予以劝阻、制止；对不听劝阻、制止的，可以向消防救援机构或者乡镇人民政府、街道办事处报告。相关单位接到报告后，应当依法处理。
分项禁止 · 「在单位、住宅区内使用电动自行车，不得有下列行为：」
-/
def check_0d4b833aeb67_23 := review .prohibition 4
theorem rule_0d4b833aeb67_23 (xs : List Item) :
    check_0d4b833aeb67_23 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_0d4b833aeb67_23 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_0d4b833aeb67_23 (List.replicate 4 .no) = .clear := by decide
example : check_0d4b833aeb67_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_0d4b833aeb67_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文
第六条　县人民政府长汀历史文化名城保护管理机构（以下简称名城保护管理机构），具体负责历史文化名城的保护、利用和日常管理工作，履行下列职责：
（一）宣传贯彻与历史文化名城保护有关的法律、法规、规章和政策；
（二）负责牵头组织编制和申报历史文化名城保护利用专项规划，并研究制定相关实施方案；
（三）会同有关部门编制、申报历史文化名城保护专项资金，并监督专项资金的使用；
（四）组织审核历史文化名城的业态规划，审核街肆景观、店牌店招设计等方案，审核历史文化名城工程建设方案，并对实施情况进行监督；
（五）协调并配合有关部门查处违反历史文化名城保护规定的违法违规行为；
（六）参与编制利用历史文化名城资源的旅游规划，组织开展历史文化名城文化品牌创建，开展历史文化名城保护利用宣传、交流、研究工作，收集、整理、编撰相关文史资料；
（七）负责组织编制和调整历史文化名城保护名录，建立完善历史文化名城保护名录数据库；
（八）指导历史文化名城行业人才队伍建设、考核，对从业人员开展教育培训；
（九）县人民政府赋予的其他职责。
分项义务 · 「县人民政府长汀历史文化名城保护管理机构（以下简称名城保护管理机构），具体负责历史文化名城的保护、利用和日常管理工作，履行下列职责：」
-/
def check_2a2e8e301f15_6 := review .obligation 9
theorem rule_2a2e8e301f15_6 (xs : List Item) :
    check_2a2e8e301f15_6 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_2a2e8e301f15_6 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_2a2e8e301f15_6 (List.replicate 9 .yes) = .clear := by decide
example : check_2a2e8e301f15_6 (List.replicate 9 .unknown) = .pending := by decide
example : check_2a2e8e301f15_6 (List.replicate 8 .no) = .wrongCount := by decide

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文
第二条　本条例适用于本市行政区域内饮用水水源的保护及其相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的保护及其相关管理活动。」
-/
def domain_c2062644816b_2 : Domain := ⟨"福建省", "龙岩市", "饮用水水源的保护及其相关管理活动", false⟩
def check_c2062644816b_2 := route domain_c2062644816b_2
theorem rule_c2062644816b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c2062644816b_2 p c fact other = .included ↔ territory domain_c2062644816b_2 p c ∧
    fact domain_c2062644816b_2.subject = .yes ∧ (domain_c2062644816b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c2062644816b_2 p c fact other
example : check_c2062644816b_2 "福建省" "龙岩市" (fun _ => .yes) .no = .included := by decide
example : check_c2062644816b_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c2062644816b_2 "福建省" "龙岩市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文
第十六条　在饮用水水源二级保护区内，除第十五条规定的禁止行为外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置油库、加油站；
（三）建设畜禽养殖场、养殖小区；
（四）建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（五）设置装卸垃圾、粪便、油类和有毒有害物品的码头；
（六）设置排污口；
（七）围垦河道、滩地或者在河道、水库等采石、采砂、取土、弃置砂石；
（八）经营水上餐饮业；
（九）从事网箱养殖、旅游等活动，未按照规定采取有效措施防止污染饮用水水体的；
（十）开采矿产；
（十一）建造坟墓；
（十二）堆放、存贮可能造成水体污染的固体废弃物或者其他污染物；
（十三）法律、法规规定在饮用水水源二级保护区内的其他禁止行为。
在饮用水水源二级保护区内，已经建成的排放污染物的建设项目，由市、县（市、区）人民政府依法责令拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，除第十五条规定的禁止行为外，还禁止下列行为：」
-/
def check_c2062644816b_16 := review .prohibition 13
theorem rule_c2062644816b_16 (xs : List Item) :
    check_c2062644816b_16 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_c2062644816b_16 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_c2062644816b_16 (List.replicate 13 .no) = .clear := by decide
example : check_c2062644816b_16 (List.replicate 13 .unknown) = .pending := by decide
example : check_c2062644816b_16 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文
第十七条　在饮用水水源一级保护区内，除第十五条、第十六条规定的禁止行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）堆置、存放和填埋工业废渣、城乡垃圾、粪便或者其他废弃物；
（三）停泊与保护水源无关的船舶；
（四）旅游、游泳、垂钓、露营、野炊；
（五）网箱养殖和其他投饵类水产养殖；
（六）畜禽养殖；
（七）其他可能污染饮用水水体的行为。
在饮用水水源一级保护区内，已经建成的与供水设施和保护水源无关的建设项目，由市、县（市、区）人民政府依法责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除第十五条、第十六条规定的禁止行为外，还禁止下列行为：」
-/
def check_c2062644816b_17 := review .prohibition 7
theorem rule_c2062644816b_17 (xs : List Item) :
    check_c2062644816b_17 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_c2062644816b_17 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_c2062644816b_17 (List.replicate 7 .no) = .clear := by decide
example : check_c2062644816b_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_c2062644816b_17 (List.replicate 6 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
