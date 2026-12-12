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

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第三十七条　在饮用水水源二级保护区内禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）处置城镇生活垃圾；
（四）设置易溶性、有毒有害废弃物暂存或者转运站，以及化工原料、危险化学品、矿物油类及有毒有害矿产品的堆放场所；
（五）未采取防渗漏措施设置生活垃圾转运站；
（六）法律、法规规定的其他可能污染二级保护区内饮用水水体的活动。
已建成的排放污染物的建设项目，由省、市、县人民政府责令拆除或者关闭。
省、市、县人民政府及其有关部门应当组织对饮用水水源二级保护区内的分散式畜禽养殖废弃物进行资源化利用；实施生态养殖，逐步减少网箱养殖总量；集中收集并无害化处置农村生活垃圾；集中收集并在保护区外无害化处置城镇生活垃圾。
分项禁止 · 「在饮用水水源二级保护区内禁止下列行为：」
-/
def check_759fe2726129_37 := review .prohibition 6
theorem rule_759fe2726129_37 (xs : List Item) :
    check_759fe2726129_37 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_759fe2726129_37 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_759fe2726129_37 (List.replicate 6 .no) = .clear := by decide
example : check_759fe2726129_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_759fe2726129_37 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第三十八条　在饮用水水源准保护区内禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建增加排污量的建设项目；
（三）设置易溶性、有毒有害废弃物暂存和转运站；
（四）新设商业性探矿权、采矿权（不含探转采）；
（五）破坏水源涵养林、护岸林等与水源保护相关植被的活动；
（六）法律、法规规定的其他可能污染准保护区内饮用水水体的活动。
已建成的对水体污染严重的建设项目，由省、市、县人民政府组织制定迁出方案并逐步实施。
分项禁止 · 「在饮用水水源准保护区内禁止下列行为：」
-/
def check_759fe2726129_38 := review .prohibition 6
theorem rule_759fe2726129_38 (xs : List Item) :
    check_759fe2726129_38 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_759fe2726129_38 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_759fe2726129_38 (List.replicate 6 .no) = .clear := by decide
