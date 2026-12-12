import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文节选
第十六条（节选）　犬只管理相关部门及其工作人员未按照本规定履行职责或者滥用职权、徇私舞弊、玩忽职守的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_cc49ff1c59b4_16 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "犬只管理相关部门及其工作人员未按照本规定履行职责或者滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_cc49ff1c59b4_16 (e : Evidence) :
    review check_cc49ff1c59b4_16 e = .matched ↔ supported check_cc49ff1c59b4_16 e :=
  matched_iff check_cc49ff1c59b4_16 e
example : tests check_cc49ff1c59b4_16 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第三十九条（节选）　相关主管部门及其工作人员违反本条例规定，在市容和环境卫生管理工作中滥用职权、徇私舞弊、玩忽职守的，由有权机关按照管理权限对负有责任的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_772446791586_39 : Rule := ⟨"", "由有权机关按照管理权限对负有责任的领导人员和直接责任人员，依法给予处分", some "有权机关", some "负有责任的领导人员和直接责任人员", .discipline,
    "相关主管部门及其工作人员违反本条例规定，在市容和环境卫生管理工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_772446791586_39 (e : Evidence) :
    review check_772446791586_39 e = .matched ↔ supported check_772446791586_39 e :=
  matched_iff check_772446791586_39 e
example : tests check_772446791586_39 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第三十八条（节选）　相关主管部门及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的，由有权机关按照管理权限对负有责任的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_e82a6e792077_38 : Rule := ⟨"", "由有权机关按照管理权限对负有责任的领导人员和直接责任人员，依法给予处分", some "有权机关", some "负有责任的领导人员和直接责任人员", .discipline,
    "相关主管部门及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_e82a6e792077_38 (e : Evidence) :
    review check_e82a6e792077_38 e = .matched ↔ supported check_e82a6e792077_38 e :=
  matched_iff check_e82a6e792077_38 e
example : tests check_e82a6e792077_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第四十五条（节选）　各级人民政府、街道办事处、有关主管部门及其工作人员，在美丽乡村建设中，滥用职权、玩忽职守、徇私舞弊的，由有权机关按照管理权限对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_bc287a6484ac_45 : Rule := ⟨"", "由有权机关按照管理权限对负有责任的领导人员和直接责任人员依法给予处分", some "有权机关", some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府、街道办事处、有关主管部门及其工作人员，在美丽乡村建设中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_bc287a6484ac_45 (e : Evidence) :
    review check_bc287a6484ac_45 e = .matched ↔ supported check_bc287a6484ac_45 e :=
  matched_iff check_bc287a6484ac_45 e
example : tests check_bc287a6484ac_45 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
