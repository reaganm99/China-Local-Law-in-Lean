import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第三十条（节选）　负有监督管理职责的部门及其工作人员在养犬管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法追究责任。
追责前提及认定核对
-/
def check_56534298c201_30 : Rule :=
  ⟨"负有监督管理职责的部门及其工作人员在养犬管理工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法追究责任", .liability⟩
theorem rule_56534298c201_30 (e : Evidence) :
    inspectCase check_56534298c201_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56534298c201_30.situation = .yes ∧ e.responseScope check_56534298c201_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56534298c201_30.branch e = .yes ∧
    e.record check_56534298c201_30.branch check_56534298c201_30.response = .yes :=
  documented_iff check_56534298c201_30 e
example : tests check_56534298c201_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第四十三条（节选）　违反本条例规定的行为，国家和自治区有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_088866b86a31_43 : Rule :=
  ⟨"违反本条例规定的行为，国家和自治区有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_088866b86a31_43 (e : Evidence) :
    inspectCase check_088866b86a31_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_088866b86a31_43.situation = .yes ∧ e.responseScope check_088866b86a31_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_088866b86a31_43.branch e = .yes ∧
    e.record check_088866b86a31_43.branch check_088866b86a31_43.response = .yes :=
  documented_iff check_088866b86a31_43 e
example : tests check_088866b86a31_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第二十五条（节选）　违反本条例规定的行为，国务院《古树名木保护条例》和有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_0f193815e908_25 : Rule :=
  ⟨"违反本条例规定的行为，国务院《古树名木保护条例》和有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_0f193815e908_25 (e : Evidence) :
    inspectCase check_0f193815e908_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f193815e908_25.situation = .yes ∧ e.responseScope check_0f193815e908_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f193815e908_25.branch e = .yes ∧
    e.record check_0f193815e908_25.branch check_0f193815e908_25.response = .yes :=
  documented_iff check_0f193815e908_25 e
example : tests check_0f193815e908_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第三十二条（节选）　违反本条例规定的行为，《中华人民共和国城市房地产管理法》和有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_fc7e751185bc_32 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国城市房地产管理法》和有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_fc7e751185bc_32 (e : Evidence) :
    inspectCase check_fc7e751185bc_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc7e751185bc_32.situation = .yes ∧ e.responseScope check_fc7e751185bc_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc7e751185bc_32.branch e = .yes ∧
    e.record check_fc7e751185bc_32.branch check_fc7e751185bc_32.response = .yes :=
  documented_iff check_fc7e751185bc_32 e
example : tests check_fc7e751185bc_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第四十五条（节选）　违反本条例第三十三条规定，临时占用城市绿地或者砍伐、移植、修剪树木未设置告示牌的，责令限期改正。
责令事项及前提核对
-/
def check_e4c762e9c138_45 : Rule :=
  ⟨"违反本条例第三十三条规定，临时占用城市绿地或者砍伐、移植、修剪树木未设置告示牌的", "责令限期改正", .rectify⟩
theorem rule_e4c762e9c138_45 (e : Evidence) :
    inspectCase check_e4c762e9c138_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c762e9c138_45.situation = .yes ∧ e.responseScope check_e4c762e9c138_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c762e9c138_45.branch e = .yes ∧
    e.record check_e4c762e9c138_45.branch check_e4c762e9c138_45.response = .yes :=
  documented_iff check_e4c762e9c138_45 e
example : tests check_e4c762e9c138_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第四十七条（节选）　违反本条例第二十三条规定，城市绿地保护管理责任人不履行职责，造成绿化植物死亡、绿地损毁的，责令限期恢复绿地，通报批评。
责令事项及前提核对
-/
def check_e4c762e9c138_47 : Rule :=
  ⟨"违反本条例第二十三条规定，城市绿地保护管理责任人不履行职责，造成绿化植物死亡、绿地损毁的", "责令限期恢复绿地，通报批评", .rectify⟩
