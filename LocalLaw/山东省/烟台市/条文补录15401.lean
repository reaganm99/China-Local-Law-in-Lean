import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第十一条（节选）　生产经营单位的其他相关负责人在履行各自岗位业务工作职责的同时，对分管或者负责范围内的安全生产工作负直接管理责任，并结合本单位实际履行下列职责：（一）每月至少组织一次分管或者负责范围内的安全生产工作检查，研究解决存在的问题；（二）对检查发现的问题隐患及时向主要负责人、分管安全生产工作负责人或者安全总监报告和通报，提出整改措施意见，落实整改责任；（三）每年向本单位报告一次分管或者负责范围内的安全生产责任制、安全生产规章制度建立和执行情况。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_a3518b1c0700_11 : Rule :=
  ⟨"生产经营单位的其他相关负责人在履行各自岗位业务工作职责的同时，对分管或者负责范围内的安全生产工作负直接管理责任，并结合本单位实际履行下列职责：", .role, ["每月至少组织一次分管或者负责范围内的安全生产工作检查，研究解决存在的问题", "对检查发现的问题隐患及时向主要负责人、分管安全生产工作负责人或者安全总监报告和通报，提出整改措施意见，落实整改责任", "每年向本单位报告一次分管或者负责范围内的安全生产责任制、安全生产规章制度建立和执行情况"]⟩
theorem rule_a3518b1c0700_11 (e : Evidence) :
    confirmed check_a3518b1c0700_11 e = true ↔ e.sameCase = true ∧ e.common check_a3518b1c0700_11.head = .yes ∧
      (∃ s ∈ check_a3518b1c0700_11.items, matched check_a3518b1c0700_11 e s = true) ∧
      (requiresAll check_a3518b1c0700_11.mode = true → ∀ s ∈ check_a3518b1c0700_11.items, accounted check_a3518b1c0700_11 e s = true) :=
  confirmed_iff check_a3518b1c0700_11 e
set_option maxRecDepth 4096 in
example : tests check_a3518b1c0700_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第三十七条（节选）　海上休闲船舶航行、停泊、作业期间除应当遵守本条例第二十七条第一项至第七项规定外，还应当遵守下列安全规定：（一）在公布的海上休闲活动区域内活动；（二）在开航前对乘客进行航前安全教育，并督促乘客按照规范要求穿着救生衣、乘坐船舶；（三）驶出船舶停靠点前及返航后，分别向驶离或者抵达地相应主管部门报告，同时向公安机关进行治安报备；（四）未经批准，不得拖曳空中或者水面设施；（五）法律、法规规定的其他要求。
连续编号分项核对·逐项要求的履行记录
-/
def check_f8f28f0c95a6_37 : Rule :=
  ⟨"海上休闲船舶航行、停泊、作业期间除应当遵守本条例第二十七条第一项至第七项规定外，还应当遵守下列安全规定：", .duty, ["在公布的海上休闲活动区域内活动", "在开航前对乘客进行航前安全教育，并督促乘客按照规范要求穿着救生衣、乘坐船舶", "驶出船舶停靠点前及返航后，分别向驶离或者抵达地相应主管部门报告，同时向公安机关进行治安报备", "未经批准，不得拖曳空中或者水面设施", "法律、法规规定的其他要求"]⟩
theorem rule_f8f28f0c95a6_37 (e : Evidence) :
    confirmed check_f8f28f0c95a6_37 e = true ↔ e.sameCase = true ∧ e.common check_f8f28f0c95a6_37.head = .yes ∧
      (∃ s ∈ check_f8f28f0c95a6_37.items, matched check_f8f28f0c95a6_37 e s = true) ∧
      (requiresAll check_f8f28f0c95a6_37.mode = true → ∀ s ∈ check_f8f28f0c95a6_37.items, accounted check_f8f28f0c95a6_37 e s = true) :=
  confirmed_iff check_f8f28f0c95a6_37 e
set_option maxRecDepth 4096 in
example : tests check_f8f28f0c95a6_37 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第十七条（节选）　海洋牧场海域内从事生产经营活动，应当防止、减少环境污染和生态破坏，并遵守下列规定：（一）从事海水养殖的，应当科学确定养殖种类和养殖密度，防止造成海洋环境污染；（二）从事渔业捕捞的，应当遵守渔具准入、捕捞限额等管理规定，保持生物种群、资源平衡；（三）从事观光、垂钓、娱乐等休闲经营活动的，应当采取合法的方式，防止破坏渔业资源和生态环境；（四）法律、法规规定的其他要求。
连续编号分项核对·逐项要求的履行记录
-/
def check_2775d25e9fc9_17 : Rule :=
  ⟨"海洋牧场海域内从事生产经营活动，应当防止、减少环境污染和生态破坏，并遵守下列规定：", .duty, ["从事海水养殖的，应当科学确定养殖种类和养殖密度，防止造成海洋环境污染", "从事渔业捕捞的，应当遵守渔具准入、捕捞限额等管理规定，保持生物种群、资源平衡", "从事观光、垂钓、娱乐等休闲经营活动的，应当采取合法的方式，防止破坏渔业资源和生态环境", "法律、法规规定的其他要求"]⟩
theorem rule_2775d25e9fc9_17 (e : Evidence) :
    confirmed check_2775d25e9fc9_17 e = true ↔ e.sameCase = true ∧ e.common check_2775d25e9fc9_17.head = .yes ∧
      (∃ s ∈ check_2775d25e9fc9_17.items, matched check_2775d25e9fc9_17 e s = true) ∧
      (requiresAll check_2775d25e9fc9_17.mode = true → ∀ s ∈ check_2775d25e9fc9_17.items, accounted check_2775d25e9fc9_17 e s = true) :=
  confirmed_iff check_2775d25e9fc9_17 e
set_option maxRecDepth 4096 in
example : tests check_2775d25e9fc9_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
