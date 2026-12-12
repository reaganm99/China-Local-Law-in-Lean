import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第八条（节选）　市、区应当设立历史文化风貌街区和优秀历史建筑保护专项资金，来源包括：（一）财政预算安排的资金；（二）社会各界的捐赠；
列举前两项归类核对
-/
def check_a8199ea501d2_8 : Rule :=
  ⟨"市、区应当设立历史文化风貌街区和优秀历史建筑保护专项资金，来源包括", .member, "财政预算安排的资金", "社会各界的捐赠"⟩
theorem rule_a8199ea501d2_8 (e : Evidence) (i : Position) :
    review check_a8199ea501d2_8 e i = .listed ↔
    e.applies check_a8199ea501d2_8 i (words check_a8199ea501d2_8 i) = .yes ∧
    e.fact check_a8199ea501d2_8 i (words check_a8199ea501d2_8 i) = .yes :=
  positive_iff check_a8199ea501d2_8 e i
example : tests check_a8199ea501d2_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第二十一条（节选）　计拨审计的对象包括：（一）本级工会所对应的工会经费计拨单位；（二）与本级工会存在经费上解关系的下一级工会所对应的工会经费计拨单位。
列举前两项归类核对
-/
def check_c6bac84f89d1_21 : Rule :=
  ⟨"计拨审计的对象包括", .member, "本级工会所对应的工会经费计拨单位", "与本级工会存在经费上解关系的下一级工会所对应的工会经费计拨单位"⟩
theorem rule_c6bac84f89d1_21 (e : Evidence) (i : Position) :
    review check_c6bac84f89d1_21 e i = .listed ↔
    e.applies check_c6bac84f89d1_21 i (words check_c6bac84f89d1_21 i) = .yes ∧
    e.fact check_c6bac84f89d1_21 i (words check_c6bac84f89d1_21 i) = .yes :=
  positive_iff check_c6bac84f89d1_21 e i
example : tests check_c6bac84f89d1_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第二十七条（节选）　工会经审会审计监督的事项包括：（一）各级工会的经费收支、资产管理等全部经济活动；（二）工会所属单位的财务收支、资产管理和经营活动；
列举前两项归类核对
-/
def check_c6bac84f89d1_27 : Rule :=
  ⟨"工会经审会审计监督的事项包括", .member, "各级工会的经费收支、资产管理等全部经济活动", "工会所属单位的财务收支、资产管理和经营活动"⟩
theorem rule_c6bac84f89d1_27 (e : Evidence) (i : Position) :
    review check_c6bac84f89d1_27 e i = .listed ↔
    e.applies check_c6bac84f89d1_27 i (words check_c6bac84f89d1_27 i) = .yes ∧
    e.fact check_c6bac84f89d1_27 i (words check_c6bac84f89d1_27 i) = .yes :=
  positive_iff check_c6bac84f89d1_27 e i
example : tests check_c6bac84f89d1_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第二条（节选）　本条例所称政府投资项目，是指政府投资和以政府投资为主的建设项目，包括：（一）使用预算资金、专项建设基金、政府债务资金等财政资金占项目总投资的比例超过百分之五十的建设项目；（二）财政资金占项目总投资的比例在百分之五十以下，但政府拥有项目建设、运营实际控制权的建设项目，或者项目建设单位为事业单位、国有或者国有控股企业的涉及社会公共利益、公共安全的基础设施、公用事业建设项目；
列举前两项归类核对
-/
def check_d6ecd238b10b_2 : Rule :=
  ⟨"本条例所称政府投资项目，是指政府投资和以政府投资为主的建设项目，包括", .member, "使用预算资金、专项建设基金、政府债务资金等财政资金占项目总投资的比例超过百分之五十的建设项目", "财政资金占项目总投资的比例在百分之五十以下，但政府拥有项目建设、运营实际控制权的建设项目，或者项目建设单位为事业单位、国有或者国有控股企业的涉及社会公共利益、公共安全的基础设施、公用事业建设项目"⟩
theorem rule_d6ecd238b10b_2 (e : Evidence) (i : Position) :
    review check_d6ecd238b10b_2 e i = .listed ↔
    e.applies check_d6ecd238b10b_2 i (words check_d6ecd238b10b_2 i) = .yes ∧
    e.fact check_d6ecd238b10b_2 i (words check_d6ecd238b10b_2 i) = .yes :=
  positive_iff check_d6ecd238b10b_2 e i
example : tests check_d6ecd238b10b_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第七条（节选）　文化市场在市和区人民政府的统一领导下，由文化、广播电视和新闻出版行政管理部门实行分级管理，其共同职责是：（一）宣传和贯彻执行有关文化市场管理的法律、法规；（二）建立、健全文化市场管理制度；
列举前两项归类核对
-/
def check_1ec5836c191b_7 : Rule :=
  ⟨"文化市场在市和区人民政府的统一领导下，由文化、广播电视和新闻出版行政管理部门实行分级管理，其共同职责是", .member, "宣传和贯彻执行有关文化市场管理的法律、法规", "建立、健全文化市场管理制度"⟩