theorem rule_e4c762e9c138_47 (e : Evidence) :
    inspectCase check_e4c762e9c138_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c762e9c138_47.situation = .yes ∧ e.responseScope check_e4c762e9c138_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c762e9c138_47.branch e = .yes ∧
    e.record check_e4c762e9c138_47.branch check_e4c762e9c138_47.response = .yes :=
  documented_iff check_e4c762e9c138_47 e
example : tests check_e4c762e9c138_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第四十八条（节选）　临时占用绿地未办理延长审批手续或者临时占用绿地期满不退还的，责令限期改正，退还绿地，恢复绿地原状，按每平方米二千元的标准处以罚款。
责令事项及前提核对
-/
def check_e4c762e9c138_48 : Rule :=
  ⟨"临时占用绿地未办理延长审批手续或者临时占用绿地期满不退还的", "责令限期改正，退还绿地，恢复绿地原状，按每平方米二千元的标准处以罚款", .rectify⟩
theorem rule_e4c762e9c138_48 (e : Evidence) :
    inspectCase check_e4c762e9c138_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c762e9c138_48.situation = .yes ∧ e.responseScope check_e4c762e9c138_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c762e9c138_48.branch e = .yes ∧
    e.record check_e4c762e9c138_48.branch check_e4c762e9c138_48.response = .yes :=
  documented_iff check_e4c762e9c138_48 e
example : tests check_e4c762e9c138_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第四十九条（节选）　违反本条例第二十七条规定，砍伐树木的，责令停止侵害，按照“砍一栽七”的原则补植相同种类和相近规格的树木，保证成活，并处所伐树木价值五倍的罚款。
责令事项及前提核对
-/
def check_e4c762e9c138_49 : Rule :=
  ⟨"违反本条例第二十七条规定，砍伐树木的", "责令停止侵害，按照“砍一栽七”的原则补植相同种类和相近规格的树木，保证成活，并处所伐树木价值五倍的罚款", .rectify⟩
theorem rule_e4c762e9c138_49 (e : Evidence) :
    inspectCase check_e4c762e9c138_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c762e9c138_49.situation = .yes ∧ e.responseScope check_e4c762e9c138_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c762e9c138_49.branch e = .yes ∧
    e.record check_e4c762e9c138_49.branch check_e4c762e9c138_49.response = .yes :=
  documented_iff check_e4c762e9c138_49 e
example : tests check_e4c762e9c138_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第五十条（节选）　违反本条例第二十七条规定，移植树木的，责令限期改正，按照每一株树木一千元以上三千元以下的标准处以罚款。
责令事项及前提核对
-/
def check_e4c762e9c138_50 : Rule :=
  ⟨"违反本条例第二十七条规定，移植树木的", "责令限期改正，按照每一株树木一千元以上三千元以下的标准处以罚款", .rectify⟩
theorem rule_e4c762e9c138_50 (e : Evidence) :
    inspectCase check_e4c762e9c138_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c762e9c138_50.situation = .yes ∧ e.responseScope check_e4c762e9c138_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c762e9c138_50.branch e = .yes ∧
    e.record check_e4c762e9c138_50.branch check_e4c762e9c138_50.response = .yes :=
  documented_iff check_e4c762e9c138_50 e
example : tests check_e4c762e9c138_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第五十一条（节选）　违反本条例第三十条规定，修剪城市绿地范围内树木的，责令停止侵害，按照每株树木五百元以上一千元以下的标准处以罚款。
责令事项及前提核对
-/
def check_e4c762e9c138_51 : Rule :=
  ⟨"违反本条例第三十条规定，修剪城市绿地范围内树木的", "责令停止侵害，按照每株树木五百元以上一千元以下的标准处以罚款", .rectify⟩
theorem rule_e4c762e9c138_51 (e : Evidence) :
    inspectCase check_e4c762e9c138_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c762e9c138_51.situation = .yes ∧ e.responseScope check_e4c762e9c138_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c762e9c138_51.branch e = .yes ∧
    e.record check_e4c762e9c138_51.branch check_e4c762e9c138_51.response = .yes :=
  documented_iff check_e4c762e9c138_51 e
