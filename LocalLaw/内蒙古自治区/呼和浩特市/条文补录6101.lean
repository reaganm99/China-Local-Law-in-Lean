import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第十三条（节选）　代表视察的主要内容：（一）宪法、法律、法规的实施情况；（二）市人民代表大会及其常务委员会决议、决定贯彻执行情况；
列举前两项归类核对
-/
def check_271db2382d6f_13 : Rule :=
  ⟨"代表视察的主要内容", .member, "宪法、法律、法规的实施情况", "市人民代表大会及其常务委员会决议、决定贯彻执行情况"⟩
theorem rule_271db2382d6f_13 (e : Evidence) (i : Position) :
    review check_271db2382d6f_13 e i = .listed ↔
    e.applies check_271db2382d6f_13 i (words check_271db2382d6f_13 i) = .yes ∧
    e.fact check_271db2382d6f_13 i (words check_271db2382d6f_13 i) = .yes :=
  positive_iff check_271db2382d6f_13 e i
example : tests check_271db2382d6f_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第四十条（节选）　秘书长的主要职责：（一）负责市人民代表大会会议、常务委员会会议、主任会议的会务组织工作；（二）负责常务委员会会议、主任会议决定事项的督促、检查工作；
列举前两项归类核对
-/
def check_1e6d29cf4ee6_40 : Rule :=
  ⟨"秘书长的主要职责", .member, "负责市人民代表大会会议、常务委员会会议、主任会议的会务组织工作", "负责常务委员会会议、主任会议决定事项的督促、检查工作"⟩
theorem rule_1e6d29cf4ee6_40 (e : Evidence) (i : Position) :
    review check_1e6d29cf4ee6_40 e i = .listed ↔
    e.applies check_1e6d29cf4ee6_40 i (words check_1e6d29cf4ee6_40 i) = .yes ∧
    e.fact check_1e6d29cf4ee6_40 i (words check_1e6d29cf4ee6_40 i) = .yes :=
  positive_iff check_1e6d29cf4ee6_40 e i
example : tests check_1e6d29cf4ee6_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第四十七条（节选）　专门委员会的主要职责是：（一）审议市人民代表大会主席团或者常务委员会交付的有关议案，向市人民代表大会主席团或者常务委员会提出审议结果的报告；（二）向常务委员会提出属于常务委员会职权范围内同专门委员会有关的议案，组织起草有关议案草案；
列举前两项归类核对
-/
def check_1e6d29cf4ee6_47 : Rule :=
  ⟨"专门委员会的主要职责是", .member, "审议市人民代表大会主席团或者常务委员会交付的有关议案，向市人民代表大会主席团或者常务委员会提出审议结果的报告", "向常务委员会提出属于常务委员会职权范围内同专门委员会有关的议案，组织起草有关议案草案"⟩
theorem rule_1e6d29cf4ee6_47 (e : Evidence) (i : Position) :
    review check_1e6d29cf4ee6_47 e i = .listed ↔
    e.applies check_1e6d29cf4ee6_47 i (words check_1e6d29cf4ee6_47 i) = .yes ∧
    e.fact check_1e6d29cf4ee6_47 i (words check_1e6d29cf4ee6_47 i) = .yes :=
  positive_iff check_1e6d29cf4ee6_47 e i
example : tests check_1e6d29cf4ee6_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第四十九条（节选）　工作委员会的主要职责：（一）办理常务委员会指导旗县区和乡镇人民代表大会换届选举工作的具体事宜；（二）办理本级和上级人民代表选举和补选的具体工作；
列举前两项归类核对
-/
def check_1e6d29cf4ee6_49 : Rule :=
  ⟨"工作委员会的主要职责", .member, "办理常务委员会指导旗县区和乡镇人民代表大会换届选举工作的具体事宜", "办理本级和上级人民代表选举和补选的具体工作"⟩
theorem rule_1e6d29cf4ee6_49 (e : Evidence) (i : Position) :
    review check_1e6d29cf4ee6_49 e i = .listed ↔
    e.applies check_1e6d29cf4ee6_49 i (words check_1e6d29cf4ee6_49 i) = .yes ∧
    e.fact check_1e6d29cf4ee6_49 i (words check_1e6d29cf4ee6_49 i) = .yes :=
  positive_iff check_1e6d29cf4ee6_49 e i
