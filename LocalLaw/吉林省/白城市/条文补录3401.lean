import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第四十九条（节选）　市、县（市、区）人民政府有关部门、乡（镇）人民政府和街道办事处及其工作人员在农村人居环境治理中滥用职权、玩忽职守、徇私舞弊的，对主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b649b4c03e2e_49 : Rule := ⟨"", "对主管人员和其他直接责任人员依法给予处分", none, some "主管人员和其他直接责任人员", .discipline,
    "市、县（市、区）人民政府有关部门、乡（镇）人民政府和街道办事处及其工作人员在农村人居环境治理中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b649b4c03e2e_49 (e : Evidence) :
    review check_b649b4c03e2e_49 e = .matched ↔ supported check_b649b4c03e2e_49 e :=
  matched_iff check_b649b4c03e2e_49 e
example : tests check_b649b4c03e2e_49 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第二十三条（节选）　城市公园管理部门工作人员在城市公园监督管理工作中，滥用职权、玩忽职守、徇私舞弊或者有其他违法行为的，依法给予处分。
履职行为处分核对
-/
def check_44e3bef40776_23 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "城市公园管理部门工作人员在城市公园监督管理工作中，滥用职权、玩忽职守、徇私舞弊或者有其他违法行为的", []⟩
theorem rule_44e3bef40776_23 (e : Evidence) :
    review check_44e3bef40776_23 e = .matched ↔ supported check_44e3bef40776_23 e :=
  matched_iff check_44e3bef40776_23 e
example : tests check_44e3bef40776_23 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第三十六条（节选）　城市绿化行政主管部门和绿地管理责任单位的工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_4759872cec30_36 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "城市绿化行政主管部门和绿地管理责任单位的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_4759872cec30_36 (e : Evidence) :
    review check_4759872cec30_36 e = .matched ↔ supported check_4759872cec30_36 e :=
  matched_iff check_4759872cec30_36 e
example : tests check_4759872cec30_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第三十四条（节选）　市、县（市、区）人民政府及其有关部门在居家养老服务工作中，有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_9cdedb8abc3d_34 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（市、区）人民政府及其有关部门在居家养老服务工作中，有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_9cdedb8abc3d_34 (e : Evidence) :
    review check_9cdedb8abc3d_34 e = .matched ↔ supported check_9cdedb8abc3d_34 e :=
  matched_iff check_9cdedb8abc3d_34 e
example : tests check_9cdedb8abc3d_34 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第四十一条（节选）　市政设施行政执法人员滥用职权、玩忽职守、徇私舞弊的，由所在单位或者纪检监察机关给予处分；
履职行为处分核对
-/
def check_6e6f0c4a01d3_41 : Rule := ⟨"", "由所在单位或者纪检监察机关给予处分", some "所在单位或者纪检监察机关", none, .discipline,
    "市政设施行政执法人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6e6f0c4a01d3_41 (e : Evidence) :
    review check_6e6f0c4a01d3_41 e = .matched ↔ supported check_6e6f0c4a01d3_41 e :=
  matched_iff check_6e6f0c4a01d3_41 e
example : tests check_6e6f0c4a01d3_41 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
