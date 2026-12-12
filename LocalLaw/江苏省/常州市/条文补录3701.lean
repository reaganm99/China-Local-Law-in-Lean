import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第四十一条（节选）　地方性法规案提出后，列入常务委员会会议议程前，主任会议先交有关专门委员会审议或者常务委员会工作机构审查的，有关专门委员会和常务委员会工作机构应当在规定的时间内提出意见。
条件履责分支核对
-/
def check_35f278c2ae71_41 : Rule := ⟨"地方性法规案提出后，列入常务委员会会议议程前，主任会议先交有关专门委员会审议或者常务委员会工作机构审查的", .caseFact, "有关专门委员会和常务委员会工作机构", .duty, "在规定的时间内提出意见"⟩
theorem rule_35f278c2ae71_41 (e : Evidence) :
    favorable (review check_35f278c2ae71_41 e) ↔ supported check_35f278c2ae71_41 e :=
  review_iff check_35f278c2ae71_41 e
example : tests check_35f278c2ae71_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第十五条（节选）　开挖施工的地下管线工程覆土前，或者非开挖施工的地下管线工程投入使用前，建设单位应当委托具有相应测绘资质的单位进行竣工测量。
事前履责分支核对
-/
def check_365cc74902ec_15 : Rule := ⟨"开挖施工的地下管线工程覆土前，或者非开挖施工的地下管线工程投入使用前", .before, "建设单位", .duty, "委托具有相应测绘资质的单位进行竣工测量"⟩
theorem rule_365cc74902ec_15 (e : Evidence) :
    favorable (review check_365cc74902ec_15 e) ↔ supported check_365cc74902ec_15 e :=
  review_iff check_365cc74902ec_15 e
example : tests check_365cc74902ec_15 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第九条（节选）　编制详细规划时，规划编制部门应当根据城市绿地系统规划划定城市各类绿地控制线，明确具体界线等技术指标，向社会公布。
当时履责分支核对
-/
def check_262b98132db9_9 : Rule := ⟨"编制详细规划时", .atEvent, "规划编制部门", .duty, "根据城市绿地系统规划划定城市各类绿地控制线，明确具体界线等技术指标，向社会公布"⟩
theorem rule_262b98132db9_9 (e : Evidence) :
    favorable (review check_262b98132db9_9 e) ↔ supported check_262b98132db9_9 e :=
  review_iff check_262b98132db9_9 e
example : tests check_262b98132db9_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
