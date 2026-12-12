import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第三十八条（节选）　负有养犬管理职责的部门及其工作人员有下列行为之一的，依法给予行政处分;构成犯罪的，依法追究刑事责任:（一）对符合条件的养犬登记申请人不予办理养犬登记或者故意拖延的;（二）执法检查中发现问题或者接到投诉、举报，不依法处理或者相互推诿的;（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_9ef7b94ca5c5_38 : Rule := ⟨"负有养犬管理职责的部门及其工作人员", "依法给予行政处分", none, none, .administrative,
    "对符合条件的养犬登记申请人不予办理养犬登记或者故意拖延的", ["执法检查中发现问题或者接到投诉、举报，不依法处理或者相互推诿的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_9ef7b94ca5c5_38 (e : Evidence) :
    review check_9ef7b94ca5c5_38 e = .matched ↔ supported check_9ef7b94ca5c5_38 e :=
  matched_iff check_9ef7b94ca5c5_38 e
example : tests check_9ef7b94ca5c5_38 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第五十四条（节选）　城市供水行政主管部门和其他有关部门的工作人员有滥用职权、玩忽职守、徇私舞弊等行为的，依法给予处分。
履职行为处分核对
-/
def check_b2664fadfd5f_54 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "城市供水行政主管部门和其他有关部门的工作人员有滥用职权、玩忽职守、徇私舞弊等行为的", []⟩
theorem rule_b2664fadfd5f_54 (e : Evidence) :
    review check_b2664fadfd5f_54 e = .matched ↔ supported check_b2664fadfd5f_54 e :=
  matched_iff check_b2664fadfd5f_54 e
example : tests check_b2664fadfd5f_54 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第五十条（节选）　各级人民政府和有关部门及其工作人员在大气污染防治管理工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_68710c08cc61_50 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府和有关部门及其工作人员在大气污染防治管理工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_68710c08cc61_50 (e : Evidence) :
    review check_68710c08cc61_50 e = .matched ↔ supported check_68710c08cc61_50 e :=
  matched_iff check_68710c08cc61_50 e
example : tests check_68710c08cc61_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第三十五条（节选）　市、县（区）人民政府和有关部门及其工作人员违反本条例规定，在海岸带保护管理工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_1613ce2759a8_35 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "市、县（区）人民政府和有关部门及其工作人员违反本条例规定，在海岸带保护管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_1613ce2759a8_35 (e : Evidence) :
    review check_1613ce2759a8_35 e = .matched ↔ supported check_1613ce2759a8_35 e :=
  matched_iff check_1613ce2759a8_35 e
example : tests check_1613ce2759a8_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
