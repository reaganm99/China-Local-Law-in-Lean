import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第二十六条（节选）　有关部门及其工作人员违反本条例规定，在养犬管理工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_9afbb6882797_26 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "有关部门及其工作人员违反本条例规定，在养犬管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_9afbb6882797_26 (e : Evidence) :
    review check_9afbb6882797_26 e = .matched ↔ supported check_9afbb6882797_26 e :=
  matched_iff check_9afbb6882797_26 e
example : tests check_9afbb6882797_26 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第三十一条（节选）　南湖管理机构、有关部门单位及其工作人员在南湖保护工作中滥用职权、徇私舞弊、玩忽职守的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_44e3c0022ed4_31 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "南湖管理机构、有关部门单位及其工作人员在南湖保护工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_44e3c0022ed4_31 (e : Evidence) :
    review check_44e3c0022ed4_31 e = .matched ↔ supported check_44e3c0022ed4_31 e :=
  matched_iff check_44e3c0022ed4_31 e
example : tests check_44e3c0022ed4_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第十九条（节选）　文物主管部门、其他有关部门及其工作人员在大运河遗产保护工作中滥用职权、徇私舞弊、玩忽职守的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_0731239c3c7e_19 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "文物主管部门、其他有关部门及其工作人员在大运河遗产保护工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_0731239c3c7e_19 (e : Evidence) :
    review check_0731239c3c7e_19 e = .matched ↔ supported check_0731239c3c7e_19 e :=
  matched_iff check_0731239c3c7e_19 e
example : tests check_0731239c3c7e_19 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第二十五条（节选）　有关部门及其工作人员违反本条例规定，在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_93a09c89a283_25 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "有关部门及其工作人员违反本条例规定，在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_93a09c89a283_25 (e : Evidence) :
    review check_93a09c89a283_25 e = .matched ↔ supported check_93a09c89a283_25 e :=
  matched_iff check_93a09c89a283_25 e
example : tests check_93a09c89a283_25 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文节选
第十五条（节选）　有关部门及其工作人员违反本办法规定，在餐饮业油烟管理工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_b6c7f9a13011_15 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "有关部门及其工作人员违反本办法规定，在餐饮业油烟管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_b6c7f9a13011_15 (e : Evidence) :
    review check_b6c7f9a13011_15 e = .matched ↔ supported check_b6c7f9a13011_15 e :=
  matched_iff check_b6c7f9a13011_15 e
example : tests check_b6c7f9a13011_15 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
