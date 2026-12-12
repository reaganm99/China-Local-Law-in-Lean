import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第三十三条（节选）　无法避让的，应当采取修建野生动物通道、过鱼设施等措施，消除或者减少对野生动物的不利影响。
条件履责分支核对
-/
def check_0373655375c3_33 : Rule := ⟨"无法避让的", .caseFact, "", .duty, "采取修建野生动物通道、过鱼设施等措施，消除或者减少对野生动物的不利影响"⟩
theorem rule_0373655375c3_33 (e : Evidence) :
    favorable (review check_0373655375c3_33 e) ↔ supported check_0373655375c3_33 e :=
  review_iff check_0373655375c3_33 e
example : tests check_0373655375c3_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第三十一条（节选）　法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见。
条件履责分支核对
-/
def check_c2820e8b8453_31 : Rule := ⟨"法规案有关问题专业性较强，需要进行可行性评价的", .caseFact, "", .duty, "召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见"⟩
theorem rule_c2820e8b8453_31 (e : Evidence) :
    favorable (review check_c2820e8b8453_31 e) ↔ supported check_c2820e8b8453_31 e :=
  review_iff check_c2820e8b8453_31 e
example : tests check_c2820e8b8453_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第十四条（节选）　监理单位依据监理合同将建筑工地扬尘防治情况纳入日常工作，对施工单位未按照扬尘污染防治实施方案施工的，应当要求其立即改正，并及时报告建设单位和相关行政主管部门。
条件履责分支核对
-/
def check_f964e7431002_14 : Rule := ⟨"监理单位依据监理合同将建筑工地扬尘防治情况纳入日常工作，对施工单位未按照扬尘污染防治实施方案施工的", .caseFact, "", .duty, "要求其立即改正，并及时报告建设单位和相关行政主管部门"⟩
theorem rule_f964e7431002_14 (e : Evidence) :
    favorable (review check_f964e7431002_14 e) ↔ supported check_f964e7431002_14 e :=
  review_iff check_f964e7431002_14 e
example : tests check_f964e7431002_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第十三条（节选）　因湿地面积、类型、级别或者湿地生态功能丧失且不可恢复和修复等情况，确需调整湿地名录及保护范围的，应当依法进行调整。
条件履责分支核对
-/
def check_fa2fa2b150d9_13 : Rule := ⟨"因湿地面积、类型、级别或者湿地生态功能丧失且不可恢复和修复等情况，确需调整湿地名录及保护范围的", .caseFact, "", .duty, "依法进行调整"⟩
theorem rule_fa2fa2b150d9_13 (e : Evidence) :
    favorable (review check_fa2fa2b150d9_13 e) ↔ supported check_fa2fa2b150d9_13 e :=
  review_iff check_fa2fa2b150d9_13 e
example : tests check_fa2fa2b150d9_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第十六条（节选）　建设项目规划选址、选线审批或者核准时，涉及一般湿地的，应当征求市林业行政主管部门的意见。
条件履责分支核对
-/
def check_fa2fa2b150d9_16 : Rule := ⟨"建设项目规划选址、选线审批或者核准时，涉及一般湿地的", .caseFact, "", .duty, "征求市林业行政主管部门的意见"⟩
theorem rule_fa2fa2b150d9_16 (e : Evidence) :
    favorable (review check_fa2fa2b150d9_16 e) ↔ supported check_fa2fa2b150d9_16 e :=
  review_iff check_fa2fa2b150d9_16 e
example : tests check_fa2fa2b150d9_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第二十二条（节选）　将魏长城段落辟为参观游览区的，应当完善基础设施，设置安全警示标志，明确管理单位和保护责任。
条件履责分支核对
-/
def check_96824477e22c_22 : Rule := ⟨"将魏长城段落辟为参观游览区的", .caseFact, "", .duty, "完善基础设施，设置安全警示标志，明确管理单位和保护责任"⟩
theorem rule_96824477e22c_22 (e : Evidence) :
    favorable (review check_96824477e22c_22 e) ↔ supported check_96824477e22c_22 e :=
  review_iff check_96824477e22c_22 e
example : tests check_96824477e22c_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
