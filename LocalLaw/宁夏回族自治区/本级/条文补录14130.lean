import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第三十条（节选）　重点督办建议、批评和意见由两个以上承办单位共同办理的，牵头单位应当主动加强与参加办理单位的沟通协商；参加办理单位应当积极配合，提出具体办理意见。
义务和义务分句分别核对
-/
def check_8ced354526ef_30 : Rule :=
  ⟨⟨"重点督办建议、批评和意见由两个以上承办单位共同办理的，牵头单位", .duty, "主动加强与参加办理单位的沟通协商"⟩, ⟨"参加办理单位", .duty, "积极配合，提出具体办理意见"⟩⟩
theorem rule_8ced354526ef_30 (a b : Evidence) :
    verified check_8ced354526ef_30.first a (review check_8ced354526ef_30 a b).1 ∧
    verified check_8ced354526ef_30.second b (review check_8ced354526ef_30 a b).2 :=
  verified_pair check_8ced354526ef_30 a b
example : tests check_8ced354526ef_30 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第三十六条（节选）　自治区人大常委会主任会议可以根据代表建议、批评和意见办理工作情况，提请自治区人大常委会进行专题询问或者特定问题调查；可以研究确定若干件尚未落实的代表建议、批评和意见进行跨年度跟踪督办。
选项和选项分句分别核对
-/
def check_8ced354526ef_36 : Rule :=
  ⟨⟨"自治区人大常委会主任会议", .option, "根据代表建议、批评和意见办理工作情况，提请自治区人大常委会进行专题询问或者特定问题调查"⟩, ⟨"", .option, "研究确定若干件尚未落实的代表建议、批评和意见进行跨年度跟踪督办"⟩⟩
theorem rule_8ced354526ef_36 (a b : Evidence) :
    verified check_8ced354526ef_36.first a (review check_8ced354526ef_36 a b).1 ∧
    verified check_8ced354526ef_36.second b (review check_8ced354526ef_36 a b).2 :=
  verified_pair check_8ced354526ef_36 a b
example : tests check_8ced354526ef_36 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第二十七条（节选）　公路养护人员进行养护作业时，应当穿着统一的安全标志服；利用车辆进行养护作业时，应当在公路作业车辆上设置明显的作业标志。
义务和义务分句分别核对
-/
def check_1db3dfbe6d54_27 : Rule :=
  ⟨⟨"公路养护人员进行养护作业时，", .duty, "穿着统一的安全标志服"⟩, ⟨"利用车辆进行养护作业时，", .duty, "在公路作业车辆上设置明显的作业标志"⟩⟩
theorem rule_1db3dfbe6d54_27 (a b : Evidence) :
    verified check_1db3dfbe6d54_27.first a (review check_1db3dfbe6d54_27 a b).1 ∧
    verified check_1db3dfbe6d54_27.second b (review check_1db3dfbe6d54_27 a b).2 :=
  verified_pair check_1db3dfbe6d54_27 a b
example : tests check_1db3dfbe6d54_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第十七条（节选）　按照国家有关规定将耕地转为其他农用地的，应当通过统筹林地、草地、园地等其他农用地整治为耕地等方式，补足同等数量、质量，并可以长期稳定利用的耕地。
义务和选项分句分别核对
-/
def check_ff1f1d0a0ad6_17 : Rule :=
  ⟨⟨"按照国家有关规定将耕地转为其他农用地的，", .duty, "通过统筹林地、草地、园地等其他农用地整治为耕地等方式，补足同等数量、质量"⟩, ⟨"并", .option, "长期稳定利用的耕地"⟩⟩
theorem rule_ff1f1d0a0ad6_17 (a b : Evidence) :
    verified check_ff1f1d0a0ad6_17.first a (review check_ff1f1d0a0ad6_17 a b).1 ∧
    verified check_ff1f1d0a0ad6_17.second b (review check_ff1f1d0a0ad6_17 a b).2 :=
  verified_pair check_ff1f1d0a0ad6_17 a b
