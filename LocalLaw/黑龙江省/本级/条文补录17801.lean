import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第十四条（节选）　职工发现本单位有违反本条例规定的，有权向省、市（地）、县（市、区）公开管理机构举报，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee18577bbcff_14 : Rule :=
  ⟨"职工发现本单位有违反本条例规定的，", "本分句依上下文确定的适用主体", "", "向省、市（地）、县（市、区）公开管理机构举报", .right⟩
theorem rule_ee18577bbcff_14 (e : Evidence) :
    review check_ee18577bbcff_14 e = outcome check_ee18577bbcff_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee18577bbcff_14.context = .yes ∧ e.party check_ee18577bbcff_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee18577bbcff_14.action = .yes ∧ qualification check_ee18577bbcff_14 e = .yes :=
  review_iff check_ee18577bbcff_14 e
example : tests check_ee18577bbcff_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第十条（节选）　自然人、法人和非法人组织行使相关数据权益，应当遵守法律、法规，尊重社会公德和伦理，遵守商业道德，诚实守信，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c60da1b0126d_10 : Rule :=
  ⟨"自然人、法人和非法人组织行使相关数据权益，", "本分句依上下文确定的适用主体", "", "遵守法律、法规，尊重社会公德和伦理，遵守商业道德，诚实守信", .duty⟩
theorem rule_c60da1b0126d_10 (e : Evidence) :
    review check_c60da1b0126d_10 e = outcome check_c60da1b0126d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c60da1b0126d_10.context = .yes ∧ e.party check_c60da1b0126d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c60da1b0126d_10.action = .yes ∧ qualification check_c60da1b0126d_10 e = .yes :=
  review_iff check_c60da1b0126d_10 e
example : tests check_c60da1b0126d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第二十二条（节选）　聚居境内同一少数民族的总人口数不足境内总人口数百分之十五的，每一代表所代表的人口数，可以适当少于当地人民代表大会每一代表所代表的人口数，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_187968d4aeae_22 : Rule :=
  ⟨"聚居境内同一少数民族的总人口数不足境内总人口数百分之十五的，每一代表所代表的人口数，", "本分句依上下文确定的适用主体", "", "适当少于当地人民代表大会每一代表所代表的人口数", .choice⟩
theorem rule_187968d4aeae_22 (e : Evidence) :
    review check_187968d4aeae_22 e = outcome check_187968d4aeae_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_187968d4aeae_22.context = .yes ∧ e.party check_187968d4aeae_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_187968d4aeae_22.action = .yes ∧ qualification check_187968d4aeae_22 e = .yes :=
  review_iff check_187968d4aeae_22 e
example : tests check_187968d4aeae_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第二十九条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_187968d4aeae_29 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_187968d4aeae_29 (e : Evidence) :
    review check_187968d4aeae_29 e = outcome check_187968d4aeae_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_187968d4aeae_29.context = .yes ∧ e.party check_187968d4aeae_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_187968d4aeae_29.action = .yes ∧ qualification check_187968d4aeae_29 e = .yes :=
  review_iff check_187968d4aeae_29 e
example : tests check_187968d4aeae_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第二十二条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_84ad85b43a94_22 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_84ad85b43a94_22 (e : Evidence) :
    review check_84ad85b43a94_22 e = outcome check_84ad85b43a94_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_84ad85b43a94_22.context = .yes ∧ e.party check_84ad85b43a94_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84ad85b43a94_22.action = .yes ∧ qualification check_84ad85b43a94_22 e = .yes :=
  review_iff check_84ad85b43a94_22 e
example : tests check_84ad85b43a94_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第二十九条（节选）　各级人民政府应当采取有效措施，加强散煤管理，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_97badc8bd6e7_29 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "采取有效措施，加强散煤管理", .duty⟩
theorem rule_97badc8bd6e7_29 (e : Evidence) :
    review check_97badc8bd6e7_29 e = outcome check_97badc8bd6e7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_97badc8bd6e7_29.context = .yes ∧ e.party check_97badc8bd6e7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97badc8bd6e7_29.action = .yes ∧ qualification check_97badc8bd6e7_29 e = .yes :=
  review_iff check_97badc8bd6e7_29 e
example : tests check_97badc8bd6e7_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第十二条（节选）　奶户、场应当按照规定使用兽药、饲料和饲料添加剂，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0256bb63654b_12 : Rule :=
  ⟨"奶户、场", "本分句依上下文确定的适用主体", "", "按照规定使用兽药、饲料和饲料添加剂", .duty⟩
theorem rule_0256bb63654b_12 (e : Evidence) :
    review check_0256bb63654b_12 e = outcome check_0256bb63654b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0256bb63654b_12.context = .yes ∧ e.party check_0256bb63654b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0256bb63654b_12.action = .yes ∧ qualification check_0256bb63654b_12 e = .yes :=
  review_iff check_0256bb63654b_12 e
