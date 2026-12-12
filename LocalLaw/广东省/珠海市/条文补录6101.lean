import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第二十九条（节选）　工商行政管理部门对市场实施监督管理的主要职责是：（一）贯彻执行有关市场监督管理的法律、法规和规章，制定相应的管理制度和措施；（二）对市场的开办、变更和注销进行登记注册；
列举前两项归类核对
-/
def check_301cf70e3713_29 : Rule :=
  ⟨"工商行政管理部门对市场实施监督管理的主要职责是", .member, "贯彻执行有关市场监督管理的法律、法规和规章，制定相应的管理制度和措施", "对市场的开办、变更和注销进行登记注册"⟩
theorem rule_301cf70e3713_29 (e : Evidence) (i : Position) :
    review check_301cf70e3713_29 e i = .listed ↔
    e.applies check_301cf70e3713_29 i (words check_301cf70e3713_29 i) = .yes ∧
    e.fact check_301cf70e3713_29 i (words check_301cf70e3713_29 i) = .yes :=
  positive_iff check_301cf70e3713_29 e i
example : tests check_301cf70e3713_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第二条（节选）　本条例所称服务业，是指从事有可能对居民生活环境造成不良影响的服务行业，包括：（一）宾馆、酒店等旅业项目；（二）酒楼、餐厅、酒吧等餐饮项目；
列举前两项归类核对
-/
def check_6fe909cd165b_2 : Rule :=
  ⟨"本条例所称服务业，是指从事有可能对居民生活环境造成不良影响的服务行业，包括", .member, "宾馆、酒店等旅业项目", "酒楼、餐厅、酒吧等餐饮项目"⟩
theorem rule_6fe909cd165b_2 (e : Evidence) (i : Position) :
    review check_6fe909cd165b_2 e i = .listed ↔
    e.applies check_6fe909cd165b_2 i (words check_6fe909cd165b_2 i) = .yes ∧
    e.fact check_6fe909cd165b_2 i (words check_6fe909cd165b_2 i) = .yes :=
  positive_iff check_6fe909cd165b_2 e i
example : tests check_6fe909cd165b_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第十条（节选）　本条例所称档案机构包括：（一）市、区档案局；（二）市、区档案馆；
列举前两项归类核对
-/
def check_fe9a5c343e04_10 : Rule :=
  ⟨"本条例所称档案机构包括", .member, "市、区档案局", "市、区档案馆"⟩
theorem rule_fe9a5c343e04_10 (e : Evidence) (i : Position) :
    review check_fe9a5c343e04_10 e i = .listed ↔
    e.applies check_fe9a5c343e04_10 i (words check_fe9a5c343e04_10 i) = .yes ∧
    e.fact check_fe9a5c343e04_10 i (words check_fe9a5c343e04_10 i) = .yes :=
  positive_iff check_fe9a5c343e04_10 e i
example : tests check_fe9a5c343e04_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第十一条（节选）　市、区档案局是市、区档案事业的行政管理部门，其主要职责是：（一）贯彻执行档案工作的法律、法规和政策，制定本行政区域内档案事业发展规划、计划和档案管理规定、工作制度；（二）依法监督、指导本行政区域内的档案工作，开展执法检查，依法查处违法行为；
列举前两项归类核对
-/
def check_fe9a5c343e04_11 : Rule :=
  ⟨"市、区档案局是市、区档案事业的行政管理部门，其主要职责是", .member, "贯彻执行档案工作的法律、法规和政策，制定本行政区域内档案事业发展规划、计划和档案管理规定、工作制度", "依法监督、指导本行政区域内的档案工作，开展执法检查，依法查处违法行为"⟩
theorem rule_fe9a5c343e04_11 (e : Evidence) (i : Position) :
    review check_fe9a5c343e04_11 e i = .listed ↔
    e.applies check_fe9a5c343e04_11 i (words check_fe9a5c343e04_11 i) = .yes ∧
    e.fact check_fe9a5c343e04_11 i (words check_fe9a5c343e04_11 i) = .yes :=
  positive_iff check_fe9a5c343e04_11 e i
example : tests check_fe9a5c343e04_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第十三条（节选）　市、区文件中心的主要职责是：（一）接收和收集本级国家机关、事业组织、社会团体办理完毕的文件及其电子文件，并向其提供利用；（二）向社会提供公开性文件的利用；
列举前两项归类核对
-/
def check_fe9a5c343e04_13 : Rule :=
  ⟨"市、区文件中心的主要职责是", .member, "接收和收集本级国家机关、事业组织、社会团体办理完毕的文件及其电子文件，并向其提供利用", "向社会提供公开性文件的利用"⟩
theorem rule_fe9a5c343e04_13 (e : Evidence) (i : Position) :
    review check_fe9a5c343e04_13 e i = .listed ↔
    e.applies check_fe9a5c343e04_13 i (words check_fe9a5c343e04_13 i) = .yes ∧
    e.fact check_fe9a5c343e04_13 i (words check_fe9a5c343e04_13 i) = .yes :=
  positive_iff check_fe9a5c343e04_13 e i
example : tests check_fe9a5c343e04_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
