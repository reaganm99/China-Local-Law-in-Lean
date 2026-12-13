import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第二十一条（节选）　禁止在传统村落保护范围内进行违反传统村落保护与利用规划的下列活动：（一）危害传统村落安全、破坏传统格局和历史风貌的开山、采石、取土、开矿、填湖造地等活动；（二）占用或者破坏规划确定保留的森林、耕地、湿地、林地绿地、河湖水系、路桥涵垣等自然景观、历史环境要素；
按引导语核对前两项的归属
-/
def check_1a9fd1a0ccfc_21 : Rule :=
  ⟨"禁止在传统村落保护范围内进行违反传统村落保护与利用规划的下列活动", .member, "危害传统村落安全、破坏传统格局和历史风貌的开山、采石、取土、开矿、填湖造地等活动", "占用或者破坏规划确定保留的森林、耕地、湿地、林地绿地、河湖水系、路桥涵垣等自然景观、历史环境要素"⟩
theorem rule_1a9fd1a0ccfc_21 (e : Evidence) (i : Position) :
    review check_1a9fd1a0ccfc_21 e i = .listed ↔
    e.applies check_1a9fd1a0ccfc_21 i (words check_1a9fd1a0ccfc_21 i) = .yes ∧
    e.fact check_1a9fd1a0ccfc_21 i (words check_1a9fd1a0ccfc_21 i) = .yes :=
  positive_iff check_1a9fd1a0ccfc_21 e i
example : tests check_1a9fd1a0ccfc_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第二十二条（节选）　禁止在传统村落保护范围内进行下列损坏传统建筑的行为：（一）擅自拆除、迁建传统建筑；（二）拆卸传统建筑的构件；
按引导语核对前两项的归属
-/
def check_1a9fd1a0ccfc_22 : Rule :=
  ⟨"禁止在传统村落保护范围内进行下列损坏传统建筑的行为", .member, "擅自拆除、迁建传统建筑", "拆卸传统建筑的构件"⟩
theorem rule_1a9fd1a0ccfc_22 (e : Evidence) (i : Position) :
    review check_1a9fd1a0ccfc_22 e i = .listed ↔
    e.applies check_1a9fd1a0ccfc_22 i (words check_1a9fd1a0ccfc_22 i) = .yes ∧
    e.fact check_1a9fd1a0ccfc_22 i (words check_1a9fd1a0ccfc_22 i) = .yes :=
  positive_iff check_1a9fd1a0ccfc_22 e i
example : tests check_1a9fd1a0ccfc_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第八条（节选）　倡导和鼓励下列文明行为：（一）讲好红军长征在甘孜、十八军进藏等红色故事，积极参加红色教育和主题实践等活动；（二）关爱老年人、未成年人和残疾人等，积极参加扶老救孤、扶弱济困等公益慈善活动；
按引导语核对前两项的归属
-/
def check_dbdef0fec394_8 : Rule :=
  ⟨"倡导和鼓励下列文明行为", .member, "讲好红军长征在甘孜、十八军进藏等红色故事，积极参加红色教育和主题实践等活动", "关爱老年人、未成年人和残疾人等，积极参加扶老救孤、扶弱济困等公益慈善活动"⟩
theorem rule_dbdef0fec394_8 (e : Evidence) (i : Position) :
    review check_dbdef0fec394_8 e i = .listed ↔
    e.applies check_dbdef0fec394_8 i (words check_dbdef0fec394_8 i) = .yes ∧
    e.fact check_dbdef0fec394_8 i (words check_dbdef0fec394_8 i) = .yes :=
  positive_iff check_dbdef0fec394_8 e i
example : tests check_dbdef0fec394_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第十三条（节选）　遵守下列公共环境文明行为规范：（一）不随地吐痰，不乱吐乱扔口香糖、瓜皮果壳；（二）将垃圾等废弃物规范投放在垃圾集中收集点；
按引导语核对前两项的归属
-/
def check_dbdef0fec394_13 : Rule :=
  ⟨"遵守下列公共环境文明行为规范", .member, "不随地吐痰，不乱吐乱扔口香糖、瓜皮果壳", "将垃圾等废弃物规范投放在垃圾集中收集点"⟩
theorem rule_dbdef0fec394_13 (e : Evidence) (i : Position) :
    review check_dbdef0fec394_13 e i = .listed ↔
    e.applies check_dbdef0fec394_13 i (words check_dbdef0fec394_13 i) = .yes ∧
    e.fact check_dbdef0fec394_13 i (words check_dbdef0fec394_13 i) = .yes :=
  positive_iff check_dbdef0fec394_13 e i
