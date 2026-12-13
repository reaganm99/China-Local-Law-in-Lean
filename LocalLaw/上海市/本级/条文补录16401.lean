import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第二十一条（节选）　产品标识的印制者在承印、制作产品标识时，应当查验有关证明，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2515c7d45b79_21 : Rule :=
  ⟨"产品标识的印制者在承印、制作产品标识时，", "本分句依上下文确定的适用主体", "", "查验有关证明", .duty⟩
theorem rule_2515c7d45b79_21 (e : Evidence) :
    review check_2515c7d45b79_21 e = outcome check_2515c7d45b79_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2515c7d45b79_21.context = .yes ∧ e.party check_2515c7d45b79_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2515c7d45b79_21.action = .yes ∧ qualification check_2515c7d45b79_21 e = .yes :=
  review_iff check_2515c7d45b79_21 e
example : tests check_2515c7d45b79_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第十九条（节选）　禁止任何机构和个人开展非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠手术。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_638d23623fa4_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何机构和个人开展非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠手术", .ban⟩
theorem rule_638d23623fa4_19 (e : Evidence) :
    review check_638d23623fa4_19 e = outcome check_638d23623fa4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_638d23623fa4_19.context = .yes ∧ e.party check_638d23623fa4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_638d23623fa4_19.action = .yes ∧ qualification check_638d23623fa4_19 e = .yes :=
  review_iff check_638d23623fa4_19 e
example : tests check_638d23623fa4_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第二十条（节选）　市人大常委会决定任命或者任命的本条例第四条第二项、第三项、第四项，第五条第一款第二项、第三项，第六条第二项，第七条第二项、第三项、第四项、第五项、第六项，第八条第二项、第三项，第九条，第十条的人员，根据《上海市实施宪法宣誓制度办法》，在就职时应当公开进行宪法宣誓。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01c31fa0278a_20 : Rule :=
  ⟨"市人大常委会决定任命或者任命的本条例第四条第二项、第三项、第四项，第五条第一款第二项、第三项，第六条第二项，第七条第二项、第三项、第四项、第五项、第六项，第八条第二项、第三项，第九条，第十条的人员，根据《上海市实施宪法宣誓制度办法》，在就职时", "本分句依上下文确定的适用主体", "", "公开进行宪法宣誓", .duty⟩
theorem rule_01c31fa0278a_20 (e : Evidence) :
    review check_01c31fa0278a_20 e = outcome check_01c31fa0278a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_01c31fa0278a_20.context = .yes ∧ e.party check_01c31fa0278a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01c31fa0278a_20.action = .yes ∧ qualification check_01c31fa0278a_20 e = .yes :=
  review_iff check_01c31fa0278a_20 e
example : tests check_01c31fa0278a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第二十一条（节选）　市人民政府、市监察委员会、市高级人民法院、市人民检察院备案审查工作机构对市人大常委会工作机构移送的审查建议，应当依法办理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5b5b877011dc_21 : Rule :=
  ⟨"市人民政府、市监察委员会、市高级人民法院、市人民检察院备案审查工作机构对市人大常委会工作机构移送的审查建议，", "本分句依上下文确定的适用主体", "", "依法办理", .duty⟩
theorem rule_5b5b877011dc_21 (e : Evidence) :
    review check_5b5b877011dc_21 e = outcome check_5b5b877011dc_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b5b877011dc_21.context = .yes ∧ e.party check_5b5b877011dc_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b5b877011dc_21.action = .yes ∧ qualification check_5b5b877011dc_21 e = .yes :=
  review_iff check_5b5b877011dc_21 e
example : tests check_5b5b877011dc_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第三十九条（节选）　本条例第三十六条、第三十七条、第三十八条规定的行政处罚，市水务局可以书面委托市水务执法总队实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_40a5d7374c2c_39 : Rule :=
  ⟨"本条例第三十六条、第三十七条、第三十八条规定的行政处罚，市水务局", "本分句依上下文确定的适用主体", "", "书面委托市水务执法总队实施", .choice⟩
theorem rule_40a5d7374c2c_39 (e : Evidence) :
    review check_40a5d7374c2c_39 e = outcome check_40a5d7374c2c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_40a5d7374c2c_39.context = .yes ∧ e.party check_40a5d7374c2c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40a5d7374c2c_39.action = .yes ∧ qualification check_40a5d7374c2c_39 e = .yes :=
  review_iff check_40a5d7374c2c_39 e
