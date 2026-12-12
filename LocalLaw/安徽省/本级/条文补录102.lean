import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文
第二十四条　在道路上驾驶电动自行车应当年满十六周岁，且无妨碍安全驾驶的身体缺陷、疾病。
成年人驾驶电动自行车仅限搭载一人，但是驾驶不具备搭载条件的电动自行车不得载人。搭载人应当在驾驶人后方正向骑坐。搭载六周岁以下未成年人的应当采取使用安全座椅等保护措施。
十六周岁以上未成年人驾驶电动自行车不得搭载人员。
驾驶电动自行车载物，高度从地面起不得超过1.5米，宽度左右各不得超出车把0.15米，长度前端不得超出车轮，后端不得超出车身0.3米。
年满周岁 · 「年满十六周岁」
-/
def check_8b0b2a698710_24 := floorMet 16
theorem rule_8b0b2a698710_24 (actual : Nat) : check_8b0b2a698710_24 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_8b0b2a698710_24 15, check_8b0b2a698710_24 16, check_8b0b2a698710_24 17) = (false, true, true) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第十四条　勘查许可证有效期最长不得超过3年。探矿权人每年必须完成最低勘查投入；需要延长勘查期限的，探矿权人应当在勘查许可证有效期满30日前，到勘查登记管理机关办理延续登记手续，每次延续不得超过2年。
数量上限 · 「最长不得超过3年」
-/
def check_a5e857bb1b65_14 := ceilingMet 3
theorem rule_a5e857bb1b65_14 (actual : Nat) : check_a5e857bb1b65_14 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_a5e857bb1b65_14 2, check_a5e857bb1b65_14 3, check_a5e857bb1b65_14 4) = (true, true, false) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第十八条　探矿权人在勘查许可证有效期内，探明可供开采矿体后，可以依法向勘查登记管理机关申请保留探矿权。保留探矿权的期限，最长不得超过2年；需要延长保留期限的，可以申请延长2次，每次不得超过2年；保留探矿权的范围为可供开采的矿体范围。
数量上限 · 「最长不得超过2年」
-/
def check_a5e857bb1b65_18 := ceilingMet 2
theorem rule_a5e857bb1b65_18 (actual : Nat) : check_a5e857bb1b65_18 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a5e857bb1b65_18 1, check_a5e857bb1b65_18 2, check_a5e857bb1b65_18 3) = (true, true, false) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第二十五条　开采中型规模矿产资源的，采矿许可证有效期不得超过20年；开采小型规模矿产资源的，采矿许可证有效期不得超过10年；开采小矿、零星和只能用作普通建设材料的砂、石、粘土等矿产资源的，采矿许可证有效期不得超过3年。
数量上限 · 「不得超过20年」
-/
def check_a5e857bb1b65_25 := ceilingMet 20
theorem rule_a5e857bb1b65_25 (actual : Nat) : check_a5e857bb1b65_25 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_a5e857bb1b65_25 19, check_a5e857bb1b65_25 20, check_a5e857bb1b65_25 21) = (true, true, false) := by decide

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文
第二十八条　违反本条例第十三条规定，采矿权人不履行矿区生态修复义务或者未按照经批准的矿区生态修复方案进行矿区生态修复的，由县级以上人民政府自然资源主管部门责令改正，可以处矿区生态修复所需费用二倍以下罚款；拒不改正的，处矿区生态修复所需费用二倍以上五倍以下罚款，由县级以上人民政府自然资源主管部门确定有关单位代为修复，所需费用由采矿权人承担。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_113bc7058f59_28 := scaledBand 2 5
theorem rule_113bc7058f59_28 (base paid : Nat) :
    check_113bc7058f59_28 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_113bc7058f59_28 101 201, check_113bc7058f59_28 101 202, check_113bc7058f59_28 101 505, check_113bc7058f59_28 101 506, check_113bc7058f59_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文
