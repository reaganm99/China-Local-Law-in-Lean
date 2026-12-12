import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第十二条（节选）　市人民代表大会专门委员会和常务委员会工作机构在各自职责范围内协助组织实施。
职责分工事项
-/
def check_4bf95396d49a_12 : Rule := ⟨.allocated, "市人民代表大会专门委员会和常务委员会工作机构", "协助组织实施"⟩
theorem rule_4bf95396d49a_12 (x : Record) :
    assess check_4bf95396d49a_12 x = .missing ↔
      x.inScope check_4bf95396d49a_12.office check_4bf95396d49a_12.matter = .yes ∧
      allocation check_4bf95396d49a_12 x = .yes ∧ x.performed check_4bf95396d49a_12.office check_4bf95396d49a_12.matter = .no :=
  missing_iff _ _
example : tests check_4bf95396d49a_12 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第六条（节选）　其他有关部门按照各自的职责对市场实施监督管理。
职责分工事项
-/
def check_301cf70e3713_6 : Rule := ⟨.allocated, "其他有关部门", "对市场实施监督管理"⟩
theorem rule_301cf70e3713_6 (x : Record) :
    assess check_301cf70e3713_6 x = .missing ↔
      x.inScope check_301cf70e3713_6.office check_301cf70e3713_6.matter = .yes ∧
      allocation check_301cf70e3713_6 x = .yes ∧ x.performed check_301cf70e3713_6.office check_301cf70e3713_6.matter = .no :=
  missing_iff _ _
example : tests check_301cf70e3713_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第五条（节选）　市市政主管部门负责地下管线的综合协调和监督管理工作。
直接负责事项
-/
def check_e5f1db6603dc_5 : Rule := ⟨.direct, "市市政主管部门", "地下管线的综合协调和监督管理工作"⟩
theorem rule_e5f1db6603dc_5 (x : Record) :
    assess check_e5f1db6603dc_5 x = .missing ↔
      x.inScope check_e5f1db6603dc_5.office check_e5f1db6603dc_5.matter = .yes ∧
      allocation check_e5f1db6603dc_5 x = .yes ∧ x.performed check_e5f1db6603dc_5.office check_e5f1db6603dc_5.matter = .no :=
  missing_iff _ _
example : tests check_e5f1db6603dc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第八条（节选）　市规划主管部门负责组织地下管线规划的编制和规划管理工作。
直接负责事项
-/
def check_e5f1db6603dc_8 : Rule := ⟨.direct, "市规划主管部门", "组织地下管线规划的编制和规划管理工作"⟩
theorem rule_e5f1db6603dc_8 (x : Record) :
    assess check_e5f1db6603dc_8 x = .missing ↔
      x.inScope check_e5f1db6603dc_8.office check_e5f1db6603dc_8.matter = .yes ∧
      allocation check_e5f1db6603dc_8 x = .yes ∧ x.performed check_e5f1db6603dc_8.office check_e5f1db6603dc_8.matter = .no :=
  missing_iff _ _
example : tests check_e5f1db6603dc_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第十五条（节选）　市市政主管部门负责地下管线建设计划的编制和协调工作。
直接负责事项
-/
def check_e5f1db6603dc_15 : Rule := ⟨.direct, "市市政主管部门", "地下管线建设计划的编制和协调工作"⟩
theorem rule_e5f1db6603dc_15 (x : Record) :
    assess check_e5f1db6603dc_15 x = .missing ↔
      x.inScope check_e5f1db6603dc_15.office check_e5f1db6603dc_15.matter = .yes ∧
      allocation check_e5f1db6603dc_15 x = .yes ∧ x.performed check_e5f1db6603dc_15.office check_e5f1db6603dc_15.matter = .no :=
  missing_iff _ _
example : tests check_e5f1db6603dc_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第三十条（节选）　市市政主管部门负责监督管线产权、管理单位对地下管线的维护管理。
直接负责事项
-/
def check_e5f1db6603dc_30 : Rule := ⟨.direct, "市市政主管部门", "监督管线产权、管理单位对地下管线的维护管理"⟩
theorem rule_e5f1db6603dc_30 (x : Record) :
    assess check_e5f1db6603dc_30 x = .missing ↔
      x.inScope check_e5f1db6603dc_30.office check_e5f1db6603dc_30.matter = .yes ∧
      allocation check_e5f1db6603dc_30 x = .yes ∧ x.performed check_e5f1db6603dc_30.office check_e5f1db6603dc_30.matter = .no :=
  missing_iff _ _