example : tests check_ff1f1d0a0ad6_17 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第二十一条（节选）　禁止毁坏森林、草原开垦耕地，禁止围湖（河）造田和侵占河流滩地。
禁令和禁令分句分别核对
-/
def check_ff1f1d0a0ad6_21 : Rule :=
  ⟨⟨"", .ban, "毁坏森林、草原开垦耕地"⟩, ⟨"", .ban, "围湖（河）造田和侵占河流滩地"⟩⟩
theorem rule_ff1f1d0a0ad6_21 (a b : Evidence) :
    verified check_ff1f1d0a0ad6_21.first a (review check_ff1f1d0a0ad6_21 a b).1 ∧
    verified check_ff1f1d0a0ad6_21.second b (review check_ff1f1d0a0ad6_21 a b).2 :=
  verified_pair check_ff1f1d0a0ad6_21 a b
example : tests check_ff1f1d0a0ad6_21 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第五十七条（节选）　农村村民应当按照批准面积建造住宅，禁止未批先建、超面积占用宅基地。
义务和禁令分句分别核对
-/
def check_ff1f1d0a0ad6_57 : Rule :=
  ⟨⟨"农村村民", .duty, "按照批准面积建造住宅"⟩, ⟨"", .ban, "未批先建、超面积占用宅基地"⟩⟩
theorem rule_ff1f1d0a0ad6_57 (a b : Evidence) :
    verified check_ff1f1d0a0ad6_57.first a (review check_ff1f1d0a0ad6_57 a b).1 ∧
    verified check_ff1f1d0a0ad6_57.second b (review check_ff1f1d0a0ad6_57 a b).2 :=
  verified_pair check_ff1f1d0a0ad6_57 a b
example : tests check_ff1f1d0a0ad6_57 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第二十七条（节选）　储备粮原粮承储主体在原粮轮换中，应当执行国家和自治区的粮食政策，原则上通过规范的粮食交易中心公开进行，也可以通过直接收购、邀标竞价销售等国家规定的其他方式进行。
义务和选项分句分别核对
-/
def check_1fdda9137c3d_27 : Rule :=
  ⟨⟨"储备粮原粮承储主体在原粮轮换中，", .duty, "执行国家和自治区的粮食政策，原则上通过规范的粮食交易中心公开进行"⟩, ⟨"也", .option, "通过直接收购、邀标竞价销售等国家规定的其他方式进行"⟩⟩
theorem rule_1fdda9137c3d_27 (a b : Evidence) :
    verified check_1fdda9137c3d_27.first a (review check_1fdda9137c3d_27 a b).1 ∧
    verified check_1fdda9137c3d_27.second b (review check_1fdda9137c3d_27 a b).2 :=
  verified_pair check_1fdda9137c3d_27 a b
example : tests check_1fdda9137c3d_27 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第七条（节选）　企业事业单位和其他生产经营者应当采取有效措施，控制和减少大气污染物排放；排放污染物的，应当承担污染物治理的主体责任。
义务和义务分句分别核对
-/
def check_693667c12bda_7 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .duty, "采取有效措施，控制和减少大气污染物排放"⟩, ⟨"排放污染物的，", .duty, "承担污染物治理的主体责任"⟩⟩
theorem rule_693667c12bda_7 (a b : Evidence) :
    verified check_693667c12bda_7.first a (review check_693667c12bda_7 a b).1 ∧
    verified check_693667c12bda_7.second b (review check_693667c12bda_7 a b).2 :=
  verified_pair check_693667c12bda_7 a b
example : tests check_693667c12bda_7 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第二十三条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采用密闭、遮盖等方式，按照规定的路线、时间段行驶，不得遗撒、泄漏物料。
义务和禁令分句分别核对
-/
def check_693667c12bda_23 : Rule :=
  ⟨⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，", .duty, "采用密闭、遮盖等方式，按照规定的路线、时间段行驶"⟩, ⟨"", .ban, "遗撒、泄漏物料"⟩⟩
theorem rule_693667c12bda_23 (a b : Evidence) :
    verified check_693667c12bda_23.first a (review check_693667c12bda_23 a b).1 ∧
    verified check_693667c12bda_23.second b (review check_693667c12bda_23 a b).2 :=
  verified_pair check_693667c12bda_23 a b
