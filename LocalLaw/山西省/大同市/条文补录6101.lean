import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第二十五条（节选）　乡、镇人民代表大会主席团在会议期间的职责是：（一）决定大会日程和列席本级人民代表大会会议人员名单；（二）提出会议的议程草案，会议选举办法草案，议案表决办法草案等，提请代表大会预备会议通过；
列举前两项归类核对
-/
def check_5b8472ceeae1_25 : Rule :=
  ⟨"乡、镇人民代表大会主席团在会议期间的职责是", .member, "决定大会日程和列席本级人民代表大会会议人员名单", "提出会议的议程草案，会议选举办法草案，议案表决办法草案等，提请代表大会预备会议通过"⟩
theorem rule_5b8472ceeae1_25 (e : Evidence) (i : Position) :
    review check_5b8472ceeae1_25 e i = .listed ↔
    e.applies check_5b8472ceeae1_25 i (words check_5b8472ceeae1_25 i) = .yes ∧
    e.fact check_5b8472ceeae1_25 i (words check_5b8472ceeae1_25 i) = .yes :=
  positive_iff check_5b8472ceeae1_25 e i
example : tests check_5b8472ceeae1_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第二十九条（节选）　乡、镇人民代表大会闭会期间，主席的职责是：（一）负责召集和主持本级人民代表大会主席团会议；（二）协助本级人民代表大会代表组建代表小组，制订学习和工作计划，开展活动；
列举前两项归类核对
-/
def check_5b8472ceeae1_29 : Rule :=
  ⟨"乡、镇人民代表大会闭会期间，主席的职责是", .member, "负责召集和主持本级人民代表大会主席团会议", "协助本级人民代表大会代表组建代表小组，制订学习和工作计划，开展活动"⟩
theorem rule_5b8472ceeae1_29 (e : Evidence) (i : Position) :
    review check_5b8472ceeae1_29 e i = .listed ↔
    e.applies check_5b8472ceeae1_29 i (words check_5b8472ceeae1_29 i) = .yes ∧
    e.fact check_5b8472ceeae1_29 i (words check_5b8472ceeae1_29 i) = .yes :=
  positive_iff check_5b8472ceeae1_29 e i
example : tests check_5b8472ceeae1_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第四十九条（节选）　视察的主要内容：（一）宪法、法律、法规和上级、本级人民代表大会及其常务委员会决议、决定的执行情况；（二）本市的国民经济和社会发展计划，财政预算执行情况；
列举前两项归类核对
-/
def check_d204bd00ac2f_49 : Rule :=
  ⟨"视察的主要内容", .member, "宪法、法律、法规和上级、本级人民代表大会及其常务委员会决议、决定的执行情况", "本市的国民经济和社会发展计划，财政预算执行情况"⟩
theorem rule_d204bd00ac2f_49 (e : Evidence) (i : Position) :
    review check_d204bd00ac2f_49 e i = .listed ↔
    e.applies check_d204bd00ac2f_49 i (words check_d204bd00ac2f_49 i) = .yes ∧
    e.fact check_d204bd00ac2f_49 i (words check_d204bd00ac2f_49 i) = .yes :=
  positive_iff check_d204bd00ac2f_49 e i
example : tests check_d204bd00ac2f_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第十四条（节选）　主席团的主要职责是：（一）主持代表大会会议；（二）领导代表大会各委员会的工作；
列举前两项归类核对
-/
def check_c1021ec9d121_14 : Rule :=
  ⟨"主席团的主要职责是", .member, "主持代表大会会议", "领导代表大会各委员会的工作"⟩
theorem rule_c1021ec9d121_14 (e : Evidence) (i : Position) :
    review check_c1021ec9d121_14 e i = .listed ↔
    e.applies check_c1021ec9d121_14 i (words check_c1021ec9d121_14 i) = .yes ∧
    e.fact check_c1021ec9d121_14 i (words check_c1021ec9d121_14 i) = .yes :=
  positive_iff check_c1021ec9d121_14 e i
