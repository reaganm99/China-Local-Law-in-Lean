import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第二十三条（节选）　在处理专利侵权纠纷过程中，管理专利工作的部门可以根据当事人的申请或者案情的需要，委托有关机构或者专家对专利技术进行检测、鉴定。
可选委托、授权及邀请
-/
def check_a1bbd7e17e95_23 : Rule := ⟨"在处理专利侵权纠纷过程中，管理专利工作的部门", none, some "根据当事人的申请或者案情的需要", .entrust, "委托", "有关机构或者专家对专利技术进行检测、鉴定"⟩
theorem rule_a1bbd7e17e95_23 (e : Evidence) (c : Claim) :
    review check_a1bbd7e17e95_23 e c = .supported ↔ supported check_a1bbd7e17e95_23 e c :=
  supported_iff check_a1bbd7e17e95_23 e c
example : tests check_a1bbd7e17e95_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第二十条（节选）　对在教育教学活动期间以及在学校负有管理责任范围内发生的伤害事故，当事人可以协商解决，
可选办理方式
-/
def check_86f0be16c33f_20 : Rule := ⟨"对在教育教学活动期间以及在学校负有管理责任范围内发生的伤害事故，当事人", none, none, .method, "协商", "解决"⟩
theorem rule_86f0be16c33f_20 (e : Evidence) (c : Claim) :
    review check_86f0be16c33f_20 e c = .supported ↔ supported check_86f0be16c33f_20 e c :=
  supported_iff check_86f0be16c33f_20 e c
example : tests check_86f0be16c33f_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第二十二条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_16dfab14d359_22 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_16dfab14d359_22 (e : Evidence) (c : Claim) :
    review check_16dfab14d359_22 e c = .supported ↔ supported check_16dfab14d359_22 e c :=
  supported_iff check_16dfab14d359_22 e c
example : tests check_16dfab14d359_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第二十九条（节选）　常务委员会审议地方性法规案时，根据需要，对地方性法规草案中的主要问题，可以召开联组会议或者全体会议进行讨论。
可选议事与提交程序
-/
def check_16dfab14d359_29 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，对地方性法规草案中的主要问题，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行讨论"⟩
theorem rule_16dfab14d359_29 (e : Evidence) (c : Claim) :
    review check_16dfab14d359_29 e c = .supported ↔ supported check_16dfab14d359_29 e c :=
  supported_iff check_16dfab14d359_29 e c
example : tests check_16dfab14d359_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第四十一条（节选）　市、县（市、区）人民政府以及历史文化名村所在地的村集体经济组织，在坚持保护优先的原则下，可以成立相关市场主体，
可选组织及规划
-/
def check_1729a8f7a203_41 : Rule := ⟨"市、县（市、区）人民政府以及历史文化名村所在地的村集体经济组织，在坚持保护优先的原则下，", none, none, .organization, "成立", "相关市场主体"⟩
theorem rule_1729a8f7a203_41 (e : Evidence) (c : Claim) :
    review check_1729a8f7a203_41 e c = .supported ↔ supported check_1729a8f7a203_41 e c :=
  supported_iff check_1729a8f7a203_41 e c
example : tests check_1729a8f7a203_41 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第十七条（节选）　市、县人民政府城乡规划主管部门或者镇人民政府可以组织编制主要街区、重要景观地带、主要出入口、主干道两侧和大型公共服务设施、重要交通设施、园林绿地、广场周边等重要地块的修建性详细规划，
可选组织及规划
-/
def check_a3a759068a4b_17 : Rule := ⟨"市、县人民政府城乡规划主管部门或者镇人民政府", none, none, .organization, "组织编制", "主要街区、重要景观地带、主要出入口、主干道两侧和大型公共服务设施、重要交通设施、园林绿地、广场周边等重要地块的修建性详细规划"⟩
theorem rule_a3a759068a4b_17 (e : Evidence) (c : Claim) :
    review check_a3a759068a4b_17 e c = .supported ↔ supported check_a3a759068a4b_17 e c :=
  supported_iff check_a3a759068a4b_17 e c
example : tests check_a3a759068a4b_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第五十一条（节选）　因自然灾害、恶劣气象条件、公共卫生事件或者重大安全事故等突发事件严重影响城市轨道交通安全，无法保障安全运营时，城市轨道交通经营单位可以暂停运营，
可选决策程序
-/
def check_cbeff2c52096_51 : Rule := ⟨"因自然灾害、恶劣气象条件、公共卫生事件或者重大安全事故等突发事件严重影响城市轨道交通安全，无法保障安全运营时，城市轨道交通经营单位", none, none, .decision, "暂停", "运营"⟩
theorem rule_cbeff2c52096_51 (e : Evidence) (c : Claim) :
    review check_cbeff2c52096_51 e c = .supported ↔ supported check_cbeff2c52096_51 e c :=
  supported_iff check_cbeff2c52096_51 e c
example : tests check_cbeff2c52096_51 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第二十二条（节选）　在确保湿地生态功能不降低、性质不改变的前提下，湿地资源可以进行合理利用。
可选办理方式
-/
def check_feaebb307d06_22 : Rule := ⟨"在确保湿地生态功能不降低、性质不改变的前提下，湿地资源", none, none, .method, "进行", "合理利用"⟩
theorem rule_feaebb307d06_22 (e : Evidence) (c : Claim) :
    review check_feaebb307d06_22 e c = .supported ↔ supported check_feaebb307d06_22 e c :=
  supported_iff check_feaebb307d06_22 e c
example : tests check_feaebb307d06_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第三十五条（节选）　支持各类创业投资机构开展科技创业投资业务，对注册地在本市境内并且投资行为符合条件的创业投资机构，市、县（市、区）人民政府可以给予资金支持。
可选办理方式
-/
def check_9bd25fc7e989_35 : Rule := ⟨"支持各类创业投资机构开展科技创业投资业务，对注册地在本市境内并且投资行为符合条件的创业投资机构，市、县（市、区）人民政府", none, none, .method, "给予", "资金支持"⟩
theorem rule_9bd25fc7e989_35 (e : Evidence) (c : Claim) :
    review check_9bd25fc7e989_35 e c = .supported ↔ supported check_9bd25fc7e989_35 e c :=
  supported_iff check_9bd25fc7e989_35 e c
example : tests check_9bd25fc7e989_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第四条（节选）　市人民政府根据道路交通发展状况和交通需求，可以决定实施机动车保有量增量、种类调控和限制机动车使用频率以及其他重大交通拥堵治理措施。
可选决策程序
-/
def check_1a070ede4f66_4 : Rule := ⟨"市人民政府根据道路交通发展状况和交通需求，", none, none, .decision, "决定", "实施机动车保有量增量、种类调控和限制机动车使用频率以及其他重大交通拥堵治理措施"⟩
theorem rule_1a070ede4f66_4 (e : Evidence) (c : Claim) :
    review check_1a070ede4f66_4 e c = .supported ↔ supported check_1a070ede4f66_4 e c :=
  supported_iff check_1a070ede4f66_4 e c
example : tests check_1a070ede4f66_4 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
