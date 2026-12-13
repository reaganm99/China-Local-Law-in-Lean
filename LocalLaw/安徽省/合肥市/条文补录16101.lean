import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第三十三条（节选）　教职工未按照本条例履行职责，对发生学生人身伤害事故负有责任的，由所在学校或者教育行政主管部门视情节轻重给予批评教育、行政处分或者解聘。
分句明示条件·完整前件与指定办理分支
-/
def check_44043b58d5e1_33 : Rule :=
  ⟨"教职工未按照本条例履行职责，对发生学生人身伤害事故负有责任的", "由所在学校或者教育行政主管部门视情节轻重给予批评教育、行政处分或者解聘", .assignment⟩
theorem rule_44043b58d5e1_33 (e : Evidence) :
    applyRule check_44043b58d5e1_33 e = result check_44043b58d5e1_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_44043b58d5e1_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_44043b58d5e1_33.response = .yes :=
  triggered_iff check_44043b58d5e1_33 e
example : tests check_44043b58d5e1_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第三十五条（节选）　对于违反本条例规定被依法处罚的，公共资源交易行政主管部门应当依照国家有关规定记入信用记录。
分句明示条件·完整前件与应办分支
-/
def check_8d9ba4f5e1fb_35 : Rule :=
  ⟨"对于违反本条例规定被依法处罚的", "公共资源交易行政主管部门应当依照国家有关规定记入信用记录", .duty⟩
theorem rule_8d9ba4f5e1fb_35 (e : Evidence) :
    applyRule check_8d9ba4f5e1fb_35 e = result check_8d9ba4f5e1fb_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d9ba4f5e1fb_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d9ba4f5e1fb_35.response = .yes :=
  triggered_iff check_8d9ba4f5e1fb_35 e
example : tests check_8d9ba4f5e1fb_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第二十五条（节选）　用人单位与劳动者在用工前订立劳动合同，尚未用工，用人单位违法解除劳动合同，劳动者要求履行劳动合同的，用人单位应当履行；
分句明示条件·完整前件与应办分支
-/
def check_6b6e6808be09_25 : Rule :=
  ⟨"用人单位与劳动者在用工前订立劳动合同，尚未用工，用人单位违法解除劳动合同，劳动者要求履行劳动合同的", "用人单位应当履行", .duty⟩
theorem rule_6b6e6808be09_25 (e : Evidence) :
    applyRule check_6b6e6808be09_25 e = result check_6b6e6808be09_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b6e6808be09_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b6e6808be09_25.response = .yes :=
  triggered_iff check_6b6e6808be09_25 e
example : tests check_6b6e6808be09_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第四十三条（节选）　已由城市管理行政主管部门行使行政处罚权的，原行政管理部门应当做好日常监督管理工作，对巡查中发现以及群众投诉举报的违法行为及时受理并核查。
分句明示条件·完整前件与应办分支
-/
def check_c30e87c6a164_43 : Rule :=
  ⟨"已由城市管理行政主管部门行使行政处罚权的", "原行政管理部门应当做好日常监督管理工作，对巡查中发现以及群众投诉举报的违法行为及时受理并核查", .duty⟩
theorem rule_c30e87c6a164_43 (e : Evidence) :
    applyRule check_c30e87c6a164_43 e = result check_c30e87c6a164_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c30e87c6a164_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c30e87c6a164_43.response = .yes :=
  triggered_iff check_c30e87c6a164_43 e
example : tests check_c30e87c6a164_43 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第二十二条（节选）　因生产建设造成基本农田塌陷、压占、挖损、破坏的，由责任单位或者个人负责复垦；
分句明示条件·完整前件与指定办理分支
-/
def check_3f953737490f_22 : Rule :=
  ⟨"因生产建设造成基本农田塌陷、压占、挖损、破坏的", "由责任单位或者个人负责复垦", .assignment⟩
theorem rule_3f953737490f_22 (e : Evidence) :
    applyRule check_3f953737490f_22 e = result check_3f953737490f_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f953737490f_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f953737490f_22.response = .yes :=
  triggered_iff check_3f953737490f_22 e