example : tests check_40a5d7374c2c_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第三条（节选）　示范区建设应当践行新发展理念，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5179785fa92b_3 : Rule :=
  ⟨"本条适用范围与共同条件", "示范区建设", "", "践行新发展理念", .duty⟩
theorem rule_5179785fa92b_3 (e : Evidence) :
    review check_5179785fa92b_3 e = outcome check_5179785fa92b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5179785fa92b_3.context = .yes ∧ e.party check_5179785fa92b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5179785fa92b_3.action = .yes ∧ qualification check_5179785fa92b_3 e = .yes :=
  review_iff check_5179785fa92b_3 e
example : tests check_5179785fa92b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第三十七条（节选）　禁止在公路及公路用地范围内摆摊设点、堆放物品、倾倒垃圾、设置障碍、挖沟引水、打场晒粮、种植作物、放养牲畜、采石、取土、采空作业、焚烧物品、利用公路边沟排放污物、堵塞公路排水沟渠、填埋公路边沟或者进行其他损坏、污染公路和影响公路畅通的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a738fb39af4d_37 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在公路及公路用地范围内摆摊设点、堆放物品、倾倒垃圾、设置障碍、挖沟引水、打场晒粮、种植作物、放养牲畜、采石、取土、采空作业、焚烧物品、利用公路边沟排放污物、堵塞公路排水沟渠、填埋公路边沟或者进行其他损坏、污染公路和影响公路畅通的活动", .ban⟩
theorem rule_a738fb39af4d_37 (e : Evidence) :
    review check_a738fb39af4d_37 e = outcome check_a738fb39af4d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_a738fb39af4d_37.context = .yes ∧ e.party check_a738fb39af4d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a738fb39af4d_37.action = .yes ∧ qualification check_a738fb39af4d_37 e = .yes :=
  review_iff check_a738fb39af4d_37 e
example : tests check_a738fb39af4d_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第三十一条（节选）　养老机构应当合理设置服务区域和床位数量，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_47edc0560861_31 : Rule :=
  ⟨"本条适用范围与共同条件", "养老机构", "", "合理设置服务区域和床位数量", .duty⟩
theorem rule_47edc0560861_31 (e : Evidence) :
    review check_47edc0560861_31 e = outcome check_47edc0560861_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_47edc0560861_31.context = .yes ∧ e.party check_47edc0560861_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47edc0560861_31.action = .yes ∧ qualification check_47edc0560861_31 e = .yes :=
  review_iff check_47edc0560861_31 e
example : tests check_47edc0560861_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第十七条（节选）　经公示及听证的格式条款，不排除提供方因格式条款损害消费者权益应当承担的民事责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c6cf1b4271b6_17 : Rule :=
  ⟨"经公示及听证的格式条款，不排除提供方因格式条款损害消费者权益", "本分句依上下文确定的适用主体", "", "承担的民事责任", .duty⟩
theorem rule_c6cf1b4271b6_17 (e : Evidence) :
    review check_c6cf1b4271b6_17 e = outcome check_c6cf1b4271b6_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6cf1b4271b6_17.context = .yes ∧ e.party check_c6cf1b4271b6_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6cf1b4271b6_17.action = .yes ∧ qualification check_c6cf1b4271b6_17 e = .yes :=
  review_iff check_c6cf1b4271b6_17 e
example : tests check_c6cf1b4271b6_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第六十一条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域内，贮存、加工、制造或者使用产生强烈异味、恶臭气体的物质。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8cf39f0bccc5_61 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在人口集中地区和其他依法需要特殊保护的区域内，贮存、加工、制造或者使用产生强烈异味、恶臭气体的物质", .ban⟩
theorem rule_8cf39f0bccc5_61 (e : Evidence) :
    review check_8cf39f0bccc5_61 e = outcome check_8cf39f0bccc5_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cf39f0bccc5_61.context = .yes ∧ e.party check_8cf39f0bccc5_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cf39f0bccc5_61.action = .yes ∧ qualification check_8cf39f0bccc5_61 e = .yes :=
  review_iff check_8cf39f0bccc5_61 e
example : tests check_8cf39f0bccc5_61 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第十九条（节选）　对于有关妇女权益保障工作的批评或者合理可行的建议，有关部门应当听取和采纳；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60170d42a2fb_19 : Rule :=
  ⟨"对于有关妇女权益保障工作的批评或者合理可行的建议", "有关部门", "", "听取和采纳", .duty⟩
