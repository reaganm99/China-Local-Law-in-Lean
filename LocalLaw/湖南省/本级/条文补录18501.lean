import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第三十七条（节选）　违反本条例规定，乡镇人民政府有下列行为之一的，由县（市、区）人民政府责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_a3165bd450e6_37 : Rule :=
  ⟨"违反本条例规定，乡镇人民政府有下列行为之一的", "由县（市、区）人民政府责令改正", .assignment⟩
theorem rule_a3165bd450e6_37 (e : Evidence) :
    applyRule check_a3165bd450e6_37 e = result check_a3165bd450e6_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3165bd450e6_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3165bd450e6_37.response = .yes :=
  triggered_iff check_a3165bd450e6_37 e
example : tests check_a3165bd450e6_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第四十八条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_27397d0c188a_48 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_27397d0c188a_48 (e : Evidence) :
    applyRule check_27397d0c188a_48 e = result check_27397d0c188a_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27397d0c188a_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27397d0c188a_48.response = .yes :=
  triggered_iff check_27397d0c188a_48 e
example : tests check_27397d0c188a_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第十七条（节选）　设区的市、自治州、县（市、区）人民政府农业农村、林业、卫生健康行政主管部门应当对本行政区域内一类、二类外来物种进行长期跟踪监测，发现造成或者可能造成生产、生物、生态危害的，应当及时报告本级人民政府，并逐级上报至省人民政府农业农村、林业、卫生健康行政主管部门。
按条内指引核对完整前件与应办分支
-/
def check_a23e6517915b_17 : Rule :=
  ⟨"设区的市、自治州、县（市、区）人民政府农业农村、林业、卫生健康行政主管部门应当对本行政区域内一类、二类外来物种进行长期跟踪监测，发现造成或者可能造成生产、生物、生态危害的", "应当及时报告本级人民政府，并逐级上报至省人民政府农业农村、林业、卫生健康行政主管部门", .duty⟩
theorem rule_a23e6517915b_17 (e : Evidence) :
    applyRule check_a23e6517915b_17 e = result check_a23e6517915b_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a23e6517915b_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a23e6517915b_17.response = .yes :=
  triggered_iff check_a23e6517915b_17 e
example : tests check_a23e6517915b_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第十六条（节选）　有前款行为的，由公路管理机构依照《公路法》的有关规定处理。
按条内指引核对完整前件与指定办理分支
-/
def check_34628f8b2e6d_16 : Rule :=
  ⟨"有前款行为的", "由公路管理机构依照《公路法》的有关规定处理", .assignment⟩
theorem rule_34628f8b2e6d_16 (e : Evidence) :
    applyRule check_34628f8b2e6d_16 e = result check_34628f8b2e6d_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34628f8b2e6d_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34628f8b2e6d_16.response = .yes :=
  triggered_iff check_34628f8b2e6d_16 e
example : tests check_34628f8b2e6d_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第十九条（节选）　用人单位有下列情形之一的，由县级以上总工会移送同级人力资源社会保障部门责令限期改正，依法予以处理。
按条内指引核对完整前件与指定办理分支
-/
def check_e849a244c811_19 : Rule :=
  ⟨"用人单位有下列情形之一的", "由县级以上总工会移送同级人力资源社会保障部门责令限期改正，依法予以处理", .assignment⟩
theorem rule_e849a244c811_19 (e : Evidence) :
    applyRule check_e849a244c811_19 e = result check_e849a244c811_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e849a244c811_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e849a244c811_19.response = .yes :=
  triggered_iff check_e849a244c811_19 e
example : tests check_e849a244c811_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第三十二条（节选）　在保护区内，不得新建、扩建索道、缆车、有轨电车、升降梯、办公楼、培训中心、宾馆、酒店、招待所、疗养院、商场、仓库、文化体育、居民住宅、开发区等污染环境、破坏景观、妨碍游览的建设项目和设施，已经建设的，应当按照风景名胜区规划，逐步迁出。
按条内指引核对完整前件与应办分支
-/
def check_74947b0dd3d5_32 : Rule :=
  ⟨"在保护区内，不得新建、扩建索道、缆车、有轨电车、升降梯、办公楼、培训中心、宾馆、酒店、招待所、疗养院、商场、仓库、文化体育、居民住宅、开发区等污染环境、破坏景观、妨碍游览的建设项目和设施，已经建设的", "应当按照风景名胜区规划，逐步迁出", .duty⟩
theorem rule_74947b0dd3d5_32 (e : Evidence) :
    applyRule check_74947b0dd3d5_32 e = result check_74947b0dd3d5_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_74947b0dd3d5_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_74947b0dd3d5_32.response = .yes :=
  triggered_iff check_74947b0dd3d5_32 e
example : tests check_74947b0dd3d5_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第十三条（节选）　县级以上人民政府财政部门应当在本级人民代表大会会议举行的三十日前，将本级预算草案的初步方案提交本级人民代表大会财政经济委员会进行初步审查，县级以上人民代表大会财政经济委员会进行初步审查时，本级人民政府相关部门负责人应当到会说明情况，听取审议意见。
按条内指引核对完整前件与应办分支
-/
def check_7f6c61f49d03_13 : Rule :=
  ⟨"县级以上人民政府财政部门应当在本级人民代表大会会议举行的三十日前，将本级预算草案的初步方案提交本级人民代表大会财政经济委员会进行初步审查，县级以上人民代表大会财政经济委员会进行初步审查时", "本级人民政府相关部门负责人应当到会说明情况，听取审议意见", .duty⟩
theorem rule_7f6c61f49d03_13 (e : Evidence) :
    applyRule check_7f6c61f49d03_13 e = result check_7f6c61f49d03_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f6c61f49d03_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f6c61f49d03_13.response = .yes :=
  triggered_iff check_7f6c61f49d03_13 e
example : tests check_7f6c61f49d03_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第三十条（节选）　在突发水污染事件和藻类爆发高峰期及汛期等特殊时段，县级以上人民政府生态环境、水行政和卫生健康等主管部门以及有关单位应当扩大监测范围，增加监测频次和项目，及时掌握饮用水水质水量状况，发现异常情况的，应当及时向本级人民政府报告，并采取有效措施防止污染饮用水水源。
按条内指引核对完整前件与应办分支
-/
def check_f37370784f9c_30 : Rule :=
  ⟨"在突发水污染事件和藻类爆发高峰期及汛期等特殊时段，县级以上人民政府生态环境、水行政和卫生健康等主管部门以及有关单位应当扩大监测范围，增加监测频次和项目，及时掌握饮用水水质水量状况，发现异常情况的", "应当及时向本级人民政府报告，并采取有效措施防止污染饮用水水源", .duty⟩
theorem rule_f37370784f9c_30 (e : Evidence) :
    applyRule check_f37370784f9c_30 e = result check_f37370784f9c_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f37370784f9c_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f37370784f9c_30.response = .yes :=
  triggered_iff check_f37370784f9c_30 e
example : tests check_f37370784f9c_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