example : tests check_c1021ec9d121_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第七条（节选）　市人民政府的主要职责是：（一）制定本市行政区域内农村公路的配套政策和措施；（二）统筹安排本级农村公路养护资金，并监督本行政区域内农村公路养护资金的使用情况；
列举前两项归类核对
-/
def check_fdc9dd0261d6_7 : Rule :=
  ⟨"市人民政府的主要职责是", .member, "制定本市行政区域内农村公路的配套政策和措施", "统筹安排本级农村公路养护资金，并监督本行政区域内农村公路养护资金的使用情况"⟩
theorem rule_fdc9dd0261d6_7 (e : Evidence) (i : Position) :
    review check_fdc9dd0261d6_7 e i = .listed ↔
    e.applies check_fdc9dd0261d6_7 i (words check_fdc9dd0261d6_7 i) = .yes ∧
    e.fact check_fdc9dd0261d6_7 i (words check_fdc9dd0261d6_7 i) = .yes :=
  positive_iff check_fdc9dd0261d6_7 e i
example : tests check_fdc9dd0261d6_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第八条（节选）　市人民政府交通运输主管部门的主要职责是：（一）负责农村公路养护管理的行业管理和业务技术指导；（二）编制下达本市农村公路养护管理计划；
列举前两项归类核对
-/
def check_fdc9dd0261d6_8 : Rule :=
  ⟨"市人民政府交通运输主管部门的主要职责是", .member, "负责农村公路养护管理的行业管理和业务技术指导", "编制下达本市农村公路养护管理计划"⟩
theorem rule_fdc9dd0261d6_8 (e : Evidence) (i : Position) :
    review check_fdc9dd0261d6_8 e i = .listed ↔
    e.applies check_fdc9dd0261d6_8 i (words check_fdc9dd0261d6_8 i) = .yes ∧
    e.fact check_fdc9dd0261d6_8 i (words check_fdc9dd0261d6_8 i) = .yes :=
  positive_iff check_fdc9dd0261d6_8 e i
example : tests check_fdc9dd0261d6_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第九条（节选）　县（区）人民政府是农村公路养护管理的责任主体，其主要职责是：（一）负责组织实施农村公路建设规划，编制农村公路养护建议计划；（二）筹集和管理农村公路养护资金；
列举前两项归类核对
-/
def check_fdc9dd0261d6_9 : Rule :=
  ⟨"县（区）人民政府是农村公路养护管理的责任主体，其主要职责是", .member, "负责组织实施农村公路建设规划，编制农村公路养护建议计划", "筹集和管理农村公路养护资金"⟩
theorem rule_fdc9dd0261d6_9 (e : Evidence) (i : Position) :
    review check_fdc9dd0261d6_9 e i = .listed ↔
    e.applies check_fdc9dd0261d6_9 i (words check_fdc9dd0261d6_9 i) = .yes ∧
    e.fact check_fdc9dd0261d6_9 i (words check_fdc9dd0261d6_9 i) = .yes :=
  positive_iff check_fdc9dd0261d6_9 e i
example : tests check_fdc9dd0261d6_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第十五条（节选）　县道养护资金的主要来源包括：（一）省级财政预算中专项列支的农村公路养护资金；（二）省人民政府交通运输主管部门从成品油消费税中统筹安排的农村公路养护资金。
列举前两项归类核对
-/
def check_fdc9dd0261d6_15 : Rule :=
  ⟨"县道养护资金的主要来源包括", .member, "省级财政预算中专项列支的农村公路养护资金", "省人民政府交通运输主管部门从成品油消费税中统筹安排的农村公路养护资金"⟩
theorem rule_fdc9dd0261d6_15 (e : Evidence) (i : Position) :
    review check_fdc9dd0261d6_15 e i = .listed ↔
    e.applies check_fdc9dd0261d6_15 i (words check_fdc9dd0261d6_15 i) = .yes ∧
    e.fact check_fdc9dd0261d6_15 i (words check_fdc9dd0261d6_15 i) = .yes :=
  positive_iff check_fdc9dd0261d6_15 e i
