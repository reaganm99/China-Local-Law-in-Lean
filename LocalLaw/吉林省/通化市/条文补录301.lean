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

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文
第二十三条　市、县两级市场监督管理部门应当加强对通化人参类地理标志证明商标的保护，依法查处侵犯商标专用权和生产销售假冒伪劣产品的行为，维护市场秩序。
任何单位和个人不得从事下列行为：
（一）擅自使用通化人参类地理标志证明商标标识；
（二）伪造、销售伪造的通化人参类地理标志证明商标标识；
（三）销售加贴伪造通化人参类地理标志证明商标产品；
（四）其他侵害通化人参知识产权的行为。
分项禁止 · 「任何单位和个人不得从事下列行为：」
-/
def check_85df2b7f3237_23 := review .prohibition 4
theorem rule_85df2b7f3237_23 (xs : List Item) :
    check_85df2b7f3237_23 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_85df2b7f3237_23 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_85df2b7f3237_23 (List.replicate 4 .no) = .clear := by decide
example : check_85df2b7f3237_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_85df2b7f3237_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第五条　市、县两级人民政府物业主管部门负责本区域内物业管理活动的监督管理工作，依法履行下列职责：
（一）制定、宣传物业管理相关政策和措施，制定行业发展规划；
（二）指导街道办事处、乡镇人民政府对物业管理活动进行监督管理；
（三）指导街道办事处、乡镇人民政府调解物业管理纠纷；
（四）建立健全物业服务规范与质量考核体系；
（五）建立健全物业服务信用管理体系；
（六）建立健全物业管理电子信息平台；
（七）组织开展物业管理相关培训；
（八）法律法规规定的物业管理方面的其他监督管理职责。
县（市）人民政府物业主管部门对本区域内物业招投标活动以及建筑物、构筑物及其附属设施的维修资金（以下统称专项维修资金）交存、使用情况进行监督管理。
东昌区、二道江区物业招投标活动以及专项维修资金交存、使用情况由市人民政府物业主管部门进行监督管理。
市、县两级人民政府物业主管部门可以依法委托其所属的物业服务（管理）中心实施物业管理活动的行政处罚。
分项义务 · 「市、县两级人民政府物业主管部门负责本区域内物业管理活动的监督管理工作，依法履行下列职责：」
-/
def check_60b93c32470a_5 := review .obligation 8
theorem rule_60b93c32470a_5 (xs : List Item) :
    check_60b93c32470a_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_60b93c32470a_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_60b93c32470a_5 (List.replicate 8 .yes) = .clear := by decide
example : check_60b93c32470a_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_60b93c32470a_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第二十八条　业主委员会是业主大会的执行机构，由业主大会会议选举产生。业主委员会应当依法履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况；
（二）代表业主与物业服务人签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（四）监督管理规约的实施；
（五）督促业主按时支付物业费以及其他相关费用；
（六）起草共有部分、共有资金使用与管理办法，并提请业主大会决定；
（七）组织和监督专项维修资金的筹集和使用；
（八）调解业主之间、业主与物业服务人之间因物业使用、维护和管理产生的纠纷；
（九）配合街道办事处、乡镇人民政府、居（村）民委员会等做好物业管理区域内的社区建设、社会治安和公益宣传等工作；
（十）制定印章管理和档案管理制度，并建立相关档案供业主查询；
（十一）存档业主大会、业主委员会会议记录和会议决定；
（十二）法律法规以及业主大会赋予的其他职责。
分项义务 · 「业主委员会应当依法履行下列职责：」
-/
def check_60b93c32470a_28 := review .obligation 12
theorem rule_60b93c32470a_28 (xs : List Item) :
    check_60b93c32470a_28 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_60b93c32470a_28 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_60b93c32470a_28 (List.replicate 12 .yes) = .clear := by decide
example : check_60b93c32470a_28 (List.replicate 12 .unknown) = .pending := by decide
example : check_60b93c32470a_28 (List.replicate 11 .no) = .wrongCount := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第三十三条　业主委员会成员、候补成员有下列情形之一的，业主委员会应当提请业主大会罢免其成员资格：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定的；
（二）业主委员会成员一年内缺席业主委员会会议总次数达到一半的；
（三）利用职务之便接受减免物业费、停车费等相关物业服务费用的；
（四）非法收受建设单位、物业服务人或者其他利害关系人提供的利益、报酬或者向其索取利益、报酬的；
（五）利用成员资格谋取私利损害业主共同利益的；
（六）泄露业主信息的；
（七）虚构、篡改、隐匿、销毁物业管理活动中形成的文件资料的；
（八）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作的；
（九）擅自使用业主大会、业主委员会印章的；
（十）违反业主大会议事规则或者未经业主大会授权，与物业服务人签订、修改物业服务合同的；
（十一）将业主共有财产借给他人、设定担保等挪用、侵占业主共有财产的；
（十二）不宜担任业主委员会成员、候补成员的其他情形。
业主委员会未提请业主大会罢免其成员资格的，物业所在地的街道办事处、乡镇人民政府调查核实后，应当责令该成员暂停履行职责，由业主大会决定终止其成员资格。
列举情形之一 · 「业主委员会成员、候补成员有下列情形之一的，业主委员会应当提请业主大会罢免其成员资格：」
-/
def check_60b93c32470a_33 := review .alternative 12
theorem rule_60b93c32470a_33 (xs : List Item) :
    check_60b93c32470a_33 xs = .matched ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 12 xs