第四十五条　强制隔离戒毒决定机关对被解除强制隔离戒毒的人员，可以责令其接受不超过三年的社区康复。
社区康复决定，由被解除强制隔离戒毒人员户籍地或者现居住地乡镇人民政府、街道办事处按照国家有关规定组织实施。
乡镇人民政府、街道办事处应当完善社区康复措施，建立康复人员自我管理、自我教育、自我服务的机制，提高社区康复效果。
数量上限 · 「不超过三年」
-/
def check_5438c35b5889_45 := ceilingMet 3
theorem rule_5438c35b5889_45 (actual : Nat) : check_5438c35b5889_45 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_5438c35b5889_45 2, check_5438c35b5889_45 3, check_5438c35b5889_45 4) = (true, true, false) := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文
第四十七条　经查明被依法强制隔离戒毒的吸毒成瘾人员系生活不能自理人员的唯一抚养人、扶养人或者赡养人的，公安机关在作出强制隔离戒毒决定的同时，应当将生活不能自理人员的情况书面通知其户籍所在地或者现居住地乡镇人民政府、街道办事处。
乡镇人民政府、街道办事处应当在接到书面通知后立即对生活不能自理人员进行安置，最迟不得超过二十四小时，并将安置情况书面告知公安机关和吸毒成瘾人员。公安机关应当协助做好安置的衔接工作。
数量上限 · 「不得超过二十四小时」
-/
def check_5438c35b5889_47 := ceilingMet 24
theorem rule_5438c35b5889_47 (actual : Nat) : check_5438c35b5889_47 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_5438c35b5889_47 23, check_5438c35b5889_47 24, check_5438c35b5889_47 25) = (true, true, false) := by decide

/- 《安徽省粮食作物生长期保护规定》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bda3db96d02
原文
第十一条　违反本规定第六条第三款规定，收贮生长期水稻、小麦，割青毁粮的，由县级以上农业农村主管部门责令改正，没收违法所得，并处毁粮价值一倍以上五倍以下的罚款。
前款规定的毁粮价值，按照所在县（市、区）前三个年度同类作物平均产量和价格计算。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_93a8f2147b5d_11 := scaledBand 1 5
theorem rule_93a8f2147b5d_11 (base paid : Nat) :
    check_93a8f2147b5d_11 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_93a8f2147b5d_11 101 100, check_93a8f2147b5d_11 101 101, check_93a8f2147b5d_11 101 505, check_93a8f2147b5d_11 101 506, check_93a8f2147b5d_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文
第十条　各级红色资源保护和传承联席会议根据红色资源调查征集情况，按照认定标准和认定办法，拟订列入红色资源名录的建议名单，经本级人民政府核定后公布。
各级红色资源保护和传承联席会议拟订列入红色资源名录的建议名单，应当组织专家评审，听取专家意见，并向社会公示，征求公众意见。公示时间不少于二十日。
数量下限 · 「不少于二十日」
-/
def check_e62c607305a7_10 := floorMet 20
theorem rule_e62c607305a7_10 (actual : Nat) : check_e62c607305a7_10 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_e62c607305a7_10 19, check_e62c607305a7_10 20, check_e62c607305a7_10 21) = (false, true, true) := by decide

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文
第三十五条　向有钉螺地带排放、施用未经无害化处理的人畜粪便的，由县级以上人民政府卫生行政部门对单位处5000元以下罚款，对个人处100元以下罚款。
罚款上限 · 「5000元以下罚款」
-/
def check_8719fa7cbd7e_35 := ceilingMet 500000
theorem rule_8719fa7cbd7e_35 (actual : Nat) : check_8719fa7cbd7e_35 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_8719fa7cbd7e_35 499999, check_8719fa7cbd7e_35 500000, check_8719fa7cbd7e_35 500001) = (true, true, false) := by decide

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文
第十七条　行政执法监督工作人员从事行政执法监督活动时，不得少于两人并应当出示督察证件。
县级以上人民政府可以根据需要聘请社会各界人士担任特邀行政执法监督员。特邀行政执法监督员持特邀行政执法监督员证件在本级人民政府法制工作机构指导下从事行政执法监督工作。
数量下限 · 「不得少于两人」
-/
def check_8caffbd33df9_17 := floorMet 2
theorem rule_8caffbd33df9_17 (actual : Nat) : check_8caffbd33df9_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8caffbd33df9_17 1, check_8caffbd33df9_17 2, check_8caffbd33df9_17 3) = (false, true, true) := by decide

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文
第七条　街道人大工委会议每季度至少举行一次，会议讨论通过的有关事项，应当经全体组成人员的过半数同意。
街道人大工委主任因故不能召集会议的，可以委托副主任召集。
过半数 · 「过半数」
-/
def check_ec58fb61238f_7 := moreThanHalf
theorem rule_ec58fb61238f_7 (total yes : Nat) :
    check_ec58fb61238f_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ec58fb61238f_7 6 3, check_ec58fb61238f_7 6 4, check_ec58fb61238f_7 5 3, check_ec58fb61238f_7 5 6, check_ec58fb61238f_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文
