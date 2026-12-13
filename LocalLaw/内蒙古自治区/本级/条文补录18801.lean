import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第四十一条（节选）　蒙药饮片的管理办法由自治区人民政府制定。
事项与原文指定办理方
-/
def check_ee63266b09b3_41 : Rule :=
  ⟨"蒙药饮片的管理办法", "由自治区人民政府制定", .assignment⟩
theorem rule_ee63266b09b3_41 (e : Evidence) :
    applyRule check_ee63266b09b3_41 e = result check_ee63266b09b3_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee63266b09b3_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee63266b09b3_41.response = .yes :=
  triggered_iff check_ee63266b09b3_41 e
example : tests check_ee63266b09b3_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第十八条（节选）　利用高射炮、火箭发射装置从事人工影响天气作业的人员名单，由所在地的气象主管机构抄送当地公安机关备案。
事项与原文指定办理方
-/
def check_7472505594c4_18 : Rule :=
  ⟨"利用高射炮、火箭发射装置从事人工影响天气作业的人员名单，", "由所在地的气象主管机构抄送当地公安机关备案", .assignment⟩
theorem rule_7472505594c4_18 (e : Evidence) :
    applyRule check_7472505594c4_18 e = result check_7472505594c4_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7472505594c4_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7472505594c4_18.response = .yes :=
  triggered_iff check_7472505594c4_18 e
example : tests check_7472505594c4_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第二十九条（节选）　符合报废规定的人工影响天气作业设备，由气象主管机构在公安机关的监督下，依照国家有关法律、法规规定进行报废处置。
事项与原文指定办理方
-/
def check_7472505594c4_29 : Rule :=
  ⟨"符合报废规定的人工影响天气作业设备，", "由气象主管机构在公安机关的监督下，依照国家有关法律、法规规定进行报废处置", .assignment⟩
theorem rule_7472505594c4_29 (e : Evidence) :
    applyRule check_7472505594c4_29 e = result check_7472505594c4_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7472505594c4_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7472505594c4_29.response = .yes :=
  triggered_iff check_7472505594c4_29 e
example : tests check_7472505594c4_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第九条（节选）　布鲁氏菌病病区由自治区人民政府卫生健康主管部门和农牧主管部门共同确认。
事项与原文指定办理方
-/
def check_d67b3554f5c8_9 : Rule :=
  ⟨"布鲁氏菌病病区", "由自治区人民政府卫生健康主管部门和农牧主管部门共同确认", .assignment⟩
theorem rule_d67b3554f5c8_9 (e : Evidence) :
    applyRule check_d67b3554f5c8_9 e = result check_d67b3554f5c8_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d67b3554f5c8_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d67b3554f5c8_9.response = .yes :=
  triggered_iff check_d67b3554f5c8_9 e
example : tests check_d67b3554f5c8_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第十六条（节选）　在校学生由所在学校统一组织到当地医疗保险经办机构参加城镇居民基本医疗保险。
事项与原文指定办理方
-/
def check_0900a18a86fb_16 : Rule :=
  ⟨"在校学生", "由所在学校统一组织到当地医疗保险经办机构参加城镇居民基本医疗保险", .assignment⟩
theorem rule_0900a18a86fb_16 (e : Evidence) :
    applyRule check_0900a18a86fb_16 e = result check_0900a18a86fb_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0900a18a86fb_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0900a18a86fb_16.response = .yes :=
  triggered_iff check_0900a18a86fb_16 e
example : tests check_0900a18a86fb_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第二十四条（节选）　用人单位未按照规定为职工缴纳基本医疗保险费期间，职工发生的医疗费用，由该用人单位按照本条例规定的职工基本医疗保险待遇标准负担。
事项与原文指定办理方
-/
def check_0900a18a86fb_24 : Rule :=
  ⟨"用人单位未按照规定为职工缴纳基本医疗保险费期间，职工发生的医疗费用，", "由该用人单位按照本条例规定的职工基本医疗保险待遇标准负担", .assignment⟩
theorem rule_0900a18a86fb_24 (e : Evidence) :
    applyRule check_0900a18a86fb_24 e = result check_0900a18a86fb_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0900a18a86fb_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0900a18a86fb_24.response = .yes :=
  triggered_iff check_0900a18a86fb_24 e