example : tests check_dbdef0fec394_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第十七条（节选）　遵守下列交通文明行为规范：（一）驾驶机动车规范使用灯光、喇叭，主动礼让行人，主动避让执行紧急任务的消防车、救护车等特种车辆，有序通行，不占道超车、恶意别车，通过泥泞、积水路段低速行驶；（二）车辆停放规范有序，不占用应急通道、人行道等禁止停车区域和残障车位；
按引导语核对前两项的归属
-/
def check_dbdef0fec394_17 : Rule :=
  ⟨"遵守下列交通文明行为规范", .member, "驾驶机动车规范使用灯光、喇叭，主动礼让行人，主动避让执行紧急任务的消防车、救护车等特种车辆，有序通行，不占道超车、恶意别车，通过泥泞、积水路段低速行驶", "车辆停放规范有序，不占用应急通道、人行道等禁止停车区域和残障车位"⟩
theorem rule_dbdef0fec394_17 (e : Evidence) (i : Position) :
    review check_dbdef0fec394_17 e i = .listed ↔
    e.applies check_dbdef0fec394_17 i (words check_dbdef0fec394_17 i) = .yes ∧
    e.fact check_dbdef0fec394_17 i (words check_dbdef0fec394_17 i) = .yes :=
  positive_iff check_dbdef0fec394_17 e i
example : tests check_dbdef0fec394_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第三十六条（节选）　发生下列森林草原火灾，县（市）人民政府森林草原防灭火指挥机构应当立即报告自治州人民政府森林草原防灭火指挥机构：（一）发生在省（自治区）、州（市）、县（市）交界地区的；（二）发生在自然保护地、风景名胜区、城镇面山等特殊保护区域的；
按引导语核对前两项的归属
-/
def check_e735523eaed2_36 : Rule :=
  ⟨"发生下列森林草原火灾，县（市）人民政府森林草原防灭火指挥机构应当立即报告自治州人民政府森林草原防灭火指挥机构", .member, "发生在省（自治区）、州（市）、县（市）交界地区的", "发生在自然保护地、风景名胜区、城镇面山等特殊保护区域的"⟩
theorem rule_e735523eaed2_36 (e : Evidence) (i : Position) :
    review check_e735523eaed2_36 e i = .listed ↔
    e.applies check_e735523eaed2_36 i (words check_e735523eaed2_36 i) = .yes ∧
    e.fact check_e735523eaed2_36 i (words check_e735523eaed2_36 i) = .yes :=
  positive_iff check_e735523eaed2_36 e i
example : tests check_e735523eaed2_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第八条（节选）　自治州、县（市）人民政府其他有关部门应当履行下列职责：（一）住房和城乡建设主管部门负责监督指导城镇饮用水供水单位按规定开展水质检测，确保供水水质符合国家生活饮用水卫生标准；（二）自然资源主管部门负责将饮用水水源保护和相关建设项目纳入国土空间规划及矿产资源总体规划等相关规划，依法查处饮用水水源保护区内违法用地和矿产勘查、开采行为；
按引导语核对前两项义务
-/
def check_723ccc214c44_8 : Rule :=
  ⟨"自治州、县（市）人民政府其他有关部门应当履行下列职责", .must, "住房和城乡建设主管部门负责监督指导城镇饮用水供水单位按规定开展水质检测，确保供水水质符合国家生活饮用水卫生标准", "自然资源主管部门负责将饮用水水源保护和相关建设项目纳入国土空间规划及矿产资源总体规划等相关规划，依法查处饮用水水源保护区内违法用地和矿产勘查、开采行为"⟩
theorem rule_723ccc214c44_8 (e : Evidence) (i : Position) :
    review check_723ccc214c44_8 e i = .fulfilled ↔
    e.applies check_723ccc214c44_8 i (words check_723ccc214c44_8 i) = .yes ∧
    e.fact check_723ccc214c44_8 i (words check_723ccc214c44_8 i) = .yes :=
  positive_iff check_723ccc214c44_8 e i
example : tests check_723ccc214c44_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第二十五条（节选）　分散式饮用水水源保护区域内，禁止下列行为：（一）修建渗水的厕所、化粪池和渗水坑；（二）设立粪污、生活垃圾的收集、转运站；
按引导语核对前两项禁止事项
-/
def check_723ccc214c44_25 : Rule :=
  ⟨"分散式饮用水水源保护区域内，禁止下列行为", .ban, "修建渗水的厕所、化粪池和渗水坑", "设立粪污、生活垃圾的收集、转运站"⟩
theorem rule_723ccc214c44_25 (e : Evidence) (i : Position) :
    review check_723ccc214c44_25 e i = .prohibited ↔
    e.applies check_723ccc214c44_25 i (words check_723ccc214c44_25 i) = .yes ∧
    e.fact check_723ccc214c44_25 i (words check_723ccc214c44_25 i) = .yes :=
  positive_iff check_723ccc214c44_25 e i
example : tests check_723ccc214c44_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
