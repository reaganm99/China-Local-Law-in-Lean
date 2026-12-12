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

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文
第二条　本市行政区域内三峡工程建设移民，适用本办法。
地域和事项 · 「本市行政区域内三峡工程建设移民，适用本办法。」
-/
def domain_540e00300e52_2 : Domain := ⟨"重庆市", "", "三峡工程建设移民", false⟩
def check_540e00300e52_2 := route domain_540e00300e52_2
theorem rule_540e00300e52_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_540e00300e52_2 p c fact other = .included ↔ territory domain_540e00300e52_2 p c ∧
    fact domain_540e00300e52_2.subject = .yes ∧ (domain_540e00300e52_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_540e00300e52_2 p c fact other
example : check_540e00300e52_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_540e00300e52_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_540e00300e52_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文
第十八条　父母或者其他监护人有下列情形之一的，未成年人可以向学校、父母或者其他监护人所在单位、村（居）民委员会、妇联、民政部门、未成年人保护组织反映、投诉、求助，或者向公安机关报案，相关单位和组织应当及时处理：
（一）不履行家庭教育职责，使未成年子女置于无人照看或者危险状态的；
（二）采用暴力、侮辱等方式实施家庭教育的；
（三）因父母死亡、失踪、重病、重度残疾，或者父母双方服刑、强制戒毒及其他情形不能履行家庭教育职责的。
其他单位和个人发现前款所列情形，或者未成年子女认为父母或者其他监护人的教育有损自己身心健康的，可以向相关单位和组织反映。
列举情形之一 · 「父母或者其他监护人有下列情形之一的，未成年人可以向学校、父母或者其他监护人所在单位、村（居）民委员会、妇联、民政部门、未成年人保护组织反映、投诉、求助，或者向公安机关报案，相关单位和组织应当及时处理：」
-/
def check_c88e19429304_18 := review .alternative 3
theorem rule_c88e19429304_18 (xs : List Item) :
    check_c88e19429304_18 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_c88e19429304_18 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_c88e19429304_18 (List.replicate 3 .no) = .clear := by decide
example : check_c88e19429304_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_c88e19429304_18 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文
第二条　本市行政区域内促进就业及其相关服务管理活动，适用本条例。
地域和事项 · 「本市行政区域内促进就业及其相关服务管理活动，适用本条例。」
-/
def domain_e3ea40d64a96_2 : Domain := ⟨"重庆市", "", "促进就业及其相关服务管理活动", false⟩
def check_e3ea40d64a96_2 := route domain_e3ea40d64a96_2
theorem rule_e3ea40d64a96_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e3ea40d64a96_2 p c fact other = .included ↔ territory domain_e3ea40d64a96_2 p c ∧
    fact domain_e3ea40d64a96_2.subject = .yes ∧ (domain_e3ea40d64a96_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e3ea40d64a96_2 p c fact other
example : check_e3ea40d64a96_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_e3ea40d64a96_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e3ea40d64a96_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第十一条　居民委员会换届选举期间，市、区县（自治县）、街道应当成立居民委员会换届选举工作指导机构，履行下列职责：
（一）宣传居民委员会选举的法律、法规和政策，引导居民依法选举；
（二）制定选举工作指导方案，并报上一级居民委员会换届选举工作指导机构备案；
（三）组织培训选举工作人员；
（四）指导建立健全选举工作档案，上报有关选举资料；
（五）指导换届选举工作的其他事项。
分项义务 · 「居民委员会换届选举期间，市、区县（自治县）、街道应当成立居民委员会换届选举工作指导机构，履行下列职责：」
-/
def check_5dc78122069b_11 := review .obligation 5
theorem rule_5dc78122069b_11 (xs : List Item) :
    check_5dc78122069b_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5dc78122069b_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5dc78122069b_11 (List.replicate 5 .yes) = .clear := by decide
example : check_5dc78122069b_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_5dc78122069b_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第十四条　居民选举委员会履行下列职责：
（一）拟订本社区换届选举工作实施方案，经居民会议或者居民代表会议讨论通过，报街道居民委员会换届选举工作指导机构备案并公告；
（二）开展选举的宣传、发动工作；
（三）推荐并培训监票人、计票人、唱票人、发票人、登记人、公共代写人等选举工作人员；
（四）公告选举日期、时间、地点及选举方式；
（五）组织选民登记，审查选民资格；
（六）办理委托投票；
（七）组织选民提名候选人，审查候选人资格，公布候选人名单；
（八）主持召开选举大会，组织投票选举，公布选举结果，并报街道换届选举工作指导机构备案；
（九）总结和上报选举工作情况，建立选举工作档案；
（十）在履行职责期间受理居民有关居民委员会选举的意见和投诉；
（十一）组织推选居务监督委员会成员；
（十二）主持居民委员会、居务监督委员会的工作移交；
（十三）负责其他有关选举的工作。
居民选举委员会履行职责至新一届居民委员会、居务监督委员会产生并完成工作移交时终止。
分项义务 · 「居民选举委员会履行下列职责：」
-/
def check_5dc78122069b_14 := review .obligation 13
theorem rule_5dc78122069b_14 (xs : List Item) :
    check_5dc78122069b_14 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_5dc78122069b_14 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_5dc78122069b_14 (List.replicate 13 .yes) = .clear := by decide
example : check_5dc78122069b_14 (List.replicate 13 .unknown) = .pending := by decide
example : check_5dc78122069b_14 (List.replicate 12 .no) = .wrongCount := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第十七条　有下列情形之一，经居民选举委员会确认，不列入参加选举的居民名单：
（一）因精神疾病、智力残疾等原因无法行使选举权和被选举权的；
（二）本人书面明确表示不参加选举的；
（三）登记期间不在本社区居住，居民选举委员会无法与本人取得联系的。
有前款第二项、第三项规定情形的人员，在投票前表示参加选举的，经居民选举委员会确认，列入参加选举的居民名单。
列举情形之一 · 「有下列情形之一，经居民选举委员会确认，不列入参加选举的居民名单：」
-/
def check_5dc78122069b_17 := review .alternative 3
theorem rule_5dc78122069b_17 (xs : List Item) :
    check_5dc78122069b_17 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_5dc78122069b_17 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_5dc78122069b_17 (List.replicate 3 .no) = .clear := by decide
example : check_5dc78122069b_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_5dc78122069b_17 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第二十条　居民委员会成员候选人，应当具备下列条件：
（一）符合本办法规定，已登记参加选举；
（二）拥护中国共产党的领导，遵守宪法、法律、法规和国家政策；
（三）遵守居民自治章程和居民公约；
（四）品行良好，办事公道，作风民主，热心公益，廉洁奉公；
（五）具备与履职要求相适应的文化水平和身体条件；
（六）具有相应的组织管理能力，工作认真负责。
被开除中国共产党党籍，因犯罪受过刑事处罚，利用黑恶势力从事非法活动、组织或者参加非法宗教活动或者邪教活动的，不得作为候选人。
分项义务 · 「居民委员会成员候选人，应当具备下列条件：」
-/
def check_5dc78122069b_20 := review .obligation 6
theorem rule_5dc78122069b_20 (xs : List Item) :
    check_5dc78122069b_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5dc78122069b_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5dc78122069b_20 (List.replicate 6 .yes) = .clear := by decide
example : check_5dc78122069b_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_5dc78122069b_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文
第二条　本市行政区域内川剧的保护传承以及相关工作，适用本条例。
地域和事项 · 「本市行政区域内川剧的保护传承以及相关工作，适用本条例。」
-/
def domain_4efb20da22f9_2 : Domain := ⟨"重庆市", "", "川剧的保护传承以及相关工作", false⟩
def check_4efb20da22f9_2 := route domain_4efb20da22f9_2
theorem rule_4efb20da22f9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4efb20da22f9_2 p c fact other = .included ↔ territory domain_4efb20da22f9_2 p c ∧
    fact domain_4efb20da22f9_2.subject = .yes ∧ (domain_4efb20da22f9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4efb20da22f9_2 p c fact other
example : check_4efb20da22f9_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_4efb20da22f9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4efb20da22f9_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文
第二条　本市行政区域内促进工业设计创新发展、应用推广以及相关支持保障活动，适用本条例。
本条例所称工业设计，是指综合运用科技手段和工学、美学、心理学、经济学等知识，对产品、系统、服务及体验等进行优化整合的创新活动。
地域和事项 · 「本市行政区域内促进工业设计创新发展、应用推广以及相关支持保障活动，适用本条例。」
-/
def domain_0603ba94536e_2 : Domain := ⟨"重庆市", "", "促进工业设计创新发展、应用推广以及相关支持保障活动", false⟩
def check_0603ba94536e_2 := route domain_0603ba94536e_2
theorem rule_0603ba94536e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0603ba94536e_2 p c fact other = .included ↔ territory domain_0603ba94536e_2 p c ∧
    fact domain_0603ba94536e_2.subject = .yes ∧ (domain_0603ba94536e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0603ba94536e_2 p c fact other
example : check_0603ba94536e_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_0603ba94536e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0603ba94536e_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第四十二条　在水域范围内禁止下列行为：
（一）倾倒船舶垃圾；
（二）直接排放未经处理的粪便、污水；
（三）倾倒生活垃圾、建筑垃圾；
（四）在水域最高水位线以下的滩涂和岸坡堆放生活垃圾、建筑垃圾。
违反前款规定的，依照有关法律法规予以处罚。
分项禁止 · 「在水域范围内禁止下列行为：」
-/
def check_2d3be3925d68_42 := review .prohibition 4
theorem rule_2d3be3925d68_42 (xs : List Item) :
    check_2d3be3925d68_42 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_2d3be3925d68_42 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_2d3be3925d68_42 (List.replicate 4 .no) = .clear := by decide
example : check_2d3be3925d68_42 (List.replicate 4 .unknown) = .pending := by decide
example : check_2d3be3925d68_42 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文
第二十条　在城市道路设施上，禁止下列行为：
（一）冲洗机动车；
（二）测试刹车；
（三）排放污水、倾倒垃圾、渣土以及撒漏其他固体、流体物质等；
（四）堆放易燃、易爆、有毒、恶臭、易飞扬物品或者焚烧垃圾等；
（五）移动、损毁路牌等道路设施；
（六）直接在路面搅拌水泥砂浆、混凝土及其他拌和物；
（七）行驶铁轮车、履带车，不采取防护措施的；
（八）其他侵占、损害城市道路设施的行为。
在城市道路非规划地段不得占道从事经营活动。
分项禁止 · 「在城市道路设施上，禁止下列行为：」
-/
def check_c13323a40263_20 := review .prohibition 8
theorem rule_c13323a40263_20 (xs : List Item) :
    check_c13323a40263_20 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_c13323a40263_20 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_c13323a40263_20 (List.replicate 8 .no) = .clear := by decide
example : check_c13323a40263_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_c13323a40263_20 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文
第二十六条　经批准临时占用、挖掘城市道路设施的单位和个人应当遵守下列规定：
（一）将批准文书在现场显著位置公示；
（二）按照批准的地域、范围、用途、时限占用或者挖掘；
（三）挖掘现场应当实行封闭施工，并设置安全警示标志；
（四）采取有效措施控制施工扬尘和路面污染；
（五）临时占道堆放施工材料、建筑渣土和搭建临时工棚应当保持规范、整洁；
（六）临时占用或者挖掘道路设施期限届满时，应当拆除障碍物，恢复道路设施功能，并经城市管理主管部门和公安机关交通管理部门验收合格，符合通行要求后，方可恢复通行。
分项义务 · 「经批准临时占用、挖掘城市道路设施的单位和个人应当遵守下列规定：」
-/
def check_c13323a40263_26 := review .obligation 6
theorem rule_c13323a40263_26 (xs : List Item) :
    check_c13323a40263_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c13323a40263_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c13323a40263_26 (List.replicate 6 .yes) = .clear := by decide
example : check_c13323a40263_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_c13323a40263_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文
第二十九条　有下列行为之一的，公安机关交通管理部门、交通行政主管部门应当及时告知城市管理主管部门：
（一）在已建成的城市道路设施上增设、迁移交通设施、管线等；
（二）设置和移动城市公交站点、站台、亭房等。
前款规定的设施在城市道路设施扩建、改建、维修时可以一并建设的，城市管理主管部门应当及时与公安机关交通管理部门、交通行政主管部门协调，予以一并建设。
列举情形之一 · 「有下列行为之一的，公安机关交通管理部门、交通行政主管部门应当及时告知城市管理主管部门：」
-/
def check_c13323a40263_29 := review .alternative 2
theorem rule_c13323a40263_29 (xs : List Item) :
    check_c13323a40263_29 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_c13323a40263_29 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_c13323a40263_29 (List.replicate 2 .no) = .clear := by decide
example : check_c13323a40263_29 (List.replicate 2 .unknown) = .pending := by decide
example : check_c13323a40263_29 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文
第三十八条　在城市桥涵设施上禁止下列行为：
（一）擅自占用城市桥涵设施；
（二）移动、损坏城市桥涵设施和测量标志；
（三）进行危及城市桥涵设施安全的作业；
（四）擅自搭建建（构）筑物；
（五）其他损坏、侵占、盗窃城市桥涵设施的行为。
城市桥涵设施安全保护区内禁止任何危及桥梁、地下通道、隧道安全的作业行为。
分项禁止 · 「在城市桥涵设施上禁止下列行为：」
-/
def check_c13323a40263_38 := review .prohibition 5
theorem rule_c13323a40263_38 (xs : List Item) :
    check_c13323a40263_38 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_c13323a40263_38 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_c13323a40263_38 (List.replicate 5 .no) = .clear := by decide
example : check_c13323a40263_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_c13323a40263_38 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文
第二条　本市行政区域内平安建设以及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内平安建设以及相关监督管理活动，适用本条例。」
-/
def domain_0efdf1de99bd_2 : Domain := ⟨"重庆市", "", "平安建设以及相关监督管理活动", false⟩
def check_0efdf1de99bd_2 := route domain_0efdf1de99bd_2
theorem rule_0efdf1de99bd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0efdf1de99bd_2 p c fact other = .included ↔ territory domain_0efdf1de99bd_2 p c ∧
    fact domain_0efdf1de99bd_2.subject = .yes ∧ (domain_0efdf1de99bd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0efdf1de99bd_2 p c fact other
example : check_0efdf1de99bd_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_0efdf1de99bd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0efdf1de99bd_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文
第六条　市、区县（自治县）平安建设统筹协调机构负责统筹协调本行政区域内的平安建设工作，履行下列职责：
（一）贯彻党中央、国务院关于平安建设的决策部署；
（二）组织宣传和实施平安建设相关法律、法规、规章和政策；
（三）落实本级党委、上级平安建设统筹协调机构的工作要求；
（四）建立健全本地区平安建设目标体系、工作体系、政策体系和评价体系；
（五）协调和指导有关部门、单位开展平安建设工作，督促落实平安建设责任；
（六）定期分析平安建设形势，推动解决平安建设工作中的重大事项和重大问题；
（七）组织开展平安建设督导检查、考核评价以及表彰奖励工作；
（八）国家和本市规定的其他职责。
分项义务 · 「市、区县（自治县）平安建设统筹协调机构负责统筹协调本行政区域内的平安建设工作，履行下列职责：」
-/
def check_0efdf1de99bd_6 := review .obligation 8
theorem rule_0efdf1de99bd_6 (xs : List Item) :
    check_0efdf1de99bd_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0efdf1de99bd_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0efdf1de99bd_6 (List.replicate 8 .yes) = .clear := by decide
example : check_0efdf1de99bd_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_0efdf1de99bd_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文
第二条　在本市行政区域内从事建筑的新建（改建、扩建）、既有建筑的节能改造、民用建筑的用能系统运行管理及相关管理工作，适用本条例。
地域和事项 · 「在本市行政区域内从事建筑的新建（改建、扩建）、既有建筑的节能改造、民用建筑的用能系统运行管理及相关管理工作，适用本条例。」
-/
def domain_16d9b2888cc0_2 : Domain := ⟨"重庆市", "", "从事建筑的新建（改建、扩建）、既有建筑的节能改造、民用建筑的用能系统运行管理及相关管理工作", false⟩
def check_16d9b2888cc0_2 := route domain_16d9b2888cc0_2
theorem rule_16d9b2888cc0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_16d9b2888cc0_2 p c fact other = .included ↔ territory domain_16d9b2888cc0_2 p c ∧
    fact domain_16d9b2888cc0_2.subject = .yes ∧ (domain_16d9b2888cc0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_16d9b2888cc0_2 p c fact other
example : check_16d9b2888cc0_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_16d9b2888cc0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_16d9b2888cc0_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文
第二十四条　既有建筑节能改造应当遵循下列原则：
（一）技术可行，经济合理；
（二）建筑围护结构改造应当与用能系统改造同步进行；
（三）符合建筑节能强制性标准要求；
（四）确保结构安全，不影响建筑使用功能。
分项义务 · 「既有建筑节能改造应当遵循下列原则：」
-/
def check_16d9b2888cc0_24 := review .obligation 4
theorem rule_16d9b2888cc0_24 (xs : List Item) :
    check_16d9b2888cc0_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_16d9b2888cc0_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_16d9b2888cc0_24 (List.replicate 4 .yes) = .clear := by decide
example : check_16d9b2888cc0_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_16d9b2888cc0_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文
第十四条　开发区管理机构依法履行下列职责：
（一）组织实施市、区县（自治县）开发区发展规划；
（二）制定、实施开发区管理制度和措施；
（三）开展招商引资工作，营造良好营商环境；
（四）建立健全创新创业制度，构建创新创业服务体系；
（五）组织、协调落实开发区内基础设施和公共服务设施的建设和管理；
（六）落实生态环境保护、安全生产监督管理、国防动员等要求；
（七）为开发区内的企业和相关机构等提供指导、咨询和服务，协调解决相关问题；
（八）市、区县（自治县）人民政府赋予的其他职责。
分项义务 · 「开发区管理机构依法履行下列职责：」
-/
def check_319d75fe0530_14 := review .obligation 8
theorem rule_319d75fe0530_14 (xs : List Item) :
    check_319d75fe0530_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_319d75fe0530_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_319d75fe0530_14 (List.replicate 8 .yes) = .clear := by decide
example : check_319d75fe0530_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_319d75fe0530_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文
第二条　本条例适用于本市行政区域内开展或者发起的志愿服务。
地域和事项 · 「本条例适用于本市行政区域内开展或者发起的志愿服务。」
-/
def domain_b0e86174e2ee_2 : Domain := ⟨"重庆市", "", "开展或者发起的志愿服务", false⟩
def check_b0e86174e2ee_2 := route domain_b0e86174e2ee_2
theorem rule_b0e86174e2ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b0e86174e2ee_2 p c fact other = .included ↔ territory domain_b0e86174e2ee_2 p c ∧
    fact domain_b0e86174e2ee_2.subject = .yes ∧ (domain_b0e86174e2ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b0e86174e2ee_2 p c fact other
example : check_b0e86174e2ee_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_b0e86174e2ee_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b0e86174e2ee_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文
第十二条　志愿者应当履行下列义务：
（一）遵守法律、法规；
（二）遵守所在的志愿服务组织的章程和制度；
（三）履行志愿服务承诺或者协议约定，在志愿服务过程中接受所在的志愿服务组织的安排和管理；
（四）尊重志愿服务对象，不得损害志愿服务对象的合法权益，不得向志愿服务对象索取或者变相索取报酬；
（五）不得利用志愿者身份组织或者参与营利性或者违背社会公德的活动。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_b0e86174e2ee_12 := review .obligation 5
theorem rule_b0e86174e2ee_12 (xs : List Item) :
    check_b0e86174e2ee_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b0e86174e2ee_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b0e86174e2ee_12 (List.replicate 5 .yes) = .clear := by decide
example : check_b0e86174e2ee_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_b0e86174e2ee_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文
第十五条　志愿服务组织应当履行下列职责：
（一）制定志愿服务工作计划并组织实施；
（二）发布志愿服务信息；
（三）负责志愿者的招募、注册、培训、考核、记录服务和激励等工作；
（四）向社会公开其名称、住所、章程、服务范围、联系方式和活动开展情况；
（五）依法筹集、使用和管理志愿服务活动经费、物资并向社会公开，依法接受监督与审计；
（六）为本组织的志愿者提供必要的帮助和保障，维护其合法权益；
（七）评价本组织的志愿者的服务绩效，无偿、如实出具志愿服务相关证明；
（八）开展志愿服务的宣传、交流与合作；
（九）履行法律、法规和志愿服务组织章程规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_b0e86174e2ee_15 := review .obligation 9
theorem rule_b0e86174e2ee_15 (xs : List Item) :
    check_b0e86174e2ee_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_b0e86174e2ee_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_b0e86174e2ee_15 (List.replicate 9 .yes) = .clear := by decide
example : check_b0e86174e2ee_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_b0e86174e2ee_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文
第十三条　自然人、法人和非法人组织开展演出、比赛、销售、拍卖等经营性活动，承诺将全部或者部分所得用于慈善目的的，应当遵守下列规定：
（一）在举办活动前与慈善组织或者其他接受捐赠的人签订书面捐赠协议，并不得指定捐赠人的利害关系人作为受益人；
（二）在捐赠协议中明确约定经营性活动所得用于捐赠的具体比例或者金额、用途以及履行时限等；
（三）对外宣传应当符合捐赠协议的约定，不得有虚假或者引人误解的内容；
（四）按照捐赠协议履行捐赠义务，并在活动结束后三个月内或者按照捐赠协议的约定时限将捐赠情况向社会公开。
分项义务 · 「自然人、法人和非法人组织开展演出、比赛、销售、拍卖等经营性活动，承诺将全部或者部分所得用于慈善目的的，应当遵守下列规定：」
-/
def check_ebebb7db639a_13 := review .obligation 4
theorem rule_ebebb7db639a_13 (xs : List Item) :
    check_ebebb7db639a_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ebebb7db639a_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ebebb7db639a_13 (List.replicate 4 .yes) = .clear := by decide
example : check_ebebb7db639a_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_ebebb7db639a_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文
第二条　本市行政区域内的户外广告设置、发布和管理活动，适用本条例。
地域和事项 · 「本市行政区域内的户外广告设置、发布和管理活动，适用本条例。」
-/
def domain_48c03fe9e630_2 : Domain := ⟨"重庆市", "", "的户外广告设置、发布和管理活动", false⟩
def check_48c03fe9e630_2 := route domain_48c03fe9e630_2
theorem rule_48c03fe9e630_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48c03fe9e630_2 p c fact other = .included ↔ territory domain_48c03fe9e630_2 p c ∧
    fact domain_48c03fe9e630_2.subject = .yes ∧ (domain_48c03fe9e630_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_48c03fe9e630_2 p c fact other
example : check_48c03fe9e630_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_48c03fe9e630_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48c03fe9e630_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第二条　本市行政区域内的招标、投标、开标、评标、中标、合同签订等招标投标活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内的招标、投标、开标、评标、中标、合同签订等招标投标活动及其监督管理，适用本条例。」
-/
def domain_52e643524797_2 : Domain := ⟨"重庆市", "", "的招标、投标、开标、评标、中标、合同签订等招标投标活动及其监督管理", false⟩
def check_52e643524797_2 := route domain_52e643524797_2
theorem rule_52e643524797_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_52e643524797_2 p c fact other = .included ↔ territory domain_52e643524797_2 p c ∧
    fact domain_52e643524797_2.subject = .yes ∧ (domain_52e643524797_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_52e643524797_2 p c fact other
example : check_52e643524797_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_52e643524797_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_52e643524797_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第三十七条　评标专家应当履行下列义务：
（一）如实填报并及时更新个人信息，配合市发展改革部门的管理工作；
（二）按时参加评标工作；
（三）存在回避情形的，依法主动申请回避；
（四）遵守评标工作纪律和评标现场管理规定；
（五）客观、公正、廉洁、高效开展评标工作，对评标过程和结果保密；
（六）协助招标人处理异议，按照规定进行复核，纠正评标报告中的错误；
（七）发现招标投标活动中的违法违规行为，主动向招标人、有关行业监督部门反映，协助有关部门开展监督、检查、调查。
分项义务 · 「评标专家应当履行下列义务：」
-/
def check_52e643524797_37 := review .obligation 7
theorem rule_52e643524797_37 (xs : List Item) :
    check_52e643524797_37 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_52e643524797_37 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_52e643524797_37 (List.replicate 7 .yes) = .clear := by decide
example : check_52e643524797_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_52e643524797_37 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文
第二条　本市行政区域内推进成渝地区区域科技创新中心（以下简称科技创新中心）建设的有关工作，适用本条例。
地域和事项 · 「本市行政区域内推进成渝地区区域科技创新中心（以下简称科技创新中心）建设的有关工作，适用本条例。」
-/
def domain_502b691b0830_2 : Domain := ⟨"重庆市", "", "推进成渝地区区域科技创新中心（以下简称科技创新中心）建设的有关工作", false⟩
def check_502b691b0830_2 := route domain_502b691b0830_2
theorem rule_502b691b0830_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_502b691b0830_2 p c fact other = .included ↔ territory domain_502b691b0830_2 p c ∧
    fact domain_502b691b0830_2.subject = .yes ∧ (domain_502b691b0830_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_502b691b0830_2 p c fact other
example : check_502b691b0830_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_502b691b0830_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_502b691b0830_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文
第八条　 
教育督导机构在本级人民政府领导下依法独立行使教育督导职能，履行下列职责：
（一）对本级人民政府有关部门和下级人民政府履行教育管理的职责实施监督；
（二）按行政管理权限对各类学校规范办学实施监督和指导；
（三）对本级人民政府及其有关部门的教育政策进行跟踪分析，提出意见和建议；
（四）对教育发展状况和教育质量组织开展评估、监测；
（五）监督评估监测机构的教育评估监测活动；
（六）培训、考核和管理督学；
（七）法律、法规规定和本级人民政府确定的其他职责。
分项义务 · 「教育督导机构在本级人民政府领导下依法独立行使教育督导职能，履行下列职责：」
-/
def check_c2f43f6bf354_8 := review .obligation 7
theorem rule_c2f43f6bf354_8 (xs : List Item) :
    check_c2f43f6bf354_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c2f43f6bf354_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c2f43f6bf354_8 (List.replicate 7 .yes) = .clear := by decide
example : check_c2f43f6bf354_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_c2f43f6bf354_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文
第十条　  督学履行下列职责：
（一）受教育督导机构指派，对学校实施经常性督导；
（二）参加教育督导机构组织的专项督导和综合督导；
（三）参加教育督导机构组织的评估、监测；
（四）完成教育督导机构指派的其他工作。
分项义务 · 「督学履行下列职责：」
-/
def check_c2f43f6bf354_10 := review .obligation 4
theorem rule_c2f43f6bf354_10 (xs : List Item) :
    check_c2f43f6bf354_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c2f43f6bf354_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c2f43f6bf354_10 (List.replicate 4 .yes) = .clear := by decide
example : check_c2f43f6bf354_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_c2f43f6bf354_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文
第十二条　  实施督导的督学有下列情形之一的，应当回避：
（一）是被督导单位主要负责人近亲属的；
（二）配偶、父母或者子女在被督导单位就业的；
（三）是被督导单位工作人员的；
（四）从被督导单位离职不满三年的；
（五）其他可能影响客观公正实施教育督导情形的。
督学的回避由督学本人或者被督导单位向指派督学的督导机构提出申请，并由教育督导机构负责人决定。
教育督导机构发现实施督导的督学存在应当回避情形的，可以直接决定督学的回避。
列举情形之一 · 「实施督导的督学有下列情形之一的，应当回避：」
-/
def check_c2f43f6bf354_12 := review .alternative 5
theorem rule_c2f43f6bf354_12 (xs : List Item) :
    check_c2f43f6bf354_12 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_c2f43f6bf354_12 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_c2f43f6bf354_12 (List.replicate 5 .no) = .clear := by decide
example : check_c2f43f6bf354_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_c2f43f6bf354_12 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文
第十八条　 市、区县（自治县）教育督导机构按照国家规定对各级各类学校实施经常性督导，履行下列职责：
（一）按照行政管理权限，根据本行政区域内的学校布局和在校学生规模等情况设立教育督导责任区；
（二）按照一名督学负责三至五所学校的原则指派督学对责任区内学校的教育教学工作实施经常性督导；
（三）将督学的姓名、联系电话等基本信息公布在责任区内学校的显著位置；
（四）建立教育督导责任区督学的轮换制度。
分项义务 · 「市、区县（自治县）教育督导机构按照国家规定对各级各类学校实施经常性督导，履行下列职责：」
-/
def check_c2f43f6bf354_18 := review .obligation 4
theorem rule_c2f43f6bf354_18 (xs : List Item) :
    check_c2f43f6bf354_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c2f43f6bf354_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c2f43f6bf354_18 (List.replicate 4 .yes) = .clear := by decide
example : check_c2f43f6bf354_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_c2f43f6bf354_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文
第二条　本市行政区域内促进数字经济发展相关活动，适用本条例。
本条例所称数字经济，是指以数据资源为关键要素，以现代信息网络为主要载体，以信息通信技术融合应用、全要素数字化转型为重要推动力的新经济形态。
地域和事项 · 「本市行政区域内促进数字经济发展相关活动，适用本条例。」
-/
def domain_99ba332f51f2_2 : Domain := ⟨"重庆市", "", "促进数字经济发展相关活动", false⟩
def check_99ba332f51f2_2 := route domain_99ba332f51f2_2
theorem rule_99ba332f51f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_99ba332f51f2_2 p c fact other = .included ↔ territory domain_99ba332f51f2_2 p c ∧
    fact domain_99ba332f51f2_2.subject = .yes ∧ (domain_99ba332f51f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_99ba332f51f2_2 p c fact other
example : check_99ba332f51f2_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_99ba332f51f2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_99ba332f51f2_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文
第二条　本市行政区域内开展数据处理活动及其安全监督管理，适用本条例。
地域和事项 · 「本市行政区域内开展数据处理活动及其安全监督管理，适用本条例。」
-/
def domain_6bd4072b5580_2 : Domain := ⟨"重庆市", "", "开展数据处理活动及其安全监督管理", false⟩
def check_6bd4072b5580_2 := route domain_6bd4072b5580_2
theorem rule_6bd4072b5580_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6bd4072b5580_2 p c fact other = .included ↔ territory domain_6bd4072b5580_2 p c ∧
    fact domain_6bd4072b5580_2.subject = .yes ∧ (domain_6bd4072b5580_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6bd4072b5580_2 p c fact other
example : check_6bd4072b5580_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_6bd4072b5580_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6bd4072b5580_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文
第二十条　数据处理者对在业务活动中产生、获取的数据承担安全管理主体责任，应当履行下列义务：
（一）建立健全全流程数据安全管理制度；
（二）采取访问控制、安全认证等技术措施保障数据安全；
（三）制定数据安全事件应急预案，每年开展应急演练；
（四）加强风险监测，发现数据安全缺陷、漏洞等风险隐患时，立即采取补救措施；
（五）及时报告与处置数据安全事件；
（六）每年组织开展数据安全教育培训；
（七）委托他人建设、维护信息系统和开展数据处理活动的，应当明确双方数据安全保护义务和责任，并加强对受委托单位的监督管理；
（八）法律、法规规定的其他数据安全保护义务。
数据处理者应当定期对其处理个人信息遵守法律、行政法规的情况进行合规审计。
分项义务 · 「数据处理者对在业务活动中产生、获取的数据承担安全管理主体责任，应当履行下列义务：」
-/
def check_6bd4072b5580_20 := review .obligation 8
theorem rule_6bd4072b5580_20 (xs : List Item) :
    check_6bd4072b5580_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6bd4072b5580_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6bd4072b5580_20 (List.replicate 8 .yes) = .clear := by decide
example : check_6bd4072b5580_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_6bd4072b5580_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，推动社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_5d1e7e210deb_2 : Domain := ⟨"重庆市", "", "的文明行为促进及其相关工作", false⟩
def check_5d1e7e210deb_2 := route domain_5d1e7e210deb_2
theorem rule_5d1e7e210deb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d1e7e210deb_2 p c fact other = .included ↔ territory domain_5d1e7e210deb_2 p c ∧
    fact domain_5d1e7e210deb_2.subject = .yes ∧ (domain_5d1e7e210deb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d1e7e210deb_2 p c fact other
example : check_5d1e7e210deb_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_5d1e7e210deb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d1e7e210deb_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文
第三十九条　市、区县（自治县）精神文明建设委员会应当履行下列职责：
（一）制定文明行为促进工作规划、政策；
（二）指导新时代文明实践中心建设；
（三）统筹协调、组织指导文明行为促进工作；
（四）监督有关单位履行文明行为促进工作职责。
分项义务 · 「市、区县（自治县）精神文明建设委员会应当履行下列职责：」
-/
def check_5d1e7e210deb_39 := review .obligation 4
theorem rule_5d1e7e210deb_39 (xs : List Item) :
    check_5d1e7e210deb_39 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5d1e7e210deb_39 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5d1e7e210deb_39 (List.replicate 4 .yes) = .clear := by decide
example : check_5d1e7e210deb_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_5d1e7e210deb_39 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文
第四十条　市、区县（自治县）精神文明建设委员会办事机构应当履行下列职责：
（一）制定文明行为促进工作计划和具体措施；
（二）建立健全文明行为促进工作责任制和考核制度；
（三）组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建工作；
（四）组织开展文明行为先进典型表彰奖励、优待和宣传工作；
（五）督促检查有关单位文明行为促进工作情况。
分项义务 · 「市、区县（自治县）精神文明建设委员会办事机构应当履行下列职责：」
-/
def check_5d1e7e210deb_40 := review .obligation 5
theorem rule_5d1e7e210deb_40 (xs : List Item) :
    check_5d1e7e210deb_40 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5d1e7e210deb_40 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5d1e7e210deb_40 (List.replicate 5 .yes) = .clear := by decide
example : check_5d1e7e210deb_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_5d1e7e210deb_40 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第二条　在本市行政区域内和本市组织到市外的旅游活动、为旅游活动提供相关服务的经营活动以及相关监督管理活动，适用本条例。
地域和事项 · 「在本市行政区域内和本市组织到市外的旅游活动、为旅游活动提供相关服务的经营活动以及相关监督管理活动，适用本条例。」
-/
def domain_f9de6045d20c_2 : Domain := ⟨"重庆市", "", "和本市组织到市外的旅游活动、为旅游活动提供相关服务的经营活动以及相关监督管理活动", false⟩
def check_f9de6045d20c_2 := route domain_f9de6045d20c_2
theorem rule_f9de6045d20c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9de6045d20c_2 p c fact other = .included ↔ territory domain_f9de6045d20c_2 p c ∧
    fact domain_f9de6045d20c_2.subject = .yes ∧ (domain_f9de6045d20c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9de6045d20c_2 p c fact other
example : check_f9de6045d20c_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_f9de6045d20c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9de6045d20c_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第三十七条　旅行社不得以不合理的低价组织旅游活动，诱骗旅游者，不得通过安排购物或者另行付费旅游项目获取回扣等不正当利益。旅行社组织、接待旅游者，不得指定具体购物场所，不得安排另行付费旅游项目，但是，经双方协商一致或者旅游者要求的除外。
旅行社与旅游者在书面合同中约定安排购物和另行付费旅游项目的，应当以显著的方式明示；未事先约定但旅游者要求安排的，旅行社应当与旅游者协商一致，并签订补充协议后，方可安排。
安排购物场所和另行付费旅游项目的，应当遵守下列规定：
（一）不得影响其他旅游者行程安排；
（二）事先向旅游者明示约定的购物场所、另行付费的旅游项目的基本信息，同时告知可能存在的风险；
（三）不得向旅游者指定或者推荐未向社会其他公众开放经营的购物场所、另行付费的旅游项目。
旅游者在与旅行社约定的购物场所购买到假冒伪劣商品或者失效、变质商品的，旅游者可以要求旅行社负责退（换）商品或者先行赔偿；旅行社赔偿后，有权向旅游商品的经营者追偿。
分项义务 · 「安排购物场所和另行付费旅游项目的，应当遵守下列规定：」
-/
def check_f9de6045d20c_37 := review .obligation 3
theorem rule_f9de6045d20c_37 (xs : List Item) :
    check_f9de6045d20c_37 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f9de6045d20c_37 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f9de6045d20c_37 (List.replicate 3 .yes) = .clear := by decide
example : check_f9de6045d20c_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_f9de6045d20c_37 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第四十条　旅行社委托其他旅行社代理销售包价旅游产品，或者接受其他旅行社的委托代理销售包价旅游产品，应当遵守下列规定：
（一）具有销售包价旅游产品的相应业务经营资质；
（二）签订书面委托代理合同，约定代理销售的内容和形式、代理费及其支付方式、违约责任、投诉受理机制、应急处置程序等内容；
（三）向旅游者明示委托代理关系。
代理社与旅游者订立包价旅游合同、收取旅游费用，应当在包价旅游合同中载明委托社、代理社的基本信息和代理销售的内容。
分项义务 · 「旅行社委托其他旅行社代理销售包价旅游产品，或者接受其他旅行社的委托代理销售包价旅游产品，应当遵守下列规定：」
-/
def check_f9de6045d20c_40 := review .obligation 3
theorem rule_f9de6045d20c_40 (xs : List Item) :
    check_f9de6045d20c_40 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f9de6045d20c_40 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f9de6045d20c_40 (List.replicate 3 .yes) = .clear := by decide
example : check_f9de6045d20c_40 (List.replicate 3 .unknown) = .pending := by decide
example : check_f9de6045d20c_40 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文
第六条　市和区县（自治县）设立未成年人保护和预防未成年人犯罪工作协调机构，其日常工作由同级共产主义青年团委员会承担，并配备专职工作人员。协调机构由人民政府及其有关部门、人民法院、人民检察院等单位负责人组成。
乡镇人民政府、街道办事处应当确定人员负责未成年人保护和预防未成年人犯罪工作。
未成年人保护和预防未成年人犯罪工作协调机构履行下列职责：
（一）宣传和贯彻《中华人民共和国未成年人保护法》、《中华人民共和国预防未成年人犯罪法》等法律法规，并对实施情况进行检查、监督；
（二）协调解决本行政区域未成年人保护和预防未成年人犯罪工作中的重大问题；
（三）组织、协调、指导、监督有关部门和社会团体、企事业组织共同做好未成年人保护和预防未成年人犯罪工作；
（四）接受有关侵犯未成年人合法权益的投诉、举报、控告，对侵犯未成年人合法权益的行为提出处理意见或者移送有关部门查处；
（五）组织开展未成年人保护和预防未成年人犯罪工作的调查研究，向有关主管机关和部门提出意见和建议；
（六）开展未成年人保护和预防未成年人犯罪工作的经验交流和学术研讨，宣传和推广未成年人保护和预防未成年人犯罪工作的有益经验；
（七）制定未成年人保护和预防未成年人犯罪工作发展规划，建立和完善未成年人保护和预防未成年人犯罪的工作制度；
（八）对本级未成年人保护和预防未成年人犯罪工作成员单位和下一级未成年人保护和预防未成年人犯罪工作协调机构履行职责的情况进行年度目标任务考核，并纳入市人民政府年度目标考核。
分项义务 · 「未成年人保护和预防未成年人犯罪工作协调机构履行下列职责：」
-/
def check_3319b6f498f7_6 := review .obligation 8
theorem rule_3319b6f498f7_6 (xs : List Item) :
    check_3319b6f498f7_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3319b6f498f7_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3319b6f498f7_6 (List.replicate 8 .yes) = .clear := by decide
example : check_3319b6f498f7_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_3319b6f498f7_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第十一条　村民委员会换届选举期间，市、区县（自治县）、乡、民族乡、镇应当成立村民委员会换届选举工作指导机构，履行下列职责：
（一）宣传村民委员会选举的法律、法规和政策，引导村民依法选举；
（二）制定选举工作指导方案，并报上一级村民委员会换届选举工作指导机构备案；
（三）组织培训选举工作人员；
（四）指导建立、健全选举工作档案，上报有关选举资料；
（五）指导换届选举工作的其他事项。
分项义务 · 「村民委员会换届选举期间，市、区县（自治县）、乡、民族乡、镇应当成立村民委员会换届选举工作指导机构，履行下列职责：」
-/
def check_8932e57a0540_11 := review .obligation 5
theorem rule_8932e57a0540_11 (xs : List Item) :
    check_8932e57a0540_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8932e57a0540_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8932e57a0540_11 (List.replicate 5 .yes) = .clear := by decide
example : check_8932e57a0540_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_8932e57a0540_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第十五条　村民选举委员会履行下列职责：
（一）拟订本村换届选举工作实施方案，经村民会议或者村民代表会议讨论通过，报乡、民族乡、镇村民委员会换届选举工作指导机构备案并公告；
（二）开展选举的宣传、动员工作，解答村民提出的有关选举的问题；
（三）推荐并培训监票人、计票人、唱票人、发票人、登记人、公共代写人等选举工作人员；
（四）公布选举的时间、地点和方式；
（五）审查、登记并公布登记参加选举的村民名单；
（六）办理委托投票；
（七）审查村民委员会成员候选人资格，依法组织产生候选人，组织候选人与村民见面；
（八）主持召开选举大会，组织投票选举，公布选举结果，并报乡、民族乡、镇村民委员会换届选举工作指导机构备案；
（九）总结和上报选举工作情况，建立选举工作档案；
（十）在履行职责期间受理村民有关村民委员会选举的意见、投诉和申诉；
（十一）组织推选村务监督委员会成员；
（十二）主持村民委员会、村务监督委员会的工作移交；
（十三）负责其他有关选举的工作。
村民选举委员会履行职责至新一届村民委员会、村务监督委员会产生并完成工作移交时终止。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_8932e57a0540_15 := review .obligation 13
theorem rule_8932e57a0540_15 (xs : List Item) :
    check_8932e57a0540_15 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_8932e57a0540_15 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_8932e57a0540_15 (List.replicate 13 .yes) = .clear := by decide
example : check_8932e57a0540_15 (List.replicate 13 .unknown) = .pending := by decide
example : check_8932e57a0540_15 (List.replicate 12 .no) = .wrongCount := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第十八条　有下列情形之一，经村民选举委员会确认，不列入参加选举的村民名单：
（一）因精神疾病或者智力残疾等原因无法行使选举权和被选举权的；
（二）本人书面明确表示不参加选举的；
（三）登记期间不在本村居住，村民选举委员会无法与本人取得联系的。
有前款第二项、第三项规定情形的村民，在投票前表示参加选举的，经村民选举委员会确认，列入参加选举的村民名单。
列举情形之一 · 「有下列情形之一，经村民选举委员会确认，不列入参加选举的村民名单：」
-/
def check_8932e57a0540_18 := review .alternative 3
theorem rule_8932e57a0540_18 (xs : List Item) :
    check_8932e57a0540_18 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8932e57a0540_18 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8932e57a0540_18 (List.replicate 3 .no) = .clear := by decide
example : check_8932e57a0540_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_8932e57a0540_18 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第二十一条　村民委员会成员候选人应当具备下列条件：
（一）符合本办法规定，已登记参加选举；
（二）拥护中国共产党的领导，遵守宪法、法律、法规和国家政策；
（三）品行良好，办事公道，作风民主，热心公益，廉洁奉公；
（四）遵守村民自治章程和村规民约；
（五）具备与履职要求相适应的文化水平和身体条件；
（六）具有相应的组织管理能力，工作认真负责。
被开除中国共产党党籍，因犯罪受过刑事处罚，利用宗族或者黑恶势力从事非法活动，组织或者参加非法宗教活动或者邪教活动的，不得作为候选人。
分项义务 · 「村民委员会成员候选人应当具备下列条件：」
-/
def check_8932e57a0540_21 := review .obligation 6
theorem rule_8932e57a0540_21 (xs : List Item) :
    check_8932e57a0540_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8932e57a0540_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8932e57a0540_21 (List.replicate 6 .yes) = .clear := by decide
example : check_8932e57a0540_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_8932e57a0540_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文
第三十七条　供水单位应当遵守下列规定：
（一）保持供水安全稳定；
（二）依照价格标准计量收费；
（三）设立服务电话，并向社会公布，接受用水户监督；
（四）规范供水档案管理；
（五）法律、法规规定的其他义务。
分项义务 · 「供水单位应当遵守下列规定：」
-/
def check_c4c5ea623b58_37 := review .obligation 5
theorem rule_c4c5ea623b58_37 (xs : List Item) :
    check_c4c5ea623b58_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c4c5ea623b58_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c4c5ea623b58_37 (List.replicate 5 .yes) = .clear := by decide
example : check_c4c5ea623b58_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_c4c5ea623b58_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文
第三十八条　用水户应当遵守下列规定：
（一）按时交纳水费；
（二）不得擅自改变用水性质；
（三）不得盗用或者擅自向其他单位和个人转供用水；
（四）变更户名或者终止用水，应当及时告知供水单位或者办理相关手续。
分项义务 · 「用水户应当遵守下列规定：」
-/
def check_c4c5ea623b58_38 := review .obligation 4
theorem rule_c4c5ea623b58_38 (xs : List Item) :
    check_c4c5ea623b58_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c4c5ea623b58_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c4c5ea623b58_38 (List.replicate 4 .yes) = .clear := by decide
example : check_c4c5ea623b58_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_c4c5ea623b58_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文
第二条　本市行政区域内从事档案收集、整理、保护、利用及其监督管理等活动，适用本条例。
本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。
地域和事项 · 「本市行政区域内从事档案收集、整理、保护、利用及其监督管理等活动，适用本条例。」
-/
def domain_c2fc4ef72123_2 : Domain := ⟨"重庆市", "", "从事档案收集、整理、保护、利用及其监督管理等活动", false⟩
def check_c2fc4ef72123_2 := route domain_c2fc4ef72123_2
theorem rule_c2fc4ef72123_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c2fc4ef72123_2 p c fact other = .included ↔ territory domain_c2fc4ef72123_2 p c ∧
    fact domain_c2fc4ef72123_2.subject = .yes ∧ (domain_c2fc4ef72123_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c2fc4ef72123_2 p c fact other
example : check_c2fc4ef72123_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_c2fc4ef72123_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c2fc4ef72123_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文
第六条　本市档案馆分为地方国家档案馆、部门档案馆和企业事业单位档案馆。地方国家档案馆包括综合档案馆和专门档案馆。
地方国家档案馆应当配备与其职责和规模相适应的专业人员，履行下列职责：
（一）收集本馆分管范围内的档案；
（二）按照规定整理、保管档案；
（三）依法向社会开放档案，并采取各种形式研究、开发档案资源，为各方面利用档案资源提供服务；
（四）开展宣传教育，发挥爱国主义教育和历史文化教育功能。
部门档案馆和企业事业单位档案馆参照前款规定依法履行相应职责。
分项义务 · 「地方国家档案馆应当配备与其职责和规模相适应的专业人员，履行下列职责：」
-/
def check_c2fc4ef72123_6 := review .obligation 4
theorem rule_c2fc4ef72123_6 (xs : List Item) :
    check_c2fc4ef72123_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c2fc4ef72123_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c2fc4ef72123_6 (List.replicate 4 .yes) = .clear := by decide
example : check_c2fc4ef72123_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_c2fc4ef72123_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文
第二条　本市行政区域内的民兵工作，以及预备役人员的选拔补充、协助管理、动员征召等工作，适用本条例。
地域和事项 · 「本市行政区域内的民兵工作，以及预备役人员的选拔补充、协助管理、动员征召等工作，适用本条例。」
-/
def domain_dd5608711513_2 : Domain := ⟨"重庆市", "", "的民兵工作，以及预备役人员的选拔补充、协助管理、动员征召等工作", false⟩
def check_dd5608711513_2 := route domain_dd5608711513_2
theorem rule_dd5608711513_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dd5608711513_2 p c fact other = .included ↔ territory domain_dd5608711513_2 p c ∧
    fact domain_dd5608711513_2.subject = .yes ∧ (domain_dd5608711513_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dd5608711513_2 p c fact other
example : check_dd5608711513_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_dd5608711513_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dd5608711513_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文
第二条　本市行政区域内促进民营经济发展工作，适用本条例。
本条例所称民营经济组织，是指在中华人民共和国境内依法设立的由中国公民控股或者实际控制的营利法人、非法人组织和个体工商户，以及前述组织控股或者实际控制的营利法人、非法人组织。
地域和事项 · 「本市行政区域内促进民营经济发展工作，适用本条例。」
-/
def domain_b9136bcbbbc2_2 : Domain := ⟨"重庆市", "", "促进民营经济发展工作", false⟩
def check_b9136bcbbbc2_2 := route domain_b9136bcbbbc2_2
theorem rule_b9136bcbbbc2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b9136bcbbbc2_2 p c fact other = .included ↔ territory domain_b9136bcbbbc2_2 p c ∧
    fact domain_b9136bcbbbc2_2.subject = .yes ∧ (domain_b9136bcbbbc2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b9136bcbbbc2_2 p c fact other
example : check_b9136bcbbbc2_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_b9136bcbbbc2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b9136bcbbbc2_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文
第四十九条　民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人不得实施下列行为：
（一）干预依法应当由民营经济组织自主决策的事项；
（二）利用行政或者刑事手段违法干预经济纠纷；
（三）没有法律、法规依据强制或者变相强制参加评比、达标、表彰、培训、考核、考试以及类似活动；
（四）指定或者变相指定中介服务机构提供服务；
（五）强制或者变相强制捐赠款物或者摊派任务；
（六）没有法律、法规依据强制或者变相强制参加行业协会商会等社会组织；
（七）其他侵害民营经济组织及其经营者合法权益的行为。
分项禁止 · 「民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人不得实施下列行为：」
-/
def check_b9136bcbbbc2_49 := review .prohibition 7
theorem rule_b9136bcbbbc2_49 (xs : List Item) :
    check_b9136bcbbbc2_49 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_b9136bcbbbc2_49 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_b9136bcbbbc2_49 (List.replicate 7 .no) = .clear := by decide
example : check_b9136bcbbbc2_49 (List.replicate 7 .unknown) = .pending := by decide
example : check_b9136bcbbbc2_49 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文
第五十条　民营经济组织的名称权、名誉权、荣誉权和民营经济组织经营者的名誉权、荣誉权、隐私权、个人信息等人格权益受法律保护，任何单位和个人不得实施下列行为：
（一）利用互联网等传播渠道进行侮辱、诽谤；
（二）编造、传播虚假信息和误导性信息；
（三）恶意发布负面报道、评论，并以删帖、消除影响为名索要财物、要求投放广告和开展商业合作等；
（四）其他损害民营经济组织及其经营者人格权益的行为。
民营经济组织及其经营者的人格权益受到恶意侵害致使民营经济组织生产经营、投资融资等活动遭受实际损失的，侵权人依法承担赔偿责任。
网络服务提供者应当依法加强网络信息内容管理，建立健全投诉、举报机制，依法及时处置恶意侵害民营经济组织及其经营者合法权益的违法信息，并向有关主管部门报告。
分项禁止 · 「民营经济组织的名称权、名誉权、荣誉权和民营经济组织经营者的名誉权、荣誉权、隐私权、个人信息等人格权益受法律保护，任何单位和个人不得实施下列行为：」
-/
def check_b9136bcbbbc2_50 := review .prohibition 4
theorem rule_b9136bcbbbc2_50 (xs : List Item) :
    check_b9136bcbbbc2_50 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_b9136bcbbbc2_50 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_b9136bcbbbc2_50 (List.replicate 4 .no) = .clear := by decide
example : check_b9136bcbbbc2_50 (List.replicate 4 .unknown) = .pending := by decide
example : check_b9136bcbbbc2_50 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文
第四条　市、区县（自治县）人民政府应当加强水上交通安全管理，建立健全水上交通安全管理责任制度，协调解决水上交通安全管理工作中的重大问题，制定水上交通安全事故应急救援预案，落实人员、装备和经费，保障应急救援工作正常开展。
乡（镇）人民政府、街道办事处对本行政区域内的水上交通安全管理履行下列职责：
（一）建立健全村（居）民委员会和船舶所有人、经营人的船舶安全责任制；
（二）落实渡口船舶、船员、旅客定额的安全管理责任制和客渡船舶签单发航管理制度；
（三）负责本行政区域内乡镇自用船舶登记管理工作；
（四）确定水上交通安全管理的专门人员；
（五）组织安全宣传、安全检查和安全隐患督察整改，以及安全管理人员的考评；
（六）督促船舶所有人、经营人和船员遵守有关内河交通安全的法律、法规和规章。
分项义务 · 「乡（镇）人民政府、街道办事处对本行政区域内的水上交通安全管理履行下列职责：」
-/
def check_9ab1719119f5_4 := review .obligation 6
theorem rule_9ab1719119f5_4 (xs : List Item) :
    check_9ab1719119f5_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9ab1719119f5_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9ab1719119f5_4 (List.replicate 6 .yes) = .clear := by decide
example : check_9ab1719119f5_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_9ab1719119f5_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文
第三十条　有下列情形之一的，公安机关可以决定有关船舶停航、改变航向、停止作业或者驶向指定地点：
（一）反恐怖活动；
（二）处置严重暴力犯罪行为、保护重大刑事案件犯罪现场、追捕重大犯罪嫌疑人；
（三）处理重大水域治安事件；
（四）重大安全保卫任务；
（五）法律、法规规定的其他情形。
公安机关采取上述措施，应当通知有关部门或者机构；有关部门或者机构应当予以协助。
列举情形之一 · 「有下列情形之一的，公安机关可以决定有关船舶停航、改变航向、停止作业或者驶向指定地点：」
-/
def check_52985f94780a_30 := review .alternative 5
theorem rule_52985f94780a_30 (xs : List Item) :
    check_52985f94780a_30 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_52985f94780a_30 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_52985f94780a_30 (List.replicate 5 .no) = .clear := by decide
example : check_52985f94780a_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_52985f94780a_30 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文
第十四条　申请设立专用水文测站应当具备下列条件：
（一）具有开展水文监测工作必要的场地和基础设施；
（二）具有必需的水文监测专用技术装备和计量器具；
（三）具有相应的专业技术人员。
专用水文测站由设立单位建设和管理；设立单位可以委托市水文机构管理。
分项义务 · 「申请设立专用水文测站应当具备下列条件：」
-/
def check_0a720ed8e961_14 := review .obligation 3
theorem rule_0a720ed8e961_14 (xs : List Item) :
    check_0a720ed8e961_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0a720ed8e961_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0a720ed8e961_14 (List.replicate 3 .yes) = .clear := by decide
example : check_0a720ed8e961_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_0a720ed8e961_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文
第五十三条　在饮用水水源二级保护区内，除遵守准保护区管理规定外，还应当禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置从事危险化学品、煤炭、矿砂、水泥等装卸作业的货运码头、建筑物、构筑物；
（三）设置水上经营性餐饮、娱乐设施；
（四）从事采砂、对水体有污染的水产养殖、放养畜禽等活动；
（五）新增使用农药、化肥的农业种植和经济林。
对前款第一项中已建成的排放污染物的建设项目，由区县（自治县）人民政府责令拆除或者关闭。对第五项中已有的农业种植和经济林，由区县（自治县）人民政府责令有序调整为绿色农业。
在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分项禁止 · 「在饮用水水源二级保护区内，除遵守准保护区管理规定外，还应当禁止下列行为：」
-/
def check_a2ce1adef102_53 := review .prohibition 5
theorem rule_a2ce1adef102_53 (xs : List Item) :
    check_a2ce1adef102_53 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_a2ce1adef102_53 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_a2ce1adef102_53 (List.replicate 5 .no) = .clear := by decide
example : check_a2ce1adef102_53 (List.replicate 5 .unknown) = .pending := by decide
example : check_a2ce1adef102_53 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文
第五十四条　在饮用水水源一级保护区内，除遵守准保护区、二级保护区管理规定外，还应当禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（三）新增农业种植。
对前款第一项中已建成的与供水设施和保护水源无关的建设项目，由区县（自治县）人民政府责令拆除或者关闭。对第三项中已有的农业种植，区县（自治县）人民政府应当制定限期退出计划，并组织实施。
分项禁止 · 「在饮用水水源一级保护区内，除遵守准保护区、二级保护区管理规定外，还应当禁止下列行为：」
-/
def check_a2ce1adef102_54 := review .prohibition 3
theorem rule_a2ce1adef102_54 (xs : List Item) :
    check_a2ce1adef102_54 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_a2ce1adef102_54 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_a2ce1adef102_54 (List.replicate 3 .no) = .clear := by decide
example : check_a2ce1adef102_54 (List.replicate 3 .unknown) = .pending := by decide
example : check_a2ce1adef102_54 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文
第二条　在本市行政区域内开发、利用、节约、保护和管理水资源，适用本条例。
本条例所称水资源，包括地表水和地下水。
地域和事项 · 「在本市行政区域内开发、利用、节约、保护和管理水资源，适用本条例。」
-/
def domain_53a67d8c3adb_2 : Domain := ⟨"重庆市", "", "开发、利用、节约、保护和管理水资源", false⟩
def check_53a67d8c3adb_2 := route domain_53a67d8c3adb_2
theorem rule_53a67d8c3adb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_53a67d8c3adb_2 p c fact other = .included ↔ territory domain_53a67d8c3adb_2 p c ∧
    fact domain_53a67d8c3adb_2.subject = .yes ∧ (domain_53a67d8c3adb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_53a67d8c3adb_2 p c fact other
example : check_53a67d8c3adb_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_53a67d8c3adb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_53a67d8c3adb_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文
第三十六条　载客十二人以下客运船舶运输经营者应当遵守下列规定：
（一）按照公布的票价、航线、运行时间提供运输服务；
（二）不得以虚假宣传等不正当手段招揽旅客。
分项义务 · 「载客十二人以下客运船舶运输经营者应当遵守下列规定：」
-/
def check_fe14586dbbc0_36 := review .obligation 2
theorem rule_fe14586dbbc0_36 (xs : List Item) :
    check_fe14586dbbc0_36 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_fe14586dbbc0_36 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_fe14586dbbc0_36 (List.replicate 2 .yes) = .clear := by decide
example : check_fe14586dbbc0_36 (List.replicate 2 .unknown) = .pending := by decide
example : check_fe14586dbbc0_36 (List.replicate 1 .no) = .wrongCount := by decide

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文
第十四条　在河道管理范围内禁止下列行为：
（一）建设妨碍行洪的建筑物、构筑物；
（二）修建围堤、阻水渠道、阻水道路；
（三）填堵、封盖集水面积超过两平方公里的河道；
（四）弃置、倾倒矿渣、石渣、煤灰、泥土、垃圾等废弃物；
（五）堆放阻碍行洪或者影响堤防护岸安全的物料；
（六）种植阻碍行洪的林木或者高秆作物（堤防防护林除外）；
（七）设置阻碍行洪的养殖网箱、拦河渔具；
（八）侵占、损毁堤防、护岸、闸坝等水工程建筑物；
（九）侵占、损毁、移动历史洪痕标志、标示河道管理范围的界桩、公告牌以及防汛、水文监测、通信照明等设施；
（十）在堤防和护堤地从事建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；
（十一）其他影响河势稳定、危害河道堤防护岸安全、妨碍河道行洪的行为。
分项禁止 · 「在河道管理范围内禁止下列行为：」
-/
def check_d67616795869_14 := review .prohibition 11
theorem rule_d67616795869_14 (xs : List Item) :
    check_d67616795869_14 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_d67616795869_14 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_d67616795869_14 (List.replicate 11 .no) = .clear := by decide
example : check_d67616795869_14 (List.replicate 11 .unknown) = .pending := by decide
example : check_d67616795869_14 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文
第二条　本市行政区域内河长制的实施，适用本条例。
地域和事项 · 「本市行政区域内河长制的实施，适用本条例。」
-/
def domain_f39c581669da_2 : Domain := ⟨"重庆市", "", "河长制的实施", false⟩
def check_f39c581669da_2 := route domain_f39c581669da_2
theorem rule_f39c581669da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f39c581669da_2 p c fact other = .included ↔ territory domain_f39c581669da_2 p c ∧
    fact domain_f39c581669da_2.subject = .yes ∧ (domain_f39c581669da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f39c581669da_2 p c fact other
example : check_f39c581669da_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_f39c581669da_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f39c581669da_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文
第二条　本市行政区域内的法律援助以及相关工作，适用本条例。
地域和事项 · 「本市行政区域内的法律援助以及相关工作，适用本条例。」
-/
def domain_f6e3715d753a_2 : Domain := ⟨"重庆市", "", "的法律援助以及相关工作", false⟩
def check_f6e3715d753a_2 := route domain_f6e3715d753a_2
theorem rule_f6e3715d753a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f6e3715d753a_2 p c fact other = .included ↔ territory domain_f6e3715d753a_2 p c ∧
    fact domain_f6e3715d753a_2.subject = .yes ∧ (domain_f6e3715d753a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f6e3715d753a_2 p c fact other
example : check_f6e3715d753a_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_f6e3715d753a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f6e3715d753a_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文
第五条　市、区县（自治县）司法行政部门应当设立法律援助机构。法律援助机构负责组织实施法律援助工作，履行下列职责：
（一）受理、审查法律援助申请；
（二）指派或者安排律师、基层法律服务工作者、法律援助志愿者等法律援助人员提供法律援助；
（三）支付法律援助补贴；
（四）开展法律援助业务培训；
（五）开展法律援助服务质量评估；
（六）法律、法规规定的其他职责。
分项义务 · 「法律援助机构负责组织实施法律援助工作，履行下列职责：」
-/
def check_f6e3715d753a_5 := review .obligation 6
theorem rule_f6e3715d753a_5 (xs : List Item) :
    check_f6e3715d753a_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f6e3715d753a_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f6e3715d753a_5 (List.replicate 6 .yes) = .clear := by decide
example : check_f6e3715d753a_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_f6e3715d753a_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文
第二条　本市行政区域内从事测绘地理信息活动，适用本条例。
地域和事项 · 「本市行政区域内从事测绘地理信息活动，适用本条例。」
-/
def domain_df27ece25c7e_2 : Domain := ⟨"重庆市", "", "从事测绘地理信息活动", false⟩
def check_df27ece25c7e_2 := route domain_df27ece25c7e_2
theorem rule_df27ece25c7e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_df27ece25c7e_2 p c fact other = .included ↔ territory domain_df27ece25c7e_2 p c ∧
    fact domain_df27ece25c7e_2.subject = .yes ∧ (domain_df27ece25c7e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_df27ece25c7e_2 p c fact other
example : check_df27ece25c7e_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_df27ece25c7e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_df27ece25c7e_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第十二条　经营者提供的商品，属于工业品或者农副产品制成品的，应当符合下列规定：
（一）附具检验合格证；
（二）有中文标明的商品名称、生产厂厂名和厂址、使用说明；
（三）标明商品的生产日期、主要成份；
（四）限期使用的商品应当在显著位置标明有效期限或者安全使用期限；
（五）对关系人体健康和人身、财产安全或者对使用、维护有特殊要求的商品，应当有警示标志或者中文警示说明。
分项义务 · 「经营者提供的商品，属于工业品或者农副产品制成品的，应当符合下列规定：」
-/
def check_04601ef9c3f2_12 := review .obligation 5
theorem rule_04601ef9c3f2_12 (xs : List Item) :
    check_04601ef9c3f2_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_04601ef9c3f2_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_04601ef9c3f2_12 (List.replicate 5 .yes) = .clear := by decide
example : check_04601ef9c3f2_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_04601ef9c3f2_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第二条　本市行政区域内的消防工作以及相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内的消防工作以及相关应急救援工作，适用本条例。」
-/
def domain_e044c29a15fc_2 : Domain := ⟨"重庆市", "", "的消防工作以及相关应急救援工作", false⟩
def check_e044c29a15fc_2 := route domain_e044c29a15fc_2
theorem rule_e044c29a15fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e044c29a15fc_2 p c fact other = .included ↔ territory domain_e044c29a15fc_2 p c ∧
    fact domain_e044c29a15fc_2.subject = .yes ∧ (domain_e044c29a15fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e044c29a15fc_2 p c fact other
example : check_e044c29a15fc_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_e044c29a15fc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e044c29a15fc_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第十三条　市、区县（自治县）人民政府应当履行下列职责：
（一）统筹城乡消防发展，编制消防规划并将其纳入国土空间规划；
（二）保障资金投入，将公共消防设施建设和消防工作经费纳入财政预算；
（三）研究部署消防工作重大事项，建立健全消防工作协调机制；
（四）对严重影响公共安全的重大火灾隐患或者区域性火灾隐患实行挂牌督办并督促整改；
（五）对下一级人民政府以及本级人民政府有关部门履行消防安全职责的情况进行检查、考核；
（六）组织火灾扑救和应急救援工作；
（七）法律、法规规定的其他职责。
分项义务 · 「市、区县（自治县）人民政府应当履行下列职责：」
-/
def check_e044c29a15fc_13 := review .obligation 7
theorem rule_e044c29a15fc_13 (xs : List Item) :
    check_e044c29a15fc_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e044c29a15fc_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e044c29a15fc_13 (List.replicate 7 .yes) = .clear := by decide
example : check_e044c29a15fc_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_e044c29a15fc_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第十五条　乡镇人民政府、街道办事处应当履行下列职责：
（一）明确负责消防工作的机构和人员，将有关消防工作纳入网格治理体系；
（二）编制消防规划或者在乡镇国土空间规划中设立消防专篇，并组织实施；
（三）安排必要的资金，用于公共消防设施建设和业务经费支出；
（四）组织开展消防安全整治和检查，督促整改火灾隐患；
（五）指导、支持村（居）民委员会开展群众性的消防安全工作；
（六）法律、法规规定的其他职责。
分项义务 · 「乡镇人民政府、街道办事处应当履行下列职责：」
-/
def check_e044c29a15fc_15 := review .obligation 6
theorem rule_e044c29a15fc_15 (xs : List Item) :
    check_e044c29a15fc_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e044c29a15fc_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e044c29a15fc_15 (List.replicate 6 .yes) = .clear := by decide
example : check_e044c29a15fc_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_e044c29a15fc_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第十六条　消防救援机构应当履行下列职责：
（一）依法行使消防安全综合监管职能，推动落实消防安全责任制；
（二）组织拟订消防规划并协调、指导有关部门实施；
（三）承担火灾预防、消防监督执法以及火灾事故调查处理相关工作；
（四）承担城乡综合性消防救援工作，统一组织和指挥火灾现场扑救，参加火灾以外其他灾害事故的应急救援工作；
（五）开展消防安全宣传教育，组织指导社会消防力量建设；
（六）法律、法规规定的其他职责。
分项义务 · 「消防救援机构应当履行下列职责：」
-/
def check_e044c29a15fc_16 := review .obligation 6
theorem rule_e044c29a15fc_16 (xs : List Item) :
    check_e044c29a15fc_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e044c29a15fc_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e044c29a15fc_16 (List.replicate 6 .yes) = .clear := by decide
example : check_e044c29a15fc_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_e044c29a15fc_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第十七条　住房城乡建设部门应当履行下列职责：
（一）对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查；
（二）督促、指导物业服务企业按照有关规定做好共用消防设施维护管理等消防安全防范工作；
（三）依法查处违反相关建设工程消防管理的违法行为；
（四）参与火灾事故调查处理；
（五）法律、法规规定的其他职责。
分项义务 · 「住房城乡建设部门应当履行下列职责：」
-/
def check_e044c29a15fc_17 := review .obligation 5
theorem rule_e044c29a15fc_17 (xs : List Item) :
    check_e044c29a15fc_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e044c29a15fc_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e044c29a15fc_17 (List.replicate 5 .yes) = .clear := by decide
example : check_e044c29a15fc_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_e044c29a15fc_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第十九条　公安机关应当履行下列职责：
（一）维护火灾事故现场秩序，开展交通疏导，保护火灾现场；
（二）依法查处职责范围内涉及消防安全的违法犯罪行为；
（三）参与火灾事故调查处理，依法控制火灾肇事嫌疑人；
（四）法律、法规规定的其他职责。
公安派出所按照规定开展日常消防监督检查、消防宣传教育，协助消防救援机构查处有关违法行为。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_e044c29a15fc_19 := review .obligation 4
theorem rule_e044c29a15fc_19 (xs : List Item) :
    check_e044c29a15fc_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e044c29a15fc_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e044c29a15fc_19 (List.replicate 4 .yes) = .clear := by decide
example : check_e044c29a15fc_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_e044c29a15fc_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第三条　本市行政区域内的价格认定活动，适用本条例。
地域和事项 · 「本市行政区域内的价格认定活动，适用本条例。」
-/
def domain_8bf2674a0b5d_3 : Domain := ⟨"重庆市", "", "的价格认定活动", false⟩
def check_8bf2674a0b5d_3 := route domain_8bf2674a0b5d_3
theorem rule_8bf2674a0b5d_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8bf2674a0b5d_3 p c fact other = .included ↔ territory domain_8bf2674a0b5d_3 p c ∧
    fact domain_8bf2674a0b5d_3.subject = .yes ∧ (domain_8bf2674a0b5d_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_8bf2674a0b5d_3 p c fact other
example : check_8bf2674a0b5d_3 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_8bf2674a0b5d_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8bf2674a0b5d_3 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第九条　价格认定人员有下列情形之一的，应当自行回避，提出机关或者当事人也可以要求其回避：
（一）是价格认定事项当事人、代理人或者当事人、代理人近亲属的；
（二）本人或者其近亲属与价格认定事项有利害关系的；
（三）与价格认定事项或者当事人、代理人有其他关系，可能影响价格认定公正的。
价格认定人员的回避由价格认定机构负责人决定；价格认定机构负责人的回避由同级价格主管部门负责人决定。
列举情形之一 · 「价格认定人员有下列情形之一的，应当自行回避，提出机关或者当事人也可以要求其回避：」
-/
def check_8bf2674a0b5d_9 := review .alternative 3
theorem rule_8bf2674a0b5d_9 (xs : List Item) :
    check_8bf2674a0b5d_9 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8bf2674a0b5d_9 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8bf2674a0b5d_9 (List.replicate 3 .no) = .clear := by decide
example : check_8bf2674a0b5d_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_8bf2674a0b5d_9 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第二十三条　有下列情形之一的，应当中止价格认定：
（一）提出机关书面要求中止的；
（二）提出机关不能按规定或者约定时间提供相关材料的；
（三）价格认定机构和提出机关协商中止的；
（四）其他原因导致价格认定工作暂时无法进行的。
价格认定机构中止价格认定的，应当出具价格认定中止通知书并说明理由。中止价格认定的原因消除后，价格认定机构应当恢复价格认定程序并出具恢复价格认定通知书。
列举情形之一 · 「有下列情形之一的，应当中止价格认定：」
-/
def check_8bf2674a0b5d_23 := review .alternative 4
theorem rule_8bf2674a0b5d_23 (xs : List Item) :
    check_8bf2674a0b5d_23 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8bf2674a0b5d_23 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8bf2674a0b5d_23 (List.replicate 4 .no) = .clear := by decide
example : check_8bf2674a0b5d_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_8bf2674a0b5d_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第二十四条　有下列情形之一的，应当终止价格认定：
（一）价格认定材料不完整、不充分，不能作出价格认定结论的；
（二）提出机关书面撤回的；
（三）因不可抗力致使价格认定无法继续进行的。
价格认定机构终止价格认定的，应当出具价格认定终止通知书并说明理由。
列举情形之一 · 「有下列情形之一的，应当终止价格认定：」
-/
def check_8bf2674a0b5d_24 := review .alternative 3
theorem rule_8bf2674a0b5d_24 (xs : List Item) :
    check_8bf2674a0b5d_24 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8bf2674a0b5d_24 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8bf2674a0b5d_24 (List.replicate 3 .no) = .clear := by decide
example : check_8bf2674a0b5d_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_8bf2674a0b5d_24 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第十二条　从事液化气经营应当具备下列条件：
（一）有依法设立的液化气储配站或瓶装供应站（点）；
（二）有健全的安全管理制度和安全操作规程；
（三）有安全管理机构或专职安全管理人员；
（四）有事故应急救援预案及与之相适应的装备和人员；
（五）法律、法规规定的其他条件。
液化气储配站应当具有符合国家或行业标准的运输、接卸、储存、充装、计量设备和安全设施，储罐容积不低于二百立方米。
液化气瓶装供应站（点）有相互毗邻并采用防火墙有效分离的管理用房和瓶库房，瓶库房面积不小于二十平方米，有防火、防爆、防雷、防静电等安全设施，内部及周边安全间距符合国家标准和规范化要求。
分项义务 · 「从事液化气经营应当具备下列条件：」
-/
def check_cd55c1200222_12 := review .obligation 5
theorem rule_cd55c1200222_12 (xs : List Item) :
    check_cd55c1200222_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cd55c1200222_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cd55c1200222_12 (List.replicate 5 .yes) = .clear := by decide
example : check_cd55c1200222_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_cd55c1200222_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第十八条　液化气经营者应当遵守下列规定：
（一）建立用户管理档案；
（二）向用户提供液化气安全使用说明书，告知报修电话，指导用户安全使用液化气；
（三）保证市场供应，维护市场秩序；
（四）按照国家有关规定安排从业人员参加培训、考核；
（五）使用检验合格并有检验合格标识的气瓶。
分项义务 · 「液化气经营者应当遵守下列规定：」
-/
def check_cd55c1200222_18 := review .obligation 5
theorem rule_cd55c1200222_18 (xs : List Item) :
    check_cd55c1200222_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cd55c1200222_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cd55c1200222_18 (List.replicate 5 .yes) = .clear := by decide
example : check_cd55c1200222_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_cd55c1200222_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第二十四条　充装液化气应当遵守下列规定：
（一）充装液化气应当获得市特种设备安全监督管理部门颁发的气瓶充装许可证；
（二）充装液化气应当在液化气储配站内的固定设施上进行，禁止从罐车直接向钢瓶充装液化气；
（三）充装前在液化气储配站内的固定排残设施上排除残液，禁止私自处理残液和在钢瓶之间翻倒液化气；
（四）充装的液化气质量和计量应当符合国家和本市有关规定，残液不得超过总充装量的百分之五；
（五）在充装后的液化气钢瓶上张贴警示标识和安全标签；
（六）不得向无燃气经营许可证的单位和个人充装液化气。
分项义务 · 「充装液化气应当遵守下列规定：」
-/
def check_cd55c1200222_24 := review .obligation 6
theorem rule_cd55c1200222_24 (xs : List Item) :
    check_cd55c1200222_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cd55c1200222_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cd55c1200222_24 (List.replicate 6 .yes) = .clear := by decide
example : check_cd55c1200222_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_cd55c1200222_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文
第二条　在本市行政区域内从事湿地保护、利用、修复及相关管理活动，适用本条例。
地域和事项 · 「在本市行政区域内从事湿地保护、利用、修复及相关管理活动，适用本条例。」
-/
def domain_9640681e89ec_2 : Domain := ⟨"重庆市", "", "从事湿地保护、利用、修复及相关管理活动", false⟩
def check_9640681e89ec_2 := route domain_9640681e89ec_2
theorem rule_9640681e89ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9640681e89ec_2 p c fact other = .included ↔ territory domain_9640681e89ec_2 p c ∧
    fact domain_9640681e89ec_2.subject = .yes ∧ (domain_9640681e89ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9640681e89ec_2 p c fact other
example : check_9640681e89ec_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_9640681e89ec_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9640681e89ec_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文
第二条　本市行政区域内燃放烟花爆竹及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内燃放烟花爆竹及相关管理活动，适用本条例。」
-/
def domain_2ec2ddb23cfc_2 : Domain := ⟨"重庆市", "", "燃放烟花爆竹及相关管理活动", false⟩
def check_2ec2ddb23cfc_2 := route domain_2ec2ddb23cfc_2
theorem rule_2ec2ddb23cfc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2ec2ddb23cfc_2 p c fact other = .included ↔ territory domain_2ec2ddb23cfc_2 p c ∧
    fact domain_2ec2ddb23cfc_2.subject = .yes ∧ (domain_2ec2ddb23cfc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2ec2ddb23cfc_2 p c fact other
example : check_2ec2ddb23cfc_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_2ec2ddb23cfc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2ec2ddb23cfc_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第二条　本市行政区域内的物业管理及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的物业管理及相关监督管理活动，适用本条例。」
-/
def domain_53b44a05d5c7_2 : Domain := ⟨"重庆市", "", "的物业管理及相关监督管理活动", false⟩
def check_53b44a05d5c7_2 := route domain_53b44a05d5c7_2
theorem rule_53b44a05d5c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_53b44a05d5c7_2 p c fact other = .included ↔ territory domain_53b44a05d5c7_2 p c ∧
    fact domain_53b44a05d5c7_2.subject = .yes ∧ (domain_53b44a05d5c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_53b44a05d5c7_2 p c fact other
example : check_53b44a05d5c7_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_53b44a05d5c7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_53b44a05d5c7_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第十三条　业主、物业使用人应当依法履行下列义务：
（一）遵守临时管理规约、管理规约和业主大会议事规则；
（二）遵守物业管理区域内物业共有部位和共有设施设备的使用，公共秩序、公共安全和环境卫生的维护等方面的制度；
（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；
（四）按照国家有关规定交存物业专项维修资金；
（五）按时交纳物业服务费用；
（六）法律、法规规定的其他义务。
业主不得以放弃权利为由不履行业主义务。
分项义务 · 「业主、物业使用人应当依法履行下列义务：」
-/
def check_53b44a05d5c7_13 := review .obligation 6
theorem rule_53b44a05d5c7_13 (xs : List Item) :
    check_53b44a05d5c7_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_53b44a05d5c7_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_53b44a05d5c7_13 (List.replicate 6 .yes) = .clear := by decide
example : check_53b44a05d5c7_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_53b44a05d5c7_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第三十三条　业主委员会及其成员应当遵守法律、法规和管理规约，诚实守信、勤勉尽责，不得有下列行为：
（一）以虚列支出、虚报账目等方式挪用、侵占业主的物业专项维修资金、公共收益等共有财产；
（二）索取、收受建设单位、物业服务企业或者有利害关系业主提供的利益或者报酬；
（三）利用职务之便接受减免物业服务费、停车费等相关费用，或者向物业服务企业销售商品、承揽业务，获取其他不正当利益；
（四）违规泄露其他业主的信息或者将业主信息用于与物业服务无关的活动；
（五）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料，或者擅自使用业主委员会印章；
（六）拒不执行街道办事处、乡（镇）人民政府、相关主管部门关于本物业管理区域的整改要求或者人民法院有关裁判，或者打击、报复、诽谤、陷害有关投诉人、举报人；
（七）无故连续三次缺席业主委员会会议；
（八）其他损害业主共同利益或者可能影响其公正履行职责的行为。
业主委员会成员违反前款规定的，由街道办事处、乡（镇）人民政府责令暂停履行职责，由业主大会会议决定终止其成员职务。终止业主委员会成员职务时，应当允许该成员提出申辩并记录归档。
分项禁止 · 「业主委员会及其成员应当遵守法律、法规和管理规约，诚实守信、勤勉尽责，不得有下列行为：」
-/
def check_53b44a05d5c7_33 := review .prohibition 8
theorem rule_53b44a05d5c7_33 (xs : List Item) :
    check_53b44a05d5c7_33 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_53b44a05d5c7_33 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_53b44a05d5c7_33 (List.replicate 8 .no) = .clear := by decide
example : check_53b44a05d5c7_33 (List.replicate 8 .unknown) = .pending := by decide
example : check_53b44a05d5c7_33 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第七十三条　业主、物业使用人使用物业，应当自觉遵守法律、法规、管理规约的规定和业主大会、业主委员会的决定，不得损害公共利益和他人合法权益。
物业管理区域内禁止下列行为：
（一）占用地上或者地下空间违法修建建筑物、构筑物；
（二）破坏或者擅自改变房屋外观；
（三）损坏或者擅自变动房屋承重结构、主体结构；
（四）将无防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间、厨房改在下层住户的卧室、起居室（厅）、书房的上方；
（五）存放、铺设超负荷物品；
（六）发出超出规定标准的噪声；
（七）违反安全管理规定存放易燃、易爆、剧毒、放射性等危险物品；
（八）擅自占用居住区绿地，或者擅自移植、砍伐小区内的树木；
（九）损坏、挪用、停用消防设施和器材，占用、堵塞、封闭疏散通道、消防通道、消防车操作场地；
（十）违反法律、法规和管理规约饲养犬只；
（十一）在畜禽禁养区内养殖家畜家禽，或者在畜禽限养区内违规养殖畜禽；
（十二）损坏或者擅自占用、改建物业共有部位、共有设施设备；
（十三）乱丢垃圾、高空抛物；
（十四）法律、法规和管理规约禁止的其他行为。
物业管理区域内发生上述行为时，业主、物业使用人有权投诉、举报，物业服务企业、业主委员会应当及时予以劝阻、制止，并将劝阻、制止情况存档保留；劝阻、制止无效的，物业服务企业、业主委员会应当在物业管理区域内通报，并及时报告有关部门，有关部门应当依法及时处理。因上述行为导致他人合法权益受到侵害的，受害人可以依法向人民法院提起诉讼。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_53b44a05d5c7_73 := review .prohibition 14
theorem rule_53b44a05d5c7_73 (xs : List Item) :
    check_53b44a05d5c7_73 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_53b44a05d5c7_73 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_53b44a05d5c7_73 (List.replicate 14 .no) = .clear := by decide
example : check_53b44a05d5c7_73 (List.replicate 14 .unknown) = .pending := by decide
example : check_53b44a05d5c7_73 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第九十条　有下列情形之一，需要使用物业专项维修资金的，业主委员会、物业服务企业或者相关业主经街道办事处、乡（镇）人民政府书面同意，可以向区县（自治县）住房城乡建设主管部门申请适用应急简易程序：
（一）屋面防水损坏造成渗漏，严重影响正常使用的；
（二）电梯故障，无法正常运行的；
（三）高层住宅水泵损坏，导致供水中断的；
（四）楼体外立面有脱落危险，危及人身安全的；
（五）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍的；
（六）消防设施损坏，危及公共消防安全的。
物业服务企业应当将紧急情况下专项维修资金申请、使用情况，及时予以公示。
列举情形之一 · 「有下列情形之一，需要使用物业专项维修资金的，业主委员会、物业服务企业或者相关业主经街道办事处、乡（镇）人民政府书面同意，可以向区县（自治县）住房城乡建设主管部门申请适用应急简易程序：」
-/
def check_53b44a05d5c7_90 := review .alternative 6
theorem rule_53b44a05d5c7_90 (xs : List Item) :
    check_53b44a05d5c7_90 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_53b44a05d5c7_90 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_53b44a05d5c7_90 (List.replicate 6 .no) = .clear := by decide
example : check_53b44a05d5c7_90 (List.replicate 6 .unknown) = .pending := by decide
example : check_53b44a05d5c7_90 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第九十三条　市住房城乡建设主管部门履行下列职责：
（一）拟定或者制定物业管理相关政策措施和配套规定，以及临时管理规约、管理规约、业主大会议事规则、前期物业服务合同、物业服务合同、承接查验协议等示范文本；
（二）建立健全住宅等不同物业类型的物业服务标准和服务规范，建立物业服务信用信息管理体系，并定期向社会公布；
（三）建立和维护包括业主决策信息系统和信用信息管理系统在内的物业管理信息系统，供业主、业主委员会免费使用；
（四）指导全市物业专项维修资金监督管理工作；
（五）宣传和贯彻执行物业管理有关法律、法规，建立完善业主委员会和物业服务企业的培训制度；
（六）指导和监督区县（自治县）住房城乡建设主管部门开展物业管理活动的监督管理工作；
（七）法律、法规规定的其他职责。
分项义务 · 「市住房城乡建设主管部门履行下列职责：」
-/
def check_53b44a05d5c7_93 := review .obligation 7
theorem rule_53b44a05d5c7_93 (xs : List Item) :
    check_53b44a05d5c7_93 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_53b44a05d5c7_93 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_53b44a05d5c7_93 (List.replicate 7 .yes) = .clear := by decide
example : check_53b44a05d5c7_93 (List.replicate 7 .unknown) = .pending := by decide
example : check_53b44a05d5c7_93 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第九十四条　区县（自治县）住房城乡建设主管部门履行下列职责：
（一）贯彻执行物业管理法律、法规和相关规定，负责物业管理区域、物业承接查验、前期物业服务合同、临时管理规约、管理规约、物业服务合同的备案；
（二）指导和监督街道办事处、乡（镇）人民政府依法开展物业管理相关工作、调处物业管理矛盾纠纷；
（三）负责物业服务企业和从业人员的监督管理，开展物业服务质量监督检查，建立物业管理诚信档案并接受查询；
（四）监督管理物业管理招投标活动和物业专项维修资金；
（五）查处违反第七十三条第二款第三项、第四项、第五项、第十二项规定的行为；
（六）宣传物业管理有关法律、法规和政策，定期开展物业管理业务培训；
（七）法律、法规规定的其他职责。
分项义务 · 「区县（自治县）住房城乡建设主管部门履行下列职责：」
-/
def check_53b44a05d5c7_94 := review .obligation 7
theorem rule_53b44a05d5c7_94 (xs : List Item) :
    check_53b44a05d5c7_94 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_53b44a05d5c7_94 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_53b44a05d5c7_94 (List.replicate 7 .yes) = .clear := by decide
example : check_53b44a05d5c7_94 (List.replicate 7 .unknown) = .pending := by decide
example : check_53b44a05d5c7_94 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第九十六条　街道办事处、乡（镇）人民政府履行下列职责：
（一）指导和监督业主大会、业主委员会的组建和换届改选，负责业主委员会备案；
（二）指导和监督业主大会、业主委员会依法履行职责；
（三）指导和监督物业服务企业履行法定义务，对物业服务实施情况开展监督检查；
（四）参加物业承接查验，指导和监督物业服务项目的移交、接管；
（五）建立物业管理矛盾投诉调解机制，调处物业管理纠纷；
（六）管理物业档案，协助开展辖区内物业服务信用信息的采集和核查工作；
（七）法律、法规规定的其他职责。
分项义务 · 「街道办事处、乡（镇）人民政府履行下列职责：」
-/
def check_53b44a05d5c7_96 := review .obligation 7
theorem rule_53b44a05d5c7_96 (xs : List Item) :
    check_53b44a05d5c7_96 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_53b44a05d5c7_96 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_53b44a05d5c7_96 (List.replicate 7 .yes) = .clear := by decide
example : check_53b44a05d5c7_96 (List.replicate 7 .unknown) = .pending := by decide
example : check_53b44a05d5c7_96 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第九十七条　居（村）民委员会履行下列职责：
（一）协助和配合街道办事处、乡（镇）人民政府做好本条例第九十六条的相关工作；
（二）派员参加业主大会和业主委员会会议，了解物业管理工作情况；
（三）对业主大会、业主委员会和物业服务企业的日常工作进行指导和监督；
（四）法律、法规规定的其他职责。
鼓励在居（村）民委员会设立环境和物业管理委员会，具体指导和监督业主委员会、物业服务企业依法履行职责。
分项义务 · 「居（村）民委员会履行下列职责：」
-/
def check_53b44a05d5c7_97 := review .obligation 4
theorem rule_53b44a05d5c7_97 (xs : List Item) :
    check_53b44a05d5c7_97 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_53b44a05d5c7_97 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_53b44a05d5c7_97 (List.replicate 4 .yes) = .clear := by decide
example : check_53b44a05d5c7_97 (List.replicate 4 .unknown) = .pending := by decide
example : check_53b44a05d5c7_97 (List.replicate 3 .no) = .wrongCount := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第十条　特种设备生产单位应当遵守下列规定：
（一）依法取得特种设备生产许可并保持取得生产许可所应具备的条件；
（二）保证特种设备生产符合安全技术规范以及相关标准的要求，对其生产的特种设备的安全性能负责；
（三）特种设备出厂时，随附安全技术规范要求的设计文件、产品质量合格证明、安装及使用维护保养说明、监督检验证明等相关技术资料和文件（以下称出厂资料），并在特种设备显著位置设置产品铭牌、安全警示标志及其说明；
（四）法定代表人或者主要负责人变更的，应当自变更之日起三十日内报原生产许可证的发证机关备案；
（五）单位名称或者单位地址变更的，应当自变更之日起三十日内提出申请，依法办理变更手续；
（六）不得生产不符合安全性能要求和能效指标以及国家明令淘汰的特种设备；
（七）不得超出生产许可的范围和期限从事生产活动；
（八）不得伪造、变造、倒卖、出租、出借生产许可证；
（九）法律、法规的其他规定。
分项义务 · 「特种设备生产单位应当遵守下列规定：」
-/
def check_27101f8a98b3_10 := review .obligation 9
theorem rule_27101f8a98b3_10 (xs : List Item) :
    check_27101f8a98b3_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_27101f8a98b3_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_27101f8a98b3_10 (List.replicate 9 .yes) = .clear := by decide
example : check_27101f8a98b3_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_27101f8a98b3_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第十四条　特种设备使用单位应当遵守下列规定：
（一）使用取得许可生产并经检验合格的特种设备；
（二）在允许的工作参数范围内使用特种设备；
（三）建立岗位责任、隐患排查治理、应急救援等安全管理制度，制定操作规程；
（四）对使用的特种设备进行经常性维护保养、定期自行检查，对使用的特种设备的安全附件、安全保护装置进行定期校验、检修，并作出记录；
（五）按照安全技术规范要求，在检验合格有效期届满前一个月向特种设备检验机构提出定期检验申请，并将定期检验标志置于该特种设备的显著位置；
（六）特种设备出现故障或者发生异常情况时，及时对其进行全面检查，消除事故隐患；
（七）加强特种设备使用安全宣传、引导和巡查，制止违规操作、使用行为；
（八）不得使用国家明令淘汰或者已经报废的特种设备；
（九）不得委托未取得特种设备生产许可证的单位进行安装、改造和修理；
（十）法律、法规的其他规定。
分项义务 · 「特种设备使用单位应当遵守下列规定：」
-/
def check_27101f8a98b3_14 := review .obligation 10
theorem rule_27101f8a98b3_14 (xs : List Item) :
    check_27101f8a98b3_14 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_27101f8a98b3_14 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_27101f8a98b3_14 (List.replicate 10 .yes) = .clear := by decide
example : check_27101f8a98b3_14 (List.replicate 10 .unknown) = .pending := by decide
example : check_27101f8a98b3_14 (List.replicate 9 .no) = .wrongCount := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第三十条　气瓶充装单位使用气瓶应当遵守下列规定：
（一）气瓶专用，充装的介质与标识、标记相一致；
（二）不得擅自更改气瓶的标识、标记；
（三）不得将气瓶内的气体向其他气瓶直接倒装；
（四）不得违反国家安全技术规范要求处理气瓶内的残余气体、液体；
（五）法律、法规的其他规定。
分项义务 · 「气瓶充装单位使用气瓶应当遵守下列规定：」
-/
def check_27101f8a98b3_30 := review .obligation 5
theorem rule_27101f8a98b3_30 (xs : List Item) :
    check_27101f8a98b3_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_27101f8a98b3_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_27101f8a98b3_30 (List.replicate 5 .yes) = .clear := by decide
example : check_27101f8a98b3_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_27101f8a98b3_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第二条　本条例适用于本市行政区域内的生态环境保护及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的生态环境保护及其监督管理活动。」
-/
def domain_35b3ceb95a12_2 : Domain := ⟨"重庆市", "", "的生态环境保护及其监督管理活动", false⟩
def check_35b3ceb95a12_2 := route domain_35b3ceb95a12_2
theorem rule_35b3ceb95a12_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_35b3ceb95a12_2 p c fact other = .included ↔ territory domain_35b3ceb95a12_2 p c ∧
    fact domain_35b3ceb95a12_2.subject = .yes ∧ (domain_35b3ceb95a12_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_35b3ceb95a12_2 p c fact other
example : check_35b3ceb95a12_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_35b3ceb95a12_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_35b3ceb95a12_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第二十条　有下列情形之一的，不得核发建设项目生态环境影响报告书或者报告表批准书：
（一）建设项目类型及其选址、布局、规模等不符合生态环境法律法规和相关法定规划；
（二）所在区域、流域生态环境质量未达到国家或者地方生态环境质量标准，且建设项目拟采取的措施不能满足区域生态环境质量改善目标管理要求；
（三）建设项目采取的污染防治措施无法确保污染物排放达到国家和地方排放标准，或者未采取必要措施预防和控制生态破坏；
（四）改建、扩建和技术改造项目，未针对项目原有环境污染和生态破坏提出有效防治措施；
（五）建设项目的生态环境影响报告书、生态环境影响报告表存在基础资料数据明显不实，内容存在重大缺陷、遗漏或者虚假，生态环境影响评价结论不明确、不合理等严重质量问题。
对超过重点污染物排放总量控制指标或者未完成生态环境质量目标的地区，市生态环境主管部门应当暂停审批其新增重点污染物排放总量的建设项目生态环境影响报告书或者报告表。
实施暂停审批的，市生态环境主管部门应当书面告知相关主管部门并予以公示，相关主管部门应当同步暂停审批、核准或者备案。
列举情形之一 · 「有下列情形之一的，不得核发建设项目生态环境影响报告书或者报告表批准书：」
-/
def check_35b3ceb95a12_20 := review .alternative 5
theorem rule_35b3ceb95a12_20 (xs : List Item) :
    check_35b3ceb95a12_20 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_35b3ceb95a12_20 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_35b3ceb95a12_20 (List.replicate 5 .no) = .clear := by decide
example : check_35b3ceb95a12_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_35b3ceb95a12_20 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文
第二条　本市行政区域内的生态文明宣传教育及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的生态文明宣传教育及其相关活动，适用本条例。」
-/
def domain_37dd5b3ab33a_2 : Domain := ⟨"重庆市", "", "的生态文明宣传教育及其相关活动", false⟩
def check_37dd5b3ab33a_2 := route domain_37dd5b3ab33a_2
theorem rule_37dd5b3ab33a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_37dd5b3ab33a_2 p c fact other = .included ↔ territory domain_37dd5b3ab33a_2 p c ∧
    fact domain_37dd5b3ab33a_2.subject = .yes ∧ (domain_37dd5b3ab33a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_37dd5b3ab33a_2 p c fact other
example : check_37dd5b3ab33a_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_37dd5b3ab33a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_37dd5b3ab33a_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第二条　本市行政区域内生活垃圾的设施规划建设、源头减量、分类投放、清扫、收集、运输、处理、资源化利用及其监督管理等活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
本市生活垃圾按照国家标准分为可回收物、有害垃圾、厨余垃圾和其他垃圾四类。
工业固体废物、建筑垃圾、农业固体废物、危险废物等固体废物管理按照国家和本市有关规定执行。
地域和事项 · 「本市行政区域内生活垃圾的设施规划建设、源头减量、分类投放、清扫、收集、运输、处理、资源化利用及其监督管理等活动，适用本条例。」
-/
def domain_087a2ec4ec71_2 : Domain := ⟨"重庆市", "", "生活垃圾的设施规划建设、源头减量、分类投放、清扫、收集、运输、处理、资源化利用及其监督管理等活动", false⟩
def check_087a2ec4ec71_2 := route domain_087a2ec4ec71_2
theorem rule_087a2ec4ec71_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_087a2ec4ec71_2 p c fact other = .included ↔ territory domain_087a2ec4ec71_2 p c ∧
    fact domain_087a2ec4ec71_2.subject = .yes ∧ (domain_087a2ec4ec71_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_087a2ec4ec71_2 p c fact other
example : check_087a2ec4ec71_2 "重庆市" "" (fun _ => .yes) .no = .included := by decide
example : check_087a2ec4ec71_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_087a2ec4ec71_2 "重庆市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第三十六条　生活垃圾清扫、收集、运输单位应当遵守下列规定：
（一）在规定的时间内及时清扫，分类收集、运输生活垃圾；
（二）收集、运输工具应当密闭、整洁，并在显著位置标明所运输生活垃圾的类别；
（三）将生活垃圾运输到指定转运站或者处理场所；
（四）根据生活垃圾分类类别、收运量、作业时间等合理配置符合标准的收集工具、运输车辆，确定运输频次；
（五）建立管理台账，如实记录生活垃圾的来源、种类、数量、去向等内容；
（六）制定应急预案，并报市城市管理主管部门备案；
（七）执行其他操作规程和行业规范。
分项义务 · 「生活垃圾清扫、收集、运输单位应当遵守下列规定：」
-/
def check_087a2ec4ec71_36 := review .obligation 7
theorem rule_087a2ec4ec71_36 (xs : List Item) :
    check_087a2ec4ec71_36 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_087a2ec4ec71_36 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_087a2ec4ec71_36 (List.replicate 7 .yes) = .clear := by decide
example : check_087a2ec4ec71_36 (List.replicate 7 .unknown) = .pending := by decide
example : check_087a2ec4ec71_36 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第三十八条　生活垃圾处理单位应当遵守下列规定：
（一）按照规定分类接收并分类处理生活垃圾；
（二）按照规定配备相应的环保设施设备，规范处理生活垃圾处理过程中产生的污染物；
（三）按照规定安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开，并与生态环境部门联网；
（四）建立管理台账，如实记录每日进场的生活垃圾运输单位以及生活垃圾来源、种类、数量等内容；
（五）不得擅自处理市外生活垃圾和生活垃圾以外的其他固体废物；
（六）制定应急预案，并报市城市管理主管部门备案；
（七）执行其他操作规程和行业规范。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_087a2ec4ec71_38 := review .obligation 7
theorem rule_087a2ec4ec71_38 (xs : List Item) :
    check_087a2ec4ec71_38 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_087a2ec4ec71_38 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_087a2ec4ec71_38 (List.replicate 7 .yes) = .clear := by decide
example : check_087a2ec4ec71_38 (List.replicate 7 .unknown) = .pending := by decide
example : check_087a2ec4ec71_38 (List.replicate 6 .no) = .wrongCount := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第四条　重庆市通信管理局是本市电信主管部门（以下简称市电信主管部门），依法履行下列职责：
（一）贯彻执行国家关于电信行业管理的法律、法规，编制本市电信行业发展规划，对本市行政区域内的电信市场实施监督管理；
（二）负责受理、核发本市电信业务经营许可证，负责电信设备进网管理；
（三）对电信从业人员的资格、电信网络建设以及电信市场实施监督管理；
（四）保证公用电信网的互联互通和公平接入，协调公用电信网与专用电信网的关系，协调电信企业之间的业务关系；
（五）组织协调通信与信息安全、党政专用通信和应急通信工作；
（六）受理电信用户的申诉，依法维护电信用户的合法权益；
（七）承办国务院信息产业主管部门和市人民政府交办的其他工作。
分项义务 · 「重庆市通信管理局是本市电信主管部门（以下简称市电信主管部门），依法履行下列职责：」
-/
def check_e02e0e62e5fa_4 := review .obligation 7
theorem rule_e02e0e62e5fa_4 (xs : List Item) :
    check_e02e0e62e5fa_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e02e0e62e5fa_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e02e0e62e5fa_4 (List.replicate 7 .yes) = .clear := by decide
example : check_e02e0e62e5fa_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_e02e0e62e5fa_4 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