example : tests check_fdc9dd0261d6_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第十六条（节选）　乡道养护资金的主要来源包括：（一）省人民政府交通运输主管部门从成品油消费税中统筹安排的农村公路养护资金；（二）市级财政年度预算中专项列支的农村公路养护资金；
列举前两项归类核对
-/
def check_fdc9dd0261d6_16 : Rule :=
  ⟨"乡道养护资金的主要来源包括", .member, "省人民政府交通运输主管部门从成品油消费税中统筹安排的农村公路养护资金", "市级财政年度预算中专项列支的农村公路养护资金"⟩
theorem rule_fdc9dd0261d6_16 (e : Evidence) (i : Position) :
    review check_fdc9dd0261d6_16 e i = .listed ↔
    e.applies check_fdc9dd0261d6_16 i (words check_fdc9dd0261d6_16 i) = .yes ∧
    e.fact check_fdc9dd0261d6_16 i (words check_fdc9dd0261d6_16 i) = .yes :=
  positive_iff check_fdc9dd0261d6_16 e i
example : tests check_fdc9dd0261d6_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第五十八条（节选）　建设工程竣工后，建设单位或者个人应当持以下材料向市、县城乡规划主管部门申请规划条件核实：（一）规划条件核实申请；（二）选址意见书、建设用地规划许可证和建设工程规划许可证；
列举前两项分别核对
-/
def check_f61218c63b89_58 : Rule :=
  ⟨"建设工程竣工后，建设单位或者个人应当持以下材料向市、县城乡规划主管部门申请规划条件核实", .must, "规划条件核实申请", "选址意见书、建设用地规划许可证和建设工程规划许可证"⟩
theorem rule_f61218c63b89_58 (e : Evidence) (i : Position) :
    review check_f61218c63b89_58 e i = .fulfilled ↔
    e.applies check_f61218c63b89_58 i (words check_f61218c63b89_58 i) = .yes ∧
    e.fact check_f61218c63b89_58 i (words check_f61218c63b89_58 i) = .yes :=
  positive_iff check_f61218c63b89_58 e i
example : tests check_f61218c63b89_58 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第三条（节选）　本规定所称户外广告包括：（一）利用户外场所、空间、设施发布的，以展示牌、电子显示装置、灯箱、霓虹灯为载体的广告；（二）利用交通工具、水上漂浮物、升空器具、充气物、模型表面绘制、张贴、悬挂的广告；
列举前两项归类核对
-/
def check_bb825c5980f3_3 : Rule :=
  ⟨"本规定所称户外广告包括", .member, "利用户外场所、空间、设施发布的，以展示牌、电子显示装置、灯箱、霓虹灯为载体的广告", "利用交通工具、水上漂浮物、升空器具、充气物、模型表面绘制、张贴、悬挂的广告"⟩
theorem rule_bb825c5980f3_3 (e : Evidence) (i : Position) :
    review check_bb825c5980f3_3 e i = .listed ↔
    e.applies check_bb825c5980f3_3 i (words check_bb825c5980f3_3 i) = .yes ∧
    e.fact check_bb825c5980f3_3 i (words check_bb825c5980f3_3 i) = .yes :=
  positive_iff check_bb825c5980f3_3 e i
example : tests check_bb825c5980f3_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第十条（节选）　下列村务事项应当及时公布：（一）国家和各级政府征用土地的方案，征地各种补偿费收入和发放、使用情况；（二）救灾救助款物、扶贫款物、社会捐赠款物的数额及其发放情况；
列举前两项分别核对
-/
def check_6b9f14cb7402_10 : Rule :=
  ⟨"下列村务事项应当及时公布", .must, "国家和各级政府征用土地的方案，征地各种补偿费收入和发放、使用情况", "救灾救助款物、扶贫款物、社会捐赠款物的数额及其发放情况"⟩
theorem rule_6b9f14cb7402_10 (e : Evidence) (i : Position) :
    review check_6b9f14cb7402_10 e i = .fulfilled ↔
    e.applies check_6b9f14cb7402_10 i (words check_6b9f14cb7402_10 i) = .yes ∧
    e.fact check_6b9f14cb7402_10 i (words check_6b9f14cb7402_10 i) = .yes :=
  positive_iff check_6b9f14cb7402_10 e i
