import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第二十一条（节选）　下列场所周边距离十米至三百米内，非经山西省人民政府批准不得举行集会、游行、示威：（一）国宾下榻处；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_833d1365f39a_21 : Rule :=
  ⟨"下列场所周边距离十米至三百米内，非经山西省人民政府批准不得举行集会、游行、示威", .includeItem, ["国宾下榻处"]⟩
theorem rule_833d1365f39a_21 (e : Evidence) :
    review check_833d1365f39a_21 1 e = positive check_833d1365f39a_21.mode ↔
    e.scope check_833d1365f39a_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_833d1365f39a_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_833d1365f39a_21 1 e
set_option maxRecDepth 4096 in
example : tests check_833d1365f39a_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_833d1365f39a_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第三十九条（节选）　救护车执行医疗急救任务享有下列权利：（一）依法安装使用警报器、标志灯具；
首项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_02613bc8e383_39 : Rule :=
  ⟨"救护车执行医疗急救任务享有下列权利", .right, ["依法安装使用警报器、标志灯具"]⟩
theorem rule_02613bc8e383_39 (e : Evidence) :
    review check_02613bc8e383_39 1 e = positive check_02613bc8e383_39.mode ↔
    e.scope check_02613bc8e383_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_02613bc8e383_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_02613bc8e383_39 1 e
set_option maxRecDepth 4096 in
example : tests check_02613bc8e383_39 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_02613bc8e383_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当将下列事项所需经费纳入本级财政预算：（一）急救中心的人员经费；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_02613bc8e383_44 : Rule :=
  ⟨"市、县（市、区）人民政府应当将下列事项所需经费纳入本级财政预算", .duty, ["急救中心的人员经费"]⟩
theorem rule_02613bc8e383_44 (e : Evidence) :
    review check_02613bc8e383_44 1 e = positive check_02613bc8e383_44.mode ↔
    e.scope check_02613bc8e383_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_02613bc8e383_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_02613bc8e383_44 1 e
set_option maxRecDepth 4096 in
example : tests check_02613bc8e383_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_02613bc8e383_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第十三条（节选）　古树名木管护责任单位，按照方便、就近的原则确定：（一）机关、团体、学校、部队、企业、事业单位和风景名胜区、公园、林场、宗教活动场所等单位用地范围内的古树名木，所在单位为管护责任单位;
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0b4e1c458090_13 : Rule :=
  ⟨"古树名木管护责任单位，按照方便、就近的原则确定", .includeItem, ["机关、团体、学校、部队、企业、事业单位和风景名胜区、公园、林场、宗教活动场所等单位用地范围内的古树名木，所在单位为管护责任单位"]⟩
theorem rule_0b4e1c458090_13 (e : Evidence) :
    review check_0b4e1c458090_13 1 e = positive check_0b4e1c458090_13.mode ↔
    e.scope check_0b4e1c458090_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b4e1c458090_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0b4e1c458090_13 1 e
set_option maxRecDepth 4096 in
example : tests check_0b4e1c458090_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0b4e1c458090_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第十一条（节选）　市、县（市、区）人民政府教育行政部门以及其他学校主管部门负责所管理学校的下列安全工作：（一）制定学校安全工作考核办法，督促学校建立健全并落实安全管理制度；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_be0e44880a10_11 : Rule :=
  ⟨"市、县（市、区）人民政府教育行政部门以及其他学校主管部门负责所管理学校的下列安全工作", .includeItem, ["制定学校安全工作考核办法，督促学校建立健全并落实安全管理制度"]⟩
theorem rule_be0e44880a10_11 (e : Evidence) :
    review check_be0e44880a10_11 1 e = positive check_be0e44880a10_11.mode ↔
    e.scope check_be0e44880a10_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_be0e44880a10_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_be0e44880a10_11 1 e
set_option maxRecDepth 4096 in
example : tests check_be0e44880a10_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_be0e44880a10_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第二十四条（节选）　在景区内禁止下列活动：（一）开山、采石、开矿、开荒、修坟立碑等；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bf479d4cf2c6_24 : Rule :=
  ⟨"在景区内禁止下列活动", .ban, ["开山、采石、开矿、开荒、修坟立碑等"]⟩
theorem rule_bf479d4cf2c6_24 (e : Evidence) :
    review check_bf479d4cf2c6_24 1 e = positive check_bf479d4cf2c6_24.mode ↔
    e.scope check_bf479d4cf2c6_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf479d4cf2c6_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bf479d4cf2c6_24 1 e
