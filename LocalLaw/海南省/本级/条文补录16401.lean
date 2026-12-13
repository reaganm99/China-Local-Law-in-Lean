import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第三十四条（节选）　禁止在公路、公路用地范围内摆摊设点、堆放物品、倾倒垃圾、设置障碍、挖沟引水、打场晒粮、种植作物、放养牲畜、采石、取土、采矿作业、焚烧物品、利用公路边沟排放污物或者进行其他损坏、污染公路和影响公路畅通的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d41770e9370c_34 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在公路、公路用地范围内摆摊设点、堆放物品、倾倒垃圾、设置障碍、挖沟引水、打场晒粮、种植作物、放养牲畜、采石、取土、采矿作业、焚烧物品、利用公路边沟排放污物或者进行其他损坏、污染公路和影响公路畅通的行为", .ban⟩
theorem rule_d41770e9370c_34 (e : Evidence) :
    review check_d41770e9370c_34 e = outcome check_d41770e9370c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d41770e9370c_34.context = .yes ∧ e.party check_d41770e9370c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d41770e9370c_34.action = .yes ∧ qualification check_d41770e9370c_34 e = .yes :=
  review_iff check_d41770e9370c_34 e
example : tests check_d41770e9370c_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第二十四条（节选）　养老机构应当集中提供符合食品安全卫生要求、适合老年人食用、保证基本营养的膳食，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0d894aa28dd8_24 : Rule :=
  ⟨"本条适用范围与共同条件", "养老机构", "", "集中提供符合食品安全卫生要求、适合老年人食用、保证基本营养的膳食", .duty⟩
theorem rule_0d894aa28dd8_24 (e : Evidence) :
    review check_0d894aa28dd8_24 e = outcome check_0d894aa28dd8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d894aa28dd8_24.context = .yes ∧ e.party check_0d894aa28dd8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d894aa28dd8_24.action = .yes ∧ qualification check_0d894aa28dd8_24 e = .yes :=
  review_iff check_0d894aa28dd8_24 e
example : tests check_0d894aa28dd8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第四十一条（节选）　选举时应当设有秘密写票处。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c99e12c1a6d_41 : Rule :=
  ⟨"选举时", "本分句依上下文确定的适用主体", "", "设有秘密写票处", .duty⟩
theorem rule_0c99e12c1a6d_41 (e : Evidence) :
    review check_0c99e12c1a6d_41 e = outcome check_0c99e12c1a6d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c99e12c1a6d_41.context = .yes ∧ e.party check_0c99e12c1a6d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c99e12c1a6d_41.action = .yes ∧ qualification check_0c99e12c1a6d_41 e = .yes :=
  review_iff check_0c99e12c1a6d_41 e
example : tests check_0c99e12c1a6d_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第五十三条（节选）　法律、法规没有规定，本条例有规定的，可以参照本条例的规定执行。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_21ef2179a007_53 : Rule :=
  ⟨"法律、法规没有规定，本条例有规定的，", "本分句依上下文确定的适用主体", "", "参照本条例的规定执行", .choice⟩
theorem rule_21ef2179a007_53 (e : Evidence) :
    review check_21ef2179a007_53 e = outcome check_21ef2179a007_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_21ef2179a007_53.context = .yes ∧ e.party check_21ef2179a007_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21ef2179a007_53.action = .yes ∧ qualification check_21ef2179a007_53 e = .yes :=
  review_iff check_21ef2179a007_53 e
example : tests check_21ef2179a007_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第三十五条（节选）　禁止从境外、省外擅自引种植物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aeadc4615c3a_35 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "从境外、省外擅自引种植物", .ban⟩
theorem rule_aeadc4615c3a_35 (e : Evidence) :
    review check_aeadc4615c3a_35 e = outcome check_aeadc4615c3a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_aeadc4615c3a_35.context = .yes ∧ e.party check_aeadc4615c3a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aeadc4615c3a_35.action = .yes ∧ qualification check_aeadc4615c3a_35 e = .yes :=
  review_iff check_aeadc4615c3a_35 e
example : tests check_aeadc4615c3a_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第十四条（节选）　非因日常生活需要处分夫妻共有财产和女方享有的家庭共有财产的份额，必须征得女方同意。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ca28d14acef3_14 : Rule :=
  ⟨"非因日常生活需要处分夫妻共有财产和女方享有的家庭共有财产的份额，", "本分句依上下文确定的适用主体", "", "征得女方同意", .duty⟩