example : tests check_6b9f14cb7402_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第六条（节选）　其主要职责是：（一）宣传和贯彻执行国家和省、市有关河道管理的法律、法规和规章；（二）组织编制和实施河道整治、开发利用规划和建设计划；
列举前两项归类核对
-/
def check_3d83fec97de0_6 : Rule :=
  ⟨"其主要职责是", .member, "宣传和贯彻执行国家和省、市有关河道管理的法律、法规和规章", "组织编制和实施河道整治、开发利用规划和建设计划"⟩
theorem rule_3d83fec97de0_6 (e : Evidence) (i : Position) :
    review check_3d83fec97de0_6 e i = .listed ↔
    e.applies check_3d83fec97de0_6 i (words check_3d83fec97de0_6 i) = .yes ∧
    e.fact check_3d83fec97de0_6 i (words check_3d83fec97de0_6 i) = .yes :=
  positive_iff check_3d83fec97de0_6 e i
example : tests check_3d83fec97de0_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第三十四条（节选）　市、县（区）负有监督管理职能的部门发现越层越界开采煤炭资源的，应当依法责令煤炭矿山企业采取以下措施：（一）拆除越层越界开采的设备；（二）在越层越界处本矿界内一侧砌筑永久密闭；
列举前两项分别核对
-/
def check_a58592d3c24a_34 : Rule :=
  ⟨"市、县（区）负有监督管理职能的部门发现越层越界开采煤炭资源的，应当依法责令煤炭矿山企业采取以下措施", .must, "拆除越层越界开采的设备", "在越层越界处本矿界内一侧砌筑永久密闭"⟩
theorem rule_a58592d3c24a_34 (e : Evidence) (i : Position) :
    review check_a58592d3c24a_34 e i = .fulfilled ↔
    e.applies check_a58592d3c24a_34 i (words check_a58592d3c24a_34 i) = .yes ∧
    e.fact check_a58592d3c24a_34 i (words check_a58592d3c24a_34 i) = .yes :=
  positive_iff check_a58592d3c24a_34 e i
example : tests check_a58592d3c24a_34 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第二十一条（节选）　生活垃圾分类投放管理责任人应当履行下列管理责任：（一）建立生活垃圾分类日常管理制度；（二）按照分类标准和实际需要，合理设置生活垃圾分类投放点和收集容器，保持收集容器正常使用；
列举前两项分别核对
-/
def check_08e395906c66_21 : Rule :=
  ⟨"生活垃圾分类投放管理责任人应当履行下列管理责任", .must, "建立生活垃圾分类日常管理制度", "按照分类标准和实际需要，合理设置生活垃圾分类投放点和收集容器，保持收集容器正常使用"⟩
theorem rule_08e395906c66_21 (e : Evidence) (i : Position) :
    review check_08e395906c66_21 e i = .fulfilled ↔
    e.applies check_08e395906c66_21 i (words check_08e395906c66_21 i) = .yes ∧
    e.fact check_08e395906c66_21 i (words check_08e395906c66_21 i) = .yes :=
  positive_iff check_08e395906c66_21 e i
example : tests check_08e395906c66_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第六条（节选）　大同火山群管理机构负责大同火山群保护和管理的具体工作，主要职责是：（一）宣传贯彻执行国家、省、市有关地质遗迹景观管理的法律法规、方针政策；（二）拟定并组织编制、申报地质遗迹保护规划，并依照规划进行保护管理和开发建设；
列举前两项归类核对
-/
def check_1fa4be074cf1_6 : Rule :=
  ⟨"大同火山群管理机构负责大同火山群保护和管理的具体工作，主要职责是", .member, "宣传贯彻执行国家、省、市有关地质遗迹景观管理的法律法规、方针政策", "拟定并组织编制、申报地质遗迹保护规划，并依照规划进行保护管理和开发建设"⟩
theorem rule_1fa4be074cf1_6 (e : Evidence) (i : Position) :
    review check_1fa4be074cf1_6 e i = .listed ↔
    e.applies check_1fa4be074cf1_6 i (words check_1fa4be074cf1_6 i) = .yes ∧
    e.fact check_1fa4be074cf1_6 i (words check_1fa4be074cf1_6 i) = .yes :=
  positive_iff check_1fa4be074cf1_6 e i
example : tests check_1fa4be074cf1_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