example : check_60b93c32470a_33 (.yes :: List.replicate 11 .unknown) = .matched := by decide
example : check_60b93c32470a_33 (List.replicate 12 .no) = .clear := by decide
example : check_60b93c32470a_33 (List.replicate 12 .unknown) = .pending := by decide
example : check_60b93c32470a_33 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第三十五条　有下列情形之一的，物业所在地的街道办事处、乡镇人民政府负责组建物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件，但因各种原因未能成立的；
（三）召开业主大会会议，未能选举产生业主委员会的；
（四）需要重新选举业主委员会，但因各种原因未能选举产生的。
物业管理委员会作为临时机构，依照本条例承担业主委员会的相关职责，组织业主共同决定物业管理事项，推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
列举情形之一 · 「有下列情形之一的，物业所在地的街道办事处、乡镇人民政府负责组建物业管理委员会：」
-/
def check_60b93c32470a_35 := review .alternative 4
theorem rule_60b93c32470a_35 (xs : List Item) :
    check_60b93c32470a_35 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_60b93c32470a_35 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_60b93c32470a_35 (List.replicate 4 .no) = .clear := by decide
example : check_60b93c32470a_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_60b93c32470a_35 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文
第二十条　携带犬只出户，应当遵守下列规定：
（一）为犬只佩戴智能犬只识别牌；
（二）用长度一米五以下的犬绳牵领小型犬只，一米以下的犬绳牵领大型犬只；
（三）主动避让他人；
（四）不得由无民事行为能力人或者限制民事行为能力人单独携带犬只；
（五）进入楼道、电梯等狭小空间应当给犬只佩戴嘴套，或者将犬只装入犬袋、犬笼，或者近身约束犬只；
（六）即时清理犬只粪便、呕吐物和梳剪的毛发。
因免疫、诊疗需要，携带列入禁养犬名录的犬只进入本条例第十六条规定的禁养区域，应当给犬只佩戴嘴套，或者将犬只装入犬袋、犬笼。
分项义务 · 「携带犬只出户，应当遵守下列规定：」
-/
def check_d1a1f976935f_20 := review .obligation 6
theorem rule_d1a1f976935f_20 (xs : List Item) :
    check_d1a1f976935f_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d1a1f976935f_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d1a1f976935f_20 (List.replicate 6 .yes) = .clear := by decide
example : check_d1a1f976935f_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_d1a1f976935f_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第十九条　在二级保护区内，除应当遵守本条例第十七条规定外，还必须禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）建造坟墓；
（四）使用农药；
（五）建设畜禽养殖场、养殖小区；
（六）从事网箱养殖、商业捕鱼；
（七）放牧、垂钓、游泳、餐饮、旅游、水上娱乐以及其它可能污染水源的活动；
（八）新增种植和造成水源污染、水土流失的种植；
（九）水源淹没线以下种植；
（十）法律法规禁止的其他行为。
原有的排放污染物的建设项目，市、县、区人民政府应当责令拆除或者关闭。
分项禁止 · 「在二级保护区内，除应当遵守本条例第十七条规定外，还必须禁止下列行为：」
-/
def check_b376b9c9558a_19 := review .prohibition 10
theorem rule_b376b9c9558a_19 (xs : List Item) :
    check_b376b9c9558a_19 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_b376b9c9558a_19 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_b376b9c9558a_19 (List.replicate 10 .no) = .clear := by decide
example : check_b376b9c9558a_19 (List.replicate 10 .unknown) = .pending := by decide
example : check_b376b9c9558a_19 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第二十条　在一级保护区内，除应当遵守本条例第十七条、第十九条规定外，还必须禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）向水源排放污水；
（三）设置与供水无关的码头，停靠与保护水源无关的船舶；
（四）堆置、存放粪便和其他废弃物；
（五）种植农作物、家庭养殖畜禽；
（六）迁入居民；
（七）其他可能污染饮用水水体的活动。
原有的与供水设施和保护水源无关的建设项目，市、县、区人民政府应当责令拆除或者关闭。
分项禁止 · 「在一级保护区内，除应当遵守本条例第十七条、第十九条规定外，还必须禁止下列行为：」
-/
def check_b376b9c9558a_20 := review .prohibition 7
theorem rule_b376b9c9558a_20 (xs : List Item) :
    check_b376b9c9558a_20 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_b376b9c9558a_20 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_b376b9c9558a_20 (List.replicate 7 .no) = .clear := by decide
