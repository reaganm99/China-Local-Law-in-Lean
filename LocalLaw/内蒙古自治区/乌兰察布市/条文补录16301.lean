import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第二十七条（节选）　有下列情形之一的，由市、旗县级人民政府城市园林绿化主管部门批准后可以砍伐：（一）经鉴定已经死亡的;（二）危及人身、居住、公共设施运行安全，且无移植价值的；
按引导语核对前两项的归属
-/
def check_3b4c1bf9b062_27 : Rule :=
  ⟨"有下列情形之一的，由市、旗县级人民政府城市园林绿化主管部门批准后可以砍伐", .member, "经鉴定已经死亡的", "危及人身、居住、公共设施运行安全，且无移植价值的"⟩
theorem rule_3b4c1bf9b062_27 (e : Evidence) (i : Position) :
    review check_3b4c1bf9b062_27 e i = .listed ↔
    e.applies check_3b4c1bf9b062_27 i (words check_3b4c1bf9b062_27 i) = .yes ∧
    e.fact check_3b4c1bf9b062_27 i (words check_3b4c1bf9b062_27 i) = .yes :=
  positive_iff check_3b4c1bf9b062_27 e i
example : tests check_3b4c1bf9b062_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第三十条（节选）　物业服务人有下列失信行为之一的，应当按照有关规定录入物业服务人信用档案，纳入信用信息公示系统：（一）在物业项目招投标活动中提供虚假信息，骗取中标的；（二）物业服务合同依法解除或者终止后拒不撤出物业服务区域，撤出时未按照规定办理交接手续，或者未按照规定移交资料，造成物业服务混乱的；
按引导语核对前两项的归属
-/
def check_2220f4bfd8f0_30 : Rule :=
  ⟨"物业服务人有下列失信行为之一的，应当按照有关规定录入物业服务人信用档案，纳入信用信息公示系统", .member, "在物业项目招投标活动中提供虚假信息，骗取中标的", "物业服务合同依法解除或者终止后拒不撤出物业服务区域，撤出时未按照规定办理交接手续，或者未按照规定移交资料，造成物业服务混乱的"⟩
theorem rule_2220f4bfd8f0_30 (e : Evidence) (i : Position) :
    review check_2220f4bfd8f0_30 e i = .listed ↔
    e.applies check_2220f4bfd8f0_30 i (words check_2220f4bfd8f0_30 i) = .yes ∧
    e.fact check_2220f4bfd8f0_30 i (words check_2220f4bfd8f0_30 i) = .yes :=
  positive_iff check_2220f4bfd8f0_30 e i
example : tests check_2220f4bfd8f0_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第三十二条（节选）　物业管理区域内禁止下列行为：（一）损坏或者擅自变动房屋承重结构、主体结构；（二）将无防水要求的房屋或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的厨房、卧室、起居室和书房的上方；
按引导语核对前两项禁止事项
-/
def check_2220f4bfd8f0_32 : Rule :=
  ⟨"物业管理区域内禁止下列行为", .ban, "损坏或者擅自变动房屋承重结构、主体结构", "将无防水要求的房屋或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的厨房、卧室、起居室和书房的上方"⟩
theorem rule_2220f4bfd8f0_32 (e : Evidence) (i : Position) :
    review check_2220f4bfd8f0_32 e i = .prohibited ↔
    e.applies check_2220f4bfd8f0_32 i (words check_2220f4bfd8f0_32 i) = .yes ∧
    e.fact check_2220f4bfd8f0_32 i (words check_2220f4bfd8f0_32 i) = .yes :=
  positive_iff check_2220f4bfd8f0_32 e i
example : tests check_2220f4bfd8f0_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第三十三条（节选）　供水、供电、供热、供气、排水等经营单位，应当按以下规定负责物业管理区域内相关设施设备的维修、养护和更新，并承担所产生的费用，业主自行增加的设施设备除外：（一）业主终端计量水表及以外的供水设施设备；（二）业主终端计量电表及以外的供电设施设备（集中设表的，为用户户外的供电设施设备）；
按引导语核对前两项的归属
-/
def check_2220f4bfd8f0_33 : Rule :=
  ⟨"供水、供电、供热、供气、排水等经营单位，应当按以下规定负责物业管理区域内相关设施设备的维修、养护和更新，并承担所产生的费用，业主自行增加的设施设备除外", .member, "业主终端计量水表及以外的供水设施设备", "业主终端计量电表及以外的供电设施设备（集中设表的，为用户户外的供电设施设备）"⟩
theorem rule_2220f4bfd8f0_33 (e : Evidence) (i : Position) :
    review check_2220f4bfd8f0_33 e i = .listed ↔
    e.applies check_2220f4bfd8f0_33 i (words check_2220f4bfd8f0_33 i) = .yes ∧
    e.fact check_2220f4bfd8f0_33 i (words check_2220f4bfd8f0_33 i) = .yes :=
  positive_iff check_2220f4bfd8f0_33 e i
example : tests check_2220f4bfd8f0_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第四十七条（节选）　本条例下列用语的含义是：（一）物业是指房屋以及与之配套的设施设备和相关场地等；（二）物业管理是指业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，对房屋以及配套的设施设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和公共秩序的活动；
按引导语核对前两项的归属
-/
def check_2220f4bfd8f0_47 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "物业是指房屋以及与之配套的设施设备和相关场地等", "物业管理是指业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，对房屋以及配套的设施设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和公共秩序的活动"⟩
theorem rule_2220f4bfd8f0_47 (e : Evidence) (i : Position) :
    review check_2220f4bfd8f0_47 e i = .listed ↔
    e.applies check_2220f4bfd8f0_47 i (words check_2220f4bfd8f0_47 i) = .yes ∧
    e.fact check_2220f4bfd8f0_47 i (words check_2220f4bfd8f0_47 i) = .yes :=
  positive_iff check_2220f4bfd8f0_47 e i
example : tests check_2220f4bfd8f0_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
