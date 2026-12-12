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

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文
第二条　本市行政区域内各类中小学校（含中等职业学校、特殊教育学校）、幼儿园的规划、建设及相关管理工作，适用本条例。
地域和事项 · 「本市行政区域内各类中小学校（含中等职业学校、特殊教育学校）、幼儿园的规划、建设及相关管理工作，适用本条例。」
-/
def domain_cd641ea89486_2 : Domain := ⟨"福建省", "莆田市", "各类中小学校（含中等职业学校、特殊教育学校）、幼儿园的规划、建设及相关管理工作", false⟩
def check_cd641ea89486_2 := route domain_cd641ea89486_2
theorem rule_cd641ea89486_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cd641ea89486_2 p c fact other = .included ↔ territory domain_cd641ea89486_2 p c ∧
    fact domain_cd641ea89486_2.subject = .yes ∧ (domain_cd641ea89486_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cd641ea89486_2 p c fact other
example : check_cd641ea89486_2 "福建省" "莆田市" (fun _ => .yes) .no = .included := by decide
example : check_cd641ea89486_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cd641ea89486_2 "福建省" "莆田市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文
第二条　本条例适用于本市行政区域内城乡环境卫生管理及相关活动。
地域和事项 · 「本条例适用于本市行政区域内城乡环境卫生管理及相关活动。」
-/
def domain_eed03bb2e2ef_2 : Domain := ⟨"福建省", "莆田市", "城乡环境卫生管理及相关活动", false⟩
def check_eed03bb2e2ef_2 := route domain_eed03bb2e2ef_2
theorem rule_eed03bb2e2ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eed03bb2e2ef_2 p c fact other = .included ↔ territory domain_eed03bb2e2ef_2 p c ∧
    fact domain_eed03bb2e2ef_2.subject = .yes ∧ (domain_eed03bb2e2ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eed03bb2e2ef_2 p c fact other
example : check_eed03bb2e2ef_2 "福建省" "莆田市" (fun _ => .yes) .no = .included := by decide
example : check_eed03bb2e2ef_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eed03bb2e2ef_2 "福建省" "莆田市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，恪守社会主义道德，维护公序良俗，尊重他人合法权利和自由，体现社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_cbbd90c03a4a_2 : Domain := ⟨"福建省", "莆田市", "的文明行为促进工作", false⟩
def check_cbbd90c03a4a_2 := route domain_cbbd90c03a4a_2
theorem rule_cbbd90c03a4a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cbbd90c03a4a_2 p c fact other = .included ↔ territory domain_cbbd90c03a4a_2 p c ∧
    fact domain_cbbd90c03a4a_2.subject = .yes ∧ (domain_cbbd90c03a4a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cbbd90c03a4a_2 p c fact other
example : check_cbbd90c03a4a_2 "福建省" "莆田市" (fun _ => .yes) .no = .included := by decide
example : check_cbbd90c03a4a_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cbbd90c03a4a_2 "福建省" "莆田市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文
第十九条　流域内禁止从事下列行为：
（一）侵占水域从事餐饮、娱乐等经营活动；
（二）向水体丢弃、倾倒动物尸体；
（三）向水体丢弃废旧电池等危险废物或者排放油类、酸液、碱液、剧毒废液；
（四）在饮用水水源保护区、河道内丢弃农药、农药包装物或者清洗施药器械；
（五）法律、法规规定的其他禁止行为。
禁止在干支流岸线一公里范围内新建、扩建化工园区和化工项目。已建化工项目应当依法采取技术防范措施，防止污染流域水环境。鼓励已建化工项目外迁至化工园区。
除以提升安全、生态环境保护水平为目的的改建以外，禁止在干流岸线三公里或者一重山范围内、一级支流岸线一公里或者一重山范围内新建、改建、扩建生活垃圾填埋场。已建生活垃圾填埋场应当配套建设污染防治设施，防止渗漏和流失，并对地下水水质进行监测。
分项禁止 · 「流域内禁止从事下列行为：」
-/
def check_e0ba4add2a02_19 := review .prohibition 5
theorem rule_e0ba4add2a02_19 (xs : List Item) :
    check_e0ba4add2a02_19 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_e0ba4add2a02_19 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_e0ba4add2a02_19 (List.replicate 5 .no) = .clear := by decide
example : check_e0ba4add2a02_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_e0ba4add2a02_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文
第七条　市、县（区）河湖林田长具体履行下列职责：
（一）领导本行政区域内的河湖林田长制工作，研究河湖林田长制重大决策部署，组织制定河湖林田长制相关制度，明确河湖林田长制成员单位职责，落实各项经费保障，研究确定年度工作任务；
（二）协调解决重大问题，明确本行政区域河湖林田的保护管理责任，协调开展跨行政区域、跨部门联防联控工作；
（三）组织对本级河湖林田长制成员单位、下级河湖林田长履职情况进行督查、考核；
（四）定期开展巡查，对巡查发现的问题进行交办、督办，提出整改要求；
（五）签发河湖林田长令，部署河湖林田长制重点工作，开展河湖林田突出问题专项整治行动；
（六）督促有关部门对涉及河湖林田具有历史文化价值的实物、设施、场所进行普查并予以保护；
（七）国家、省、市规定的其他职责。
河湖林田长制相关配套制度，应当在本条例实施之日起一年内制定。
分项义务 · 「市、县（区）河湖林田长具体履行下列职责：」
-/
def check_684c6c0030a3_7 := review .obligation 7
theorem rule_684c6c0030a3_7 (xs : List Item) :
    check_684c6c0030a3_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_684c6c0030a3_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_684c6c0030a3_7 (List.replicate 7 .yes) = .clear := by decide
example : check_684c6c0030a3_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_684c6c0030a3_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文
第八条　乡镇（街道）河湖林田长具体履行下列职责：
（一）按照规定开展河湖林田日常巡查；
（二）配合上级河湖林田长、河湖林田长制成员单位开展责任区域的问题整治和执法活动；
（三）组织开展河湖林田日常管护；
（四）按照有关规定和统一部署，聘用网格、巡查、管护人员并监督、指导其开展日常工作；
（五）完成上级河湖林田长交办的任务；
（六）国家、省、市、县（区）规定的其他职责。
乡镇人民政府、街道办事处可以与村（居）主要负责人签订协议书，明确村（居）级河湖林田长及其职责、经费保障等事项。村（居）级河湖林田长按照协议开展相关工作。
分项义务 · 「乡镇（街道）河湖林田长具体履行下列职责：」
-/
def check_684c6c0030a3_8 := review .obligation 6
theorem rule_684c6c0030a3_8 (xs : List Item) :
    check_684c6c0030a3_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_684c6c0030a3_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_684c6c0030a3_8 (List.replicate 6 .yes) = .clear := by decide
example : check_684c6c0030a3_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_684c6c0030a3_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文
第九条　市、县（区）河湖林田长制工作机构设在同级人民政府办公室，承担河湖林田长制组织实施和日常工作。乡镇（街道）应当明确承担河湖林田长制日常工作的机构。
各级河湖林田长制工作机构应当建立完善相关工作机制，促进资源整合，做好组织、协调、分办、督办工作，具体履行下列职责：
（一）根据河湖林田长决策事项拟定年度工作任务；
（二）督促和协调河湖林田长制成员单位落实工作任务；
（三）承办河湖林田长制督查、考核工作；
（四）协助河湖林田长做好巡查等日常工作；
（五）统筹编制一河（湖、林、田）一策方案，建立一河（湖、林、田）一档；
（六）指导和督促水利、林业、自然资源等部门根据有关规定健全工作机构，对接国家、省河湖长办、林长办、田长办的工作事项；
（七）国家、省、市规定的其他职责。
分项义务 · 「各级河湖林田长制工作机构应当建立完善相关工作机制，促进资源整合，做好组织、协调、分办、督办工作，具体履行下列职责：」
-/
def check_684c6c0030a3_9 := review .obligation 7
theorem rule_684c6c0030a3_9 (xs : List Item) :
    check_684c6c0030a3_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_684c6c0030a3_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_684c6c0030a3_9 (List.replicate 7 .yes) = .clear := by decide
example : check_684c6c0030a3_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_684c6c0030a3_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文
第五条　湄洲岛管委会是市人民政府派出机构，依法履行下列职责：
（一）宣传和贯彻有关法律、法规、规章，负责组织本条例的实施；
（二）对辖区内的自然生态资源、风景名胜资源、文化资源实行统一保护管理；
（三）负责辖区内的项目建设、旅游开发、安全生产、社会治安、环境卫生等管理；
（四）组织交通、通讯、电力、供水和污水处理等基础设施建设；
（五）行使市人民政府依法授予和有关行政管理部门依法委托的其他管理职权。
分项义务 · 「湄洲岛管委会是市人民政府派出机构，依法履行下列职责：」
-/
def check_684a47b083b5_5 := review .obligation 5
theorem rule_684a47b083b5_5 (xs : List Item) :
    check_684a47b083b5_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_684a47b083b5_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_684a47b083b5_5 (List.replicate 5 .yes) = .clear := by decide
example : check_684a47b083b5_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_684a47b083b5_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文
第二条　本市行政区域内莆仙戏的保护、传承与发展，适用本条例。
地域和事项 · 「本市行政区域内莆仙戏的保护、传承与发展，适用本条例。」
-/
def domain_17ec0f94fb37_2 : Domain := ⟨"福建省", "莆田市", "莆仙戏的保护、传承与发展", false⟩
def check_17ec0f94fb37_2 := route domain_17ec0f94fb37_2
theorem rule_17ec0f94fb37_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_17ec0f94fb37_2 p c fact other = .included ↔ territory domain_17ec0f94fb37_2 p c ∧
    fact domain_17ec0f94fb37_2.subject = .yes ∧ (domain_17ec0f94fb37_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_17ec0f94fb37_2 p c fact other
example : check_17ec0f94fb37_2 "福建省" "莆田市" (fun _ => .yes) .no = .included := by decide
example : check_17ec0f94fb37_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_17ec0f94fb37_2 "福建省" "莆田市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
