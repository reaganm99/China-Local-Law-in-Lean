import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第四十条（节选）　已经实施开发的，应当加强保护，严格控制开发强度。
条件履责分支核对
-/
def check_26db3c0682d0_40 : Rule := ⟨"已经实施开发的", .caseFact, "", .duty, "加强保护，严格控制开发强度"⟩
theorem rule_26db3c0682d0_40 (e : Evidence) :
    favorable (review check_26db3c0682d0_40 e) ↔ supported check_26db3c0682d0_40 e :=
  review_iff check_26db3c0682d0_40 e
example : tests check_26db3c0682d0_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第十七条（节选）　纳入保护名录的保护对象严重损毁或者灭失，或者保护层级和类型发生变化的，市住房和城乡建设主管部门应当会同市文物主管部门及时提出保护名录调整方案，报送市人民政府审批。
条件履责分支核对
-/
def check_9134ee6f3886_17 : Rule := ⟨"纳入保护名录的保护对象严重损毁或者灭失，或者保护层级和类型发生变化的", .caseFact, "市住房和城乡建设主管部门", .duty, "会同市文物主管部门及时提出保护名录调整方案，报送市人民政府审批"⟩
theorem rule_9134ee6f3886_17 (e : Evidence) :
    favorable (review check_9134ee6f3886_17 e) ↔ supported check_9134ee6f3886_17 e :=
  review_iff check_9134ee6f3886_17 e
example : tests check_9134ee6f3886_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第四十五条（节选）　在开展城市规划和建设时，应当注重融入能够凸显柳州历史文化特色的元素，推动历史文化传承与城市形象提升相融合。
当时履责分支核对
-/
def check_9134ee6f3886_45 : Rule := ⟨"在开展城市规划和建设时", .atEvent, "", .duty, "注重融入能够凸显柳州历史文化特色的元素，推动历史文化传承与城市形象提升相融合"⟩
theorem rule_9134ee6f3886_45 (e : Evidence) :
    favorable (review check_9134ee6f3886_45 e) ↔ supported check_9134ee6f3886_45 e :=
  review_iff check_9134ee6f3886_45 e
example : tests check_9134ee6f3886_45 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第十四条（节选）　新建室外公共停车场，具备条件的，应当配植庇荫乔木、绿化隔离带、铺设植草地坪。
条件履责分支核对
-/
def check_ee089d6b8452_14 : Rule := ⟨"新建室外公共停车场，具备条件的", .caseFact, "", .duty, "配植庇荫乔木、绿化隔离带、铺设植草地坪"⟩
theorem rule_ee089d6b8452_14 (e : Evidence) :
    favorable (review check_ee089d6b8452_14 e) ↔ supported check_ee089d6b8452_14 e :=
  review_iff check_ee089d6b8452_14 e
example : tests check_ee089d6b8452_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第十九条（节选）　建设工程竣工验收前，建设单位应当拆除绿化用地范围内的临时设施，清理和平整场地。
事前履责分支核对
-/
def check_ee089d6b8452_19 : Rule := ⟨"建设工程竣工验收前", .before, "建设单位", .duty, "拆除绿化用地范围内的临时设施，清理和平整场地"⟩
theorem rule_ee089d6b8452_19 (e : Evidence) :
    favorable (review check_ee089d6b8452_19 e) ↔ supported check_ee089d6b8452_19 e :=
  review_iff check_ee089d6b8452_19 e
example : tests check_ee089d6b8452_19 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_625dff11d637_43 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_625dff11d637_43 (e : Evidence) :
    favorable (review check_625dff11d637_43 e) ↔ supported check_625dff11d637_43 e :=
  review_iff check_625dff11d637_43 e
example : tests check_625dff11d637_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
