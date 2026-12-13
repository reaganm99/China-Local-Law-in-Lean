import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第二十条（节选）　有关专门委员会或者工作委员会对拟提请常务委员会审议的法规案，应当就立法的必要性、可行性和合法性，以及立法的条件是否成熟、立法的内容是否科学合理，提出意见，向主任会议报告。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f6f074ff7291_20 : Rule :=
  ⟨"有关专门委员会或者工作委员会对拟提请常务委员会审议的法规案，", "本分句依上下文确定的适用主体", "", "就立法的必要性、可行性和合法性，以及立法的条件是否成熟、立法的内容是否科学合理，提出意见，向主任会议报告", .duty⟩
theorem rule_f6f074ff7291_20 (e : Evidence) :
    review check_f6f074ff7291_20 e = outcome check_f6f074ff7291_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6f074ff7291_20.context = .yes ∧ e.party check_f6f074ff7291_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6f074ff7291_20.action = .yes ∧ qualification check_f6f074ff7291_20 e = .yes :=
  review_iff check_f6f074ff7291_20 e
example : tests check_f6f074ff7291_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第十三条（节选）　省人大常委会听取和审议重大事项报告前,主任会议可以组织省人大常委会组成人员和本级人民代表大会代表,对有关工作进行视察或者专题调查研究;
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5e3c62c7c5ba_13 : Rule :=
  ⟨"本条适用范围与共同条件", "省人大常委会听取和审议重大事项报告前,主任会议", "", "组织省人大常委会组成人员和本级人民代表大会代表,对有关工作进行视察或者专题调查研究", .choice⟩
theorem rule_5e3c62c7c5ba_13 (e : Evidence) :
    review check_5e3c62c7c5ba_13 e = outcome check_5e3c62c7c5ba_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e3c62c7c5ba_13.context = .yes ∧ e.party check_5e3c62c7c5ba_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e3c62c7c5ba_13.action = .yes ∧ qualification check_5e3c62c7c5ba_13 e = .yes :=
  review_iff check_5e3c62c7c5ba_13 e
example : tests check_5e3c62c7c5ba_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第四十八条（节选）　确需企业提出申请的支持政策，应当简化申报手续，实现一次申报、快速兑现。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7582db11e014_48 : Rule :=
  ⟨"确需企业提出申请的支持政策，", "本分句依上下文确定的适用主体", "", "简化申报手续，实现一次申报、快速兑现", .duty⟩
theorem rule_7582db11e014_48 (e : Evidence) :
    review check_7582db11e014_48 e = outcome check_7582db11e014_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_7582db11e014_48.context = .yes ∧ e.party check_7582db11e014_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7582db11e014_48.action = .yes ∧ qualification check_7582db11e014_48 e = .yes :=
  review_iff check_7582db11e014_48 e
example : tests check_7582db11e014_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第三十八条（节选）　本条例规定由散装水泥行政主管部门行使的行政处罚权，散装水泥行政主管部门可以依法委托散装水泥管理机构行使。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ac211aa3058c_38 : Rule :=
  ⟨"本条例规定由散装水泥行政主管部门行使的行政处罚权", "散装水泥行政主管部门", "", "依法委托散装水泥管理机构行使", .choice⟩
theorem rule_ac211aa3058c_38 (e : Evidence) :
    review check_ac211aa3058c_38 e = outcome check_ac211aa3058c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac211aa3058c_38.context = .yes ∧ e.party check_ac211aa3058c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac211aa3058c_38.action = .yes ∧ qualification check_ac211aa3058c_38 e = .yes :=
  review_iff check_ac211aa3058c_38 e
example : tests check_ac211aa3058c_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第二十四条（节选）　公共文化设施的开放时限，不得少于国家规定的最低开放时限，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_295adec6670b_24 : Rule :=
  ⟨"公共文化设施的开放时限，", "本分句依上下文确定的适用主体", "", "少于国家规定的最低开放时限", .ban⟩
theorem rule_295adec6670b_24 (e : Evidence) :
    review check_295adec6670b_24 e = outcome check_295adec6670b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_295adec6670b_24.context = .yes ∧ e.party check_295adec6670b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_295adec6670b_24.action = .yes ∧ qualification check_295adec6670b_24 e = .yes :=
  review_iff check_295adec6670b_24 e