example : tests check_e4c762e9c138_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第五十四条（节选）　违反本条例第三十五条规定的，责令限期改正；施工造成绿地损毁的，按每平方米二千元的标准处以罚款；造成绿化设施损坏的，处该设施价值三倍的罚款。
责令事项及前提核对
-/
def check_e4c762e9c138_54 : Rule :=
  ⟨"违反本条例第三十五条规定的", "责令限期改正", .rectify⟩
theorem rule_e4c762e9c138_54 (e : Evidence) :
    inspectCase check_e4c762e9c138_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c762e9c138_54.situation = .yes ∧ e.responseScope check_e4c762e9c138_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c762e9c138_54.branch e = .yes ∧
    e.record check_e4c762e9c138_54.branch check_e4c762e9c138_54.response = .yes :=
  documented_iff check_e4c762e9c138_54 e
example : tests check_e4c762e9c138_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第五十五条（节选）　违反本条例第四十一条、第四十二条规定，违法侵占、擅自改变城市绿线或者在城市绿线内进行违法建设的，责令限期改正，恢复原状，处所占土地价格三倍的罚款。
责令事项及前提核对
-/
def check_e4c762e9c138_55 : Rule :=
  ⟨"违反本条例第四十一条、第四十二条规定，违法侵占、擅自改变城市绿线或者在城市绿线内进行违法建设的", "责令限期改正，恢复原状，处所占土地价格三倍的罚款", .rectify⟩
theorem rule_e4c762e9c138_55 (e : Evidence) :
    inspectCase check_e4c762e9c138_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c762e9c138_55.situation = .yes ∧ e.responseScope check_e4c762e9c138_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c762e9c138_55.branch e = .yes ∧
    e.record check_e4c762e9c138_55.branch check_e4c762e9c138_55.response = .yes :=
  documented_iff check_e4c762e9c138_55 e
example : tests check_e4c762e9c138_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第二十七条（节选）　违反本条例规定，侵占或者损坏基本菜田基础设施的，承担相应的赔偿责任，并由所属管理部门依法给予处罚。
赔偿和致损归属核对
-/
def check_e87c20c9ba9e_27 : Rule :=
  ⟨"违反本条例规定，侵占或者损坏基本菜田基础设施的", "承担相应的赔偿责任，并由所属管理部门依法给予处罚", .compensate⟩
theorem rule_e87c20c9ba9e_27 (e : Evidence) :
    inspectCase check_e87c20c9ba9e_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e87c20c9ba9e_27.situation = .yes ∧ e.responseScope check_e87c20c9ba9e_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e87c20c9ba9e_27.branch e = .yes ∧
    e.record check_e87c20c9ba9e_27.branch check_e87c20c9ba9e_27.response = .yes :=
  documented_iff check_e87c20c9ba9e_27 e
example : tests check_e87c20c9ba9e_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第三十九条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_27e40f54ab2c_39 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_27e40f54ab2c_39 (e : Evidence) :
    inspectCase check_27e40f54ab2c_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27e40f54ab2c_39.situation = .yes ∧ e.responseScope check_27e40f54ab2c_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27e40f54ab2c_39.branch e = .yes ∧
    e.record check_27e40f54ab2c_39.branch check_27e40f54ab2c_39.response = .yes :=
  documented_iff check_27e40f54ab2c_39 e
example : tests check_27e40f54ab2c_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第二十八条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、国务院《城市绿化条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_e2fa5d33bf04_28 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国生态环境法典》、国务院《城市绿化条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_e2fa5d33bf04_28 (e : Evidence) :
    inspectCase check_e2fa5d33bf04_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2fa5d33bf04_28.situation = .yes ∧ e.responseScope check_e2fa5d33bf04_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2fa5d33bf04_28.branch e = .yes ∧
    e.record check_e2fa5d33bf04_28.branch check_e2fa5d33bf04_28.response = .yes :=
  documented_iff check_e2fa5d33bf04_28 e