theorem rule_60170d42a2fb_19 (e : Evidence) :
    review check_60170d42a2fb_19 e = outcome check_60170d42a2fb_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_60170d42a2fb_19.context = .yes ∧ e.party check_60170d42a2fb_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60170d42a2fb_19.action = .yes ∧ qualification check_60170d42a2fb_19 e = .yes :=
  review_iff check_60170d42a2fb_19 e
example : tests check_60170d42a2fb_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第十九条（节选）　未经法定程序，任何组织和个人不得擅自改变学前教育与托育服务设施建设用地用途或者设施使用性质，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c1af9d7fab8a_19 : Rule :=
  ⟨"未经法定程序", "任何组织和个人", "", "擅自改变学前教育与托育服务设施建设用地用途或者设施使用性质", .ban⟩
theorem rule_c1af9d7fab8a_19 (e : Evidence) :
    review check_c1af9d7fab8a_19 e = outcome check_c1af9d7fab8a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1af9d7fab8a_19.context = .yes ∧ e.party check_c1af9d7fab8a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1af9d7fab8a_19.action = .yes ∧ qualification check_c1af9d7fab8a_19 e = .yes :=
  review_iff check_c1af9d7fab8a_19 e
example : tests check_c1af9d7fab8a_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第二十四条（节选）　在宗教活动场所内设立商业服务网点、举办陈列展览、拍摄电影电视片和开展其他活动，不得妨碍正常的宗教活动，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d24e8c610dab_24 : Rule :=
  ⟨"在宗教活动场所内设立商业服务网点、举办陈列展览、拍摄电影电视片和开展其他活动，", "本分句依上下文确定的适用主体", "", "妨碍正常的宗教活动", .ban⟩
theorem rule_d24e8c610dab_24 (e : Evidence) :
    review check_d24e8c610dab_24 e = outcome check_d24e8c610dab_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d24e8c610dab_24.context = .yes ∧ e.party check_d24e8c610dab_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d24e8c610dab_24.action = .yes ∧ qualification check_d24e8c610dab_24 e = .yes :=
  review_iff check_d24e8c610dab_24 e
example : tests check_d24e8c610dab_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第四十六条（节选）　禁止投资、承包经营宗教活动场所或者大型露天宗教造像，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d24e8c610dab_46 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "投资、承包经营宗教活动场所或者大型露天宗教造像", .ban⟩
theorem rule_d24e8c610dab_46 (e : Evidence) :
    review check_d24e8c610dab_46 e = outcome check_d24e8c610dab_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_d24e8c610dab_46.context = .yes ∧ e.party check_d24e8c610dab_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d24e8c610dab_46.action = .yes ∧ qualification check_d24e8c610dab_46 e = .yes :=
  review_iff check_d24e8c610dab_46 e
example : tests check_d24e8c610dab_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第十六条（节选）　对已经接受九年义务教育但未能达到初中毕业文化程度的学生，区教育行政部门应当继续为其提供相关的文化教育或者会同区人力资源社会保障部门为其提供相关的职业技能培训，直至其达到法定劳动年龄。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3cfef4b3db1f_16 : Rule :=
  ⟨"对已经接受九年义务教育但未能达到初中毕业文化程度的学生", "区教育行政部门", "", "继续为其提供相关的文化教育或者会同区人力资源社会保障部门为其提供相关的职业技能培训，直至其达到法定劳动年龄", .duty⟩
theorem rule_3cfef4b3db1f_16 (e : Evidence) :
    review check_3cfef4b3db1f_16 e = outcome check_3cfef4b3db1f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cfef4b3db1f_16.context = .yes ∧ e.party check_3cfef4b3db1f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cfef4b3db1f_16.action = .yes ∧ qualification check_3cfef4b3db1f_16 e = .yes :=
  review_iff check_3cfef4b3db1f_16 e
example : tests check_3cfef4b3db1f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第十七条（节选）　学校应当建立健全与家长的联系制度，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3cfef4b3db1f_17 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "建立健全与家长的联系制度", .duty⟩
theorem rule_3cfef4b3db1f_17 (e : Evidence) :
    review check_3cfef4b3db1f_17 e = outcome check_3cfef4b3db1f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cfef4b3db1f_17.context = .yes ∧ e.party check_3cfef4b3db1f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cfef4b3db1f_17.action = .yes ∧ qualification check_3cfef4b3db1f_17 e = .yes :=
  review_iff check_3cfef4b3db1f_17 e
