import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第二十八条（节选）　有关人民政府、管理机构、行政主管部门及其工作人员在信安湖保护工作中有玩忽职守、滥用职权、徇私舞弊行为的，由有权机关依法给予处理。
完整前件与指定办理分支
-/
def check_13b9d075f0b8_28 : Rule :=
  ⟨"有关人民政府、管理机构、行政主管部门及其工作人员在信安湖保护工作中有玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关依法给予处理", .assignment⟩
theorem rule_13b9d075f0b8_28 (e : Evidence) :
    applyRule check_13b9d075f0b8_28 e = result check_13b9d075f0b8_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_13b9d075f0b8_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_13b9d075f0b8_28.response = .yes :=
  triggered_iff check_13b9d075f0b8_28 e
example : tests check_13b9d075f0b8_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第四十一条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该地方性法规案终止审议。
完整前件与指定办理分支
-/
def check_d830d133f043_41 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的", "由主任会议向常务委员会报告，该地方性法规案终止审议", .assignment⟩
theorem rule_d830d133f043_41 (e : Evidence) :
    applyRule check_d830d133f043_41 e = result check_d830d133f043_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d830d133f043_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d830d133f043_41.response = .yes :=
  triggered_iff check_d830d133f043_41 e
example : tests check_d830d133f043_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第四十三条（节选）　在南孔文化传承发展工作中负有管理职责的政府、部门及其工作人员，存在玩忽职守、滥用职权、徇私舞弊行为的，由有权机关对负有责任的领导人员和直接责任人员依法给予处理。
完整前件与指定办理分支
-/
def check_a7216d840af1_43 : Rule :=
  ⟨"在南孔文化传承发展工作中负有管理职责的政府、部门及其工作人员，存在玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关对负有责任的领导人员和直接责任人员依法给予处理", .assignment⟩
theorem rule_a7216d840af1_43 (e : Evidence) :
    applyRule check_a7216d840af1_43 e = result check_a7216d840af1_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a7216d840af1_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a7216d840af1_43.response = .yes :=
  triggered_iff check_a7216d840af1_43 e
example : tests check_a7216d840af1_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第十九条（节选）　城市绿化各相关主管部门、城市绿地管理单位及其工作人员有玩忽职守、滥用职权、徇私舞弊行为的，由有权机关依法给予处理。
完整前件与指定办理分支
-/
def check_18d95c5a4659_19 : Rule :=
  ⟨"城市绿化各相关主管部门、城市绿地管理单位及其工作人员有玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关依法给予处理", .assignment⟩
theorem rule_18d95c5a4659_19 (e : Evidence) :
    applyRule check_18d95c5a4659_19 e = result check_18d95c5a4659_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_18d95c5a4659_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_18d95c5a4659_19.response = .yes :=
  triggered_iff check_18d95c5a4659_19 e
example : tests check_18d95c5a4659_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第三十一条（节选）　在海绵城市建设管理工作中负有监督管理职责的政府、部门、单位及其工作人员未按照本条例规定履行职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理。
完整前件与指定办理分支
-/
def check_bf81089d071e_31 : Rule :=
  ⟨"在海绵城市建设管理工作中负有监督管理职责的政府、部门、单位及其工作人员未按照本条例规定履行职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理", .assignment⟩
theorem rule_bf81089d071e_31 (e : Evidence) :
    applyRule check_bf81089d071e_31 e = result check_bf81089d071e_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf81089d071e_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf81089d071e_31.response = .yes :=
  triggered_iff check_bf81089d071e_31 e
example : tests check_bf81089d071e_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
