import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第三十九条（节选）　负有养犬管理职责的部门及其工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）为不符合条件的养犬人、养犬单位办理养犬登记等手续的；（二）对符合条件的养犬人、养犬单位，不予办理或者拖延办理养犬登记等手续的；（三）对接到的举报、投诉，未依法处理的；（四）将没收的犬只据为己有或者转送他人的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_f11c667e11e8_39 : Rule := ⟨"负有养犬管理职责的部门及其工作人员", "依法给予处分", none, none, .discipline,
    "为不符合条件的养犬人、养犬单位办理养犬登记等手续的", ["对符合条件的养犬人、养犬单位，不予办理或者拖延办理养犬登记等手续的", "对接到的举报、投诉，未依法处理的", "将没收的犬只据为己有或者转送他人的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_f11c667e11e8_39 (e : Evidence) :
    review check_f11c667e11e8_39 e = .matched ↔ supported check_f11c667e11e8_39 e :=
  matched_iff check_f11c667e11e8_39 e
example : tests check_f11c667e11e8_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