第十三条　申报、举荐见义勇为，应当自行为发生之日起六个月内，特殊情况下不超过三年，向行为发生地的县（市、区）平安建设工作机构提出，并提供有关证明材料和线索。确有特殊原因逾期申报、举荐的，由县（市、区）平安建设工作机构报请省级平安建设工作机构决定是否受理。
申报、举荐见义勇为，应当提供下列材料：
（一）见义勇为事迹材料；
（二）受益人、证人或者相关单位、个人提供的证明。
数量上限 · 「不超过三年」
-/
def check_24a5bc6495e9_13 := ceilingMet 3
theorem rule_24a5bc6495e9_13 (actual : Nat) : check_24a5bc6495e9_13 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_24a5bc6495e9_13 2, check_24a5bc6495e9_13 3, check_24a5bc6495e9_13 4) = (true, true, false) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文
第三十九条　违反本条例第十三条、第十九条、第二十条规定，不符合规定条件开展计量检定或者未经省级以上计量行政部门计量认证，向社会提供公证数据，以及在计量考核、认证有效期内，未保持原考核、认证条件的，责令停止检定、检测，没收检定、检测费，可并处检定、检测费一倍以上三倍以下的罚款。
违反本条例第二十一条规定，伪造检定、检测数据的，责令更正，并处所收检定、检测费一倍以上五倍以下的罚款，对直接责任人和有关负责人由其主管部门给予处分；造成损失的，责令赔偿。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_e8ba5ef856ed_39 := scaledBand 1 3
theorem rule_e8ba5ef856ed_39 (base paid : Nat) :
    check_e8ba5ef856ed_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e8ba5ef856ed_39 101 100, check_e8ba5ef856ed_39 101 101, check_e8ba5ef856ed_39 101 303, check_e8ba5ef856ed_39 101 304, check_e8ba5ef856ed_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文
第四十条　违反本条例第十五条规定，逾期未检定给送检单位造成损失的，赔偿损失；情节严重的，处以损失赔偿费一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_e8ba5ef856ed_40 := scaledBand 1 3
theorem rule_e8ba5ef856ed_40 (base paid : Nat) :
    check_e8ba5ef856ed_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e8ba5ef856ed_40 101 100, check_e8ba5ef856ed_40 101 101, check_e8ba5ef856ed_40 101 303, check_e8ba5ef856ed_40 101 304, check_e8ba5ef856ed_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文
第四十六条　违反本条例第三十五条规定的，没收违法所得，并处违法所得一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_e8ba5ef856ed_46 := scaledBand 1 5
theorem rule_e8ba5ef856ed_46 (base paid : Nat) :
    check_e8ba5ef856ed_46 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e8ba5ef856ed_46 101 100, check_e8ba5ef856ed_46 101 101, check_e8ba5ef856ed_46 101 505, check_e8ba5ef856ed_46 101 506, check_e8ba5ef856ed_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文