example : tests check_693667c12bda_23 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第三十三条（节选）　在当地人民政府划定禁止露天烧烤的区域内，不得露天烧烤食品或者为露天烧烤食品提供场地。
禁令和禁令分句分别核对
-/
def check_693667c12bda_33 : Rule :=
  ⟨⟨"在当地人民政府划定", .ban, "露天烧烤的区域内"⟩, ⟨"", .ban, "露天烧烤食品或者为露天烧烤食品提供场地"⟩⟩
theorem rule_693667c12bda_33 (a b : Evidence) :
    verified check_693667c12bda_33.first a (review check_693667c12bda_33 a b).1 ∧
    verified check_693667c12bda_33.second b (review check_693667c12bda_33 a b).2 :=
  verified_pair check_693667c12bda_33 a b
example : tests check_693667c12bda_33 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第四十二条（节选）　禁止猥亵妇女；禁止组织、强迫、引诱、容留、介绍妇女卖淫，以及利用互联网进行淫秽表演或者从事其他色情活动。
禁令和禁令分句分别核对
-/
def check_16696bd43dac_42 : Rule :=
  ⟨⟨"", .ban, "猥亵妇女"⟩, ⟨"", .ban, "组织、强迫、引诱、容留、介绍妇女卖淫，以及利用互联网进行淫秽表演或者从事其他色情活动"⟩⟩
theorem rule_16696bd43dac_42 (a b : Evidence) :
    verified check_16696bd43dac_42.first a (review check_16696bd43dac_42 a b).1 ∧
    verified check_16696bd43dac_42.second b (review check_16696bd43dac_42 a b).2 :=
  verified_pair check_16696bd43dac_42 a b
example : tests check_16696bd43dac_42 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第四十五条（节选）　禁止通过大众传播媒介或者其他方式贬低损害妇女人格；禁止在广告宣传、商业经营活动中贬低损害妇女人格。
禁令和禁令分句分别核对
-/
def check_16696bd43dac_45 : Rule :=
  ⟨⟨"", .ban, "通过大众传播媒介或者其他方式贬低损害妇女人格"⟩, ⟨"", .ban, "在广告宣传、商业经营活动中贬低损害妇女人格"⟩⟩
theorem rule_16696bd43dac_45 (a b : Evidence) :
    verified check_16696bd43dac_45.first a (review check_16696bd43dac_45 a b).1 ∧
    verified check_16696bd43dac_45.second b (review check_16696bd43dac_45 a b).2 :=
  verified_pair check_16696bd43dac_45 a b
example : tests check_16696bd43dac_45 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第五十七条（节选）　宗教活动场所可以按照国家有关规定，以自养为目的开展与其宗教宗旨、习俗相符的经营活动，可以将非用于宗教活动的房屋出租。
选项和选项分句分别核对
-/
def check_cb084507879e_57 : Rule :=
  ⟨⟨"宗教活动场所", .option, "按照国家有关规定，以自养为目的开展与其宗教宗旨、习俗相符的经营活动"⟩, ⟨"", .option, "将非用于宗教活动的房屋出租"⟩⟩
theorem rule_cb084507879e_57 (a b : Evidence) :
    verified check_cb084507879e_57.first a (review check_cb084507879e_57 a b).1 ∧
    verified check_cb084507879e_57.second b (review check_cb084507879e_57 a b).2 :=
  verified_pair check_cb084507879e_57 a b
example : tests check_cb084507879e_57 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第六十条（节选）　禁止投资、承包经营宗教活动场所或者大型露天宗教造像，禁止以宗教名义进行商业宣传，防止宗教商业化倾向。
禁令和禁令分句分别核对
-/
def check_cb084507879e_60 : Rule :=
  ⟨⟨"", .ban, "投资、承包经营宗教活动场所或者大型露天宗教造像"⟩, ⟨"", .ban, "以宗教名义进行商业宣传，防止宗教商业化倾向"⟩⟩
