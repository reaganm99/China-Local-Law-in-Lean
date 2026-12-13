import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第五十条（节选）　学校教职工未依法履行职责的，由学校给予批评教育；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_baff3bd55a11_50 : Rule :=
  ⟨"学校教职工未依法履行职责的", "由学校给予批评教育", .assignment⟩
theorem rule_baff3bd55a11_50 (e : Evidence) :
    applyRule check_baff3bd55a11_50 e = result check_baff3bd55a11_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_baff3bd55a11_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_baff3bd55a11_50.response = .yes :=
  triggered_iff check_baff3bd55a11_50 e
example : tests check_baff3bd55a11_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第五十九条（节选）　法律、法规对水利、交通等专业建设工程的市场监督管理另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_6f4ef5f0be3e_59 : Rule :=
  ⟨"法律、法规对水利、交通等专业建设工程的市场监督管理另有规定的", "从其规定", .referral⟩
theorem rule_6f4ef5f0be3e_59 (e : Evidence) :
    applyRule check_6f4ef5f0be3e_59 e = result check_6f4ef5f0be3e_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6f4ef5f0be3e_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6f4ef5f0be3e_59.response = .yes :=
  triggered_iff check_6f4ef5f0be3e_59 e
example : tests check_6f4ef5f0be3e_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第四十二条（节选）　报考研究生的，按照国家和省有关规定享受加分、定向招录、免试等政策。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_968c326561c4_42 : Rule :=
  ⟨"报考研究生的", "按照国家和省有关规定享受加分、定向招录、免试等政策", .referral⟩
theorem rule_968c326561c4_42 (e : Evidence) :
    applyRule check_968c326561c4_42 e = result check_968c326561c4_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_968c326561c4_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_968c326561c4_42.response = .yes :=
  triggered_iff check_968c326561c4_42 e
example : tests check_968c326561c4_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第二十二条（节选）　对弄虚作假、骗取荣誉的，由批准机关撤销其相应的奖励，对直接责任人由有关主管机关依照规定给予行政处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_aee6523730c0_22 : Rule :=
  ⟨"对弄虚作假、骗取荣誉的", "由批准机关撤销其相应的奖励，对直接责任人由有关主管机关依照规定给予行政处分", .assignment⟩
theorem rule_aee6523730c0_22 (e : Evidence) :
    applyRule check_aee6523730c0_22 e = result check_aee6523730c0_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aee6523730c0_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aee6523730c0_22.response = .yes :=
  triggered_iff check_aee6523730c0_22 e
example : tests check_aee6523730c0_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第二十六条（节选）　未明确的，由建筑物或者场所的所有权人负责。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0292a1a33743_26 : Rule :=
  ⟨"未明确的", "由建筑物或者场所的所有权人负责", .assignment⟩
theorem rule_0292a1a33743_26 (e : Evidence) :
    applyRule check_0292a1a33743_26 e = result check_0292a1a33743_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0292a1a33743_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0292a1a33743_26.response = .yes :=
  triggered_iff check_0292a1a33743_26 e
example : tests check_0292a1a33743_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第十三条（节选）　受益者不明的，由当地人民政府负担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9b9720f8ac2b_13 : Rule :=
  ⟨"受益者不明的", "由当地人民政府负担", .assignment⟩
theorem rule_9b9720f8ac2b_13 (e : Evidence) :
    applyRule check_9b9720f8ac2b_13 e = result check_9b9720f8ac2b_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b9720f8ac2b_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b9720f8ac2b_13.response = .yes :=
  triggered_iff check_9b9720f8ac2b_13 e
example : tests check_9b9720f8ac2b_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第二十六条（节选）　未处理的，县级以上爱卫会办公室或者督查员有权督促该部门依法处理；
条件或办理时点对应的完整前件与行权分支
-/
def check_9b9720f8ac2b_26 : Rule :=
  ⟨"未处理的", "县级以上爱卫会办公室或者督查员有权督促该部门依法处理", .right⟩