example : tests check_0256bb63654b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第三十条（节选）　种子管理部门及其工作人员有前款规定行为，给生产、销售和使用者造成损失的，应当依法承担赔偿责任。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9c206fe880b5_30 : Rule :=
  ⟨"种子管理部门及其工作人员有前款规定行为，给生产、销售和使用者造成损失的，", "本分句依上下文确定的适用主体", "依法", "承担赔偿责任", .duty⟩
theorem rule_9c206fe880b5_30 (e : Evidence) :
    review check_9c206fe880b5_30 e = outcome check_9c206fe880b5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c206fe880b5_30.context = .yes ∧ e.party check_9c206fe880b5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c206fe880b5_30.action = .yes ∧ qualification check_9c206fe880b5_30 e = .yes :=
  review_iff check_9c206fe880b5_30 e
example : tests check_9c206fe880b5_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第十九条（节选）　民用住宅建设项目中的水、电、燃气、消防、抗震设防、供热、电视、通讯等专业设计，不得分别发包，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c2c080fa5a85_19 : Rule :=
  ⟨"民用住宅建设项目中的水、电、燃气、消防、抗震设防、供热、电视、通讯等专业设计，", "本分句依上下文确定的适用主体", "", "分别发包", .ban⟩
theorem rule_c2c080fa5a85_19 (e : Evidence) :
    review check_c2c080fa5a85_19 e = outcome check_c2c080fa5a85_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2c080fa5a85_19.context = .yes ∧ e.party check_c2c080fa5a85_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2c080fa5a85_19.action = .yes ∧ qualification check_c2c080fa5a85_19 e = .yes :=
  review_iff check_c2c080fa5a85_19 e
example : tests check_c2c080fa5a85_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第十二条（节选）　各市、县、系统可以从本地区、本系统实际出发，依据上述条件，制定本级、本系统文明单位的具体条件和测评体系。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_199f3cada03f_12 : Rule :=
  ⟨"各市、县、系统", "本分句依上下文确定的适用主体", "", "从本地区、本系统实际出发，依据上述条件，制定本级、本系统文明单位的具体条件和测评体系", .choice⟩
theorem rule_199f3cada03f_12 (e : Evidence) :
    review check_199f3cada03f_12 e = outcome check_199f3cada03f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_199f3cada03f_12.context = .yes ∧ e.party check_199f3cada03f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_199f3cada03f_12.action = .yes ∧ qualification check_199f3cada03f_12 e = .yes :=
  review_iff check_199f3cada03f_12 e
example : tests check_199f3cada03f_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第三条（节选）　一切机关、企事业单位、部队、社会团体和公民都有保护文物的义务，对违反《中华人民共和国文物保护法》和本条例的行为，有权制止、检举或控告。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_68dcd8146f67_3 : Rule :=
  ⟨"一切机关、企事业单位、部队、社会团体和公民都有保护文物的义务，对违反《中华人民共和国文物保护法》和本条例的行为，", "本分句依上下文确定的适用主体", "", "制止、检举或控告", .right⟩
theorem rule_68dcd8146f67_3 (e : Evidence) :
    review check_68dcd8146f67_3 e = outcome check_68dcd8146f67_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_68dcd8146f67_3.context = .yes ∧ e.party check_68dcd8146f67_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68dcd8146f67_3.action = .yes ∧ qualification check_68dcd8146f67_3 e = .yes :=
  review_iff check_68dcd8146f67_3 e
example : tests check_68dcd8146f67_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第四十九条（节选）　县级以上公安机关、人民检察院、人民法院办理未成年人犯罪案件和涉及未成年人权益保护案件，应当根据需要依法设立专门机构或者指定专人办理，采取适合未成年人身心特点的方式进行，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8e306630cda0_49 : Rule :=
  ⟨"县级以上公安机关、人民检察院、人民法院办理未成年人犯罪案件和涉及未成年人权益保护案件，", "本分句依上下文确定的适用主体", "", "根据需要依法设立专门机构或者指定专人办理，采取适合未成年人身心特点的方式进行", .duty⟩
theorem rule_8e306630cda0_49 (e : Evidence) :
    review check_8e306630cda0_49 e = outcome check_8e306630cda0_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e306630cda0_49.context = .yes ∧ e.party check_8e306630cda0_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e306630cda0_49.action = .yes ∧ qualification check_8e306630cda0_49 e = .yes :=
  review_iff check_8e306630cda0_49 e
