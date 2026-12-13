import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第六十九条（节选）　本条例下列用语的含义：（一）生产经营单位，是指从事生产或者经营活动的企业法人、不具备企业法人资格的合伙组织、个体工商户等生产经营主体；（二）生产经营单位主要负责人，是指参与本单位经营管理的法定代表人和享有本单位生产经营最高管理权限的实际控制人；（三）生产经营单位安全生产管理人员，是指具体承担本单位日常安全生产管理工作的人员；（四）重大事故隐患，是指危害和整改难度较大，生产经营单位需要全部或者局部停止生产经营、并经过一定时间治理方能排除，或者因外部因素影响致使自身难以排除的隐患。
连续编号分项核对·列举事项的分项归属
-/
def check_0919c8706069_69 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["生产经营单位，是指从事生产或者经营活动的企业法人、不具备企业法人资格的合伙组织、个体工商户等生产经营主体", "生产经营单位主要负责人，是指参与本单位经营管理的法定代表人和享有本单位生产经营最高管理权限的实际控制人", "生产经营单位安全生产管理人员，是指具体承担本单位日常安全生产管理工作的人员", "重大事故隐患，是指危害和整改难度较大，生产经营单位需要全部或者局部停止生产经营、并经过一定时间治理方能排除，或者因外部因素影响致使自身难以排除的隐患"]⟩
theorem rule_0919c8706069_69 (e : Evidence) :
    confirmed check_0919c8706069_69 e = true ↔ e.sameCase = true ∧ e.common check_0919c8706069_69.head = .yes ∧
      (∃ s ∈ check_0919c8706069_69.items, matched check_0919c8706069_69 e s = true) ∧
      (requiresAll check_0919c8706069_69.mode = true → ∀ s ∈ check_0919c8706069_69.items, accounted check_0919c8706069_69 e s = true) :=
  confirmed_iff check_0919c8706069_69 e
set_option maxRecDepth 4096 in
example : tests check_0919c8706069_69 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第十二条（节选）　公民应当爱护环境，践行下列行为规范：（一）不得随地吐痰、便溺；（二）保持公共厕所卫生，爱护公共厕所设施；（三）不得违反规定在公共场所吸烟；（四）不得乱扔瓜果皮、包装物、纸屑、烟头、口香糖等废弃物；（五）不得随意倾倒垃圾、污水、粪便，不得随意弃置动物尸体；（六）不得在露天场所和垃圾收集容器内焚烧树叶、秸秆、垃圾以及其他废弃物；（七）不得攀折花草树木；（八）不得破坏动物生息繁衍场所和生存条件，不得猎捕、出售、购买、食用受保护的野生动物。
连续编号分项核对·列举事项的分项归属
-/
def check_cee220edd7db_12 : Rule :=
  ⟨"公民应当爱护环境，践行下列行为规范：", .candidate, ["不得随地吐痰、便溺", "保持公共厕所卫生，爱护公共厕所设施", "不得违反规定在公共场所吸烟", "不得乱扔瓜果皮、包装物、纸屑、烟头、口香糖等废弃物", "不得随意倾倒垃圾、污水、粪便，不得随意弃置动物尸体", "不得在露天场所和垃圾收集容器内焚烧树叶、秸秆、垃圾以及其他废弃物", "不得攀折花草树木", "不得破坏动物生息繁衍场所和生存条件，不得猎捕、出售、购买、食用受保护的野生动物"]⟩
theorem rule_cee220edd7db_12 (e : Evidence) :
    confirmed check_cee220edd7db_12 e = true ↔ e.sameCase = true ∧ e.common check_cee220edd7db_12.head = .yes ∧
      (∃ s ∈ check_cee220edd7db_12.items, matched check_cee220edd7db_12 e s = true) ∧
      (requiresAll check_cee220edd7db_12.mode = true → ∀ s ∈ check_cee220edd7db_12.items, accounted check_cee220edd7db_12 e s = true) :=
  confirmed_iff check_cee220edd7db_12 e