theorem rule_ca28d14acef3_14 (e : Evidence) :
    review check_ca28d14acef3_14 e = outcome check_ca28d14acef3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca28d14acef3_14.context = .yes ∧ e.party check_ca28d14acef3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca28d14acef3_14.action = .yes ∧ qualification check_ca28d14acef3_14 e = .yes :=
  review_iff check_ca28d14acef3_14 e
example : tests check_ca28d14acef3_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省宗教事务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185098c16b37db2
原文节选
第七条（节选）　禁止投资、承包经营宗教活动场所或者大型露天宗教造像，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01f12d90b26e_7 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "投资、承包经营宗教活动场所或者大型露天宗教造像", .ban⟩
theorem rule_01f12d90b26e_7 (e : Evidence) :
    review check_01f12d90b26e_7 e = outcome check_01f12d90b26e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_01f12d90b26e_7.context = .yes ∧ e.party check_01f12d90b26e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01f12d90b26e_7.action = .yes ∧ qualification check_01f12d90b26e_7 e = .yes :=
  review_iff check_01f12d90b26e_7 e
example : tests check_01f12d90b26e_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第二十四条（节选）　对已建成的，县级以上人民政府应当采取组织迁移、关闭、拆除等措施排除妨害，或者将学校迁移。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ad1ec645f7f7_24 : Rule :=
  ⟨"对已建成的", "县级以上人民政府", "", "采取组织迁移、关闭、拆除等措施排除妨害，或者将学校迁移", .duty⟩
theorem rule_ad1ec645f7f7_24 (e : Evidence) :
    review check_ad1ec645f7f7_24 e = outcome check_ad1ec645f7f7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad1ec645f7f7_24.context = .yes ∧ e.party check_ad1ec645f7f7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad1ec645f7f7_24.action = .yes ∧ qualification check_ad1ec645f7f7_24 e = .yes :=
  review_iff check_ad1ec645f7f7_24 e
example : tests check_ad1ec645f7f7_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第七条（节选）　未成年人的父母或者其他监护人及其他家庭成员应当注重家庭、家教、家风建设，树立和传承优良家风，倡导尊老爱幼、夫妻和睦、勤俭持家、亲子平等、邻里团结的家庭美德，共同构建文明、和睦的家庭关系，以身作则、言传身教，为未成年人健康成长营造良好的家庭环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_99cf8c9b3150_7 : Rule :=
  ⟨"未成年人的父母或者其他监护人及其他家庭成员", "本分句依上下文确定的适用主体", "", "注重家庭、家教、家风建设，树立和传承优良家风，倡导尊老爱幼、夫妻和睦、勤俭持家、亲子平等、邻里团结的家庭美德，共同构建文明、和睦的家庭关系，以身作则、言传身教，为未成年人健康成长营造良好的家庭环境", .duty⟩
theorem rule_99cf8c9b3150_7 (e : Evidence) :
    review check_99cf8c9b3150_7 e = outcome check_99cf8c9b3150_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_99cf8c9b3150_7.context = .yes ∧ e.party check_99cf8c9b3150_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99cf8c9b3150_7.action = .yes ∧ qualification check_99cf8c9b3150_7 e = .yes :=
  review_iff check_99cf8c9b3150_7 e
example : tests check_99cf8c9b3150_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第八条（节选）　未成年人的父母或者其他监护人应当针对不同年龄段未成年人的身心发展特点，从培养未成年人的家国情怀、道德和法治意识、科学探索精神及创新意识和能力、生活习惯和行为习惯、安全知识、劳动观念和能力等方面开展家庭教育，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_99cf8c9b3150_8 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "针对不同年龄段未成年人的身心发展特点，从培养未成年人的家国情怀、道德和法治意识、科学探索精神及创新意识和能力、生活习惯和行为习惯、安全知识、劳动观念和能力等方面开展家庭教育，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯", .duty⟩
theorem rule_99cf8c9b3150_8 (e : Evidence) :
    review check_99cf8c9b3150_8 e = outcome check_99cf8c9b3150_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_99cf8c9b3150_8.context = .yes ∧ e.party check_99cf8c9b3150_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99cf8c9b3150_8.action = .yes ∧ qualification check_99cf8c9b3150_8 e = .yes :=
  review_iff check_99cf8c9b3150_8 e