example : check_759fe2726129_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_759fe2726129_38 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文
第二条　本条例适用于本省行政区域内河道（包括湖泊、人工水道、行洪区、蓄洪区、滞洪区）的保护、整治、利用及其相关管理活动。
地域和事项 · 「本条例适用于本省行政区域内河道（包括湖泊、人工水道、行洪区、蓄洪区、滞洪区）的保护、整治、利用及其相关管理活动。」
-/
def domain_5f86fcfe0080_2 : Domain := ⟨"辽宁省", "", "河道（包括湖泊、人工水道、行洪区、蓄洪区、滞洪区）的保护、整治、利用及其相关管理活动", false⟩
def check_5f86fcfe0080_2 := route domain_5f86fcfe0080_2
theorem rule_5f86fcfe0080_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f86fcfe0080_2 p c fact other = .included ↔ territory domain_5f86fcfe0080_2 p c ∧
    fact domain_5f86fcfe0080_2.subject = .yes ∧ (domain_5f86fcfe0080_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f86fcfe0080_2 p c fact other
example : check_5f86fcfe0080_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_5f86fcfe0080_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f86fcfe0080_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文
第六条　省、市、县人民政府应当明确河长制办公室及其工作职责，配备工作人员。河长制办公室作为本行政区域河长湖长制工作的办事机构，协助本级总河长、河长处理日常工作。
河长制办公室履行下列职责：
（一）负责河长湖长制工作的组织协调、调度督导、检查考核和宣传培训；
（二）协调跨行政区域河湖的河长湖长制工作；
（三）完成本级总河长、河长交办事项及公众举报投诉事项的分办、督办工作；
（四）对本级总河长、河长在河湖巡查中发现的问题，督促河长制办公室成员单位及时查处；
（五）对下级河长制办公室进行工作指导；
（六）法律、法规和国家规定的其他职责。
河长制办公室成员单位由省、市、县人民政府根据需要确定，成员单位主要负责人为本单位落实河长湖长制工作的责任人。
分项义务 · 「河长制办公室履行下列职责：」
-/
def check_a4039624d036_6 := review .obligation 6
theorem rule_a4039624d036_6 (xs : List Item) :
    check_a4039624d036_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a4039624d036_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a4039624d036_6 (List.replicate 6 .yes) = .clear := by decide
example : check_a4039624d036_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_a4039624d036_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文
第九条　省、市、县公安机关应当明确河湖警长制办公室及其工作职责，加强河湖治安管理和行政执法保障，严厉打击涉河湖违法犯罪行为。
河湖警长制办公室履行下列职责：
（一）负责河湖警长制工作的组织协调、调度督导、检查考核和宣传培训；
（二）完成本级总警长、警长交办的事项；
（三）联系同级河长制办公室并配合其开展工作；
（四）法律、法规和国家规定的其他职责。
分项义务 · 「河湖警长制办公室履行下列职责：」
-/
def check_a4039624d036_9 := review .obligation 4
theorem rule_a4039624d036_9 (xs : List Item) :
    check_a4039624d036_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a4039624d036_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a4039624d036_9 (List.replicate 4 .yes) = .clear := by decide
example : check_a4039624d036_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_a4039624d036_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文
第十条　省、市、县总河长履行下列职责：
（一）领导本行政区域河长湖长制工作，协调解决河湖管理、保护和治理的重大问题；
（二）督促本级河长、政府有关部门和下级总河长履行职责；
（三）签发总河长令；
（四）法律、法规和国家规定的其他职责。
乡级总河长负责本行政区域河长湖长制工作，协调解决河湖管理、保护和治理的具体问题，督促乡、村河长履行职责。
分项义务 · 「省、市、县总河长履行下列职责：」
-/
def check_a4039624d036_10 := review .obligation 4
theorem rule_a4039624d036_10 (xs : List Item) :
    check_a4039624d036_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a4039624d036_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a4039624d036_10 (List.replicate 4 .yes) = .clear := by decide
example : check_a4039624d036_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_a4039624d036_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文
第十一条　省、市、县河长履行下列职责：
（一）落实上级总河长、河长和本级总河长部署的工作，协调解决河湖管理、保护和治理的重大问题；
（二）组织编制、实施本责任区河湖管理、保护和治理规划、方案等；
（三）督促下级河长履行职责；
（四）法律、法规和国家规定的其他职责。
分项义务 · 「省、市、县河长履行下列职责：」
-/
def check_a4039624d036_11 := review .obligation 4
theorem rule_a4039624d036_11 (xs : List Item) :
    check_a4039624d036_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a4039624d036_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a4039624d036_11 (List.replicate 4 .yes) = .clear := by decide
example : check_a4039624d036_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_a4039624d036_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文
第十二条　乡河长履行下列职责：
（一）落实上级总河长、河长和本级总河长交办的事项；
（二）协调解决本责任区河湖管理、保护和治理的具体问题；
（三）落实河湖管理保护工作任务，对需要由上级政府及有关部门解决的问题及时报告；
（四）开展责任河湖巡查，对发现的问题或者相关违法行为，及时处理或者制止，不能处理或者制止无效的，按照规定履行报告职责；
（五）法律、法规和国家规定的其他职责。
分项义务 · 「乡河长履行下列职责：」
-/
def check_a4039624d036_12 := review .obligation 5
theorem rule_a4039624d036_12 (xs : List Item) :
    check_a4039624d036_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a4039624d036_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a4039624d036_12 (List.replicate 5 .yes) = .clear := by decide
example : check_a4039624d036_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_a4039624d036_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文
第十三条　村河长履行下列职责：
（一）落实上级总河长、河长交办的事项；
（二）在村（居）民中开展河湖保护宣传，组织订立河湖保护的村规民约；
（三）督促落实责任河湖日常保洁和堤岸日常维护等工作；
（四）对发现的违法行为进行劝阻和制止，并及时上报；
（五）法律、法规和国家规定的其他职责。
分项义务 · 「村河长履行下列职责：」
-/
def check_a4039624d036_13 := review .obligation 5
theorem rule_a4039624d036_13 (xs : List Item) :
    check_a4039624d036_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a4039624d036_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a4039624d036_13 (List.replicate 5 .yes) = .clear := by decide
example : check_a4039624d036_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_a4039624d036_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第二条　在本省行政区域内从事法律援助及相关活动，适用本条例。
地域和事项 · 「在本省行政区域内从事法律援助及相关活动，适用本条例。」
-/
def domain_0d78b7c20544_2 : Domain := ⟨"辽宁省", "", "从事法律援助及相关活动", false⟩
def check_0d78b7c20544_2 := route domain_0d78b7c20544_2
theorem rule_0d78b7c20544_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d78b7c20544_2 p c fact other = .included ↔ territory domain_0d78b7c20544_2 p c ∧
    fact domain_0d78b7c20544_2.subject = .yes ∧ (domain_0d78b7c20544_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d78b7c20544_2 p c fact other
example : check_0d78b7c20544_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_0d78b7c20544_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d78b7c20544_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第二十二条　有下列情形之一的，法律援助机构应当终止法律援助：
（一）受援人以提供虚假申请材料或者其他不正当手段获得法律援助的；
（二）受援人不再符合法律援助经济困难标准的；
（三）案件依法终止审理或者已被撤销的；
（四）受援人自行委托其他代理人或者辩护人的；
（五）受援人要求终止法律援助的，但应当通知辩护的情形除外；
（六）受援人利用法律援助从事违法活动的；
（七）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据的，但应当通知辩护的情形除外；
（八）法律、法规规定的其他情形。
法律援助机构终止法律援助的，应当作出书面决定并送达受援人，同时书面告知相关办案机关、法律服务机构和法律援助人员。
列举情形之一 · 「有下列情形之一的，法律援助机构应当终止法律援助：」
-/
def check_0d78b7c20544_22 := review .alternative 8
theorem rule_0d78b7c20544_22 (xs : List Item) :
    check_0d78b7c20544_22 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_0d78b7c20544_22 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_0d78b7c20544_22 (List.replicate 8 .no) = .clear := by decide
example : check_0d78b7c20544_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_0d78b7c20544_22 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第三十条　法律援助人员应当履行下列义务：
（一）无正当理由不得拒绝法律援助机构指派；
（二）保守国家秘密、商业秘密和受援人的个人隐私，依法维护受援人的合法权益；
（三）遵守职业道德和执业纪律；
（四）及时向受援人通报法律援助事项办理情况；
（五）不得向受援人及其亲属收取财物或者谋取不正当利益；
（六）未经法律援助机构批准，不得终止援助或者委托他人办理指派的法律援助事项；
（七）法律、法规规定的其他义务。
分项义务 · 「法律援助人员应当履行下列义务：」
-/
def check_0d78b7c20544_30 := review .obligation 7
theorem rule_0d78b7c20544_30 (xs : List Item) :
    check_0d78b7c20544_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0d78b7c20544_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0d78b7c20544_30 (List.replicate 7 .yes) = .clear := by decide
example : check_0d78b7c20544_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_0d78b7c20544_30 (List.replicate 6 .no) = .wrongCount := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第三十二条　受援人应当履行下列义务：
（一）如实陈述有关事实和提供有关证明、证据材料；
（二）配合法律援助人员开展案件事实调查等工作；
（三）经济状况或者案件情况发生变化的，及时告知法律援助机构；
（四）法律、法规规定的其他义务。
分项义务 · 「受援人应当履行下列义务：」
-/
def check_0d78b7c20544_32 := review .obligation 4
theorem rule_0d78b7c20544_32 (xs : List Item) :
    check_0d78b7c20544_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0d78b7c20544_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0d78b7c20544_32 (List.replicate 4 .yes) = .clear := by decide
example : check_0d78b7c20544_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_0d78b7c20544_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文
第二条　本省行政区域内国家机关、人民团体、企业事业单位和其他社会组织开展法治宣传教育，适用本条例。
地域和事项 · 「本省行政区域内国家机关、人民团体、企业事业单位和其他社会组织开展法治宣传教育，适用本条例。」
-/
def domain_5723ff26baf8_2 : Domain := ⟨"辽宁省", "", "国家机关、人民团体、企业事业单位和其他社会组织开展法治宣传教育", false⟩
def check_5723ff26baf8_2 := route domain_5723ff26baf8_2
theorem rule_5723ff26baf8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5723ff26baf8_2 p c fact other = .included ↔ territory domain_5723ff26baf8_2 p c ∧
    fact domain_5723ff26baf8_2.subject = .yes ∧ (domain_5723ff26baf8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5723ff26baf8_2 p c fact other
example : check_5723ff26baf8_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_5723ff26baf8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5723ff26baf8_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文
第八条　建设卫星导航定位基准站依法向省自然资源主管部门备案的，建设单位应当提交下列材料：
（一）备案表；
（二）建设、运行维护和服务方案；
（三）数据安全保障措施。
分项义务 · 「建设卫星导航定位基准站依法向省自然资源主管部门备案的，建设单位应当提交下列材料：」
-/
def check_fa85c2912a87_8 := review .obligation 3
theorem rule_fa85c2912a87_8 (xs : List Item) :
    check_fa85c2912a87_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fa85c2912a87_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fa85c2912a87_8 (List.replicate 3 .yes) = .clear := by decide
example : check_fa85c2912a87_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_fa85c2912a87_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文
第八条　任何单位和个人不得有下列危害海洋渔业船舶安全的行为：
（一）擅自变更船舶主机功率；
（二）擅自改变船舶主尺度、吨位、载重线或者从船上移走、重新安置固定压载；
（三）擅自为船舶安装、配备水产品采集和捕捞潜水设备；
（四）擅自为船舶加装、改装渔捞起重设备；
（五）使用拆船钢板、旧机电设备等修造船舶；
（六）法律、法规禁止的其他行为。
分项禁止 · 「任何单位和个人不得有下列危害海洋渔业船舶安全的行为：」
-/
def check_5b40b9fb44f8_8 := review .prohibition 6
theorem rule_5b40b9fb44f8_8 (xs : List Item) :
    check_5b40b9fb44f8_8 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_5b40b9fb44f8_8 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_5b40b9fb44f8_8 (List.replicate 6 .no) = .clear := by decide
example : check_5b40b9fb44f8_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_5b40b9fb44f8_8 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文
第十三条　渔业船员在船工作期间，应当符合下列要求：
（一）携带渔业船员证书；
（二）掌握船舶的适航状况和航线的通航保障情况，以及有关航区气象、海况等必要的信息；
（三）遵守船舶的管理制度和值班规定，按照水上交通安全的操作规则操纵、控制和管理船舶，如实填写有关船舶法定文书，不得隐匿、篡改或者销毁有关船舶法定证书、文书；
（四）参加船舶应急训练、演练，按照船舶应急部署的要求，落实各项应急预防措施；
（五）遵守船舶报告制度，发现或者发生险情、事故、保安事件或者影响航行安全的情况，应当及时报告；
（六）在不严重危及自身安全的情况下，尽力救助遇险人员；
（七）不得利用船舶私载旅客、货物，不得携带违禁物品。
分项义务 · 「渔业船员在船工作期间，应当符合下列要求：」
-/
def check_5b40b9fb44f8_13 := review .obligation 7
theorem rule_5b40b9fb44f8_13 (xs : List Item) :
    check_5b40b9fb44f8_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5b40b9fb44f8_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5b40b9fb44f8_13 (List.replicate 7 .yes) = .clear := by decide
example : check_5b40b9fb44f8_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_5b40b9fb44f8_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文
第二条　本省行政区域内消防及其相关应急救援工作，适用本条例。
地域和事项 · 「本省行政区域内消防及其相关应急救援工作，适用本条例。」
-/
def domain_7de84bb45287_2 : Domain := ⟨"辽宁省", "", "消防及其相关应急救援工作", false⟩
def check_7de84bb45287_2 := route domain_7de84bb45287_2
theorem rule_7de84bb45287_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7de84bb45287_2 p c fact other = .included ↔ territory domain_7de84bb45287_2 p c ∧
    fact domain_7de84bb45287_2.subject = .yes ∧ (domain_7de84bb45287_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7de84bb45287_2 p c fact other
example : check_7de84bb45287_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_7de84bb45287_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7de84bb45287_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文
第三条　本条例适用于本省行政区域内涉案物品的估价管理。
地域和事项 · 「本条例适用于本省行政区域内涉案物品的估价管理。」
-/
def domain_a171c15d6162_3 : Domain := ⟨"辽宁省", "", "涉案物品的估价管理", false⟩
def check_a171c15d6162_3 := route domain_a171c15d6162_3
theorem rule_a171c15d6162_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a171c15d6162_3 p c fact other = .included ↔ territory domain_a171c15d6162_3 p c ∧
    fact domain_a171c15d6162_3.subject = .yes ∧ (domain_a171c15d6162_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_a171c15d6162_3 p c fact other
example : check_a171c15d6162_3 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_a171c15d6162_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a171c15d6162_3 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文
第二条　本条例适用于本省行政区域内的煤矿安全生产及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的煤矿安全生产及其监督管理活动。」
-/
def domain_80cae21d12f7_2 : Domain := ⟨"辽宁省", "", "的煤矿安全生产及其监督管理活动", false⟩
def check_80cae21d12f7_2 := route domain_80cae21d12f7_2
theorem rule_80cae21d12f7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80cae21d12f7_2 p c fact other = .included ↔ territory domain_80cae21d12f7_2 p c ∧
    fact domain_80cae21d12f7_2.subject = .yes ∧ (domain_80cae21d12f7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80cae21d12f7_2 p c fact other
example : check_80cae21d12f7_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_80cae21d12f7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80cae21d12f7_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文
第十一条　煤矿企业开采，应当遵守下列规定：
（一）采掘作业应当按照规定编制作业规程，并按照作业规程的规定管理顶帮，采掘作业通过地质破碎带或者其他顶帮破碎地点时，应当加强支护；
（二）对机电设备及其防护装置应当定期检查、维修，并建立技术档案，保证使用安全；
（三）作业场所空气中的有毒有害物质的浓度，不得超过国家标准或者行业标准，并按照国家规定定期检测；
（四）露天采剥作业，应当按照设计规定，控制采剥工作面的阶段高度、宽度、边坡角和最终边坡角；采剥作业和排土作业，不得对深部或者邻近井巷造成危害；
（五）煤矿企业应当严格执行瓦斯检查制度，任何人不得携带烟草和点火物品下井；
（六）有瓦斯突出和冲击地压、在需要保护的建筑物、构筑物、铁路、水体下面以及在地温异常地区开采的，应当按照规定编制专门设计文件；
（七）有自然发火可能性的矿井，应当采取防火灌浆或者其他有效的综合预防自然发火的措施；
（八）井下风量、风质、风速和作业环境的气候，应当符合煤矿安全规程的规定；
（九）对地面、井下产生粉尘的作业，应当采取综合防尘措施，控制粉尘危害；井下风动凿岩，禁止干打眼；
（十）法律、法规、规章和煤矿安全规程要求遵守的其他开采规定。
分项义务 · 「煤矿企业开采，应当遵守下列规定：」
-/
def check_80cae21d12f7_11 := review .obligation 10
theorem rule_80cae21d12f7_11 (xs : List Item) :
    check_80cae21d12f7_11 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_80cae21d12f7_11 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_80cae21d12f7_11 (List.replicate 10 .yes) = .clear := by decide
example : check_80cae21d12f7_11 (List.replicate 10 .unknown) = .pending := by decide
example : check_80cae21d12f7_11 (List.replicate 9 .no) = .wrongCount := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第二条　本条例适用于本省行政区域内物业管理及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内物业管理及其监督管理活动。」
-/
def domain_c717c743a0b1_2 : Domain := ⟨"辽宁省", "", "物业管理及其监督管理活动", false⟩
def check_c717c743a0b1_2 := route domain_c717c743a0b1_2
theorem rule_c717c743a0b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c717c743a0b1_2 p c fact other = .included ↔ territory domain_c717c743a0b1_2 p c ∧
    fact domain_c717c743a0b1_2.subject = .yes ∧ (domain_c717c743a0b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c717c743a0b1_2 p c fact other
example : check_c717c743a0b1_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_c717c743a0b1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c717c743a0b1_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第二十六条　业主大会定期会议由业主委员会按照业主大会议事规则的规定组织召开。有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：
（一）业主委员会半数以上委员或者百分之二十以上业主提议的；
（二）需要提前解除物业服务合同或者重新选聘物业服务企业的；
（三）发生重大事故或者紧急事件需要及时处理的；
（四）管理规约、业主大会议事规则规定的其他情形。
业主委员会不履行组织召开业主大会会议义务的，街道办事处或者乡镇人民政府应当责令业主委员会三十日内组织召开；业主委员会逾期仍不组织召开的，由街道办事处或者乡镇人民政府组织召开。
列举情形之一 · 「有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：」
-/
def check_c717c743a0b1_26 := review .alternative 4
theorem rule_c717c743a0b1_26 (xs : List Item) :
    check_c717c743a0b1_26 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_c717c743a0b1_26 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_c717c743a0b1_26 (List.replicate 4 .no) = .clear := by decide
example : check_c717c743a0b1_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_c717c743a0b1_26 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第三十四条　业主委员会履行下列职责：
（一）执行业主大会的决定和决议，维护业主合法权益；
（二）召集业主大会会议，报告物业管理实施情况；
（三）代表业主与业主大会选聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督和支持物业服务企业履行物业服务合同；
（五）监督管理规约的实施；
（六）督促业主按时支付物业服务费及其他相关费用；
（七）组织和监督住宅专项维修资金的筹集和使用；
（八）调解业主之间、物业服务企业与业主之间因物业使用、维护和管理产生的纠纷；
（九）业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_c717c743a0b1_34 := review .obligation 9
theorem rule_c717c743a0b1_34 (xs : List Item) :
    check_c717c743a0b1_34 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_c717c743a0b1_34 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_c717c743a0b1_34 (List.replicate 9 .yes) = .clear := by decide
example : check_c717c743a0b1_34 (List.replicate 9 .unknown) = .pending := by decide
example : check_c717c743a0b1_34 (List.replicate 8 .no) = .wrongCount := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第三十七条　业主委员会委员不得有下列行为：
（一）拒绝或者放弃履行委员职责；
（二）挪用、侵占业主共有财产；
（三）利用职务之便接受减免物业服务费、停车费等相关物业费用，以及索取、非法收受建设单位、物业服务企业或者有利害关系业主提供的利益、报酬；
（四）打击、报复、诽谤、陷害有关投诉、举报人；
（五）泄露业主信息或者将业主信息用于与物业服务无关的活动；
（六）其他损害业主共同利益或者可能影响其公正履行职责的行为。
业主委员会委员违反前款规定的，街道办事处或者乡镇人民政府调查核实后，责令其暂停履行职责，由业主大会决定终止其委员资格。
分项禁止 · 「业主委员会委员不得有下列行为：」
-/
def check_c717c743a0b1_37 := review .prohibition 6
theorem rule_c717c743a0b1_37 (xs : List Item) :
    check_c717c743a0b1_37 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_c717c743a0b1_37 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_c717c743a0b1_37 (List.replicate 6 .no) = .clear := by decide
example : check_c717c743a0b1_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_c717c743a0b1_37 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第七十一条　物业管理区域内禁止下列行为：
（一）装修过程中擅自变动房屋建筑主体和承重结构；
（二）侵占、损坏物业的共用部位、共用设施设备；
（三）违法搭建建筑物、构筑物；
（四）擅自改变建筑物及其附属设施用途；
（五）擅自改变房屋外观；
（六）违反规定在建筑物、构筑物上涂写、刻画或者悬挂、张贴宣传品；
（七）堆放易燃、易爆、剧毒或者含有放射性物质的物品，排放有毒、有害物质或者发出超过规定标准的噪音；
（八）侵占、损坏公共绿地及其附属设施；
（九）违反规定倾倒垃圾、污水和杂物，焚烧垃圾；
（十）违反规定停放车辆；
（十一）违反规定摆摊设点、占道经营；
（十二）违反规定饲养宠物、家畜家禽；
（十三）违反规定种植果树、蔬菜；
（十四）法律、法规和管理规约禁止的其他行为。
违反前款规定的，业主委员会、物业服务企业应当制止。制止无效的，物业服务企业、业主委员会应当及时报告城市综合执法等有关行政主管部门。有关行政主管部门在接到报告后，应当依法予以处理。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_c717c743a0b1_71 := review .prohibition 14
theorem rule_c717c743a0b1_71 (xs : List Item) :
    check_c717c743a0b1_71 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_c717c743a0b1_71 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_c717c743a0b1_71 (List.replicate 14 .no) = .clear := by decide
example : check_c717c743a0b1_71 (List.replicate 14 .unknown) = .pending := by decide
example : check_c717c743a0b1_71 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文
第二条　在本省行政区域内从事集中式供水、二次供水和涉及生活饮用水卫生安全的产品生产经营及其相关活动，适用本条例。
地域和事项 · 「在本省行政区域内从事集中式供水、二次供水和涉及生活饮用水卫生安全的产品生产经营及其相关活动，适用本条例。」
-/
def domain_cbdfd8f27e8b_2 : Domain := ⟨"辽宁省", "", "从事集中式供水、二次供水和涉及生活饮用水卫生安全的产品生产经营及其相关活动", false⟩
def check_cbdfd8f27e8b_2 := route domain_cbdfd8f27e8b_2
theorem rule_cbdfd8f27e8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cbdfd8f27e8b_2 p c fact other = .included ↔ territory domain_cbdfd8f27e8b_2 p c ∧
    fact domain_cbdfd8f27e8b_2.subject = .yes ∧ (domain_cbdfd8f27e8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cbdfd8f27e8b_2 p c fact other
example : check_cbdfd8f27e8b_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_cbdfd8f27e8b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cbdfd8f27e8b_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文
第二条　本条例适用于本省行政区域内电力设施的保护。
本条例所称电力设施，是指发电设施、变电设施、电力线路设施、电力专用通信设施、电力交易设施及其有关辅助设施。
地域和事项 · 「本条例适用于本省行政区域内电力设施的保护。」
-/
def domain_28c7987d7db7_2 : Domain := ⟨"辽宁省", "", "电力设施的保护", false⟩
def check_28c7987d7db7_2 := route domain_28c7987d7db7_2
theorem rule_28c7987d7db7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28c7987d7db7_2 p c fact other = .included ↔ territory domain_28c7987d7db7_2 p c ∧
    fact domain_28c7987d7db7_2.subject = .yes ∧ (domain_28c7987d7db7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28c7987d7db7_2 p c fact other
example : check_28c7987d7db7_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_28c7987d7db7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28c7987d7db7_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文
第二十四条　任何单位和个人不得从事下列危害电力设施建设的行为：
（一）非法侵占依法划拨、征收的电力设施建设用地；
（二）涂改、移动、损害、拔除电力设施建设的测量标桩和标记；
（三）破坏、封堵用于电力设施建设的铁路、公路、航道、水域、堤坝、桥梁、码头，截断用于电力设施建设的水源、电源、气源，或者阻碍用于电力设施建设的车辆、机械设备、器材进出施工现场；
（四）破坏用于电力设施建设的车辆、机械、设备和器材；
（五）法律、法规规定的其他行为。
分项禁止 · 「任何单位和个人不得从事下列危害电力设施建设的行为：」
-/
def check_28c7987d7db7_24 := review .prohibition 5
theorem rule_28c7987d7db7_24 (xs : List Item) :
    check_28c7987d7db7_24 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_28c7987d7db7_24 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_28c7987d7db7_24 (List.replicate 5 .no) = .clear := by decide
example : check_28c7987d7db7_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_28c7987d7db7_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文
第二十六条　在电力线路保护区外进行可能危及架空电力线路、杆塔、拉线安全的取土、堆物、打桩、钻探、挖掘等作业的，应当遵守下列规定：
（一）预留电力设施维护、检修和事故抢修人员、车辆通行道路；
（二）可能导致杆塔、拉线基础不稳定的，应当修筑符合技术标准或者安全要求的防护加固设施；
（三）不得损害电力设施接地装置或者改变其埋设深度。
分项义务 · 「在电力线路保护区外进行可能危及架空电力线路、杆塔、拉线安全的取土、堆物、打桩、钻探、挖掘等作业的，应当遵守下列规定：」
-/
def check_28c7987d7db7_26 := review .obligation 3
theorem rule_28c7987d7db7_26 (xs : List Item) :
    check_28c7987d7db7_26 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_28c7987d7db7_26 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_28c7987d7db7_26 (List.replicate 3 .yes) = .clear := by decide
example : check_28c7987d7db7_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_28c7987d7db7_26 (List.replicate 2 .no) = .wrongCount := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第十三条　电梯制造单位应当保证电梯质量、安全性能和能效指标符合法律、法规、安全技术规范和国家相关标准，并履行下列职责：
（一）提供安全技术规范要求的设计文件、产品质量合格证明、安装及使用维护保养说明、监督检验证明等相关技术资料和文件；
（二）建立电梯整机、重要零部件验收和溯源制度，并及时向电梯安全管理服务平台上传数据；
（三）保障电梯零部件的供应，提供电梯安全运行和故障处理的技术指导，协助开展应急救援等专业技能培训；
（四）履行保修期限内的保修义务，不得以保修代替日常维护保养；
（五）不得设置技术障碍，影响电梯正常运行和维护保养；
（六）因生产原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，及时告知电梯使用单位，并向市场监督管理部门报告。
电梯零部件制造单位生产的零部件应当符合有关法律、法规、安全技术规范和相关标准。
分项义务 · 「电梯制造单位应当保证电梯质量、安全性能和能效指标符合法律、法规、安全技术规范和国家相关标准，并履行下列职责：」
-/
def check_e5f1bc90fe6c_13 := review .obligation 6
theorem rule_e5f1bc90fe6c_13 (xs : List Item) :
    check_e5f1bc90fe6c_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e5f1bc90fe6c_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e5f1bc90fe6c_13 (List.replicate 6 .yes) = .clear := by decide
example : check_e5f1bc90fe6c_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_e5f1bc90fe6c_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第二十五条　在用电梯有下列情形之一的，电梯使用单位可以进行电梯安全评估并公示评估结论：
（一）使用期限超过十五年的；
（二）设备需要更换、移装、改造、大修的；
（三）电梯故障率高，影响电梯正常运行的；
（四）电梯发生事故后，需要确认的；
（五）重大自然灾害发生，造成设备损坏的；
（六）其他需要进行安全评估的。
电梯安全评估单位应当出具评估报告，并对评估结论负责。对存在严重事故隐患的电梯，应当向电梯所在地市场监督管理部门书面报告。
列举情形之一 · 「在用电梯有下列情形之一的，电梯使用单位可以进行电梯安全评估并公示评估结论：」
-/
def check_e5f1bc90fe6c_25 := review .alternative 6
theorem rule_e5f1bc90fe6c_25 (xs : List Item) :
    check_e5f1bc90fe6c_25 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_e5f1bc90fe6c_25 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_e5f1bc90fe6c_25 (List.replicate 6 .no) = .clear := by decide
example : check_e5f1bc90fe6c_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_e5f1bc90fe6c_25 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第二条　本条例适用于本省行政区域内人工饲养的猪、牛、羊、鸡的屠宰及其监督管理。
本条例所称畜禽产品是指畜禽屠宰后未经加工的胴体、肉、脂、脏器、血液、骨、头、蹄（爪）、皮等。
地域和事项 · 「本条例适用于本省行政区域内人工饲养的猪、牛、羊、鸡的屠宰及其监督管理。」
-/
def domain_c7178334f4ab_2 : Domain := ⟨"辽宁省", "", "人工饲养的猪、牛、羊、鸡的屠宰及其监督管理", false⟩
def check_c7178334f4ab_2 := route domain_c7178334f4ab_2
theorem rule_c7178334f4ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c7178334f4ab_2 p c fact other = .included ↔ territory domain_c7178334f4ab_2 p c ∧
    fact domain_c7178334f4ab_2.subject = .yes ∧ (domain_c7178334f4ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c7178334f4ab_2 p c fact other
example : check_c7178334f4ab_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_c7178334f4ab_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c7178334f4ab_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第二十五条　运输畜禽产品应当符合下列条件：
（一）畜禽产品具有动物产品检疫、检验合格证明和检疫、检验标志；
（二）使用符合国家卫生要求的专用的密闭运载工具；
（三）运输有温度要求的畜禽产品应当使用专用的冷藏车或者保温车；
（四）畜类片鲜肉应当吊挂运输；
（五）畜类分割产品和禽类产品应当使用专用容器或者专用包装。
运输小型畜禽定点屠宰点的畜禽产品，应当符合卫生要求，不得敞运，防止肉品污染。
分项义务 · 「运输畜禽产品应当符合下列条件：」
-/
def check_c7178334f4ab_25 := review .obligation 5
theorem rule_c7178334f4ab_25 (xs : List Item) :
    check_c7178334f4ab_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c7178334f4ab_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c7178334f4ab_25 (List.replicate 5 .yes) = .clear := by decide
example : check_c7178334f4ab_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_c7178334f4ab_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文
第四条　矛盾纠纷多元预防化解工作，应当遵循下列原则：
（一）遵守法律法规，尊重公序良俗；
（二）尊重当事人依法选择矛盾纠纷化解途径的意愿；
（三）预防为主，调解优先；
（四）便民利民，公平公正；
（五）属地管理分级负责，谁主管谁负责；
（六）协调联动，综合施策。
分项义务 · 「矛盾纠纷多元预防化解工作，应当遵循下列原则：」
-/
def check_6eb7027b236e_4 := review .obligation 6
theorem rule_6eb7027b236e_4 (xs : List Item) :
    check_6eb7027b236e_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6eb7027b236e_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6eb7027b236e_4 (List.replicate 6 .yes) = .clear := by decide
example : check_6eb7027b236e_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_6eb7027b236e_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文
第二条　本省行政区域内知识产权保护相关活动，适用本条例。
地域和事项 · 「本省行政区域内知识产权保护相关活动，适用本条例。」
-/
def domain_250f920bf3a6_2 : Domain := ⟨"辽宁省", "", "知识产权保护相关活动", false⟩
def check_250f920bf3a6_2 := route domain_250f920bf3a6_2
theorem rule_250f920bf3a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_250f920bf3a6_2 p c fact other = .included ↔ territory domain_250f920bf3a6_2 p c ∧
    fact domain_250f920bf3a6_2.subject = .yes ∧ (domain_250f920bf3a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_250f920bf3a6_2 p c fact other
example : check_250f920bf3a6_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_250f920bf3a6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_250f920bf3a6_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文
第二条　本条例适用于本省行政区域内开展矿山综合治理活动。
地域和事项 · 「本条例适用于本省行政区域内开展矿山综合治理活动。」
-/
def domain_df5549b40c7b_2 : Domain := ⟨"辽宁省", "", "开展矿山综合治理活动", false⟩
def check_df5549b40c7b_2 := route domain_df5549b40c7b_2
theorem rule_df5549b40c7b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_df5549b40c7b_2 p c fact other = .included ↔ territory domain_df5549b40c7b_2 p c ∧
    fact domain_df5549b40c7b_2.subject = .yes ∧ (domain_df5549b40c7b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_df5549b40c7b_2 p c fact other
example : check_df5549b40c7b_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_df5549b40c7b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_df5549b40c7b_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文
第二条　本条例适用于本省行政区域内社会信用信息管理、信用监管、信用主体权益保护、信用服务业发展、信用生态建设等活动。
地域和事项 · 「本条例适用于本省行政区域内社会信用信息管理、信用监管、信用主体权益保护、信用服务业发展、信用生态建设等活动。」
-/
def domain_3605e77d032a_2 : Domain := ⟨"辽宁省", "", "社会信用信息管理、信用监管、信用主体权益保护、信用服务业发展、信用生态建设等活动", false⟩
def check_3605e77d032a_2 := route domain_3605e77d032a_2
theorem rule_3605e77d032a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3605e77d032a_2 p c fact other = .included ↔ territory domain_3605e77d032a_2 p c ∧
    fact domain_3605e77d032a_2.subject = .yes ∧ (domain_3605e77d032a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3605e77d032a_2 p c fact other
example : check_3605e77d032a_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_3605e77d032a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3605e77d032a_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文
第五条　省、市、县（含县级市、区，下同）应当建立社会信用建设工作联席会议机制，统筹推进本行政区域内社会信用建设工作。社会信用建设工作联席会议依法履行下列职责：
（一）组织贯彻落实社会信用体系建设的决策部署；
（二）推进信用建设领域改革创新，指导解决突出问题；
（三）完善和强化失信联合惩戒机制；
（四）加强政务、司法等重点领域信用建设；
（五）提升信用信息平台一体化建设水平；
（六）研究决定社会信用体系建设中的其他重大事项。
分项义务 · 「社会信用建设工作联席会议依法履行下列职责：」
-/
def check_3605e77d032a_5 := review .obligation 6
theorem rule_3605e77d032a_5 (xs : List Item) :
    check_3605e77d032a_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3605e77d032a_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3605e77d032a_5 (List.replicate 6 .yes) = .clear := by decide
example : check_3605e77d032a_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_3605e77d032a_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文
第六条　省、市、县应当确定社会信用主管部门，承担社会信用体系建设日常工作，依法履行下列职责：
（一）拟订和组织实施社会信用建设规划与年度计划；
（二）组织制定社会信用管理制度和标准规范；
（三）组织实施守信联合激励和失信联合惩戒措施；
（四）监督、考核有关部门和单位推进社会信用体系建设情况；
（五）指导协调有关部门和单位、行业开展信用建设，推动企业事业单位实施信用管理；
（六）推进公共信用信息系统建设，加强信用信息征集、发布和使用管理；
（七）培育发展信用服务业，依法开展信用服务机构登记管理，推动对信用服务机构及其从业人员加强指导和监督；
（八）组织协调诚信宣传、信用教育、信用管理和服务人才培训；
（九）法律、法规和规章规定的其他社会信用管理职责。
分项义务 · 「省、市、县应当确定社会信用主管部门，承担社会信用体系建设日常工作，依法履行下列职责：」
-/
def check_3605e77d032a_6 := review .obligation 9
theorem rule_3605e77d032a_6 (xs : List Item) :
    check_3605e77d032a_6 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_3605e77d032a_6 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_3605e77d032a_6 (List.replicate 9 .yes) = .clear := by decide
example : check_3605e77d032a_6 (List.replicate 9 .unknown) = .pending := by decide
example : check_3605e77d032a_6 (List.replicate 8 .no) = .wrongCount := by decide

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文
第七条　有关部门和单位应当加强本行业、本领域的信用管理，依法履行下列职责：
（一）落实社会信用建设工作联席会议和社会信用主管部门交办的社会信用建设工作任务，主动接受其监督；
（二）制定行业、领域信用管理制度；
（三）记录、归集、共享和公开公共信用信息；
（四）认定信用主体信用状况；
（五）对信用主体实行分级分类监督管理；
（六）实施守信激励和失信惩戒措施；
（七）办理异议处理、信用修复；
（八）法律、法规和规章规定的其他社会信用管理职责。
分项义务 · 「有关部门和单位应当加强本行业、本领域的信用管理，依法履行下列职责：」
-/
def check_3605e77d032a_7 := review .obligation 8
theorem rule_3605e77d032a_7 (xs : List Item) :
    check_3605e77d032a_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3605e77d032a_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3605e77d032a_7 (List.replicate 8 .yes) = .clear := by decide
example : check_3605e77d032a_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_3605e77d032a_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文
第二条　本省行政区域内的禁毒工作，适用本条例。
地域和事项 · 「本省行政区域内的禁毒工作，适用本条例。」
-/
def domain_cb6b65fc9be5_2 : Domain := ⟨"辽宁省", "", "的禁毒工作", false⟩
def check_cb6b65fc9be5_2 := route domain_cb6b65fc9be5_2
theorem rule_cb6b65fc9be5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cb6b65fc9be5_2 p c fact other = .included ↔ territory domain_cb6b65fc9be5_2 p c ∧
    fact domain_cb6b65fc9be5_2.subject = .yes ∧ (domain_cb6b65fc9be5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cb6b65fc9be5_2 p c fact other
example : check_cb6b65fc9be5_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_cb6b65fc9be5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cb6b65fc9be5_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文
第二十六条　乡镇人民政府、街道办事处依法开展社区戒毒、社区康复工作，履行下列职责：
（一）制定社区戒毒、社区康复人员的帮教和戒毒计划；
（二）掌握社区戒毒、社区康复人员的动态，督促其履行社区戒毒、社区康复协议；
（三）对社区戒毒、社区康复人员进行禁毒知识教育、法治宣传教育、劝导和心理辅导，帮扶社区戒毒、社区康复人员；
（四）协助公安机关对社区戒毒、社区康复人员进行检测；
（五）其他社区戒毒、社区康复工作。
公安机关和司法行政、卫生健康、人力资源和社会保障等部门应当按照各自职责，对社区戒毒、社区康复工作进行指导和支持。
分项义务 · 「乡镇人民政府、街道办事处依法开展社区戒毒、社区康复工作，履行下列职责：」
-/
def check_cb6b65fc9be5_26 := review .obligation 5
theorem rule_cb6b65fc9be5_26 (xs : List Item) :
    check_cb6b65fc9be5_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cb6b65fc9be5_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cb6b65fc9be5_26 (List.replicate 5 .yes) = .clear := by decide
example : check_cb6b65fc9be5_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_cb6b65fc9be5_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文
第二条　本条例适用于本省行政区域内省、市、县（含县级市、区，下同）科学技术协会（以下简称科协）的组织建设、工作开展以及相关服务保障等活动。
地域和事项 · 「本条例适用于本省行政区域内省、市、县（含县级市、区，下同）科学技术协会（以下简称科协）的组织建设、工作开展以及相关服务保障等活动。」
-/
def domain_a273af02f0cb_2 : Domain := ⟨"辽宁省", "", "省、市、县（含县级市、区，下同）科学技术协会（以下简称科协）的组织建设、工作开展以及相关服务保障等活动", false⟩
def check_a273af02f0cb_2 := route domain_a273af02f0cb_2
theorem rule_a273af02f0cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a273af02f0cb_2 p c fact other = .included ↔ territory domain_a273af02f0cb_2 p c ∧
    fact domain_a273af02f0cb_2.subject = .yes ∧ (domain_a273af02f0cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a273af02f0cb_2 p c fact other
example : check_a273af02f0cb_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_a273af02f0cb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a273af02f0cb_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文
第二条　在本省行政区域内从事科技创新活动的，适用本条例。
地域和事项 · 「在本省行政区域内从事科技创新活动的，适用本条例。」
-/
def domain_7cb127f765c1_2 : Domain := ⟨"辽宁省", "", "从事科技创新活动的", false⟩
def check_7cb127f765c1_2 := route domain_7cb127f765c1_2
theorem rule_7cb127f765c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7cb127f765c1_2 p c fact other = .included ↔ territory domain_7cb127f765c1_2 p c ∧
    fact domain_7cb127f765c1_2.subject = .yes ∧ (domain_7cb127f765c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7cb127f765c1_2 p c fact other
example : check_7cb127f765c1_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_7cb127f765c1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7cb127f765c1_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文
第十七条　公共交通工具、公共场所和其他人员密集场所的经营或者管理使用单位，应当遵守下列规定：
（一）制定有效的安全管理制度，落实安全防范措施；
（二）配备应急广播、照明、消防设备和其他应急避险器材，注明使用方法；
（三）设置相应的报警装置和应急救援设备；
（四）设置符合要求且明显的安全标志、安全出口与疏散路线、通道；
（五）在可能出现危险处设置明显警示标志，对可能出现的危险作出说明提示，告知预防和紧急自救方法；
（六）有关员工掌握应急预案内容，熟练使用配备的应急设备、器材，了解本岗位的应急救援职责和方法。
分项义务 · 「公共交通工具、公共场所和其他人员密集场所的经营或者管理使用单位，应当遵守下列规定：」
-/
def check_d8ce8b1f2201_17 := review .obligation 6
theorem rule_d8ce8b1f2201_17 (xs : List Item) :
    check_d8ce8b1f2201_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d8ce8b1f2201_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d8ce8b1f2201_17 (List.replicate 6 .yes) = .clear := by decide
example : check_d8ce8b1f2201_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_d8ce8b1f2201_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文
第二条　本条例适用于本省行政区域内从事与绿色建筑相关的规划、建设、运营、改造以及对绿色建筑活动的监督管理和引导激励等活动。
地域和事项 · 「本条例适用于本省行政区域内从事与绿色建筑相关的规划、建设、运营、改造以及对绿色建筑活动的监督管理和引导激励等活动。」
-/
def domain_bed2fa4b6c06_2 : Domain := ⟨"辽宁省", "", "从事与绿色建筑相关的规划、建设、运营、改造以及对绿色建筑活动的监督管理和引导激励等活动", false⟩
def check_bed2fa4b6c06_2 := route domain_bed2fa4b6c06_2
theorem rule_bed2fa4b6c06_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bed2fa4b6c06_2 p c fact other = .included ↔ territory domain_bed2fa4b6c06_2 p c ∧
    fact domain_bed2fa4b6c06_2.subject = .yes ∧ (domain_bed2fa4b6c06_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bed2fa4b6c06_2 p c fact other
example : check_bed2fa4b6c06_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_bed2fa4b6c06_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bed2fa4b6c06_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文
第二十条　绿色建筑的运营应当符合下列要求：
（一）节能、节水、室内外环境维护等管理制度完备；
（二）节能、节水和建筑用能、用水分项计量及数据采集传输装置等设施设备运行正常；
（三）供暖、通风、空调、照明、电梯等设备的自动监控系统运行正常，记录完整；
（四）运行过程中产生的废气、污水等污染物达标排放；
（五）生活垃圾分类收集，垃圾收集容器设置规范；
（六）法律、法规规定的其他要求。
分项义务 · 「绿色建筑的运营应当符合下列要求：」
-/
def check_bed2fa4b6c06_20 := review .obligation 6
theorem rule_bed2fa4b6c06_20 (xs : List Item) :
    check_bed2fa4b6c06_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bed2fa4b6c06_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bed2fa4b6c06_20 (List.replicate 6 .yes) = .clear := by decide
example : check_bed2fa4b6c06_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_bed2fa4b6c06_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文
第二条　本省行政区域内老年人权益保障以及相关工作，适用本条例。
地域和事项 · 「本省行政区域内老年人权益保障以及相关工作，适用本条例。」
-/
def domain_02b3454c6206_2 : Domain := ⟨"辽宁省", "", "老年人权益保障以及相关工作", false⟩
def check_02b3454c6206_2 := route domain_02b3454c6206_2
theorem rule_02b3454c6206_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_02b3454c6206_2 p c fact other = .included ↔ territory domain_02b3454c6206_2 p c ∧
    fact domain_02b3454c6206_2.subject = .yes ∧ (domain_02b3454c6206_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_02b3454c6206_2 p c fact other
example : check_02b3454c6206_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_02b3454c6206_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_02b3454c6206_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文
第二条　本省行政区域内与企业、个体经济组织、民办非企业单位、国家机关、事业单位和社会团体等组织（以下统称用人单位）建立劳动关系的职工的劳动权益保障，适用本条例。
本条例所称职工劳动权益，是指职工与用人单位在劳动关系建立、存续、解除或者终止过程中，职工依法享有的权益。
地域和事项 · 「本省行政区域内与企业、个体经济组织、民办非企业单位、国家机关、事业单位和社会团体等组织（以下统称用人单位）建立劳动关系的职工的劳动权益保障，适用本条例。」
-/
def domain_8c9a21e0286c_2 : Domain := ⟨"辽宁省", "", "与企业、个体经济组织、民办非企业单位、国家机关、事业单位和社会团体等组织（以下统称用人单位）建立劳动关系的职工的劳动权益保障", false⟩
def check_8c9a21e0286c_2 := route domain_8c9a21e0286c_2
theorem rule_8c9a21e0286c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c9a21e0286c_2 p c fact other = .included ↔ territory domain_8c9a21e0286c_2 p c ∧
    fact domain_8c9a21e0286c_2.subject = .yes ∧ (domain_8c9a21e0286c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c9a21e0286c_2 p c fact other
example : check_8c9a21e0286c_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_8c9a21e0286c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c9a21e0286c_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文
第三条　在本省行政区域内，从事中介服务以及对中介服务实施监督管理，适用本条例。
地域和事项 · 「在本省行政区域内，从事中介服务以及对中介服务实施监督管理，适用本条例。」
-/
def domain_01a393f85d34_3 : Domain := ⟨"辽宁省", "", "，从事中介服务以及对中介服务实施监督管理", false⟩
def check_01a393f85d34_3 := route domain_01a393f85d34_3
theorem rule_01a393f85d34_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01a393f85d34_3 p c fact other = .included ↔ territory domain_01a393f85d34_3 p c ∧
    fact domain_01a393f85d34_3.subject = .yes ∧ (domain_01a393f85d34_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_01a393f85d34_3 p c fact other
example : check_01a393f85d34_3 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_01a393f85d34_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01a393f85d34_3 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文
第八条　开展计量检定必须符合下列要求：
（一）计量标准经计量行政部门考核合格并取得相应的资格证书；
（二）在限定的检定范围内；
（三）执行相应的计量检定规程；
（四）国家法定计量检定机构的计量检定人员和被授权单位执行检定、测试任务的人员，必须经考核合格。
分项义务 · 「开展计量检定必须符合下列要求：」
-/
def check_f7b27afeea21_8 := review .obligation 4
theorem rule_f7b27afeea21_8 (xs : List Item) :
    check_f7b27afeea21_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f7b27afeea21_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f7b27afeea21_8 (List.replicate 4 .yes) = .clear := by decide
example : check_f7b27afeea21_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_f7b27afeea21_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文
第二条　本条例适用于本省行政区域内货物运输车辆（以下简称货运车辆）超限超载的治理活动。
本条例所称超限超载，是指在公路上行驶的货运车辆，外廓尺寸、轴荷、质量超过国家标准规定的限值或者超过交通标志标明的限载、限高、限宽、限长的行为。
地域和事项 · 「本条例适用于本省行政区域内货物运输车辆（以下简称货运车辆）超限超载的治理活动。」
-/
def domain_1d06e046d1dc_2 : Domain := ⟨"辽宁省", "", "货物运输车辆（以下简称货运车辆）超限超载的治理活动", false⟩
def check_1d06e046d1dc_2 := route domain_1d06e046d1dc_2
theorem rule_1d06e046d1dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d06e046d1dc_2 p c fact other = .included ↔ territory domain_1d06e046d1dc_2 p c ∧
    fact domain_1d06e046d1dc_2.subject = .yes ∧ (domain_1d06e046d1dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d06e046d1dc_2 p c fact other
example : check_1d06e046d1dc_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_1d06e046d1dc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d06e046d1dc_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文
第十条　从事道路货物运输装载的经营者（以下简称货运源头单位）应当遵守下列规定：
（一）明确有关从业人员职责，建立并落实责任追究制度；
（二）对货物装载、开票、计重等从业人员进行培训；
（三）对货运车辆驾驶人出示的驾驶证、行驶证、车辆营运证和从业资格证进行登记；
（四）按照货运车辆装载要求合法装载，如实计重、开票、签发装载单；
（五）建立健全货运车辆装载的登记、统计制度，按照规定向道路运输管理机构报送相关信息；
（六）接受执法人员的监督检查，如实提供有关情况和资料。
分项义务 · 「从事道路货物运输装载的经营者（以下简称货运源头单位）应当遵守下列规定：」
-/
def check_1d06e046d1dc_10 := review .obligation 6
theorem rule_1d06e046d1dc_10 (xs : List Item) :
    check_1d06e046d1dc_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1d06e046d1dc_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1d06e046d1dc_10 (List.replicate 6 .yes) = .clear := by decide
example : check_1d06e046d1dc_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_1d06e046d1dc_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第二条　在本省行政区域内依法由公安机关交通管理部门实施的罚款处罚，适用本规定。
地域和事项 · 「在本省行政区域内依法由公安机关交通管理部门实施的罚款处罚，适用本规定。」
-/
def domain_f9cae2df8ec3_2 : Domain := ⟨"辽宁省", "", "依法由公安机关交通管理部门实施的罚款处罚", false⟩
def check_f9cae2df8ec3_2 := route domain_f9cae2df8ec3_2
theorem rule_f9cae2df8ec3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9cae2df8ec3_2 p c fact other = .included ↔ territory domain_f9cae2df8ec3_2 p c ∧
    fact domain_f9cae2df8ec3_2.subject = .yes ∧ (domain_f9cae2df8ec3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9cae2df8ec3_2 p c fact other
example : check_f9cae2df8ec3_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_f9cae2df8ec3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9cae2df8ec3_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第二十五条　驾驶机动车有下列情形之一的，处100元罚款：
（一）不按规定在相应车道行驶或者违反规定使用专用车道的；
（二）变更车道时影响正常行驶的机动车通行的；
（三）拖拉机驶入大中城市中心城区内的道路或者其他禁止通行的道路的；
（四）不按规定使用转向灯的；
（五）在禁止停放和临时停放机动车的地点停车，驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的；
（六）未放置有效的检验合格标志、保险标志的；
（七）遇有前方交叉路口交通堵塞、机动车停车排队等候或者缓慢行驶时，不按规定通行的；
（八）连续驾驶机动车超过4小时未停车休息或者停车休息时间少于20分钟的；
（九）在低能见度的情况下不按规定使用灯光信号的；
（十）在影响安全视距的路段以及超车或者遇有紧急情况时，不鸣喇叭示意的；
（十一）行经漫水路或者漫水桥时，未低速通过的；
（十二）学习驾驶中不按指定路线、时间上道路学习驾驶的；
（十三）实习期内驾驶公共汽车、营运客车，执行任务的警车、消防车、救护车、工程救险车，载有危险物品的机动车以及驾驶机动车牵引挂车的。
列举情形之一 · 「驾驶机动车有下列情形之一的，处100元罚款：」
-/
def check_f9cae2df8ec3_25 := review .alternative 13
theorem rule_f9cae2df8ec3_25 (xs : List Item) :
    check_f9cae2df8ec3_25 xs = .matched ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 13 xs
example : check_f9cae2df8ec3_25 (.yes :: List.replicate 12 .unknown) = .matched := by decide
example : check_f9cae2df8ec3_25 (List.replicate 13 .no) = .clear := by decide
example : check_f9cae2df8ec3_25 (List.replicate 13 .unknown) = .pending := by decide
example : check_f9cae2df8ec3_25 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文
第二十七条　客运经营者及其从业人员不得实施下列行为：
（一）客运班车擅自停班；
（二）包车运送零散旅客或者异地经营；
（三）出租汽车客运固定线路经营或者空车待租拒载、强行并客；
（四）旅游客车沿途揽客；
（五）超过车辆核定的载客人数载客；
（六）丢站甩客、绕行揽客和强行拉客；
（七）客运车辆违反规定装载货物；
（八）欺行霸市、干扰他人合法经营；
（九）法律、法规和国家规定禁止的其他行为。
分项禁止 · 「客运经营者及其从业人员不得实施下列行为：」
-/
def check_6d5bdf5144eb_27 := review .prohibition 9
theorem rule_6d5bdf5144eb_27 (xs : List Item) :
    check_6d5bdf5144eb_27 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_6d5bdf5144eb_27 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_6d5bdf5144eb_27 (List.replicate 9 .no) = .clear := by decide
example : check_6d5bdf5144eb_27 (List.replicate 9 .unknown) = .pending := by decide
example : check_6d5bdf5144eb_27 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文
第三十四条　车辆维修经营者不得实施下列行为：
（一）承修报废车辆；
（二）利用假劣配件修理车辆；
（三）违反国家和省关于二级维护的规定，漏项、减项作业；
（四）擅自改装机动车。
分项禁止 · 「车辆维修经营者不得实施下列行为：」
-/
def check_6d5bdf5144eb_34 := review .prohibition 4
theorem rule_6d5bdf5144eb_34 (xs : List Item) :
    check_6d5bdf5144eb_34 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_6d5bdf5144eb_34 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_6d5bdf5144eb_34 (List.replicate 4 .no) = .clear := by decide
example : check_6d5bdf5144eb_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_6d5bdf5144eb_34 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第二条　本省行政区域内邮政业的管理、建设、服务和保障，适用本条例。
地域和事项 · 「本省行政区域内邮政业的管理、建设、服务和保障，适用本条例。」
-/
def domain_d654b16c1caf_2 : Domain := ⟨"辽宁省", "", "邮政业的管理、建设、服务和保障", false⟩
def check_d654b16c1caf_2 := route domain_d654b16c1caf_2
theorem rule_d654b16c1caf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d654b16c1caf_2 p c fact other = .included ↔ territory domain_d654b16c1caf_2 p c ∧
    fact domain_d654b16c1caf_2.subject = .yes ∧ (domain_d654b16c1caf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d654b16c1caf_2 p c fact other
example : check_d654b16c1caf_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_d654b16c1caf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d654b16c1caf_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文
第二条　本省行政区域内从事与铁路安全管理相关的活动，适用本条例。
地域和事项 · 「本省行政区域内从事与铁路安全管理相关的活动，适用本条例。」
-/
def domain_6c13638bc8ac_2 : Domain := ⟨"辽宁省", "", "从事与铁路安全管理相关的活动", false⟩
def check_6c13638bc8ac_2 := route domain_6c13638bc8ac_2
theorem rule_6c13638bc8ac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c13638bc8ac_2 p c fact other = .included ↔ territory domain_6c13638bc8ac_2 p c ∧
    fact domain_6c13638bc8ac_2.subject = .yes ∧ (domain_6c13638bc8ac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c13638bc8ac_2 p c fact other
example : check_6c13638bc8ac_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_6c13638bc8ac_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c13638bc8ac_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文
第二条　在本省行政区域内从事土地沙化的预防、沙化土地的治理和开发利用活动，适用本条例。
本条例所称沙化土地，包括本省境内已经沙化的土地和具有明显沙化趋势的土地。
沙化土地的具体范围，由省人民政府依据国务院批准的全国防沙治沙规划确定，并向社会公布。
地域和事项 · 「在本省行政区域内从事土地沙化的预防、沙化土地的治理和开发利用活动，适用本条例。」
-/
def domain_d260a09f575a_2 : Domain := ⟨"辽宁省", "", "从事土地沙化的预防、沙化土地的治理和开发利用活动", false⟩
def check_d260a09f575a_2 := route domain_d260a09f575a_2
theorem rule_d260a09f575a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d260a09f575a_2 p c fact other = .included ↔ territory domain_d260a09f575a_2 p c ∧
    fact domain_d260a09f575a_2.subject = .yes ∧ (domain_d260a09f575a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d260a09f575a_2 p c fact other
example : check_d260a09f575a_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_d260a09f575a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d260a09f575a_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文
第二条　在本省行政区域内防范和处置金融风险，适用本条例。
地域和事项 · 「在本省行政区域内防范和处置金融风险，适用本条例。」
-/
def domain_319c27a2b260_2 : Domain := ⟨"辽宁省", "", "防范和处置金融风险", false⟩
def check_319c27a2b260_2 := route domain_319c27a2b260_2
theorem rule_319c27a2b260_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_319c27a2b260_2 p c fact other = .included ↔ territory domain_319c27a2b260_2 p c ∧
    fact domain_319c27a2b260_2.subject = .yes ∧ (domain_319c27a2b260_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_319c27a2b260_2 p c fact other
example : check_319c27a2b260_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_319c27a2b260_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_319c27a2b260_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文
第二条　在本省行政区域内从事防震减灾活动，适用本条例。
地域和事项 · 「在本省行政区域内从事防震减灾活动，适用本条例。」
-/
def domain_9b485d3d8e26_2 : Domain := ⟨"辽宁省", "", "从事防震减灾活动", false⟩
def check_9b485d3d8e26_2 := route domain_9b485d3d8e26_2
theorem rule_9b485d3d8e26_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9b485d3d8e26_2 p c fact other = .included ↔ territory domain_9b485d3d8e26_2 p c ∧
    fact domain_9b485d3d8e26_2.subject = .yes ∧ (domain_9b485d3d8e26_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9b485d3d8e26_2 p c fact other
example : check_9b485d3d8e26_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_9b485d3d8e26_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9b485d3d8e26_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文
第二条　在本省行政区域内从事非物质文化遗产保护活动，适用本条例。
地域和事项 · 「在本省行政区域内从事非物质文化遗产保护活动，适用本条例。」
-/
def domain_2465e5b3a339_2 : Domain := ⟨"辽宁省", "", "从事非物质文化遗产保护活动", false⟩
def check_2465e5b3a339_2 := route domain_2465e5b3a339_2
theorem rule_2465e5b3a339_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2465e5b3a339_2 p c fact other = .included ↔ territory domain_2465e5b3a339_2 p c ∧
    fact domain_2465e5b3a339_2.subject = .yes ∧ (domain_2465e5b3a339_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2465e5b3a339_2 p c fact other
example : check_2465e5b3a339_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_2465e5b3a339_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2465e5b3a339_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文
第九条　省、市、县人民政府可以将本级代表性项目名录中的项目，推荐列入上一级代表性项目名录。
推荐代表性项目的，应当提交下列材料：
（一）项目的名称、历史、现状和价值；
（二）传承范围和谱系、传承人的技艺水平、传承活动的社会影响；
（三）保护应当达到的目标、采取的措施以及管理制度；
（四）其他有助于说明项目的视听资料等材料。
分项义务 · 「推荐代表性项目的，应当提交下列材料：」
-/
def check_2465e5b3a339_9 := review .obligation 4
theorem rule_2465e5b3a339_9 (xs : List Item) :
    check_2465e5b3a339_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2465e5b3a339_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2465e5b3a339_9 (List.replicate 4 .yes) = .clear := by decide
example : check_2465e5b3a339_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_2465e5b3a339_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文
第十七条　非物质文化遗产代表性项目保护单位应当履行下列义务：
（一）收集项目的实物、资料，并进行登记、整理、建档；
（二）推荐项目代表性传承人；
（三）制定并实施项目保护计划，定期向文化主管部门报告；
（四）保护与项目相关的实物、资料和场所；
（五）开展项目的宣传、展示、展演活动以及理论研究、成果出版工作；
（六）为项目传承及其相关活动提供必要条件；
（七）其他与非物质文化遗产保护相关的义务。
文化主管部门应当每三年对本级代表性项目的保护情况进行一次评估。评估不合格的，责令限期整改；整改后仍不合格的，可以变更代表性项目保护单位；无法变更或者项目失传的，在名录中撤销该代表性项目。
分项义务 · 「非物质文化遗产代表性项目保护单位应当履行下列义务：」
-/
def check_2465e5b3a339_17 := review .obligation 7
theorem rule_2465e5b3a339_17 (xs : List Item) :
    check_2465e5b3a339_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2465e5b3a339_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2465e5b3a339_17 (List.replicate 7 .yes) = .clear := by decide
example : check_2465e5b3a339_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_2465e5b3a339_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文
第十九条　省、市、县人民代表大会举行会议期间，有关专门委员会应当根据各代表团的审查意见，并结合初步审查意见，对预算草案作进一步审查，向大会主席团提出关于总预算草案及上一年总预算执行情况的审查结果报告；县人民代表大会未设立有关专门委员会的，由常务委员会向大会主席团提出审查结果报告。审查结果报告经大会主席团通过后印发代表。
审查结果报告应当包括下列内容：
（一）上一年预算执行的基本情况以及存在的主要问题；
（二）对上一年预算执行和落实本级人民代表大会预算决议情况的评价；
（三）本年度预算草案的基本情况以及是否符合法律、法规的规定；
（四）完成预算草案的措施是否切实可行；
（五）对本级人民代表大会是否批准预算草案和预算报告提出建议；
（六）对执行年度预算、改进预算管理、提高预算绩效、加强预算监督等提出意见和建议；
（七）其他需要报告的内容。
省、市、县人民代表大会审议预算草案及其报告时，本级人民政府财政部门应当派人到会听取各代表团的意见和建议，回答代表的询问。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_1310e570443d_19 := review .obligation 7
theorem rule_1310e570443d_19 (xs : List Item) :
    check_1310e570443d_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1310e570443d_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1310e570443d_19 (List.replicate 7 .yes) = .clear := by decide
example : check_1310e570443d_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_1310e570443d_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文
第二十九条　省、市、县人民代表大会有关专门委员会向本级人民代表大会常务委员会提出关于预算调整方案的审查结果报告。
审查结果报告应当包括下列内容：
（一）预算调整的基本情况；
（二）预算调整方案是否符合法律、法规的规定；
（三）预算调整的事项是否可行；
（四）对本级人民代表大会常务委员会是否批准预算调整方案提出建议；
（五）对本级人民政府执行预算调整方案提出意见和建议；
（六）其他需要报告的内容。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_1310e570443d_29 := review .obligation 6
theorem rule_1310e570443d_29 (xs : List Item) :
    check_1310e570443d_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1310e570443d_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1310e570443d_29 (List.replicate 6 .yes) = .clear := by decide
example : check_1310e570443d_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_1310e570443d_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文
第三十四条　省、市、县人民代表大会有关专门委员会应当向本级人民代表大会常务委员会提出关于上一年度本级决算草案的审查结果报告。
审查结果报告应当包括下列内容：
（一）本级决算草案的基本情况；
（二）本级决算草案是否符合法律、法规的规定；
（三）对本级人民代表大会常务委员会是否批准决算提出建议；
（四）本级决算中存在的主要问题及改进意见和建议；
（五）其他需要报告的内容。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_1310e570443d_34 := review .obligation 5
theorem rule_1310e570443d_34 (xs : List Item) :
    check_1310e570443d_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1310e570443d_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1310e570443d_34 (List.replicate 5 .yes) = .clear := by decide
example : check_1310e570443d_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_1310e570443d_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第二条　本条例适用于本省行政区域内食品、食品添加剂以及食品相关产品的生产经营和安全管理，食品生产经营者使用食品添加剂、食品相关产品，食品的贮存和运输，以及食用农产品的销售、有关质量安全地方标准的制定和有关安全信息的公布等活动。
地域和事项 · 「本条例适用于本省行政区域内食品、食品添加剂以及食品相关产品的生产经营和安全管理，食品生产经营者使用食品添加剂、食品相关产品，食品的贮存和运输，以及食用农产品的销售、有关质量安全地方标准的制定和有关安全信息的公布等活动。」
-/
def domain_7eb974fe22eb_2 : Domain := ⟨"辽宁省", "", "食品、食品添加剂以及食品相关产品的生产经营和安全管理，食品生产经营者使用食品添加剂、食品相关产品，食品的贮存和运输，以及食用农产品的销售、有关质量安全地方标准的制定和有关安全信息的公布等活动", false⟩
def check_7eb974fe22eb_2 := route domain_7eb974fe22eb_2
theorem rule_7eb974fe22eb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7eb974fe22eb_2 p c fact other = .included ↔ territory domain_7eb974fe22eb_2 p c ∧
    fact domain_7eb974fe22eb_2.subject = .yes ∧ (domain_7eb974fe22eb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7eb974fe22eb_2 p c fact other
example : check_7eb974fe22eb_2 "辽宁省" "" (fun _ => .yes) .no = .included := by decide
example : check_7eb974fe22eb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7eb974fe22eb_2 "辽宁省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第三十一条　网络食品交易第三方平台提供者应当遵守下列规定：
（一）对入网食品经营者进行实名登记和实质性审查；
（二）与入网食品经营者签订食品安全协议，明确食品安全责任；
（三）建立入网食品经营者档案，记录入网食品经营者的基本情况、食品安全管理人员等信息；
（四）设置专门的网络食品安全管理机构或者指定专职食品安全管理人员，对平台上的食品经营行为以及信息进行检查和监测；
（五）按照规定记录、保存食品交易信息；
（六）督促入网餐饮服务提供者采取封签等方式对配送的食品进行封口；
（七）加强对食品安全管理人员和配送人员食品安全知识教育和培训；
（八）及时制止入网食品经营者食品安全违法行为，并向所在地县市场监督管理部门报告；对严重违法行为，还应当立即停止提供网络交易平台服务；
（九）建立食品安全投诉举报处理制度；
（十）法律、法规规定的其他要求。
分项义务 · 「网络食品交易第三方平台提供者应当遵守下列规定：」
-/
def check_7eb974fe22eb_31 := review .obligation 10
theorem rule_7eb974fe22eb_31 (xs : List Item) :
    check_7eb974fe22eb_31 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_7eb974fe22eb_31 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_7eb974fe22eb_31 (List.replicate 10 .yes) = .clear := by decide
example : check_7eb974fe22eb_31 (List.replicate 10 .unknown) = .pending := by decide
example : check_7eb974fe22eb_31 (List.replicate 9 .no) = .wrongCount := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第三十二条　网络销售散装食品的，应当遵守下列规定：
（一）使用安全、无毒、清洁的食品容器和包装材料，防止食品污染；
（二）使用一次性封口方式对食品进行封装，避免运送人员直接接触食品，确保运送过程中食品不受污染；
（三）在封装容器、材料或者随附凭证上标注封装时间、食品名称和数量、生产日期或者生产批号、保质期以及生产经营者名称、地址、联系方式等信息；
（四）销售具有保鲜、保温、冷藏或者冷冻等特殊要求食品的，应当采取保证食品安全的措施；
（五）法律、法规以及食品安全标准规定的其他要求。
网络销售食用农产品、食品添加剂的，应当符合前款第一项、第四项、第五项的规定；网络销售预包装食品的，应当符合前款第四项、第五项的规定。
分项义务 · 「网络销售散装食品的，应当遵守下列规定：」
-/
def check_7eb974fe22eb_32 := review .obligation 5
theorem rule_7eb974fe22eb_32 (xs : List Item) :
    check_7eb974fe22eb_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7eb974fe22eb_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7eb974fe22eb_32 (List.replicate 5 .yes) = .clear := by decide
example : check_7eb974fe22eb_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_7eb974fe22eb_32 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