example : tests check_295adec6670b_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第十八条（节选）　销售限制使用的农业投入品，销售者应当正确说明该产品的使用范围、使用方法和用量、使用技术要求和注意事项，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a962fe5dc407_18 : Rule :=
  ⟨"销售限制使用的农业投入品，销售者", "本分句依上下文确定的适用主体", "", "正确说明该产品的使用范围、使用方法和用量、使用技术要求和注意事项", .duty⟩
theorem rule_a962fe5dc407_18 (e : Evidence) :
    review check_a962fe5dc407_18 e = outcome check_a962fe5dc407_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a962fe5dc407_18.context = .yes ∧ e.party check_a962fe5dc407_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a962fe5dc407_18.action = .yes ∧ qualification check_a962fe5dc407_18 e = .yes :=
  review_iff check_a962fe5dc407_18 e
example : tests check_a962fe5dc407_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第二十一条（节选）　人民代表大会常务委员会和人民政府、人民法院、人民检察院对办理人大代表建议、批评和意见工作成绩显著的单位和个人，应当予以表彰和奖励；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ae8044a84025_21 : Rule :=
  ⟨"人民代表大会常务委员会和人民政府、人民法院、人民检察院对办理人大代表建议、批评和意见工作成绩显著的单位和个人，", "本分句依上下文确定的适用主体", "", "予以表彰和奖励", .duty⟩
theorem rule_ae8044a84025_21 (e : Evidence) :
    review check_ae8044a84025_21 e = outcome check_ae8044a84025_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae8044a84025_21.context = .yes ∧ e.party check_ae8044a84025_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae8044a84025_21.action = .yes ∧ qualification check_ae8044a84025_21 e = .yes :=
  review_iff check_ae8044a84025_21 e
example : tests check_ae8044a84025_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第二十八条（节选）　当事人协商达成的协议不得违反有关法律、法规，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a790cf29f769_28 : Rule :=
  ⟨"本条适用范围与共同条件", "当事人协商达成的协议", "", "违反有关法律、法规", .ban⟩
theorem rule_a790cf29f769_28 (e : Evidence) :
    review check_a790cf29f769_28 e = outcome check_a790cf29f769_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a790cf29f769_28.context = .yes ∧ e.party check_a790cf29f769_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a790cf29f769_28.action = .yes ∧ qualification check_a790cf29f769_28 e = .yes :=
  review_iff check_a790cf29f769_28 e
example : tests check_a790cf29f769_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第二十一条（节选）　乘客可以免费携带重量三十千克以下或者长宽高之和不超过二百厘米的物品。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6a7ae0dcc4db_21 : Rule :=
  ⟨"乘客", "本分句依上下文确定的适用主体", "", "免费携带重量三十千克以下或者长宽高之和不超过二百厘米的物品", .choice⟩
theorem rule_6a7ae0dcc4db_21 (e : Evidence) :
    review check_6a7ae0dcc4db_21 e = outcome check_6a7ae0dcc4db_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a7ae0dcc4db_21.context = .yes ∧ e.party check_6a7ae0dcc4db_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a7ae0dcc4db_21.action = .yes ∧ qualification check_6a7ae0dcc4db_21 e = .yes :=
  review_iff check_6a7ae0dcc4db_21 e
example : tests check_6a7ae0dcc4db_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第十八条（节选）　收支帐目应当公布，接受居民监督。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_207c37535c43_18 : Rule :=
  ⟨"收支帐目", "本分句依上下文确定的适用主体", "", "公布，接受居民监督", .duty⟩
theorem rule_207c37535c43_18 (e : Evidence) :
    review check_207c37535c43_18 e = outcome check_207c37535c43_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_207c37535c43_18.context = .yes ∧ e.party check_207c37535c43_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_207c37535c43_18.action = .yes ∧ qualification check_207c37535c43_18 e = .yes :=
  review_iff check_207c37535c43_18 e
example : tests check_207c37535c43_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第十五条（节选）　因特殊情况需要进行的，应当保证文物保护单位的安全，依法履行报批手续。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_13b2d9a92c3e_15 : Rule :=
  ⟨"因特殊情况需要进行的，", "本分句依上下文确定的适用主体", "", "保证文物保护单位的安全，依法履行报批手续", .duty⟩
