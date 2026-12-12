import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第六十六条（节选）　市容环境卫生主管部门及有关工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级主管部门或监察委员会给予处分。
履职行为处分核对
-/
def check_aca150766727_66 : Rule := ⟨"", "由其所在单位、上级主管部门或监察委员会给予处分", some "其所在单位、上级主管部门或监察委员会", none, .discipline,
    "市容环境卫生主管部门及有关工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_aca150766727_66 (e : Evidence) :
    review check_aca150766727_66 e = .matched ↔ supported check_aca150766727_66 e :=
  matched_iff check_aca150766727_66 e
example : tests check_aca150766727_66 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第三十五条（节选）　各级人民政府、有关部门在红色资源保护传承工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_4524668c2df9_35 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府、有关部门在红色资源保护传承工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_4524668c2df9_35 (e : Evidence) :
    review check_4524668c2df9_35 e = .matched ↔ supported check_4524668c2df9_35 e :=
  matched_iff check_4524668c2df9_35 e
example : tests check_4524668c2df9_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第二十一条（节选）　市、芒康县人民政府及其有关部门工作人员在芒康盐井古盐田保护工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_32a775fc5d39_21 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "市、芒康县人民政府及其有关部门工作人员在芒康盐井古盐田保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_32a775fc5d39_21 (e : Evidence) :
    review check_32a775fc5d39_21 e = .matched ↔ supported check_32a775fc5d39_21 e :=
  matched_iff check_32a775fc5d39_21 e
example : tests check_32a775fc5d39_21 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第三十一条（节选）　市、县（区）人民政府、生态环境主管部门和其他负有饮用水水源保护监督管理职责的部门在饮用水水源地保护工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_a12d7e6b2700_31 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（区）人民政府、生态环境主管部门和其他负有饮用水水源保护监督管理职责的部门在饮用水水源地保护工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a12d7e6b2700_31 (e : Evidence) :
    review check_a12d7e6b2700_31 e = .matched ↔ supported check_a12d7e6b2700_31 e :=
  matched_iff check_a12d7e6b2700_31 e
example : tests check_a12d7e6b2700_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