theorem rule_cb084507879e_60 (a b : Evidence) :
    verified check_cb084507879e_60.first a (review check_cb084507879e_60 a b).1 ∧
    verified check_cb084507879e_60.second b (review check_cb084507879e_60 a b).2 :=
  verified_pair check_cb084507879e_60 a b
example : tests check_cb084507879e_60 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第六条（节选）　发现未成年人可能存在严重心理问题或者精神障碍，未成年人的父母或者其他监护人应当帮助未成年人及时接受心理咨询或者诊疗，做好看护照料，不得阻止未成年人接受心理咨询或者诊疗。
义务和禁令分句分别核对
-/
def check_8c3e7e9b926d_6 : Rule :=
  ⟨⟨"发现未成年人可能存在严重心理问题或者精神障碍，未成年人的父母或者其他监护人", .duty, "帮助未成年人及时接受心理咨询或者诊疗，做好看护照料"⟩, ⟨"", .ban, "阻止未成年人接受心理咨询或者诊疗"⟩⟩
theorem rule_8c3e7e9b926d_6 (a b : Evidence) :
    verified check_8c3e7e9b926d_6.first a (review check_8c3e7e9b926d_6 a b).1 ∧
    verified check_8c3e7e9b926d_6.second b (review check_8c3e7e9b926d_6 a b).2 :=
  verified_pair check_8c3e7e9b926d_6 a b
example : tests check_8c3e7e9b926d_6 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第四条（节选）　各级人民政府及其各部门的财政收支，国有的金融机构和企业事业组织的财务收支，以及其他依法应当接受审计的财政收支、财务收支，应当接受审计监督。
义务和义务分句分别核对
-/
def check_4fb2fbdb2a09_4 : Rule :=
  ⟨⟨"各级人民政府及其各部门的财政收支，国有的金融机构和企业事业组织的财务收支，以及其他依法", .duty, "接受审计的财政收支、财务收支"⟩, ⟨"", .duty, "接受审计监督"⟩⟩
theorem rule_4fb2fbdb2a09_4 (a b : Evidence) :
    verified check_4fb2fbdb2a09_4.first a (review check_4fb2fbdb2a09_4 a b).1 ∧
    verified check_4fb2fbdb2a09_4.second b (review check_4fb2fbdb2a09_4 a b).2 :=
  verified_pair check_4fb2fbdb2a09_4 a b
example : tests check_4fb2fbdb2a09_4 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第三十四条（节选）　因勘察地下水资源情况确需凿井的，应当在勘察工作完成后实施封井或者回填，恢复原状，不得作为取水井使用。
义务和禁令分句分别核对
-/
def check_6c459d7cdb52_34 : Rule :=
  ⟨⟨"因勘察地下水资源情况确需凿井的，", .duty, "在勘察工作完成后实施封井或者回填，恢复原状"⟩, ⟨"", .ban, "作为取水井使用"⟩⟩
theorem rule_6c459d7cdb52_34 (a b : Evidence) :
    verified check_6c459d7cdb52_34.first a (review check_6c459d7cdb52_34 a b).1 ∧
    verified check_6c459d7cdb52_34.second b (review check_6c459d7cdb52_34 a b).2 :=
  verified_pair check_6c459d7cdb52_34 a b
example : tests check_6c459d7cdb52_34 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第二十五条（节选）　县级以上人民政府生态环境主管部门应当建立企业事业单位和其他生产经营者诚信档案，对有不良信用记录的企业事业单位和其他生产经营者增加监督检查频次；对有严重不良信用记录的企业事业单位和其他生产经营者，应当向社会公示，并予以通报。
义务和义务分句分别核对
-/
def check_bed5e5192b3f_25 : Rule :=
  ⟨⟨"县级以上人民政府生态环境主管部门", .duty, "建立企业事业单位和其他生产经营者诚信档案，对有不良信用记录的企业事业单位和其他生产经营者增加监督检查频次"⟩, ⟨"对有严重不良信用记录的企业事业单位和其他生产经营者，", .duty, "向社会公示，并予以通报"⟩⟩
