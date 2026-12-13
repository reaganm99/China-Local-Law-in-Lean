import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第四条（节选）　市、县（区）人民政府应当加强对养犬管理工作的领导，建立养犬管理工作协调保障机制，组织、指导和监督本行政区域内的养犬管理工作，协调解决养犬管理工作中的重大问题。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dc1ad2a1490_4 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "加强对养犬管理工作的领导，建立养犬管理工作协调保障机制，组织、指导和监督本行政区域内的养犬管理工作，协调解决养犬管理工作中的重大问题", .duty⟩
theorem rule_9dc1ad2a1490_4 (e : Evidence) :
    review check_9dc1ad2a1490_4 e = outcome check_9dc1ad2a1490_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dc1ad2a1490_4.context = .yes ∧ e.party check_9dc1ad2a1490_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dc1ad2a1490_4.action = .yes ∧ qualification check_9dc1ad2a1490_4 e = .yes :=
  review_iff check_9dc1ad2a1490_4 e
example : tests check_9dc1ad2a1490_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第二十六条（节选）　犬只领养人应当到公安机关办理养犬登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dc1ad2a1490_26 : Rule :=
  ⟨"犬只领养人", "本分句依上下文确定的适用主体", "", "到公安机关办理养犬登记", .duty⟩
theorem rule_9dc1ad2a1490_26 (e : Evidence) :
    review check_9dc1ad2a1490_26 e = outcome check_9dc1ad2a1490_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dc1ad2a1490_26.context = .yes ∧ e.party check_9dc1ad2a1490_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dc1ad2a1490_26.action = .yes ∧ qualification check_9dc1ad2a1490_26 e = .yes :=
  review_iff check_9dc1ad2a1490_26 e
example : tests check_9dc1ad2a1490_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第三十九条（节选）　市、县（区）人民政府卫生健康部门应当发挥中医药在健康养老中的作用，开展老年人养生、保健、医疗、护理、药膳食疗、康复服务，将中医诊疗、中医治未病、中医药保健康复融入健康养老全过程。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a31c16b0e0b_39 : Rule :=
  ⟨"市、县（区）人民政府卫生健康部门", "市、县（区）人民政府卫生健康部门", "", "发挥中医药在健康养老中的作用，开展老年人养生、保健、医疗、护理、药膳食疗、康复服务，将中医诊疗、中医治未病、中医药保健康复融入健康养老全过程", .duty⟩
theorem rule_2a31c16b0e0b_39 (e : Evidence) :
    review check_2a31c16b0e0b_39 e = outcome check_2a31c16b0e0b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a31c16b0e0b_39.context = .yes ∧ e.party check_2a31c16b0e0b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a31c16b0e0b_39.action = .yes ∧ qualification check_2a31c16b0e0b_39 e = .yes :=
  review_iff check_2a31c16b0e0b_39 e
example : tests check_2a31c16b0e0b_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第二十九条（节选）　市、县（区）人民政府生态环境主管部门在不影响正常道路通行的情况下，可以利用遥感检测设备对道路上行驶的机动车污染物排放情况进行监督抽测，公安机关交通管理部门予以配合。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d1c0d672e3e_29 : Rule :=
  ⟨"市、县（区）人民政府生态环境主管部门在不影响正常道路通行的情况下，", "本分句依上下文确定的适用主体", "", "利用遥感检测设备对道路上行驶的机动车污染物排放情况进行监督抽测，公安机关交通管理部门予以配合", .choice⟩
theorem rule_7d1c0d672e3e_29 (e : Evidence) :
    review check_7d1c0d672e3e_29 e = outcome check_7d1c0d672e3e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1c0d672e3e_29.context = .yes ∧ e.party check_7d1c0d672e3e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1c0d672e3e_29.action = .yes ∧ qualification check_7d1c0d672e3e_29 e = .yes :=
  review_iff check_7d1c0d672e3e_29 e
example : tests check_7d1c0d672e3e_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第三十六条（节选）　畜禽养殖场、养殖小区应当按照规定对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d1c0d672e3e_36 : Rule :=
  ⟨"畜禽养殖场、养殖小区", "本分句依上下文确定的适用主体", "", "按照规定对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理", .duty⟩
theorem rule_7d1c0d672e3e_36 (e : Evidence) :
    review check_7d1c0d672e3e_36 e = outcome check_7d1c0d672e3e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1c0d672e3e_36.context = .yes ∧ e.party check_7d1c0d672e3e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1c0d672e3e_36.action = .yes ∧ qualification check_7d1c0d672e3e_36 e = .yes :=
  review_iff check_7d1c0d672e3e_36 e
example : tests check_7d1c0d672e3e_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第三十条（节选）　使用自动扶梯时靠其右侧站立，不得在电梯上跳跃、打闹、击打电梯；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44829883b391_30 : Rule :=
  ⟨"使用自动扶梯时靠其右侧站立，", "本分句依上下文确定的适用主体", "", "在电梯上跳跃、打闹、击打电梯", .ban⟩
theorem rule_44829883b391_30 (e : Evidence) :
    review check_44829883b391_30 e = outcome check_44829883b391_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_44829883b391_30.context = .yes ∧ e.party check_44829883b391_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44829883b391_30.action = .yes ∧ qualification check_44829883b391_30 e = .yes :=
  review_iff check_44829883b391_30 e