第十七条　财政部门开展监督检查，可以组成检查组。检查组成员不得少于二人。根据工作需要，还可以聘请具备相应资格的专业人员，协助检查组工作。
监督检查人员应当向有关单位和个人出示行政执法证件。监督检查人员与监督对象有直接利害关系的，应当回避。
数量下限 · 「不得少于二人」
-/
def check_76ddd516d4d6_17 := floorMet 2
theorem rule_76ddd516d4d6_17 (actual : Nat) : check_76ddd516d4d6_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_76ddd516d4d6_17 1, check_76ddd516d4d6_17 2, check_76ddd516d4d6_17 3) = (false, true, true) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第三十五条　邮政企业、快递企业应当依法建立并执行收寄验视制度，遵守国家有关禁止寄递或者限制寄递物品的规定。对用户交寄的物品，在包装物内侧加盖收寄验视戳记或者粘贴验视标识。受用户委托长期、批量提供快递服务的，应当与用户书面明确安全保障义务，采取抽检方式验视快件的内件。在收寄、分拣、储存、装卸、运输、投递过程中发现国家禁止寄递的物品的，应当立即向公安、国家安全、邮政管理等部门报告，并配合相关部门进行处理。
邮政企业、快递企业对不能确定安全性的物品，应当要求用户出具相关部门的安全证明。用户不能出具安全证明的，不予收寄。收寄已出具安全证明的物品时，应当如实记录物品名称、规格、数量、质量、收寄时间、寄件人和收件人姓名地址等内容。安全证明和收寄记录保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_38ca8aab94c8_35 := floorMet 1
theorem rule_38ca8aab94c8_35 (actual : Nat) : check_38ca8aab94c8_35 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_38ca8aab94c8_35 0, check_38ca8aab94c8_35 1, check_38ca8aab94c8_35 2) = (false, true, true) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文
第十二条　从事船舶污染物接收的单位应当具备与其运营规模相适应的能力，建立污染防治管理制度，加强作业人员培训。
从事船舶污染物接收的单位应当为固定接收设施、接收船舶安装视频监控系统，对接收活动实施动态监控。监控视频数据保存期限不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_a0207cd7bf41_12 := floorMet 3
theorem rule_a0207cd7bf41_12 (actual : Nat) : check_a0207cd7bf41_12 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_a0207cd7bf41_12 2, check_a0207cd7bf41_12 3, check_a0207cd7bf41_12 4) = (false, true, true) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第十七条　集体协商形成一致意见，协商双方应当及时协商研究起草集体合同草案。
协商未形成一致意见或者协商中出现事先未预料的情况的，经双方同意可以中止协商。中止协商的期限一般不超过三十日，双方另有约定的除外。
数量上限 · 「不超过三十日」
-/
def check_cd8f31594cfb_17 := ceilingMet 30
theorem rule_cd8f31594cfb_17 (actual : Nat) : check_cd8f31594cfb_17 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_cd8f31594cfb_17 29, check_cd8f31594cfb_17 30, check_cd8f31594cfb_17 31) = (true, true, false) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第二十七条　经双方协商一致的集体合同草案，在双方首席协商代表签字确认并公示后，应当提交用人单位职工代表大会或者全体职工讨论通过。
职工代表大会或者全体职工讨论集体合同草案，应当有三分之二以上职工代表或者职工出席，且须经全体职工代表过半数或者全体职工过半数同意，集体合同草案方获通过；未获通过的，由双方重新协商。
双方首席协商代表应当在通过后的集体合同文本上签字或者盖章。
比例下限 · 「三分之二以上」
-/
def check_cd8f31594cfb_27 := fractionMin 2 3
theorem rule_cd8f31594cfb_27 (total part : Nat) :
    check_cd8f31594cfb_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_cd8f31594cfb_27 3 1, check_cd8f31594cfb_27 3 2, check_cd8f31594cfb_27 3 3, check_cd8f31594cfb_27 0 0, check_cd8f31594cfb_27 3 4) =
    (false, true, true, false, false) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第三十六条　集体合同期限一般为三年，但不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_cd8f31594cfb_36 := floorMet 1
