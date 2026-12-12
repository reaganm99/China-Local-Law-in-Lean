import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第四十条（节选）　违反本条例规定，各级人民政府和有关部门及其工作人员在乐陵金丝小枣保护与发展工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_44f21b9e8bee_40 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，各级人民政府和有关部门及其工作人员在乐陵金丝小枣保护与发展工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_44f21b9e8bee_40 (e : Evidence) :
    review check_44f21b9e8bee_40 e = .matched ↔ supported check_44f21b9e8bee_40 e :=
  matched_iff check_44f21b9e8bee_40 e
example : tests check_44f21b9e8bee_40 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第四十二条（节选）　负有养犬管理职责的部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合条件的养犬登记申请不予办理或者故意拖延的；（二）执法检查中发现问题或者接到投诉、举报，不依法处理或者推诿管理职责的；（三）滥用职权、玩忽职守、徇私舞弊的其他行为。
列举行为处分核对
-/
def check_8d0b85326c95_42 : Rule := ⟨"负有养犬管理职责的部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对符合条件的养犬登记申请不予办理或者故意拖延的", ["执法检查中发现问题或者接到投诉、举报，不依法处理或者推诿管理职责的", "滥用职权、玩忽职守、徇私舞弊的其他行为"]⟩
theorem rule_8d0b85326c95_42 (e : Evidence) :
    review check_8d0b85326c95_42 e = .matched ↔ supported check_8d0b85326c95_42 e :=
  matched_iff check_8d0b85326c95_42 e
example : tests check_8d0b85326c95_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第四十五条（节选）　违反本条例规定，各级人民政府和有关部门及其工作人员在粮食生产工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_26e356267ebd_45 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，各级人民政府和有关部门及其工作人员在粮食生产工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_26e356267ebd_45 (e : Evidence) :
    review check_26e356267ebd_45 e = .matched ↔ supported check_26e356267ebd_45 e :=
  matched_iff check_26e356267ebd_45 e
example : tests check_26e356267ebd_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