example : tests check_e2fa5d33bf04_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第三十条（节选）　违反本办法规定的行为，《中华人民共和国工会法》、《内蒙古自治区实施〈中华人民共和国工会法〉办法》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_267bdf562330_30 : Rule :=
  ⟨"违反本办法规定的行为，《中华人民共和国工会法》、《内蒙古自治区实施〈中华人民共和国工会法〉办法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_267bdf562330_30 (e : Evidence) :
    inspectCase check_267bdf562330_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_267bdf562330_30.situation = .yes ∧ e.responseScope check_267bdf562330_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_267bdf562330_30.branch e = .yes ∧
    e.record check_267bdf562330_30.branch check_267bdf562330_30.response = .yes :=
  documented_iff check_267bdf562330_30 e
example : tests check_267bdf562330_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第五十六条（节选）　违反本条例规定的行为，《中华人民共和国就业促进法》、《内蒙古自治区就业促进条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_b867e2a67988_56 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国就业促进法》、《内蒙古自治区就业促进条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_b867e2a67988_56 (e : Evidence) :
    inspectCase check_b867e2a67988_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b867e2a67988_56.situation = .yes ∧ e.responseScope check_b867e2a67988_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b867e2a67988_56.branch e = .yes ∧
    e.record check_b867e2a67988_56.branch check_b867e2a67988_56.response = .yes :=
  documented_iff check_b867e2a67988_56 e
example : tests check_b867e2a67988_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第四十七条（节选）　违反本条例规定的行为，《中华人民共和国招标投标法》、《中华人民共和国招标投标法实施条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_ec59706402f5_47 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国招标投标法》、《中华人民共和国招标投标法实施条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_ec59706402f5_47 (e : Evidence) :
    inspectCase check_ec59706402f5_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ec59706402f5_47.situation = .yes ∧ e.responseScope check_ec59706402f5_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ec59706402f5_47.branch e = .yes ∧
    e.record check_ec59706402f5_47.branch check_ec59706402f5_47.response = .yes :=
  documented_iff check_ec59706402f5_47 e
example : tests check_ec59706402f5_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第四十一条（节选）　旗县区房屋使用安全管理行政主管部门对正在进行的违法拆改房屋、增加房屋使用荷载、改变房屋用途的行为，应当责令立即停止施工；必要时可以查封施工现场、扣押违法施工的设备、工具和材料等物品。
责令事项及前提核对
-/
def check_c6254c05db57_41 : Rule :=
  ⟨"旗县区房屋使用安全管理行政主管部门对正在进行的违法拆改房屋、增加房屋使用荷载、改变房屋用途的行为", "应当责令立即停止施工", .rectify⟩
theorem rule_c6254c05db57_41 (e : Evidence) :
    inspectCase check_c6254c05db57_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6254c05db57_41.situation = .yes ∧ e.responseScope check_c6254c05db57_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6254c05db57_41.branch e = .yes ∧
    e.record check_c6254c05db57_41.branch check_c6254c05db57_41.response = .yes :=
  documented_iff check_c6254c05db57_41 e
example : tests check_c6254c05db57_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第三十五条（节选）　（二）违反村庄、集镇规划尚可改正的，责令限期改正，并处工程造价总额百分之一至百分之三的罚款。
责令事项及前提核对
-/
def check_5da3b8f500b4_35 : Rule :=
  ⟨"（二）违反村庄、集镇规划尚可改正的", "责令限期改正，并处工程造价总额百分之一至百分之三的罚款", .rectify⟩
theorem rule_5da3b8f500b4_35 (e : Evidence) :
    inspectCase check_5da3b8f500b4_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5da3b8f500b4_35.situation = .yes ∧ e.responseScope check_5da3b8f500b4_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5da3b8f500b4_35.branch e = .yes ∧
    e.record check_5da3b8f500b4_35.branch check_5da3b8f500b4_35.response = .yes :=
  documented_iff check_5da3b8f500b4_35 e
