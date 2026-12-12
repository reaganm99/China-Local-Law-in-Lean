import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第三十四条（节选）　人防工程设施的主管部门、管理部门和相关部门的工作人员，不履行职责、滥用职权、玩忽职守或者徇私枉法的，由其所在单位或上级主管部门给予行政处分；
履职行为行政处分核对
-/
def check_905357760079_34 : Rule := ⟨"", "由其所在单位或上级主管部门给予行政处分", some "其所在单位或上级主管部门", none, .administrative,
    "人防工程设施的主管部门、管理部门和相关部门的工作人员，不履行职责、滥用职权、玩忽职守或者徇私枉法的", []⟩
theorem rule_905357760079_34 (e : Evidence) :
    review check_905357760079_34 e = .matched ↔ supported check_905357760079_34 e :=
  matched_iff check_905357760079_34 e
example : tests check_905357760079_34 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第二十九条（节选）　违反本条例规定，工业遗产保护与利用职能部门或者单位及其工作人员在工业遗产管理过程中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_a215fae0fbd1_29 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，工业遗产保护与利用职能部门或者单位及其工作人员在工业遗产管理过程中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_a215fae0fbd1_29 (e : Evidence) :
    review check_a215fae0fbd1_29 e = .matched ↔ supported check_a215fae0fbd1_29 e :=
  matched_iff check_a215fae0fbd1_29 e
example : tests check_a215fae0fbd1_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第六十一条（节选）　旅游管理部门的工作人员玩忽职守、滥用职权、徇私舞弊或者行政不作为的，由其所在的单位或者行政监察部门给予行政处分。
履职行为行政处分核对
-/
def check_ef06595ad1cd_61 : Rule := ⟨"", "由其所在的单位或者行政监察部门给予行政处分", some "其所在的单位或者行政监察部门", none, .administrative,
    "旅游管理部门的工作人员玩忽职守、滥用职权、徇私舞弊或者行政不作为的", []⟩
theorem rule_ef06595ad1cd_61 (e : Evidence) :
    review check_ef06595ad1cd_61 e = .matched ↔ supported check_ef06595ad1cd_61 e :=
  matched_iff check_ef06595ad1cd_61 e
example : tests check_ef06595ad1cd_61 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第三十八条（节选）　有关部门工作人员玩忽职守、滥用职权、徇私舞弊的，由所在单位或者上级机关给予行政处分。
履职行为行政处分核对
-/
def check_a3f4c0a03ef0_38 : Rule := ⟨"", "由所在单位或者上级机关给予行政处分", some "所在单位或者上级机关", none, .administrative,
    "有关部门工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_a3f4c0a03ef0_38 (e : Evidence) :
    review check_a3f4c0a03ef0_38 e = .matched ↔ supported check_a3f4c0a03ef0_38 e :=
  matched_iff check_a3f4c0a03ef0_38 e
example : tests check_a3f4c0a03ef0_38 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第三十七条（节选）　各级人民政府、气象主管机构、有关部门的工作人员由于玩忽职守，给气象灾害防御工作造成影响的，依法给予行政处分。
履职行为行政处分核对
-/
def check_bc61d3ffe012_37 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "各级人民政府、气象主管机构、有关部门的工作人员由于玩忽职守，给气象灾害防御工作造成影响的", []⟩
theorem rule_bc61d3ffe012_37 (e : Evidence) :
    review check_bc61d3ffe012_37 e = .matched ↔ supported check_bc61d3ffe012_37 e :=
  matched_iff check_bc61d3ffe012_37 e
example : tests check_bc61d3ffe012_37 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第二十三条（节选）　环境卫生行政主管部门以及其他有关部门及其工作人员，在餐厨垃圾管理工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反规定程序，核发餐厨垃圾收运和处置特许经营许可证的；（二）不履行监督管理职责，发现违反餐厨垃圾管理规定行为未依法查处的；（三）未及时处理对违反餐厨垃圾管理规定行为的投诉举报的；（四）拒不参加或者不配合餐厨垃圾管理联合执法的；（五）其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_dd1d8ebdf679_23 : Rule := ⟨"环境卫生行政主管部门以及其他有关部门及其工作人员，在餐厨垃圾管理工作中", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "违反规定程序，核发餐厨垃圾收运和处置特许经营许可证的", ["不履行监督管理职责，发现违反餐厨垃圾管理规定行为未依法查处的", "未及时处理对违反餐厨垃圾管理规定行为的投诉举报的", "拒不参加或者不配合餐厨垃圾管理联合执法的", "其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_dd1d8ebdf679_23 (e : Evidence) :
    review check_dd1d8ebdf679_23 e = .matched ↔ supported check_dd1d8ebdf679_23 e :=
  matched_iff check_dd1d8ebdf679_23 e
example : tests check_dd1d8ebdf679_23 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文节选
第十五条（节选）　体育行政主管部门的工作人员在体育经营活动管理过程中玩忽职守、滥用职权、徇私舞弊、索贿受贿的，由其所在单位给予行政处分；
履职行为行政处分核对
-/
def check_d67817f844a9_15 : Rule := ⟨"", "由其所在单位给予行政处分", some "其所在单位", none, .administrative,
    "体育行政主管部门的工作人员在体育经营活动管理过程中玩忽职守、滥用职权、徇私舞弊、索贿受贿的", []⟩
theorem rule_d67817f844a9_15 (e : Evidence) :
    review check_d67817f844a9_15 e = .matched ↔ supported check_d67817f844a9_15 e :=
  matched_iff check_d67817f844a9_15 e
example : tests check_d67817f844a9_15 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
