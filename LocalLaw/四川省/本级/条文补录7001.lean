import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第四十三条（节选）　常务委员会会议听取和审议本章规定的有关报告时，本级人民政府有关部门负责人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_c8f68368cb0a_43 : Rule :=
  ⟨"常务委员会会议听取和审议本章规定的有关报告", .during, "本级人民政府有关部门负责人", .duty, "到会听取意见，回答询问"⟩
theorem rule_c8f68368cb0a_43 (e : Evidence) :
    (review check_c8f68368cb0a_43 e = .missing ∨ review check_c8f68368cb0a_43 e = .prohibited) ↔
    conflict check_c8f68368cb0a_43 e := conflict_iff check_c8f68368cb0a_43 e
example : tests check_c8f68368cb0a_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第五十条（节选）　在正式开展执法检查前，执法检查组成员和有关工作人员应当认真学习并掌握相关法律、法规和政策，收集有关法律、法规或者相关法律制度实施情况的材料，研究执法中的问题。
事项发生阶段核对
-/
def check_c8f68368cb0a_50 : Rule :=
  ⟨"在正式开展执法检查", .before, "执法检查组成员和有关工作人员", .duty, "认真学习并掌握相关法律、法规和政策，收集有关法律、法规或者相关法律制度实施情况的材料，研究执法中的问题"⟩
theorem rule_c8f68368cb0a_50 (e : Evidence) :
    (review check_c8f68368cb0a_50 e = .missing ∨ review check_c8f68368cb0a_50 e = .prohibited) ↔
    conflict check_c8f68368cb0a_50 e := conflict_iff check_c8f68368cb0a_50 e
example : tests check_c8f68368cb0a_50 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第五十五条（节选）　常务委员会会议听取和审议执法检查报告时，人民政府、监察委员会、人民法院、人民检察院负责人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_c8f68368cb0a_55 : Rule :=
  ⟨"常务委员会会议听取和审议执法检查报告", .during, "人民政府、监察委员会、人民法院、人民检察院负责人", .duty, "到会听取意见，回答询问"⟩
theorem rule_c8f68368cb0a_55 (e : Evidence) :
    (review check_c8f68368cb0a_55 e = .missing ∨ review check_c8f68368cb0a_55 e = .prohibited) ↔
    conflict check_c8f68368cb0a_55 e := conflict_iff check_c8f68368cb0a_55 e
example : tests check_c8f68368cb0a_55 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第四十三条（节选）　《中华人民共和国土地管理法实施条例》第三十二条第四款规定的有关费用未足额到位的，不得批准征收土地。
条件与规范方向核对
-/
def check_151546df6503_43 : Rule :=
  ⟨"《中华人民共和国土地管理法实施条例》第三十二条第四款规定的有关费用未足额到位", .condition, "", .ban, "批准征收土地"⟩
theorem rule_151546df6503_43 (e : Evidence) :
    (review check_151546df6503_43 e = .missing ∨ review check_151546df6503_43 e = .prohibited) ↔
    conflict check_151546df6503_43 e := conflict_iff check_151546df6503_43 e
example : tests check_151546df6503_43 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第三十五条（节选）　农村妇女与城镇男子结婚，其户籍未迁往男方所在地的，婚前所在地应当保留其户籍。
条件与规范方向核对
-/
def check_b7a8eaecd83d_35 : Rule :=
  ⟨"农村妇女与城镇男子结婚，其户籍未迁往男方所在地", .condition, "婚前所在地", .duty, "保留其户籍"⟩
theorem rule_b7a8eaecd83d_35 (e : Evidence) :
    (review check_b7a8eaecd83d_35 e = .missing ∨ review check_b7a8eaecd83d_35 e = .prohibited) ↔
    conflict check_b7a8eaecd83d_35 e := conflict_iff check_b7a8eaecd83d_35 e
