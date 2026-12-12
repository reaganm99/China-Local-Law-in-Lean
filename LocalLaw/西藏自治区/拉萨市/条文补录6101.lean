import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第二十二条（节选）　代表视察的主要内容：（一）宪法、法律、行政法规和自治区制定的地方性法规的实施情况；（二）市人民代表大会及其常务委员会通过的地方性法规、决议、决定贯彻执行情况；
列举前两项归类核对
-/
def check_fc288d91b5cd_22 : Rule :=
  ⟨"代表视察的主要内容", .member, "宪法、法律、行政法规和自治区制定的地方性法规的实施情况", "市人民代表大会及其常务委员会通过的地方性法规、决议、决定贯彻执行情况"⟩
theorem rule_fc288d91b5cd_22 (e : Evidence) (i : Position) :
    review check_fc288d91b5cd_22 e i = .listed ↔
    e.applies check_fc288d91b5cd_22 i (words check_fc288d91b5cd_22 i) = .yes ∧
    e.fact check_fc288d91b5cd_22 i (words check_fc288d91b5cd_22 i) = .yes :=
  positive_iff check_fc288d91b5cd_22 e i
example : tests check_fc288d91b5cd_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第十九条（节选）　建筑物、构筑物的容貌应当符合以下规定：（一）建筑物、构筑物的体量、造型、色调和风格应当按照城市规划要求，与周围景观相协调；（二）未经有关部门批准不得改变建筑物原设计风格、色调；
列举前两项分别核对
-/
def check_bd5b83cfad63_19 : Rule :=
  ⟨"建筑物、构筑物的容貌应当符合以下规定", .must, "建筑物、构筑物的体量、造型、色调和风格应当按照城市规划要求，与周围景观相协调", "未经有关部门批准不得改变建筑物原设计风格、色调"⟩
theorem rule_bd5b83cfad63_19 (e : Evidence) (i : Position) :
    review check_bd5b83cfad63_19 e i = .fulfilled ↔
    e.applies check_bd5b83cfad63_19 i (words check_bd5b83cfad63_19 i) = .yes ∧
    e.fact check_bd5b83cfad63_19 i (words check_bd5b83cfad63_19 i) = .yes :=
  positive_iff check_bd5b83cfad63_19 e i
example : tests check_bd5b83cfad63_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第五条（节选）　各级人民政府水行政主管部门在水利工程监督管理方面的主要职责是：（一）负责制定并组织实施水利工程管理工作的规划和年度计划；（二）制定并实施水情调度方案，保证水利工程设施正常运行；
列举前两项归类核对
-/
def check_f6f1d07f3e52_5 : Rule :=
  ⟨"各级人民政府水行政主管部门在水利工程监督管理方面的主要职责是", .member, "负责制定并组织实施水利工程管理工作的规划和年度计划", "制定并实施水情调度方案，保证水利工程设施正常运行"⟩
theorem rule_f6f1d07f3e52_5 (e : Evidence) (i : Position) :
    review check_f6f1d07f3e52_5 e i = .listed ↔
    e.applies check_f6f1d07f3e52_5 i (words check_f6f1d07f3e52_5 i) = .yes ∧
    e.fact check_f6f1d07f3e52_5 i (words check_f6f1d07f3e52_5 i) = .yes :=
  positive_iff check_f6f1d07f3e52_5 e i
example : tests check_f6f1d07f3e52_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第四十六条（节选）　物业服务人应当将下列信息在物业服务区域内显著位置公开并及时更新：（一）营业执照、物业项目负责人和各项服务主管人员的基本情况及联系方式、服务投诉电话；（二）物业服务内容、物业服务标准、收费项目、收费标准、计收方式；
列举前两项分别核对
-/
def check_6ce3c5d2fad8_46 : Rule :=
  ⟨"物业服务人应当将下列信息在物业服务区域内显著位置公开并及时更新", .must, "营业执照、物业项目负责人和各项服务主管人员的基本情况及联系方式、服务投诉电话", "物业服务内容、物业服务标准、收费项目、收费标准、计收方式"⟩
theorem rule_6ce3c5d2fad8_46 (e : Evidence) (i : Position) :
    review check_6ce3c5d2fad8_46 e i = .fulfilled ↔
    e.applies check_6ce3c5d2fad8_46 i (words check_6ce3c5d2fad8_46 i) = .yes ∧
    e.fact check_6ce3c5d2fad8_46 i (words check_6ce3c5d2fad8_46 i) = .yes :=
  positive_iff check_6ce3c5d2fad8_46 e i
example : tests check_6ce3c5d2fad8_46 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
