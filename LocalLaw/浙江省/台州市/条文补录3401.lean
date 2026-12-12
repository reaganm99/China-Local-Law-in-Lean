import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第三十六条（节选）　各级人民政府及其有关部门在城市更新工作中，有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_4464008d9449_36 : Rule := ⟨"", "由有权机关对负有责任的领导人员和直接责任人员依法给予处分", some "有权机关", some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府及其有关部门在城市更新工作中，有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_4464008d9449_36 (e : Evidence) :
    review check_4464008d9449_36 e = .matched ↔ supported check_4464008d9449_36 e :=
  matched_iff check_4464008d9449_36 e
example : tests check_4464008d9449_36 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第五十二条（节选）　国家机关及其工作人员在城市轨道交通工作中，有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b709531ec42e_52 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在城市轨道交通工作中，有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_b709531ec42e_52 (e : Evidence) :
    review check_b709531ec42e_52 e = .matched ↔ supported check_b709531ec42e_52 e :=
  matched_iff check_b709531ec42e_52 e
example : tests check_b709531ec42e_52 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第四十六条（节选）　各级人民政府及其有关部门在居家养老服务工作中，有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_173307afd12c_46 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府及其有关部门在居家养老服务工作中，有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_173307afd12c_46 (e : Evidence) :
    review check_173307afd12c_46 e = .matched ↔ supported check_173307afd12c_46 e :=
  matched_iff check_173307afd12c_46 e
example : tests check_173307afd12c_46 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第三十五条（节选）　相关主管部门及其工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的，由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_25db63ff0069_35 : Rule := ⟨"", "由有权机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "相关主管部门及其工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_25db63ff0069_35 (e : Evidence) :
    review check_25db63ff0069_35 e = .matched ↔ supported check_25db63ff0069_35 e :=
  matched_iff check_25db63ff0069_35 e
example : tests check_25db63ff0069_35 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第二十七条（节选）　各级人民政府及其有关主管部门，有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b34c6488b7fd_27 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府及其有关主管部门，有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_b34c6488b7fd_27 (e : Evidence) :
    review check_b34c6488b7fd_27 e = .matched ↔ supported check_b34c6488b7fd_27 e :=
  matched_iff check_b34c6488b7fd_27 e
example : tests check_b34c6488b7fd_27 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第二十六条（节选）　文物行政部门、其他行政管理部门以及负责城墙日常保护的管理机构违反本条例规定的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_898bf84f1a66_26 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "文物行政部门、其他行政管理部门以及负责城墙日常保护的管理机构违反本条例规定的", []⟩
theorem rule_898bf84f1a66_26 (e : Evidence) :
    review check_898bf84f1a66_26 e = .matched ↔ supported check_898bf84f1a66_26 e :=
  matched_iff check_898bf84f1a66_26 e
example : tests check_898bf84f1a66_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
