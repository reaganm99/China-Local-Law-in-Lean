import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第四十三条（节选）　卫生健康、医疗保障、民政部门应当支持养老机构、居家社区养老服务组织在其内部设置医疗卫生机构，建立健全医疗卫生机构与居家养老服务组织的合作机制，按照规定纳入医保定点协议管理，并为入住养老机构的老年人提供下列服务：（一）提供健康管理、住院治疗、康复护理、安宁疗护等服务；（二）鼓励医疗卫生机构运用先进技术提供远程医疗会诊等服务；（三）在养老机构内设的医疗卫生机构就医发生的医疗费用，按照医疗保险的相关规定结算。
连续编号分项核对·列举事项的分项归属
-/
def check_cb2e96c044b7_43 : Rule :=
  ⟨"卫生健康、医疗保障、民政部门应当支持养老机构、居家社区养老服务组织在其内部设置医疗卫生机构，建立健全医疗卫生机构与居家养老服务组织的合作机制，按照规定纳入医保定点协议管理，并为入住养老机构的老年人提供下列服务：", .candidate, ["提供健康管理、住院治疗、康复护理、安宁疗护等服务", "鼓励医疗卫生机构运用先进技术提供远程医疗会诊等服务", "在养老机构内设的医疗卫生机构就医发生的医疗费用，按照医疗保险的相关规定结算"]⟩
theorem rule_cb2e96c044b7_43 (e : Evidence) :
    confirmed check_cb2e96c044b7_43 e = true ↔ e.sameCase = true ∧ e.common check_cb2e96c044b7_43.head = .yes ∧
      (∃ s ∈ check_cb2e96c044b7_43.items, matched check_cb2e96c044b7_43 e s = true) ∧
      (requiresAll check_cb2e96c044b7_43.mode = true → ∀ s ∈ check_cb2e96c044b7_43.items, accounted check_cb2e96c044b7_43 e s = true) :=
  confirmed_iff check_cb2e96c044b7_43 e
set_option maxRecDepth 4096 in
example : tests check_cb2e96c044b7_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第九条（节选）　在保护生态环境方面，自觉遵守下列文明行为规范：（一）节约资源，减少垃圾的产生；（二）优先购买使用节能电器、节水器具等环保产品，减少使用高污染、高环境风险产品；（三）不得随意倾倒、抛洒、堆放或者焚烧生活垃圾；（四）维护水、土壤生态环境，不得向河流、河涌、湖泊等水域和耕地、园地、林地、草地等农用地以及湿地等区域排放排泄物、废弃物以及未达排放标准的污染物；（五）爱护花草树木，不乱刻画，未经允许不得移栽、攀折、采摘；（六）爱护野生动物，不得违法猎捕、交易、运输、食用、利用野生动物及其制品；（七）其他保护生态环境的文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_8449a2a20fc1_9 : Rule :=
  ⟨"在保护生态环境方面，自觉遵守下列文明行为规范：", .candidate, ["节约资源，减少垃圾的产生", "优先购买使用节能电器、节水器具等环保产品，减少使用高污染、高环境风险产品", "不得随意倾倒、抛洒、堆放或者焚烧生活垃圾", "维护水、土壤生态环境，不得向河流、河涌、湖泊等水域和耕地、园地、林地、草地等农用地以及湿地等区域排放排泄物、废弃物以及未达排放标准的污染物", "爱护花草树木，不乱刻画，未经允许不得移栽、攀折、采摘", "爱护野生动物，不得违法猎捕、交易、运输、食用、利用野生动物及其制品", "其他保护生态环境的文明行为规范"]⟩
theorem rule_8449a2a20fc1_9 (e : Evidence) :
    confirmed check_8449a2a20fc1_9 e = true ↔ e.sameCase = true ∧ e.common check_8449a2a20fc1_9.head = .yes ∧
      (∃ s ∈ check_8449a2a20fc1_9.items, matched check_8449a2a20fc1_9 e s = true) ∧
      (requiresAll check_8449a2a20fc1_9.mode = true → ∀ s ∈ check_8449a2a20fc1_9.items, accounted check_8449a2a20fc1_9 e s = true) :=
  confirmed_iff check_8449a2a20fc1_9 e
set_option maxRecDepth 4096 in
example : tests check_8449a2a20fc1_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第十六条（节选）　禁止任何单位和个人实施下列破坏海绵城市设施、监测设施或者影响其海绵功能的行为：（一）擅自挖掘、拆除、改动、占用海绵城市设施和监测设施；（二）向雨水管网、雨水检查井和其他海绵城市设施内排入污水或者倾倒垃圾、渣土、施工泥浆等废弃物；（三）损毁海绵城市设施和监测设施，或者其他导致海绵城市设施和监测设施损坏、使其海绵功能严重丧失的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_8bd2d2edc5cc_16 : Rule :=
  ⟨"禁止任何单位和个人实施下列破坏海绵城市设施、监测设施或者影响其海绵功能的行为：", .prohibited, ["擅自挖掘、拆除、改动、占用海绵城市设施和监测设施", "向雨水管网、雨水检查井和其他海绵城市设施内排入污水或者倾倒垃圾、渣土、施工泥浆等废弃物", "损毁海绵城市设施和监测设施，或者其他导致海绵城市设施和监测设施损坏、使其海绵功能严重丧失的行为"]⟩
theorem rule_8bd2d2edc5cc_16 (e : Evidence) :
    confirmed check_8bd2d2edc5cc_16 e = true ↔ e.sameCase = true ∧ e.common check_8bd2d2edc5cc_16.head = .yes ∧
      (∃ s ∈ check_8bd2d2edc5cc_16.items, matched check_8bd2d2edc5cc_16 e s = true) ∧
      (requiresAll check_8bd2d2edc5cc_16.mode = true → ∀ s ∈ check_8bd2d2edc5cc_16.items, accounted check_8bd2d2edc5cc_16 e s = true) :=
  confirmed_iff check_8bd2d2edc5cc_16 e
set_option maxRecDepth 4096 in
example : tests check_8bd2d2edc5cc_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