theorem rule_9b9720f8ac2b_26 (e : Evidence) :
    applyRule check_9b9720f8ac2b_26 e = result check_9b9720f8ac2b_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b9720f8ac2b_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b9720f8ac2b_26.response = .yes :=
  triggered_iff check_9b9720f8ac2b_26 e
example : tests check_9b9720f8ac2b_26 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第五十一条（节选）　构成违反治安管理行为的，由公安机关依法进行处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1bdfdbe77caf_51 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法进行处罚", .assignment⟩
theorem rule_1bdfdbe77caf_51 (e : Evidence) :
    applyRule check_1bdfdbe77caf_51 e = result check_1bdfdbe77caf_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1bdfdbe77caf_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1bdfdbe77caf_51.response = .yes :=
  triggered_iff check_1bdfdbe77caf_51 e
example : tests check_1bdfdbe77caf_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第三十六条（节选）　未标注的，不得销售。
条件或办理时点对应的完整前件与禁止分支
-/
def check_359a14a5b043_36 : Rule :=
  ⟨"未标注的", "不得销售", .ban⟩
theorem rule_359a14a5b043_36 (e : Evidence) :
    applyRule check_359a14a5b043_36 e = result check_359a14a5b043_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_359a14a5b043_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_359a14a5b043_36.response = .yes :=
  triggered_iff check_359a14a5b043_36 e
example : tests check_359a14a5b043_36 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第四十条（节选）　违反本条例第十九条规定的，英雄烈士纪念设施保护单位和管理单位应当及时劝阻；
条件或办理时点对应的完整前件与应办分支
-/
def check_ebb28f10c8a3_40 : Rule :=
  ⟨"违反本条例第十九条规定的", "英雄烈士纪念设施保护单位和管理单位应当及时劝阻", .duty⟩
theorem rule_ebb28f10c8a3_40 (e : Evidence) :
    applyRule check_ebb28f10c8a3_40 e = result check_ebb28f10c8a3_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ebb28f10c8a3_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ebb28f10c8a3_40.response = .yes :=
  triggered_iff check_ebb28f10c8a3_40 e
example : tests check_ebb28f10c8a3_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第五十六条（节选）　违反本条例规定，未成年人的父母或者其他监护人拒绝或者怠于履行监护职责，放任未成年人实施严重不良行为或者犯罪行为的，由公安机关、人民检察院、人民法院予以训诫，并可以通过家庭教育指导令、督促监护令等形式责令其接受家庭教育指导、履行监护职责。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_cfc90dae5a2f_56 : Rule :=
  ⟨"违反本条例规定，未成年人的父母或者其他监护人拒绝或者怠于履行监护职责，放任未成年人实施严重不良行为或者犯罪行为的", "由公安机关、人民检察院、人民法院予以训诫，并可以通过家庭教育指导令、督促监护令等形式责令其接受家庭教育指导、履行监护职责", .assignment⟩
theorem rule_cfc90dae5a2f_56 (e : Evidence) :
    applyRule check_cfc90dae5a2f_56 e = result check_cfc90dae5a2f_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cfc90dae5a2f_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cfc90dae5a2f_56.response = .yes :=
  triggered_iff check_cfc90dae5a2f_56 e
example : tests check_cfc90dae5a2f_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第四十四条（节选）　逾期未改正的，由省人民政府交通运输主管部门指定其他单位进行养护，所需养护费用由高速公路经营管理者承担；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b3ba3e7c2f82_44 : Rule :=
  ⟨"逾期未改正的", "由省人民政府交通运输主管部门指定其他单位进行养护，所需养护费用由高速公路经营管理者承担", .assignment⟩
theorem rule_b3ba3e7c2f82_44 (e : Evidence) :
    applyRule check_b3ba3e7c2f82_44 e = result check_b3ba3e7c2f82_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b3ba3e7c2f82_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b3ba3e7c2f82_44.response = .yes :=
  triggered_iff check_b3ba3e7c2f82_44 e
example : tests check_b3ba3e7c2f82_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
