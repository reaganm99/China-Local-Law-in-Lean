import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第三十八条（节选）　常务委员会收到提请审议的地方性法规案后，主任会议先交有关的专门委员会审议的，有关的专门委员会应当对地方性法规案的立法必要性、主要内容和体例的可行性以及是否列入会议议程等进行审议，提出意见，向主任会议报告。
条件履责分支核对
-/
def check_d7aad9c26b2b_38 : Rule := ⟨"常务委员会收到提请审议的地方性法规案后，主任会议先交有关的专门委员会审议的", .caseFact, "有关的专门委员会", .duty, "对地方性法规案的立法必要性、主要内容和体例的可行性以及是否列入会议议程等进行审议，提出意见，向主任会议报告"⟩
theorem rule_d7aad9c26b2b_38 (e : Evidence) :
    favorable (review check_d7aad9c26b2b_38 e) ↔ supported check_d7aad9c26b2b_38 e :=
  review_iff check_d7aad9c26b2b_38 e
example : tests check_d7aad9c26b2b_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第十四条（节选）　广播、电视、报纸、电信、网络等媒体收到市、县气象主管机构所属的气象台站发布的灾害性天气警报和气象灾害预警信号后，应当按照有关规定及时、准确向社会公众播发或者刊登，并根据当地气象台站的要求及时增播、插播或者刊播。
事后履责分支核对
-/
def check_8191661c3847_14 : Rule := ⟨"广播、电视、报纸、电信、网络等媒体收到市、县气象主管机构所属的气象台站发布的灾害性天气警报和气象灾害预警信号后", .after, "", .duty, "按照有关规定及时、准确向社会公众播发或者刊登，并根据当地气象台站的要求及时增播、插播或者刊播"⟩
theorem rule_8191661c3847_14 (e : Evidence) :
    favorable (review check_8191661c3847_14 e) ↔ supported check_8191661c3847_14 e :=
  review_iff check_8191661c3847_14 e
example : tests check_8191661c3847_14 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