set_option maxRecDepth 4096 in
example : tests check_cee220edd7db_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第四十二条（节选）　市、县（市、区）人民政府及其有关部门和残疾人联合会应当按照有关规定对符合下列情形的残疾人给予救助和补贴：（一）对最低生活保障对象中的残疾人实施生活、医疗、教育和住房等救助；（二）对困难残疾人按照有关规定发放相应的生活补贴；（三）对重度残疾人和其他符合条件的残疾人按照有关规定发放护理补贴；（四）对特殊困难重度残疾人和流浪乞讨残疾人实施特别救助；（五）对遗弃的残疾儿童，及时送社会福利机构实施集中供养；（六）对独生子女伤残家庭的老龄父母发放护理补贴或者优先安排机构养老；（七）对独生子女伤残等级达到三级以上的，按照有关规定发放计划生育特别扶助金；（八）对符合条件的低收入家庭中的残疾人，经本人或者监护人申请，参照单人户纳入最低生活保障范围；（九）国家、省、市规定应当给予救助和补贴的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_2b8fd40a3316_42 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门和残疾人联合会应当按照有关规定对符合下列情形的残疾人给予救助和补贴：", .candidate, ["对最低生活保障对象中的残疾人实施生活、医疗、教育和住房等救助", "对困难残疾人按照有关规定发放相应的生活补贴", "对重度残疾人和其他符合条件的残疾人按照有关规定发放护理补贴", "对特殊困难重度残疾人和流浪乞讨残疾人实施特别救助", "对遗弃的残疾儿童，及时送社会福利机构实施集中供养", "对独生子女伤残家庭的老龄父母发放护理补贴或者优先安排机构养老", "对独生子女伤残等级达到三级以上的，按照有关规定发放计划生育特别扶助金", "对符合条件的低收入家庭中的残疾人，经本人或者监护人申请，参照单人户纳入最低生活保障范围", "国家、省、市规定应当给予救助和补贴的其他情形"]⟩
theorem rule_2b8fd40a3316_42 (e : Evidence) :
    confirmed check_2b8fd40a3316_42 e = true ↔ e.sameCase = true ∧ e.common check_2b8fd40a3316_42.head = .yes ∧
      (∃ s ∈ check_2b8fd40a3316_42.items, matched check_2b8fd40a3316_42 e s = true) ∧
      (requiresAll check_2b8fd40a3316_42.mode = true → ∀ s ∈ check_2b8fd40a3316_42.items, accounted check_2b8fd40a3316_42 e s = true) :=
  confirmed_iff check_2b8fd40a3316_42 e
set_option maxRecDepth 4096 in
example : tests check_2b8fd40a3316_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第三条（节选）　本市行政区域内，下列对象受本条例保护：（一）淮剧的代表性剧目、唱腔音乐、传统表演艺术、剧本曲谱等；（二）与淮剧相关的历史档案、文献资料、器具实物、场所设施等；（三）与淮剧相关的乐器、服装、道具、舞台、脸谱等制作和使用技艺；（四）与淮剧相关的传统习俗；（五）与淮剧相关的其他需要保护的对象。
连续编号分项核对·列举事项的分项归属
-/
def check_d3e36e1a80fc_3 : Rule :=
  ⟨"本市行政区域内，下列对象受本条例保护：", .candidate, ["淮剧的代表性剧目、唱腔音乐、传统表演艺术、剧本曲谱等", "与淮剧相关的历史档案、文献资料、器具实物、场所设施等", "与淮剧相关的乐器、服装、道具、舞台、脸谱等制作和使用技艺", "与淮剧相关的传统习俗", "与淮剧相关的其他需要保护的对象"]⟩
theorem rule_d3e36e1a80fc_3 (e : Evidence) :
    confirmed check_d3e36e1a80fc_3 e = true ↔ e.sameCase = true ∧ e.common check_d3e36e1a80fc_3.head = .yes ∧
      (∃ s ∈ check_d3e36e1a80fc_3.items, matched check_d3e36e1a80fc_3 e s = true) ∧
      (requiresAll check_d3e36e1a80fc_3.mode = true → ∀ s ∈ check_d3e36e1a80fc_3.items, accounted check_d3e36e1a80fc_3 e s = true) :=
  confirmed_iff check_d3e36e1a80fc_3 e
set_option maxRecDepth 4096 in
example : tests check_d3e36e1a80fc_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