example : tests check_1e6d29cf4ee6_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第七条（节选）　各级绿化委员会下设的办公室是各级绿化委员会的常设办事机构，负责对本行政区域的义务植树和国土绿化工作进行具体组织、协调、监督、管理，其主要职责是：（一）负责贯彻国家和自治区有关义务植树、国土绿化的法律、法规、政策和本条例；（二）开展义务植树、国土绿化宣传动员工作；
列举前两项归类核对
-/
def check_8b889ea7ac66_7 : Rule :=
  ⟨"各级绿化委员会下设的办公室是各级绿化委员会的常设办事机构，负责对本行政区域的义务植树和国土绿化工作进行具体组织、协调、监督、管理，其主要职责是", .member, "负责贯彻国家和自治区有关义务植树、国土绿化的法律、法规、政策和本条例", "开展义务植树、国土绿化宣传动员工作"⟩
theorem rule_8b889ea7ac66_7 (e : Evidence) (i : Position) :
    review check_8b889ea7ac66_7 e i = .listed ↔
    e.applies check_8b889ea7ac66_7 i (words check_8b889ea7ac66_7 i) = .yes ∧
    e.fact check_8b889ea7ac66_7 i (words check_8b889ea7ac66_7 i) = .yes :=
  positive_iff check_8b889ea7ac66_7 e i
example : tests check_8b889ea7ac66_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第六条（节选）　市、旗县人民政府交通运输主管部门公路路政管理的主要职责：（一）宣传贯彻执行公路路政管理的法律、法规；（二）保护公路路产；
列举前两项归类核对
-/
def check_36fb88c595ba_6 : Rule :=
  ⟨"市、旗县人民政府交通运输主管部门公路路政管理的主要职责", .member, "宣传贯彻执行公路路政管理的法律、法规", "保护公路路产"⟩
theorem rule_36fb88c595ba_6 (e : Evidence) (i : Position) :
    review check_36fb88c595ba_6 e i = .listed ↔
    e.applies check_36fb88c595ba_6 i (words check_36fb88c595ba_6 i) = .yes ∧
    e.fact check_36fb88c595ba_6 i (words check_36fb88c595ba_6 i) = .yes :=
  positive_iff check_36fb88c595ba_6 e i
example : tests check_36fb88c595ba_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第三条（节选）　本条例所称地名包括：（一）自然地理实体名称，指山、河、湖、滩等名称；（二）行政区划名称，指旗县区，乡（镇）和街道办事处名称；
列举前两项归类核对
-/
def check_9eac690d36ba_3 : Rule :=
  ⟨"本条例所称地名包括", .member, "自然地理实体名称，指山、河、湖、滩等名称", "行政区划名称，指旗县区，乡（镇）和街道办事处名称"⟩
theorem rule_9eac690d36ba_3 (e : Evidence) (i : Position) :
    review check_9eac690d36ba_3 e i = .listed ↔
    e.applies check_9eac690d36ba_3 i (words check_9eac690d36ba_3 i) = .yes ∧
    e.fact check_9eac690d36ba_3 i (words check_9eac690d36ba_3 i) = .yes :=
  positive_iff check_9eac690d36ba_3 e i
example : tests check_9eac690d36ba_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第三十一条（节选）　供热单位应当在服务站点、供热场所宣传栏、官方网站、新媒体服务平台公开并定期更新以下内容：（一）热费价格以及依据；（二）免费服务内容、有偿服务价格标准以及依据；
列举前两项分别核对
-/
def check_56ef24c27cfe_31 : Rule :=
  ⟨"供热单位应当在服务站点、供热场所宣传栏、官方网站、新媒体服务平台公开并定期更新以下内容", .must, "热费价格以及依据", "免费服务内容、有偿服务价格标准以及依据"⟩
theorem rule_56ef24c27cfe_31 (e : Evidence) (i : Position) :
    review check_56ef24c27cfe_31 e i = .fulfilled ↔
    e.applies check_56ef24c27cfe_31 i (words check_56ef24c27cfe_31 i) = .yes ∧
    e.fact check_56ef24c27cfe_31 i (words check_56ef24c27cfe_31 i) = .yes :=
  positive_iff check_56ef24c27cfe_31 e i
example : tests check_56ef24c27cfe_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第六条（节选）　房地产转让包括：（一）买卖房地产的；（二）赠与、继承、分析房地产的；
列举前两项归类核对
-/
def check_fc7e751185bc_6 : Rule :=
  ⟨"房地产转让包括", .member, "买卖房地产的", "赠与、继承、分析房地产的"⟩
theorem rule_fc7e751185bc_6 (e : Evidence) (i : Position) :
    review check_fc7e751185bc_6 e i = .listed ↔
    e.applies check_fc7e751185bc_6 i (words check_fc7e751185bc_6 i) = .yes ∧
    e.fact check_fc7e751185bc_6 i (words check_fc7e751185bc_6 i) = .yes :=
  positive_iff check_fc7e751185bc_6 e i
