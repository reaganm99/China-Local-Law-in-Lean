import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第五十五条（节选）　市人民政府物业管理行政主管部门应当会同相关部门，建立并推广使用物业管理公共服务平台，用于下列用途：（一）物业服务招投标、业主大会投票表决；（二）物业管理相关信息公开、物业管理纠纷投诉处理等；（三）录入并共享市、县、区人民政府有关部门、街道办事处、乡镇人民政府、社区、居（村）民委员会在指导、监督住宅物业管理工作中需要互通的信息；（四）物业服务质量评价；（五）物业服务人信用信息查询；（六）其他与住宅物业管理活动有关的用途。
按项核对办理要求
-/
def check_f5f9713e0230_55 : Rule :=
  ⟨"市人民政府物业管理行政主管部门应当会同相关部门，建立并推广使用物业管理公共服务平台，用于下列用途：", .duty, ["物业服务招投标、业主大会投票表决", "物业管理相关信息公开、物业管理纠纷投诉处理等", "录入并共享市、县、区人民政府有关部门、街道办事处、乡镇人民政府、社区、居（村）民委员会在指导、监督住宅物业管理工作中需要互通的信息", "物业服务质量评价", "物业服务人信用信息查询", "其他与住宅物业管理活动有关的用途"]⟩
theorem rule_f5f9713e0230_55 (i : Nat) (e : Evidence) :
    review check_f5f9713e0230_55 i e = positive check_f5f9713e0230_55.mode ↔
    e.scope check_f5f9713e0230_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f5f9713e0230_55 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f5f9713e0230_55 i e
example : tests check_f5f9713e0230_55 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第二十一条（节选）　组织编制机关修改控制性详细规划应当按照下列程序进行：（一）组织对控制性详细规划修改的必要性进行专题论证；（二）在本地的主要媒体上公示或者采取其他形式征求规划地段内利害关系人的意见，必要时应当组织听证；（三）提出修改控制性详细规划的建议，并向原审批机关提出专题报告，经原审批机关同意后，方可组织编制修改方案；（四）修改后应当按照法定程序审查报批。
按项核对办理要求
-/
def check_a3a759068a4b_21 : Rule :=
  ⟨"组织编制机关修改控制性详细规划应当按照下列程序进行：", .duty, ["组织对控制性详细规划修改的必要性进行专题论证", "在本地的主要媒体上公示或者采取其他形式征求规划地段内利害关系人的意见，必要时应当组织听证", "提出修改控制性详细规划的建议，并向原审批机关提出专题报告，经原审批机关同意后，方可组织编制修改方案", "修改后应当按照法定程序审查报批"]⟩
theorem rule_a3a759068a4b_21 (i : Nat) (e : Evidence) :
    review check_a3a759068a4b_21 i e = positive check_a3a759068a4b_21.mode ↔
    e.scope check_a3a759068a4b_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3a759068a4b_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3a759068a4b_21 i e
example : tests check_a3a759068a4b_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第十三条（节选）　下列建设工程，应当按照控制性详细规划的要求，配套建设相应的公交设施，与主体工程同步设计、同步建设、同步交付使用：（一）新建、改建或者扩建大型住宅区、大型商业区和机场、火车站、长途汽车站等客流集散场所；（二）新建、改建或者扩建文化、卫生、体育、娱乐等大型公共设施。
按项核对办理要求
-/
def check_f26ccb379476_13 : Rule :=
  ⟨"下列建设工程，应当按照控制性详细规划的要求，配套建设相应的公交设施，与主体工程同步设计、同步建设、同步交付使用：", .duty, ["新建、改建或者扩建大型住宅区、大型商业区和机场、火车站、长途汽车站等客流集散场所", "新建、改建或者扩建文化、卫生、体育、娱乐等大型公共设施"]⟩
theorem rule_f26ccb379476_13 (i : Nat) (e : Evidence) :
    review check_f26ccb379476_13 i e = positive check_f26ccb379476_13.mode ↔
    e.scope check_f26ccb379476_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f26ccb379476_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f26ccb379476_13 i e
example : tests check_f26ccb379476_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第三十二条（节选）　财政性科学技术资金应当主要用于下列事项的投入：（一）经济建设和社会发展中重大共性、关键性、公益性科学技术研究；（二）具有参与国际竞争能力的，或者有学术优势、重大开发应用前景的科学技术研究；（三）新产品试制，新技术、新工艺研究开发及推广应用；（四）科学技术交流合作、科学技术普及和科技培训；（五）为经济、科技、社会发展决策服务的软科学研究；（六）科学技术中介服务机构、科学技术创新平台建设和科技型中小企业的培育；（七）科学技术奖励；（八）专利创造、运用、保护和管理；（九）其他与经济社会发展相关的科学技术进步事项。
按项核对办理要求
-/
def check_9bd25fc7e989_32 : Rule :=
  ⟨"财政性科学技术资金应当主要用于下列事项的投入：", .duty, ["经济建设和社会发展中重大共性、关键性、公益性科学技术研究", "具有参与国际竞争能力的，或者有学术优势、重大开发应用前景的科学技术研究", "新产品试制，新技术、新工艺研究开发及推广应用", "科学技术交流合作、科学技术普及和科技培训", "为经济、科技、社会发展决策服务的软科学研究", "科学技术中介服务机构、科学技术创新平台建设和科技型中小企业的培育", "科学技术奖励", "专利创造、运用、保护和管理", "其他与经济社会发展相关的科学技术进步事项"]⟩