theorem rule_1ec5836c191b_7 (e : Evidence) (i : Position) :
    review check_1ec5836c191b_7 e i = .listed ↔
    e.applies check_1ec5836c191b_7 i (words check_1ec5836c191b_7 i) = .yes ∧
    e.fact check_1ec5836c191b_7 i (words check_1ec5836c191b_7 i) = .yes :=
  positive_iff check_1ec5836c191b_7 e i
example : tests check_1ec5836c191b_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第十四条（节选）　法律援助包括以下形式：（一）法律咨询、代拟法律文书；（二）民事、行政诉讼代理和劳动人事争议仲裁代理；
列举前两项归类核对
-/
def check_f08b8d734dc0_14 : Rule :=
  ⟨"法律援助包括以下形式", .member, "法律咨询、代拟法律文书", "民事、行政诉讼代理和劳动人事争议仲裁代理"⟩
theorem rule_f08b8d734dc0_14 (e : Evidence) (i : Position) :
    review check_f08b8d734dc0_14 e i = .listed ↔
    e.applies check_f08b8d734dc0_14 i (words check_f08b8d734dc0_14 i) = .yes ∧
    e.fact check_f08b8d734dc0_14 i (words check_f08b8d734dc0_14 i) = .yes :=
  positive_iff check_f08b8d734dc0_14 e i
example : tests check_f08b8d734dc0_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第十四条（节选）　本市基础测绘包括：（一）本市统一的测绘基准和测绘系统的建立；（二）城市基础地理信息系统的建立、更新和维护；
列举前两项归类核对
-/
def check_b34aa2023799_14 : Rule :=
  ⟨"本市基础测绘包括", .member, "本市统一的测绘基准和测绘系统的建立", "城市基础地理信息系统的建立、更新和维护"⟩
theorem rule_b34aa2023799_14 (e : Evidence) (i : Position) :
    review check_b34aa2023799_14 e i = .listed ↔
    e.applies check_b34aa2023799_14 i (words check_b34aa2023799_14 i) = .yes ∧
    e.fact check_b34aa2023799_14 i (words check_b34aa2023799_14 i) = .yes :=
  positive_iff check_b34aa2023799_14 e i
example : tests check_b34aa2023799_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第二十六条（节选）　市测绘主管部门应当会同相关部门定期向社会公布测绘单位的下列信息：（一）测绘资质等级；（二）业务范围；
列举前两项分别核对
-/
def check_b34aa2023799_26 : Rule :=
  ⟨"市测绘主管部门应当会同相关部门定期向社会公布测绘单位的下列信息", .must, "测绘资质等级", "业务范围"⟩
theorem rule_b34aa2023799_26 (e : Evidence) (i : Position) :
    review check_b34aa2023799_26 e i = .fulfilled ↔
    e.applies check_b34aa2023799_26 i (words check_b34aa2023799_26 i) = .yes ∧
    e.fact check_b34aa2023799_26 i (words check_b34aa2023799_26 i) = .yes :=
  positive_iff check_b34aa2023799_26 e i
example : tests check_b34aa2023799_26 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第五条（节选）　市、区爱卫会的主要职责是：（一）贯彻实施有关爱国卫生工作的法律、法规和规章；（二）制定爱国卫生工作规划、计划、规范和标准；
列举前两项归类核对
-/
def check_bdb807bda002_5 : Rule :=
  ⟨"市、区爱卫会的主要职责是", .member, "贯彻实施有关爱国卫生工作的法律、法规和规章", "制定爱国卫生工作规划、计划、规范和标准"⟩
theorem rule_bdb807bda002_5 (e : Evidence) (i : Position) :
    review check_bdb807bda002_5 e i = .listed ↔
    e.applies check_bdb807bda002_5 i (words check_bdb807bda002_5 i) = .yes ∧
    e.fact check_bdb807bda002_5 i (words check_bdb807bda002_5 i) = .yes :=
  positive_iff check_bdb807bda002_5 e i
example : tests check_bdb807bda002_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第十七条（节选）　财政经济委员会应当重点从以下方面进行初步审查：（一）上一年市本级预算执行情况是否符合市人民代表大会预算决议要求；（二）预算安排是否符合《中华人民共和国预算法》及有关法律法规的规定；
列举前两项分别核对
-/
def check_335eeeeaddca_17 : Rule :=
  ⟨"财政经济委员会应当重点从以下方面进行初步审查", .must, "上一年市本级预算执行情况是否符合市人民代表大会预算决议要求", "预算安排是否符合《中华人民共和国预算法》及有关法律法规的规定"⟩
theorem rule_335eeeeaddca_17 (e : Evidence) (i : Position) :
    review check_335eeeeaddca_17 e i = .fulfilled ↔
    e.applies check_335eeeeaddca_17 i (words check_335eeeeaddca_17 i) = .yes ∧
    e.fact check_335eeeeaddca_17 i (words check_335eeeeaddca_17 i) = .yes :=
  positive_iff check_335eeeeaddca_17 e i
example : tests check_335eeeeaddca_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