example : tests check_3f953737490f_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第四十条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_3f953737490f_40 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_3f953737490f_40 (e : Evidence) :
    applyRule check_3f953737490f_40 e = result check_3f953737490f_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f953737490f_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f953737490f_40.response = .yes :=
  triggered_iff check_3f953737490f_40 e
example : tests check_3f953737490f_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第二十九条（节选）　志愿者向志愿服务对象收取、变相收取报酬、财物或者牟取其他利益的，由志愿服务组织责令其改正，并中止其参加志愿服务活动的资格；
分句明示条件·完整前件与指定办理分支
-/
def check_badc40058ed6_29 : Rule :=
  ⟨"志愿者向志愿服务对象收取、变相收取报酬、财物或者牟取其他利益的", "由志愿服务组织责令其改正，并中止其参加志愿服务活动的资格", .assignment⟩
theorem rule_badc40058ed6_29 (e : Evidence) :
    applyRule check_badc40058ed6_29 e = result check_badc40058ed6_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_badc40058ed6_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_badc40058ed6_29.response = .yes :=
  triggered_iff check_badc40058ed6_29 e
example : tests check_badc40058ed6_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第三十五条（节选）　违反本条例规定拒不履行行政处罚决定的，由有关行政执法部门按照国家规定录入公共信用信息平台。
分句明示条件·完整前件与指定办理分支
-/
def check_78a127bf9176_35 : Rule :=
  ⟨"违反本条例规定拒不履行行政处罚决定的", "由有关行政执法部门按照国家规定录入公共信用信息平台", .assignment⟩
theorem rule_78a127bf9176_35 (e : Evidence) :
    applyRule check_78a127bf9176_35 e = result check_78a127bf9176_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78a127bf9176_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78a127bf9176_35.response = .yes :=
  triggered_iff check_78a127bf9176_35 e
example : tests check_78a127bf9176_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第七条（节选）　不符合机动车排放标准的，公安机关交通管理部门不予办理登记手续。
分句明示条件·完整前件与排除分支
-/
def check_9fa3009e1518_7 : Rule :=
  ⟨"不符合机动车排放标准的", "公安机关交通管理部门不予办理登记手续", .exclusion⟩
theorem rule_9fa3009e1518_7 (e : Evidence) :
    applyRule check_9fa3009e1518_7 e = result check_9fa3009e1518_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9fa3009e1518_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9fa3009e1518_7.response = .yes :=
  triggered_iff check_9fa3009e1518_7 e
example : tests check_9fa3009e1518_7 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第十九条（节选）　在用机动车和非道路移动机械经抽测，大气污染物排放超过规定标准的，应当限期治理，经复检合格后方可使用。
分句明示条件·完整前件与应办分支
-/
def check_9fa3009e1518_19 : Rule :=
  ⟨"在用机动车和非道路移动机械经抽测，大气污染物排放超过规定标准的", "应当限期治理，经复检合格后方可使用", .duty⟩
theorem rule_9fa3009e1518_19 (e : Evidence) :
    applyRule check_9fa3009e1518_19 e = result check_9fa3009e1518_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9fa3009e1518_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9fa3009e1518_19.response = .yes :=
  triggered_iff check_9fa3009e1518_19 e
example : tests check_9fa3009e1518_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第二十条（节选）　居民委员会、村民委员会及人数较少的单位，没有发生刑事案件、治安案件和治安灾害事故的，由县、区、蜀山镇社会治安综合治理委员会或由其报请同级人民政府给予表彰和奖励。
分句明示条件·完整前件与指定办理分支
-/
def check_4938627d94e0_20 : Rule :=
  ⟨"居民委员会、村民委员会及人数较少的单位，没有发生刑事案件、治安案件和治安灾害事故的", "由县、区、蜀山镇社会治安综合治理委员会或由其报请同级人民政府给予表彰和奖励", .assignment⟩
theorem rule_4938627d94e0_20 (e : Evidence) :
    applyRule check_4938627d94e0_20 e = result check_4938627d94e0_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4938627d94e0_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4938627d94e0_20.response = .yes :=
  triggered_iff check_4938627d94e0_20 e
example : tests check_4938627d94e0_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