example : tests check_fc7e751185bc_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第十八条（节选）　排水设施维护运营单位应当履行下列职责：（一）建立巡查、检修等制度，对排水设施进行全面检查、维护、清疏，保证设施的完好和正常运行；（二）发现管道堵塞、污水外溢或者设施损坏、丢失等排水设施异常情况的，应当及时设置醒目警示标志、复原窨井盖，及时采取围蔽、疏通、维修、导流等处理措施，尽快恢复设施正常运行，并清洁地面；
列举前两项分别核对
-/
def check_8b736f9ce5ff_18 : Rule :=
  ⟨"排水设施维护运营单位应当履行下列职责", .must, "建立巡查、检修等制度，对排水设施进行全面检查、维护、清疏，保证设施的完好和正常运行", "发现管道堵塞、污水外溢或者设施损坏、丢失等排水设施异常情况的，应当及时设置醒目警示标志、复原窨井盖，及时采取围蔽、疏通、维修、导流等处理措施，尽快恢复设施正常运行，并清洁地面"⟩
theorem rule_8b736f9ce5ff_18 (e : Evidence) (i : Position) :
    review check_8b736f9ce5ff_18 e i = .fulfilled ↔
    e.applies check_8b736f9ce5ff_18 i (words check_8b736f9ce5ff_18 i) = .yes ∧
    e.fact check_8b736f9ce5ff_18 i (words check_8b736f9ce5ff_18 i) = .yes :=
  positive_iff check_8b736f9ce5ff_18 e i
example : tests check_8b736f9ce5ff_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第三条（节选）　本条例所称城市道路设施包括：（一）车行道、人行道、隔离带、侧石、规划道路用地及其附属设施；（二）桥梁、立交桥、人行天桥、过街地下通道、涵洞、隧道及其附属设施；
列举前两项归类核对
-/
def check_096d2dc21377_3 : Rule :=
  ⟨"本条例所称城市道路设施包括", .member, "车行道、人行道、隔离带、侧石、规划道路用地及其附属设施", "桥梁、立交桥、人行天桥、过街地下通道、涵洞、隧道及其附属设施"⟩
theorem rule_096d2dc21377_3 (e : Evidence) (i : Position) :
    review check_096d2dc21377_3 e i = .listed ↔
    e.applies check_096d2dc21377_3 i (words check_096d2dc21377_3 i) = .yes ∧
    e.fact check_096d2dc21377_3 i (words check_096d2dc21377_3 i) = .yes :=
  positive_iff check_096d2dc21377_3 e i
example : tests check_096d2dc21377_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第六条（节选）　地方气象事业和气象服务包括：（一）专为地方服务的气象台站和气象探测、气象通信、气象灾害监测与防御、气象预警报、气象信息、气象科研教育等工作及其基础设施建设；（二）为生态环境保护、城乡建设、城市大气污染防治和气候资源开发利用等开展应用气候工作；
列举前两项归类核对
-/
def check_0b71e1d3bd4a_6 : Rule :=
  ⟨"地方气象事业和气象服务包括", .member, "专为地方服务的气象台站和气象探测、气象通信、气象灾害监测与防御、气象预警报、气象信息、气象科研教育等工作及其基础设施建设", "为生态环境保护、城乡建设、城市大气污染防治和气候资源开发利用等开展应用气候工作"⟩
theorem rule_0b71e1d3bd4a_6 (e : Evidence) (i : Position) :
    review check_0b71e1d3bd4a_6 e i = .listed ↔
    e.applies check_0b71e1d3bd4a_6 i (words check_0b71e1d3bd4a_6 i) = .yes ∧
    e.fact check_0b71e1d3bd4a_6 i (words check_0b71e1d3bd4a_6 i) = .yes :=
  positive_iff check_0b71e1d3bd4a_6 e i
example : tests check_0b71e1d3bd4a_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第二十二条（节选）　农村环境卫生整治工作应当符合以下要求：（一）路边、河边、桥边等公共环境无暴露的生活垃圾和建筑废弃物；（二）河道、水塘、水沟等水体无漂浮垃圾；
列举前两项分别核对
-/
def check_0efe65f382f1_22 : Rule :=
  ⟨"农村环境卫生整治工作应当符合以下要求", .must, "路边、河边、桥边等公共环境无暴露的生活垃圾和建筑废弃物", "河道、水塘、水沟等水体无漂浮垃圾"⟩
theorem rule_0efe65f382f1_22 (e : Evidence) (i : Position) :
    review check_0efe65f382f1_22 e i = .fulfilled ↔
    e.applies check_0efe65f382f1_22 i (words check_0efe65f382f1_22 i) = .yes ∧
    e.fact check_0efe65f382f1_22 i (words check_0efe65f382f1_22 i) = .yes :=
  positive_iff check_0efe65f382f1_22 e i
example : tests check_0efe65f382f1_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