example : tests check_5da3b8f500b4_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第四十五条（节选）　违反本条例规定的行为，国务院《殡葬管理条例》和有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_8804e5c6d0ff_45 : Rule :=
  ⟨"违反本条例规定的行为，国务院《殡葬管理条例》和有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_8804e5c6d0ff_45 (e : Evidence) :
    inspectCase check_8804e5c6d0ff_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8804e5c6d0ff_45.situation = .yes ∧ e.responseScope check_8804e5c6d0ff_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8804e5c6d0ff_45.branch e = .yes ∧
    e.record check_8804e5c6d0ff_45.branch check_8804e5c6d0ff_45.response = .yes :=
  documented_iff check_8804e5c6d0ff_45 e
example : tests check_8804e5c6d0ff_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第二十六条（节选）　违反本条例规定的行为，《中华人民共和国气象法》、国务院《气象灾害防御条例》、《内蒙古自治区气象条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_0b71e1d3bd4a_26 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国气象法》、国务院《气象灾害防御条例》、《内蒙古自治区气象条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_0b71e1d3bd4a_26 (e : Evidence) :
    inspectCase check_0b71e1d3bd4a_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b71e1d3bd4a_26.situation = .yes ∧ e.responseScope check_0b71e1d3bd4a_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b71e1d3bd4a_26.branch e = .yes ∧
    e.record check_0b71e1d3bd4a_26.branch check_0b71e1d3bd4a_26.response = .yes :=
  documented_iff check_0b71e1d3bd4a_26 e
example : tests check_0b71e1d3bd4a_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第四十六条（节选）　违反本条例规定的行为，《中华人民共和国水法》、《中华人民共和国黄河保护法》、国务院《地下水管理条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_254c8a2a0995_46 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国水法》、《中华人民共和国黄河保护法》、国务院《地下水管理条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_254c8a2a0995_46 (e : Evidence) :
    inspectCase check_254c8a2a0995_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_254c8a2a0995_46.situation = .yes ∧ e.responseScope check_254c8a2a0995_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_254c8a2a0995_46.branch e = .yes ∧
    e.record check_254c8a2a0995_46.branch check_254c8a2a0995_46.response = .yes :=
  documented_iff check_254c8a2a0995_46 e
example : tests check_254c8a2a0995_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第三十条（节选）　违反本条例规定的行为，《中华人民共和国城乡规划法》《中华人民共和国建筑法》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_ca3361116b48_30 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国城乡规划法》《中华人民共和国建筑法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_ca3361116b48_30 (e : Evidence) :
    inspectCase check_ca3361116b48_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ca3361116b48_30.situation = .yes ∧ e.responseScope check_ca3361116b48_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ca3361116b48_30.branch e = .yes ∧
    e.record check_ca3361116b48_30.branch check_ca3361116b48_30.response = .yes :=
  documented_iff check_ca3361116b48_30 e
example : tests check_ca3361116b48_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第二十条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等有关法律法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_73999f8dd6fe_20 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等有关法律法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_73999f8dd6fe_20 (e : Evidence) :
    inspectCase check_73999f8dd6fe_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73999f8dd6fe_20.situation = .yes ∧ e.responseScope check_73999f8dd6fe_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73999f8dd6fe_20.branch e = .yes ∧
    e.record check_73999f8dd6fe_20.branch check_73999f8dd6fe_20.response = .yes :=
  documented_iff check_73999f8dd6fe_20 e
example : tests check_73999f8dd6fe_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第二十四条（节选）　违反本办法规定，网络信息内容服务平台未要求用户提供真实身份信息或者对不提供真实身份信息的用户提供相关服务、发现本平台存在网络虚假信息未采取处置措施的，由市网信等有关主管部门依据职责进行约谈，按照有关法律、行政法规的规定予以处罚。
处罚条件及认定核对
-/
def check_fd355c1b82ca_24 : Rule :=
  ⟨"违反本办法规定，网络信息内容服务平台未要求用户提供真实身份信息或者对不提供真实身份信息的用户提供相关服务、发现本平台存在网络虚假信息未采取处置措施的", "由市网信等有关主管部门依据职责进行约谈，按照有关法律、行政法规的规定予以处罚", .impose⟩