example : tests check_b7a8eaecd83d_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第四十二条（节选）　妇女的合法权益受到侵害时，被侵害人有权要求有关主管部门处理或者依法向人民法院提起诉讼；
事项发生阶段核对
-/
def check_b7a8eaecd83d_42 : Rule :=
  ⟨"妇女的合法权益受到侵害", .during, "被侵害人", .right, "要求有关主管部门处理或者依法向人民法院提起诉讼"⟩
theorem rule_b7a8eaecd83d_42 (e : Evidence) :
    (review check_b7a8eaecd83d_42 e = .missing ∨ review check_b7a8eaecd83d_42 e = .prohibited) ↔
    conflict check_b7a8eaecd83d_42 e := conflict_iff check_b7a8eaecd83d_42 e
example : tests check_b7a8eaecd83d_42 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .exercised, .wrongPhase] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第四十七条（节选）　当事人不依法自行撤离现场，造成交通堵塞的，应当承担相应的法律责任。
条件与规范方向核对
-/
def check_89eb25c392be_47 : Rule :=
  ⟨"当事人不依法自行撤离现场，造成交通堵塞", .condition, "", .duty, "承担相应的法律责任"⟩
theorem rule_89eb25c392be_47 (e : Evidence) :
    (review check_89eb25c392be_47 e = .missing ∨ review check_89eb25c392be_47 e = .prohibited) ↔
    conflict check_89eb25c392be_47 e := conflict_iff check_89eb25c392be_47 e
example : tests check_89eb25c392be_47 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第四十三条（节选）　常务委员会分组会议或者联组会议审议地方性法规案时，提案人应当派人听取意见，回答询问。
事项发生阶段核对
-/
def check_1760ab9b4aa8_43 : Rule :=
  ⟨"常务委员会分组会议或者联组会议审议地方性法规案", .during, "提案人", .duty, "派人听取意见，回答询问"⟩
theorem rule_1760ab9b4aa8_43 (e : Evidence) :
    (review check_1760ab9b4aa8_43 e = .missing ∨ review check_1760ab9b4aa8_43 e = .prohibited) ↔
    conflict check_1760ab9b4aa8_43 e := conflict_iff check_1760ab9b4aa8_43 e
example : tests check_1760ab9b4aa8_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第六十二条（节选）　审议时，报请机关应当派人参加，听取意见，回答询问。
事项发生阶段核对
-/
def check_1760ab9b4aa8_62 : Rule :=
  ⟨"审议", .during, "报请机关", .duty, "派人参加，听取意见，回答询问"⟩
theorem rule_1760ab9b4aa8_62 (e : Evidence) :
    (review check_1760ab9b4aa8_62 e = .missing ∨ review check_1760ab9b4aa8_62 e = .prohibited) ↔
    conflict check_1760ab9b4aa8_62 e := conflict_iff check_1760ab9b4aa8_62 e
example : tests check_1760ab9b4aa8_62 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第五条（节选）　法律法规规定须先经省人民代表大会常务委员会审议的事项，省人民政府在报批前，应当依法先提请省人民代表大会常务委员会审议。
事项发生阶段核对
-/
def check_efa39aeb7dc5_5 : Rule :=
  ⟨"法律法规规定须先经省人民代表大会常务委员会审议的事项，省人民政府在报批", .before, "", .duty, "依法先提请省人民代表大会常务委员会审议"⟩
theorem rule_efa39aeb7dc5_5 (e : Evidence) :
    (review check_efa39aeb7dc5_5 e = .missing ∨ review check_efa39aeb7dc5_5 e = .prohibited) ↔
    conflict check_efa39aeb7dc5_5 e := conflict_iff check_efa39aeb7dc5_5 e
example : tests check_efa39aeb7dc5_5 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第十四条（节选）　省人民代表大会常务委员会讨论重大事项的议案或者报告、审议重大决策时，有关国家机关的主要负责人应当到会作出说明，回答询问。
事项发生阶段核对
-/
def check_efa39aeb7dc5_14 : Rule :=
  ⟨"省人民代表大会常务委员会讨论重大事项的议案或者报告、审议重大决策", .during, "有关国家机关的主要负责人", .duty, "到会作出说明，回答询问"⟩
