import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第十八条（节选）　有关单位及其工作人员截留、私分挪用、贪污义务植树资金、物资，或者在义务植树活动中有玩忽职守、徇私舞弊行为的，由有关单位对直接负责的主管人员和其他直接责任人员依法给予处分;
履职行为处分核对
-/
def check_57a001b8b52d_18 : Rule := ⟨"", "由有关单位对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关单位", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关单位及其工作人员截留、私分挪用、贪污义务植树资金、物资，或者在义务植树活动中有玩忽职守、徇私舞弊行为的", []⟩
theorem rule_57a001b8b52d_18 (e : Evidence) :
    review check_57a001b8b52d_18 e = .matched ↔ supported check_57a001b8b52d_18 e :=
  matched_iff check_57a001b8b52d_18 e
example : tests check_57a001b8b52d_18 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第二十五条（节选）　城建档案管理工作人员违反本条例规定的，依法给予行政处分；
履职行为行政处分核对
-/
def check_a064dd8dea17_25 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "城建档案管理工作人员违反本条例规定的", []⟩
theorem rule_a064dd8dea17_25 (e : Evidence) :
    review check_a064dd8dea17_25 e = .matched ↔ supported check_a064dd8dea17_25 e :=
  matched_iff check_a064dd8dea17_25 e
example : tests check_a064dd8dea17_25 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第二十八条（节选）　行政管理部门及其工作人员在技术市场监督管理中滥用职权、徇私舞弊、玩忽职守的，依法给予行政处分；
履职行为行政处分核对
-/
def check_c66e1fa99fdb_28 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "行政管理部门及其工作人员在技术市场监督管理中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_c66e1fa99fdb_28 (e : Evidence) :
    review check_c66e1fa99fdb_28 e = .matched ↔ supported check_c66e1fa99fdb_28 e :=
  matched_iff check_c66e1fa99fdb_28 e
example : tests check_c66e1fa99fdb_28 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第二十二条（节选）　生态环境主管部门和其他有关部门的工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）向不符合法定设立条件的单位颁发许可证、批准文件、营业执照的；（二）不履行监督管理职责，或者发现违反本条例行为不依法查处的；（三）接到对违反本条例行为的检举控告后不依法查处的；（四）利用职务之便，索取、收受他人财物或者谋取其他利益的；（五）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_61f8618d7f65_22 : Rule := ⟨"生态环境主管部门和其他有关部门的工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "向不符合法定设立条件的单位颁发许可证、批准文件、营业执照的", ["不履行监督管理职责，或者发现违反本条例行为不依法查处的", "接到对违反本条例行为的检举控告后不依法查处的", "利用职务之便，索取、收受他人财物或者谋取其他利益的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_61f8618d7f65_22 (e : Evidence) :
    review check_61f8618d7f65_22 e = .matched ↔ supported check_61f8618d7f65_22 e :=
  matched_iff check_61f8618d7f65_22 e
example : tests check_61f8618d7f65_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