example : tests check_99cf8c9b3150_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当树立性别平等观念，引导未成年人树立正确的性别意识，开展适合不同年龄段未成年人特点的性教育，在家庭角色分工、家庭资源分配、教育机会提供等方面，为未成年人营造健康平等的成长环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_99cf8c9b3150_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "树立性别平等观念，引导未成年人树立正确的性别意识，开展适合不同年龄段未成年人特点的性教育，在家庭角色分工、家庭资源分配、教育机会提供等方面，为未成年人营造健康平等的成长环境", .duty⟩
theorem rule_99cf8c9b3150_12 (e : Evidence) :
    review check_99cf8c9b3150_12 e = outcome check_99cf8c9b3150_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_99cf8c9b3150_12.context = .yes ∧ e.party check_99cf8c9b3150_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99cf8c9b3150_12.action = .yes ∧ qualification check_99cf8c9b3150_12 e = .yes :=
  review_iff check_99cf8c9b3150_12 e
example : tests check_99cf8c9b3150_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第十三条（节选）　未成年人的父母或者其他监护人应当保障对未成年人的陪伴时间，通过共同参与互动游戏、亲子阅读、体育锻炼、劳动实践、志愿服务等活动，提高陪伴质量；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_99cf8c9b3150_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "保障对未成年人的陪伴时间，通过共同参与互动游戏、亲子阅读、体育锻炼、劳动实践、志愿服务等活动，提高陪伴质量", .duty⟩
theorem rule_99cf8c9b3150_13 (e : Evidence) :
    review check_99cf8c9b3150_13 e = outcome check_99cf8c9b3150_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_99cf8c9b3150_13.context = .yes ∧ e.party check_99cf8c9b3150_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99cf8c9b3150_13.action = .yes ∧ qualification check_99cf8c9b3150_13 e = .yes :=
  review_iff check_99cf8c9b3150_13 e
example : tests check_99cf8c9b3150_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第五条（节选）　教师应当忠诚于人民的教育事业，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bc78baa2e6bb_5 : Rule :=
  ⟨"教师", "本分句依上下文确定的适用主体", "", "忠诚于人民的教育事业", .duty⟩
theorem rule_bc78baa2e6bb_5 (e : Evidence) :
    review check_bc78baa2e6bb_5 e = outcome check_bc78baa2e6bb_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc78baa2e6bb_5.context = .yes ∧ e.party check_bc78baa2e6bb_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc78baa2e6bb_5.action = .yes ∧ qualification check_bc78baa2e6bb_5 e = .yes :=
  review_iff check_bc78baa2e6bb_5 e
example : tests check_bc78baa2e6bb_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第二十二条（节选）　残疾人凭残疾人证可以免费进入博物馆、纪念馆、科技馆、美术馆、展览馆、体育场（馆）、文化馆（室、中心）、科技活动中心、公园、动物园、植物园等公共场所以及旅游景区（点）。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_557cbf929148_22 : Rule :=
  ⟨"残疾人凭残疾人证", "本分句依上下文确定的适用主体", "", "免费进入博物馆、纪念馆、科技馆、美术馆、展览馆、体育场（馆）、文化馆（室、中心）、科技活动中心、公园、动物园、植物园等公共场所以及旅游景区（点）", .choice⟩
theorem rule_557cbf929148_22 (e : Evidence) :
    review check_557cbf929148_22 e = outcome check_557cbf929148_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_557cbf929148_22.context = .yes ∧ e.party check_557cbf929148_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_557cbf929148_22.action = .yes ∧ qualification check_557cbf929148_22 e = .yes :=
  review_iff check_557cbf929148_22 e
example : tests check_557cbf929148_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第三十条（节选）　消费者要求解决消费者权益争议，应当提供实物、购货凭证、服务单据或者能够证明该商品或者服务提供者的其他证据。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f748abf5ed92_30 : Rule :=
  ⟨"消费者要求解决消费者权益争议，", "本分句依上下文确定的适用主体", "", "提供实物、购货凭证、服务单据或者能够证明该商品或者服务提供者的其他证据", .duty⟩
