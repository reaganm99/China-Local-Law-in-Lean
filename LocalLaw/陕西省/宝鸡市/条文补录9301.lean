import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第十九条（节选）　对规范性文件进行审查，发现存在下列明显不适当情形的，应当提出意见：（一）明显违背社会主义核心价值观和公序良俗；（二）对公民、法人或者其他组织的权利义务的规定明显不合理；（三）采取的措施与其目的不符合比例原则；（四）因现实情况发生重大变化而不宜继续施行；（五）其他明显不适当的情形。
按项核对办理要求
-/
def check_f87f02e04862_19 : Rule :=
  ⟨"对规范性文件进行审查，发现存在下列明显不适当情形的，应当提出意见：", .duty, ["明显违背社会主义核心价值观和公序良俗", "对公民、法人或者其他组织的权利义务的规定明显不合理", "采取的措施与其目的不符合比例原则", "因现实情况发生重大变化而不宜继续施行", "其他明显不适当的情形"]⟩
theorem rule_f87f02e04862_19 (i : Nat) (e : Evidence) :
    review check_f87f02e04862_19 i e = positive check_f87f02e04862_19.mode ↔
    e.scope check_f87f02e04862_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f87f02e04862_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f87f02e04862_19 i e
example : tests check_f87f02e04862_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第二十三条（节选）　制定机关未按照审查意见或者处理计划对规范性文件予以修改、废止的，备案审查机构应当依法向常委会主任会议提出下列议案、建议，由常委会主任会议决定提请常委会审议决定：（一）要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善，或者要求制定机关进行清理；（三）依法予以撤销；（四）依法作出解释。
按项核对办理要求
-/
def check_f87f02e04862_23 : Rule :=
  ⟨"制定机关未按照审查意见或者处理计划对规范性文件予以修改、废止的，备案审查机构应当依法向常委会主任会议提出下列议案、建议，由常委会主任会议决定提请常委会审议决定：", .duty, ["要求制定机关限期修改或者废止", "要求制定机关自行修改完善，或者要求制定机关进行清理", "依法予以撤销", "依法作出解释"]⟩
theorem rule_f87f02e04862_23 (i : Nat) (e : Evidence) :
    review check_f87f02e04862_23 i e = positive check_f87f02e04862_23.mode ↔
    e.scope check_f87f02e04862_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f87f02e04862_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f87f02e04862_23 i e
example : tests check_f87f02e04862_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第八条（节选）　在本市立法活动中，下列事项，由市人民代表大会制定地方性法规：（一）法律规定应当由市人民代表大会制定地方性法规的事项；（二）涉及市人民代表大会职权的事项；（三）涉及本市行政区域特别重大事项。
按项核对地方立法事项
-/
def check_b74a5cc24ea3_8 : Rule :=
  ⟨"在本市立法活动中，下列事项，由市人民代表大会制定地方性法规：", .legislation, ["法律规定应当由市人民代表大会制定地方性法规的事项", "涉及市人民代表大会职权的事项", "涉及本市行政区域特别重大事项"]⟩
theorem rule_b74a5cc24ea3_8 (i : Nat) (e : Evidence) :
    review check_b74a5cc24ea3_8 i e = positive check_b74a5cc24ea3_8.mode ↔
    e.scope check_b74a5cc24ea3_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b74a5cc24ea3_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b74a5cc24ea3_8 i e
example : tests check_b74a5cc24ea3_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
