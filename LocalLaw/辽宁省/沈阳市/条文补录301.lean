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

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文
第二条　本市行政区域内实施义务教育及其管理，适用本条例。
地域和事项 · 「本市行政区域内实施义务教育及其管理，适用本条例。」
-/
def domain_2f77d31f0e78_2 : Domain := ⟨"辽宁省", "沈阳市", "实施义务教育及其管理", false⟩
def check_2f77d31f0e78_2 := route domain_2f77d31f0e78_2
theorem rule_2f77d31f0e78_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2f77d31f0e78_2 p c fact other = .included ↔ territory domain_2f77d31f0e78_2 p c ∧
    fact domain_2f77d31f0e78_2.subject = .yes ∧ (domain_2f77d31f0e78_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2f77d31f0e78_2 p c fact other
example : check_2f77d31f0e78_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_2f77d31f0e78_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2f77d31f0e78_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第三条　本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。
地域和事项 · 「本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。」
-/
def domain_6ea5e7686920_3 : Domain := ⟨"辽宁省", "沈阳市", "住房公积金的缴存、提取、使用、管理和监督", false⟩
def check_6ea5e7686920_3 := route domain_6ea5e7686920_3
theorem rule_6ea5e7686920_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ea5e7686920_3 p c fact other = .included ↔ territory domain_6ea5e7686920_3 p c ∧
    fact domain_6ea5e7686920_3.subject = .yes ∧ (domain_6ea5e7686920_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ea5e7686920_3 p c fact other
example : check_6ea5e7686920_3 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_6ea5e7686920_3 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ea5e7686920_3 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文
第三条　本条例适用于本市行政区域内公共体育设施的规划、建设、使用、服务、管理和维护。
地域和事项 · 「本条例适用于本市行政区域内公共体育设施的规划、建设、使用、服务、管理和维护。」
-/
def domain_e2642e249346_3 : Domain := ⟨"辽宁省", "沈阳市", "公共体育设施的规划、建设、使用、服务、管理和维护", false⟩
def check_e2642e249346_3 := route domain_e2642e249346_3
theorem rule_e2642e249346_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e2642e249346_3 p c fact other = .included ↔ territory domain_e2642e249346_3 p c ∧
    fact domain_e2642e249346_3.subject = .yes ∧ (domain_e2642e249346_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_e2642e249346_3 p c fact other
example : check_e2642e249346_3 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_e2642e249346_3 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e2642e249346_3 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第二条　本条例适用于本市行政区域内的国道、省道、县道、乡道和村道的公路路政管理。
地域和事项 · 「本条例适用于本市行政区域内的国道、省道、县道、乡道和村道的公路路政管理。」
-/
def domain_1dd93ce1ee1b_2 : Domain := ⟨"辽宁省", "沈阳市", "的国道、省道、县道、乡道和村道的公路路政管理", false⟩
def check_1dd93ce1ee1b_2 := route domain_1dd93ce1ee1b_2
theorem rule_1dd93ce1ee1b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1dd93ce1ee1b_2 p c fact other = .included ↔ territory domain_1dd93ce1ee1b_2 p c ∧
    fact domain_1dd93ce1ee1b_2.subject = .yes ∧ (domain_1dd93ce1ee1b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1dd93ce1ee1b_2 p c fact other
example : check_1dd93ce1ee1b_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_1dd93ce1ee1b_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1dd93ce1ee1b_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文
第十五条　再生资源回收站（点）应当符合下列要求：（一）有外场地的回收站设有围墙、顶棚等必要的遮挡和防扩散、防渗漏设施，室内回收站（点）有适当的集中、分拣、储存空间；（二）有保障及时清运的设备设施；（三）消防、卫生设施符合有关规定；（四）有健全的管理制度。
分项义务 · 「再生资源回收站（点）应当符合下列要求：」
-/
def check_66861cdfde92_15 := review .obligation 4
theorem rule_66861cdfde92_15 (xs : List Item) :
    check_66861cdfde92_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_66861cdfde92_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_66861cdfde92_15 (List.replicate 4 .yes) = .clear := by decide
example : check_66861cdfde92_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_66861cdfde92_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文
第十七条　再生资源集中分拣、处理场所应当符合下列要求：（一）有外墙围挡；（二）地面硬化，运输道路畅通；（三）再生资源分类储存，采取防扬撒、防渗漏等防止污染环境的措施；（四）定期进行消毒；（五）消防安全、卫生、防噪音设施齐全；（六）有健全的管理制度。
分项义务 · 「再生资源集中分拣、处理场所应当符合下列要求：」
-/
def check_66861cdfde92_17 := review .obligation 6
theorem rule_66861cdfde92_17 (xs : List Item) :
    check_66861cdfde92_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_66861cdfde92_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_66861cdfde92_17 (List.replicate 6 .yes) = .clear := by decide
example : check_66861cdfde92_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_66861cdfde92_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文
第二条　本市行政区域内农田水利设施的规划、建设、运行、维护等活动，适用本条例。
本条例所称农田水利设施，是指为防治农田旱、涝等灾害，改善农业生产条件，而建设的灌溉、排水等工程设施（以下称农田水利工程设施）以及为上述工程设施配套的建筑物、构筑物、机电设备、监测设备等相关设施。
地域和事项 · 「本市行政区域内农田水利设施的规划、建设、运行、维护等活动，适用本条例。」
-/
def domain_3bf5821a4a0a_2 : Domain := ⟨"辽宁省", "沈阳市", "农田水利设施的规划、建设、运行、维护等活动", false⟩
def check_3bf5821a4a0a_2 := route domain_3bf5821a4a0a_2
theorem rule_3bf5821a4a0a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3bf5821a4a0a_2 p c fact other = .included ↔ territory domain_3bf5821a4a0a_2 p c ∧
    fact domain_3bf5821a4a0a_2.subject = .yes ∧ (domain_3bf5821a4a0a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3bf5821a4a0a_2 p c fact other
example : check_3bf5821a4a0a_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_3bf5821a4a0a_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3bf5821a4a0a_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文
第二十五条　经调解双方当事人达成协议的，调解组织应当制作调解协议书。调解协议书应当载明下列事项：
（一）双方当事人的基本情况；
（二）争议的主要事实、双方争议的焦点；
（三）当事人达成调解协议的内容、履行方式、期限；
（四）双方约定的其他事项。
调解协议书由双方当事人签名或者盖章，经调解员签名并加盖调解组织印章后生效，对双方当事人具有约束力，当事人应当自觉履行。
调解协议书一式三份，当事人双方各执一份，调解组织留存一份。
分项义务 · 「调解协议书应当载明下列事项：」
-/
def check_e4657d5ccd5d_25 := review .obligation 4
theorem rule_e4657d5ccd5d_25 (xs : List Item) :
    check_e4657d5ccd5d_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e4657d5ccd5d_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e4657d5ccd5d_25 (List.replicate 4 .yes) = .clear := by decide
example : check_e4657d5ccd5d_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_e4657d5ccd5d_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文
第五条　在文物保护单位的保护范围内，不得进行下列行为：（一）擅自移动、刻画、涂污、损毁文物保护单位标志；（二）刻画、涂污、损坏不可移动文物；（三）损坏文物保护设施；（四）野炊和在设有禁止吸烟标志的区域内吸烟；（五）存放易燃易爆和其他危及文物安全的物品；（六）修建墓地和埋藏骨灰；（七）其他有损文物或者危及文物安全的行为。
分项禁止 · 「在文物保护单位的保护范围内，不得进行下列行为：」
-/
def check_37542dca459f_5 := review .prohibition 7
theorem rule_37542dca459f_5 (xs : List Item) :
    check_37542dca459f_5 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_37542dca459f_5 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_37542dca459f_5 (List.replicate 7 .no) = .clear := by decide
example : check_37542dca459f_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_37542dca459f_5 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文
第二条　本市行政区域内地铁的规划、建设、运营及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内地铁的规划、建设、运营及其监督管理，适用本条例。」
-/
def domain_7cf88e5d32b3_2 : Domain := ⟨"辽宁省", "沈阳市", "地铁的规划、建设、运营及其监督管理", false⟩
def check_7cf88e5d32b3_2 := route domain_7cf88e5d32b3_2
theorem rule_7cf88e5d32b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7cf88e5d32b3_2 p c fact other = .included ↔ territory domain_7cf88e5d32b3_2 p c ∧
    fact domain_7cf88e5d32b3_2.subject = .yes ∧ (domain_7cf88e5d32b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7cf88e5d32b3_2 p c fact other
example : check_7cf88e5d32b3_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_7cf88e5d32b3_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7cf88e5d32b3_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文
第三十九条　在城市、镇规划区内，未取得建设工程规划许可证进行建设，或者未按照建设工程规划许可证的规定进行建设的，由市城市管理行政执法部门责令停止建设；可以采取改正措施消除对规划实施影响的，限期改正，处以建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之五以上百分之十以下的罚款。有下列行为之一的，应当认为前款规定的无法采取改正措施消除影响的情形：（一）超过建设工程规划证确定的建筑面积（计算容积率部分）且超过合理误差范围的；（二）超过建设工程规划证确定的建筑高度且超过合理误差范围的；（三）侵占城市道路、消防通道、广场、公共绿地等公共设施、公共场所用地的；（四）在已竣工验收的建设工程用地范围内或者利用建设工程擅自新建、搭建建筑物、构筑物的；（五）建设工程规划许可证规定应当拆除但逾期未拆除的建筑物、构筑物；（六）其他无法采取改正措施消除影响的情形。本条第一款规定的违法收入按照该建设工程的销售平均单价或者市场评估单价与违法建设面积确定；建设工程造价有违法情形的单项工程造价确定，其中房屋建筑工程按照单体建筑物工程造价确定。
列举情形之一 · 「有下列行为之一的，应当认为前款规定的无法采取改正措施消除影响的情形：」
-/
def check_3b41a35a9a30_39 := review .alternative 6
theorem rule_3b41a35a9a30_39 (xs : List Item) :
    check_3b41a35a9a30_39 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_3b41a35a9a30_39 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_3b41a35a9a30_39 (List.replicate 6 .no) = .clear := by decide
example : check_3b41a35a9a30_39 (List.replicate 6 .unknown) = .pending := by decide
example : check_3b41a35a9a30_39 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第三条　本市行政区域内城市供水、使用城市供水、节约用水及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内城市供水、使用城市供水、节约用水及其监督管理活动，适用本条例。」
-/
def domain_f2d8f4d6441a_3 : Domain := ⟨"辽宁省", "沈阳市", "城市供水、使用城市供水、节约用水及其监督管理活动", false⟩
def check_f2d8f4d6441a_3 := route domain_f2d8f4d6441a_3
theorem rule_f2d8f4d6441a_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f2d8f4d6441a_3 p c fact other = .included ↔ territory domain_f2d8f4d6441a_3 p c ∧
    fact domain_f2d8f4d6441a_3.subject = .yes ∧ (domain_f2d8f4d6441a_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_f2d8f4d6441a_3 p c fact other
example : check_f2d8f4d6441a_3 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_f2d8f4d6441a_3 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f2d8f4d6441a_3 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第二条　本市行政区域内公共汽车客运的规划和建设、线路管理、运营管理及相关活动，适用本条例。
地域和事项 · 「本市行政区域内公共汽车客运的规划和建设、线路管理、运营管理及相关活动，适用本条例。」
-/
def domain_d2495461dbe2_2 : Domain := ⟨"辽宁省", "沈阳市", "公共汽车客运的规划和建设、线路管理、运营管理及相关活动", false⟩
def check_d2495461dbe2_2 := route domain_d2495461dbe2_2
theorem rule_d2495461dbe2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d2495461dbe2_2 p c fact other = .included ↔ territory domain_d2495461dbe2_2 p c ∧
    fact domain_d2495461dbe2_2.subject = .yes ∧ (domain_d2495461dbe2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d2495461dbe2_2 p c fact other
example : check_d2495461dbe2_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_d2495461dbe2_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d2495461dbe2_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第三十三条　公共汽车客运车辆应当符合下列条件：
（一）车容车貌符合有关规定；
（二）设置运营标志标识、配备运营设施；
（三）配置车辆视频监控设施和公共汽车客运智能指挥调度设备；
（四）配备符合标准的灭火器、安全锤、爆玻器等安全设备和救生设备；
（五）法律、法规规定的其他条件。
新增、更新公共汽车客运车辆应当使用新能源或者清洁能源车辆。
分项义务 · 「公共汽车客运车辆应当符合下列条件：」
-/
def check_d2495461dbe2_33 := review .obligation 5
theorem rule_d2495461dbe2_33 (xs : List Item) :
    check_d2495461dbe2_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d2495461dbe2_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d2495461dbe2_33 (List.replicate 5 .yes) = .clear := by decide
example : check_d2495461dbe2_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_d2495461dbe2_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第三十七条　公共汽车客运驾驶员应当具备下列条件：
（一）具有符合准驾车型的《机动车驾驶证》且实习期已满；
（二）未超过法定退休年龄；
（三）无职业禁忌症；
（四）法律、法规规定的其他条件。
从事公共汽车客运服务的驾驶员、乘务员、调度员经市或者县（市）公共交通管理机构考试合格，取得从业资格后方可上岗。
分项义务 · 「公共汽车客运驾驶员应当具备下列条件：」
-/
def check_d2495461dbe2_37 := review .obligation 4
theorem rule_d2495461dbe2_37 (xs : List Item) :
    check_d2495461dbe2_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d2495461dbe2_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d2495461dbe2_37 (List.replicate 4 .yes) = .clear := by decide
example : check_d2495461dbe2_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_d2495461dbe2_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第三十八条　公共汽车客运驾驶员、乘务员应当遵守下列规定：
（一）按照核定的收费标准收费；
（二）正确使用报站器，及时报清线路名称、行驶方向和停靠站名称；
（三）统一着装，规范服务，礼貌待客，为老、幼、病、残、孕乘客提供可能的帮助，向乘客提示安全注意事项；
（四）载客运营中不得有吸烟、聊天、使用手机等妨碍安全驾驶的行为；
（五）按照规定线路行驶，不得私自改道或者越站行驶；
（六）不得擅自停止车辆运营；
（七）按照运营方案正点运行；
（八）不得载客充加燃料；
（九）无正当理由不得拒载；
（十）其他有关运营服务的规定。
分项义务 · 「公共汽车客运驾驶员、乘务员应当遵守下列规定：」
-/
def check_d2495461dbe2_38 := review .obligation 10
theorem rule_d2495461dbe2_38 (xs : List Item) :
    check_d2495461dbe2_38 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_d2495461dbe2_38 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_d2495461dbe2_38 (List.replicate 10 .yes) = .clear := by decide
example : check_d2495461dbe2_38 (List.replicate 10 .unknown) = .pending := by decide
example : check_d2495461dbe2_38 (List.replicate 9 .no) = .wrongCount := by decide

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文
第二十七条　城市地下空间建设项目的建设单位应当履行下列义务：
（一）对地表及周边现有建（构）筑物、市政设施、人防工程、水利设施、古树名木、公共绿地等进行调查、记录；
（二）对相邻的合法建（构）筑物、附着物采取有效的安全防护措施，维护地表规划功能；
（三）制定应急预案并实行动态监测，发现险情时立即启动应急预案，并及时报告相关主管部门；
（四）法律、法规规定以及合同约定的其他义务。
分项义务 · 「城市地下空间建设项目的建设单位应当履行下列义务：」
-/
def check_bb6f50f8b131_27 := review .obligation 4
theorem rule_bb6f50f8b131_27 (xs : List Item) :
    check_bb6f50f8b131_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bb6f50f8b131_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bb6f50f8b131_27 (List.replicate 4 .yes) = .clear := by decide
example : check_bb6f50f8b131_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_bb6f50f8b131_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文
第三十一条　在城市地下空间范围内，任何单位或者个人不得实施下列行为：
（一）违法生产、储存、销售易燃易爆、放射性、腐蚀性等危险物品；
（二）违法排入废水、废气或者倾倒生活垃圾、建筑垃圾等废弃物；
（三）故意损毁城市地下空间设置的各类安全设施、设备；
（四）擅自改动城市地下空间建筑主体和承重结构；
（五）擅自改变城市地下空间建设项目的使用性质或者用途；
（六）法律、法规禁止的其他行为。
分项禁止 · 「在城市地下空间范围内，任何单位或者个人不得实施下列行为：」
-/
def check_bb6f50f8b131_31 := review .prohibition 6
theorem rule_bb6f50f8b131_31 (xs : List Item) :
    check_bb6f50f8b131_31 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_bb6f50f8b131_31 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_bb6f50f8b131_31 (List.replicate 6 .no) = .clear := by decide
example : check_bb6f50f8b131_31 (List.replicate 6 .unknown) = .pending := by decide
example : check_bb6f50f8b131_31 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第二十九条　收集和管理各类垃圾应当遵守下列规定：
（一）各类垃圾应当实行分类收集和管理；
（二）推行生活垃圾收集容器化，产生生活垃圾的单位和个人，应当到规定地点投放垃圾；
（三）医疗垃圾、工业固体废弃物，易燃易爆、有毒有害废弃物以及餐饮垃圾，应当单独收集、运输、处置，禁止混入生活垃圾；
（四）建设单位对建设施工中产生的建筑垃圾和工程渣土应当在施工现场范围内存放，不得裸露堆放，随时清运并按照规定的地点排放，在该建设工程竣工验收前，将所产生的建筑垃圾全部清除；
（五）鼓励废弃物的回收利用，推广先进技术，实现城市垃圾的减量化、资源化、无害化。
分项义务 · 「收集和管理各类垃圾应当遵守下列规定：」
-/
def check_2f130a0cf90e_29 := review .obligation 5
theorem rule_2f130a0cf90e_29 (xs : List Item) :
    check_2f130a0cf90e_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2f130a0cf90e_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2f130a0cf90e_29 (List.replicate 5 .yes) = .clear := by decide
example : check_2f130a0cf90e_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_2f130a0cf90e_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文
第二条　本市行政区域内城市建设档案（以下简称城建档案）的收集、整理、移交、接收、保护、利用以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内城市建设档案（以下简称城建档案）的收集、整理、移交、接收、保护、利用以及相关活动，适用本条例。」
-/
def domain_0567c9cbefc0_2 : Domain := ⟨"辽宁省", "沈阳市", "城市建设档案（以下简称城建档案）的收集、整理、移交、接收、保护、利用以及相关活动", false⟩
def check_0567c9cbefc0_2 := route domain_0567c9cbefc0_2
theorem rule_0567c9cbefc0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0567c9cbefc0_2 p c fact other = .included ↔ territory domain_0567c9cbefc0_2 p c ∧
    fact domain_0567c9cbefc0_2.subject = .yes ∧ (domain_0567c9cbefc0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0567c9cbefc0_2 p c fact other
example : check_0567c9cbefc0_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_0567c9cbefc0_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0567c9cbefc0_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文
第十五条　房屋出租人应当遵守下列规定：（一）不得将城市房屋出租给无合法有效证件的承租人；（二）发现承租人有违法犯罪活动或者有违法犯罪嫌疑的，应当及时向公安机关报告；（三）法律、法规的其他有关规定。
分项义务 · 「房屋出租人应当遵守下列规定：」
-/
def check_60221131462e_15 := review .obligation 3
theorem rule_60221131462e_15 (xs : List Item) :
    check_60221131462e_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_60221131462e_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_60221131462e_15 (List.replicate 3 .yes) = .clear := by decide
example : check_60221131462e_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_60221131462e_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文
第十六条　房屋承租人应当遵守下列规定：（一）如实向出租人提供合法有效证件，属于外来人员的，及时办理居住登记；（二）不得改变房屋规划许可确定的使用用途；（三）不得利用出租房屋从事违法犯罪活动；（四）法律、法规的其他有关规定。
分项义务 · 「房屋承租人应当遵守下列规定：」
-/
def check_60221131462e_16 := review .obligation 4
theorem rule_60221131462e_16 (xs : List Item) :
    check_60221131462e_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_60221131462e_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_60221131462e_16 (List.replicate 4 .yes) = .clear := by decide
example : check_60221131462e_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_60221131462e_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文
第十七条　从事房屋租赁业务的经纪机构应当遵守下列规定：（一）查验当事人、代理人的证件、委托书和房屋所有权证明；（二）如实为当事人提供房屋租赁信息；（三）告知当事人办理房屋租赁登记备案手续；（四）建立房屋租赁业务记录；（五）接受当事人委托，代为办理房屋租赁登记备案；（六）法律、法规的其他有关规定。
分项义务 · 「从事房屋租赁业务的经纪机构应当遵守下列规定：」
-/
def check_60221131462e_17 := review .obligation 6
theorem rule_60221131462e_17 (xs : List Item) :
    check_60221131462e_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_60221131462e_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_60221131462e_17 (List.replicate 6 .yes) = .clear := by decide
example : check_60221131462e_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_60221131462e_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文
第十五条　申请办理《排水许可证》应当具备下列条件：（一）排放口的设置符合城市排水规划的要求；（二）向城市排水设施排放的污水，符合国家和省规定的排放标准；（三）已按规定建设相应的污水处理设施；（四）已在排放口设置专用检测井；（五）施工作业临时排水有沉淀物，足以造成排水管网及其附属设施堵塞或者损坏的，排水户已修建预沉设施；（六）重点排水户还应当符合国家规定的其他条件。重点排水户由市城市建设管理部门会同环保等部门按照国家有关规定确定，并向社会公布。
分项义务 · 「申请办理《排水许可证》应当具备下列条件：」
-/
def check_e391dbe112de_15 := review .obligation 6
theorem rule_e391dbe112de_15 (xs : List Item) :
    check_e391dbe112de_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e391dbe112de_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e391dbe112de_15 (List.replicate 6 .yes) = .clear := by decide
example : check_e391dbe112de_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_e391dbe112de_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文
第二十六条　维护管理单位应当履行下列职责：（一）按照有关技术标准，对城市排水设施进行维护，保证设施的完好和正常运行；（二）对城市排水设施进行日常巡查，并在每年汛期前进行全面检修，确保安全运行；（三）及时清理排水管渠、河道等排水设施；（四）法律、法规规定的其他职责。
分项义务 · 「维护管理单位应当履行下列职责：」
-/
def check_e391dbe112de_26 := review .obligation 4
theorem rule_e391dbe112de_26 (xs : List Item) :
    check_e391dbe112de_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e391dbe112de_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e391dbe112de_26 (List.replicate 4 .yes) = .clear := by decide
example : check_e391dbe112de_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_e391dbe112de_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文
第二条　本市行政区域内城市机动车停车场的规划、建设、管理和机动车停放行为的管理，适用本条例。
地域和事项 · 「本市行政区域内城市机动车停车场的规划、建设、管理和机动车停放行为的管理，适用本条例。」
-/
def domain_2429ea763ce3_2 : Domain := ⟨"辽宁省", "沈阳市", "城市机动车停车场的规划、建设、管理和机动车停放行为的管理", false⟩
def check_2429ea763ce3_2 := route domain_2429ea763ce3_2
theorem rule_2429ea763ce3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2429ea763ce3_2 p c fact other = .included ↔ territory domain_2429ea763ce3_2 p c ∧
    fact domain_2429ea763ce3_2.subject = .yes ∧ (domain_2429ea763ce3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2429ea763ce3_2 p c fact other
example : check_2429ea763ce3_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_2429ea763ce3_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2429ea763ce3_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文
第二十一条　有下列情形之一的，公安机关交通管理部门应当对道路停车泊位予以撤销：
（一）道路交通状况发生变化，道路停车已经影响车辆正常通行的；
（二）服务半径三百米内的公共停车场能够满足停车需求的；
（三）因城市基础设施建设或者其他公共项目建设需要的；
（四）其他需要撤销的情形。
道路停车泊位被撤销后，公安机关交通管理部门应当及时恢复道路通行，完善相应的交通设施。
列举情形之一 · 「有下列情形之一的，公安机关交通管理部门应当对道路停车泊位予以撤销：」
-/
def check_2429ea763ce3_21 := review .alternative 4
theorem rule_2429ea763ce3_21 (xs : List Item) :
    check_2429ea763ce3_21 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_2429ea763ce3_21 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_2429ea763ce3_21 (List.replicate 4 .no) = .clear := by decide
example : check_2429ea763ce3_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_2429ea763ce3_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文
第二十四条　经营性停车场应当遵守下列规定：
（一）在显著位置明示停车场名称、定价方式、收费单位、收费依据、收费标准、车位数量以及监督电话；
（二）制定车辆停放、看护等安全管理制度，并且在场所显著位置明示；
（三）按照规范配置监控、照明、消防等必要的设施并且保证正常使用；
（四）按照公示的收费标准收费，并且出具专用票据；
（五）配有相应的工作人员，维护停车秩序；
（六）不得超出规定区域收取停车费；
（七）法律、法规的其他规定。
分项义务 · 「经营性停车场应当遵守下列规定：」
-/
def check_2429ea763ce3_24 := review .obligation 7
theorem rule_2429ea763ce3_24 (xs : List Item) :
    check_2429ea763ce3_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2429ea763ce3_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2429ea763ce3_24 (List.replicate 7 .yes) = .clear := by decide
example : check_2429ea763ce3_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_2429ea763ce3_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文
第二条　本市行政区域内城市社区建设工作，适用本条例。
地域和事项 · 「本市行政区域内城市社区建设工作，适用本条例。」
-/
def domain_d4a0d6f40023_2 : Domain := ⟨"辽宁省", "沈阳市", "城市社区建设工作", false⟩
def check_d4a0d6f40023_2 := route domain_d4a0d6f40023_2
theorem rule_d4a0d6f40023_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d4a0d6f40023_2 p c fact other = .included ↔ territory domain_d4a0d6f40023_2 p c ∧
    fact domain_d4a0d6f40023_2.subject = .yes ∧ (domain_d4a0d6f40023_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d4a0d6f40023_2 p c fact other
example : check_d4a0d6f40023_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_d4a0d6f40023_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d4a0d6f40023_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文
第二条　本条例适用于本市行政区域内城市绿化的规划、建设、保护和管理。
地域和事项 · 「本条例适用于本市行政区域内城市绿化的规划、建设、保护和管理。」
-/
def domain_a1efe5e31b9a_2 : Domain := ⟨"辽宁省", "沈阳市", "城市绿化的规划、建设、保护和管理", false⟩
def check_a1efe5e31b9a_2 := route domain_a1efe5e31b9a_2
theorem rule_a1efe5e31b9a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a1efe5e31b9a_2 p c fact other = .included ↔ territory domain_a1efe5e31b9a_2 p c ∧
    fact domain_a1efe5e31b9a_2.subject = .yes ∧ (domain_a1efe5e31b9a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a1efe5e31b9a_2 p c fact other
example : check_a1efe5e31b9a_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_a1efe5e31b9a_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a1efe5e31b9a_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文
第四条　市人民政府应当加强对多规合一工作的统一领导，履行下列职责：
（一）组织编制战略规划；
（二）组织编制一张蓝图；
（三）组织建立多规合一综合平台（以下简称综合平台）；
（四）建立多规合一协调管理机制；
（五）保障多规合一工作经费；
（六）其他与多规合一工作相关的职责。
区、县（市）人民政府应当加强对本行政区域内多规合一工作的管理，建立和完善区、县（市）综合平台和相关管理制度，办理市人民政府交办的有关多规合一的具体工作。
分项义务 · 「市人民政府应当加强对多规合一工作的统一领导，履行下列职责：」
-/
def check_0126f2501054_4 := review .obligation 6
theorem rule_0126f2501054_4 (xs : List Item) :
    check_0126f2501054_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0126f2501054_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0126f2501054_4 (List.replicate 6 .yes) = .clear := by decide
example : check_0126f2501054_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_0126f2501054_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文
第五条　市和区、县（市）人民政府确定的多规合一协调管理机构负责多规合一工作的组织实施、统筹协调与监督管理。
市多规合一协调管理机构履行下列职责：
（一）战略规划编制的相关协调工作；
（二）一张蓝图编制的相关协调工作；
（三）组织开展与一张蓝图相关的涉及空间的规划的成果的审核；
（四）组织综合平台的运作；
（五）组织编制建设项目空间实施计划；
（六）组织建立建设项目生成工作机制，协调监督建设项目生成与审批；
（七）组织建立多规合一信用管理和监督考核机制；
（八）指导区、县（市）多规合一协调管理机构工作；
（九）组织制定多规合一管理相关制度；
（十）市人民政府规定的其他职责。
区、县（市）多规合一协调管理机构负责本行政区域内多规合一的协调、管理工作。
分项义务 · 「市多规合一协调管理机构履行下列职责：」
-/
def check_0126f2501054_5 := review .obligation 10
theorem rule_0126f2501054_5 (xs : List Item) :
    check_0126f2501054_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_0126f2501054_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_0126f2501054_5 (List.replicate 10 .yes) = .clear := by decide
example : check_0126f2501054_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_0126f2501054_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_98dd6e7f29af_2 : Domain := ⟨"辽宁省", "沈阳市", "的大气污染防治及其监督管理活动", false⟩
def check_98dd6e7f29af_2 := route domain_98dd6e7f29af_2
theorem rule_98dd6e7f29af_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_98dd6e7f29af_2 p c fact other = .included ↔ territory domain_98dd6e7f29af_2 p c ∧
    fact domain_98dd6e7f29af_2.subject = .yes ∧ (domain_98dd6e7f29af_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_98dd6e7f29af_2 p c fact other
example : check_98dd6e7f29af_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_98dd6e7f29af_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_98dd6e7f29af_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文
第二条　本条例适用于本市行政区域内的学前教育。
本条例所称学前教育，是指对三周岁以上学龄前儿童实施的保育和教育。
本条例所称幼儿园，是指对三周岁以上学龄前儿童实施保育和教育的学前教育机构。
本条例所称普惠性幼儿园，是指公办幼儿园和普惠性民办幼儿园。
本条例所称公办幼儿园，是指国家机构或者社会组织利用财政性经费或者国有（集体）资产举办的幼儿园。
本条例所称普惠性民办幼儿园是指执行政府指导性收费标准、享受政府财政奖励补贴、办园规范、面向大众的民办幼儿园。
地域和事项 · 「本条例适用于本市行政区域内的学前教育。」
-/
def domain_7cc8d1f1f843_2 : Domain := ⟨"辽宁省", "沈阳市", "的学前教育", false⟩
def check_7cc8d1f1f843_2 := route domain_7cc8d1f1f843_2
theorem rule_7cc8d1f1f843_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7cc8d1f1f843_2 p c fact other = .included ↔ territory domain_7cc8d1f1f843_2 p c ∧
    fact domain_7cc8d1f1f843_2.subject = .yes ∧ (domain_7cc8d1f1f843_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7cc8d1f1f843_2 p c fact other
example : check_7cc8d1f1f843_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_7cc8d1f1f843_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7cc8d1f1f843_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文
第二条　在本市行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其相关监督管理活动，适用本条例。法律、法规另有规定的，从其规定。
地域及另有规定 · 「在本市行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其相关监督管理活动，适用本条例。法律、法规另有规定的，从其规定。」
-/
def domain_0d54bd2d8dd6_2 : Domain := ⟨"辽宁省", "沈阳市", "从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其相关监督管理活动", true⟩
def check_0d54bd2d8dd6_2 := route domain_0d54bd2d8dd6_2
theorem rule_0d54bd2d8dd6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d54bd2d8dd6_2 p c fact other = .included ↔ territory domain_0d54bd2d8dd6_2 p c ∧
    fact domain_0d54bd2d8dd6_2.subject = .yes ∧ (domain_0d54bd2d8dd6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d54bd2d8dd6_2 p c fact other
example : check_0d54bd2d8dd6_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_0d54bd2d8dd6_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d54bd2d8dd6_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_0d54bd2d8dd6_2 "辽宁省" "沈阳市" (fun _ => .yes) .yes = .refer := by decide
example : check_0d54bd2d8dd6_2 "辽宁省" "沈阳市" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文
第二十八条　市和区、县（市）应急管理部门在对本行政区域内的安全生产工作实施综合监督管理过程中，履行下列职责：
（一）研究拟订安全生产政策和规划并组织实施；
（二）负责安全生产目标管理考核的具体工作；
（三）组织专项整治、安全生产大检查和专项督查；
（四）负责安全生产应急管理的综合监管，指导协调、监督检查有关行业和领域的安全生产应急组织、应急平台、应急救援基地和队伍建设等工作；
（五）组织开展安全生产法律法规和安全生产知识的宣传教育；
（六）根据本级人民政府的授权，组织生产安全事故调查处理和结案工作；
（七）法律、法规和本级人民政府规定的其他职责。
分项义务 · 「市和区、县（市）应急管理部门在对本行政区域内的安全生产工作实施综合监督管理过程中，履行下列职责：」
-/
def check_0d54bd2d8dd6_28 := review .obligation 7
theorem rule_0d54bd2d8dd6_28 (xs : List Item) :
    check_0d54bd2d8dd6_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0d54bd2d8dd6_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0d54bd2d8dd6_28 (List.replicate 7 .yes) = .clear := by decide
example : check_0d54bd2d8dd6_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_0d54bd2d8dd6_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文
第二十九条　其他负有安全生产监督管理职责的部门在各自的职责范围内，依法对有关行业、领域的安全生产工作履行下列职责：
（一）研究制定本行业、领域安全生产政策措施；
（二）依照法律、法规的规定，对涉及安全生产的有关事项实施审批；
（三）负责本行业、领域的安全生产监督管理工作，对违法行为依法实施行政处罚；
（四）组织开展本行业、领域安全生产专项检查；
（五）指导监督制定分管行业应急预案，并组织应急演练；
（六）组织或者参与生产安全事故应急救援和事故调查处理；
（七）法律、法规和本级人民政府规定的其他职责。
分项义务 · 「其他负有安全生产监督管理职责的部门在各自的职责范围内，依法对有关行业、领域的安全生产工作履行下列职责：」
-/
def check_0d54bd2d8dd6_29 := review .obligation 7
theorem rule_0d54bd2d8dd6_29 (xs : List Item) :
    check_0d54bd2d8dd6_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0d54bd2d8dd6_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0d54bd2d8dd6_29 (List.replicate 7 .yes) = .clear := by decide
example : check_0d54bd2d8dd6_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_0d54bd2d8dd6_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文
第二条　本市行政区域内居家养老服务及其监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内居家养老服务及其监督管理工作，适用本条例。」
-/
def domain_cc39fc899056_2 : Domain := ⟨"辽宁省", "沈阳市", "居家养老服务及其监督管理工作", false⟩
def check_cc39fc899056_2 := route domain_cc39fc899056_2
theorem rule_cc39fc899056_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc39fc899056_2 p c fact other = .included ↔ territory domain_cc39fc899056_2 p c ∧
    fact domain_cc39fc899056_2.subject = .yes ∧ (domain_cc39fc899056_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc39fc899056_2 p c fact other
example : check_cc39fc899056_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_cc39fc899056_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc39fc899056_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文
第七条　街道办事处和乡（镇）人民政府应当履行下列职责：
（一）协助民政部门监督、管理居家养老服务设施；
（二）组织、指导社区居民委员会、村民委员会、企业事业单位、社会组织和个人为老年人服务；
（三）落实政府购买服务、经费补贴等养老服务扶持政策；
（四）推行城乡社区为老志愿服务登记制度；
（五）其他应当履行的职责。
分项义务 · 「街道办事处和乡（镇）人民政府应当履行下列职责：」
-/
def check_cc39fc899056_7 := review .obligation 5
theorem rule_cc39fc899056_7 (xs : List Item) :
    check_cc39fc899056_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cc39fc899056_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cc39fc899056_7 (List.replicate 5 .yes) = .clear := by decide
example : check_cc39fc899056_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_cc39fc899056_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文
第十六条　工业热力经营单位取得工业供热许可证应当符合下列条件：（一）具有符合国家、地方标准和技术规范的供热设施；（二）具有与供热规模相适应的资金；（三）具有相应的经营管理制度；（四）具有相应资格的从业人员；（五）具有法律、法规规定的其他条件。工业热力经营单位应当按照工业供热许可证规定的范围和要求供热，不得转让工业供热许可证。
分项义务 · 「工业热力经营单位取得工业供热许可证应当符合下列条件：」
-/
def check_e37fe7aefd50_16 := review .obligation 5
theorem rule_e37fe7aefd50_16 (xs : List Item) :
    check_e37fe7aefd50_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e37fe7aefd50_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e37fe7aefd50_16 (List.replicate 5 .yes) = .clear := by decide
example : check_e37fe7aefd50_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_e37fe7aefd50_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文
第二条　本市行政区域内的工会劳动法律监督，适用本条例。
地域和事项 · 「本市行政区域内的工会劳动法律监督，适用本条例。」
-/
def domain_fe5935cf430c_2 : Domain := ⟨"辽宁省", "沈阳市", "的工会劳动法律监督", false⟩
def check_fe5935cf430c_2 := route domain_fe5935cf430c_2
theorem rule_fe5935cf430c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe5935cf430c_2 p c fact other = .included ↔ territory domain_fe5935cf430c_2 p c ∧
    fact domain_fe5935cf430c_2.subject = .yes ∧ (domain_fe5935cf430c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe5935cf430c_2 p c fact other
example : check_fe5935cf430c_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_fe5935cf430c_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe5935cf430c_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文
第二条　在本市行政区域内从事建筑工程发包与承包，建筑工程勘察、设计、施工、中介服务等与建筑市场有关的活动，以及实施建筑市场监督管理，适用本条例。
本条例所称建筑工程中介服务，是指依法设立的法人或者非法人组织，运用专门的知识和技能，在工程建设领域按照一定的业务规则或者程序为委托人提供监理、项目管理、招标代理、造价咨询、施工图设计文件审查、建筑工程质量与安全检测等专业服务。
地域和事项 · 「在本市行政区域内从事建筑工程发包与承包，建筑工程勘察、设计、施工、中介服务等与建筑市场有关的活动，以及实施建筑市场监督管理，适用本条例。」
-/
def domain_8c80b917b285_2 : Domain := ⟨"辽宁省", "沈阳市", "从事建筑工程发包与承包，建筑工程勘察、设计、施工、中介服务等与建筑市场有关的活动，以及实施建筑市场监督管理", false⟩
def check_8c80b917b285_2 := route domain_8c80b917b285_2
theorem rule_8c80b917b285_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c80b917b285_2 p c fact other = .included ↔ territory domain_8c80b917b285_2 p c ∧
    fact domain_8c80b917b285_2.subject = .yes ∧ (domain_8c80b917b285_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c80b917b285_2 p c fact other
example : check_8c80b917b285_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_8c80b917b285_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c80b917b285_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文
第十一条　志愿者应当履行下列义务：
（一）提供本人真实、准确、完整的身份、服务技能、服务时间、联系方式等基本信息；
（二）接受必要的志愿服务培训；
（三）履行志愿服务承诺或者志愿服务协议约定的义务；
（四）不得泄露在志愿服务活动中获悉的个人隐私等依法受保护的信息；
（五）不得利用志愿者身份从事以营利为目的的活动或者违背社会公德的活动；
（六）参加志愿服务组织的，遵守志愿服务组织的章程和管理制度；
（七）在志愿服务活动中接受所在的志愿服务组织的安排和管理；
（八）因故退出志愿服务活动或者不能完成志愿服务活动时，应当及时告知志愿服务组织或者志愿服务对象；
（九）法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_f4a13763b3db_11 := review .obligation 9
theorem rule_f4a13763b3db_11 (xs : List Item) :
    check_f4a13763b3db_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f4a13763b3db_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f4a13763b3db_11 (List.replicate 9 .yes) = .clear := by decide
example : check_f4a13763b3db_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_f4a13763b3db_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文
第十五条　志愿服务组织应当履行下列职责：
（一）按照章程和宗旨开展志愿服务活动；
（二）建立健全志愿服务工作制度；
（三）组织开展志愿者招募、注册、管理、评价、激励等工作；
（四）对志愿者进行志愿服务相关知识、技能培训和安全教育；
（五）为志愿者参与志愿服务活动提供必要的保障；
（六）维护志愿者及志愿服务对象的合法权益；
（七）建立志愿服务档案，如实记录志愿服务信息；
（八）无偿为志愿者如实出具志愿服务记录证明；
（九）组织开展志愿服务宣传、合作与交流等活动；
（十）法律、法规规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_f4a13763b3db_15 := review .obligation 10
theorem rule_f4a13763b3db_15 (xs : List Item) :
    check_f4a13763b3db_15 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_f4a13763b3db_15 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_f4a13763b3db_15 (List.replicate 10 .yes) = .clear := by decide
example : check_f4a13763b3db_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_f4a13763b3db_15 (List.replicate 9 .no) = .wrongCount := by decide

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文
第二十条　志愿者、志愿服务组织与志愿服务对象可以根据需要签订书面志愿服务协议。
有下列情形之一的，应当签订书面志愿服务协议：
（一）对人身安全、身心健康有较高风险的；
（二）连续一个月以上提供专职服务的；
（三）为大型社会公益活动、应急救援等提供志愿服务的；
（四）组织志愿者在本市行政区域外开展志愿服务活动的；
（五）志愿者、志愿服务组织、志愿服务对象任何一方要求签订书面协议的；
（六）法律、法规规定的其他情形。
市民政部门可以制定志愿服务协议示范文本。
列举情形之一 · 「有下列情形之一的，应当签订书面志愿服务协议：」
-/
def check_f4a13763b3db_20 := review .alternative 6
theorem rule_f4a13763b3db_20 (xs : List Item) :
    check_f4a13763b3db_20 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_f4a13763b3db_20 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_f4a13763b3db_20 (List.replicate 6 .no) = .clear := by decide
example : check_f4a13763b3db_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_f4a13763b3db_20 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文
第二条　本市行政区域内的控制吸烟工作，适用本条例。
地域和事项 · 「本市行政区域内的控制吸烟工作，适用本条例。」
-/
def domain_2b3a1814a6e5_2 : Domain := ⟨"辽宁省", "沈阳市", "的控制吸烟工作", false⟩
def check_2b3a1814a6e5_2 := route domain_2b3a1814a6e5_2
theorem rule_2b3a1814a6e5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b3a1814a6e5_2 p c fact other = .included ↔ territory domain_2b3a1814a6e5_2 p c ∧
    fact domain_2b3a1814a6e5_2.subject = .yes ∧ (domain_2b3a1814a6e5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b3a1814a6e5_2 p c fact other
example : check_2b3a1814a6e5_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_2b3a1814a6e5_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b3a1814a6e5_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文
第九条　非禁止吸烟的室外区域，可以设置吸烟区。
设置吸烟区应当遵守下列规定：
（一）远离人群密集区域和行人必经的主要通道；
（二）设置明显的吸烟区标识、指引标识和警示标识；
（三）配置收集烟灰、烟蒂的器具；
（四）符合消防安全要求。
分项义务 · 「设置吸烟区应当遵守下列规定：」
-/
def check_2b3a1814a6e5_9 := review .obligation 4
theorem rule_2b3a1814a6e5_9 (xs : List Item) :
    check_2b3a1814a6e5_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2b3a1814a6e5_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2b3a1814a6e5_9 (List.replicate 4 .yes) = .clear := by decide
example : check_2b3a1814a6e5_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_2b3a1814a6e5_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文
第十条　禁止吸烟的室内工作场所、室内公共场所、公共交通工具以及室外区域的管理者和经营者应当履行下列义务：
（一）建立禁止吸烟的管理制度，开展控制吸烟宣传教育；
（二）设置明显的禁止吸烟标识，并公示监督举报电话；
（三）不配置与吸烟有关的器具；
（四）对吸烟者予以劝阻、制止。
前款规定的管理者和经营者可以依法采用烟雾报警、浓度监测、视频图像采集等技术手段，对违反本条例的吸烟行为实施监控。
分项义务 · 「禁止吸烟的室内工作场所、室内公共场所、公共交通工具以及室外区域的管理者和经营者应当履行下列义务：」
-/
def check_2b3a1814a6e5_10 := review .obligation 4
theorem rule_2b3a1814a6e5_10 (xs : List Item) :
    check_2b3a1814a6e5_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2b3a1814a6e5_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2b3a1814a6e5_10 (List.replicate 4 .yes) = .clear := by decide
example : check_2b3a1814a6e5_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_2b3a1814a6e5_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文
第十九条　市和区、县（市）卫生健康主管部门应当依法履行下列职责：
（一）拟定并组织实施控制吸烟工作规划；
（二）组织、协调、指导控制吸烟工作；
（三）组织开展控制吸烟和吸烟有害健康的宣传教育；
（四）组织医疗卫生机构开展戒烟医疗服务、提供戒烟咨询和指导；
（五）组织开展对吸烟行为的干预工作，设立咨询热线，开展控制吸烟咨询服务；
（六）组织开展有关控制吸烟工作的培训；
（七）定期对烟草流行情况进行监测和评价；
（八）法律、法规规定的其他职责。
分项义务 · 「市和区、县（市）卫生健康主管部门应当依法履行下列职责：」
-/
def check_2b3a1814a6e5_19 := review .obligation 8
theorem rule_2b3a1814a6e5_19 (xs : List Item) :
    check_2b3a1814a6e5_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2b3a1814a6e5_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2b3a1814a6e5_19 (List.replicate 8 .yes) = .clear := by decide
example : check_2b3a1814a6e5_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_2b3a1814a6e5_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文
第二条　本市行政区域内促进数字经济发展的活动，适用本条例。
本条例所称数字经济，是指以数据资源作为关键生产要素、以现代信息网络作为重要载体、以信息通信技术的有效使用作为效率提升和经济结构优化的重要推动力的一系列经济活动。
地域和事项 · 「本市行政区域内促进数字经济发展的活动，适用本条例。」
-/
def domain_290cf068bc0e_2 : Domain := ⟨"辽宁省", "沈阳市", "促进数字经济发展的活动", false⟩
def check_290cf068bc0e_2 := route domain_290cf068bc0e_2
theorem rule_290cf068bc0e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_290cf068bc0e_2 p c fact other = .included ↔ territory domain_290cf068bc0e_2 p c ∧
    fact domain_290cf068bc0e_2.subject = .yes ∧ (domain_290cf068bc0e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_290cf068bc0e_2 p c fact other
example : check_290cf068bc0e_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_290cf068bc0e_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_290cf068bc0e_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文
第二条　本市行政区域内的文明行为促进活动，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进活动，适用本条例。」
-/
def domain_4d4d502c67ce_2 : Domain := ⟨"辽宁省", "沈阳市", "的文明行为促进活动", false⟩
def check_4d4d502c67ce_2 := route domain_4d4d502c67ce_2
theorem rule_4d4d502c67ce_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d4d502c67ce_2 p c fact other = .included ↔ territory domain_4d4d502c67ce_2 p c ∧
    fact domain_4d4d502c67ce_2.subject = .yes ∧ (domain_4d4d502c67ce_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d4d502c67ce_2 p c fact other
example : check_4d4d502c67ce_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_4d4d502c67ce_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d4d502c67ce_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文
第二条　本市行政区域内林地的规划、建设与保护，适用本条例。
地域和事项 · 「本市行政区域内林地的规划、建设与保护，适用本条例。」
-/
def domain_ea5a2d1917e1_2 : Domain := ⟨"辽宁省", "沈阳市", "林地的规划、建设与保护", false⟩
def check_ea5a2d1917e1_2 := route domain_ea5a2d1917e1_2
theorem rule_ea5a2d1917e1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ea5a2d1917e1_2 p c fact other = .included ↔ territory domain_ea5a2d1917e1_2 p c ∧
    fact domain_ea5a2d1917e1_2.subject = .yes ∧ (domain_ea5a2d1917e1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ea5a2d1917e1_2 p c fact other
example : check_ea5a2d1917e1_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_ea5a2d1917e1_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ea5a2d1917e1_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文
第二十五条　供热单位取得供热许可证应当符合下列条件：（一）具有符合供热要求的供热设施；（二）具有与供热规模相适应的资金；（三）具有相应的经营管理制度；（四）具有相应资格的从业人员；（五）具有法律法规规定的其他条件。供热单位应当按照供热许可证规定的范围和要求供热，不得转让供热许可证，并自觉接受政府相关部门的监督检查。
分项义务 · 「供热单位取得供热许可证应当符合下列条件：」
-/
def check_8bc4ec1029c8_25 := review .obligation 5
theorem rule_8bc4ec1029c8_25 (xs : List Item) :
    check_8bc4ec1029c8_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8bc4ec1029c8_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8bc4ec1029c8_25 (List.replicate 5 .yes) = .clear := by decide
example : check_8bc4ec1029c8_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_8bc4ec1029c8_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文
第三十八条　用热户不得有下列行为：（一）擅自改动室内采暖设施；（二）安装放水阀、循环泵；（三）擅自调节、移动、拆除供热阀门及铅封、计量器具等；（四）排放
和取用供热设施内的热水或者蒸汽；（五）阻碍供热单位对供热设施进行维护、管理；（六）其他影响供热系统正常运行和其他用热户用热质量的行为。用热户出现上述行为造成室内温度达不到标准的，由其自行承担责任，造成其他用热户温度达不到标准的，应当承担相应的民事责任。
分项禁止 · 「用热户不得有下列行为：」
-/
def check_8bc4ec1029c8_38 := review .prohibition 6
theorem rule_8bc4ec1029c8_38 (xs : List Item) :
    check_8bc4ec1029c8_38 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_8bc4ec1029c8_38 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_8bc4ec1029c8_38 (List.replicate 6 .no) = .clear := by decide
example : check_8bc4ec1029c8_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_8bc4ec1029c8_38 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文
第二条　在本市行政区域内从事气象灾害防御活动，适用本条例。
本条例所称气象灾害，是指台风、暴雨、暴雪、寒潮、大风（沙尘暴）、龙卷、低温、高温、干旱、雷电、冰雹、霜冻、冰冻、大雾和霾等造成的灾害。
水旱灾害、地质灾害、森林草原火灾等因气象因素引发的衍生、次生灾害的防御工作，适用有关法律、法规的规定。
地域和事项 · 「在本市行政区域内从事气象灾害防御活动，适用本条例。」
-/
def domain_2fdd046dfc54_2 : Domain := ⟨"辽宁省", "沈阳市", "从事气象灾害防御活动", false⟩
def check_2fdd046dfc54_2 := route domain_2fdd046dfc54_2
theorem rule_2fdd046dfc54_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2fdd046dfc54_2 p c fact other = .included ↔ territory domain_2fdd046dfc54_2 p c ∧
    fact domain_2fdd046dfc54_2.subject = .yes ∧ (domain_2fdd046dfc54_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2fdd046dfc54_2 p c fact other
example : check_2fdd046dfc54_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_2fdd046dfc54_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2fdd046dfc54_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文
第十三条　市和区、县（市）人民政府应当组织气象主管机构和有关部门，根据气象灾害普查和气象灾害风险评估结果确定气象灾害防御重点单位，并向社会公布。
气象灾害防御重点单位应当履行下列职责：
（一）制定、完善本单位气象灾害应急预案，组织开展气象灾害防御培训，并定期组织应急演练和隐患排查；
（二）确定气象灾害应急管理人员，负责本单位的气象灾害防御工作；
（三）确定气象灾害防御重点部位，设置安全警示标志，配备气象灾害防御设施设备；
（四）建立防御重点部位和关键环节检查制度，定期巡查气象灾害防御重点部位，建立气象灾害防御档案；
（五）配备必要的救援装备，并根据需要组建救援抢险队伍；
（六）法律、法规规定的其他职责。
分项义务 · 「气象灾害防御重点单位应当履行下列职责：」
-/
def check_2fdd046dfc54_13 := review .obligation 6
theorem rule_2fdd046dfc54_13 (xs : List Item) :
    check_2fdd046dfc54_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2fdd046dfc54_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2fdd046dfc54_13 (List.replicate 6 .yes) = .clear := by decide
example : check_2fdd046dfc54_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_2fdd046dfc54_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文
第二条　本条例适用于本市行政区域内的河流、湖泊、运河、渠道、水库等地表水体以及地下水体的污染防治。
地域和事项 · 「本条例适用于本市行政区域内的河流、湖泊、运河、渠道、水库等地表水体以及地下水体的污染防治。」
-/
def domain_f52b376657da_2 : Domain := ⟨"辽宁省", "沈阳市", "的河流、湖泊、运河、渠道、水库等地表水体以及地下水体的污染防治", false⟩
def check_f52b376657da_2 := route domain_f52b376657da_2
theorem rule_f52b376657da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f52b376657da_2 p c fact other = .included ↔ territory domain_f52b376657da_2 p c ∧
    fact domain_f52b376657da_2.subject = .yes ∧ (domain_f52b376657da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f52b376657da_2 p c fact other
example : check_f52b376657da_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_f52b376657da_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f52b376657da_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文
第二条　本市行政区域内海绵城市的规划、建设、运行、维护和管理活动，适用本条例。
地域和事项 · 「本市行政区域内海绵城市的规划、建设、运行、维护和管理活动，适用本条例。」
-/
def domain_a94f6905ce35_2 : Domain := ⟨"辽宁省", "沈阳市", "海绵城市的规划、建设、运行、维护和管理活动", false⟩
def check_a94f6905ce35_2 := route domain_a94f6905ce35_2
theorem rule_a94f6905ce35_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a94f6905ce35_2 p c fact other = .included ↔ territory domain_a94f6905ce35_2 p c ∧
    fact domain_a94f6905ce35_2.subject = .yes ∧ (domain_a94f6905ce35_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a94f6905ce35_2 p c fact other
example : check_a94f6905ce35_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_a94f6905ce35_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a94f6905ce35_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文
第二条　本市行政区域内湿地的管理、保护、利用、修复以及其他相关活动，适用本条例。
地域和事项 · 「本市行政区域内湿地的管理、保护、利用、修复以及其他相关活动，适用本条例。」
-/
def domain_72b2a6ac4a80_2 : Domain := ⟨"辽宁省", "沈阳市", "湿地的管理、保护、利用、修复以及其他相关活动", false⟩
def check_72b2a6ac4a80_2 := route domain_72b2a6ac4a80_2
theorem rule_72b2a6ac4a80_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_72b2a6ac4a80_2 p c fact other = .included ↔ territory domain_72b2a6ac4a80_2 p c ∧
    fact domain_72b2a6ac4a80_2.subject = .yes ∧ (domain_72b2a6ac4a80_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_72b2a6ac4a80_2 p c fact other
example : check_72b2a6ac4a80_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_72b2a6ac4a80_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_72b2a6ac4a80_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文
第十一条　湿地保护规划应当包括下列内容：
（一）湿地资源分布情况、类型及特点、水资源、野生生物资源状况；
（二）保护和合理利用的指导思想、原则、目标和任务；
（三）保护修复重点和总体布局；
（四）投资估算和效益分析；
（五）保障措施。
编制湿地保护规划应当开展调查研究，召开座谈会、论证会，充分听取相关单位和公众的意见。
分项义务 · 「湿地保护规划应当包括下列内容：」
-/
def check_72b2a6ac4a80_11 := review .obligation 5
theorem rule_72b2a6ac4a80_11 (xs : List Item) :
    check_72b2a6ac4a80_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_72b2a6ac4a80_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_72b2a6ac4a80_11 (List.replicate 5 .yes) = .clear := by decide
example : check_72b2a6ac4a80_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_72b2a6ac4a80_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第二条　本条例适用于本市行政区域内的物业管理及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的物业管理及其监督管理活动。」
-/
def domain_81d0ef21968e_2 : Domain := ⟨"辽宁省", "沈阳市", "的物业管理及其监督管理活动", false⟩
def check_81d0ef21968e_2 := route domain_81d0ef21968e_2
theorem rule_81d0ef21968e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_81d0ef21968e_2 p c fact other = .included ↔ territory domain_81d0ef21968e_2 p c ∧
    fact domain_81d0ef21968e_2.subject = .yes ∧ (domain_81d0ef21968e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_81d0ef21968e_2 p c fact other
example : check_81d0ef21968e_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_81d0ef21968e_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_81d0ef21968e_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第二十三条　业主委员会执行业主大会的决定事项，履行下列职责：
（一）召集业主大会会议，报告物业管理实施情况；
（二）执行业主大会的决定和决议；
（三）与业主大会选聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（五）监督管理规约的实施；
（六）督促业主交纳物业服务费以及其他相关费用；
（七）组织和监督住宅专项维修资金的筹集和使用；
（八）调解业主之间因物业使用、维护和服务产生的纠纷；
（九）业主大会赋予的其他职责。
分项义务 · 「业主委员会执行业主大会的决定事项，履行下列职责：」
-/
def check_81d0ef21968e_23 := review .obligation 9
theorem rule_81d0ef21968e_23 (xs : List Item) :
    check_81d0ef21968e_23 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_81d0ef21968e_23 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_81d0ef21968e_23 (List.replicate 9 .yes) = .clear := by decide
example : check_81d0ef21968e_23 (List.replicate 9 .unknown) = .pending := by decide
example : check_81d0ef21968e_23 (List.replicate 8 .no) = .wrongCount := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第三十四条　物业服务企业应当履行下列义务：
（一）依法制订物业服务制度和物业服务方案；
（二）依照物业服务合同提供服务；
（三）提出物业共用部位、共用设施设备维修年度计划，提交业主大会讨论，年度计划应当包括维修项目、费用预算、资金来源、列支范围等；
（四）每半年向业主委员会报告工作，报送物业维修账目，接受业主、业主委员会的监督；
（五）按照业主、业主委员会要求，列席业主大会、业主委员会会议，解答业主、业主委员会提出的咨询，听取意见和建议，改进和完善管理服务；
（六）在物业服务合同终止后向业主委员会移交有关资料、资产；
（七）按照有关规定做好房屋装饰装修管理工作；
（八）劝阻违反管理规约以及物业管理制度的行为；
（九）协助有关部门做好安全防范工作；
（十）法律、法规规定和物业服务合同约定的其他义务。
分项义务 · 「物业服务企业应当履行下列义务：」
-/
def check_81d0ef21968e_34 := review .obligation 10
theorem rule_81d0ef21968e_34 (xs : List Item) :
    check_81d0ef21968e_34 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_81d0ef21968e_34 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_81d0ef21968e_34 (List.replicate 10 .yes) = .clear := by decide
example : check_81d0ef21968e_34 (List.replicate 10 .unknown) = .pending := by decide
example : check_81d0ef21968e_34 (List.replicate 9 .no) = .wrongCount := by decide

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文
第十九条　生活垃圾分类管理责任人应当履行下列职责：
（一）建立生活垃圾分类日常管理制度；
（二）在责任范围内开展生活垃圾分类知识宣传，指导、监督生活垃圾分类；
（三）根据生活垃圾产量和分类方法，按照相关规定设置生活垃圾分类收集容器，并保持生活垃圾分类收集容器完好和整洁美观，出现破旧、污损或者丢失的，及时维修、更换、清洗或者补设；
（四）明确不同种类生活垃圾的投放时间、地点，分类收集、贮存生活垃圾；
（五）将生活垃圾交由专业服务单位运输；
（六）法律、法规规定的其他职责。
分项义务 · 「生活垃圾分类管理责任人应当履行下列职责：」
-/
def check_06c0477e609c_19 := review .obligation 6
theorem rule_06c0477e609c_19 (xs : List Item) :
    check_06c0477e609c_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_06c0477e609c_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_06c0477e609c_19 (List.replicate 6 .yes) = .clear := by decide
example : check_06c0477e609c_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_06c0477e609c_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文
第二十五条　生活垃圾处置设施的运行管理单位，应当遵守下列规定：
（一）按照有关规定和技术标准处置生活垃圾；
（二）按照规定处置生活垃圾处理过程中产生的污水、废气、废渣、粉尘等，保证生活垃圾处置设施的排放达到国家和省有关标准，防止二次污染；
（三）设置化验室或者委托专业化验机构，对生活垃圾、渗沥液等处置过程中常规参数进行检测，并建立检测档案；
（四）按照要求建设生活垃圾处置在线监测管理信息系统，实时监测污染物的排放情况，并与所在地生态环境主管部门的监控设备联网；
（五）建立生活垃圾处理台账，并按照要求向相关管理部门报送数据以及相关情况；
（六）按照要求公开设施污染控制监测指标和运行数据；
（七）法律、法规的其他规定。
分项义务 · 「生活垃圾处置设施的运行管理单位，应当遵守下列规定：」
-/
def check_06c0477e609c_25 := review .obligation 7
theorem rule_06c0477e609c_25 (xs : List Item) :
    check_06c0477e609c_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_06c0477e609c_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_06c0477e609c_25 (List.replicate 7 .yes) = .clear := by decide
example : check_06c0477e609c_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_06c0477e609c_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文
第二条　本市行政区域内的电梯生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验、检测和电梯安全的监督管理，适用本条例。
地域和事项 · 「本市行政区域内的电梯生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验、检测和电梯安全的监督管理，适用本条例。」
-/
def domain_14b30ad9922a_2 : Domain := ⟨"辽宁省", "沈阳市", "的电梯生产（包括制造、安装、改造、修理）、经营、使用、维护保养、检验、检测和电梯安全的监督管理", false⟩
def check_14b30ad9922a_2 := route domain_14b30ad9922a_2
theorem rule_14b30ad9922a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_14b30ad9922a_2 p c fact other = .included ↔ territory domain_14b30ad9922a_2 p c ∧
    fact domain_14b30ad9922a_2.subject = .yes ∧ (domain_14b30ad9922a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_14b30ad9922a_2 p c fact other
example : check_14b30ad9922a_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_14b30ad9922a_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_14b30ad9922a_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文
第二十条　乘客乘用电梯时，应当遵守安全使用规定和注意事项，并不得有下列行为：
（一）乘用明示处于非正常状态下的电梯；
（二）采用非正常手段开启电梯轿厢门、层门；
（三）拆除、毁坏电梯的部件或者标志；
（四）在电梯内吸烟、蹦跳、嬉戏、打闹；
（五）在运行的自动扶梯、自动人行道上攀爬、逆行或者在出入口滞留；
（六）用载人电梯运载摩托车、电动自行车；
（七）超过额定载荷使用电梯；
（八）携带易燃易爆物品、危险物质或者其他可能影响电梯安全的物品；
（九）违反电梯安全警示标志操作电梯；
（十）其他危及电梯安全运行的行为。
学龄前儿童应当在具有看护能力的成年人看护下乘用电梯。
乘客违反安全使用规定乘用电梯的，同乘人员有权进行劝阻，电梯使用单位的工作人员有权进行阻止或者批评教育。
分项禁止 · 「乘客乘用电梯时，应当遵守安全使用规定和注意事项，并不得有下列行为：」
-/
def check_14b30ad9922a_20 := review .prohibition 10
theorem rule_14b30ad9922a_20 (xs : List Item) :
    check_14b30ad9922a_20 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_14b30ad9922a_20 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_14b30ad9922a_20 (List.replicate 10 .no) = .clear := by decide
example : check_14b30ad9922a_20 (List.replicate 10 .unknown) = .pending := by decide
example : check_14b30ad9922a_20 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文
第二条　本市行政区域内知识产权保护、促进、服务以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内知识产权保护、促进、服务以及相关活动，适用本条例。」
-/
def domain_e39de1ad2ede_2 : Domain := ⟨"辽宁省", "沈阳市", "知识产权保护、促进、服务以及相关活动", false⟩
def check_e39de1ad2ede_2 := route domain_e39de1ad2ede_2
theorem rule_e39de1ad2ede_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e39de1ad2ede_2 p c fact other = .included ↔ territory domain_e39de1ad2ede_2 p c ∧
    fact domain_e39de1ad2ede_2.subject = .yes ∧ (domain_e39de1ad2ede_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e39de1ad2ede_2 p c fact other
example : check_e39de1ad2ede_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_e39de1ad2ede_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e39de1ad2ede_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文
第二条　本市行政区域内社会信用信息管理、社会信用监管、社会信用主体权益保护、社会信用服务业发展等活动，适用本条例。
地域和事项 · 「本市行政区域内社会信用信息管理、社会信用监管、社会信用主体权益保护、社会信用服务业发展等活动，适用本条例。」
-/
def domain_7964b1f8de6f_2 : Domain := ⟨"辽宁省", "沈阳市", "社会信用信息管理、社会信用监管、社会信用主体权益保护、社会信用服务业发展等活动", false⟩
def check_7964b1f8de6f_2 := route domain_7964b1f8de6f_2
theorem rule_7964b1f8de6f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7964b1f8de6f_2 p c fact other = .included ↔ territory domain_7964b1f8de6f_2 p c ∧
    fact domain_7964b1f8de6f_2.subject = .yes ∧ (domain_7964b1f8de6f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7964b1f8de6f_2 p c fact other
example : check_7964b1f8de6f_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_7964b1f8de6f_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7964b1f8de6f_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文
第六条　市和区、县（市）发展改革主管部门，负责本行政区域内社会信用体系建设工作的综合协调和监督管理，承担社会信用体系建设日常工作，依法履行相应的职责。
市和区、县（市）其他国家机关以及法律、法规授权的具有管理公共事务职能的组织（以下统称有关部门和单位），负责本行业、本领域的社会信用管理工作，并依法履行下列职责：
（一）落实国家、省、市社会信用体系建设工作部署；
（二）制定行业、领域信用管理制度；
（三）记录、归集、共享和公开公共信用信息；
（四）认定社会信用主体信用状况；
（五）对社会信用主体实行分级分类监督管理；
（六）实施守信激励和失信惩戒措施；
（七）办理异议处理、信用修复；
（八）法律、法规和规章规定的其他社会信用管理职责。
分项义务 · 「市和区、县（市）其他国家机关以及法律、法规授权的具有管理公共事务职能的组织（以下统称有关部门和单位），负责本行业、本领域的社会信用管理工作，并依法履行下列职责：」
-/
def check_7964b1f8de6f_6 := review .obligation 8
theorem rule_7964b1f8de6f_6 (xs : List Item) :
    check_7964b1f8de6f_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7964b1f8de6f_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7964b1f8de6f_6 (List.replicate 8 .yes) = .clear := by decide
example : check_7964b1f8de6f_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_7964b1f8de6f_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文
第三十条　科普工作者应当履行下列义务：（一）开展或者参加科普活动，传播普及科学技术知识，推广应用科学技术成果；（二）反对封建迷信活动，抵制反科学、伪科学行为；（三）学习新知识、新技术，提高自身素质；（四）宣传和执行科普方面法律法规。
分项义务 · 「科普工作者应当履行下列义务：」
-/
def check_8911e70accc4_30 := review .obligation 4
theorem rule_8911e70accc4_30 (xs : List Item) :
    check_8911e70accc4_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8911e70accc4_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8911e70accc4_30 (List.replicate 4 .yes) = .clear := by decide
example : check_8911e70accc4_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_8911e70accc4_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文
第二条　本市行政区域内从事科学技术进步以及相关服务和管理等活动，适用本条例。
地域和事项 · 「本市行政区域内从事科学技术进步以及相关服务和管理等活动，适用本条例。」
-/
def domain_c66ead70a2b7_2 : Domain := ⟨"辽宁省", "沈阳市", "从事科学技术进步以及相关服务和管理等活动", false⟩
def check_c66ead70a2b7_2 := route domain_c66ead70a2b7_2
theorem rule_c66ead70a2b7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c66ead70a2b7_2 p c fact other = .included ↔ territory domain_c66ead70a2b7_2 p c ∧
    fact domain_c66ead70a2b7_2.subject = .yes ∧ (domain_c66ead70a2b7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c66ead70a2b7_2 p c fact other
example : check_c66ead70a2b7_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_c66ead70a2b7_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c66ead70a2b7_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文
第二条　本市行政区域内耕地质量保护及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内耕地质量保护及其相关活动，适用本条例。」
-/
def domain_cc8bf1ee6755_2 : Domain := ⟨"辽宁省", "沈阳市", "耕地质量保护及其相关活动", false⟩
def check_cc8bf1ee6755_2 := route domain_cc8bf1ee6755_2
theorem rule_cc8bf1ee6755_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc8bf1ee6755_2 p c fact other = .included ↔ territory domain_cc8bf1ee6755_2 p c ∧
    fact domain_cc8bf1ee6755_2.subject = .yes ∧ (domain_cc8bf1ee6755_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc8bf1ee6755_2 p c fact other
example : check_cc8bf1ee6755_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_cc8bf1ee6755_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc8bf1ee6755_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文
第二条　本市行政区域内用人单位的职业病防治和职业卫生监督管理部门对职业病防治的监督管理，适用本条例。
法律、法规另有规定的，从其规定。
地域及另有规定 · 「本市行政区域内用人单位的职业病防治和职业卫生监督管理部门对职业病防治的监督管理，适用本条例。法律、法规另有规定的，从其规定。」
-/
def domain_2510e7210ace_2 : Domain := ⟨"辽宁省", "沈阳市", "用人单位的职业病防治和职业卫生监督管理部门对职业病防治的监督管理", true⟩
def check_2510e7210ace_2 := route domain_2510e7210ace_2
theorem rule_2510e7210ace_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2510e7210ace_2 p c fact other = .included ↔ territory domain_2510e7210ace_2 p c ∧
    fact domain_2510e7210ace_2.subject = .yes ∧ (domain_2510e7210ace_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2510e7210ace_2 p c fact other
example : check_2510e7210ace_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_2510e7210ace_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2510e7210ace_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_2510e7210ace_2 "辽宁省" "沈阳市" (fun _ => .yes) .yes = .refer := by decide
example : check_2510e7210ace_2 "辽宁省" "沈阳市" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第二条　本市行政区域内邮政业的规划、建设、服务、保障和监督管理，适用本条例。
地域和事项 · 「本市行政区域内邮政业的规划、建设、服务、保障和监督管理，适用本条例。」
-/
def domain_b4208d65eeef_2 : Domain := ⟨"辽宁省", "沈阳市", "邮政业的规划、建设、服务、保障和监督管理", false⟩
def check_b4208d65eeef_2 := route domain_b4208d65eeef_2
theorem rule_b4208d65eeef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b4208d65eeef_2 p c fact other = .included ↔ territory domain_b4208d65eeef_2 p c ∧
    fact domain_b4208d65eeef_2.subject = .yes ∧ (domain_b4208d65eeef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b4208d65eeef_2 p c fact other
example : check_b4208d65eeef_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_b4208d65eeef_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b4208d65eeef_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第二十一条　邮政企业及其从业人员在提供邮政服务时不得实施下列行为：
（一）故意延误投递邮件；
（二）冒领、私自开拆、隐匿、毁弃邮件或者非法检查他人邮件；
（三）限定用户支付信件、印刷品和包裹等邮件资费的方式；
（四）限定或者指定用户使用高资费业务或者搭售其他商品；
（五）违法提供在服务过程中知悉的用户信息；
（六）法律、法规禁止的其他行为。
分项禁止 · 「邮政企业及其从业人员在提供邮政服务时不得实施下列行为：」
-/
def check_b4208d65eeef_21 := review .prohibition 6
theorem rule_b4208d65eeef_21 (xs : List Item) :
    check_b4208d65eeef_21 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_b4208d65eeef_21 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_b4208d65eeef_21 (List.replicate 6 .no) = .clear := by decide
example : check_b4208d65eeef_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_b4208d65eeef_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第二十二条　快递企业不得实施下列行为：
（一）相互串通操纵市场价格，损害其他经营快递业务的企业或者用户的合法权益；
（二）冒用他人名称、商标标识和企业标识，扰乱市场经营秩序；
（三）违法扣留用户快件；
（四）违法提供在服务过程中知悉的用户信息；
（五）法律、法规禁止的其他行为。
分项禁止 · 「快递企业不得实施下列行为：」
-/
def check_b4208d65eeef_22 := review .prohibition 5
theorem rule_b4208d65eeef_22 (xs : List Item) :
    check_b4208d65eeef_22 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_b4208d65eeef_22 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_b4208d65eeef_22 (List.replicate 5 .no) = .clear := by decide
example : check_b4208d65eeef_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_b4208d65eeef_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第二十三条　快递从业人员不得实施下列行为：
（一）扣留、倒卖、盗窃快件；
（二）违法提供在服务过程中知悉的用户信息；
（三）法律、法规禁止的其他行为。
分项禁止 · 「快递从业人员不得实施下列行为：」
-/
def check_b4208d65eeef_23 := review .prohibition 3
theorem rule_b4208d65eeef_23 (xs : List Item) :
    check_b4208d65eeef_23 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_b4208d65eeef_23 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_b4208d65eeef_23 (List.replicate 3 .no) = .clear := by decide
example : check_b4208d65eeef_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_b4208d65eeef_23 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文
第二条　本市行政区域内的雷电监测、雷电灾害预警和防御、防雷装置检测、划分雷电易发区域及其防范等级以及对雷电灾害研究、调查、鉴定和应急救援等活动，适用本条例。
地域和事项 · 「本市行政区域内的雷电监测、雷电灾害预警和防御、防雷装置检测、划分雷电易发区域及其防范等级以及对雷电灾害研究、调查、鉴定和应急救援等活动，适用本条例。」
-/
def domain_1a042d6476bf_2 : Domain := ⟨"辽宁省", "沈阳市", "的雷电监测、雷电灾害预警和防御、防雷装置检测、划分雷电易发区域及其防范等级以及对雷电灾害研究、调查、鉴定和应急救援等活动", false⟩
def check_1a042d6476bf_2 := route domain_1a042d6476bf_2
theorem rule_1a042d6476bf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1a042d6476bf_2 p c fact other = .included ↔ territory domain_1a042d6476bf_2 p c ∧
    fact domain_1a042d6476bf_2.subject = .yes ∧ (domain_1a042d6476bf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1a042d6476bf_2 p c fact other
example : check_1a042d6476bf_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_1a042d6476bf_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1a042d6476bf_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文
第二条　本市行政区域内的院前医疗急救活动及其管理，适用本条例。
本条例所称院前医疗急救，是指急救中心、急救分中心、急救站以及急救网络医院按照统一指挥调度，在患者送达医疗机构救治前，在医疗机构外开展的以现场抢救、转运途中紧急救治以及监护为主的医疗活动。
地域和事项 · 「本市行政区域内的院前医疗急救活动及其管理，适用本条例。」
-/
def domain_12142d42b192_2 : Domain := ⟨"辽宁省", "沈阳市", "的院前医疗急救活动及其管理", false⟩
def check_12142d42b192_2 := route domain_12142d42b192_2
theorem rule_12142d42b192_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_12142d42b192_2 p c fact other = .included ↔ territory domain_12142d42b192_2 p c ∧
    fact domain_12142d42b192_2.subject = .yes ∧ (domain_12142d42b192_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_12142d42b192_2 p c fact other
example : check_12142d42b192_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_12142d42b192_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_12142d42b192_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第二条　本市行政区域内的职工一方与企业、实行企业化管理的事业单位、民办非企业单位和个体经济组织（以下称用人单位）就劳动关系有关事项进行集体协商和订立、履行集体合同，适用本条例。
地域和事项 · 「本市行政区域内的职工一方与企业、实行企业化管理的事业单位、民办非企业单位和个体经济组织（以下称用人单位）就劳动关系有关事项进行集体协商和订立、履行集体合同，适用本条例。」
-/
def domain_eb56fef7b0da_2 : Domain := ⟨"辽宁省", "沈阳市", "的职工一方与企业、实行企业化管理的事业单位、民办非企业单位和个体经济组织（以下称用人单位）就劳动关系有关事项进行集体协商和订立、履行集体合同", false⟩
def check_eb56fef7b0da_2 := route domain_eb56fef7b0da_2
theorem rule_eb56fef7b0da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb56fef7b0da_2 p c fact other = .included ↔ territory domain_eb56fef7b0da_2 p c ∧
    fact domain_eb56fef7b0da_2.subject = .yes ∧ (domain_eb56fef7b0da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb56fef7b0da_2 p c fact other
example : check_eb56fef7b0da_2 "辽宁省" "沈阳市" (fun _ => .yes) .no = .included := by decide
example : check_eb56fef7b0da_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb56fef7b0da_2 "辽宁省" "沈阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第十三条　协商代表应当履行下列职责：
（一）征求本方人员意见，及时向本方人员公布协商情况，回答本方人员询问；
（二）参加集体协商；
（三）参加集体协商争议的处理；
（四）遵守双方约定的纪律，保守用人单位的商业秘密；
（五）法律、法规规定的其他职责。
分项义务 · 「协商代表应当履行下列职责：」
-/
def check_eb56fef7b0da_13 := review .obligation 5
theorem rule_eb56fef7b0da_13 (xs : List Item) :
    check_eb56fef7b0da_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_eb56fef7b0da_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_eb56fef7b0da_13 (List.replicate 5 .yes) = .clear := by decide
example : check_eb56fef7b0da_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_eb56fef7b0da_13 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
