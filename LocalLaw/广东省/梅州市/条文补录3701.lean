import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第四十条（节选）　常务委员会收到提请审议的地方性法规案后，有关的专门委员会或者常务委员会有关工作机构应当提出审议意见或者初步审查意见，向主任会议报告。
事后履责分支核对
-/
def check_91a94061c1d1_40 : Rule := ⟨"常务委员会收到提请审议的地方性法规案后", .after, "有关的专门委员会或者常务委员会有关工作机构", .duty, "提出审议意见或者初步审查意见，向主任会议报告"⟩
theorem rule_91a94061c1d1_40 (e : Evidence) :
    favorable (review check_91a94061c1d1_40 e) ↔ supported check_91a94061c1d1_40 e :=
  review_iff check_91a94061c1d1_40 e
example : tests check_91a94061c1d1_40 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_91a94061c1d1_42 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_91a94061c1d1_42 (e : Evidence) :
    favorable (review check_91a94061c1d1_42 e) ↔ supported check_91a94061c1d1_42 e :=
  review_iff check_91a94061c1d1_42 e
example : tests check_91a94061c1d1_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第五十六条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规的出台时机、法规实施的社会效果、可能出现的问题等进行评估。
事前授权分支核对
-/
def check_91a94061c1d1_56 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规的出台时机、法规实施的社会效果、可能出现的问题等进行评估"⟩
theorem rule_91a94061c1d1_56 (e : Evidence) :
    favorable (review check_91a94061c1d1_56 e) ↔ supported check_91a94061c1d1_56 e :=
  review_iff check_91a94061c1d1_56 e
example : tests check_91a94061c1d1_56 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第十四条（节选）　第三类客家围龙屋申报列入客家围龙屋保护名录的，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
条件履责分支核对
-/
def check_45641bf89798_14 : Rule := ⟨"第三类客家围龙屋申报列入客家围龙屋保护名录的", .caseFact, "", .duty, "由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意"⟩
theorem rule_45641bf89798_14 (e : Evidence) :
    favorable (review check_45641bf89798_14 e) ↔ supported check_45641bf89798_14 e :=
  review_iff check_45641bf89798_14 e
example : tests check_45641bf89798_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