example : tests check_3cfef4b3db1f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第二十条（节选）　归侨、侨眷的侨汇收入，受法律保护，任何单位或者个人不得侵吞、冒领、截留和克扣，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ddbce27c6e02_20 : Rule :=
  ⟨"归侨、侨眷的侨汇收入，受法律保护", "任何单位或者个人", "", "侵吞、冒领、截留和克扣", .ban⟩
theorem rule_ddbce27c6e02_20 (e : Evidence) :
    review check_ddbce27c6e02_20 e = outcome check_ddbce27c6e02_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ddbce27c6e02_20.context = .yes ∧ e.party check_ddbce27c6e02_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ddbce27c6e02_20.action = .yes ∧ qualification check_ddbce27c6e02_20 e = .yes :=
  review_iff check_ddbce27c6e02_20 e
example : tests check_ddbce27c6e02_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第二十四条（节选）　获悉突发事件信息的行政机关，除国家另有规定的外，应当逐级进行突发事件信息的报告，并做好相关单位的信息通报；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_65cd11a7a5ee_24 : Rule :=
  ⟨"获悉突发事件信息的行政机关，除国家另有规定的外，", "本分句依上下文确定的适用主体", "", "逐级进行突发事件信息的报告，并做好相关单位的信息通报", .duty⟩
theorem rule_65cd11a7a5ee_24 (e : Evidence) :
    review check_65cd11a7a5ee_24 e = outcome check_65cd11a7a5ee_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_65cd11a7a5ee_24.context = .yes ∧ e.party check_65cd11a7a5ee_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65cd11a7a5ee_24.action = .yes ∧ qualification check_65cd11a7a5ee_24 e = .yes :=
  review_iff check_65cd11a7a5ee_24 e
example : tests check_65cd11a7a5ee_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第二十八条（节选）　禁止任何组织或者个人假借慈善名义或者假冒慈善组织开展募捐活动，骗取财产。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c72788648042_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何组织或者个人假借慈善名义或者假冒慈善组织开展募捐活动，骗取财产", .ban⟩
theorem rule_c72788648042_28 (e : Evidence) :
    review check_c72788648042_28 e = outcome check_c72788648042_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72788648042_28.context = .yes ∧ e.party check_c72788648042_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72788648042_28.action = .yes ∧ qualification check_c72788648042_28 e = .yes :=
  review_iff check_c72788648042_28 e
example : tests check_c72788648042_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第二十条（节选）　区、县文物行政管理部门应当将本行政区域内不可移动文物的保护要求书面告知不可移动文物的所有人、使用人、相关的物业管理单位，明确其保护义务以及相应的法律责任；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_016c7267f7f9_20 : Rule :=
  ⟨"本条适用范围与共同条件", "区、县文物行政管理部门", "", "将本行政区域内不可移动文物的保护要求书面告知不可移动文物的所有人、使用人、相关的物业管理单位，明确其保护义务以及相应的法律责任", .duty⟩
theorem rule_016c7267f7f9_20 (e : Evidence) :
    review check_016c7267f7f9_20 e = outcome check_016c7267f7f9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_016c7267f7f9_20.context = .yes ∧ e.party check_016c7267f7f9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_016c7267f7f9_20.action = .yes ∧ qualification check_016c7267f7f9_20 e = .yes :=
  review_iff check_016c7267f7f9_20 e
example : tests check_016c7267f7f9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第七十一条（节选）　旅游经营者有本条例第六十六条、第六十七条、第六十八条、第六十九条、第七十条规定情形的，除依照法律、法规规定予以处罚外，处罚机关应当将违法旅游经营者的行政处罚信息记入信用档案，通过企业信用信息公示系统向社会公布，归集到市公共信用信息服务平台。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e522a675232f_71 : Rule :=
  ⟨"旅游经营者有本条例第六十六条、第六十七条、第六十八条、第六十九条、第七十条规定情形的，除依照法律、法规规定予以处罚外", "处罚机关", "", "将违法旅游经营者的行政处罚信息记入信用档案，通过企业信用信息公示系统向社会公布，归集到市公共信用信息服务平台", .duty⟩
theorem rule_e522a675232f_71 (e : Evidence) :
    review check_e522a675232f_71 e = outcome check_e522a675232f_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_e522a675232f_71.context = .yes ∧ e.party check_e522a675232f_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e522a675232f_71.action = .yes ∧ qualification check_e522a675232f_71 e = .yes :=
  review_iff check_e522a675232f_71 e