theorem rule_bed5e5192b3f_25 (a b : Evidence) :
    verified check_bed5e5192b3f_25.first a (review check_bed5e5192b3f_25 a b).1 ∧
    verified check_bed5e5192b3f_25.second b (review check_bed5e5192b3f_25 a b).2 :=
  verified_pair check_bed5e5192b3f_25 a b
example : tests check_bed5e5192b3f_25 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第九条（节选）　建设单位应当在《住宅使用说明书》中明确物业公摊面积和共有部分的范围，并应当写入《房屋买卖合同》。
义务和义务分句分别核对
-/
def check_165598f092ac_9 : Rule :=
  ⟨⟨"建设单位", .duty, "在《住宅使用说明书》中明确物业公摊面积和共有部分的范围"⟩, ⟨"并", .duty, "写入《房屋买卖合同》"⟩⟩
theorem rule_165598f092ac_9 (a b : Evidence) :
    verified check_165598f092ac_9.first a (review check_165598f092ac_9 a b).1 ∧
    verified check_165598f092ac_9.second b (review check_165598f092ac_9 a b).2 :=
  verified_pair check_165598f092ac_9 a b
example : tests check_165598f092ac_9 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第二十三条（节选）　县级以上人民政府文化和旅游主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以按照有关规定认定代表性传承人，公布代表性传承人名单；对集体传承、大众实践的代表性项目，可以认定代表性传承团体。
选项和选项分句分别核对
-/
def check_a37e4e8b3cfc_23 : Rule :=
  ⟨⟨"县级以上人民政府文化和旅游主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，", .option, "按照有关规定认定代表性传承人，公布代表性传承人名单"⟩, ⟨"对集体传承、大众实践的代表性项目，", .option, "认定代表性传承团体"⟩⟩
theorem rule_a37e4e8b3cfc_23 (a b : Evidence) :
    verified check_a37e4e8b3cfc_23.first a (review check_a37e4e8b3cfc_23 a b).1 ∧
    verified check_a37e4e8b3cfc_23.second b (review check_a37e4e8b3cfc_23 a b).2 :=
  verified_pair check_a37e4e8b3cfc_23 a b
example : tests check_a37e4e8b3cfc_23 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第三十二条（节选）　中、小学校应当依法开展非物质文化遗产教育，可以聘请代表性传承人、民间艺人等人员担任兼职教师，组织学生开展非物质文化遗产教学实践活动。
义务和选项分句分别核对
-/
def check_a37e4e8b3cfc_32 : Rule :=
  ⟨⟨"中、小学校", .duty, "依法开展非物质文化遗产教育"⟩, ⟨"", .option, "聘请代表性传承人、民间艺人等人员担任兼职教师，组织学生开展非物质文化遗产教学实践活动"⟩⟩
theorem rule_a37e4e8b3cfc_32 (a b : Evidence) :
    verified check_a37e4e8b3cfc_32.first a (review check_a37e4e8b3cfc_32 a b).1 ∧
    verified check_a37e4e8b3cfc_32.second b (review check_a37e4e8b3cfc_32 a b).2 :=
  verified_pair check_a37e4e8b3cfc_32 a b
example : tests check_a37e4e8b3cfc_32 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第五十条（节选）　开发利用非物质文化遗产，应当注重传承非物质文化遗产的工艺流程和核心技艺，保持其真实性、完整性，保护非物质文化遗产的文化内涵，不得歪曲、贬损和滥用。
义务和禁令分句分别核对
-/
def check_a37e4e8b3cfc_50 : Rule :=
  ⟨⟨"开发利用非物质文化遗产，", .duty, "注重传承非物质文化遗产的工艺流程和核心技艺，保持其真实性、完整性，保护非物质文化遗产的文化内涵"⟩, ⟨"", .ban, "歪曲、贬损和滥用"⟩⟩
theorem rule_a37e4e8b3cfc_50 (a b : Evidence) :
    verified check_a37e4e8b3cfc_50.first a (review check_a37e4e8b3cfc_50 a b).1 ∧
    verified check_a37e4e8b3cfc_50.second b (review check_a37e4e8b3cfc_50 a b).2 :=
  verified_pair check_a37e4e8b3cfc_50 a b
example : tests check_a37e4e8b3cfc_50 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