theorem rule_13b2d9a92c3e_15 (e : Evidence) :
    review check_13b2d9a92c3e_15 e = outcome check_13b2d9a92c3e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_13b2d9a92c3e_15.context = .yes ∧ e.party check_13b2d9a92c3e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13b2d9a92c3e_15.action = .yes ∧ qualification check_13b2d9a92c3e_15 e = .yes :=
  review_iff check_13b2d9a92c3e_15 e
example : tests check_13b2d9a92c3e_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第十七条（节选）　禁止毁林、毁草开垦，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7613982e552a_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "毁林、毁草开垦", .ban⟩
theorem rule_7613982e552a_17 (e : Evidence) :
    review check_7613982e552a_17 e = outcome check_7613982e552a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7613982e552a_17.context = .yes ∧ e.party check_7613982e552a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7613982e552a_17.action = .yes ∧ qualification check_7613982e552a_17 e = .yes :=
  review_iff check_7613982e552a_17 e
example : tests check_7613982e552a_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第二十五条（节选）　在与人工堤防组成的封闭圈的高地上，禁止从事危害防洪安全的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d947b7882b46_25 : Rule :=
  ⟨"在与人工堤防组成的封闭圈的高地上，", "本分句依上下文确定的适用主体", "", "从事危害防洪安全的活动", .ban⟩
theorem rule_d947b7882b46_25 (e : Evidence) :
    review check_d947b7882b46_25 e = outcome check_d947b7882b46_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d947b7882b46_25.context = .yes ∧ e.party check_d947b7882b46_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d947b7882b46_25.action = .yes ∧ qualification check_d947b7882b46_25 e = .yes :=
  review_iff check_d947b7882b46_25 e
example : tests check_d947b7882b46_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第二十四条（节选）　禁止捕捞、收购、销售不符合可捕标准的水生动物，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8d566647e2ed_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "捕捞、收购、销售不符合可捕标准的水生动物", .ban⟩
theorem rule_8d566647e2ed_24 (e : Evidence) :
    review check_8d566647e2ed_24 e = outcome check_8d566647e2ed_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d566647e2ed_24.context = .yes ∧ e.party check_8d566647e2ed_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d566647e2ed_24.action = .yes ∧ qualification check_8d566647e2ed_24 e = .yes :=
  review_iff check_8d566647e2ed_24 e
example : tests check_8d566647e2ed_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第三十条（节选）　禁止生产、销售假冒伪劣水产苗种。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8d566647e2ed_30 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "生产、销售假冒伪劣水产苗种", .ban⟩
theorem rule_8d566647e2ed_30 (e : Evidence) :
    review check_8d566647e2ed_30 e = outcome check_8d566647e2ed_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d566647e2ed_30.context = .yes ∧ e.party check_8d566647e2ed_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d566647e2ed_30.action = .yes ∧ qualification check_8d566647e2ed_30 e = .yes :=
  review_iff check_8d566647e2ed_30 e
example : tests check_8d566647e2ed_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第三十七条（节选）　对其中在金融机构的有关存款需要予以冻结的，应当向人民法院提出申请。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_21f3867fc71d_37 : Rule :=
  ⟨"对其中在金融机构的有关存款需要予以冻结的，", "本分句依上下文确定的适用主体", "", "向人民法院提出申请", .duty⟩
theorem rule_21f3867fc71d_37 (e : Evidence) :
    review check_21f3867fc71d_37 e = outcome check_21f3867fc71d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_21f3867fc71d_37.context = .yes ∧ e.party check_21f3867fc71d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21f3867fc71d_37.action = .yes ∧ qualification check_21f3867fc71d_37 e = .yes :=
  review_iff check_21f3867fc71d_37 e
example : tests check_21f3867fc71d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第九条（节选）　未成年人的父母或者其他监护人应当自觉承担对未成年人实施家庭教育的主体责任，学习家庭教育知识，接受家庭教育指导，以健康的思想、良好的品行和科学的方法教育、影响未成年人，引导未成年人树立和践行社会主义核心价值观。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c64f875be52e_9 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "自觉承担对未成年人实施家庭教育的主体责任，学习家庭教育知识，接受家庭教育指导，以健康的思想、良好的品行和科学的方法教育、影响未成年人，引导未成年人树立和践行社会主义核心价值观", .duty⟩
theorem rule_c64f875be52e_9 (e : Evidence) :
    review check_c64f875be52e_9 e = outcome check_c64f875be52e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c64f875be52e_9.context = .yes ∧ e.party check_c64f875be52e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c64f875be52e_9.action = .yes ∧ qualification check_c64f875be52e_9 e = .yes :=
  review_iff check_c64f875be52e_9 e