example : tests check_44829883b391_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第三十六条（节选）　因生产工艺上的连续性或者其他特殊原因，确需连续施工的，应当依法办理报批手续，通告附近居民，并采取必要措施，减少扰民；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44829883b391_36 : Rule :=
  ⟨"因生产工艺上的连续性或者其他特殊原因，确需连续施工的，", "本分句依上下文确定的适用主体", "依法", "办理报批手续，通告附近居民，并采取必要措施，减少扰民", .duty⟩
theorem rule_44829883b391_36 (e : Evidence) :
    review check_44829883b391_36 e = outcome check_44829883b391_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_44829883b391_36.context = .yes ∧ e.party check_44829883b391_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44829883b391_36.action = .yes ∧ qualification check_44829883b391_36 e = .yes :=
  review_iff check_44829883b391_36 e
example : tests check_44829883b391_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第十八条（节选）　市、县级人民政府有关部门或者管理机构应当根据漳泽湖水生动物、水生植物和鸟类的生物学特点，采取湖泊水生植物种植、岸带植被种群结构优化、水生植物增殖放流以及水鸟栖息地营建等措施，恢复漳泽湖生物生境，增加物种多样性，促进种群群落稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a782ba9ca328_18 : Rule :=
  ⟨"市、县级人民政府有关部门或者管理机构", "市、县级人民政府有关部门或者管理机构", "", "根据漳泽湖水生动物、水生植物和鸟类的生物学特点，采取湖泊水生植物种植、岸带植被种群结构优化、水生植物增殖放流以及水鸟栖息地营建等措施，恢复漳泽湖生物生境，增加物种多样性，促进种群群落稳定", .duty⟩
theorem rule_a782ba9ca328_18 (e : Evidence) :
    review check_a782ba9ca328_18 e = outcome check_a782ba9ca328_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a782ba9ca328_18.context = .yes ∧ e.party check_a782ba9ca328_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a782ba9ca328_18.action = .yes ∧ qualification check_a782ba9ca328_18 e = .yes :=
  review_iff check_a782ba9ca328_18 e
example : tests check_a782ba9ca328_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第三十三条（节选）　大件垃圾、装修垃圾不得投放至生活垃圾收集容器内。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_49cfae28f287_33 : Rule :=
  ⟨"大件垃圾、装修垃圾", "本分句依上下文确定的适用主体", "", "投放至生活垃圾收集容器内", .ban⟩
theorem rule_49cfae28f287_33 (e : Evidence) :
    review check_49cfae28f287_33 e = outcome check_49cfae28f287_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_49cfae28f287_33.context = .yes ∧ e.party check_49cfae28f287_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49cfae28f287_33.action = .yes ∧ qualification check_49cfae28f287_33 e = .yes :=
  review_iff check_49cfae28f287_33 e
example : tests check_49cfae28f287_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第四十条（节选）　分类收集、运输的生活垃圾应当分类处理，提高资源回收利用率和资源化水平，促进循环利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_49cfae28f287_40 : Rule :=
  ⟨"分类收集、运输的生活垃圾", "本分句依上下文确定的适用主体", "", "分类处理，提高资源回收利用率和资源化水平，促进循环利用", .duty⟩
theorem rule_49cfae28f287_40 (e : Evidence) :
    review check_49cfae28f287_40 e = outcome check_49cfae28f287_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_49cfae28f287_40.context = .yes ∧ e.party check_49cfae28f287_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49cfae28f287_40.action = .yes ∧ qualification check_49cfae28f287_40 e = .yes :=
  review_iff check_49cfae28f287_40 e
example : tests check_49cfae28f287_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第二十二条（节选）　已登记的电动车被盗、遗失、灭失、不再使用以及因质量原因退车等情形，电动车所有人应当向公安机关交通管理部门申请办理注销登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3ddab4cf500_22 : Rule :=
  ⟨"已登记的电动车被盗、遗失、灭失、不再使用以及因质量原因退车等情形", "电动车所有人", "", "向公安机关交通管理部门申请办理注销登记", .duty⟩
theorem rule_f3ddab4cf500_22 (e : Evidence) :
    review check_f3ddab4cf500_22 e = outcome check_f3ddab4cf500_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3ddab4cf500_22.context = .yes ∧ e.party check_f3ddab4cf500_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3ddab4cf500_22.action = .yes ∧ qualification check_f3ddab4cf500_22 e = .yes :=
  review_iff check_f3ddab4cf500_22 e
example : tests check_f3ddab4cf500_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第三十九条（节选）　见义勇为人员或者其父母、配偶、子女人身、财产安全受到威胁，或者见义勇为人员荣誉、名誉受到侵害的，公安机关应当依法采取措施予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_510a1c28f8af_39 : Rule :=
  ⟨"见义勇为人员或者其父母、配偶、子女人身、财产安全受到威胁，或者见义勇为人员荣誉、名誉受到侵害的", "公安机关", "依法", "采取措施予以保护", .duty⟩
theorem rule_510a1c28f8af_39 (e : Evidence) :
    review check_510a1c28f8af_39 e = outcome check_510a1c28f8af_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_510a1c28f8af_39.context = .yes ∧ e.party check_510a1c28f8af_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510a1c28f8af_39.action = .yes ∧ qualification check_510a1c28f8af_39 e = .yes :=
  review_iff check_510a1c28f8af_39 e
example : tests check_510a1c28f8af_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