theorem rule_fd355c1b82ca_24 (e : Evidence) :
    inspectCase check_fd355c1b82ca_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd355c1b82ca_24.situation = .yes ∧ e.responseScope check_fd355c1b82ca_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd355c1b82ca_24.branch e = .yes ∧
    e.record check_fd355c1b82ca_24.branch check_fd355c1b82ca_24.response = .yes :=
  documented_iff check_fd355c1b82ca_24 e
example : tests check_fd355c1b82ca_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第二十三条（节选）　违反本办法规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_869544b9b7d2_23 : Rule :=
  ⟨"违反本办法规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_869544b9b7d2_23 (e : Evidence) :
    inspectCase check_869544b9b7d2_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_869544b9b7d2_23.situation = .yes ∧ e.responseScope check_869544b9b7d2_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_869544b9b7d2_23.branch e = .yes ∧
    e.record check_869544b9b7d2_23.branch check_869544b9b7d2_23.response = .yes :=
  documented_iff check_869544b9b7d2_23 e
example : tests check_869544b9b7d2_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第三十三条（节选）　违反本条例规定的行为，《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_f1a076bad943_33 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_f1a076bad943_33 (e : Evidence) :
    inspectCase check_f1a076bad943_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1a076bad943_33.situation = .yes ∧ e.responseScope check_f1a076bad943_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1a076bad943_33.branch e = .yes ∧
    e.record check_f1a076bad943_33.branch check_f1a076bad943_33.response = .yes :=
  documented_iff check_f1a076bad943_33 e
example : tests check_f1a076bad943_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第四十五条（节选）　市、区人民政府有关工作部门及其工作人员违反本条例规定，不接受街道办事处统筹协调、指挥调度的，由本级人民政府责令改正、通报批评；对负有责任的领导人员和直接责任人员，依法给予处分。
责令事项及前提核对
-/
def check_f0d140b1bfe4_45 : Rule :=
  ⟨"市、区人民政府有关工作部门及其工作人员违反本条例规定，不接受街道办事处统筹协调、指挥调度的", "由本级人民政府责令改正、通报批评", .rectify⟩
theorem rule_f0d140b1bfe4_45 (e : Evidence) :
    inspectCase check_f0d140b1bfe4_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0d140b1bfe4_45.situation = .yes ∧ e.responseScope check_f0d140b1bfe4_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0d140b1bfe4_45.branch e = .yes ∧
    e.record check_f0d140b1bfe4_45.branch check_f0d140b1bfe4_45.response = .yes :=
  documented_iff check_f0d140b1bfe4_45 e
example : tests check_f0d140b1bfe4_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第四十六条（节选）　市、区人民政府工作部门及其工作人员违反本条例规定，有以签订责任状、分解下达指标、考核验收等方式，擅自将职责范围内的行政事务交由街道办事处承担的，由本级人民政府责令改正、通报批评；对负有责任的领导人员和直接责任人员，依法给予处分。
责令事项及前提核对
-/
def check_f0d140b1bfe4_46 : Rule :=
  ⟨"市、区人民政府工作部门及其工作人员违反本条例规定，有以签订责任状、分解下达指标、考核验收等方式，擅自将职责范围内的行政事务交由街道办事处承担的", "由本级人民政府责令改正、通报批评", .rectify⟩
theorem rule_f0d140b1bfe4_46 (e : Evidence) :
    inspectCase check_f0d140b1bfe4_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0d140b1bfe4_46.situation = .yes ∧ e.responseScope check_f0d140b1bfe4_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0d140b1bfe4_46.branch e = .yes ∧
    e.record check_f0d140b1bfe4_46.branch check_f0d140b1bfe4_46.response = .yes :=
  documented_iff check_f0d140b1bfe4_46 e
example : tests check_f0d140b1bfe4_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
