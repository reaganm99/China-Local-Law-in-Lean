import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第三十一条（节选）　各级人民政府及有关部门的工作人员在城市居住区配套设施的管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_dc5044daa8a9_31 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "各级人民政府及有关部门的工作人员在城市居住区配套设施的管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_dc5044daa8a9_31 (e : Evidence) :
    review check_dc5044daa8a9_31 e = .matched ↔ supported check_dc5044daa8a9_31 e :=
  matched_iff check_dc5044daa8a9_31 e
example : tests check_dc5044daa8a9_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第二十八条（节选）　有关人民政府（管委会）、水行政主管部门和其他有关部门、水利工程管理单位及其工作人员徇私舞弊、玩忽职守、滥用职权的，依法给予处分。
履职行为处分核对
-/
def check_100dfc0d8cc8_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "有关人民政府（管委会）、水行政主管部门和其他有关部门、水利工程管理单位及其工作人员徇私舞弊、玩忽职守、滥用职权的", []⟩
theorem rule_100dfc0d8cc8_28 (e : Evidence) :
    review check_100dfc0d8cc8_28 e = .matched ↔ supported check_100dfc0d8cc8_28 e :=
  matched_iff check_100dfc0d8cc8_28 e
example : tests check_100dfc0d8cc8_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