example : tests check_8e306630cda0_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第三十五条（节选）　残疾人参加县级以上人民政府有关部门举办的非商业性文化体育活动的，在集训、演出和比赛期间，所在学校应当保留其学籍，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c10d98d54c1_35 : Rule :=
  ⟨"残疾人参加县级以上人民政府有关部门举办的非商业性文化体育活动的，在集训、演出和比赛期间", "所在学校", "", "保留其学籍", .duty⟩
theorem rule_0c10d98d54c1_35 (e : Evidence) :
    review check_0c10d98d54c1_35 e = outcome check_0c10d98d54c1_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c10d98d54c1_35.context = .yes ∧ e.party check_0c10d98d54c1_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c10d98d54c1_35.action = .yes ∧ qualification check_0c10d98d54c1_35 e = .yes :=
  review_iff check_0c10d98d54c1_35 e
example : tests check_0c10d98d54c1_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第八条（节选）　少数民族人口低于百分之三十的，其代表名额，可略高于少数民族占全乡总人口的比例，但不得超过代表总名额的百分之三十。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8d80eb2d91e9_8 : Rule :=
  ⟨"少数民族人口低于百分之三十的，其代表名额，可略高于少数民族占全乡总人口的比例，但", "本分句依上下文确定的适用主体", "", "超过代表总名额的百分之三十", .ban⟩
theorem rule_8d80eb2d91e9_8 (e : Evidence) :
    review check_8d80eb2d91e9_8 e = outcome check_8d80eb2d91e9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d80eb2d91e9_8.context = .yes ∧ e.party check_8d80eb2d91e9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d80eb2d91e9_8.action = .yes ∧ qualification check_8d80eb2d91e9_8 e = .yes :=
  review_iff check_8d80eb2d91e9_8 e
example : tests check_8d80eb2d91e9_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第十条（节选）　科研教学单位、学术团体和个人研究形成的气象预报意见和结论，可供气象主管机构所属的气象台站制作气象预报时参考，但不得以任何形式向社会公开发布。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c50aadf5543a_10 : Rule :=
  ⟨"科研教学单位、学术团体和个人研究形成的气象预报意见和结论，可供气象主管机构所属的气象台站制作气象预报时参考，但", "本分句依上下文确定的适用主体", "", "以任何形式向社会公开发布", .ban⟩
theorem rule_c50aadf5543a_10 (e : Evidence) :
    review check_c50aadf5543a_10 e = outcome check_c50aadf5543a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c50aadf5543a_10.context = .yes ∧ e.party check_c50aadf5543a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c50aadf5543a_10.action = .yes ∧ qualification check_c50aadf5543a_10 e = .yes :=
  review_iff check_c50aadf5543a_10 e
example : tests check_c50aadf5543a_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第二十六条（节选）　互联网信息服务提供者发现违反本条例第十一条第三款规定的内容，应当立即删除，并保存有关记录。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c50aadf5543a_26 : Rule :=
  ⟨"互联网信息服务提供者发现违反本条例第十一条第三款规定的内容，", "本分句依上下文确定的适用主体", "立即", "删除，并保存有关记录", .duty⟩
theorem rule_c50aadf5543a_26 (e : Evidence) :
    review check_c50aadf5543a_26 e = outcome check_c50aadf5543a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c50aadf5543a_26.context = .yes ∧ e.party check_c50aadf5543a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c50aadf5543a_26.action = .yes ∧ qualification check_c50aadf5543a_26 e = .yes :=
  review_iff check_c50aadf5543a_26 e
example : tests check_c50aadf5543a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第六条（节选）　任何单位和个人发现消防安全违法行为或者火灾隐患，有权举报、投诉。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b3b514684164_6 : Rule :=
  ⟨"任何单位和个人发现消防安全违法行为或者火灾隐患，", "本分句依上下文确定的适用主体", "", "举报、投诉", .right⟩
theorem rule_b3b514684164_6 (e : Evidence) :
    review check_b3b514684164_6 e = outcome check_b3b514684164_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3b514684164_6.context = .yes ∧ e.party check_b3b514684164_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3b514684164_6.action = .yes ∧ qualification check_b3b514684164_6 e = .yes :=
  review_iff check_b3b514684164_6 e
example : tests check_b3b514684164_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第十六条（节选）　公民可以参加单位组织的献血，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0bad8bc0616e_16 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "参加单位组织的献血", .choice⟩
theorem rule_0bad8bc0616e_16 (e : Evidence) :
    review check_0bad8bc0616e_16 e = outcome check_0bad8bc0616e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bad8bc0616e_16.context = .yes ∧ e.party check_0bad8bc0616e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bad8bc0616e_16.action = .yes ∧ qualification check_0bad8bc0616e_16 e = .yes :=
  review_iff check_0bad8bc0616e_16 e
example : tests check_0bad8bc0616e_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第四条（节选）　未经定点，任何单位和个人不得从事畜禽屠宰活动。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3ad135230c5a_4 : Rule :=
  ⟨"未经定点", "任何单位和个人", "", "从事畜禽屠宰活动", .ban⟩