set_option maxRecDepth 4096 in
example : tests check_bf479d4cf2c6_24 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bf479d4cf2c6_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第三十条（节选）　市、县（市、区）有关部门应当按照下列规定，履行机动车和非道路移动机械排气污染监督管理职责：（一）市、县（市、区）公安机关交通管理部门在办理机动车注册和转入登记、核发安全技术检验合格标志时，应当对机动车污染物排放标准、环保检验等情况进行审核，并配合市生态环境主管部门对机动车污染物排放状况进行监督抽测；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ba9e0822b7a_30 : Rule :=
  ⟨"市、县（市、区）有关部门应当按照下列规定，履行机动车和非道路移动机械排气污染监督管理职责", .duty, ["市、县（市、区）公安机关交通管理部门在办理机动车注册和转入登记、核发安全技术检验合格标志时，应当对机动车污染物排放标准、环保检验等情况进行审核，并配合市生态环境主管部门对机动车污染物排放状况进行监督抽测"]⟩
theorem rule_6ba9e0822b7a_30 (e : Evidence) :
    review check_6ba9e0822b7a_30 1 e = positive check_6ba9e0822b7a_30.mode ↔
    e.scope check_6ba9e0822b7a_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ba9e0822b7a_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ba9e0822b7a_30 1 e
set_option maxRecDepth 4096 in
example : tests check_6ba9e0822b7a_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ba9e0822b7a_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第三十六条（节选）　物业服务企业退出物业服务项目时，应当按照规定和合同约定办理移交手续，并移交物业服务用房以及下列资料：（一）建设单位按照本条例第十三条规定移交的资料；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a9475638fdb3_36 : Rule :=
  ⟨"物业服务企业退出物业服务项目时，应当按照规定和合同约定办理移交手续，并移交物业服务用房以及下列资料", .duty, ["建设单位按照本条例第十三条规定移交的资料"]⟩
theorem rule_a9475638fdb3_36 (e : Evidence) :
    review check_a9475638fdb3_36 1 e = positive check_a9475638fdb3_36.mode ↔
    e.scope check_a9475638fdb3_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9475638fdb3_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a9475638fdb3_36 1 e
set_option maxRecDepth 4096 in
example : tests check_a9475638fdb3_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a9475638fdb3_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第十九条（节选）　电梯使用单位应当对电梯使用安全负责，履行下列安全管理义务：（一）依法办理电梯使用登记，建立电梯安全管理制度；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_efcbc5125ba5_19 : Rule :=
  ⟨"电梯使用单位应当对电梯使用安全负责，履行下列安全管理义务", .duty, ["依法办理电梯使用登记，建立电梯安全管理制度"]⟩
theorem rule_efcbc5125ba5_19 (e : Evidence) :
    review check_efcbc5125ba5_19 1 e = positive check_efcbc5125ba5_19.mode ↔
    e.scope check_efcbc5125ba5_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efcbc5125ba5_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_efcbc5125ba5_19 1 e
set_option maxRecDepth 4096 in
example : tests check_efcbc5125ba5_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_efcbc5125ba5_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第二十一条（节选）　下列项目可申请专项资金：（一）对本市经济建设和社会发展具有基础性、前瞻性的高新技术研究开发、社会公益性技术研究和重大共性关键技术研究；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4bca7d91571b_21 : Rule :=
  ⟨"下列项目可申请专项资金", .includeItem, ["对本市经济建设和社会发展具有基础性、前瞻性的高新技术研究开发、社会公益性技术研究和重大共性关键技术研究"]⟩
theorem rule_4bca7d91571b_21 (e : Evidence) :
    review check_4bca7d91571b_21 1 e = positive check_4bca7d91571b_21.mode ↔
    e.scope check_4bca7d91571b_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4bca7d91571b_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4bca7d91571b_21 1 e
set_option maxRecDepth 4096 in
example : tests check_4bca7d91571b_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4bca7d91571b_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第四十八条（节选）　道路运输单位应当由其法定代表人负责道路交通安全管理工作，并建立交通安全工作机构，配备交通安全专职人员，建立和实施道路交通安全管理责任制和交通事故防范责任制，并做好以下工作：（一）教育本单位人员遵守道路交通安全法律、法规；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_58a46af76686_48 : Rule :=
  ⟨"道路运输单位应当由其法定代表人负责道路交通安全管理工作，并建立交通安全工作机构，配备交通安全专职人员，建立和实施道路交通安全管理责任制和交通事故防范责任制，并做好以下工作", .task, ["教育本单位人员遵守道路交通安全法律、法规"]⟩
theorem rule_58a46af76686_48 (e : Evidence) :
    review check_58a46af76686_48 1 e = positive check_58a46af76686_48.mode ↔
    e.scope check_58a46af76686_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_58a46af76686_48 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_58a46af76686_48 1 e
set_option maxRecDepth 4096 in
example : tests check_58a46af76686_48 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_58a46af76686_48 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
