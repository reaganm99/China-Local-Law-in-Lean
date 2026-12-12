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

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文
第二条　本条例适用于本市行政区域内的人才发展促进工作。
本条例所称人才，是指具有一定的专业知识或者专门技能，进行创造性劳动并对社会作出贡献的人，是人力资源中能力和素质较高的劳动者，包括党政人才、企业经营管理人才、专业技术人才、高技能人才、农村实用人才、社会工作人才等。
地域和事项 · 「本条例适用于本市行政区域内的人才发展促进工作。」
-/
def domain_cb17a89e187d_2 : Domain := ⟨"辽宁省", "营口市", "的人才发展促进工作", false⟩
def check_cb17a89e187d_2 := route domain_cb17a89e187d_2
theorem rule_cb17a89e187d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cb17a89e187d_2 p c fact other = .included ↔ territory domain_cb17a89e187d_2 p c ∧
    fact domain_cb17a89e187d_2.subject = .yes ∧ (domain_cb17a89e187d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cb17a89e187d_2 p c fact other
example : check_cb17a89e187d_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_cb17a89e187d_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cb17a89e187d_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文
第二条　本市行政区域内促进民营经济发展工作，适用本条例。
地域和事项 · 「本市行政区域内促进民营经济发展工作，适用本条例。」
-/
def domain_f29c50d73e8b_2 : Domain := ⟨"辽宁省", "营口市", "促进民营经济发展工作", false⟩
def check_f29c50d73e8b_2 := route domain_f29c50d73e8b_2
theorem rule_f29c50d73e8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f29c50d73e8b_2 p c fact other = .included ↔ territory domain_f29c50d73e8b_2 p c ∧
    fact domain_f29c50d73e8b_2.subject = .yes ∧ (domain_f29c50d73e8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f29c50d73e8b_2 p c fact other
example : check_f29c50d73e8b_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_f29c50d73e8b_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f29c50d73e8b_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文
第二条　本市行政区域内的养老服务及其监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内的养老服务及其监督管理等活动，适用本条例。」
-/
def domain_55da72512b7b_2 : Domain := ⟨"辽宁省", "营口市", "的养老服务及其监督管理等活动", false⟩
def check_55da72512b7b_2 := route domain_55da72512b7b_2
theorem rule_55da72512b7b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_55da72512b7b_2 p c fact other = .included ↔ territory domain_55da72512b7b_2 p c ∧
    fact domain_55da72512b7b_2.subject = .yes ∧ (domain_55da72512b7b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_55da72512b7b_2 p c fact other
example : check_55da72512b7b_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_55da72512b7b_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_55da72512b7b_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文
第二条　本条例适用于本市行政区域内城市供水、用水以及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市供水、用水以及相关管理活动。」
-/
def domain_32a51c9df1f8_2 : Domain := ⟨"辽宁省", "营口市", "城市供水、用水以及相关管理活动", false⟩
def check_32a51c9df1f8_2 := route domain_32a51c9df1f8_2
theorem rule_32a51c9df1f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32a51c9df1f8_2 p c fact other = .included ↔ territory domain_32a51c9df1f8_2 p c ∧
    fact domain_32a51c9df1f8_2.subject = .yes ∧ (domain_32a51c9df1f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_32a51c9df1f8_2 p c fact other
example : check_32a51c9df1f8_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_32a51c9df1f8_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32a51c9df1f8_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文
第三十七条　城市供水单位应当履行下列义务：
（一）供水应当符合国家规定的水质和压力标准；
（二）依照价格行政主管部门批准的水价计量收费；
（三）定期检查、维护供水设施，保障供水设施安全运行，防范和减少管网漏损；
（四）定期对用户的用水情况进行巡查，发现违法用水行为的，应当及时报告城市供水行政主管部门；
（五）设立服务电话，并向社会公布；
（六）按规定向城市供水行政主管部门报告供水、用水相关数据；
（七）接受城市供水、卫生健康、生态环境、市场监督管理等有关部门的监督检查。
分项义务 · 「城市供水单位应当履行下列义务：」
-/
def check_32a51c9df1f8_37 := review .obligation 7
theorem rule_32a51c9df1f8_37 (xs : List Item) :
    check_32a51c9df1f8_37 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_32a51c9df1f8_37 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_32a51c9df1f8_37 (List.replicate 7 .yes) = .clear := by decide
example : check_32a51c9df1f8_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_32a51c9df1f8_37 (List.replicate 6 .no) = .wrongCount := by decide

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文
第二条　本市行政区域内的城市供热用热及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内的城市供热用热及相关管理活动，适用本条例。」
-/
def domain_1c75d3640d9e_2 : Domain := ⟨"辽宁省", "营口市", "的城市供热用热及相关管理活动", false⟩
def check_1c75d3640d9e_2 := route domain_1c75d3640d9e_2
theorem rule_1c75d3640d9e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c75d3640d9e_2 p c fact other = .included ↔ territory domain_1c75d3640d9e_2 p c ∧
    fact domain_1c75d3640d9e_2.subject = .yes ∧ (domain_1c75d3640d9e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c75d3640d9e_2 p c fact other
example : check_1c75d3640d9e_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_1c75d3640d9e_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c75d3640d9e_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文
第三十三条　热用户不得有下列行为：
（一）擅自改动室内供热设施，影响供热质量；
（二）擅自安装放水装置、循环泵；
（三）擅自开启、调节、移动、拆除供热阀门及铅封、计量器具等；
（四）排放和取用供热设施内的热水或者蒸汽；
（五）擅自扩大供热面积；
（六）阻碍供热单位对供热设施进行改造、维护、管理。
热用户出现上述行为造成温度未达标准的，应当自行承担责任。
分项禁止 · 「热用户不得有下列行为：」
-/
def check_1c75d3640d9e_33 := review .prohibition 6
theorem rule_1c75d3640d9e_33 (xs : List Item) :
    check_1c75d3640d9e_33 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_1c75d3640d9e_33 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_1c75d3640d9e_33 (List.replicate 6 .no) = .clear := by decide
example : check_1c75d3640d9e_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_1c75d3640d9e_33 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第二条　本市行政区域内城市建成区的市容和环境卫生管理及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内城市建成区的市容和环境卫生管理及其相关活动，适用本条例。」
-/
def domain_b26aa68bdaf5_2 : Domain := ⟨"辽宁省", "营口市", "城市建成区的市容和环境卫生管理及其相关活动", false⟩
def check_b26aa68bdaf5_2 := route domain_b26aa68bdaf5_2
theorem rule_b26aa68bdaf5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b26aa68bdaf5_2 p c fact other = .included ↔ territory domain_b26aa68bdaf5_2 p c ∧
    fact domain_b26aa68bdaf5_2.subject = .yes ∧ (domain_b26aa68bdaf5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b26aa68bdaf5_2 p c fact other
example : check_b26aa68bdaf5_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_b26aa68bdaf5_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b26aa68bdaf5_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_326ad5b7b7fa_2 : Domain := ⟨"辽宁省", "营口市", "的大气污染防治及其监督管理活动", false⟩
def check_326ad5b7b7fa_2 := route domain_326ad5b7b7fa_2
theorem rule_326ad5b7b7fa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_326ad5b7b7fa_2 p c fact other = .included ↔ territory domain_326ad5b7b7fa_2 p c ∧
    fact domain_326ad5b7b7fa_2.subject = .yes ∧ (domain_326ad5b7b7fa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_326ad5b7b7fa_2 p c fact other
example : check_326ad5b7b7fa_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_326ad5b7b7fa_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_326ad5b7b7fa_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文
第四十四条　贮存堆放煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料堆放场所、预拌混凝土生产场所应当遵守下列规定：
（一）划分物料堆放区域和道路的界限，硬化物料堆放区域和道路，并保持清洁；
（二）采用密闭仓储设施或者设置不低于物料堆放高度的严密围挡，大型堆场应当配置车辆清洗专用设施；
（三）生产原料需要频繁装卸作业的，在密闭车间进行，露天装卸作业的，应当采取洒水、喷淋等防尘措施；
（四）采用密闭输送设备作业的，在装料、卸料处配备吸尘、喷淋等防尘设施；
（五）及时处置废弃物料，在裸露的场地和集中堆放的物料采取充分覆盖、固化、洒水或者绿化等防尘措施。
分项义务 · 「贮存堆放煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料堆放场所、预拌混凝土生产场所应当遵守下列规定：」
-/
def check_326ad5b7b7fa_44 := review .obligation 5
theorem rule_326ad5b7b7fa_44 (xs : List Item) :
    check_326ad5b7b7fa_44 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_326ad5b7b7fa_44 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_326ad5b7b7fa_44 (List.replicate 5 .yes) = .clear := by decide
example : check_326ad5b7b7fa_44 (List.replicate 5 .unknown) = .pending := by decide
example : check_326ad5b7b7fa_44 (List.replicate 4 .no) = .wrongCount := by decide

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文
第二条　本市行政区域内从事家政服务活动及其监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内从事家政服务活动及其监督管理工作，适用本条例。」
-/
def domain_fe5edb0236a4_2 : Domain := ⟨"辽宁省", "营口市", "从事家政服务活动及其监督管理工作", false⟩
def check_fe5edb0236a4_2 := route domain_fe5edb0236a4_2
theorem rule_fe5edb0236a4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe5edb0236a4_2 p c fact other = .included ↔ territory domain_fe5edb0236a4_2 p c ∧
    fact domain_fe5edb0236a4_2.subject = .yes ∧ (domain_fe5edb0236a4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe5edb0236a4_2 p c fact other
example : check_fe5edb0236a4_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_fe5edb0236a4_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe5edb0236a4_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_1af973c245bb_2 : Domain := ⟨"辽宁省", "营口市", "文明行为促进工作", false⟩
def check_1af973c245bb_2 := route domain_1af973c245bb_2
theorem rule_1af973c245bb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1af973c245bb_2 p c fact other = .included ↔ territory domain_1af973c245bb_2 p c ∧
    fact domain_1af973c245bb_2.subject = .yes ∧ (domain_1af973c245bb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1af973c245bb_2 p c fact other
example : check_1af973c245bb_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_1af973c245bb_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1af973c245bb_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第六条　市、县（市）区精神文明建设指导委员会统筹本行政区域内文明行为促进工作。
市、县（市）区精神文明建设工作机构具体负责组织实施本行政区域内文明行为促进工作，履行下列职责：
（一）制定相关工作规划和计划；
（二）指导、协调有关部门实施本条例；
（三）督促、检查文明行为促进工作情况；
（四）宣传、表彰、推广先进典型，组织志愿服务和文明行为劝导等活动；
（五）定期评估和通报本条例的实施情况；
（六）其他文明行为促进工作。
市、县（市）区应当建立文明行为促进工作联席会议制度，协调解决有关重大问题。
分项义务 · 「市、县（市）区精神文明建设工作机构具体负责组织实施本行政区域内文明行为促进工作，履行下列职责：」
-/
def check_1af973c245bb_6 := review .obligation 6
theorem rule_1af973c245bb_6 (xs : List Item) :
    check_1af973c245bb_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1af973c245bb_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1af973c245bb_6 (List.replicate 6 .yes) = .clear := by decide
example : check_1af973c245bb_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_1af973c245bb_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文
第十一条　教师应当自觉遵守教师行为规范，关爱学生，建设文明校园，不得有下列行为：
（一）辱骂、体罚幼儿或者学生；
（二）中小学在职教师组织或者参与社会有偿补课；
（三）接受或者变相向家长及学生索要财物；
（四）向家长及学生推销商品、教辅材料、学习用品，推荐课外辅导机构。
学生应当刻苦学习，尊重师长，团结同学，不得辱骂、殴打教职人员和同学。
家长不得以任何理由干扰学校正常的教学秩序。
分项禁止 · 「教师应当自觉遵守教师行为规范，关爱学生，建设文明校园，不得有下列行为：」
-/
def check_1af973c245bb_11 := review .prohibition 4
theorem rule_1af973c245bb_11 (xs : List Item) :
    check_1af973c245bb_11 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_1af973c245bb_11 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_1af973c245bb_11 (List.replicate 4 .no) = .clear := by decide
example : check_1af973c245bb_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_1af973c245bb_11 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文
第二条　本条例适用于本市行政区域内河流水污染防治、生态保护及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内河流水污染防治、生态保护及其监督管理活动。」
-/
def domain_9fe317f3f6e9_2 : Domain := ⟨"辽宁省", "营口市", "河流水污染防治、生态保护及其监督管理活动", false⟩
def check_9fe317f3f6e9_2 := route domain_9fe317f3f6e9_2
theorem rule_9fe317f3f6e9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9fe317f3f6e9_2 p c fact other = .included ↔ territory domain_9fe317f3f6e9_2 p c ∧
    fact domain_9fe317f3f6e9_2.subject = .yes ∧ (domain_9fe317f3f6e9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9fe317f3f6e9_2 p c fact other
example : check_9fe317f3f6e9_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_9fe317f3f6e9_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9fe317f3f6e9_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文
第三十三条　物业管理区域内不得有下列行为：
（一）擅自在非承重外墙上开门窗、开挖或者扩建地下室；
（二）侵占或者破坏绿地、道路、活动场所等公共区域；
（三）以停放车辆等方式阻塞道路或者出入口，扰乱物业管理区域公共秩序；
（四）占用、堵塞、封闭疏散通道、安全出口、消防通道；
（五）携犬出户不束犬链；
（六）犬只在室外排便后，携犬人不即时清除犬只粪便；
（七）法律、法规、规章和管理规约禁止的其他行为。
对违反前款规定的行为，物业服务人、业主委员会应当劝阻、制止；劝阻、制止无效的，物业服务人、业主委员会应当及时报告辖区街道办事处、乡（镇）人民政府和相关行政管理部门。
违反本条第一款第一、二、六项规定的，由住房和城乡建设（城市管理综合执法）行政主管部门依法查处。违反本条第一款第三、四、五项规定的，由公安机关依法查处。
分项禁止 · 「物业管理区域内不得有下列行为：」
-/
def check_c3e7ee6c0924_33 := review .prohibition 7
theorem rule_c3e7ee6c0924_33 (xs : List Item) :
    check_c3e7ee6c0924_33 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_c3e7ee6c0924_33 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_c3e7ee6c0924_33 (List.replicate 7 .no) = .clear := by decide
example : check_c3e7ee6c0924_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_c3e7ee6c0924_33 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文
第五十四条　县（市）区物业行政主管部门履行下列职责：
（一）负责住宅小区物业管理（含前期物业管理）招投标、物业承接查验以及物业服务人交接工作的指导监督；
（二）指导和配合属地人民政府做好业主自治组织筹建、业主委员会换届及日常工作的监督；
（三）负责对物业服务人的日常监督及信用信息核查管理；
（四）指导和协调老旧住宅区物业管理工作；
（五）依法查处违反物业管理法律、法规的行为；
（六）负责住宅专项维修资金的监督管理。
分项义务 · 「县（市）区物业行政主管部门履行下列职责：」
-/
def check_c3e7ee6c0924_54 := review .obligation 6
theorem rule_c3e7ee6c0924_54 (xs : List Item) :
    check_c3e7ee6c0924_54 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c3e7ee6c0924_54 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c3e7ee6c0924_54 (List.replicate 6 .yes) = .clear := by decide
example : check_c3e7ee6c0924_54 (List.replicate 6 .unknown) = .pending := by decide
example : check_c3e7ee6c0924_54 (List.replicate 5 .no) = .wrongCount := by decide

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文
第二条　在本市行政区域内从事非物质文化遗产保护、利用及相关活动，适用本条例。
地域和事项 · 「在本市行政区域内从事非物质文化遗产保护、利用及相关活动，适用本条例。」
-/
def domain_343f08b9059a_2 : Domain := ⟨"辽宁省", "营口市", "从事非物质文化遗产保护、利用及相关活动", false⟩
def check_343f08b9059a_2 := route domain_343f08b9059a_2
theorem rule_343f08b9059a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_343f08b9059a_2 p c fact other = .included ↔ territory domain_343f08b9059a_2 p c ∧
    fact domain_343f08b9059a_2.subject = .yes ∧ (domain_343f08b9059a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_343f08b9059a_2 p c fact other
example : check_343f08b9059a_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_343f08b9059a_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_343f08b9059a_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文
第二条　本条例适用于本市行政区域内饮用水水源保护区的污染防治工作。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源保护区的污染防治工作。」
-/
def domain_eb769f1df913_2 : Domain := ⟨"辽宁省", "营口市", "饮用水水源保护区的污染防治工作", false⟩
def check_eb769f1df913_2 := route domain_eb769f1df913_2
theorem rule_eb769f1df913_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb769f1df913_2 p c fact other = .included ↔ territory domain_eb769f1df913_2 p c ∧
    fact domain_eb769f1df913_2.subject = .yes ∧ (domain_eb769f1df913_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb769f1df913_2 p c fact other
example : check_eb769f1df913_2 "辽宁省" "营口市" (fun _ => .yes) .no = .included := by decide
example : check_eb769f1df913_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb769f1df913_2 "辽宁省" "营口市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
