import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第二条（节选）　长沙市人民代表大会常务委员会制定、修改和废止地方性法规需要举行立法听证的，适用本办法。
完整前件与适用依据分支
-/
def check_159bd244cdb1_2 : Rule :=
  ⟨"长沙市人民代表大会常务委员会制定、修改和废止地方性法规需要举行立法听证的", "适用本办法", .referral⟩
theorem rule_159bd244cdb1_2 (e : Evidence) :
    applyRule check_159bd244cdb1_2 e = result check_159bd244cdb1_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_159bd244cdb1_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_159bd244cdb1_2.response = .yes :=
  triggered_iff check_159bd244cdb1_2 e
example : tests check_159bd244cdb1_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第二十五条（节选）　有（一）、（二）项情形的，应当在管委会规定的时间内提取。
完整前件与应办分支
-/
def check_1d3b17c1168b_25 : Rule :=
  ⟨"有（一）、（二）项情形的", "应当在管委会规定的时间内提取", .duty⟩
theorem rule_1d3b17c1168b_25 (e : Evidence) :
    applyRule check_1d3b17c1168b_25 e = result check_1d3b17c1168b_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d3b17c1168b_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d3b17c1168b_25.response = .yes :=
  triggered_iff check_1d3b17c1168b_25 e
example : tests check_1d3b17c1168b_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第四十二条（节选）　违反本条例其他规定，法律、法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_3b7e8ad42dc8_42 : Rule :=
  ⟨"违反本条例其他规定，法律、法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_3b7e8ad42dc8_42 (e : Evidence) :
    applyRule check_3b7e8ad42dc8_42 e = result check_3b7e8ad42dc8_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3b7e8ad42dc8_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3b7e8ad42dc8_42.response = .yes :=
  triggered_iff check_3b7e8ad42dc8_42 e
example : tests check_3b7e8ad42dc8_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律、法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_d905177eea96_49 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_d905177eea96_49 (e : Evidence) :
    applyRule check_d905177eea96_49 e = result check_d905177eea96_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d905177eea96_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d905177eea96_49.response = .yes :=
  triggered_iff check_d905177eea96_49 e
example : tests check_d905177eea96_49 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第四十一条（节选）　综合管廊的规划、建设、运行维护、信息及档案等管理活动，本章未作规定的，按其他章的规定执行。
完整前件与适用依据分支
-/
def check_526bc4b7236d_41 : Rule :=
  ⟨"综合管廊的规划、建设、运行维护、信息及档案等管理活动，本章未作规定的", "按其他章的规定执行", .referral⟩
theorem rule_526bc4b7236d_41 (e : Evidence) :
    applyRule check_526bc4b7236d_41 e = result check_526bc4b7236d_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_526bc4b7236d_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_526bc4b7236d_41.response = .yes :=
  triggered_iff check_526bc4b7236d_41 e
example : tests check_526bc4b7236d_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第四十三条（节选）　违反本条例第十五条第二款第二项规定，未按核准的运输线路或者时间运输的，按照有关规定处理。
完整前件与适用依据分支
-/
def check_936d43f730bf_43 : Rule :=
  ⟨"违反本条例第十五条第二款第二项规定，未按核准的运输线路或者时间运输的", "按照有关规定处理", .referral⟩
theorem rule_936d43f730bf_43 (e : Evidence) :
    applyRule check_936d43f730bf_43 e = result check_936d43f730bf_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_936d43f730bf_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_936d43f730bf_43.response = .yes :=
  triggered_iff check_936d43f730bf_43 e
example : tests check_936d43f730bf_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第四十三条（节选）　城市绿化行政主管部门和其他有关行政主管部门工作人员在城市绿化管理工作中违反本条例的规定，不依法履行职责的，依照《中华人民共和国监察法》有关规定处置。
完整前件与适用依据分支
-/
def check_d1bb891ad64f_43 : Rule :=
  ⟨"城市绿化行政主管部门和其他有关行政主管部门工作人员在城市绿化管理工作中违反本条例的规定，不依法履行职责的", "依照《中华人民共和国监察法》有关规定处置", .referral⟩
theorem rule_d1bb891ad64f_43 (e : Evidence) :
    applyRule check_d1bb891ad64f_43 e = result check_d1bb891ad64f_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d1bb891ad64f_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d1bb891ad64f_43.response = .yes :=
  triggered_iff check_d1bb891ad64f_43 e
example : tests check_d1bb891ad64f_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第三十九条（节选）　相关部门及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的，由相应主管机关按照规定给予处理。
完整前件与指定办理分支
-/
def check_e183ce488332_39 : Rule :=
  ⟨"相关部门及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的", "由相应主管机关按照规定给予处理", .assignment⟩
theorem rule_e183ce488332_39 (e : Evidence) :
    applyRule check_e183ce488332_39 e = result check_e183ce488332_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e183ce488332_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e183ce488332_39.response = .yes :=
  triggered_iff check_e183ce488332_39 e
example : tests check_e183ce488332_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第七条（节选）　未设立湿地保护机构或者组织的，由乡（镇）人民政府、街道办事处按照属地管理原则负责湿地日常监督管理工作。
完整前件与指定办理分支
-/
def check_b8f0e46ee953_7 : Rule :=
  ⟨"未设立湿地保护机构或者组织的", "由乡（镇）人民政府、街道办事处按照属地管理原则负责湿地日常监督管理工作", .assignment⟩
theorem rule_b8f0e46ee953_7 (e : Evidence) :
    applyRule check_b8f0e46ee953_7 e = result check_b8f0e46ee953_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8f0e46ee953_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8f0e46ee953_7.response = .yes :=
  triggered_iff check_b8f0e46ee953_7 e
example : tests check_b8f0e46ee953_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