theorem rule_efa39aeb7dc5_14 (e : Evidence) :
    (review check_efa39aeb7dc5_14 e = .missing ∨ review check_efa39aeb7dc5_14 e = .prohibited) ↔
    conflict check_efa39aeb7dc5_14 e := conflict_iff check_efa39aeb7dc5_14 e
example : tests check_efa39aeb7dc5_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第十五条（节选）　常务委员会分组会议和联组会议对议案或者报告进行审议时，有关机关和部门负责人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_ccd1be703674_15 : Rule :=
  ⟨"常务委员会分组会议和联组会议对议案或者报告进行审议", .during, "有关机关和部门负责人", .duty, "到会听取意见，回答询问"⟩
theorem rule_ccd1be703674_15 (e : Evidence) :
    (review check_ccd1be703674_15 e = .missing ∨ review check_ccd1be703674_15 e = .prohibited) ↔
    conflict check_ccd1be703674_15 e := conflict_iff check_ccd1be703674_15 e
example : tests check_ccd1be703674_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第六十三条（节选）　违反本条例规定，造成农村公路及其附属设施损坏的，应当按照不低于原有的技术标准予以修复或者按照损坏程度予以赔（补）偿。
条件与规范方向核对
-/
def check_a98e25c936a4_63 : Rule :=
  ⟨"违反本条例规定，造成农村公路及其附属设施损坏", .condition, "", .duty, "按照不低于原有的技术标准予以修复或者按照损坏程度予以赔（补）偿"⟩
theorem rule_a98e25c936a4_63 (e : Evidence) :
    (review check_a98e25c936a4_63 e = .missing ∨ review check_a98e25c936a4_63 e = .prohibited) ↔
    conflict check_a98e25c936a4_63 e := conflict_iff check_a98e25c936a4_63 e
example : tests check_a98e25c936a4_63 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第一百零四条（节选）　因污染嘉陵江流域环境、破坏嘉陵江流域生态造成他人损害的，侵权人应当承担侵权责任。
条件与规范方向核对
-/
def check_2776517efd7d_104 : Rule :=
  ⟨"因污染嘉陵江流域环境、破坏嘉陵江流域生态造成他人损害", .condition, "侵权人", .duty, "承担侵权责任"⟩
theorem rule_2776517efd7d_104 (e : Evidence) :
    (review check_2776517efd7d_104 e = .missing ∨ review check_2776517efd7d_104 e = .prohibited) ↔
    conflict check_2776517efd7d_104 e := conflict_iff check_2776517efd7d_104 e
example : tests check_2776517efd7d_104 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第十九条（节选）　市、县级人民政府作出房屋征收决定前，征收补偿费用应当足额到位、专户存储、专款专用。
事项发生阶段核对
-/
def check_22082081f069_19 : Rule :=
  ⟨"市、县级人民政府作出房屋征收决定", .before, "征收补偿费用", .duty, "足额到位、专户存储、专款专用"⟩
theorem rule_22082081f069_19 (e : Evidence) :
    (review check_22082081f069_19 e = .missing ∨ review check_22082081f069_19 e = .prohibited) ↔
    conflict check_22082081f069_19 e := conflict_iff check_22082081f069_19 e
example : tests check_22082081f069_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第四十条（节选）　罢免未获通过的，六个月内不得以同一事实和理由再次提出罢免要求。
条件与规范方向核对
-/
def check_460ad363fe79_40 : Rule :=
  ⟨"罢免未获通过", .condition, "六个月内", .ban, "以同一事实和理由再次提出罢免要求"⟩
theorem rule_460ad363fe79_40 (e : Evidence) :
    (review check_460ad363fe79_40 e = .missing ∨ review check_460ad363fe79_40 e = .prohibited) ↔
    conflict check_460ad363fe79_40 e := conflict_iff check_460ad363fe79_40 e