theorem rule_cd8f31594cfb_36 (actual : Nat) : check_cd8f31594cfb_36 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_cd8f31594cfb_36 0, check_cd8f31594cfb_36 1, check_cd8f31594cfb_36 2) = (false, true, true) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第四十三条　区域性、行业性集体合同草案应当提交区域性、行业性职工代表大会讨论通过；未建立区域性、行业性职工代表大会的，集体合同草案应当得到本区域、本行业全体职工过半数同意。
通过的区域性、行业性集体合同由双方首席协商代表签字，也可以由职工一方首席协商代表分别与各用人单位法定代表人或者主要负责人签字。
用人单位应当向劳动者公布区域性、行业性集体合同。
过半数 · 「过半数」
-/
def check_cd8f31594cfb_43 := moreThanHalf
theorem rule_cd8f31594cfb_43 (total yes : Nat) :
    check_cd8f31594cfb_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cd8f31594cfb_43 6 3, check_cd8f31594cfb_43 6 4, check_cd8f31594cfb_43 5 3, check_cd8f31594cfb_43 5 6, check_cd8f31594cfb_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文
第十一条　项目核准文件有效期二年，在有效期内建设单位应当开工建设。有效期满未开工建设确需延期的，建设单位可以申请延期，申请延期的应当在有效期届满三十日前向项目核准机关申请，经批准可以延期一次，延期期限不得超过一年。项目核准机关应当在有效期届满前作出是否准予延期的决定。在有效期内未开工建设也未申请延期的，原项目核准文件失效。
数量上限 · 「不得超过一年」
-/
def check_9a6a6185dab3_11 := ceilingMet 1
theorem rule_9a6a6185dab3_11 (actual : Nat) : check_9a6a6185dab3_11 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_9a6a6185dab3_11 0, check_9a6a6185dab3_11 1, check_9a6a6185dab3_11 2) = (true, true, false) := by decide

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文
第十九条　疾病预防控制机构、接种单位应当遵守国家有关疫苗储存、运输管理规范，保证疫苗质量。
疾病预防控制机构、接种单位在接收或者购进疫苗时，应当依法索取证明文件，建立真实、准确、完整的购进、接收、储存、配送、供应记录，并保存至疫苗有效期满后不少于五年备查。
数量下限 · 「不少于五年」
-/
def check_03ed492b3fcc_19 := floorMet 5
theorem rule_03ed492b3fcc_19 (actual : Nat) : check_03ed492b3fcc_19 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_03ed492b3fcc_19 4, check_03ed492b3fcc_19 5, check_03ed492b3fcc_19 6) = (false, true, true) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第四十一条　食品小作坊应当委托有资质的食品检验机构，对新投产、停产后重新生产或者改变生产工艺后生产的首批食品进行检验，经检验合格方可生产、销售。
食品小作坊每年应当对生产或者销售的食品至少进行一次检验。
食品小作坊购进食品原料、辅料、食品添加剂、食品相关产品，应当进行查验，如实记录名称、数量、供货者名称和联系方式、购货日期。记录保存期限不少于产品保质期满后六个月；没有明确保质期的，不少于一年。
数量下限 · 「不少于一年」
-/
def check_fc44524b33ec_41 := floorMet 1
theorem rule_fc44524b33ec_41 (actual : Nat) : check_fc44524b33ec_41 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_fc44524b33ec_41 0, check_fc44524b33ec_41 1, check_fc44524b33ec_41 2) = (false, true, true) := by decide

end LocalLaw.Supplement
