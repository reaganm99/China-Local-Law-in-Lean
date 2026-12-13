import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第四十一条（节选）　县级以上人民政府自然资源主管部门或者其他有关部门工作人员利用职务上的便利收受他人财物、其他好处或者玩忽职守，对不符合法定条件的单位核发测绘资质证书，不依法履行监督管理职责，或者发现违法行为不予查处的，对负有责任的领导人员和直接责任人员，依法给予处分；
履职行为处分核对
-/
def check_4b95d4548d2d_41 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "县级以上人民政府自然资源主管部门或者其他有关部门工作人员利用职务上的便利收受他人财物、其他好处或者玩忽职守，对不符合法定条件的单位核发测绘资质证书，不依法履行监督管理职责，或者发现违法行为不予查处的", []⟩
theorem rule_4b95d4548d2d_41 (e : Evidence) :
    review check_4b95d4548d2d_41 e = .matched ↔ supported check_4b95d4548d2d_41 e :=
  matched_iff check_4b95d4548d2d_41 e
example : tests check_4b95d4548d2d_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第六十三条（节选）　负有旅游监督管理职责的行政机关工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级主管部门或者监察机关依法给予处分;
履职行为处分核对
-/
def check_75d03c0d81c4_63 : Rule := ⟨"", "由其所在单位、上级主管部门或者监察机关依法给予处分", some "其所在单位、上级主管部门或者监察机关", none, .discipline,
    "负有旅游监督管理职责的行政机关工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_75d03c0d81c4_63 (e : Evidence) :
    review check_75d03c0d81c4_63 e = .matched ↔ supported check_75d03c0d81c4_63 e :=
  matched_iff check_75d03c0d81c4_63 e
example : tests check_75d03c0d81c4_63 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