example : check_b376b9c9558a_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_b376b9c9558a_20 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第十九条　热经营企业应当履行下列义务：
（一）向社会公布承诺的服务标准和质量，设置并公开报修、投诉电话，及时处理用户反映的问题；
（二）按照安全生产法律法规和行业安全生产标准规范组织安全生产，制定事故抢修和应急处理预案；
（三）建立供热设施巡检制度，对管理范围内的供热设施进行检查，并做好记录，发现供热设施存在隐患的，应当及时消除；
（四）在供热期开始前应当做好准备工作，并在供热设施注水前通知用户；
（五）建立并妥善保管用户档案；
（六）对不明确的供热管线应当进行探测；
（七）按照有关规定设立固定测温点，定期检测用户室内温度，并将测温数据报市城市供热主管部门；
（八）供热设施检修应当避开供热期；
（九）根据用户需求，向用户提供室内供热设施检查服务，发现用户室内供热设施存在隐患的，应当告知用户及时消除；
（十）接受城市供热主管部门对其提供的供热产品、服务质量和安全生产情况的监督检查；
（十一）法律法规规定的其他义务。
分项义务 · 「热经营企业应当履行下列义务：」
-/
def check_46eb281add11_19 := review .obligation 11
theorem rule_46eb281add11_19 (xs : List Item) :
    check_46eb281add11_19 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_46eb281add11_19 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_46eb281add11_19 (List.replicate 11 .yes) = .clear := by decide
example : check_46eb281add11_19 (List.replicate 11 .unknown) = .pending := by decide
example : check_46eb281add11_19 (List.replicate 10 .no) = .wrongCount := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第二条　本条例适用于本市行政区域内的城市建成区以及由县（市、区）人民政府划定的实行城市化管理的区域。
地域和事项 · 「本条例适用于本市行政区域内的城市建成区以及由县（市、区）人民政府划定的实行城市化管理的区域。」
-/
def domain_9af5cc345bba_2 : Domain := ⟨"吉林省", "通化市", "的城市建成区以及由县（市、区）人民政府划定的实行城市化管理的区域", false⟩
def check_9af5cc345bba_2 := route domain_9af5cc345bba_2
theorem rule_9af5cc345bba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9af5cc345bba_2 p c fact other = .included ↔ territory domain_9af5cc345bba_2 p c ∧
    fact domain_9af5cc345bba_2.subject = .yes ∧ (domain_9af5cc345bba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9af5cc345bba_2 p c fact other
example : check_9af5cc345bba_2 "吉林省" "通化市" (fun _ => .yes) .no = .included := by decide
example : check_9af5cc345bba_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9af5cc345bba_2 "吉林省" "通化市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文
第二条　本条例适用于本市行政区域内的城市社区建设、社区治理、社区服务等活动。
地域和事项 · 「本条例适用于本市行政区域内的城市社区建设、社区治理、社区服务等活动。」
-/
def domain_4c18786bd49a_2 : Domain := ⟨"吉林省", "通化市", "的城市社区建设、社区治理、社区服务等活动", false⟩
def check_4c18786bd49a_2 := route domain_4c18786bd49a_2
theorem rule_4c18786bd49a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c18786bd49a_2 p c fact other = .included ↔ territory domain_4c18786bd49a_2 p c ∧
    fact domain_4c18786bd49a_2.subject = .yes ∧ (domain_4c18786bd49a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c18786bd49a_2 p c fact other
example : check_4c18786bd49a_2 "吉林省" "通化市" (fun _ => .yes) .no = .included := by decide
example : check_4c18786bd49a_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c18786bd49a_2 "吉林省" "通化市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文
第二条　本市行政区域内促进红色旅游发展的规划引领、产业促进、保障支持等活动，适用本条例。
地域和事项 · 「本市行政区域内促进红色旅游发展的规划引领、产业促进、保障支持等活动，适用本条例。」
-/
def domain_910aefe264df_2 : Domain := ⟨"吉林省", "通化市", "促进红色旅游发展的规划引领、产业促进、保障支持等活动", false⟩
def check_910aefe264df_2 := route domain_910aefe264df_2
theorem rule_910aefe264df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_910aefe264df_2 p c fact other = .included ↔ territory domain_910aefe264df_2 p c ∧
    fact domain_910aefe264df_2.subject = .yes ∧ (domain_910aefe264df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_910aefe264df_2 p c fact other
example : check_910aefe264df_2 "吉林省" "通化市" (fun _ => .yes) .no = .included := by decide
example : check_910aefe264df_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_910aefe264df_2 "吉林省" "通化市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文
第二条　本市行政区域内网络虚假信息治理活动，适用本办法。
地域和事项 · 「本市行政区域内网络虚假信息治理活动，适用本办法。」
-/
def domain_c0d975ff62b2_2 : Domain := ⟨"吉林省", "通化市", "网络虚假信息治理活动", false⟩
def check_c0d975ff62b2_2 := route domain_c0d975ff62b2_2
theorem rule_c0d975ff62b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c0d975ff62b2_2 p c fact other = .included ↔ territory domain_c0d975ff62b2_2 p c ∧
    fact domain_c0d975ff62b2_2.subject = .yes ∧ (domain_c0d975ff62b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c0d975ff62b2_2 p c fact other
example : check_c0d975ff62b2_2 "吉林省" "通化市" (fun _ => .yes) .no = .included := by decide
example : check_c0d975ff62b2_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c0d975ff62b2_2 "吉林省" "通化市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