example : tests check_e522a675232f_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当树立正确的家庭教育理念，自觉学习家庭教育知识，掌握科学的家庭教育方法，提高家庭教育能力，营造良好的家庭环境，以健康的思想、良好的言行和适宜的方法，教育、影响和保护未成年人。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c997d5bb5253_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "树立正确的家庭教育理念，自觉学习家庭教育知识，掌握科学的家庭教育方法，提高家庭教育能力，营造良好的家庭环境，以健康的思想、良好的言行和适宜的方法，教育、影响和保护未成年人", .duty⟩
theorem rule_c997d5bb5253_12 (e : Evidence) :
    review check_c997d5bb5253_12 e = outcome check_c997d5bb5253_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_12.context = .yes ∧ e.party check_c997d5bb5253_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_12.action = .yes ∧ qualification check_c997d5bb5253_12 e = .yes :=
  review_iff check_c997d5bb5253_12 e
example : tests check_c997d5bb5253_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第十五条（节选）　未成年人的父母或者其他监护人应当提高对未成年人的户外安全保护意识，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c997d5bb5253_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "提高对未成年人的户外安全保护意识", .duty⟩
theorem rule_c997d5bb5253_15 (e : Evidence) :
    review check_c997d5bb5253_15 e = outcome check_c997d5bb5253_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_15.context = .yes ∧ e.party check_c997d5bb5253_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_15.action = .yes ∧ qualification check_c997d5bb5253_15 e = .yes :=
  review_iff check_c997d5bb5253_15 e
example : tests check_c997d5bb5253_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第二十条（节选）　准备结婚的男女双方应当暂缓结婚。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_014077948906_20 : Rule :=
  ⟨"准备结婚的男女双方", "本分句依上下文确定的适用主体", "", "暂缓结婚", .duty⟩
theorem rule_014077948906_20 (e : Evidence) :
    review check_014077948906_20 e = outcome check_014077948906_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_014077948906_20.context = .yes ∧ e.party check_014077948906_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_014077948906_20.action = .yes ∧ qualification check_014077948906_20 e = .yes :=
  review_iff check_014077948906_20 e
example : tests check_014077948906_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第三十条（节选）　进入机场候机楼区域营业的出租汽车应当服从统一调度，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a263785f8cf4_30 : Rule :=
  ⟨"进入机场候机楼区域营业的出租汽车", "本分句依上下文确定的适用主体", "", "服从统一调度", .duty⟩
theorem rule_a263785f8cf4_30 (e : Evidence) :
    review check_a263785f8cf4_30 e = outcome check_a263785f8cf4_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a263785f8cf4_30.context = .yes ∧ e.party check_a263785f8cf4_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a263785f8cf4_30.action = .yes ∧ qualification check_a263785f8cf4_30 e = .yes :=
  review_iff check_a263785f8cf4_30 e
example : tests check_a263785f8cf4_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第六十二条（节选）　禁止在中心城区或者其他居民集中区域设立商用辐照装置、γ探伤源库。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5065a928fc91_62 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在中心城区或者其他居民集中区域设立商用辐照装置、γ探伤源库", .ban⟩
theorem rule_5065a928fc91_62 (e : Evidence) :
    review check_5065a928fc91_62 e = outcome check_5065a928fc91_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_5065a928fc91_62.context = .yes ∧ e.party check_5065a928fc91_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5065a928fc91_62.action = .yes ∧ qualification check_5065a928fc91_62 e = .yes :=
  review_iff check_5065a928fc91_62 e
example : tests check_5065a928fc91_62 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第十三条（节选）　人民法院、人民检察院、公安机关、国家安全机关、司法行政机关以及其他履行执法职责的机关，应当依法充分发挥在社会治安综合治理中的职能作用，及时查办审理刑事、治安和其他案件，惩治违法犯罪，维护社会治安。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b665fd80fd95_13 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、国家安全机关、司法行政机关以及其他履行执法职责的机关，", "本分句依上下文确定的适用主体", "", "依法充分发挥在社会治安综合治理中的职能作用，及时查办审理刑事、治安和其他案件，惩治违法犯罪，维护社会治安", .duty⟩
theorem rule_b665fd80fd95_13 (e : Evidence) :
    review check_b665fd80fd95_13 e = outcome check_b665fd80fd95_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b665fd80fd95_13.context = .yes ∧ e.party check_b665fd80fd95_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b665fd80fd95_13.action = .yes ∧ qualification check_b665fd80fd95_13 e = .yes :=
  review_iff check_b665fd80fd95_13 e
