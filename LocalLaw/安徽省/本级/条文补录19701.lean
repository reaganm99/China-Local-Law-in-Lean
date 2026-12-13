import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第五十六条（节选）　实施查封扣押冻结财产等措施，应当严格区分公司法人与股东个人财产、涉案人员违法所得与家庭合法财产等，不得超权限、超范围、超数额、超时限查封扣押冻结财产，并根据查办情况及时依法调整或者解除相关措施；
分句前提与独立义务核查
-/
def check_7582db11e014_56 : Rule :=
  ⟨"实施查封扣押冻结财产等措施，", "本分句依上下文确定的适用主体", "严格", "区分公司法人与股东个人财产、涉案人员违法所得与家庭合法财产等", .duty⟩
theorem rule_7582db11e014_56 (e : Evidence) :
    review check_7582db11e014_56 e = outcome check_7582db11e014_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_7582db11e014_56.context = .yes ∧ e.party check_7582db11e014_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7582db11e014_56.action = .yes ∧ qualification check_7582db11e014_56 e = .yes :=
  review_iff check_7582db11e014_56 e
example : tests check_7582db11e014_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第六条（节选）　各级人民政府及其有关部门应当加强对新型墙体材料推广应用以及禁止使用粘土砖的宣传，引导公众使用新型墙体材料，增强公众使用新型墙体材料、保护土地资源和生态环境意识。
分句前提与独立义务核查
-/
def check_f331111242ed_6 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府及其有关部门", "", "加强对新型墙体材料推广应用以及禁止使用粘土砖的宣传", .duty⟩
theorem rule_f331111242ed_6 (e : Evidence) :
    review check_f331111242ed_6 e = outcome check_f331111242ed_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f331111242ed_6.context = .yes ∧ e.party check_f331111242ed_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f331111242ed_6.action = .yes ∧ qualification check_f331111242ed_6 e = .yes :=
  review_iff check_f331111242ed_6 e
example : tests check_f331111242ed_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第五十六条（节选）　国土空间规划确定为工业、商业、旅游、娱乐等经营性用途，且已依法办理土地所有权登记的集体经营性建设用地，土地所有权人可以通过出让、出租等方式交由单位或者个人在一定年限内有偿使用，并应当签订书面合同。
分句前提与独立行权核查
-/
def check_9f8569187095_56 : Rule :=
  ⟨"国土空间规划确定为工业、商业、旅游、娱乐等经营性用途，且已依法办理土地所", "本分句依上下文确定的适用主体", "", "登记的集体经营性建设用地", .right⟩
theorem rule_9f8569187095_56 (e : Evidence) :
    review check_9f8569187095_56 e = outcome check_9f8569187095_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f8569187095_56.context = .yes ∧ e.party check_9f8569187095_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f8569187095_56.action = .yes ∧ qualification check_9f8569187095_56 e = .yes :=
  review_iff check_9f8569187095_56 e
example : tests check_9f8569187095_56 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第二十六条（节选）　在河道及水工程管理范围内进行下列活动，应当经有管辖权的水行政主管部门批准；
分句前提与独立义务核查
-/
def check_d947b7882b46_26 : Rule :=
  ⟨"在河道及水工程管理范围内进行下列活动，", "本分句依上下文确定的适用主体", "", "经有管辖权的水行政主管部门批准", .duty⟩
theorem rule_d947b7882b46_26 (e : Evidence) :
    review check_d947b7882b46_26 e = outcome check_d947b7882b46_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d947b7882b46_26.context = .yes ∧ e.party check_d947b7882b46_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d947b7882b46_26.action = .yes ∧ qualification check_d947b7882b46_26 e = .yes :=
  review_iff check_d947b7882b46_26 e
example : tests check_d947b7882b46_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第二十七条（节选）　审计机关实施任期经济责任审计，应当通过对被审计人员所在地区、部门、单位或者企业的财政收支、财务收支等情况进行审计，分清其任职期间在本地区、部门、单位或者企业经济活动中应当负有的责任，提出审计结果报告。
分句前提与独立义务核查
-/
def check_21f3867fc71d_27 : Rule :=
  ⟨"审计机关实施任期经济责任审计，", "本分句依上下文确定的适用主体", "", "通过对被审计人员所在地区、部门、单位或者企业的财政收支、财务收支等情况进行审计", .duty⟩
theorem rule_21f3867fc71d_27 (e : Evidence) :
    review check_21f3867fc71d_27 e = outcome check_21f3867fc71d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_21f3867fc71d_27.context = .yes ∧ e.party check_21f3867fc71d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21f3867fc71d_27.action = .yes ∧ qualification check_21f3867fc71d_27 e = .yes :=
  review_iff check_21f3867fc71d_27 e
example : tests check_21f3867fc71d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第二十七条（节选）　对现场的窃电装置及相关事实，可以录像、拍照，并立即向供电企业报告，由供电企业及时提请电力行政主管部门调查处理或者向公安机关报案。
分句前提与独立选择许可核查
-/
def check_d623e5a040e0_27 : Rule :=
  ⟨"对现场的窃电装置及相关事实，", "本分句依上下文确定的适用主体", "", "录像、拍照", .choice⟩
theorem rule_d623e5a040e0_27 (e : Evidence) :
    review check_d623e5a040e0_27 e = outcome check_d623e5a040e0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d623e5a040e0_27.context = .yes ∧ e.party check_d623e5a040e0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d623e5a040e0_27.action = .yes ∧ qualification check_d623e5a040e0_27 e = .yes :=
  review_iff check_d623e5a040e0_27 e
example : tests check_d623e5a040e0_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第五条（节选）　各级人民政府应当采取措施，依法维护本行政区域内矿产资源的国家所有权，加强对矿产资源的保护；
分句前提与独立义务核查
-/
def check_a5e857bb1b65_5 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "采取措施", .duty⟩
theorem rule_a5e857bb1b65_5 (e : Evidence) :
    review check_a5e857bb1b65_5 e = outcome check_a5e857bb1b65_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5e857bb1b65_5.context = .yes ∧ e.party check_a5e857bb1b65_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5e857bb1b65_5.action = .yes ∧ qualification check_a5e857bb1b65_5 e = .yes :=
  review_iff check_a5e857bb1b65_5 e
example : tests check_a5e857bb1b65_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第二十六条（节选）　禁止破坏、擅自移动自然保护区界标、宣传标牌和其他设施。
分句前提与独立禁止事项核查
-/
def check_49216ee8e179_26 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "破坏、擅自移动自然保护区界标、宣传标牌和其他设施", .ban⟩
theorem rule_49216ee8e179_26 (e : Evidence) :
    review check_49216ee8e179_26 e = outcome check_49216ee8e179_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_49216ee8e179_26.context = .yes ∧ e.party check_49216ee8e179_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49216ee8e179_26.action = .yes ∧ qualification check_49216ee8e179_26 e = .yes :=
  review_iff check_49216ee8e179_26 e
example : tests check_49216ee8e179_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
