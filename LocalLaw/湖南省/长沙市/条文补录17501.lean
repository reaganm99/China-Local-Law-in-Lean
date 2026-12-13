import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第十二条（节选）　在浏阳河河道管理范围内进行下列活动，应当报经县级以上人民政府水行政部门批准；涉及其他部门的，由水行政部门会同有关部门批准：（一）采砂、取石、取土、淘金、弃置砂石或者淤泥；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9723e4b8a9b8_12 : Rule :=
  ⟨"在浏阳河河道管理范围内进行下列活动，应当报经县级以上人民政府水行政部门批准；涉及其他部门的，由水行政部门会同有关部门批准", .duty, ["采砂、取石、取土、淘金、弃置砂石或者淤泥"]⟩
theorem rule_9723e4b8a9b8_12 (e : Evidence) :
    review check_9723e4b8a9b8_12 1 e = positive check_9723e4b8a9b8_12.mode ↔
    e.scope check_9723e4b8a9b8_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9723e4b8a9b8_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9723e4b8a9b8_12 1 e
set_option maxRecDepth 4096 in
example : tests check_9723e4b8a9b8_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9723e4b8a9b8_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第八条（节选）　卫生行政管理部门应当履行下列职责：（一）负责狂犬病等疾病的预防知识宣传；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ec363f4c69fb_8 : Rule :=
  ⟨"卫生行政管理部门应当履行下列职责", .role, ["负责狂犬病等疾病的预防知识宣传"]⟩
theorem rule_ec363f4c69fb_8 (e : Evidence) :
    review check_ec363f4c69fb_8 1 e = positive check_ec363f4c69fb_8.mode ↔
    e.scope check_ec363f4c69fb_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ec363f4c69fb_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ec363f4c69fb_8 1 e
set_option maxRecDepth 4096 in
example : tests check_ec363f4c69fb_8 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ec363f4c69fb_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第二十五条（节选）　任何单位和个人不得实施下列影响地下管线安全的行为：(一)压占地下管线建设建（构）筑物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_526bc4b7236d_25 : Rule :=
  ⟨"任何单位和个人不得实施下列影响地下管线安全的行为", .ban, ["压占地下管线建设建（构）筑物"]⟩
theorem rule_526bc4b7236d_25 (e : Evidence) :
    review check_526bc4b7236d_25 1 e = positive check_526bc4b7236d_25.mode ↔
    e.scope check_526bc4b7236d_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_526bc4b7236d_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_526bc4b7236d_25 1 e
set_option maxRecDepth 4096 in
example : tests check_526bc4b7236d_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_526bc4b7236d_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第十六条（节选）　城市桥梁、隧道养护人应当做好以下工作：（一）按照城市桥梁、隧道的养护要求制定养护计划，并足额安排养护经费；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_96d06283357f_16 : Rule :=
  ⟨"城市桥梁、隧道养护人应当做好以下工作", .task, ["按照城市桥梁、隧道的养护要求制定养护计划，并足额安排养护经费"]⟩
theorem rule_96d06283357f_16 (e : Evidence) :
    review check_96d06283357f_16 1 e = positive check_96d06283357f_16.mode ↔
    e.scope check_96d06283357f_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_96d06283357f_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_96d06283357f_16 1 e
set_option maxRecDepth 4096 in
example : tests check_96d06283357f_16 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_96d06283357f_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第二十六条（节选）　卫生健康行政主管部门应当完善基层医疗卫生服务网络，加快推进医疗卫生服务进入社区（村）和居民家庭，指导并督促基层医疗卫生服务机构为居家老年人提供下列服务：（一）建立老年人健康档案，提供健康管理、慢性病管理、老年健康与医养结合服务等基本公共卫生服务；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_74641ee329ee_26 : Rule :=
  ⟨"卫生健康行政主管部门应当完善基层医疗卫生服务网络，加快推进医疗卫生服务进入社区（村）和居民家庭，指导并督促基层医疗卫生服务机构为居家老年人提供下列服务", .duty, ["建立老年人健康档案，提供健康管理、慢性病管理、老年健康与医养结合服务等基本公共卫生服务"]⟩
theorem rule_74641ee329ee_26 (e : Evidence) :
    review check_74641ee329ee_26 1 e = positive check_74641ee329ee_26.mode ↔
    e.scope check_74641ee329ee_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74641ee329ee_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_74641ee329ee_26 1 e
set_option maxRecDepth 4096 in
example : tests check_74641ee329ee_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_74641ee329ee_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第七条（节选）　倡导、遵守下列公共秩序文明行为：（一）在公共场所，衣着整洁，使用礼貌用语，不喧哗、干扰他人；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e183ce488332_7 : Rule :=
  ⟨"倡导、遵守下列公共秩序文明行为", .support, ["在公共场所，衣着整洁，使用礼貌用语，不喧哗、干扰他人"]⟩
theorem rule_e183ce488332_7 (e : Evidence) :
    review check_e183ce488332_7 1 e = positive check_e183ce488332_7.mode ↔
    e.scope check_e183ce488332_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e183ce488332_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e183ce488332_7 1 e
set_option maxRecDepth 4096 in
example : tests check_e183ce488332_7 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e183ce488332_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第三十九条（节选）　物业服务人应当协助做好物业管理区域内的燃气安全管理工作，履行下列义务：（一）配合政府有关部门和燃气经营企业进行燃气安全宣传教育；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a17f0c8551a5_39 : Rule :=
  ⟨"物业服务人应当协助做好物业管理区域内的燃气安全管理工作，履行下列义务", .duty, ["配合政府有关部门和燃气经营企业进行燃气安全宣传教育"]⟩
theorem rule_a17f0c8551a5_39 (e : Evidence) :
    review check_a17f0c8551a5_39 1 e = positive check_a17f0c8551a5_39.mode ↔
    e.scope check_a17f0c8551a5_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a17f0c8551a5_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a17f0c8551a5_39 1 e
set_option maxRecDepth 4096 in
example : tests check_a17f0c8551a5_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a17f0c8551a5_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第七条（节选）　市和县（市、区）人民政府应当采取措施支持下列事项：（一）自动驾驶汽车领域基础研究、应用研究和自动驾驶解决方案研发以及感知、决策、通信、控制等关键核心技术攻关；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4f34282a3343_7 : Rule :=
  ⟨"市和县（市、区）人民政府应当采取措施支持下列事项", .includeItem, ["自动驾驶汽车领域基础研究、应用研究和自动驾驶解决方案研发以及感知、决策、通信、控制等关键核心技术攻关"]⟩
theorem rule_4f34282a3343_7 (e : Evidence) :
    review check_4f34282a3343_7 1 e = positive check_4f34282a3343_7.mode ↔
    e.scope check_4f34282a3343_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4f34282a3343_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4f34282a3343_7 1 e
set_option maxRecDepth 4096 in
example : tests check_4f34282a3343_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4f34282a3343_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
