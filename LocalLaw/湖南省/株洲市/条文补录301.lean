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

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文
第二条　本市行政区域内公共安全视频图像信息系统的规划、建设、使用和管理，适用本条例。
地域和事项 · 「本市行政区域内公共安全视频图像信息系统的规划、建设、使用和管理，适用本条例。」
-/
def domain_47f443314003_2 : Domain := ⟨"湖南省", "株洲市", "公共安全视频图像信息系统的规划、建设、使用和管理", false⟩
def check_47f443314003_2 := route domain_47f443314003_2
theorem rule_47f443314003_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_47f443314003_2 p c fact other = .included ↔ territory domain_47f443314003_2 p c ∧
    fact domain_47f443314003_2.subject = .yes ∧ (domain_47f443314003_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_47f443314003_2 p c fact other
example : check_47f443314003_2 "湖南省" "株洲市" (fun _ => .yes) .no = .included := by decide
example : check_47f443314003_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_47f443314003_2 "湖南省" "株洲市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文
第十八条　公安机关或者其他有关行政主管部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）为不符合条件的养犬人办理养犬登记的；
（二）对符合条件的养犬人，不予办理或者拖延办理养犬登记的；
（三）对执行职务中发现的问题或者接到的举报、投诉，不依法处理的；
（四）具有玩忽职守、滥用职权、徇私舞弊等其他行为的。
列举情形之一 · 「公安机关或者其他有关行政主管部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_e46247ea50f9_18 := review .alternative 4
theorem rule_e46247ea50f9_18 (xs : List Item) :
    check_e46247ea50f9_18 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_e46247ea50f9_18 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_e46247ea50f9_18 (List.replicate 4 .no) = .clear := by decide
example : check_e46247ea50f9_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_e46247ea50f9_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第九条　市容环境卫生管理实行责任区制度，城市管理部门应当合理划定责任区域，明确责任人、责任事项和监管单位等。责任区管理应当符合下列要求：
（一）保持环境卫生整洁；
（二）保持环境卫生设施完好；
（三）车辆停放有序；
（四）城市容貌标准和环境卫生质量标准规定的其他要求。
责任人对责任区内违反市容环境卫生管理规定的行为，有权予以劝告和制止，有权要求城市管理部门处理。
分项义务 · 「责任区管理应当符合下列要求：」
-/
def check_28ac0bec9152_9 := review .obligation 4
theorem rule_28ac0bec9152_9 (xs : List Item) :
    check_28ac0bec9152_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_28ac0bec9152_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_28ac0bec9152_9 (List.replicate 4 .yes) = .clear := by decide
example : check_28ac0bec9152_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_28ac0bec9152_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第十条　从事车辆清洗经营活动，应当符合下列规定：
（一）不得占用道路、绿地、公共场所等场地；
（二）采取措施处置污水、污泥、油污等污染物、废弃物；
（三）不得堵塞排水管道或者损害市政设施。
分项义务 · 「从事车辆清洗经营活动，应当符合下列规定：」
-/
def check_28ac0bec9152_10 := review .obligation 3
theorem rule_28ac0bec9152_10 (xs : List Item) :
    check_28ac0bec9152_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_28ac0bec9152_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_28ac0bec9152_10 (List.replicate 3 .yes) = .clear := by decide
example : check_28ac0bec9152_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_28ac0bec9152_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第二十四条　任何单位和个人都应当保护市政公用设施，不得实施下列行为：
（一）在市政公用设施上刻画、涂写；
（二）侵占、拆毁、损坏市政公用设施；
（三）在市政公用设施范围内擅自堆放物品或者敷设、架设管线以及装置其他设施；
（四）在市政公用设施范围内擅自摆摊、搭棚、盖房或者修建其他建（构）筑物、挖砂、取土、采石等，影响市政公用设施安全。
分项禁止 · 「任何单位和个人都应当保护市政公用设施，不得实施下列行为：」
-/
def check_28ac0bec9152_24 := review .prohibition 4
theorem rule_28ac0bec9152_24 (xs : List Item) :
    check_28ac0bec9152_24 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_28ac0bec9152_24 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_28ac0bec9152_24 (List.replicate 4 .no) = .clear := by decide
example : check_28ac0bec9152_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_28ac0bec9152_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第二十八条　噪声污染防治应当符合下列要求：
（一）文化娱乐、体育、餐饮等场所不得超过噪声排放标准排放社会生活噪声；
（二）使用空调器、排风扇、冷却塔、油烟净化器等可能产生社会生活噪声的设备、设施的，不得超过噪声排放标准排放社会生活噪声；
（三）禁止任何单位、个人在机关、医院、学校、住宅小区等噪声敏感建筑物集中区域使用高音广播喇叭，但紧急情况以及人民政府规定的特殊情形除外；
（四）在公园、广场、街道等公共场所组织或者开展娱乐、健身等活动，应当遵守公共场所有关活动区域、时段、音量等管理规定，采取有效措施，防止噪声污染；
（五）十二时至十四时、二十二时至次日六时禁止在噪声敏感建筑物集中区域内从事产生噪声的建筑施工作业，但抢修、抢险施工作业要求、因生产工艺要求或者其他特殊需要必须连续施工作业并依法办理手续的除外；
（六）法律法规规定的其他要求。
高考等重大社会活动期间，市、县（市）人民政府可以对噪声排放采取临时性管制措施。
分项义务 · 「噪声污染防治应当符合下列要求：」
-/
def check_28ac0bec9152_28 := review .obligation 6
theorem rule_28ac0bec9152_28 (xs : List Item) :
    check_28ac0bec9152_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_28ac0bec9152_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_28ac0bec9152_28 (List.replicate 6 .yes) = .clear := by decide
example : check_28ac0bec9152_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_28ac0bec9152_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文
第二条　本市行政区域内海绵城市建设管理活动，适用本条例。
地域和事项 · 「本市行政区域内海绵城市建设管理活动，适用本条例。」
-/
def domain_7d8ce92a3769_2 : Domain := ⟨"湖南省", "株洲市", "海绵城市建设管理活动", false⟩
def check_7d8ce92a3769_2 := route domain_7d8ce92a3769_2
theorem rule_7d8ce92a3769_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7d8ce92a3769_2 p c fact other = .included ↔ territory domain_7d8ce92a3769_2 p c ∧
    fact domain_7d8ce92a3769_2.subject = .yes ∧ (domain_7d8ce92a3769_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7d8ce92a3769_2 p c fact other
example : check_7d8ce92a3769_2 "湖南省" "株洲市" (fun _ => .yes) .no = .included := by decide
example : check_7d8ce92a3769_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7d8ce92a3769_2 "湖南省" "株洲市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文
第二条　本市行政区域内已建和在建电力设施的保护，适用本规定。
本规定所称电力设施，是指发电设施、变电设施、电力线路设施、储能设施、公用充（换）电设施及相关辅助设施。
地域和事项 · 「本市行政区域内已建和在建电力设施的保护，适用本规定。」
-/
def domain_c4140f9d5dbf_2 : Domain := ⟨"湖南省", "株洲市", "已建和在建电力设施的保护", false⟩
def check_c4140f9d5dbf_2 := route domain_c4140f9d5dbf_2
theorem rule_c4140f9d5dbf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c4140f9d5dbf_2 p c fact other = .included ↔ territory domain_c4140f9d5dbf_2 p c ∧
    fact domain_c4140f9d5dbf_2.subject = .yes ∧ (domain_c4140f9d5dbf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c4140f9d5dbf_2 p c fact other
example : check_c4140f9d5dbf_2 "湖南省" "株洲市" (fun _ => .yes) .no = .included := by decide
example : check_c4140f9d5dbf_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c4140f9d5dbf_2 "湖南省" "株洲市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文
第二条　本条例适用于本市行政区域内畜禽养殖场、养殖小区和养殖户的养殖污染防治。
本条例所称畜禽养殖户是指湖南省人民政府确定的畜禽养殖场、养殖小区规模标准以下，年出栏猪50头以上，从事畜禽养殖活动的单位或者个人。
地域和事项 · 「本条例适用于本市行政区域内畜禽养殖场、养殖小区和养殖户的养殖污染防治。」
-/
def domain_824367abfa9d_2 : Domain := ⟨"湖南省", "株洲市", "畜禽养殖场、养殖小区和养殖户的养殖污染防治", false⟩
def check_824367abfa9d_2 := route domain_824367abfa9d_2
theorem rule_824367abfa9d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_824367abfa9d_2 p c fact other = .included ↔ territory domain_824367abfa9d_2 p c ∧
    fact domain_824367abfa9d_2.subject = .yes ∧ (domain_824367abfa9d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_824367abfa9d_2 p c fact other
example : check_824367abfa9d_2 "湖南省" "株洲市" (fun _ => .yes) .no = .included := by decide
example : check_824367abfa9d_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_824367abfa9d_2 "湖南省" "株洲市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文
第二条　在本市行政区域内开展萍水河—渌水流域协同保护工作，适用本条例。
地域和事项 · 「在本市行政区域内开展萍水河—渌水流域协同保护工作，适用本条例。」
-/
def domain_2f6d0f1aee5e_2 : Domain := ⟨"湖南省", "株洲市", "开展萍水河—渌水流域协同保护工作", false⟩
def check_2f6d0f1aee5e_2 := route domain_2f6d0f1aee5e_2
theorem rule_2f6d0f1aee5e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2f6d0f1aee5e_2 p c fact other = .included ↔ territory domain_2f6d0f1aee5e_2 p c ∧
    fact domain_2f6d0f1aee5e_2.subject = .yes ∧ (domain_2f6d0f1aee5e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2f6d0f1aee5e_2 p c fact other
example : check_2f6d0f1aee5e_2 "湖南省" "株洲市" (fun _ => .yes) .no = .included := by decide
example : check_2f6d0f1aee5e_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2f6d0f1aee5e_2 "湖南省" "株洲市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
