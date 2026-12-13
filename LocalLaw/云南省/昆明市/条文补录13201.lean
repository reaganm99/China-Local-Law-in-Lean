import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第六条（节选）　代表提出的议事原案凡不符合本规定第四条的，大会秘书处可以建议议案提出人修改、完善后，改作建议、批评和意见提出。
完整前件与可选分支
-/
def check_d6e0292b4402_6 : Rule :=
  ⟨"代表提出的议事原案凡不符合本规定第四条的", "大会秘书处可以建议议案提出人修改、完善后，改作建议、批评和意见提出", .option⟩
theorem rule_d6e0292b4402_6 (e : Evidence) :
    applyRule check_d6e0292b4402_6 e = result check_d6e0292b4402_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d6e0292b4402_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d6e0292b4402_6.response = .yes :=
  triggered_iff check_d6e0292b4402_6 e
example : tests check_d6e0292b4402_6 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第十二条（节选）　新建、改建房屋建设项目涉及城市地下管线工程，未经规划核实或者验收不合格的，住房和城乡建设行政管理部门不予办理房屋权属登记。
完整前件与排除分支
-/
def check_7ada2b8e38d2_12 : Rule :=
  ⟨"新建、改建房屋建设项目涉及城市地下管线工程，未经规划核实或者验收不合格的", "住房和城乡建设行政管理部门不予办理房屋权属登记", .exclusion⟩
theorem rule_7ada2b8e38d2_12 (e : Evidence) :
    applyRule check_7ada2b8e38d2_12 e = result check_7ada2b8e38d2_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ada2b8e38d2_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ada2b8e38d2_12.response = .yes :=
  triggered_iff check_7ada2b8e38d2_12 e
example : tests check_7ada2b8e38d2_12 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第五十条（节选）　工业企业的工业用水重复利用率未达到国家和行业标准的，由市节约用水管理机构核减计划用水指标。
完整前件与指定办理分支
-/
def check_07a174633bef_50 : Rule :=
  ⟨"工业企业的工业用水重复利用率未达到国家和行业标准的", "由市节约用水管理机构核减计划用水指标", .assignment⟩
theorem rule_07a174633bef_50 (e : Evidence) :
    applyRule check_07a174633bef_50 e = result check_07a174633bef_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07a174633bef_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07a174633bef_50.response = .yes :=
  triggered_iff check_07a174633bef_50 e
example : tests check_07a174633bef_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第十八条（节选）　城市轨道交通的通道、出入口、通风亭和冷却塔等配套设施需与周边建（构）筑物结合建设的，由城市轨道交通建设经营单位与周边建（构）筑物所有权人、使用权人协商解决。
完整前件与指定办理分支
-/
def check_9fe057337e06_18 : Rule :=
  ⟨"城市轨道交通的通道、出入口、通风亭和冷却塔等配套设施需与周边建（构）筑物结合建设的", "由城市轨道交通建设经营单位与周边建（构）筑物所有权人、使用权人协商解决", .assignment⟩
theorem rule_9fe057337e06_18 (e : Evidence) :
    applyRule check_9fe057337e06_18 e = result check_9fe057337e06_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9fe057337e06_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9fe057337e06_18.response = .yes :=
  triggered_iff check_9fe057337e06_18 e
example : tests check_9fe057337e06_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第八条（节选）　经批准的燃气专项规划，涉及空间布局和用地需求的，由规划、国土资源等部门纳入城乡建设规划。
完整前件与指定办理分支
-/
def check_e1db376a4822_8 : Rule :=
  ⟨"经批准的燃气专项规划，涉及空间布局和用地需求的", "由规划、国土资源等部门纳入城乡建设规划", .assignment⟩
theorem rule_e1db376a4822_8 (e : Evidence) :
    applyRule check_e1db376a4822_8 e = result check_e1db376a4822_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e1db376a4822_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e1db376a4822_8.response = .yes :=
  triggered_iff check_e1db376a4822_8 e
example : tests check_e1db376a4822_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文节选
第二十六条（节选）　外国人，香港、澳门特别行政区居民和台湾地区居民持《无偿献血证》的，参照本条例享受优待。
完整前件与适用依据分支
-/
def check_3ec540925055_26 : Rule :=
  ⟨"外国人，香港、澳门特别行政区居民和台湾地区居民持《无偿献血证》的", "参照本条例享受优待", .referral⟩
theorem rule_3ec540925055_26 (e : Evidence) :
    applyRule check_3ec540925055_26 e = result check_3ec540925055_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ec540925055_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ec540925055_26.response = .yes :=
  triggered_iff check_3ec540925055_26 e
example : tests check_3ec540925055_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第十六条（节选）　对新生儿等享受待遇时间另有规定的，按照有关规定执行。
完整前件与适用依据分支
-/
def check_b32455d340b4_16 : Rule :=
  ⟨"对新生儿等享受待遇时间另有规定的", "按照有关规定执行", .referral⟩
theorem rule_b32455d340b4_16 (e : Evidence) :
    applyRule check_b32455d340b4_16 e = result check_b32455d340b4_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b32455d340b4_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b32455d340b4_16.response = .yes :=
  triggered_iff check_b32455d340b4_16 e
example : tests check_b32455d340b4_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
