import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第三十一条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经一次常务委员会会议审议即交付表决；
条件授权分支核对
-/
def check_8dabf71afec6_31 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议即交付表决"⟩
theorem rule_8dabf71afec6_31 (e : Evidence) :
    favorable (review check_8dabf71afec6_31 e) ↔ supported check_8dabf71afec6_31 e :=
  review_iff check_8dabf71afec6_31 e
example : tests check_8dabf71afec6_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第二十九条（节选）　对反对意见比较集中的，城乡规划主管部门应当重新组织论证，论证结果向社会公开。
条件履责分支核对
-/
def check_a351da003a05_29 : Rule := ⟨"对反对意见比较集中的", .caseFact, "城乡规划主管部门", .duty, "重新组织论证，论证结果向社会公开"⟩
theorem rule_a351da003a05_29 (e : Evidence) :
    favorable (review check_a351da003a05_29 e) ↔ supported check_a351da003a05_29 e :=
  review_iff check_a351da003a05_29 e
example : tests check_a351da003a05_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第十条（节选）　编制重大建设项目布局规划、开发区和新区等产业聚集区规划以及工业、农业、畜牧业、林草业、能源、交通运输、旅游、自然资源开发等专项规划，涉及水资源开发利用的，应当进行规划水资源论证，编制规划水资源论证报告书。
条件履责分支核对
-/
def check_96c2df1d4fe3_10 : Rule := ⟨"编制重大建设项目布局规划、开发区和新区等产业聚集区规划以及工业、农业、畜牧业、林草业、能源、交通运输、旅游、自然资源开发等专项规划，涉及水资源开发利用的", .caseFact, "", .duty, "进行规划水资源论证，编制规划水资源论证报告书"⟩
theorem rule_96c2df1d4fe3_10 (e : Evidence) :
    favorable (review check_96c2df1d4fe3_10 e) ↔ supported check_96c2df1d4fe3_10 e :=
  review_iff check_96c2df1d4fe3_10 e
example : tests check_96c2df1d4fe3_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第三十五条（节选）　宾馆、饭店、商场等综合性设施、国家机关、企业事业单位以及住宅小区，符合国家和省规定条件的，应当配套建设再生水利用设施。
条件履责分支核对
-/
def check_96c2df1d4fe3_35 : Rule := ⟨"宾馆、饭店、商场等综合性设施、国家机关、企业事业单位以及住宅小区，符合国家和省规定条件的", .caseFact, "", .duty, "配套建设再生水利用设施"⟩
theorem rule_96c2df1d4fe3_35 (e : Evidence) :
    favorable (review check_96c2df1d4fe3_35 e) ↔ supported check_96c2df1d4fe3_35 e :=
  review_iff check_96c2df1d4fe3_35 e
example : tests check_96c2df1d4fe3_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