theorem rule_f748abf5ed92_30 (e : Evidence) :
    review check_f748abf5ed92_30 e = outcome check_f748abf5ed92_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f748abf5ed92_30.context = .yes ∧ e.party check_f748abf5ed92_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f748abf5ed92_30.action = .yes ∧ qualification check_f748abf5ed92_30 e = .yes :=
  review_iff check_f748abf5ed92_30 e
example : tests check_f748abf5ed92_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第十八条（节选）　禁止销售伤残、带病、畸形的水生动物亲体和苗种，以及不符合国家和本省规定的渔药、饵料、饲料、添加剂和化学药品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e1f08581592_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "销售伤残、带病、畸形的水生动物亲体和苗种，以及不符合国家和本省规定的渔药、饵料、饲料、添加剂和化学药品", .ban⟩
theorem rule_0e1f08581592_18 (e : Evidence) :
    review check_0e1f08581592_18 e = outcome check_0e1f08581592_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e1f08581592_18.context = .yes ∧ e.party check_0e1f08581592_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e1f08581592_18.action = .yes ∧ qualification check_0e1f08581592_18 e = .yes :=
  review_iff check_0e1f08581592_18 e
example : tests check_0e1f08581592_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第十二条（节选）　列入省少数民族文化保护名录的传统工艺、制作技艺以及其他技艺，符合保密条件的，由省人民政府文化、民族与保密部门共同确定密级后，依法实施保密管理，其传播、传授和转让应当依照法律、法规规定的方式进行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a301548b3d4d_12 : Rule :=
  ⟨"列入省少数民族文化保护名录的传统工艺、制作技艺以及其他技艺，符合保密条件的，由省人民政府文化、民族与保密部门共同确定密级后，依法实施保密管理，其传播、传授和转让", "本分句依上下文确定的适用主体", "", "依照法律、法规规定的方式进行", .duty⟩
theorem rule_a301548b3d4d_12 (e : Evidence) :
    review check_a301548b3d4d_12 e = outcome check_a301548b3d4d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a301548b3d4d_12.context = .yes ∧ e.party check_a301548b3d4d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a301548b3d4d_12.action = .yes ∧ qualification check_a301548b3d4d_12 e = .yes :=
  review_iff check_a301548b3d4d_12 e
example : tests check_a301548b3d4d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第八条（节选）　学校采集学生个人信息及其家庭信息，应当告知学生及其家长，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_211c1696d7b9_8 : Rule :=
  ⟨"学校采集学生个人信息及其家庭信息，", "本分句依上下文确定的适用主体", "", "告知学生及其家长", .duty⟩
theorem rule_211c1696d7b9_8 (e : Evidence) :
    review check_211c1696d7b9_8 e = outcome check_211c1696d7b9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_211c1696d7b9_8.context = .yes ∧ e.party check_211c1696d7b9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_211c1696d7b9_8.action = .yes ∧ qualification check_211c1696d7b9_8 e = .yes :=
  review_iff check_211c1696d7b9_8 e
example : tests check_211c1696d7b9_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第五条（节选）　省人民政府应当依托省政务信息资源共享交换平台和省政务大数据公共服务平台，组织生态环境、公安、交通运输、市场监督管理等有关主管部门，建立包含机动车基础数据，机动车排放检验、监督抽测、超标处罚、维修治理以及二手机动车交易流通等信息的综合管理系统及数据库，实现资源整合、信息共享、实时更新。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_020c32d3a2f5_5 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府", "", "依托省政务信息资源共享交换平台和省政务大数据公共服务平台，组织生态环境、公安、交通运输、市场监督管理等有关主管部门，建立包含机动车基础数据，机动车排放检验、监督抽测、超标处罚、维修治理以及二手机动车交易流通等信息的综合管理系统及数据库，实现资源整合、信息共享、实时更新", .duty⟩
theorem rule_020c32d3a2f5_5 (e : Evidence) :
    review check_020c32d3a2f5_5 e = outcome check_020c32d3a2f5_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_020c32d3a2f5_5.context = .yes ∧ e.party check_020c32d3a2f5_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_020c32d3a2f5_5.action = .yes ∧ qualification check_020c32d3a2f5_5 e = .yes :=
  review_iff check_020c32d3a2f5_5 e