example : tests check_460ad363fe79_40 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第五十六条（节选）　违反国家规定，造成大熊猫国家公园生态环境损害的，由省、市（州）人民政府或者管理机构就生态损害赔偿进行磋商，未能达成一致的，省、市（州）人民政府或者管理机构可以依法提起生态环境损害赔偿诉讼。
条件与规范方向核对
-/
def check_a918762fe453_56 : Rule :=
  ⟨"违反国家规定，造成大熊猫国家公园生态环境损害的，由省、市（州）人民政府或者管理机构就生态损害赔偿进行磋商，未能达成一致", .condition, "省、市（州）人民政府或者管理机构", .option, "依法提起生态环境损害赔偿诉讼"⟩
theorem rule_a918762fe453_56 (e : Evidence) :
    (review check_a918762fe453_56 e = .missing ∨ review check_a918762fe453_56 e = .prohibited) ↔
    conflict check_a918762fe453_56 e := conflict_iff check_a918762fe453_56 e
example : tests check_a918762fe453_56 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第十六条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。
事项发生阶段核对
-/
def check_26a56d2cdbd4_16 : Rule :=
  ⟨"单独宣誓", .during, "宣誓人", .duty, "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词"⟩
theorem rule_26a56d2cdbd4_16 (e : Evidence) :
    (review check_26a56d2cdbd4_16 e = .missing ∨ review check_26a56d2cdbd4_16 e = .prohibited) ↔
    conflict check_26a56d2cdbd4_16 e := conflict_iff check_26a56d2cdbd4_16 e
example : tests check_26a56d2cdbd4_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第四十二条（节选）　罢免未获通过的，六个月内不得以同一事实和理由再次提出罢免要求。
条件与规范方向核对
-/
def check_68b2532774be_42 : Rule :=
  ⟨"罢免未获通过", .condition, "六个月内", .ban, "以同一事实和理由再次提出罢免要求"⟩
theorem rule_68b2532774be_42 (e : Evidence) :
    (review check_68b2532774be_42 e = .missing ∨ review check_68b2532774be_42 e = .prohibited) ↔
    conflict check_68b2532774be_42 e := conflict_iff check_68b2532774be_42 e
example : tests check_68b2532774be_42 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第六十八条（节选）　因污染泸沽湖环境、破坏泸沽湖生态造成他人损害的，侵权人应当承担侵权责任。
条件与规范方向核对
-/
def check_1c156a77d699_68 : Rule :=
  ⟨"因污染泸沽湖环境、破坏泸沽湖生态造成他人损害", .condition, "侵权人", .duty, "承担侵权责任"⟩
theorem rule_1c156a77d699_68 (e : Evidence) :
    (review check_1c156a77d699_68 e = .missing ∨ review check_1c156a77d699_68 e = .prohibited) ↔
    conflict check_1c156a77d699_68 e := conflict_iff check_1c156a77d699_68 e
example : tests check_1c156a77d699_68 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第六十六条（节选）　行政管理部门及其相关单位违反法律、法规规定，强制消费者购买商品或者接受服务，或者指定购买商品或者接受服务的，消费者有权拒绝并拒绝交付费用。
条件与规范方向核对
-/
def check_4ba3cd5029e6_66 : Rule :=
  ⟨"行政管理部门及其相关单位违反法律、法规规定，强制消费者购买商品或者接受服务，或者指定购买商品或者接受服务", .condition, "消费者", .right, "拒绝并拒绝交付费用"⟩
theorem rule_4ba3cd5029e6_66 (e : Evidence) :
    (review check_4ba3cd5029e6_66 e = .missing ∨ review check_4ba3cd5029e6_66 e = .prohibited) ↔
    conflict check_4ba3cd5029e6_66 e := conflict_iff check_4ba3cd5029e6_66 e
