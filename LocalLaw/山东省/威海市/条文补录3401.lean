import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第四十一条（节选）　城乡供水安全监督管理有关部门的工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_0aad0ee87cbc_41 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "城乡供水安全监督管理有关部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_0aad0ee87cbc_41 (e : Evidence) :
    review check_0aad0ee87cbc_41 e = .matched ↔ supported check_0aad0ee87cbc_41 e :=
  matched_iff check_0aad0ee87cbc_41 e
example : tests check_0aad0ee87cbc_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第五十一条（节选）　国家机关及其工作人员在国际化促进工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_7ab13944d29f_51 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在国际化促进工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_7ab13944d29f_51 (e : Evidence) :
    review check_7ab13944d29f_51 e = .matched ↔ supported check_7ab13944d29f_51 e :=
  matched_iff check_7ab13944d29f_51 e
example : tests check_7ab13944d29f_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第二十九条（节选）　行政机关及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未按照法定程序编制山体保护专项规划的；（二）违法批准在山体保护区域内建设的；（三）不依法查处山体保护区域内违法行为的；（四）不依法履行山体修复治理职责的；（五）其他滥用职权、玩忽职守、徇私舞弊行为导致山体破坏的。
列举行为处分核对
-/
def check_59c3e7be575d_29 : Rule := ⟨"行政机关及其工作人员", "对直接负责的主管人员和其他直接责任人员给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照法定程序编制山体保护专项规划的", ["违法批准在山体保护区域内建设的", "不依法查处山体保护区域内违法行为的", "不依法履行山体修复治理职责的", "其他滥用职权、玩忽职守、徇私舞弊行为导致山体破坏的"]⟩
theorem rule_59c3e7be575d_29 (e : Evidence) :
    review check_59c3e7be575d_29 e = .matched ↔ supported check_59c3e7be575d_29 e :=
  matched_iff check_59c3e7be575d_29 e
example : tests check_59c3e7be575d_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第三十六条（节选）　气瓶安全监督管理有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_1dd54055c470_36 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "气瓶安全监督管理有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_1dd54055c470_36 (e : Evidence) :
    review check_1dd54055c470_36 e = .matched ↔ supported check_1dd54055c470_36 e :=
  matched_iff check_1dd54055c470_36 e
example : tests check_1dd54055c470_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第二十八条（节选）　市、区（县级市）人民政府有关部门及其工作人员在温泉资源保护工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_5aebaae81f5b_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、区（县级市）人民政府有关部门及其工作人员在温泉资源保护工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_5aebaae81f5b_28 (e : Evidence) :
    review check_5aebaae81f5b_28 e = .matched ↔ supported check_5aebaae81f5b_28 e :=
  matched_iff check_5aebaae81f5b_28 e
example : tests check_5aebaae81f5b_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