theorem rule_3ad135230c5a_4 (e : Evidence) :
    review check_3ad135230c5a_4 e = outcome check_3ad135230c5a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ad135230c5a_4.context = .yes ∧ e.party check_3ad135230c5a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ad135230c5a_4.action = .yes ∧ qualification check_3ad135230c5a_4 e = .yes :=
  review_iff check_3ad135230c5a_4 e
example : tests check_3ad135230c5a_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第十条（节选）　公安机关在办理治安、交通事故、轻微刑事等案件中，对符合和解、调解条件的，可以协调当事人和解、调解，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_982cf178c284_10 : Rule :=
  ⟨"公安机关在办理治安、交通事故、轻微刑事等案件中，对符合和解、调解条件的，", "本分句依上下文确定的适用主体", "", "协调当事人和解、调解", .choice⟩
theorem rule_982cf178c284_10 (e : Evidence) :
    review check_982cf178c284_10 e = outcome check_982cf178c284_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_982cf178c284_10.context = .yes ∧ e.party check_982cf178c284_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_982cf178c284_10.action = .yes ∧ qualification check_982cf178c284_10 e = .yes :=
  review_iff check_982cf178c284_10 e
example : tests check_982cf178c284_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第二十条（节选）　互联网信息服务提供者应当建立信息巡查制度，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f2c9fc2b78f2_20 : Rule :=
  ⟨"互联网信息服务提供者", "本分句依上下文确定的适用主体", "", "建立信息巡查制度", .duty⟩
theorem rule_f2c9fc2b78f2_20 (e : Evidence) :
    review check_f2c9fc2b78f2_20 e = outcome check_f2c9fc2b78f2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2c9fc2b78f2_20.context = .yes ∧ e.party check_f2c9fc2b78f2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2c9fc2b78f2_20.action = .yes ∧ qualification check_f2c9fc2b78f2_20 e = .yes :=
  review_iff check_f2c9fc2b78f2_20 e
example : tests check_f2c9fc2b78f2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第三十二条（节选）　任何组织和个人，对违反本条例的行为，有权向县级以上人民政府农业农村行政主管或市场监督管理、生态环境和卫生健康等部门举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b37d833d52df_32 : Rule :=
  ⟨"任何组织和个人，对违反本条例的行为，", "本分句依上下文确定的适用主体", "", "向县级以上人民政府农业农村行政主管或市场监督管理、生态环境和卫生健康等部门举报", .right⟩
theorem rule_b37d833d52df_32 (e : Evidence) :
    review check_b37d833d52df_32 e = outcome check_b37d833d52df_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b37d833d52df_32.context = .yes ∧ e.party check_b37d833d52df_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b37d833d52df_32.action = .yes ∧ qualification check_b37d833d52df_32 e = .yes :=
  review_iff check_b37d833d52df_32 e
example : tests check_b37d833d52df_32 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百零八条（节选）　公安机关交通管理部门因调查交通事故的需要，可以查阅、调取收费站、渡口和其他有关单位记载的车辆信息等资料，以及车辆维修单位维修记录和交通事故当事人的通讯记录，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d3f68cd1e21b_108 : Rule :=
  ⟨"公安机关交通管理部门因调查交通事故的需要，", "本分句依上下文确定的适用主体", "", "查阅、调取收费站、渡口和其他有关单位记载的车辆信息等资料，以及车辆维修单位维修记录和交通事故当事人的通讯记录", .choice⟩
theorem rule_d3f68cd1e21b_108 (e : Evidence) :
    review check_d3f68cd1e21b_108 e = outcome check_d3f68cd1e21b_108.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_108.context = .yes ∧ e.party check_d3f68cd1e21b_108.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_108.action = .yes ∧ qualification check_d3f68cd1e21b_108 e = .yes :=
  review_iff check_d3f68cd1e21b_108 e
example : tests check_d3f68cd1e21b_108 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第二十三条（节选）　前款规定的有关许可证书、专用标识、批准文件的发放情况，应当依法公开。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1ee7c0d77968_23 : Rule :=
  ⟨"前款规定的有关许可证书、专用标识、批准文件的发放情况，", "本分句依上下文确定的适用主体", "", "依法公开", .duty⟩
theorem rule_1ee7c0d77968_23 (e : Evidence) :
    review check_1ee7c0d77968_23 e = outcome check_1ee7c0d77968_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee7c0d77968_23.context = .yes ∧ e.party check_1ee7c0d77968_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee7c0d77968_23.action = .yes ∧ qualification check_1ee7c0d77968_23 e = .yes :=
  review_iff check_1ee7c0d77968_23 e
example : tests check_1ee7c0d77968_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
