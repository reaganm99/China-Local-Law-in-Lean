import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第三十三条（节选）　违反本条例规定，本市各级人民政府和县级以上人民政府有关部门及其工作人员，以及其他依法履行公职的人员，滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_a1631e0166f2_33 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，本市各级人民政府和县级以上人民政府有关部门及其工作人员，以及其他依法履行公职的人员，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a1631e0166f2_33 (e : Evidence) :
    review check_a1631e0166f2_33 e = .matched ↔ supported check_a1631e0166f2_33 e :=
  matched_iff check_a1631e0166f2_33 e
example : tests check_a1631e0166f2_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第二十六条（节选）　海绵城市建设管理相关部门及其工作人员，违反本条例规定，不履行或者不正确履行职责的，由所在单位或者上级主管机关对其直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_3391d8373615_26 : Rule := ⟨"", "由所在单位或者上级主管机关对其直接负责的主管人员和其他直接责任人员依法给予处分", some "所在单位或者上级主管机关", some "其直接负责的主管人员和其他直接责任人员", .discipline,
    "海绵城市建设管理相关部门及其工作人员，违反本条例规定，不履行或者不正确履行职责的", []⟩
theorem rule_3391d8373615_26 (e : Evidence) :
    review check_3391d8373615_26 e = .matched ↔ supported check_3391d8373615_26 e :=
  matched_iff check_3391d8373615_26 e
example : tests check_3391d8373615_26 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
