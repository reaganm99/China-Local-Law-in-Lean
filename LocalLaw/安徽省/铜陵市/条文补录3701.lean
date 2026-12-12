import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第六条（节选）　由政府法制工作机构或者政府有关部门牵头起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_18a350655311_6 : Rule := ⟨"由政府法制工作机构或者政府有关部门牵头起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作机构", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_18a350655311_6 (e : Evidence) :
    favorable (review check_18a350655311_6 e) ↔ supported check_18a350655311_6 e :=
  review_iff check_18a350655311_6 e
example : tests check_18a350655311_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第三十条（节选）　法规部分条文被修改或者废止的，应当公布修改或者废止的决定，并同时公布新的法规文本。
条件履责分支核对
-/
def check_18a350655311_30 : Rule := ⟨"法规部分条文被修改或者废止的", .caseFact, "", .duty, "公布修改或者废止的决定，并同时公布新的法规文本"⟩
theorem rule_18a350655311_30 (e : Evidence) :
    favorable (review check_18a350655311_30 e) ↔ supported check_18a350655311_30 e :=
  review_iff check_18a350655311_30 e
example : tests check_18a350655311_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第十二条（节选）　建设项目需要安装住宅电梯的，电梯安装单位在申报监督检验时，应当提供建设单位或者监理单位出具的住宅电梯机房、井道、底坑、通道等土建工程施工质量验收材料。
当时履责分支核对
-/
def check_4863eca0bb04_12 : Rule := ⟨"建设项目需要安装住宅电梯的，电梯安装单位在申报监督检验时", .atEvent, "", .duty, "提供建设单位或者监理单位出具的住宅电梯机房、井道、底坑、通道等土建工程施工质量验收材料"⟩
theorem rule_4863eca0bb04_12 (e : Evidence) :
    favorable (review check_4863eca0bb04_12 e) ↔ supported check_4863eca0bb04_12 e :=
  review_iff check_4863eca0bb04_12 e
example : tests check_4863eca0bb04_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第十一条（节选）　编制环境影响报告书、环境影响报告表的建设项目竣工后，建设单位应当按照规定，对配套建设的扬尘污染防治设施进行验收。
事后履责分支核对
-/
def check_94eb813a40e6_11 : Rule := ⟨"编制环境影响报告书、环境影响报告表的建设项目竣工后", .after, "建设单位", .duty, "按照规定，对配套建设的扬尘污染防治设施进行验收"⟩
theorem rule_94eb813a40e6_11 (e : Evidence) :
    favorable (review check_94eb813a40e6_11 e) ↔ supported check_94eb813a40e6_11 e :=
  review_iff check_94eb813a40e6_11 e
example : tests check_94eb813a40e6_11 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
