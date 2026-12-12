import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第二十五条（节选）　负责农村人居环境卫生管理监督职责的政府部门及其工作人员、村民委员会中从事管理的人员，违反本条例规定，在农村人居环境卫生管理工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_82cd2ca53bbc_25 : Rule := ⟨"", "由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者上级主管部门、监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "负责农村人居环境卫生管理监督职责的政府部门及其工作人员、村民委员会中从事管理的人员，违反本条例规定，在农村人居环境卫生管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_82cd2ca53bbc_25 (e : Evidence) :
    review check_82cd2ca53bbc_25 e = .matched ↔ supported check_82cd2ca53bbc_25 e :=
  matched_iff check_82cd2ca53bbc_25 e
example : tests check_82cd2ca53bbc_25 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第二十七条（节选）　各级人民政府有关部门及其工作人员，在消防工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_c95a34ffa890_27 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府有关部门及其工作人员，在消防工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c95a34ffa890_27 (e : Evidence) :
    review check_c95a34ffa890_27 e = .matched ↔ supported check_c95a34ffa890_27 e :=
  matched_iff check_c95a34ffa890_27 e
example : tests check_c95a34ffa890_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第二十三条（节选）　国家机关及其工作人员在建筑垃圾管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_2c926536c027_23 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在建筑垃圾管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_2c926536c027_23 (e : Evidence) :
    review check_2c926536c027_23 e = .matched ↔ supported check_2c926536c027_23 e :=
  matched_iff check_2c926536c027_23 e
example : tests check_2c926536c027_23 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文节选
第十五条（节选）　市容环境卫生行政主管部门和其他有关部门的工作人员在餐厨垃圾监督管理活动中滥用职权、玩忽职守、徇私舞弊的，由相关部门对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_98797d239613_15 : Rule := ⟨"", "由相关部门对直接负责的主管人员和其他直接责任人员依法给予处分", some "相关部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市容环境卫生行政主管部门和其他有关部门的工作人员在餐厨垃圾监督管理活动中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_98797d239613_15 (e : Evidence) :
    review check_98797d239613_15 e = .matched ↔ supported check_98797d239613_15 e :=
  matched_iff check_98797d239613_15 e
example : tests check_98797d239613_15 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第二十八条（节选）　负责饮用水水源保护监督管理职责的政府部门及其工作人员，违反本条例规定，在饮用水水源保护工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_3fd96715f185_28 : Rule := ⟨"", "由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者上级主管部门、监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "负责饮用水水源保护监督管理职责的政府部门及其工作人员，违反本条例规定，在饮用水水源保护工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_3fd96715f185_28 (e : Evidence) :
    review check_3fd96715f185_28 e = .matched ↔ supported check_3fd96715f185_28 e :=
  matched_iff check_3fd96715f185_28 e
example : tests check_3fd96715f185_28 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
