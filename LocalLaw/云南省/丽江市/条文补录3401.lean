import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文节选
第二十条（节选）　各级人民政府及其有关部门，违反本条例规定，不履行或者不正确履行乡村清洁管理职责的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_7f8750089561_20 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "各级人民政府及其有关部门，违反本条例规定，不履行或者不正确履行乡村清洁管理职责的", []⟩
theorem rule_7f8750089561_20 (e : Evidence) :
    review check_7f8750089561_20 e = .matched ↔ supported check_7f8750089561_20 e :=
  matched_iff check_7f8750089561_20 e
example : tests check_7f8750089561_20 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第四十一条（节选）　市、县（区）人民政府城市管理有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门依法给予行政处分；
履职行为行政处分核对
-/
def check_66e083786c55_41 : Rule := ⟨"", "由其所在单位或者上级主管部门依法给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "市、县（区）人民政府城市管理有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_66e083786c55_41 (e : Evidence) :
    review check_66e083786c55_41 e = .matched ↔ supported check_66e083786c55_41 e :=
  matched_iff check_66e083786c55_41 e
example : tests check_66e083786c55_41 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第三十五条（节选）　有关部门及其工作人员在文明行为促进工作中不履行、不正确履行本条例所规定的职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的，依法给予处分。
履职行为处分核对
-/
def check_7e89b130f6b0_35 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "有关部门及其工作人员在文明行为促进工作中不履行、不正确履行本条例所规定的职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_7e89b130f6b0_35 (e : Evidence) :
    review check_7e89b130f6b0_35 e = .matched ↔ supported check_7e89b130f6b0_35 e :=
  matched_iff check_7e89b130f6b0_35 e
example : tests check_7e89b130f6b0_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
