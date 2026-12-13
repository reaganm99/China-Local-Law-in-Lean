import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第二十条（节选）　承办单位办理诉求应当遵守以下规定：（一）及时联系服务对象，了解诉求具体情况，听取服务对象意见建议；涉及保密要求的工单应当联系市12345热线管理机构进行办理。（二）依法履行职责，按照12345热线管理机构规定的时限办理诉求。
按引导语核对前两项义务
-/
def check_59eb8441898c_20 : Rule :=
  ⟨"承办单位办理诉求应当遵守以下规定", .must, "及时联系服务对象，了解诉求具体情况，听取服务对象意见建议；涉及保密要求的工单应当联系市12345热线管理机构进行办理", "依法履行职责，按照12345热线管理机构规定的时限办理诉求"⟩
theorem rule_59eb8441898c_20 (e : Evidence) (i : Position) :
    review check_59eb8441898c_20 e i = .fulfilled ↔
    e.applies check_59eb8441898c_20 i (words check_59eb8441898c_20 i) = .yes ∧
    e.fact check_59eb8441898c_20 i (words check_59eb8441898c_20 i) = .yes :=
  positive_iff check_59eb8441898c_20 e i
example : tests check_59eb8441898c_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第三十九条（节选）　禁止从事下列危及城市排水与污水处理设施安全的活动：（一）损毁、盗窃城市排水与污水处理设施；（二）穿凿、堵塞城市排水与污水处理设施；
按引导语核对前两项禁止事项
-/
def check_9aef9bf942a0_39 : Rule :=
  ⟨"禁止从事下列危及城市排水与污水处理设施安全的活动", .ban, "损毁、盗窃城市排水与污水处理设施", "穿凿、堵塞城市排水与污水处理设施"⟩
theorem rule_9aef9bf942a0_39 (e : Evidence) (i : Position) :
    review check_9aef9bf942a0_39 e i = .prohibited ↔
    e.applies check_9aef9bf942a0_39 i (words check_9aef9bf942a0_39 i) = .yes ∧
    e.fact check_9aef9bf942a0_39 i (words check_9aef9bf942a0_39 i) = .yes :=
  positive_iff check_9aef9bf942a0_39 e i
example : tests check_9aef9bf942a0_39 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第十八条（节选）　设置牌匾标识应当遵守以下规定：（一）应当符合牌匾标识设置规范和城市管理行政主管部门的具体要求；（二）不得超出建筑物顶部外轮廓线；
按引导语核对前两项的归属
-/
def check_551502af1f56_18 : Rule :=
  ⟨"设置牌匾标识应当遵守以下规定", .member, "应当符合牌匾标识设置规范和城市管理行政主管部门的具体要求", "不得超出建筑物顶部外轮廓线"⟩
theorem rule_551502af1f56_18 (e : Evidence) (i : Position) :
    review check_551502af1f56_18 e i = .listed ↔
    e.applies check_551502af1f56_18 i (words check_551502af1f56_18 i) = .yes ∧
    e.fact check_551502af1f56_18 i (words check_551502af1f56_18 i) = .yes :=
  positive_iff check_551502af1f56_18 e i
example : tests check_551502af1f56_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第十九条（节选）　除下列情形外，设置人应当按照“一店（单位）一牌”原则设置牌匾标识：（一）有多个出入口的商场、单位可以在不同出入口处设置牌匾标识；（二）同一经营者位于道路转角处且两侧均开设门面的，可以在两侧门面分别设置牌匾标识或设置转角式牌匾标识；
按引导语核对前两项的归属
-/
def check_551502af1f56_19 : Rule :=
  ⟨"除下列情形外，设置人应当按照“一店（单位）一牌”原则设置牌匾标识", .member, "有多个出入口的商场、单位可以在不同出入口处设置牌匾标识", "同一经营者位于道路转角处且两侧均开设门面的，可以在两侧门面分别设置牌匾标识或设置转角式牌匾标识"⟩
theorem rule_551502af1f56_19 (e : Evidence) (i : Position) :
    review check_551502af1f56_19 e i = .listed ↔
    e.applies check_551502af1f56_19 i (words check_551502af1f56_19 i) = .yes ∧
    e.fact check_551502af1f56_19 i (words check_551502af1f56_19 i) = .yes :=
  positive_iff check_551502af1f56_19 e i
