import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第二条（节选）　有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_a9176b608e05_2 : Rule :=
  ⟨"有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的", "适用其规定", .referral⟩
theorem rule_a9176b608e05_2 (e : Evidence) :
    applyRule check_a9176b608e05_2 e = result check_a9176b608e05_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9176b608e05_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9176b608e05_2.response = .yes :=
  triggered_iff check_a9176b608e05_2 e
example : tests check_a9176b608e05_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第四十二条（节选）　客运出租汽车驾驶员因侮辱、殴打乘客或者以其他方式侵害乘客合法权益，受到行政拘留处罚或者被追究刑事责任的，由交通运输部门吊销其从业资格证。
分句明示条件·完整前件与指定办理分支
-/
def check_b777bb285ffe_42 : Rule :=
  ⟨"客运出租汽车驾驶员因侮辱、殴打乘客或者以其他方式侵害乘客合法权益，受到行政拘留处罚或者被追究刑事责任的", "由交通运输部门吊销其从业资格证", .assignment⟩
theorem rule_b777bb285ffe_42 (e : Evidence) :
    applyRule check_b777bb285ffe_42 e = result check_b777bb285ffe_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b777bb285ffe_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b777bb285ffe_42.response = .yes :=
  triggered_iff check_b777bb285ffe_42 e
example : tests check_b777bb285ffe_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第二十条（节选）　需在建成后的城市道路上开设道口的，应当经规划行政主管部门批准后，报市政设施行政主管部门和公安机关交通管理部门等有关部门办理相关手续。
分句明示条件·完整前件与应办分支
-/
def check_8cac99031325_20 : Rule :=
  ⟨"需在建成后的城市道路上开设道口的", "应当经规划行政主管部门批准后，报市政设施行政主管部门和公安机关交通管理部门等有关部门办理相关手续", .duty⟩
theorem rule_8cac99031325_20 (e : Evidence) :
    applyRule check_8cac99031325_20 e = result check_8cac99031325_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8cac99031325_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8cac99031325_20.response = .yes :=
  triggered_iff check_8cac99031325_20 e
example : tests check_8cac99031325_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第二十九条（节选）　发现法律、法规等禁止发布或者传输的信息的，网络运营者应当立即停止传输，采取消除等处置措施，防止信息扩散，保存有关记录，并向有关部门报告。
分句明示条件·完整前件与应办分支
-/
def check_9dab65973c46_29 : Rule :=
  ⟨"发现法律、法规等禁止发布或者传输的信息的", "网络运营者应当立即停止传输，采取消除等处置措施，防止信息扩散，保存有关记录，并向有关部门报告", .duty⟩
theorem rule_9dab65973c46_29 (e : Evidence) :
    applyRule check_9dab65973c46_29 e = result check_9dab65973c46_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9dab65973c46_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9dab65973c46_29.response = .yes :=
  triggered_iff check_9dab65973c46_29 e
example : tests check_9dab65973c46_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第三十三条（节选）　违法建筑被鉴定为危险房屋的，依照有关法律、法规的规定处置。
分句明示条件·完整前件与适用依据分支
-/
def check_5d58f81c4c83_33 : Rule :=
  ⟨"违法建筑被鉴定为危险房屋的", "依照有关法律、法规的规定处置", .referral⟩
theorem rule_5d58f81c4c83_33 (e : Evidence) :
    applyRule check_5d58f81c4c83_33 e = result check_5d58f81c4c83_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d58f81c4c83_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d58f81c4c83_33.response = .yes :=
  triggered_iff check_5d58f81c4c83_33 e
example : tests check_5d58f81c4c83_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第十八条（节选）　已经投入使用但未设置消防安全标识、标牌的，建筑物所有人应当按照建设工程消防技术规范要求设置消防安全标识、标牌，并确保其完好有效。
分句明示条件·完整前件与应办分支
-/
def check_cc9c866624d6_18 : Rule :=
  ⟨"已经投入使用但未设置消防安全标识、标牌的", "建筑物所有人应当按照建设工程消防技术规范要求设置消防安全标识、标牌，并确保其完好有效", .duty⟩
theorem rule_cc9c866624d6_18 (e : Evidence) :
    applyRule check_cc9c866624d6_18 e = result check_cc9c866624d6_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc9c866624d6_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc9c866624d6_18.response = .yes :=
  triggered_iff check_cc9c866624d6_18 e
example : tests check_cc9c866624d6_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第五十四条（节选）　违反本条例第二十八条第三款规定，乘客无票或者持无效车票乘车的，由轨道交通经营单位按照线网最高票价补收票款；
分句明示条件·完整前件与指定办理分支
-/
def check_b805f67a0e0e_54 : Rule :=
  ⟨"违反本条例第二十八条第三款规定，乘客无票或者持无效车票乘车的", "由轨道交通经营单位按照线网最高票价补收票款", .assignment⟩
theorem rule_b805f67a0e0e_54 (e : Evidence) :
    applyRule check_b805f67a0e0e_54 e = result check_b805f67a0e0e_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b805f67a0e0e_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b805f67a0e0e_54.response = .yes :=
  triggered_iff check_b805f67a0e0e_54 e
example : tests check_b805f67a0e0e_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第二十五条（节选）　在处理道路交通安全违法行为及道路交通事故时，涉及车辆性质和驾驶证、行驶证、号牌真伪的，由公安机关交通管理部门认定；
分句明示条件·完整前件与指定办理分支
-/
def check_8c99fac24514_25 : Rule :=
  ⟨"在处理道路交通安全违法行为及道路交通事故时，涉及车辆性质和驾驶证、行驶证、号牌真伪的", "由公安机关交通管理部门认定", .assignment⟩
theorem rule_8c99fac24514_25 (e : Evidence) :
    applyRule check_8c99fac24514_25 e = result check_8c99fac24514_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c99fac24514_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c99fac24514_25.response = .yes :=
  triggered_iff check_8c99fac24514_25 e
example : tests check_8c99fac24514_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第二十三条（节选）　新建、扩建向二级保护区外集中污水处理设施排放污水的旅游度假、房地产开发和餐饮业项目的，按照阳澄湖保护区控制性规划的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_82c769c05924_23 : Rule :=
  ⟨"新建、扩建向二级保护区外集中污水处理设施排放污水的旅游度假、房地产开发和餐饮业项目的", "按照阳澄湖保护区控制性规划的规定执行", .referral⟩
theorem rule_82c769c05924_23 (e : Evidence) :
    applyRule check_82c769c05924_23 e = result check_82c769c05924_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_82c769c05924_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_82c769c05924_23.response = .yes :=
  triggered_iff check_82c769c05924_23 e
example : tests check_82c769c05924_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
