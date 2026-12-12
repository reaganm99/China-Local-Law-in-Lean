import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第四十八条（节选）　市、县（市、区）人民政府有关部门、乡（镇）人民政府及其工作人员在农村人居环境治理中滥用职权，玩忽职守，徇私舞弊的，对主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_9ba7285563b9_48 : Rule := ⟨"", "对主管人员和其他直接责任人员依法给予处分", none, some "主管人员和其他直接责任人员", .discipline,
    "市、县（市、区）人民政府有关部门、乡（镇）人民政府及其工作人员在农村人居环境治理中滥用职权，玩忽职守，徇私舞弊的", []⟩
theorem rule_9ba7285563b9_48 (e : Evidence) :
    review check_9ba7285563b9_48 e = .matched ↔ supported check_9ba7285563b9_48 e :=
  matched_iff check_9ba7285563b9_48 e
example : tests check_9ba7285563b9_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第二十八条（节选）　城市管理部门及其他有关部门工作人员在建筑垃圾管理过程中，玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_3ab3ac688d78_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "城市管理部门及其他有关部门工作人员在建筑垃圾管理过程中，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_3ab3ac688d78_28 (e : Evidence) :
    review check_3ab3ac688d78_28 e = .matched ↔ supported check_3ab3ac688d78_28 e :=
  matched_iff check_3ab3ac688d78_28 e
example : tests check_3ab3ac688d78_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第三十条（节选）　地方各级人民政府、县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_ccb20c851112_30 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "地方各级人民政府、县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_ccb20c851112_30 (e : Evidence) :
    review check_ccb20c851112_30 e = .matched ↔ supported check_ccb20c851112_30 e :=
  matched_iff check_ccb20c851112_30 e
example : tests check_ccb20c851112_30 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第三十二条（节选）　有关部门怠于履行职责或者滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_6158e2e1cca6_32 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关部门怠于履行职责或者滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6158e2e1cca6_32 (e : Evidence) :
    review check_6158e2e1cca6_32 e = .matched ↔ supported check_6158e2e1cca6_32 e :=
  matched_iff check_6158e2e1cca6_32 e
example : tests check_6158e2e1cca6_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第三十三条（节选）　市、县（市、区）城市管理主管部门及有关部门工作人员，在生活垃圾分类管理工作中，滥用职权、徇私舞弊、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_ce6447a3e0bb_33 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、县（市、区）城市管理主管部门及有关部门工作人员，在生活垃圾分类管理工作中，滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_ce6447a3e0bb_33 (e : Evidence) :
    review check_ce6447a3e0bb_33 e = .matched ↔ supported check_ce6447a3e0bb_33 e :=
  matched_iff check_ce6447a3e0bb_33 e
example : tests check_ce6447a3e0bb_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
