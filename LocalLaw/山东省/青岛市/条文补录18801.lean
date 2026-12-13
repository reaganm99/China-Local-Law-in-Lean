import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第五十三条（节选）　本条例施行前，已经在公安机关交通管理部门备案的提供经营服务的停车场，由公安机关交通管理部门参照第五十二条规定组织采集、录入停车场的相关材料。
事项与原文指定办理方
-/
def check_709e18a77cb9_53 : Rule :=
  ⟨"本条例施行前，已经在公安机关交通管理部门备案的提供经营服务的停车场，", "由公安机关交通管理部门参照第五十二条规定组织采集、录入停车场的相关材料", .assignment⟩
theorem rule_709e18a77cb9_53 (e : Evidence) :
    applyRule check_709e18a77cb9_53 e = result check_709e18a77cb9_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_709e18a77cb9_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_709e18a77cb9_53.response = .yes :=
  triggered_iff check_709e18a77cb9_53 e
example : tests check_709e18a77cb9_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第十六条（节选）　对职业中介机构、职业技能培训机构、职业技能考核鉴定机构遵守职业中介、职业技能培训、职业技能考核鉴定的情况实施劳动保障监察，由负责其许可或者备案的人力资源和社会保障行政部门管辖。
事项与原文指定办理方
-/
def check_fd76a97fb452_16 : Rule :=
  ⟨"对职业中介机构、职业技能培训机构、职业技能考核鉴定机构遵守职业中介、职业技能培训、职业技能考核鉴定的情况实施劳动保障监察，", "由负责其许可或者备案的人力资源和社会保障行政部门管辖", .assignment⟩
theorem rule_fd76a97fb452_16 (e : Evidence) :
    applyRule check_fd76a97fb452_16 e = result check_fd76a97fb452_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd76a97fb452_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd76a97fb452_16.response = .yes :=
  triggered_iff check_fd76a97fb452_16 e
example : tests check_fd76a97fb452_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第十九条（节选）　承租人无工作单位者，由出租单位直接收取，承租人也可集体汇缴或自行缴纳。
事项与原文指定办理方
-/
def check_4b8f453a6c21_19 : Rule :=
  ⟨"承租人无工作单位者，", "由出租单位直接收取，承租人也可集体汇缴或自行缴纳", .assignment⟩
theorem rule_4b8f453a6c21_19 (e : Evidence) :
    applyRule check_4b8f453a6c21_19 e = result check_4b8f453a6c21_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b8f453a6c21_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b8f453a6c21_19.response = .yes :=
  triggered_iff check_4b8f453a6c21_19 e
example : tests check_4b8f453a6c21_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第五十二条（节选）　对拒不整改或者整改中弄虚作假的单位，由有关主管部门按照规定追究责任。
事项与原文指定办理方
-/
def check_f4da8b1917eb_52 : Rule :=
  ⟨"对拒不整改或者整改中弄虚作假的单位，", "由有关主管部门按照规定追究责任", .assignment⟩
theorem rule_f4da8b1917eb_52 (e : Evidence) :
    applyRule check_f4da8b1917eb_52 e = result check_f4da8b1917eb_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f4da8b1917eb_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f4da8b1917eb_52.response = .yes :=
  triggered_iff check_f4da8b1917eb_52 e
example : tests check_f4da8b1917eb_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第三十条（节选）　违反本条例规定,利用或者变相利用志愿服务组织、志愿者或者以志愿服务组织、志愿者、志愿服务活动的名义进行非法活动或者营利性活动的,由民政、工商行政管理、劳动、公安等部门按照各自职责依法处理。
事项与原文指定办理方
-/
def check_7c01f934b1eb_30 : Rule :=
  ⟨"违反本条例规定,利用或者变相利用志愿服务组织、志愿者或者以志愿服务组织、志愿者、志愿服务活动的名义进行非法活动或者营利性活动的,", "由民政、工商行政管理、劳动、公安等部门按照各自职责依法处理", .assignment⟩
theorem rule_7c01f934b1eb_30 (e : Evidence) :
    applyRule check_7c01f934b1eb_30 e = result check_7c01f934b1eb_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c01f934b1eb_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c01f934b1eb_30.response = .yes :=
  triggered_iff check_7c01f934b1eb_30 e
