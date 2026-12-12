import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第七条（节选）　因公共利益或者重点项目建设等需要，确需变更原预留供电设施位置、走廊或者通道的，工程建设单位应当征求自然资源、住房和城乡建设、电力行政主管等部门和电网经营企业意见，并在符合电网专项规划前提下提供新的位置、走廊或者通道。
条件履责分支核对
-/
def check_8f5ab9f310b9_7 : Rule := ⟨"因公共利益或者重点项目建设等需要，确需变更原预留供电设施位置、走廊或者通道的", .caseFact, "工程建设单位", .duty, "征求自然资源、住房和城乡建设、电力行政主管等部门和电网经营企业意见，并在符合电网专项规划前提下提供新的位置、走廊或者通道"⟩
theorem rule_8f5ab9f310b9_7 (e : Evidence) :
    favorable (review check_8f5ab9f310b9_7 e) ↔ supported check_8f5ab9f310b9_7 e :=
  review_iff check_8f5ab9f310b9_7 e
example : tests check_8f5ab9f310b9_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第三十一条（节选）　有关的专门委员会审议或者常务委员会有关的工作机构审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的，应当提出处理意见。
条件履责分支核对
-/
def check_7ec086671e9d_31 : Rule := ⟨"有关的专门委员会审议或者常务委员会有关的工作机构审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_7ec086671e9d_31 (e : Evidence) :
    favorable (review check_7ec086671e9d_31 e) ↔ supported check_7ec086671e9d_31 e :=
  review_iff check_7ec086671e9d_31 e
example : tests check_7ec086671e9d_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第四十条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_7ec086671e9d_40 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_7ec086671e9d_40 (e : Evidence) :
    favorable (review check_7ec086671e9d_40 e) ↔ supported check_7ec086671e9d_40 e :=
  review_iff check_7ec086671e9d_40 e
example : tests check_7ec086671e9d_40 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第七条（节选）　市人民政府和博罗县人民政府向上级人民政府报请批准罗浮山风景名胜区总体规划或者其修改方案前，应当经本级人民代表大会常务委员会审议，常委会组成人员的审议意见交由本级人民政府研究处理。
事前履责分支核对
-/
def check_2f0eb137315d_7 : Rule := ⟨"市人民政府和博罗县人民政府向上级人民政府报请批准罗浮山风景名胜区总体规划或者其修改方案前", .before, "", .duty, "经本级人民代表大会常务委员会审议，常委会组成人员的审议意见交由本级人民政府研究处理"⟩
theorem rule_2f0eb137315d_7 (e : Evidence) :
    favorable (review check_2f0eb137315d_7 e) ↔ supported check_2f0eb137315d_7 e :=
  review_iff check_2f0eb137315d_7 e
example : tests check_2f0eb137315d_7 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第十条（节选）　编制城市、镇规划，规划范围与罗浮山风景名胜区存在交叉或者重合的，应当将风景名胜区总体规划的保护要求纳入城市、镇规划。
条件履责分支核对
-/
def check_2f0eb137315d_10 : Rule := ⟨"编制城市、镇规划，规划范围与罗浮山风景名胜区存在交叉或者重合的", .caseFact, "", .duty, "将风景名胜区总体规划的保护要求纳入城市、镇规划"⟩
theorem rule_2f0eb137315d_10 (e : Evidence) :
    favorable (review check_2f0eb137315d_10 e) ↔ supported check_2f0eb137315d_10 e :=
  review_iff check_2f0eb137315d_10 e
example : tests check_2f0eb137315d_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