example : tests check_c64f875be52e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第十三条（节选）　未成年人的父母或者其他监护人应当根据不同年龄段未成年人的身心发展特点，教育和引导未成年人养成良好的生活和学习习惯，保障未成年人与其身心健康相适应的休息、娱乐和体育锻炼的时间。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c64f875be52e_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "根据不同年龄段未成年人的身心发展特点，教育和引导未成年人养成良好的生活和学习习惯，保障未成年人与其身心健康相适应的休息、娱乐和体育锻炼的时间", .duty⟩
theorem rule_c64f875be52e_13 (e : Evidence) :
    review check_c64f875be52e_13 e = outcome check_c64f875be52e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c64f875be52e_13.context = .yes ∧ e.party check_c64f875be52e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c64f875be52e_13.action = .yes ∧ qualification check_c64f875be52e_13 e = .yes :=
  review_iff check_c64f875be52e_13 e
example : tests check_c64f875be52e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第十四条（节选）　未成年人的父母或者其他监护人应当关注未成年人的生理和心理健康状况，必要时及时就医；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c64f875be52e_14 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "关注未成年人的生理和心理健康状况，必要时及时就医", .duty⟩
theorem rule_c64f875be52e_14 (e : Evidence) :
    review check_c64f875be52e_14 e = outcome check_c64f875be52e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c64f875be52e_14.context = .yes ∧ e.party check_c64f875be52e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c64f875be52e_14.action = .yes ∧ qualification check_c64f875be52e_14 e = .yes :=
  review_iff check_c64f875be52e_14 e
example : tests check_c64f875be52e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第十五条（节选）　未成年人的父母或者其他监护人应当加强对未成年人的安全知识教育，增强未成年人的安全意识和自我保护能力；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c64f875be52e_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "加强对未成年人的安全知识教育，增强未成年人的安全意识和自我保护能力", .duty⟩
theorem rule_c64f875be52e_15 (e : Evidence) :
    review check_c64f875be52e_15 e = outcome check_c64f875be52e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c64f875be52e_15.context = .yes ∧ e.party check_c64f875be52e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c64f875be52e_15.action = .yes ∧ qualification check_c64f875be52e_15 e = .yes :=
  review_iff check_c64f875be52e_15 e
example : tests check_c64f875be52e_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第三十六条（节选）　未成年人的父母或者其他监护人应当加强对未成年人使用网络行为的引导和监督，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c64f875be52e_36 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "加强对未成年人使用网络行为的引导和监督", .duty⟩
theorem rule_c64f875be52e_36 (e : Evidence) :
    review check_c64f875be52e_36 e = outcome check_c64f875be52e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_c64f875be52e_36.context = .yes ∧ e.party check_c64f875be52e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c64f875be52e_36.action = .yes ∧ qualification check_c64f875be52e_36 e = .yes :=
  review_iff check_c64f875be52e_36 e
example : tests check_c64f875be52e_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第二十三条（节选）　禁止将松材线虫寄主植物及其制品调入松材线虫病重点预防区。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60c97001bf12_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将松材线虫寄主植物及其制品调入松材线虫病重点预防区", .ban⟩
theorem rule_60c97001bf12_23 (e : Evidence) :
    review check_60c97001bf12_23 e = outcome check_60c97001bf12_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_60c97001bf12_23.context = .yes ∧ e.party check_60c97001bf12_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60c97001bf12_23.action = .yes ∧ qualification check_60c97001bf12_23 e = .yes :=
  review_iff check_60c97001bf12_23 e
example : tests check_60c97001bf12_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第二十条（节选）　长江、淮河干流的渡口码头上下游各一百米范围内，其他河流、湖泊、水库等渡口码头上下游各五十米范围内，禁止游泳、停泊船筏、捕捞、采砂、堆砂以及其他影响渡运安全的行为，并设置警示标志。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_43af8a84b3e8_20 : Rule :=
  ⟨"长江、淮河干流的渡口码头上下游各一百米范围内，其他河流、湖泊、水库等渡口码头上下游各五十米范围内，", "本分句依上下文确定的适用主体", "", "游泳、停泊船筏、捕捞、采砂、堆砂以及其他影响渡运安全的行为，并设置警示标志", .ban⟩
