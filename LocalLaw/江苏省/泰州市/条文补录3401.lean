import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第三十八条（节选）　负有农业面源污染防治职责的部门及其工作人员，在农业面源污染防治工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_ffefa8f52340_38 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "负有农业面源污染防治职责的部门及其工作人员，在农业面源污染防治工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_ffefa8f52340_38 (e : Evidence) :
    review check_ffefa8f52340_38 e = .matched ↔ supported check_ffefa8f52340_38 e :=
  matched_iff check_ffefa8f52340_38 e
example : tests check_ffefa8f52340_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第二十八条（节选）　垛田保护有关部门及其工作人员在垛田保护工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_3da8cfe813da_28 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "垛田保护有关部门及其工作人员在垛田保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_3da8cfe813da_28 (e : Evidence) :
    review check_3da8cfe813da_28 e = .matched ↔ supported check_3da8cfe813da_28 e :=
  matched_iff check_3da8cfe813da_28 e
example : tests check_3da8cfe813da_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第四十四条（节选）　住房和城乡建设部门、相关行政管理部门、乡镇人民政府、街道办事处及其工作人员在房屋安全监督管理中玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_37e02e8eeca7_44 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "住房和城乡建设部门、相关行政管理部门、乡镇人民政府、街道办事处及其工作人员在房屋安全监督管理中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_37e02e8eeca7_44 (e : Evidence) :
    review check_37e02e8eeca7_44 e = .matched ↔ supported check_37e02e8eeca7_44 e :=
  matched_iff check_37e02e8eeca7_44 e
example : tests check_37e02e8eeca7_44 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第三十七条（节选）　本市各级人民政府、有关部门和消防救援机构的工作人员违反本条例规定，在消防工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_4aaa91f4290a_37 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "本市各级人民政府、有关部门和消防救援机构的工作人员违反本条例规定，在消防工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_4aaa91f4290a_37 (e : Evidence) :
    review check_4aaa91f4290a_37 e = .matched ↔ supported check_4aaa91f4290a_37 e :=
  matched_iff check_4aaa91f4290a_37 e
example : tests check_4aaa91f4290a_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第三十三条（节选）　市、县级市（区）人民政府和卫生健康部门、血站工作人员，在献血工作监督管理中徇私舞弊、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_75d69d44958f_33 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、县级市（区）人民政府和卫生健康部门、血站工作人员，在献血工作监督管理中徇私舞弊、玩忽职守的", []⟩
theorem rule_75d69d44958f_33 (e : Evidence) :
    review check_75d69d44958f_33 e = .matched ↔ supported check_75d69d44958f_33 e :=
  matched_iff check_75d69d44958f_33 e
example : tests check_75d69d44958f_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第四十条（节选）　电力行政管理部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_60f694c8ea35_40 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "电力行政管理部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_60f694c8ea35_40 (e : Evidence) :
    review check_60f694c8ea35_40 e = .matched ↔ supported check_60f694c8ea35_40 e :=
  matched_iff check_60f694c8ea35_40 e
example : tests check_60f694c8ea35_40 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
