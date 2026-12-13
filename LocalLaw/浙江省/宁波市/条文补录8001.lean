import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第六十五条（节选）　国家和省对专项维修资金管理另有规定的除外。
另有规定例外核对
-/
def check_b4d71d310d83_65 : Rule :=
  ⟨"", "国家和省对专项维修资金管理另有规定", "的除外", .stateProvince, [], false⟩
theorem rule_b4d71d310d83_65 (e : Evidence) :
    review check_b4d71d310d83_65 e = branch check_b4d71d310d83_65 ↔ matched check_b4d71d310d83_65 e :=
  branch_iff check_b4d71d310d83_65 e
example : tests check_b4d71d310d83_65 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第二十八条（节选）　违反本条例，其他法律、法规已有规定的，依照其规定执行；
另有规定援引核对
-/
def check_4c123555cc00_28 : Rule :=
  ⟨"违反本条例，", "其他法律、法规已有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_4c123555cc00_28 (e : Evidence) :
    review check_4c123555cc00_28 e = branch check_4c123555cc00_28 ↔ matched check_4c123555cc00_28 e :=
  branch_iff check_4c123555cc00_28 e
example : tests check_4c123555cc00_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第四十条（节选）　违反本条例的行为，有关法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_50d1ce11ad48_40 : Rule :=
  ⟨"违反本条例的行为，", "有关法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_50d1ce11ad48_40 (e : Evidence) :
    review check_50d1ce11ad48_40 e = branch check_50d1ce11ad48_40 ↔ matched check_50d1ce11ad48_40 e :=
  branch_iff check_50d1ce11ad48_40 e
example : tests check_50d1ce11ad48_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第四十条（节选）　违反本条例规定的行为，其他法律、法规已有法律责任规定的，依照其规定执行。
另有规定援引核对
-/
def check_ff74d3ef57ae_40 : Rule :=
  ⟨"违反本条例规定的行为，", "其他法律、法规已有法律责任规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_ff74d3ef57ae_40 (e : Evidence) :
    review check_ff74d3ef57ae_40 e = branch check_ff74d3ef57ae_40 ↔ matched check_ff74d3ef57ae_40 e :=
  branch_iff check_ff74d3ef57ae_40 e
example : tests check_ff74d3ef57ae_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第十一条（节选）　中介服务机构应当将知道或应当知道的合同双方当事人的资信状况、履约能力、房地产权属等情况如实告知委托方和合同他方，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_985123821291_11 : Rule :=
  ⟨"中介服务机构应当将知道或应当知道的合同双方当事人的资信状况、履约能力、房地产权属等情况如实告知委托方和合同他方，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_985123821291_11 (e : Evidence) :
    review check_985123821291_11 e = branch check_985123821291_11 ↔ matched check_985123821291_11 e :=
  branch_iff check_985123821291_11 e
example : tests check_985123821291_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第十七条（节选）　除法律、法规另有规定外，任何单位和个人不得新建其他通道。
另有规定例外核对
-/
def check_17a0f069791d_17 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得新建其他通道", .law, [.regulation], false⟩
theorem rule_17a0f069791d_17 (e : Evidence) :
    review check_17a0f069791d_17 e = branch check_17a0f069791d_17 ↔ matched check_17a0f069791d_17 e :=
  branch_iff check_17a0f069791d_17 e
example : tests check_17a0f069791d_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第十八条（节选）　法律另有规定的除外。
另有规定例外核对
-/
def check_9d4dc449bf19_18 : Rule :=
  ⟨"", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_9d4dc449bf19_18 (e : Evidence) :
    review check_9d4dc449bf19_18 e = branch check_9d4dc449bf19_18 ↔ matched check_9d4dc449bf19_18 e :=
  branch_iff check_9d4dc449bf19_18 e
example : tests check_9d4dc449bf19_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第二十三条（节选）　合同另有约定的，从其约定。
另有约定援引核对
-/
def check_9d4dc449bf19_23 : Rule :=
  ⟨"", "合同另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_9d4dc449bf19_23 (e : Evidence) :
    review check_9d4dc449bf19_23 e = branch check_9d4dc449bf19_23 ↔ matched check_9d4dc449bf19_23 e :=
  branch_iff check_9d4dc449bf19_23 e
example : tests check_9d4dc449bf19_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
