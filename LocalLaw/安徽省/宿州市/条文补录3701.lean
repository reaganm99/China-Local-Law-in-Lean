import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第十八条（节选）　常务委员会在每次会议审议法规案的二十日前，应当由法制工作委员会将法规草案或者草案修改稿送省人民代表大会常务委员会法制工作委员会征求意见。
事前履责分支核对
-/
def check_a743fc9b5b9e_18 : Rule := ⟨"常务委员会在每次会议审议法规案的二十日前", .before, "", .duty, "由法制工作委员会将法规草案或者草案修改稿送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_a743fc9b5b9e_18 (e : Evidence) :
    favorable (review check_a743fc9b5b9e_18 e) ↔ supported check_a743fc9b5b9e_18 e :=
  review_iff check_a743fc9b5b9e_18 e
example : tests check_a743fc9b5b9e_18 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第二十一条（节选）　非国有的淮海战役不可移动红色物质资源有损毁危险，保护责任人不具备修缮能力的，市、县（区）人民政府应当给予帮助。
条件履责分支核对
-/
def check_194f2de6a466_21 : Rule := ⟨"非国有的淮海战役不可移动红色物质资源有损毁危险，保护责任人不具备修缮能力的", .caseFact, "市、县（区）人民政府", .duty, "给予帮助"⟩
theorem rule_194f2de6a466_21 (e : Evidence) :
    favorable (review check_194f2de6a466_21 e) ↔ supported check_194f2de6a466_21 e :=
  review_iff check_194f2de6a466_21 e
example : tests check_194f2de6a466_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第十七条（节选）　已确定的集中式饮用水水源地，因公共利益需要确需调整的或者不符合国家有关标准、规范，不能保障供水安全的，市、县（区）人民政府应当按照本条例的规定确定新的水源地，对原有水源地予以调整或者关闭。
条件履责分支核对
-/
def check_3287b0b949c7_17 : Rule := ⟨"已确定的集中式饮用水水源地，因公共利益需要确需调整的或者不符合国家有关标准、规范，不能保障供水安全的", .caseFact, "市、县（区）人民政府", .duty, "按照本条例的规定确定新的水源地，对原有水源地予以调整或者关闭"⟩
theorem rule_3287b0b949c7_17 (e : Evidence) :
    favorable (review check_3287b0b949c7_17 e) ↔ supported check_3287b0b949c7_17 e :=
  review_iff check_3287b0b949c7_17 e
example : tests check_3287b0b949c7_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第三十条（节选）　因保护饮用水水源地，使公民、法人或者其他组织的合法权益受到损害的，应当依法予以补偿。
条件履责分支核对
-/
def check_3287b0b949c7_30 : Rule := ⟨"因保护饮用水水源地，使公民、法人或者其他组织的合法权益受到损害的", .caseFact, "", .duty, "依法予以补偿"⟩
theorem rule_3287b0b949c7_30 (e : Evidence) :
    favorable (review check_3287b0b949c7_30 e) ↔ supported check_3287b0b949c7_30 e :=
  review_iff check_3287b0b949c7_30 e
example : tests check_3287b0b949c7_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