example : tests check_0900a18a86fb_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第十二条（节选）　中小学教师进修、培训所需经费，依照经费管理权限由教育行政部门从年度教育事业费中按教师工资总额的1—2％安排。
事项与原文指定办理方
-/
def check_ffca3d5b83f3_12 : Rule :=
  ⟨"中小学教师进修、培训所需经费，依照经费管理权限", "由教育行政部门从年度教育事业费中按教师工资总额的1—2％安排", .assignment⟩
theorem rule_ffca3d5b83f3_12 (e : Evidence) :
    applyRule check_ffca3d5b83f3_12 e = result check_ffca3d5b83f3_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ffca3d5b83f3_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ffca3d5b83f3_12.response = .yes :=
  triggered_iff check_ffca3d5b83f3_12 e
example : tests check_ffca3d5b83f3_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第四十条（节选）　符合条件的残疾人参加城乡居民基本医疗保险、长期护理保险的，个人缴费部分由旗县级以上人民政府予以分类资助。
事项与原文指定办理方
-/
def check_19b0aed66228_40 : Rule :=
  ⟨"符合条件的残疾人参加城乡居民基本医疗保险、长期护理保险的，个人缴费部分", "由旗县级以上人民政府予以分类资助", .assignment⟩
theorem rule_19b0aed66228_40 (e : Evidence) :
    applyRule check_19b0aed66228_40 e = result check_19b0aed66228_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_19b0aed66228_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_19b0aed66228_40.response = .yes :=
  triggered_iff check_19b0aed66228_40 e
example : tests check_19b0aed66228_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第十三条（节选）　有工作单位的公民献血，由所在单位组织进行；
事项与原文指定办理方
-/
def check_e00354ccbff2_13 : Rule :=
  ⟨"有工作单位的公民献血，", "由所在单位组织进行", .assignment⟩
theorem rule_e00354ccbff2_13 (e : Evidence) :
    applyRule check_e00354ccbff2_13 e = result check_e00354ccbff2_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e00354ccbff2_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e00354ccbff2_13.response = .yes :=
  triggered_iff check_e00354ccbff2_13 e
example : tests check_e00354ccbff2_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第十四条（节选）　献血者由当地人民政府发给国务院卫生健康主管部门制作的无偿献血证书。
事项与原文指定办理方
-/
def check_e00354ccbff2_14 : Rule :=
  ⟨"献血者", "由当地人民政府发给国务院卫生健康主管部门制作的无偿献血证书", .assignment⟩
theorem rule_e00354ccbff2_14 (e : Evidence) :
    applyRule check_e00354ccbff2_14 e = result check_e00354ccbff2_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e00354ccbff2_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e00354ccbff2_14.response = .yes :=
  triggered_iff check_e00354ccbff2_14 e
example : tests check_e00354ccbff2_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第四十八条（节选）　宠物、牲畜在道路上与车辆发生交通事故，由公安机关交通管理部门根据当事人的报案予以处理。
事项与原文指定办理方
-/
def check_01492ff1935c_48 : Rule :=
  ⟨"宠物、牲畜在道路上与车辆发生交通事故，", "由公安机关交通管理部门根据当事人的报案予以处理", .assignment⟩
theorem rule_01492ff1935c_48 (e : Evidence) :
    applyRule check_01492ff1935c_48 e = result check_01492ff1935c_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01492ff1935c_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01492ff1935c_48.response = .yes :=
  triggered_iff check_01492ff1935c_48 e
example : tests check_01492ff1935c_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第五十三条（节选）　扑救跨行政区域火灾发生的费用，由火灾发生地旗县级人民政府协商解决；
事项与原文指定办理方
-/
def check_462d6246078b_53 : Rule :=
  ⟨"扑救跨行政区域火灾发生的费用，", "由火灾发生地旗县级人民政府协商解决", .assignment⟩
theorem rule_462d6246078b_53 (e : Evidence) :
    applyRule check_462d6246078b_53 e = result check_462d6246078b_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_462d6246078b_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_462d6246078b_53.response = .yes :=
  triggered_iff check_462d6246078b_53 e
example : tests check_462d6246078b_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
