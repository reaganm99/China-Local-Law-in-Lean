import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第三十七条（节选）　城市管理部门或者相关行政管理部门及其工作人员违反本条例规定，在城市管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_f4b7ae0af577_37 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "城市管理部门或者相关行政管理部门及其工作人员违反本条例规定，在城市管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f4b7ae0af577_37 (e : Evidence) :
    review check_f4b7ae0af577_37 e = .matched ↔ supported check_f4b7ae0af577_37 e :=
  matched_iff check_f4b7ae0af577_37 e
example : tests check_f4b7ae0af577_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第二十六条（节选）　房屋使用安全主管部门或者其他负有监督管理职责的部门及其工作人员违反本条例规定，在房屋使用安全管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_c2db54eb4bf2_26 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "房屋使用安全主管部门或者其他负有监督管理职责的部门及其工作人员违反本条例规定，在房屋使用安全管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c2db54eb4bf2_26 (e : Evidence) :
    review check_c2db54eb4bf2_26 e = .matched ↔ supported check_c2db54eb4bf2_26 e :=
  matched_iff check_c2db54eb4bf2_26 e
example : tests check_c2db54eb4bf2_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第二十三条（节选）　水行政主管部门或者其他有关部门以及河道管理单位及其工作人员在河道管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_f9994dfa1545_23 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "水行政主管部门或者其他有关部门以及河道管理单位及其工作人员在河道管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f9994dfa1545_23 (e : Evidence) :
    review check_f9994dfa1545_23 e = .matched ↔ supported check_f9994dfa1545_23 e :=
  matched_iff check_f9994dfa1545_23 e
example : tests check_f9994dfa1545_23 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第二十三条（节选）　有关行政管理部门及其工作人员违反本条例规定，在海绵城市建设管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_20a3838f59d5_23 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关行政管理部门及其工作人员违反本条例规定，在海绵城市建设管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_20a3838f59d5_23 (e : Evidence) :
    review check_20a3838f59d5_23 e = .matched ↔ supported check_20a3838f59d5_23 e :=
  matched_iff check_20a3838f59d5_23 e
example : tests check_20a3838f59d5_23 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第三十二条（节选）　住房和城乡建设部门、其他有关部门及其工作人员在瓶装燃气管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_ad0bf28ba75d_32 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "住房和城乡建设部门、其他有关部门及其工作人员在瓶装燃气管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_ad0bf28ba75d_32 (e : Evidence) :
    review check_ad0bf28ba75d_32 e = .matched ↔ supported check_ad0bf28ba75d_32 e :=
  matched_iff check_ad0bf28ba75d_32 e
example : tests check_ad0bf28ba75d_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第二十一条（节选）　城市管理部门和其他有关部门及其工作人员在生活垃圾分类管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_2488ea1ba969_21 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "城市管理部门和其他有关部门及其工作人员在生活垃圾分类管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_2488ea1ba969_21 (e : Evidence) :
    review check_2488ea1ba969_21 e = .matched ↔ supported check_2488ea1ba969_21 e :=
  matched_iff check_2488ea1ba969_21 e
example : tests check_2488ea1ba969_21 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