example : tests check_b665fd80fd95_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第二十九条（节选）　禁止擅自砍伐树木。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_56ed3d6c96c9_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "擅自砍伐树木", .ban⟩
theorem rule_56ed3d6c96c9_29 (e : Evidence) :
    review check_56ed3d6c96c9_29 e = outcome check_56ed3d6c96c9_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_56ed3d6c96c9_29.context = .yes ∧ e.party check_56ed3d6c96c9_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56ed3d6c96c9_29.action = .yes ∧ qualification check_56ed3d6c96c9_29 e = .yes :=
  review_iff check_56ed3d6c96c9_29 e
example : tests check_56ed3d6c96c9_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第二十五条（节选）　禁止食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60f84f94d5f0_25 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物", .ban⟩
theorem rule_60f84f94d5f0_25 (e : Evidence) :
    review check_60f84f94d5f0_25 e = outcome check_60f84f94d5f0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_60f84f94d5f0_25.context = .yes ∧ e.party check_60f84f94d5f0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60f84f94d5f0_25.action = .yes ∧ qualification check_60f84f94d5f0_25 e = .yes :=
  review_iff check_60f84f94d5f0_25 e
example : tests check_60f84f94d5f0_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第二十一条（节选）　禁止驾驶拼装、加装、改装的非机动车上道路行驶。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6ce655c35f24_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "驾驶拼装、加装、改装的非机动车上道路行驶", .ban⟩
theorem rule_6ce655c35f24_21 (e : Evidence) :
    review check_6ce655c35f24_21 e = outcome check_6ce655c35f24_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ce655c35f24_21.context = .yes ∧ e.party check_6ce655c35f24_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ce655c35f24_21.action = .yes ∧ qualification check_6ce655c35f24_21 e = .yes :=
  review_iff check_6ce655c35f24_21 e
example : tests check_6ce655c35f24_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第二十一条（节选）　对非物质文化遗产代表性项目实行生产性保护，应当保持非物质文化遗产的真实性、整体性和传承性，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_866ab8169fa6_21 : Rule :=
  ⟨"对非物质文化遗产代表性项目实行生产性保护，", "本分句依上下文确定的适用主体", "", "保持非物质文化遗产的真实性、整体性和传承性", .duty⟩
theorem rule_866ab8169fa6_21 (e : Evidence) :
    review check_866ab8169fa6_21 e = outcome check_866ab8169fa6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_866ab8169fa6_21.context = .yes ∧ e.party check_866ab8169fa6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_866ab8169fa6_21.action = .yes ∧ qualification check_866ab8169fa6_21 e = .yes :=
  review_iff check_866ab8169fa6_21 e
example : tests check_866ab8169fa6_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第五十二条（节选）　上市销售的其他食用农产品应当按照规定附具承诺达标合格证、检测合格证明。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aabc3adf7d85_52 : Rule :=
  ⟨"本条适用范围与共同条件", "上市销售的其他食用农产品", "", "按照规定附具承诺达标合格证、检测合格证明", .duty⟩
theorem rule_aabc3adf7d85_52 (e : Evidence) :
    review check_aabc3adf7d85_52 e = outcome check_aabc3adf7d85_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_aabc3adf7d85_52.context = .yes ∧ e.party check_aabc3adf7d85_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aabc3adf7d85_52.action = .yes ∧ qualification check_aabc3adf7d85_52 e = .yes :=
  review_iff check_aabc3adf7d85_52 e
example : tests check_aabc3adf7d85_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第十九条（节选）　青草沙饮用水水源、陈行饮用水水源、崇明东风西沙饮用水水源一级保护区内，禁止船舶航行。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7cffcf441d6c_19 : Rule :=
  ⟨"青草沙饮用水水源、陈行饮用水水源、崇明东风西沙饮用水水源一级保护区内，", "本分句依上下文确定的适用主体", "", "船舶航行", .ban⟩
theorem rule_7cffcf441d6c_19 (e : Evidence) :
    review check_7cffcf441d6c_19 e = outcome check_7cffcf441d6c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cffcf441d6c_19.context = .yes ∧ e.party check_7cffcf441d6c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cffcf441d6c_19.action = .yes ∧ qualification check_7cffcf441d6c_19 e = .yes :=
  review_iff check_7cffcf441d6c_19 e
example : tests check_7cffcf441d6c_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