example : tests check_551502af1f56_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第九条（节选）　公民应当爱护公共环境，积极参与爱国卫生活动，自觉遵守下列行为规范：（一）维护公共场所干净整洁，爱护和合理使用公共环境卫生设施；（二）不得随地吐痰、便溺，不得乱倒垃圾、污水、粪便，不得随意丢弃瓜果皮、包装物、纸屑、烟头、口香糖等废弃物；
按引导语核对前两项的归属
-/
def check_a08ed858e78d_9 : Rule :=
  ⟨"公民应当爱护公共环境，积极参与爱国卫生活动，自觉遵守下列行为规范", .member, "维护公共场所干净整洁，爱护和合理使用公共环境卫生设施", "不得随地吐痰、便溺，不得乱倒垃圾、污水、粪便，不得随意丢弃瓜果皮、包装物、纸屑、烟头、口香糖等废弃物"⟩
theorem rule_a08ed858e78d_9 (e : Evidence) (i : Position) :
    review check_a08ed858e78d_9 e i = .listed ↔
    e.applies check_a08ed858e78d_9 i (words check_a08ed858e78d_9 i) = .yes ∧
    e.fact check_a08ed858e78d_9 i (words check_a08ed858e78d_9 i) = .yes :=
  positive_iff check_a08ed858e78d_9 e i
example : tests check_a08ed858e78d_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第十条（节选）　公民应当积极参与生态文明建设，自觉遵守下列行为规范：（一）节约水、电、气等资源；（二）低碳出行，优先选择公共交通工具或者非机动车出行；
按引导语核对前两项义务
-/
def check_a08ed858e78d_10 : Rule :=
  ⟨"公民应当积极参与生态文明建设，自觉遵守下列行为规范", .must, "节约水、电、气等资源", "低碳出行，优先选择公共交通工具或者非机动车出行"⟩
theorem rule_a08ed858e78d_10 (e : Evidence) (i : Position) :
    review check_a08ed858e78d_10 e i = .fulfilled ↔
    e.applies check_a08ed858e78d_10 i (words check_a08ed858e78d_10 i) = .yes ∧
    e.fact check_a08ed858e78d_10 i (words check_a08ed858e78d_10 i) = .yes :=
  positive_iff check_a08ed858e78d_10 e i
example : tests check_a08ed858e78d_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当科学规划，合理布局，完善下列公共设施的建设、管理、维护和维修：（一）道路、桥梁、公共交通工具、交通标识标志标线等交通设施；（二）非机动车道、人行横道、过街设施、绿化照明、停车泊位、充电桩等市政设施；
按引导语核对前两项的归属
-/
def check_a08ed858e78d_21 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当科学规划，合理布局，完善下列公共设施的建设、管理、维护和维修", .member, "道路、桥梁、公共交通工具、交通标识标志标线等交通设施", "非机动车道、人行横道、过街设施、绿化照明、停车泊位、充电桩等市政设施"⟩
theorem rule_a08ed858e78d_21 (e : Evidence) (i : Position) :
    review check_a08ed858e78d_21 e i = .listed ↔
    e.applies check_a08ed858e78d_21 i (words check_a08ed858e78d_21 i) = .yes ∧
    e.fact check_a08ed858e78d_21 i (words check_a08ed858e78d_21 i) = .yes :=
  positive_iff check_a08ed858e78d_21 e i
example : tests check_a08ed858e78d_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第十二条（节选）　建设单位在销售房屋时，应当以书面说明和图纸形式在房屋销售现场显著位置向买受人明示下列内容：（一）物业服务区域的范围；（二）属于业主共有的车位数量和位置、建设单位可处分的车位数量和位置；
按引导语核对前两项的归属
-/
def check_653562bb8a03_12 : Rule :=
  ⟨"建设单位在销售房屋时，应当以书面说明和图纸形式在房屋销售现场显著位置向买受人明示下列内容", .member, "物业服务区域的范围", "属于业主共有的车位数量和位置、建设单位可处分的车位数量和位置"⟩
