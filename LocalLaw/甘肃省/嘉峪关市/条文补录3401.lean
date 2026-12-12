import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第四十四条（节选）　养犬管理相关部门及其工作人员存在玩忽职守、滥用职权、徇私舞弊等行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_16ad97ea7912_44 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "养犬管理相关部门及其工作人员存在玩忽职守、滥用职权、徇私舞弊等行为的", []⟩
theorem rule_16ad97ea7912_44 (e : Evidence) :
    review check_16ad97ea7912_44 e = .matched ↔ supported check_16ad97ea7912_44 e :=
  matched_iff check_16ad97ea7912_44 e
example : tests check_16ad97ea7912_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第二十二条（节选）　相关部门及其工作人员在制止餐饮浪费监督管理过程中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_67362e82c276_22 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "相关部门及其工作人员在制止餐饮浪费监督管理过程中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_67362e82c276_22 (e : Evidence) :
    review check_67362e82c276_22 e = .matched ↔ supported check_67362e82c276_22 e :=
  matched_iff check_67362e82c276_22 e
example : tests check_67362e82c276_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
