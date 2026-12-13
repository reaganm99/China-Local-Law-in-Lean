import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第十条（节选）　人体器官捐献协调员管理办法由省人民政府制定。
事项与原文指定办理方
-/
def check_f66958f37e39_10 : Rule :=
  ⟨"人体器官捐献协调员管理办法", "由省人民政府制定", .assignment⟩
theorem rule_f66958f37e39_10 (e : Evidence) :
    applyRule check_f66958f37e39_10 e = result check_f66958f37e39_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f66958f37e39_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f66958f37e39_10.response = .yes :=
  triggered_iff check_f66958f37e39_10 e
example : tests check_f66958f37e39_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第十四条（节选）　畜禽标识由饲养动物的单位和个人按照国家和省有关规定申领并加施。
事项与原文指定办理方
-/
def check_9375f55d4569_14 : Rule :=
  ⟨"畜禽标识", "由饲养动物的单位和个人按照国家和省有关规定申领并加施", .assignment⟩
theorem rule_9375f55d4569_14 (e : Evidence) :
    applyRule check_9375f55d4569_14 e = result check_9375f55d4569_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9375f55d4569_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9375f55d4569_14.response = .yes :=
  triggered_iff check_9375f55d4569_14 e
example : tests check_9375f55d4569_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第三条（节选）　县乡两级人民代表大会的代表，由选民直接选举。
事项与原文指定办理方
-/
def check_1baae04b3e56_3 : Rule :=
  ⟨"县乡两级人民代表大会的代表，", "由选民直接选举", .assignment⟩
theorem rule_1baae04b3e56_3 (e : Evidence) :
    applyRule check_1baae04b3e56_3 e = result check_1baae04b3e56_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1baae04b3e56_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1baae04b3e56_3.response = .yes :=
  triggered_iff check_1baae04b3e56_3 e
example : tests check_1baae04b3e56_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第十九条（节选）　无能力管护或者自愿委托管护的个人所有天然林，由县级人民政府林业主管部门或者其委托的单位统一管护，履行管护责任。
事项与原文指定办理方
-/
def check_a4ed74d30762_19 : Rule :=
  ⟨"无能力管护或者自愿委托管护的个人所有天然林，", "由县级人民政府林业主管部门或者其委托的单位统一管护，履行管护责任", .assignment⟩
theorem rule_a4ed74d30762_19 (e : Evidence) :
    applyRule check_a4ed74d30762_19 e = result check_a4ed74d30762_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4ed74d30762_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4ed74d30762_19.response = .yes :=
  triggered_iff check_a4ed74d30762_19 e
example : tests check_a4ed74d30762_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第三十三条（节选）　本办法第二十七条至第三十二条规定的行政处罚由市场监督管理部门依照国务院规定的职权范围决定。
事项与原文指定办理方
-/
def check_eb8144c73feb_33 : Rule :=
  ⟨"本办法第二十七条至第三十二条规定的行政处罚", "由市场监督管理部门依照国务院规定的职权范围决定", .assignment⟩
theorem rule_eb8144c73feb_33 (e : Evidence) :
    applyRule check_eb8144c73feb_33 e = result check_eb8144c73feb_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb8144c73feb_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb8144c73feb_33.response = .yes :=
  triggered_iff check_eb8144c73feb_33 e
example : tests check_eb8144c73feb_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第十四条（节选）　城镇重度残疾人参加城镇居民基本医疗保险和农村残疾人参加新型农村合作医疗的，其个人缴费部分由县级以上人民政府给予补贴。
事项与原文指定办理方
-/
def check_b335d74bc9ca_14 : Rule :=
  ⟨"城镇重度残疾人参加城镇居民基本医疗保险和农村残疾人参加新型农村合作医疗的，其个人缴费部分", "由县级以上人民政府给予补贴", .assignment⟩
theorem rule_b335d74bc9ca_14 (e : Evidence) :
    applyRule check_b335d74bc9ca_14 e = result check_b335d74bc9ca_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b335d74bc9ca_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b335d74bc9ca_14.response = .yes :=
  triggered_iff check_b335d74bc9ca_14 e
example : tests check_b335d74bc9ca_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第二十二条（节选）　其成员由同级卫生健康主管部门提出人选，报同级人民政府聘任。
事项与原文指定办理方
-/
def check_55aa4e3a1c75_22 : Rule :=
  ⟨"其成员", "由同级卫生健康主管部门提出人选，报同级人民政府聘任", .assignment⟩
theorem rule_55aa4e3a1c75_22 (e : Evidence) :
    applyRule check_55aa4e3a1c75_22 e = result check_55aa4e3a1c75_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_55aa4e3a1c75_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_55aa4e3a1c75_22.response = .yes :=
  triggered_iff check_55aa4e3a1c75_22 e
example : tests check_55aa4e3a1c75_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第二十条（节选）　居民委员会成员候选人由社区党组织或者十名以上选民联合提名推荐。
事项与原文指定办理方
-/
def check_a588f2b4c5d3_20 : Rule :=
  ⟨"居民委员会成员候选人", "由社区党组织或者十名以上选民联合提名推荐", .assignment⟩