example : tests check_020c32d3a2f5_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第二十六条（节选）　学生监护人之间互助提供托管，且托管学生人数在五人以下的，不适用本规定，但受托学生监护人应当与委托学生监护人之间明确各自权利、义务和责任，履行安全、卫生等管理责任，确保托管学生安全。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_07ca87ca45ce_26 : Rule :=
  ⟨"学生监护人之间互助提供托管，且托管学生人数在五人以下的，不适用本规定，但受托学生监护人", "本分句依上下文确定的适用主体", "", "与委托学生监护人之间明确各自权利、义务和责任，履行安全、卫生等管理责任，确保托管学生安全", .duty⟩
theorem rule_07ca87ca45ce_26 (e : Evidence) :
    review check_07ca87ca45ce_26 e = outcome check_07ca87ca45ce_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_07ca87ca45ce_26.context = .yes ∧ e.party check_07ca87ca45ce_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07ca87ca45ce_26.action = .yes ∧ qualification check_07ca87ca45ce_26 e = .yes :=
  review_iff check_07ca87ca45ce_26 e
example : tests check_07ca87ca45ce_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第十八条（节选）　禁止利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_92329498e39f_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物", .ban⟩
theorem rule_92329498e39f_18 (e : Evidence) :
    review check_92329498e39f_18 e = outcome check_92329498e39f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_92329498e39f_18.context = .yes ∧ e.party check_92329498e39f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92329498e39f_18.action = .yes ∧ qualification check_92329498e39f_18 e = .yes :=
  review_iff check_92329498e39f_18 e
example : tests check_92329498e39f_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第四十条（节选）　依照本规定由海洋行政主管部门行使的行政处罚权，海洋行政主管部门可以委托其所属的海洋监察机构行使。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cf28889c0d39_40 : Rule :=
  ⟨"依照本规定由海洋行政主管部门行使的行政处罚权", "海洋行政主管部门", "", "委托其所属的海洋监察机构行使", .choice⟩
theorem rule_cf28889c0d39_40 (e : Evidence) :
    review check_cf28889c0d39_40 e = outcome check_cf28889c0d39_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf28889c0d39_40.context = .yes ∧ e.party check_cf28889c0d39_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf28889c0d39_40.action = .yes ∧ qualification check_cf28889c0d39_40 e = .yes :=
  review_iff check_cf28889c0d39_40 e
example : tests check_cf28889c0d39_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第十三条（节选）　禁止网络交易平台、商品交易市场等交易场所，为违法出售、购买、利用珊瑚礁、砗磲及其制品提供交易服务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d6b24cae87af_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "网络交易平台、商品交易市场等交易场所，为违法出售、购买、利用珊瑚礁、砗磲及其制品提供交易服务", .ban⟩
theorem rule_d6b24cae87af_13 (e : Evidence) :
    review check_d6b24cae87af_13 e = outcome check_d6b24cae87af_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6b24cae87af_13.context = .yes ∧ e.party check_d6b24cae87af_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6b24cae87af_13.action = .yes ∧ qualification check_d6b24cae87af_13 e = .yes :=
  review_iff check_d6b24cae87af_13 e
example : tests check_d6b24cae87af_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第九条（节选）　各级人民政府和各部门、各单位必须建立社会治安综合治理的领导责任制，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_87004d71769d_9 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府和各部门、各单位", "", "建立社会治安综合治理的领导责任制", .duty⟩
theorem rule_87004d71769d_9 (e : Evidence) :
    review check_87004d71769d_9 e = outcome check_87004d71769d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_87004d71769d_9.context = .yes ∧ e.party check_87004d71769d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87004d71769d_9.action = .yes ∧ qualification check_87004d71769d_9 e = .yes :=
  review_iff check_87004d71769d_9 e
example : tests check_87004d71769d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第十七条（节选）　不得降低其待遇和单方变更或解除与其签订的劳动合同。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c4ae13643224_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "降低其待遇和单方变更或解除与其签订的劳动合同", .ban⟩
theorem rule_c4ae13643224_17 (e : Evidence) :
    review check_c4ae13643224_17 e = outcome check_c4ae13643224_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4ae13643224_17.context = .yes ∧ e.party check_c4ae13643224_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4ae13643224_17.action = .yes ∧ qualification check_c4ae13643224_17 e = .yes :=
  review_iff check_c4ae13643224_17 e
example : tests check_c4ae13643224_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
