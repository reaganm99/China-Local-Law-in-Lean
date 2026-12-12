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

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文
第二条　本规定适用于本市行政区域内的专利保护与促进工作。
地域和事项 · 「本规定适用于本市行政区域内的专利保护与促进工作。」
-/
def domain_d30c9db2523d_2 : Domain := ⟨"福建省", "福州市", "的专利保护与促进工作", false⟩
def check_d30c9db2523d_2 := route domain_d30c9db2523d_2
theorem rule_d30c9db2523d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d30c9db2523d_2 p c fact other = .included ↔ territory domain_d30c9db2523d_2 p c ∧
    fact domain_d30c9db2523d_2.subject = .yes ∧ (domain_d30c9db2523d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d30c9db2523d_2 p c fact other
example : check_d30c9db2523d_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_d30c9db2523d_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d30c9db2523d_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文
第十五条　主席团主持市人民代表大会会议，履行下列职责：
（一）领导代表大会各代表团及委员会的工作；
（二）向会议提出议案和决议、决定草案；
（三）组织审议列入会议议程的议案和报告；
（四）听取和审议关于议案和报告审议、审查情况的报告，决定是否将议案和决议、决定草案提请会议表决；
（五）依法提出常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，专门委员会成员的人选；
（六）主持会议选举和表决，提出选举和表决人选办法草案；
（七）组织宪法宣誓仪式；
（八）决定议案、罢免案、质询案的审议程序和处理意见；
（九）发布公告；
（十）其他应当由主席团处理的事项。
分项义务 · 「主席团主持市人民代表大会会议，履行下列职责：」
-/
def check_89354d4785b3_15 := review .obligation 10
theorem rule_89354d4785b3_15 (xs : List Item) :
    check_89354d4785b3_15 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_89354d4785b3_15 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_89354d4785b3_15 (List.replicate 10 .yes) = .clear := by decide
example : check_89354d4785b3_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_89354d4785b3_15 (List.replicate 9 .no) = .wrongCount := by decide

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文
第十八条　主席团常务主席召集并主持主席团会议，履行下列职责：
（一）对属于主席团职权范围内的事项向主席团提出建议；
（二）根据需要对会议日程安排作必要的调整；
（三）召开代表团团长会议，就议案和报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告；
（四）就重大的专门性问题，召集代表团推选的有关代表进行讨论，并将讨论的情况和意见向主席团报告；
（五）决定会议的其他事项。
分项义务 · 「主席团常务主席召集并主持主席团会议，履行下列职责：」
-/
def check_89354d4785b3_18 := review .obligation 5
theorem rule_89354d4785b3_18 (xs : List Item) :
    check_89354d4785b3_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_89354d4785b3_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_89354d4785b3_18 (List.replicate 5 .yes) = .clear := by decide
example : check_89354d4785b3_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_89354d4785b3_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福州市人民防空警报设施管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356
原文
第三条　本办法适用于本市行政区域内人民防空警报设施（以下简称警报设施）的规划、建设、使用、管理和保护。
地域和事项 · 「本办法适用于本市行政区域内人民防空警报设施（以下简称警报设施）的规划、建设、使用、管理和保护。」
-/
def domain_1e290012bfb2_3 : Domain := ⟨"福建省", "福州市", "人民防空警报设施（以下简称警报设施）的规划、建设、使用、管理和保护", false⟩
def check_1e290012bfb2_3 := route domain_1e290012bfb2_3
theorem rule_1e290012bfb2_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e290012bfb2_3 p c fact other = .included ↔ territory domain_1e290012bfb2_3 p c ∧
    fact domain_1e290012bfb2_3.subject = .yes ∧ (domain_1e290012bfb2_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e290012bfb2_3 p c fact other
example : check_1e290012bfb2_3 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_1e290012bfb2_3 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e290012bfb2_3 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文
第七条　本市实行河长制和湖长制，各级河（湖）长负责组织协调和监督指导全域治水工作，建立责任明确、协调有序、监管严格、保护有力的河（湖）长全域治水工作机制和责任体系，推进全域治水工作。
市、县（市、区）、乡（镇、街道）设立河长制办公室，具体负责河（湖）长制组织实施的日常工作，履行下列职责：
（一）组织实施全域治水专项规划、年度计划；
（二）研究制定并组织实施全域治水相关政策以及具体管理规定；
（三）负责全域治水工作的综合协调和监督考核；
（四）协调处理跨行政区域全域治水工作；
（五）开展全域治水业务培训和技术指导；
（六）法律法规规定的其他职责。
每年3月14日为本市河长日，本市各级河（湖）长应当组织开展护河巡河、宣传教育等活动。对水质异常的水体，各级河（湖）长应当增加巡查频次。
分项义务 · 「市、县（市、区）、乡（镇、街道）设立河长制办公室，具体负责河（湖）长制组织实施的日常工作，履行下列职责：」
-/
def check_7b43cc60864e_7 := review .obligation 6
theorem rule_7b43cc60864e_7 (xs : List Item) :
    check_7b43cc60864e_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7b43cc60864e_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7b43cc60864e_7 (List.replicate 6 .yes) = .clear := by decide
example : check_7b43cc60864e_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_7b43cc60864e_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文
第二条　在本市行政区域内，举办全日制民办普通中学、职业中专学校、职业高级中学、小学、幼儿园等学校(简称民办学校)的活动，适用本规定。
地域和事项 · 「在本市行政区域内，举办全日制民办普通中学、职业中专学校、职业高级中学、小学、幼儿园等学校(简称民办学校)的活动，适用本规定。」
-/
def domain_03b79c1e8901_2 : Domain := ⟨"福建省", "福州市", "，举办全日制民办普通中学、职业中专学校、职业高级中学、小学、幼儿园等学校(简称民办学校)的活动", false⟩
def check_03b79c1e8901_2 := route domain_03b79c1e8901_2
theorem rule_03b79c1e8901_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_03b79c1e8901_2 p c fact other = .included ↔ territory domain_03b79c1e8901_2 p c ∧
    fact domain_03b79c1e8901_2.subject = .yes ∧ (domain_03b79c1e8901_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_03b79c1e8901_2 p c fact other
example : check_03b79c1e8901_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_03b79c1e8901_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_03b79c1e8901_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文
第二条　本条例适用于本市行政区域内公共场所控制吸烟工作。
地域和事项 · 「本条例适用于本市行政区域内公共场所控制吸烟工作。」
-/
def domain_c628b85c2c8b_2 : Domain := ⟨"福建省", "福州市", "公共场所控制吸烟工作", false⟩
def check_c628b85c2c8b_2 := route domain_c628b85c2c8b_2
theorem rule_c628b85c2c8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c628b85c2c8b_2 p c fact other = .included ↔ territory domain_c628b85c2c8b_2 p c ∧
    fact domain_c628b85c2c8b_2.subject = .yes ∧ (domain_c628b85c2c8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c628b85c2c8b_2 p c fact other
example : check_c628b85c2c8b_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_c628b85c2c8b_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c628b85c2c8b_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文
第五条　市、县（市、区）人民政府确定的控制吸烟主管部门履行下列职责：
（一）研究拟定控制吸烟工作的措施和办法；
（二）组织、协调和指导本行政区域内的控制吸烟工作；
（三）研究、解决控制吸烟工作中的重大问题；
（四）组织相关主管部门开展控制吸烟工作联合执法；
（五）研究、处理有关控制吸烟工作其他事项。
分项义务 · 「市、县（市、区）人民政府确定的控制吸烟主管部门履行下列职责：」
-/
def check_c628b85c2c8b_5 := review .obligation 5
theorem rule_c628b85c2c8b_5 (xs : List Item) :
    check_c628b85c2c8b_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c628b85c2c8b_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c628b85c2c8b_5 (List.replicate 5 .yes) = .clear := by decide
example : check_c628b85c2c8b_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_c628b85c2c8b_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文
第十条　公共场所设置的固定吸烟点，应当符合下列规定：
（一）符合消防安全要求；
（二）设置明显标识，放置盛放烟灰、烟蒂等的器具；
（三）具有良好的通风、排气效果；
（四）远（隔）离人员密集区域和行人必经的主要通道。
分项义务 · 「公共场所设置的固定吸烟点，应当符合下列规定：」
-/
def check_c628b85c2c8b_10 := review .obligation 4
theorem rule_c628b85c2c8b_10 (xs : List Item) :
    check_c628b85c2c8b_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c628b85c2c8b_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c628b85c2c8b_10 (List.replicate 4 .yes) = .clear := by decide
example : check_c628b85c2c8b_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_c628b85c2c8b_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文
第十五条　控制吸烟场所的管理者和经营者应当履行下列职责：
（一）建立健全控制吸烟的管理制度，配备控制吸烟劝导员，做好控制吸烟劝导、宣传教育工作；
（二）在场所的出入口处及其他明显位置设置禁止吸烟标识，公布举报、投诉方式；
（三）在禁止吸烟区域不得放置与吸烟有关的器具，不得张贴、悬挂、放置附有烟草广告的标识和物品；
（四）对在禁止吸烟区域吸烟的，予以劝导、制止；对不服从劝导、制止的，劝其离开；对不服从劝阻且不离开该场所的，向相关主管部门报告。
分项义务 · 「控制吸烟场所的管理者和经营者应当履行下列职责：」
-/
def check_c628b85c2c8b_15 := review .obligation 4
theorem rule_c628b85c2c8b_15 (xs : List Item) :
    check_c628b85c2c8b_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c628b85c2c8b_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c628b85c2c8b_15 (List.replicate 4 .yes) = .clear := by decide
example : check_c628b85c2c8b_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_c628b85c2c8b_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文
第二条　本办法适用于本市行政区域内古树名木的保护管理。
地域和事项 · 「本办法适用于本市行政区域内古树名木的保护管理。」
-/
def domain_b3096f3b2d62_2 : Domain := ⟨"福建省", "福州市", "古树名木的保护管理", false⟩
def check_b3096f3b2d62_2 := route domain_b3096f3b2d62_2
theorem rule_b3096f3b2d62_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b3096f3b2d62_2 p c fact other = .included ↔ territory domain_b3096f3b2d62_2 p c ∧
    fact domain_b3096f3b2d62_2.subject = .yes ∧ (domain_b3096f3b2d62_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b3096f3b2d62_2 p c fact other
example : check_b3096f3b2d62_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_b3096f3b2d62_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b3096f3b2d62_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文
第十八条　养护责任人应当负责古树名木的日常养护。有下列情形之一的，养护责任人应当及时向古树名木主管部门报告：
（一）古树名木生长异常、可能死亡、遭受自然危害的；
（二）古树名木生长状况对人身、财产安全可能造成危害的；
（三）古树名木遭受人为损害的。
有前款第三项情形的，养护责任人在报告前应当及时劝阻。
列举情形之一 · 「有下列情形之一的，养护责任人应当及时向古树名木主管部门报告：」
-/
def check_b3096f3b2d62_18 := review .alternative 3
theorem rule_b3096f3b2d62_18 (xs : List Item) :
    check_b3096f3b2d62_18 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b3096f3b2d62_18 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b3096f3b2d62_18 (List.replicate 3 .no) = .clear := by decide
example : check_b3096f3b2d62_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_b3096f3b2d62_18 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第十三条　养犬人申请养犬登记的，应当提交下列材料：
（一）申请表和文明养犬承诺书；
（二）犬只身份识别信息；
（三）犬只狂犬病免疫有效证明；
（四）犬只近期全身彩色照片和头部正面彩色照片；
（五）自然人申请养犬的，提供身份证明和犬只饲养地点的不动产权属证明等材料；依法登记的涉犬行业协会、动物保护组织等社会组织申请办理养犬登记的，提供统一社会信用代码证和法定代表人身份证明。
分项义务 · 「养犬人申请养犬登记的，应当提交下列材料：」
-/
def check_a9d12d9a9870_13 := review .obligation 5
theorem rule_a9d12d9a9870_13 (xs : List Item) :
    check_a9d12d9a9870_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a9d12d9a9870_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a9d12d9a9870_13 (List.replicate 5 .yes) = .clear := by decide
example : check_a9d12d9a9870_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_a9d12d9a9870_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第二十四条　养犬人应当遵守下列规定：
（一）携犬出户的，为犬只佩戴犬牌，并使用不超过1.5米长度的束犬绳（链）牵领；
（二）携犬出户的，主动避让他人；
（三）携犬乘坐电梯或者上下楼梯时，采取为犬只佩戴嘴（脖）套、怀抱犬只或者将犬只装入犬笼、犬袋等安全措施；
（四）即时清除犬粪，并投放至其他垃圾收集容器或者犬粪专用收集容器；
（五）携犬乘坐出租汽车的，事先征得驾驶员和同乘人员同意；
（六）犬吠影响他人的，采取有效措施予以制止；
（七）饲养的母犬繁殖幼犬的，在幼犬出生三个月内将超出饲养数量的犬只转让符合养犬登记条件的人饲养、迁出或者送交犬只收容留检所；
（八）放弃饲养犬只的，将犬只转让符合养犬登记条件的人饲养、迁出或者送交犬只收容留检所；
（九）法律、法规规定的其他要求。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_a9d12d9a9870_24 := review .obligation 9
theorem rule_a9d12d9a9870_24 (xs : List Item) :
    check_a9d12d9a9870_24 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a9d12d9a9870_24 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a9d12d9a9870_24 (List.replicate 9 .yes) = .clear := by decide
example : check_a9d12d9a9870_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_a9d12d9a9870_24 (List.replicate 8 .no) = .wrongCount := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第三十二条　从事犬只养殖、销售、诊疗、美容、寄养、训练等经营活动的，应当遵守下列规定：
（一）符合法律、法规规定的动物防疫条件和环保要求，依法办理市场主体登记、检疫等有关手续；
（二）有笼养或者圈养设施，防止犬只伤人、扰民、影响环境卫生；
（三）不得占用道路、桥梁、人行天桥、地下通道等公共场所；
（四）不得设置在居民住宅内；
（五）从事犬只养殖、销售的，应当按照第十九条规定的时限为犬只接种狂犬病疫苗，并建立包括犬只产地、品种、数量、饲养者、检疫证明编号、购买人、购销日期等事项的档案，确保犬只信息可追溯；
（六）法律、法规规定的其他要求。
分项义务 · 「从事犬只养殖、销售、诊疗、美容、寄养、训练等经营活动的，应当遵守下列规定：」
-/
def check_a9d12d9a9870_32 := review .obligation 6
theorem rule_a9d12d9a9870_32 (xs : List Item) :
    check_a9d12d9a9870_32 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a9d12d9a9870_32 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a9d12d9a9870_32 (List.replicate 6 .yes) = .clear := by decide
example : check_a9d12d9a9870_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_a9d12d9a9870_32 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文
第十一条　城市内河综合整治工程建设应当符合下列规定：
（一）满足沿河驳岸退距要求；
（二）配置建设相应的截污管网设施；
（三）保留自然弯曲的河岸线、深潭、浅滩、泛洪漫滩、天然的砂石、水草、江心洲（岛），优先采用自然护岸、植物护岸等生态护岸形式；
（四）保持水体流动，促进城市内河自净能力和生态系统的恢复；
（五）不减少城市内河水域面积；
（六）保护和展示沿河历史文化遗存；
（七）同步建设两岸绿地、慢行交通系统和照明设施，并根据实际需要配建旅游、休闲、健身等设施；
（八）其他符合生态环境保护的要求。
城市内河综合整治工程按照城市市政基础设施基本建设程序组织实施。
分项义务 · 「城市内河综合整治工程建设应当符合下列规定：」
-/
def check_4b6be2c98b9b_11 := review .obligation 8
theorem rule_4b6be2c98b9b_11 (xs : List Item) :
    check_4b6be2c98b9b_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4b6be2c98b9b_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4b6be2c98b9b_11 (List.replicate 8 .yes) = .clear := by decide
example : check_4b6be2c98b9b_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_4b6be2c98b9b_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文
第二条　本办法适用于本市行政区域内的大气污染防治及其监督管理。
地域和事项 · 「本办法适用于本市行政区域内的大气污染防治及其监督管理。」
-/
def domain_d6b2df6b6a33_2 : Domain := ⟨"福建省", "福州市", "的大气污染防治及其监督管理", false⟩
def check_d6b2df6b6a33_2 := route domain_d6b2df6b6a33_2
theorem rule_d6b2df6b6a33_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d6b2df6b6a33_2 p c fact other = .included ↔ territory domain_d6b2df6b6a33_2 p c ∧
    fact domain_d6b2df6b6a33_2.subject = .yes ∧ (domain_d6b2df6b6a33_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d6b2df6b6a33_2 p c fact other
example : check_d6b2df6b6a33_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_d6b2df6b6a33_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d6b2df6b6a33_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文
第二条　本市行政区域内的寿山石雕刻技艺的保护、传承、传播和利用，适用本规定。
地域和事项 · 「本市行政区域内的寿山石雕刻技艺的保护、传承、传播和利用，适用本规定。」
-/
def domain_23bec4089733_2 : Domain := ⟨"福建省", "福州市", "的寿山石雕刻技艺的保护、传承、传播和利用", false⟩
def check_23bec4089733_2 := route domain_23bec4089733_2
theorem rule_23bec4089733_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_23bec4089733_2 p c fact other = .included ↔ territory domain_23bec4089733_2 p c ∧
    fact domain_23bec4089733_2.subject = .yes ∧ (domain_23bec4089733_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_23bec4089733_2 p c fact other
example : check_23bec4089733_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_23bec4089733_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_23bec4089733_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文
第二条　 
本规定适用于本市行政区域内广播电视设施的规划、建设、管理、使用和保护。
地域和事项 · 「本规定适用于本市行政区域内广播电视设施的规划、建设、管理、使用和保护。」
-/
def domain_30e244866e2f_2 : Domain := ⟨"福建省", "福州市", "广播电视设施的规划、建设、管理、使用和保护", false⟩
def check_30e244866e2f_2 := route domain_30e244866e2f_2
theorem rule_30e244866e2f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_30e244866e2f_2 p c fact other = .included ↔ territory domain_30e244866e2f_2 p c ∧
    fact domain_30e244866e2f_2.subject = .yes ∧ (domain_30e244866e2f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_30e244866e2f_2 p c fact other
example : check_30e244866e2f_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_30e244866e2f_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_30e244866e2f_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文
第五条　申请从事建筑垃圾运输的，应当具备下列条件：
（一）具有运输企业法人资格；
（二）取得道路普通货物运输经营许可；
（三）具有符合规定数量、种类和技术规范的自有运输车辆；
（四）运输车辆车况、车型、牌照等符合要求，并安装卫星定位系统、密闭覆盖设施等装备；
（五）具有与车辆保有数量相适应的专用停车场所；
（六）具有健全的安全生产管理制度；
（七）十年内未被记入本市公共信用信息平台失信主体记录。
建筑垃圾运输企业自有运输车辆的数量、种类和技术规范要求，由市市容环境卫生行政主管部门会同相关部门制定，报市人民政府批准后公布实施。
分项义务 · 「申请从事建筑垃圾运输的，应当具备下列条件：」
-/
def check_f4ed72f05a64_5 := review .obligation 7
theorem rule_f4ed72f05a64_5 (xs : List Item) :
    check_f4ed72f05a64_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f4ed72f05a64_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f4ed72f05a64_5 (List.replicate 7 .yes) = .clear := by decide
example : check_f4ed72f05a64_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_f4ed72f05a64_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文
第十五条　建筑垃圾消纳场应当遵守下列规定：
（一）按照规定消纳建筑垃圾，不得消纳工业垃圾、生活垃圾和其他有毒有害垃圾；
（二）符合环保相关规定，配备相应的碾压、降尘、照明等机械和设备，规范建设排水、消防等设施；
（三）保持建筑垃圾消纳场环境整洁；
（四）出入口道路硬化并设置规范的车辆冲洗设施。
分项义务 · 「建筑垃圾消纳场应当遵守下列规定：」
-/
def check_f4ed72f05a64_15 := review .obligation 4
theorem rule_f4ed72f05a64_15 (xs : List Item) :
    check_f4ed72f05a64_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f4ed72f05a64_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f4ed72f05a64_15 (List.replicate 4 .yes) = .clear := by decide
example : check_f4ed72f05a64_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_f4ed72f05a64_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文
第十二条　志愿服务组织履行下列职责：
（一）制定志愿服务各项制度；
（二）招募、登记、培训、考核、奖励志愿者；
（三）组织实施志愿服务活动；
（四）开展志愿服务记录，如实记录志愿者服务时间、内容及质量；
（五）建立志愿者服务档案，并根据志愿者申请，如实出具相关证明；
（六）开展志愿服务的宣传、合作、交流活动；
（七）为志愿者提供必要的帮助，维护其合法权益；
（八）志愿者参加志愿服务活动，因不可抗力或者第三人原因受到损害，给予适当补偿或者依法协助向第三人索赔；
（九）志愿服务组织章程规定的其他职责。
志愿服务组织应当通过适当方式公示其服务范围、具体职责和联系方式。
分项义务 · 「志愿服务组织履行下列职责：」
-/
def check_7493a0f21be0_12 := review .obligation 9
theorem rule_7493a0f21be0_12 (xs : List Item) :
    check_7493a0f21be0_12 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_7493a0f21be0_12 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_7493a0f21be0_12 (List.replicate 9 .yes) = .clear := by decide
example : check_7493a0f21be0_12 (List.replicate 9 .unknown) = .pending := by decide
example : check_7493a0f21be0_12 (List.replicate 8 .no) = .wrongCount := by decide

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文
第十九条　志愿者应当履行下列义务：
（一）提供志愿服务时应当征得志愿服务对象的同意；
（二）履行志愿服务承诺；
（三）维护志愿服务对象的合法权益，保守志愿服务对象的个人隐私等信息；
（四）维护志愿者、志愿服务组织的形象和声誉；
（五）法律法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_7493a0f21be0_19 := review .obligation 5
theorem rule_7493a0f21be0_19 (xs : List Item) :
    check_7493a0f21be0_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7493a0f21be0_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7493a0f21be0_19 (List.replicate 5 .yes) = .clear := by decide
example : check_7493a0f21be0_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_7493a0f21be0_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第二十六条　以电子显示屏等光电形式设置的户外广告除应当遵守本办法第二十四条、第二十五条规定外，还应当遵守下列规定：
（一）依照户外广告设置技术规范，安装亮度、音量调节装置，控制亮度、音量和使用时间，避免对周围环境造成光污染和噪声污染；
（二）在建筑墙体设置的，其设置高度不超过建筑物顶部；
（三）不得与道路来车方向成垂直视角。
分项义务 · 「以电子显示屏等光电形式设置的户外广告除应当遵守本办法第二十四条、第二十五条规定外，还应当遵守下列规定：」
-/
def check_b3f0046e0a4e_26 := review .obligation 3
theorem rule_b3f0046e0a4e_26 (xs : List Item) :
    check_b3f0046e0a4e_26 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b3f0046e0a4e_26 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b3f0046e0a4e_26 (List.replicate 3 .yes) = .clear := by decide
example : check_b3f0046e0a4e_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_b3f0046e0a4e_26 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文
第二条　本条例适用于本市行政区域内文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内文明行为促进工作。」
-/
def domain_f90cb62a7e56_2 : Domain := ⟨"福建省", "福州市", "文明行为促进工作", false⟩
def check_f90cb62a7e56_2 := route domain_f90cb62a7e56_2
theorem rule_f90cb62a7e56_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f90cb62a7e56_2 p c fact other = .included ↔ territory domain_f90cb62a7e56_2 p c ∧
    fact domain_f90cb62a7e56_2.subject = .yes ∧ (domain_f90cb62a7e56_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f90cb62a7e56_2 p c fact other
example : check_f90cb62a7e56_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_f90cb62a7e56_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f90cb62a7e56_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文
第二条　本办法适用于本市行政区域内气象灾害防御重点单位的确定、气象灾害防御责任和监督检查等管理活动。
本办法所称气象灾害防御重点单位（以下简称重点单位），是指受气象灾害影响易造成人员伤亡或者较大财产损失的单位。
地域和事项 · 「本办法适用于本市行政区域内气象灾害防御重点单位的确定、气象灾害防御责任和监督检查等管理活动。」
-/
def domain_f0340ce2a788_2 : Domain := ⟨"福建省", "福州市", "气象灾害防御重点单位的确定、气象灾害防御责任和监督检查等管理活动", false⟩
def check_f0340ce2a788_2 := route domain_f0340ce2a788_2
theorem rule_f0340ce2a788_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0340ce2a788_2 p c fact other = .included ↔ territory domain_f0340ce2a788_2 p c ∧
    fact domain_f0340ce2a788_2.subject = .yes ∧ (domain_f0340ce2a788_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0340ce2a788_2 p c fact other
example : check_f0340ce2a788_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_f0340ce2a788_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0340ce2a788_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文
第二条　本条例适用于本市行政区域内海丝史迹的保护、管理和利用。
本条例所称的海丝史迹是指历史上福州与海外通商贸易、文化交流等相关活动留存下来的具有历史、艺术、科学价值的遗址、遗迹等。
地域和事项 · 「本条例适用于本市行政区域内海丝史迹的保护、管理和利用。」
-/
def domain_04200050cec4_2 : Domain := ⟨"福建省", "福州市", "海丝史迹的保护、管理和利用", false⟩
def check_04200050cec4_2 := route domain_04200050cec4_2
theorem rule_04200050cec4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_04200050cec4_2 p c fact other = .included ↔ territory domain_04200050cec4_2 p c ∧
    fact domain_04200050cec4_2.subject = .yes ∧ (domain_04200050cec4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_04200050cec4_2 p c fact other
example : check_04200050cec4_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_04200050cec4_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_04200050cec4_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文
第七条　市、县（市、区）人民政府确定的海丝史迹保护管理机构，应当履行下列职责：
（一）依法设置标志说明、保护设施；
（二）负责安全防范工作，落实防火、防盗、防水、防虫、防坍塌等安全措施，制定应急预案，及时向市、县（市、区）文物行政主管部门报告险情；
（三）负责国有的海丝史迹的修缮、保养和管理工作；
（四）建立日常管理、巡查制度及保护记录档案，并将保护记录档案定期报市、县（市、区）文物行政主管部门备案；
（五）法律、法规规定的其他职责。
分项义务 · 「市、县（市、区）人民政府确定的海丝史迹保护管理机构，应当履行下列职责：」
-/
def check_04200050cec4_7 := review .obligation 5
theorem rule_04200050cec4_7 (xs : List Item) :
    check_04200050cec4_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_04200050cec4_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_04200050cec4_7 (List.replicate 5 .yes) = .clear := by decide
example : check_04200050cec4_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_04200050cec4_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文
第十一条　船舶通过桥区水域，应当采取下列措施：
（一）进入桥区水域前，保持主机、舵、锚、航行信号、导航设备、拖带设备以及应急设备处于良好技术状态；
（二）加强瞭望，及早与过往船舶取得联系，明确各自动态以及会让意图；
（三）遵守桥区水域的限速规定，保持安全航速航行；
（四）从限定的通航桥孔通过。
分项义务 · 「船舶通过桥区水域，应当采取下列措施：」
-/
def check_229fb5a4feb6_11 := review .obligation 4
theorem rule_229fb5a4feb6_11 (xs : List Item) :
    check_229fb5a4feb6_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_229fb5a4feb6_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_229fb5a4feb6_11 (List.replicate 4 .yes) = .clear := by decide
example : check_229fb5a4feb6_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_229fb5a4feb6_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文
第十二条　船舶在桥区水域内禁止下列行为：
（一）淌航、掉头、横越、追越、并列行驶；
（二）编解队、锚泊、过驳、采砂、捕捞；
（三）船舶罗经校验、试航船舶效用试验；
（四）其他影响海上交通安全的行为。
超过桥梁通航尺度的船舶禁止进入桥区水域。
分项禁止 · 「船舶在桥区水域内禁止下列行为：」
-/
def check_229fb5a4feb6_12 := review .prohibition 4
theorem rule_229fb5a4feb6_12 (xs : List Item) :
    check_229fb5a4feb6_12 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_229fb5a4feb6_12 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_229fb5a4feb6_12 (List.replicate 4 .no) = .clear := by decide
example : check_229fb5a4feb6_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_229fb5a4feb6_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文
第二条　本市行政区域内的消防以及相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内的消防以及相关应急救援工作，适用本条例。」
-/
def domain_31bbeea1599a_2 : Domain := ⟨"福建省", "福州市", "的消防以及相关应急救援工作", false⟩
def check_31bbeea1599a_2 := route domain_31bbeea1599a_2
theorem rule_31bbeea1599a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_31bbeea1599a_2 p c fact other = .included ↔ territory domain_31bbeea1599a_2 p c ∧
    fact domain_31bbeea1599a_2.subject = .yes ∧ (domain_31bbeea1599a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_31bbeea1599a_2 p c fact other
example : check_31bbeea1599a_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_31bbeea1599a_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_31bbeea1599a_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文
第二十九条　市、县（市、区）人民政府应当确定本行政区域内湿地的管护责任单位。
管护责任单位应当履行下列义务：
（一）协助有关部门实施湿地资源调查、监测工作；
（二）配合开展湿地生态修复工作；
（三）组织日常巡查，制止破坏湿地的违法行为，并报告有关部门；
（四）消除湿地有害生物的危害，并报告有关部门；
（五）救护受伤、受困的野生动物；
（六）其他与湿地保护、修复等相关的义务。
分项义务 · 「管护责任单位应当履行下列义务：」
-/
def check_39f63e2f1184_29 := review .obligation 6
theorem rule_39f63e2f1184_29 (xs : List Item) :
    check_39f63e2f1184_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_39f63e2f1184_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_39f63e2f1184_29 (List.replicate 6 .yes) = .clear := by decide
example : check_39f63e2f1184_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_39f63e2f1184_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文
第二条　本市行政区域内烟花爆竹的销售和燃放管理，适用本办法。
地域和事项 · 「本市行政区域内烟花爆竹的销售和燃放管理，适用本办法。」
-/
def domain_4e10b88741b1_2 : Domain := ⟨"福建省", "福州市", "烟花爆竹的销售和燃放管理", false⟩
def check_4e10b88741b1_2 := route domain_4e10b88741b1_2
theorem rule_4e10b88741b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e10b88741b1_2 p c fact other = .included ↔ territory domain_4e10b88741b1_2 p c ∧
    fact domain_4e10b88741b1_2.subject = .yes ∧ (domain_4e10b88741b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e10b88741b1_2 p c fact other
example : check_4e10b88741b1_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_4e10b88741b1_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e10b88741b1_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文
第三十条　 
严禁单位和个人在燃气设施的安全防护范围内擅自修建建筑物、构筑物、堆放物品或动火。确需进行施工的，必须遵守下列规定：
(一)施工前必须与燃气经营企业商定保护措施，并由燃气经营企业派员到现场监护；
(二)施工现场应设置明显标志，严禁擅自动火，不得挤压、碰撞燃气设施；
(三)工程竣工后，应有燃气经营企业参加验收；
(四)施工中造成燃气设施漏气、损坏的，当事人应保护现场，燃气经营企业应及时组织抢修，抢修及气源漏损费用由责任单位承担。
分项义务 · 「确需进行施工的，必须遵守下列规定：」
-/
def check_101afdfa5aa6_30 := review .obligation 4
theorem rule_101afdfa5aa6_30 (xs : List Item) :
    check_101afdfa5aa6_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_101afdfa5aa6_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_101afdfa5aa6_30 (List.replicate 4 .yes) = .clear := by decide
example : check_101afdfa5aa6_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_101afdfa5aa6_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文
第四条　市住房和城乡建设主管部门和县（市、区）人民政府确定的承担物业管理职责的部门（以下统称物业管理主管部门）负责本行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）组织实施关于物业管理的法律、法规以及本规定；
（二）指导、协调乡（镇）人民政府或者街道办事处、行业协会等依法开展与物业管理相关的工作；
（三）负责物业服务企业的行业管理；
（四）法律、法规规定的其他职责。
分项义务 · 「市住房和城乡建设主管部门和县（市、区）人民政府确定的承担物业管理职责的部门（以下统称物业管理主管部门）负责本行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_e2cc5eec283e_4 := review .obligation 4
theorem rule_e2cc5eec283e_4 (xs : List Item) :
    check_e2cc5eec283e_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e2cc5eec283e_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e2cc5eec283e_4 (List.replicate 4 .yes) = .clear := by decide
example : check_e2cc5eec283e_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_e2cc5eec283e_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文
第六条　乡（镇）人民政府或者街道办事处对物业管理活动履行下列职责：
（一）组织、指导业主设立业主大会并选举产生业主委员会；
（二）指导、监督业主大会和业主委员会依法开展活动，协调处理辖区内物业管理的日常事务；
（三）协助有关部门对物业管理活动进行监督；
（四）法律、法规规定的其他职责。
村（居）民委员会应当依法协助、配合乡（镇）人民政府或者街道办事处做好物业管理相关工作。
分项义务 · 「乡（镇）人民政府或者街道办事处对物业管理活动履行下列职责：」
-/
def check_e2cc5eec283e_6 := review .obligation 4
theorem rule_e2cc5eec283e_6 (xs : List Item) :
    check_e2cc5eec283e_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e2cc5eec283e_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e2cc5eec283e_6 (List.replicate 4 .yes) = .clear := by decide
example : check_e2cc5eec283e_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_e2cc5eec283e_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文
第二条　本市行政区域内生活垃圾的分类投放、收集、运输、处置及其相关管理活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内生活垃圾的分类投放、收集、运输、处置及其相关管理活动，适用本条例。」
-/
def domain_f7489d76a3d3_2 : Domain := ⟨"福建省", "福州市", "生活垃圾的分类投放、收集、运输、处置及其相关管理活动", false⟩
def check_f7489d76a3d3_2 := route domain_f7489d76a3d3_2
theorem rule_f7489d76a3d3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7489d76a3d3_2 p c fact other = .included ↔ territory domain_f7489d76a3d3_2 p c ∧
    fact domain_f7489d76a3d3_2.subject = .yes ∧ (domain_f7489d76a3d3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7489d76a3d3_2 p c fact other
example : check_f7489d76a3d3_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_f7489d76a3d3_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7489d76a3d3_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文
第二十一条　从事生活垃圾分类收集、运输的企业，应当遵守下列规定：
（一）按照生活垃圾类别、运输量、作业时间等，配备相应的作业人员和符合要求的专用车辆；
（二）按照规定的时间、频次、路线、地点分类收集、运输生活垃圾；
（三）不得沿途丢弃、遗撒生活垃圾、滴漏污水或者进行敞开式分拣、压缩和转运生活垃圾；
（四）及时清理作业过程中产生的废水、废气、废渣，保持生活垃圾转运设备和周边环境整洁；
（五）对分类运输车辆和生活垃圾转运站设备实行日常养护，并规范作业；
（六）建立管理台账，记录生活垃圾来源、种类、数量、去向等情况，并定期报告所在地的县（市、区）市容环境卫生行政主管部门；
（七）其他有关生活垃圾收集、运输的规定。
分项义务 · 「从事生活垃圾分类收集、运输的企业，应当遵守下列规定：」
-/
def check_f7489d76a3d3_21 := review .obligation 7
theorem rule_f7489d76a3d3_21 (xs : List Item) :
    check_f7489d76a3d3_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f7489d76a3d3_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f7489d76a3d3_21 (List.replicate 7 .yes) = .clear := by decide
example : check_f7489d76a3d3_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_f7489d76a3d3_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文
第二十五条　生活垃圾分类处置企业应当遵守下列规定：
（一）按照规定配备生活垃圾处置设施、设备以及合格的管理、操作人员，并保证设施、设备运行良好；
（二）按照规定的时间和要求接收并分类处置生活垃圾；
（三）建立管理台账，计量和统计每日收集、运输、进出场站和处置的生活垃圾，并将相关统计数据报送市容环境卫生行政主管部门；
（四）根据环境影响评价文件的审批要求和有关规定制定环境监测计划，委托具有相应监测资质的单位进行监测，并将监测结果及时报送生态环境行政主管部门；
（五）安装污染物排放自动监控设备和超标报警装置等，并与生态环境行政主管部门的监控设备联网，及时传输上报主要污染物排放数据；
（六）按照规定配套污染防治设施，污染物排放应当符合国家和本省、市相关规定以及项目环境影响评价文件的审批要求；
（七）建立环境信息公开制度，及时公开生活垃圾处置设施主要污染物的排放情况；
（八）严格按照有关要求，履行安全生产职责，并建立安全生产应急预案；
（九）不得擅自关闭、闲置或者拆除处置设施、场所，确需关闭、闲置或者拆除的，应当依法核准，并采取防止污染环境的措施；
（十）其他有关生活垃圾分类处置的规定。
分项义务 · 「生活垃圾分类处置企业应当遵守下列规定：」
-/
def check_f7489d76a3d3_25 := review .obligation 10
theorem rule_f7489d76a3d3_25 (xs : List Item) :
    check_f7489d76a3d3_25 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_f7489d76a3d3_25 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_f7489d76a3d3_25 (List.replicate 10 .yes) = .clear := by decide
example : check_f7489d76a3d3_25 (List.replicate 10 .unknown) = .pending := by decide
example : check_f7489d76a3d3_25 (List.replicate 9 .no) = .wrongCount := by decide

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文
第二条　  本规定适用于本市行政区域内的私营企业。
地域和事项 · 「本规定适用于本市行政区域内的私营企业。」
-/
def domain_5fb2c26f7de6_2 : Domain := ⟨"福建省", "福州市", "的私营企业", false⟩
def check_5fb2c26f7de6_2 := route domain_5fb2c26f7de6_2
theorem rule_5fb2c26f7de6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5fb2c26f7de6_2 p c fact other = .included ↔ territory domain_5fb2c26f7de6_2 p c ∧
    fact domain_5fb2c26f7de6_2.subject = .yes ∧ (domain_5fb2c26f7de6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5fb2c26f7de6_2 p c fact other
example : check_5fb2c26f7de6_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_5fb2c26f7de6_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5fb2c26f7de6_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文
第二条　本规定适用于本市行政区域内的国家机关，企业、事业单位，社会团体及其他组织和个人。
地域和事项 · 「本规定适用于本市行政区域内的国家机关，企业、事业单位，社会团体及其他组织和个人。」
-/
def domain_22c06a0b0122_2 : Domain := ⟨"福建省", "福州市", "的国家机关，企业、事业单位，社会团体及其他组织和个人", false⟩
def check_22c06a0b0122_2 := route domain_22c06a0b0122_2
theorem rule_22c06a0b0122_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_22c06a0b0122_2 p c fact other = .included ↔ territory domain_22c06a0b0122_2 p c ∧
    fact domain_22c06a0b0122_2.subject = .yes ∧ (domain_22c06a0b0122_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_22c06a0b0122_2 p c fact other
example : check_22c06a0b0122_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_22c06a0b0122_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_22c06a0b0122_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文
第二条　 
本条例适用于本市行政区域内结核病的预防、控制和肺结核病人的诊治、管理。
地域和事项 · 「本条例适用于本市行政区域内结核病的预防、控制和肺结核病人的诊治、管理。」
-/
def domain_e0c2c02e092c_2 : Domain := ⟨"福建省", "福州市", "结核病的预防、控制和肺结核病人的诊治、管理", false⟩
def check_e0c2c02e092c_2 := route domain_e0c2c02e092c_2
theorem rule_e0c2c02e092c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0c2c02e092c_2 p c fact other = .included ↔ territory domain_e0c2c02e092c_2 p c ∧
    fact domain_e0c2c02e092c_2.subject = .yes ∧ (domain_e0c2c02e092c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0c2c02e092c_2 p c fact other
example : check_e0c2c02e092c_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_e0c2c02e092c_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0c2c02e092c_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文
第二条　本市行政区域内的老年教育及其相关活动，适用本规定。
本规定所称老年教育，是指以老年人为对象，为满足老年人终身学习需求，由老年教育机构及其他符合条件的组织开展的教育活动。
本规定所称老年教育机构，是指由政府、企业事业单位、社会组织或者个人依法举办的从事老年教育活动的组织。
地域和事项 · 「本市行政区域内的老年教育及其相关活动，适用本规定。」
-/
def domain_d7bf4fdee09a_2 : Domain := ⟨"福建省", "福州市", "的老年教育及其相关活动", false⟩
def check_d7bf4fdee09a_2 := route domain_d7bf4fdee09a_2
theorem rule_d7bf4fdee09a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d7bf4fdee09a_2 p c fact other = .included ↔ territory domain_d7bf4fdee09a_2 p c ∧
    fact domain_d7bf4fdee09a_2.subject = .yes ∧ (domain_d7bf4fdee09a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d7bf4fdee09a_2 p c fact other
example : check_d7bf4fdee09a_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_d7bf4fdee09a_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d7bf4fdee09a_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文
第二条　本市行政区域内的脱胎漆器技艺的保存、传承、创新、发展，适用本规定。
地域和事项 · 「本市行政区域内的脱胎漆器技艺的保存、传承、创新、发展，适用本规定。」
-/
def domain_2ad1c08051fc_2 : Domain := ⟨"福建省", "福州市", "的脱胎漆器技艺的保存、传承、创新、发展", false⟩
def check_2ad1c08051fc_2 := route domain_2ad1c08051fc_2
theorem rule_2ad1c08051fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2ad1c08051fc_2 p c fact other = .included ↔ territory domain_2ad1c08051fc_2 p c ∧
    fact domain_2ad1c08051fc_2.subject = .yes ∧ (domain_2ad1c08051fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2ad1c08051fc_2 p c fact other
example : check_2ad1c08051fc_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_2ad1c08051fc_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2ad1c08051fc_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文
第二十一条　  蔬菜生产环境受法律保护，任何单位和个人必须遵守下列规定：
(一)不准建设对蔬菜基地有污染的项目；
(二)不准向基地倾倒和排放有害的废弃物；
(三)不准施用国家禁止使用的农药和其他化学物品。
分项义务 · 「蔬菜生产环境受法律保护，任何单位和个人必须遵守下列规定：」
-/
def check_32a5609c54be_21 := review .obligation 3
theorem rule_32a5609c54be_21 (xs : List Item) :
    check_32a5609c54be_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_32a5609c54be_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_32a5609c54be_21 (List.replicate 3 .yes) = .clear := by decide
example : check_32a5609c54be_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_32a5609c54be_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文
第二条　本市行政区域内轨道交通的规划、建设、运营以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内轨道交通的规划、建设、运营以及相关管理活动，适用本条例。」
-/
def domain_c1c8ed7b74ac_2 : Domain := ⟨"福建省", "福州市", "轨道交通的规划、建设、运营以及相关管理活动", false⟩
def check_c1c8ed7b74ac_2 := route domain_c1c8ed7b74ac_2
theorem rule_c1c8ed7b74ac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c1c8ed7b74ac_2 p c fact other = .included ↔ territory domain_c1c8ed7b74ac_2 p c ∧
    fact domain_c1c8ed7b74ac_2.subject = .yes ∧ (domain_c1c8ed7b74ac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c1c8ed7b74ac_2 p c fact other
example : check_c1c8ed7b74ac_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_c1c8ed7b74ac_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c1c8ed7b74ac_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文
第二条　本市行政区域内的软木画技艺的保存、传承、创新和发展，适用本规定。
地域和事项 · 「本市行政区域内的软木画技艺的保存、传承、创新和发展，适用本规定。」
-/
def domain_458bcebead27_2 : Domain := ⟨"福建省", "福州市", "的软木画技艺的保存、传承、创新和发展", false⟩
def check_458bcebead27_2 := route domain_458bcebead27_2
theorem rule_458bcebead27_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_458bcebead27_2 p c fact other = .included ↔ territory domain_458bcebead27_2 p c ∧
    fact domain_458bcebead27_2.subject = .yes ∧ (domain_458bcebead27_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_458bcebead27_2 p c fact other
example : check_458bcebead27_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_458bcebead27_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_458bcebead27_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文
第二条　本规定适用于本市行政区域内闽剧的保护、传承、发展与传播。
地域和事项 · 「本规定适用于本市行政区域内闽剧的保护、传承、发展与传播。」
-/
def domain_1087593c9d7e_2 : Domain := ⟨"福建省", "福州市", "闽剧的保护、传承、发展与传播", false⟩
def check_1087593c9d7e_2 := route domain_1087593c9d7e_2
theorem rule_1087593c9d7e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1087593c9d7e_2 p c fact other = .included ↔ territory domain_1087593c9d7e_2 p c ∧
    fact domain_1087593c9d7e_2.subject = .yes ∧ (domain_1087593c9d7e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1087593c9d7e_2 p c fact other
example : check_1087593c9d7e_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_1087593c9d7e_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1087593c9d7e_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文
第二条　  本市行政区域内的除四害活动及其管理工作，适用本条例。
地域和事项 · 「本市行政区域内的除四害活动及其管理工作，适用本条例。」
-/
def domain_d4bce5fd1a53_2 : Domain := ⟨"福建省", "福州市", "的除四害活动及其管理工作", false⟩
def check_d4bce5fd1a53_2 := route domain_d4bce5fd1a53_2
theorem rule_d4bce5fd1a53_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d4bce5fd1a53_2 p c fact other = .included ↔ territory domain_d4bce5fd1a53_2 p c ∧
    fact domain_d4bce5fd1a53_2.subject = .yes ∧ (domain_d4bce5fd1a53_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d4bce5fd1a53_2 p c fact other
example : check_d4bce5fd1a53_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_d4bce5fd1a53_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d4bce5fd1a53_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文
第二条　本市行政区域内非物质文化遗产保护规划、调查、认定、建档、传承、传播以及相关管理活动，适用本规定。
地域和事项 · 「本市行政区域内非物质文化遗产保护规划、调查、认定、建档、传承、传播以及相关管理活动，适用本规定。」
-/
def domain_f3a21e21da68_2 : Domain := ⟨"福建省", "福州市", "非物质文化遗产保护规划、调查、认定、建档、传承、传播以及相关管理活动", false⟩
def check_f3a21e21da68_2 := route domain_f3a21e21da68_2
theorem rule_f3a21e21da68_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f3a21e21da68_2 p c fact other = .included ↔ territory domain_f3a21e21da68_2 p c ∧
    fact domain_f3a21e21da68_2.subject = .yes ∧ (domain_f3a21e21da68_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f3a21e21da68_2 p c fact other
example : check_f3a21e21da68_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_f3a21e21da68_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f3a21e21da68_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文
第二条　本条例适用于本市行政区域内风景名胜区的规划、建设、保护、利用和管理。
本条例所称风景名胜区，是指风景名胜资源集中，自然环境优美，具有一定规模和游览条件，经县级以上人民政府审定命名、划定范围，供人们游览、观赏、休闲和进行科学文化活动的地域。
地域和事项 · 「本条例适用于本市行政区域内风景名胜区的规划、建设、保护、利用和管理。」
-/
def domain_f0449ff03fe0_2 : Domain := ⟨"福建省", "福州市", "风景名胜区的规划、建设、保护、利用和管理", false⟩
def check_f0449ff03fe0_2 := route domain_f0449ff03fe0_2
theorem rule_f0449ff03fe0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0449ff03fe0_2 p c fact other = .included ↔ territory domain_f0449ff03fe0_2 p c ∧
    fact domain_f0449ff03fe0_2.subject = .yes ∧ (domain_f0449ff03fe0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0449ff03fe0_2 p c fact other
example : check_f0449ff03fe0_2 "福建省" "福州市" (fun _ => .yes) .no = .included := by decide
example : check_f0449ff03fe0_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0449ff03fe0_2 "福建省" "福州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文
第四条　福州市城市园林绿化主管部门负责本市行政区域内风景名胜区的管理工作。各县（市）风景名胜区主管部门由所在地县（市）人民政府确定。
市、县（市）风景名胜区主管部门履行下列职责：
（一）负责贯彻实施风景名胜区管理有关的法律、法规；
（二）组织申报风景名胜区；
（三）组织编制风景名胜区规划；
（四）组织风景名胜资源调查和评价；
（五）监督和检查风景名胜资源保护和管理工作。
城乡规划、建设、城市管理执法、国土资源、林业、水利、文物、环境保护、旅游、宗教等部门以及风景名胜区所在地的乡（镇）人民政府应当按照各自职责，做好风景名胜区管理工作。
分项义务 · 「市、县（市）风景名胜区主管部门履行下列职责：」
-/
def check_f0449ff03fe0_4 := review .obligation 5
theorem rule_f0449ff03fe0_4 (xs : List Item) :
    check_f0449ff03fe0_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f0449ff03fe0_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f0449ff03fe0_4 (List.replicate 5 .yes) = .clear := by decide
example : check_f0449ff03fe0_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_f0449ff03fe0_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文
第六条　市、县（市）人民政府应当依照国家规定设立风景名胜区管理机构。风景名胜区管理机构行使人民政府授予的行政管理职能，对风景名胜区保护、建设、开发利用实行统一管理。
风景名胜区管理机构履行下列职责：
（一）宣传贯彻有关法律、法规和政策；
（二）实施风景名胜区规划；
（三）保护风景名胜区及其生态环境；
（四）建设、维护和管理风景名胜区配套设施；
（五）制定风景名胜区管理制度，负责风景名胜区内环境卫生、商业和服务业的监督管理；
（六）负责风景名胜区内的安全工作，定期检查风景名胜区的安全状况，保障游客的人身安全；
（七）法律、法规规定的和县级以上人民政府依法赋予的其他职责。
分项义务 · 「风景名胜区管理机构履行下列职责：」
-/
def check_f0449ff03fe0_6 := review .obligation 7
theorem rule_f0449ff03fe0_6 (xs : List Item) :
    check_f0449ff03fe0_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f0449ff03fe0_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f0449ff03fe0_6 (List.replicate 7 .yes) = .clear := by decide
example : check_f0449ff03fe0_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_f0449ff03fe0_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文
第二十九条　在风景名胜区内，禁止下列行为：
（一）乱扔纸屑、果皮、杂物；
（二）携带宠物进入景区；
（三）放牧、饲养家禽家畜或者兴建养殖场所（村民居民零星圈养除外）；
（四）排放废气，倾倒废水、固体废物；
（五）在禁火区、禁火期内吸烟、烧香点烛、燃放烟花、爆竹、野炊或者其他带火作业；
（六）在不可移动文物、林木上题刻；
（七）经营低级庸俗、封建迷信等不健康内容的项目；
（八）捕杀和伤害野生动物，砍伐、移植古树名木；
（九）设置垃圾堆积场；
（十）法律、法规禁止的其他行为。
分项禁止 · 「在风景名胜区内，禁止下列行为：」
-/
def check_f0449ff03fe0_29 := review .prohibition 10
theorem rule_f0449ff03fe0_29 (xs : List Item) :
    check_f0449ff03fe0_29 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_f0449ff03fe0_29 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_f0449ff03fe0_29 (List.replicate 10 .no) = .clear := by decide
example : check_f0449ff03fe0_29 (List.replicate 10 .unknown) = .pending := by decide
example : check_f0449ff03fe0_29 (List.replicate 9 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