theorem rule_43af8a84b3e8_20 (e : Evidence) :
    review check_43af8a84b3e8_20 e = outcome check_43af8a84b3e8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_43af8a84b3e8_20.context = .yes ∧ e.party check_43af8a84b3e8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43af8a84b3e8_20.action = .yes ∧ qualification check_43af8a84b3e8_20 e = .yes :=
  review_iff check_43af8a84b3e8_20 e
example : tests check_43af8a84b3e8_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第九条（节选）　禁止设点的范围由所在地的市、县人民政府划定并公布。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_87282fd196db_9 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "设点的范围由所在地的市、县人民政府划定并公布", .ban⟩
theorem rule_87282fd196db_9 (e : Evidence) :
    review check_87282fd196db_9 e = outcome check_87282fd196db_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_87282fd196db_9.context = .yes ∧ e.party check_87282fd196db_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87282fd196db_9.action = .yes ∧ qualification check_87282fd196db_9 e = .yes :=
  review_iff check_87282fd196db_9 e
example : tests check_87282fd196db_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第四十八条（节选）　依法应当在公安机关交通管理部门登记，取得机动车号牌的电动轻便摩托车、电动摩托车的管理，依照道路交通安全法律、行政法规关于机动车管理的有关规定执行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8b0b2a698710_48 : Rule :=
  ⟨"依法", "本分句依上下文确定的适用主体", "", "在公安机关交通管理部门登记，取得机动车号牌的电动轻便摩托车、电动摩托车的管理，依照道路交通安全法律、行政法规关于机动车管理的有关规定执行", .duty⟩
theorem rule_8b0b2a698710_48 (e : Evidence) :
    review check_8b0b2a698710_48 e = outcome check_8b0b2a698710_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b0b2a698710_48.context = .yes ∧ e.party check_8b0b2a698710_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b0b2a698710_48.action = .yes ∧ qualification check_8b0b2a698710_48 e = .yes :=
  review_iff check_8b0b2a698710_48 e
example : tests check_8b0b2a698710_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第二十条（节选）　该类畜禽及其排泄物、垫料、包装物，应当在动物卫生监督机构监督下进行无害化处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5bf7acbd44e9_20 : Rule :=
  ⟨"该类畜禽及其排泄物、垫料、包装物，", "本分句依上下文确定的适用主体", "", "在动物卫生监督机构监督下进行无害化处理", .duty⟩
theorem rule_5bf7acbd44e9_20 (e : Evidence) :
    review check_5bf7acbd44e9_20 e = outcome check_5bf7acbd44e9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bf7acbd44e9_20.context = .yes ∧ e.party check_5bf7acbd44e9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bf7acbd44e9_20.action = .yes ∧ qualification check_5bf7acbd44e9_20 e = .yes :=
  review_iff check_5bf7acbd44e9_20 e
example : tests check_5bf7acbd44e9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第三条（节选）　食品安全工作应当坚持党的全面领导，把人民群众的生命安全和身体健康放在首位，坚持最严谨的标准、最严格的监管、最严厉的处罚、最严肃的问责，实行政府监管、部门协作、预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度，落实食品安全责任制。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc44524b33ec_3 : Rule :=
  ⟨"本条适用范围与共同条件", "食品安全工作", "", "坚持党的全面领导，把人民群众的生命安全和身体健康放在首位，坚持最严谨的标准、最严格的监管、最严厉的处罚、最严肃的问责，实行政府监管、部门协作、预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度，落实食品安全责任制", .duty⟩
theorem rule_fc44524b33ec_3 (e : Evidence) :
    review check_fc44524b33ec_3 e = outcome check_fc44524b33ec_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc44524b33ec_3.context = .yes ∧ e.party check_fc44524b33ec_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc44524b33ec_3.action = .yes ∧ qualification check_fc44524b33ec_3 e = .yes :=
  review_iff check_fc44524b33ec_3 e
example : tests check_fc44524b33ec_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