theorem rule_653562bb8a03_12 (e : Evidence) (i : Position) :
    review check_653562bb8a03_12 e i = .listed ↔
    e.applies check_653562bb8a03_12 i (words check_653562bb8a03_12 i) = .yes ∧
    e.fact check_653562bb8a03_12 i (words check_653562bb8a03_12 i) = .yes :=
  positive_iff check_653562bb8a03_12 e i
example : tests check_653562bb8a03_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第六十六条（节选）　物业服务区域内不得有下列行为：（一）损坏或者擅自变动房屋承重结构、主体结构或下挖地下空间，在外墙体开设、扩大门窗；（二）擅自占用、故意毁损或者妨碍使用共有部分、共用设施设备，擅自移动共用设施设备；
按引导语核对前两项禁止事项
-/
def check_653562bb8a03_66 : Rule :=
  ⟨"物业服务区域内不得有下列行为", .ban, "损坏或者擅自变动房屋承重结构、主体结构或下挖地下空间，在外墙体开设、扩大门窗", "擅自占用、故意毁损或者妨碍使用共有部分、共用设施设备，擅自移动共用设施设备"⟩
theorem rule_653562bb8a03_66 (e : Evidence) (i : Position) :
    review check_653562bb8a03_66 e i = .prohibited ↔
    e.applies check_653562bb8a03_66 i (words check_653562bb8a03_66 i) = .yes ∧
    e.fact check_653562bb8a03_66 i (words check_653562bb8a03_66 i) = .yes :=
  positive_iff check_653562bb8a03_66 e i
example : tests check_653562bb8a03_66 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第八十二条（节选）　市人民政府住房和城乡建设主管部门是物业服务与管理的主管部门，负责全市物业服务与管理活动的监督管理，主要履行下列职责：（一）宣传贯彻落实物业服务与管理相关法律、法规和政策,制定物业服务与管理政策措施并监督实施；（二）指导县（市、区）物业服务与管理工作;
按引导语核对前两项义务
-/
def check_653562bb8a03_82 : Rule :=
  ⟨"市人民政府住房和城乡建设主管部门是物业服务与管理的主管部门，负责全市物业服务与管理活动的监督管理，主要履行下列职责", .must, "宣传贯彻落实物业服务与管理相关法律、法规和政策,制定物业服务与管理政策措施并监督实施", "指导县（市、区）物业服务与管理工作"⟩
theorem rule_653562bb8a03_82 (e : Evidence) (i : Position) :
    review check_653562bb8a03_82 e i = .fulfilled ↔
    e.applies check_653562bb8a03_82 i (words check_653562bb8a03_82 i) = .yes ∧
    e.fact check_653562bb8a03_82 i (words check_653562bb8a03_82 i) = .yes :=
  positive_iff check_653562bb8a03_82 e i
example : tests check_653562bb8a03_82 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第八十四条（节选）　市、县(市、区)人民政府有关部门应当按照各自职责，做好物业服务区域内的相关监督管理工作:（一）发展改革部门负责物业价格改革的贯彻落实，按照有关规定会同住房和城乡建设等部门实行政府指导价的物业服务收费政策的制定；（二）民政部门负责指导村（居）民委员会发挥对业主大会、业主委员会或者物业管理委员会和物业服务人的指导和监督作用，协调处理慈善救助、养老服务等相关事务；
按引导语核对前两项的归属
-/
def check_653562bb8a03_84 : Rule :=
  ⟨"市、县(市、区)人民政府有关部门应当按照各自职责，做好物业服务区域内的相关监督管理工作", .member, "发展改革部门负责物业价格改革的贯彻落实，按照有关规定会同住房和城乡建设等部门实行政府指导价的物业服务收费政策的制定", "民政部门负责指导村（居）民委员会发挥对业主大会、业主委员会或者物业管理委员会和物业服务人的指导和监督作用，协调处理慈善救助、养老服务等相关事务"⟩
theorem rule_653562bb8a03_84 (e : Evidence) (i : Position) :
    review check_653562bb8a03_84 e i = .listed ↔
    e.applies check_653562bb8a03_84 i (words check_653562bb8a03_84 i) = .yes ∧
    e.fact check_653562bb8a03_84 i (words check_653562bb8a03_84 i) = .yes :=
  positive_iff check_653562bb8a03_84 e i
example : tests check_653562bb8a03_84 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