theorem rule_9bd25fc7e989_32 (i : Nat) (e : Evidence) :
    review check_9bd25fc7e989_32 i e = positive check_9bd25fc7e989_32.mode ↔
    e.scope check_9bd25fc7e989_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9bd25fc7e989_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9bd25fc7e989_32 i e
example : tests check_9bd25fc7e989_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第二十条（节选）　计划用水单位超计划用水的加价水费，由价格行政主管部门会同有关部门按照下列规定依法核定：（一）超出计划量百分之五以上百分之二十以下的，超出部分按照同一用水性质水价标准的二倍收取；（二）超出计划量百分之二十至百分之五十的，超出部分按照同一用水性质水价标准的三倍收取；（三）超出计划量百分之五十以上的，超出部分按照同一用水性质水价标准的四倍收取。
按项核对办理规定
-/
def check_e0e9044255aa_20 : Rule :=
  ⟨"计划用水单位超计划用水的加价水费，由价格行政主管部门会同有关部门按照下列规定依法核定：", .standard, ["超出计划量百分之五以上百分之二十以下的，超出部分按照同一用水性质水价标准的二倍收取", "超出计划量百分之二十至百分之五十的，超出部分按照同一用水性质水价标准的三倍收取", "超出计划量百分之五十以上的，超出部分按照同一用水性质水价标准的四倍收取"]⟩
theorem rule_e0e9044255aa_20 (i : Nat) (e : Evidence) :
    review check_e0e9044255aa_20 i e = positive check_e0e9044255aa_20.mode ↔
    e.scope check_e0e9044255aa_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e0e9044255aa_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e0e9044255aa_20 i e
example : tests check_e0e9044255aa_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第十三条（节选）　市、县（市、区）人民政府及其文化主管部门根据需要，采取下列措施，支持非物质文化遗产代表性项目的代表性传承人和保护单位开展传承、传播活动：（一）提供必要的传承场所；（二）提供代表性传承人补助费，提供必要的经费资助其开展授徒、传艺、交流等活动；（三）支持其参与社会公益性活动；（四）资助有关技艺资料的整理、出版；（五）资助非物质文化遗产传承基地建设；（六）指导其依法保护享有的知识产权；（七）支持其开展传承、传播活动的其他措施。
按项核对政策支持
-/
def check_aef6dd94e169_13 : Rule :=
  ⟨"市、县（市、区）人民政府及其文化主管部门根据需要，采取下列措施，支持非物质文化遗产代表性项目的代表性传承人和保护单位开展传承、传播活动：", .support, ["提供必要的传承场所", "提供代表性传承人补助费，提供必要的经费资助其开展授徒、传艺、交流等活动", "支持其参与社会公益性活动", "资助有关技艺资料的整理、出版", "资助非物质文化遗产传承基地建设", "指导其依法保护享有的知识产权", "支持其开展传承、传播活动的其他措施"]⟩
theorem rule_aef6dd94e169_13 (i : Nat) (e : Evidence) :
    review check_aef6dd94e169_13 i e = positive check_aef6dd94e169_13.mode ↔
    e.scope check_aef6dd94e169_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef6dd94e169_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aef6dd94e169_13 i e
example : tests check_aef6dd94e169_13 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第十九条（节选）　下列活动应当依法履行报批手续，制订文物保护预案，并接受龙门管委会的监督：（一）制作电影、电视剧（片），商业用途的录像、摄影等，需要拍摄龙门石窟外景和洞窟内景的；（二）在龙门石窟景区内进行大型群众性活动的；（三）在龙门石窟测绘石刻艺术品的；（四）其他影响龙门石窟保护的活动。
按项核对办理要求
-/
def check_6b80aebe99ad_19 : Rule :=
  ⟨"下列活动应当依法履行报批手续，制订文物保护预案，并接受龙门管委会的监督：", .duty, ["制作电影、电视剧（片），商业用途的录像、摄影等，需要拍摄龙门石窟外景和洞窟内景的", "在龙门石窟景区内进行大型群众性活动的", "在龙门石窟测绘石刻艺术品的", "其他影响龙门石窟保护的活动"]⟩
theorem rule_6b80aebe99ad_19 (i : Nat) (e : Evidence) :
    review check_6b80aebe99ad_19 i e = positive check_6b80aebe99ad_19.mode ↔
    e.scope check_6b80aebe99ad_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6b80aebe99ad_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6b80aebe99ad_19 i e
example : tests check_6b80aebe99ad_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