example : tests check_e5f1db6603dc_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第三十一条（节选）　市市政主管部门负责组织编制地下管线安全应急处置综合预案。
直接负责事项
-/
def check_e5f1db6603dc_31 : Rule := ⟨.direct, "市市政主管部门", "组织编制地下管线安全应急处置综合预案"⟩
theorem rule_e5f1db6603dc_31 (x : Record) :
    assess check_e5f1db6603dc_31 x = .missing ↔
      x.inScope check_e5f1db6603dc_31.office check_e5f1db6603dc_31.matter = .yes ∧
      allocation check_e5f1db6603dc_31 x = .yes ∧ x.performed check_e5f1db6603dc_31.office check_e5f1db6603dc_31.matter = .no :=
  missing_iff _ _
example : tests check_e5f1db6603dc_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第十条（节选）　建设行政主管部门负责对大型活动临时搭建的建筑物、设施、舞台等进行安全检查和监督。
直接负责事项
-/
def check_c0a529df17ad_10 : Rule := ⟨.direct, "建设行政主管部门", "对大型活动临时搭建的建筑物、设施、舞台等进行安全检查和监督"⟩
theorem rule_c0a529df17ad_10 (x : Record) :
    assess check_c0a529df17ad_10 x = .missing ↔
      x.inScope check_c0a529df17ad_10.office check_c0a529df17ad_10.matter = .yes ∧
      allocation check_c0a529df17ad_10 x = .yes ∧ x.performed check_c0a529df17ad_10.office check_c0a529df17ad_10.matter = .no :=
  missing_iff _ _
example : tests check_c0a529df17ad_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第二十五条（节选）　财政、审计、监察、物价等部门应当按照各自的职责，做好政府非税收入的有关监督管理工作。
职责分工事项
-/
def check_020f70037f84_25 : Rule := ⟨.allocated, "财政、审计、监察、物价等部门", "做好政府非税收入的有关监督管理工作"⟩
theorem rule_020f70037f84_25 (x : Record) :
    assess check_020f70037f84_25 x = .missing ↔
      x.inScope check_020f70037f84_25.office check_020f70037f84_25.matter = .yes ∧
      allocation check_020f70037f84_25 x = .yes ∧ x.performed check_020f70037f84_25.office check_020f70037f84_25.matter = .no :=
  missing_iff _ _
example : tests check_020f70037f84_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第六条（节选）　市、区人民政府各部门应当按照各自的职责，协同档案行政管理部门做好档案工作。
职责分工事项
-/
def check_fe9a5c343e04_6 : Rule := ⟨.allocated, "市、区人民政府各部门", "协同档案行政管理部门做好档案工作"⟩
theorem rule_fe9a5c343e04_6 (x : Record) :
    assess check_fe9a5c343e04_6 x = .missing ↔
      x.inScope check_fe9a5c343e04_6.office check_fe9a5c343e04_6.matter = .yes ∧
      allocation check_fe9a5c343e04_6 x = .yes ∧ x.performed check_fe9a5c343e04_6.office check_fe9a5c343e04_6.matter = .no :=
  missing_iff _ _
example : tests check_fe9a5c343e04_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第六条（节选）　市财政、审计部门在各自的职责范围内对社会保险基金进行监督。
职责分工事项
-/
def check_dca747e4086d_6 : Rule := ⟨.allocated, "市财政、审计部门", "对社会保险基金进行监督"⟩
theorem rule_dca747e4086d_6 (x : Record) :
    assess check_dca747e4086d_6 x = .missing ↔
      x.inScope check_dca747e4086d_6.office check_dca747e4086d_6.matter = .yes ∧
      allocation check_dca747e4086d_6 x = .yes ∧ x.performed check_dca747e4086d_6.office check_dca747e4086d_6.matter = .no :=
  missing_iff _ _
example : tests check_dca747e4086d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第三十八条（节选）　珠海市海上搜寻救助分中心（以下简称市搜救中心）是市人民政府负责船舶重大污染事故应急行动的组织、协调机构。
直接负责事项
-/
def check_0624062ffdf0_38 : Rule := ⟨.direct, "珠海市海上搜寻救助分中心（以下简称市搜救中心）是市人民政府", "船舶重大污染事故应急行动的组织、协调机构"⟩
theorem rule_0624062ffdf0_38 (x : Record) :
    assess check_0624062ffdf0_38 x = .missing ↔
      x.inScope check_0624062ffdf0_38.office check_0624062ffdf0_38.matter = .yes ∧
      allocation check_0624062ffdf0_38 x = .yes ∧ x.performed check_0624062ffdf0_38.office check_0624062ffdf0_38.matter = .no :=
  missing_iff _ _
example : tests check_0624062ffdf0_38 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
