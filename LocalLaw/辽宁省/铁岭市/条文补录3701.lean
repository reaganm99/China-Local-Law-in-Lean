import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第三十七条（节选）　常务委员会收到提请审议的地方性法规案后，主任会议先交有关的专门委员会审议的，有关的专门委员会应当对地方性法规案的立法必要性、主要内容和体例的可行性以及是否列入会议议程等进行审议，提出意见，向主任会议报告。
条件履责分支核对
-/
def check_7ec78885903d_37 : Rule := ⟨"常务委员会收到提请审议的地方性法规案后，主任会议先交有关的专门委员会审议的", .caseFact, "有关的专门委员会", .duty, "对地方性法规案的立法必要性、主要内容和体例的可行性以及是否列入会议议程等进行审议，提出意见，向主任会议报告"⟩
theorem rule_7ec78885903d_37 (e : Evidence) :
    favorable (review check_7ec78885903d_37 e) ↔ supported check_7ec78885903d_37 e :=
  review_iff check_7ec78885903d_37 e
example : tests check_7ec78885903d_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第十六条（节选）　对违法的建筑物、构筑物、设施等需要强制拆除的，应当由行政机关予以公告，限期当事人自行拆除。
条件履责分支核对
-/
def check_833ce8ac83b0_16 : Rule := ⟨"对违法的建筑物、构筑物、设施等需要强制拆除的", .caseFact, "", .duty, "由行政机关予以公告，限期当事人自行拆除"⟩
theorem rule_833ce8ac83b0_16 (e : Evidence) :
    favorable (review check_833ce8ac83b0_16 e) ↔ supported check_833ce8ac83b0_16 e :=
  review_iff check_833ce8ac83b0_16 e
example : tests check_833ce8ac83b0_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第二十七条（节选）　物业管理区域内业主人数较多的，可以以幢、单元或者楼层等为单位，推选业主代表参加业主大会会议。
条件授权分支核对
-/
def check_834934156f6d_27 : Rule := ⟨"物业管理区域内业主人数较多的", .caseFact, "", .permission, "以幢、单元或者楼层等为单位，推选业主代表参加业主大会会议"⟩
theorem rule_834934156f6d_27 (e : Evidence) :
    favorable (review check_834934156f6d_27 e) ↔ supported check_834934156f6d_27 e :=
  review_iff check_834934156f6d_27 e
example : tests check_834934156f6d_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