example : tests check_4ba3cd5029e6_66 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第七十条（节选）　发生损害消费者权益案件时，经营者财产不足以同时支付罚款和赔偿损失的，应当先行承担民事赔偿责任。
条件与规范方向核对
-/
def check_4ba3cd5029e6_70 : Rule :=
  ⟨"发生损害消费者权益案件时，经营者财产不足以同时支付罚款和赔偿损失", .condition, "", .duty, "先行承担民事赔偿责任"⟩
theorem rule_4ba3cd5029e6_70 (e : Evidence) :
    (review check_4ba3cd5029e6_70 e = .missing ∨ review check_4ba3cd5029e6_70 e = .prohibited) ↔
    conflict check_4ba3cd5029e6_70 e := conflict_iff check_4ba3cd5029e6_70 e
example : tests check_4ba3cd5029e6_70 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第二十九条（节选）　在项目建设、运行过程中产生不符合经审批的生态环境影响评价文件的情形的，建设单位应当组织生态环境影响的后评价，采取改进措施，并报原生态环境影响评价文件审批部门和建设项目审批部门备案；
条件与规范方向核对
-/
def check_138321ee86d2_29 : Rule :=
  ⟨"在项目建设、运行过程中产生不符合经审批的生态环境影响评价文件的情形", .condition, "建设单位", .duty, "组织生态环境影响的后评价，采取改进措施，并报原生态环境影响评价文件审批部门和建设项目审批部门备案"⟩
theorem rule_138321ee86d2_29 (e : Evidence) :
    (review check_138321ee86d2_29 e = .missing ∨ review check_138321ee86d2_29 e = .prohibited) ↔
    conflict check_138321ee86d2_29 e := conflict_iff check_138321ee86d2_29 e
example : tests check_138321ee86d2_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第二十二条（节选）　采矿许可证有效期满，需要继续采矿的，采矿权人应当在采矿许可证有效期满前30日内到登记管理机关办理采矿延续登记手续。
条件与规范方向核对
-/
def check_0f49f4e0d995_22 : Rule :=
  ⟨"采矿许可证有效期满，需要继续采矿", .condition, "采矿权人", .duty, "在采矿许可证有效期满前30日内到登记管理机关办理采矿延续登记手续"⟩
theorem rule_0f49f4e0d995_22 (e : Evidence) :
    (review check_0f49f4e0d995_22 e = .missing ∨ review check_0f49f4e0d995_22 e = .prohibited) ↔
    conflict check_0f49f4e0d995_22 e := conflict_iff check_0f49f4e0d995_22 e
example : tests check_0f49f4e0d995_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第十九条（节选）　有劳动能力的成年子女或者其他亲属要求老年人给予经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_8a406e4094cf_19 : Rule :=
  ⟨"有劳动能力的成年子女或者其他亲属要求老年人给予经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_8a406e4094cf_19 (e : Evidence) :
    (review check_8a406e4094cf_19 e = .missing ∨ review check_8a406e4094cf_19 e = .prohibited) ↔
    conflict check_8a406e4094cf_19 e := conflict_iff check_8a406e4094cf_19 e
example : tests check_8a406e4094cf_19 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第十七条（节选）　涉及人体健康、安全防护以及用于重要商品和大宗物料交接、判定法定责任或与消费者利益密切相关的新型计量器具，由省人民政府计量行政部门拟定目录并报经省人民政府批准后，可以纳入强制检定范围。
事项发生阶段核对
-/
def check_1cb93e0d50bb_17 : Rule :=
  ⟨"涉及人体健康、安全防护以及用于重要商品和大宗物料交接、判定法定责任或与消费者利益密切相关的新型计量器具，由省人民政府计量行政部门拟定目录并报经省人民政府批准", .after, "", .option, "纳入强制检定范围"⟩