example : tests check_7c01f934b1eb_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第二十条（节选）　年审期间需要出海作业的,由负责年审的渔业行政主管部门出具临时证明。
事项与原文指定办理方
-/
def check_0072a0012f50_20 : Rule :=
  ⟨"年审期间需要出海作业的,", "由负责年审的渔业行政主管部门出具临时证明", .assignment⟩
theorem rule_0072a0012f50_20 (e : Evidence) :
    applyRule check_0072a0012f50_20 e = result check_0072a0012f50_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0072a0012f50_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0072a0012f50_20.response = .yes :=
  triggered_iff check_0072a0012f50_20 e
example : tests check_0072a0012f50_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第四十三条（节选）　违反本条例规定,对渔业资源造成损失的,由渔业行政主管部门责令侵害人按照有关规定缴纳渔业资源损失赔偿费。
事项与原文指定办理方
-/
def check_0072a0012f50_43 : Rule :=
  ⟨"违反本条例规定,对渔业资源造成损失的,", "由渔业行政主管部门责令侵害人按照有关规定缴纳渔业资源损失赔偿费", .assignment⟩
theorem rule_0072a0012f50_43 (e : Evidence) :
    applyRule check_0072a0012f50_43 e = result check_0072a0012f50_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0072a0012f50_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0072a0012f50_43.response = .yes :=
  triggered_iff check_0072a0012f50_43 e
example : tests check_0072a0012f50_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第四十四条（节选）　违反本条例其他规定的,由渔业行政主管部门及其所属的渔政、渔船渔港监督管理机构以及畜牧、市场监管等部门按照职责权限依法予以处罚。
事项与原文指定办理方
-/
def check_0072a0012f50_44 : Rule :=
  ⟨"违反本条例其他规定的,", "由渔业行政主管部门及其所属的渔政、渔船渔港监督管理机构以及畜牧、市场监管等部门按照职责权限依法予以处罚", .assignment⟩
theorem rule_0072a0012f50_44 (e : Evidence) :
    applyRule check_0072a0012f50_44 e = result check_0072a0012f50_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0072a0012f50_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0072a0012f50_44.response = .yes :=
  triggered_iff check_0072a0012f50_44 e
example : tests check_0072a0012f50_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3
原文节选
第二条（节选）　建成区范围由所在区人民政府划定并向社会公布。
事项与原文指定办理方
-/
def check_927fb20ea6c5_2 : Rule :=
  ⟨"建成区范围", "由所在区人民政府划定并向社会公布", .assignment⟩
theorem rule_927fb20ea6c5_2 (e : Evidence) :
    applyRule check_927fb20ea6c5_2 e = result check_927fb20ea6c5_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_927fb20ea6c5_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_927fb20ea6c5_2.response = .yes :=
  triggered_iff check_927fb20ea6c5_2 e
example : tests check_927fb20ea6c5_2 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第九条（节选）　理事会、监事会由会员代表大会选举产生，向会员代表大会负责并报告工作，接受其监督。
事项与原文指定办理方
-/
def check_f178e0000861_9 : Rule :=
  ⟨"理事会、监事会", "由会员代表大会选举产生，向会员代表大会负责并报告工作，接受其监督", .assignment⟩
theorem rule_f178e0000861_9 (e : Evidence) :
    applyRule check_f178e0000861_9 e = result check_f178e0000861_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f178e0000861_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f178e0000861_9.response = .yes :=
  triggered_iff check_f178e0000861_9 e
example : tests check_f178e0000861_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第六十一条（节选）　有轨电车的运营管理与服务参照本条例执行，有关行政处罚由县级以上交通运输行政主管部门依据本条例有关规定实施。
事项与原文指定办理方
-/
def check_b80a31a8a63a_61 : Rule :=
  ⟨"有轨电车的运营管理与服务参照本条例执行，有关行政处罚", "由县级以上交通运输行政主管部门依据本条例有关规定实施", .assignment⟩
theorem rule_b80a31a8a63a_61 (e : Evidence) :
    applyRule check_b80a31a8a63a_61 e = result check_b80a31a8a63a_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b80a31a8a63a_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b80a31a8a63a_61.response = .yes :=
  triggered_iff check_b80a31a8a63a_61 e
example : tests check_b80a31a8a63a_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