theorem rule_a588f2b4c5d3_20 (e : Evidence) :
    applyRule check_a588f2b4c5d3_20 e = result check_a588f2b4c5d3_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a588f2b4c5d3_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a588f2b4c5d3_20.response = .yes :=
  triggered_iff check_a588f2b4c5d3_20 e
example : tests check_a588f2b4c5d3_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第十八条（节选）　村民委员会成员候选人由村党组织或者登记参加选举的村民提名推荐。
事项与原文指定办理方
-/
def check_1fce0984abe0_18 : Rule :=
  ⟨"村民委员会成员候选人", "由村党组织或者登记参加选举的村民提名推荐", .assignment⟩
theorem rule_1fce0984abe0_18 (e : Evidence) :
    applyRule check_1fce0984abe0_18 e = result check_1fce0984abe0_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1fce0984abe0_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1fce0984abe0_18.response = .yes :=
  triggered_iff check_1fce0984abe0_18 e
example : tests check_1fce0984abe0_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第三十七条（节选）　汉江流域县级以上人民政府在本行政区域外设置饮用水取水口的，其饮用水水源保护区的划定及保护，由有关人民政府协商提出方案，报省人民政府批准；
事项与原文指定办理方
-/
def check_c678db679fa1_37 : Rule :=
  ⟨"汉江流域县级以上人民政府在本行政区域外设置饮用水取水口的，其饮用水水源保护区的划定及保护，", "由有关人民政府协商提出方案，报省人民政府批准", .assignment⟩
theorem rule_c678db679fa1_37 (e : Evidence) :
    applyRule check_c678db679fa1_37 e = result check_c678db679fa1_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c678db679fa1_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c678db679fa1_37.response = .yes :=
  triggered_iff check_c678db679fa1_37 e
example : tests check_c678db679fa1_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第六十二条（节选）　电梯等属于业主共有的特种设备，由物业服务企业或者业主根据物业服务合同约定，按照特种设备管理法律、法规的有关规定，委托专业服务单位负责定期维护、保养，确保使用安全。
事项与原文指定办理方
-/
def check_298c3d502484_62 : Rule :=
  ⟨"电梯等属于业主共有的特种设备，", "由物业服务企业或者业主根据物业服务合同约定，按照特种设备管理法律、法规的有关规定，委托专业服务单位负责定期维护、保养，确保使用安全", .assignment⟩
theorem rule_298c3d502484_62 (e : Evidence) :
    applyRule check_298c3d502484_62 e = result check_298c3d502484_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_298c3d502484_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_298c3d502484_62.response = .yes :=
  triggered_iff check_298c3d502484_62 e
example : tests check_298c3d502484_62 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第三十二条（节选）　申请鲜食、爆裂玉米的种子生产经营许可证的，除品种条件外，按照非主要农作物种子的许可条件办理，由省人民政府农业农村主管部门核发。
事项与原文指定办理方
-/
def check_359a14a5b043_32 : Rule :=
  ⟨"申请鲜食、爆裂玉米的种子生产经营许可证的，除品种条件外，按照非主要农作物种子的许可条件办理，", "由省人民政府农业农村主管部门核发", .assignment⟩
theorem rule_359a14a5b043_32 (e : Evidence) :
    applyRule check_359a14a5b043_32 e = result check_359a14a5b043_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_359a14a5b043_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_359a14a5b043_32.response = .yes :=
  triggered_iff check_359a14a5b043_32 e
example : tests check_359a14a5b043_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第十四条（节选）　统计检查员由省统计主管部门发给《统计检查证》，统计检查机构或统计检查员，在规定的职权范围内行使统计检查权。
事项与原文指定办理方
-/
def check_a92d71086f35_14 : Rule :=
  ⟨"统计检查员", "由省统计主管部门发给《统计检查证》，统计检查机构或统计检查员，在规定的职权范围内行使统计检查权", .assignment⟩
theorem rule_a92d71086f35_14 (e : Evidence) :
    applyRule check_a92d71086f35_14 e = result check_a92d71086f35_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a92d71086f35_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a92d71086f35_14.response = .yes :=
  triggered_iff check_a92d71086f35_14 e
example : tests check_a92d71086f35_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第二十四条（节选）　经批准设立的血防专科医院的人员经费由同级财政予以保障。
事项与原文指定办理方
-/
def check_3a961b5359b9_24 : Rule :=
  ⟨"经批准设立的血防专科医院的人员经费", "由同级财政予以保障", .assignment⟩
theorem rule_3a961b5359b9_24 (e : Evidence) :
    applyRule check_3a961b5359b9_24 e = result check_3a961b5359b9_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a961b5359b9_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a961b5359b9_24.response = .yes :=
  triggered_iff check_3a961b5359b9_24 e
example : tests check_3a961b5359b9_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