theorem rule_1cb93e0d50bb_17 (e : Evidence) :
    (review check_1cb93e0d50bb_17 e = .missing ∨ review check_1cb93e0d50bb_17 e = .prohibited) ↔
    conflict check_1cb93e0d50bb_17 e := conflict_iff check_1cb93e0d50bb_17 e
example : tests check_1cb93e0d50bb_17 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第七十条（节选）　因污染赤水河流域环境、破坏赤水河流域生态造成他人损害的，侵权人应当承担侵权责任。
条件与规范方向核对
-/
def check_f328f43bb027_70 : Rule :=
  ⟨"因污染赤水河流域环境、破坏赤水河流域生态造成他人损害", .condition, "侵权人", .duty, "承担侵权责任"⟩
theorem rule_f328f43bb027_70 (e : Evidence) :
    (review check_f328f43bb027_70 e = .missing ∨ review check_f328f43bb027_70 e = .prohibited) ↔
    conflict check_f328f43bb027_70 e := conflict_iff check_f328f43bb027_70 e
example : tests check_f328f43bb027_70 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第十四条（节选）　本条例第十三条规定的工程尚未建设专用地震监测台网的，应当自本条例施行之日起及时补建专用地震监测台网并投入运行。
条件与规范方向核对
-/
def check_e6dde9287e30_14 : Rule :=
  ⟨"本条例第十三条规定的工程尚未建设专用地震监测台网", .condition, "", .duty, "自本条例施行之日起及时补建专用地震监测台网并投入运行"⟩
theorem rule_e6dde9287e30_14 (e : Evidence) :
    (review check_e6dde9287e30_14 e = .missing ∨ review check_e6dde9287e30_14 e = .prohibited) ↔
    conflict check_e6dde9287e30_14 e := conflict_iff check_e6dde9287e30_14 e
example : tests check_e6dde9287e30_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第四十八条（节选）　县级以上地方人民代表大会常务委员会听取和审议审计工作报告、专项审计工作报告及审计查出问题整改情况报告时，本级人民政府审计机关主要负责人、有关被审计单位主要负责人应当到会听取常务委员会组成人员的审议意见，接受询问。
事项发生阶段核对
-/
def check_d224da2c6165_48 : Rule :=
  ⟨"县级以上地方人民代表大会常务委员会听取和审议审计工作报告、专项审计工作报告及审计查出问题整改情况报告", .during, "本级人民政府审计机关主要负责人、有关被审计单位主要负责人", .duty, "到会听取常务委员会组成人员的审议意见，接受询问"⟩
theorem rule_d224da2c6165_48 (e : Evidence) :
    (review check_d224da2c6165_48 e = .missing ∨ review check_d224da2c6165_48 e = .prohibited) ↔
    conflict check_d224da2c6165_48 e := conflict_iff check_d224da2c6165_48 e
example : tests check_d224da2c6165_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第五十六条（节选）　县级以上地方人民代表大会常务委员会在预算备案审查中发现规范性文件超越法定权限、与有关法律法规相抵触、与上级或者本级人民代表大会及其常务委员会作出的决议决定相抵触的，预算决算数据不真实、不准确，预算决算编制不完整的，应当责成有关单位按法定程序进行修正或者撤销。
条件与规范方向核对
-/
def check_d224da2c6165_56 : Rule :=
  ⟨"县级以上地方人民代表大会常务委员会在预算备案审查中发现规范性文件超越法定权限、与有关法律法规相抵触、与上级或者本级人民代表大会及其常务委员会作出的决议决定相抵触的，预算决算数据不真实、不准确，预算决算编制不完整", .condition, "", .duty, "责成有关单位按法定程序进行修正或者撤销"⟩
theorem rule_d224da2c6165_56 (e : Evidence) :
    (review check_d224da2c6165_56 e = .missing ∨ review check_d224da2c6165_56 e = .prohibited) ↔
    conflict check_d224da2c6165_56 e := conflict_iff check_d224da2c6165_56 e
example : tests check_d224da2c6165_56 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
