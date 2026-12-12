import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第四十二条（节选）　市容环境卫生行政执法人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）利用职务上的便利收受他人财物或者谋取其他利益的；（二）违法扣留管理相对人的物品的；（三）当场收取罚款不开具罚款收据或者不如实填写罚款数额的；（四）徇私舞弊，不公正处理城市市容和环境卫生违法行为的；（五）故意刁难管理相对人的。
列举行为处分核对
-/
def check_0375b653bad7_42 : Rule := ⟨"市容环境卫生行政执法人员", "依法给予处分", none, none, .discipline,
    "利用职务上的便利收受他人财物或者谋取其他利益的", ["违法扣留管理相对人的物品的", "当场收取罚款不开具罚款收据或者不如实填写罚款数额的", "徇私舞弊，不公正处理城市市容和环境卫生违法行为的", "故意刁难管理相对人的"]⟩
theorem rule_0375b653bad7_42 (e : Evidence) :
    review check_0375b653bad7_42 e = .matched ↔ supported check_0375b653bad7_42 e :=
  matched_iff check_0375b653bad7_42 e
example : tests check_0375b653bad7_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第三十七条（节选）　餐厨垃圾主管部门及其工作人员有下列行为之一的，对直接负责的主管人员和直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不履行监督管理职责，或者发现违法行为不依法查处的；（二）利用职务之便，索取、收受他人财物或者谋取其他利益的；（三）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_9ae426393193_37 : Rule := ⟨"餐厨垃圾主管部门及其工作人员", "对直接负责的主管人员和直接责任人员依法给予行政处分", none, some "直接负责的主管人员和直接责任人员", .administrative,
    "不履行监督管理职责，或者发现违法行为不依法查处的", ["利用职务之便，索取、收受他人财物或者谋取其他利益的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_9ae426393193_37 (e : Evidence) :
    review check_9ae426393193_37 e = .matched ↔ supported check_9ae426393193_37 e :=
  matched_iff check_9ae426393193_37 e
example : tests check_9ae426393193_37 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
