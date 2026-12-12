import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第二十四条（节选）　未确定规划条件的地块，不得出让国有土地使用权。
直接禁止行为
-/
def check_4e29d5ce8ad7_24 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有土地使用权"⟩
theorem rule_4e29d5ce8ad7_24 (e : Evidence) :
    review check_4e29d5ce8ad7_24 e = .conflict ↔ conflictFacts check_4e29d5ce8ad7_24 e :=
  conflict_iff check_4e29d5ce8ad7_24 e
example : tests check_4e29d5ce8ad7_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第二十八条（节选）　转让国有土地使用权，不得擅自改变原出让合同的规划条件。
擅自行为限制
-/
def check_4e29d5ce8ad7_28 : Rule := ⟨.unilateral, "转让国有土地使用权，", "擅自", "改变原出让合同的规划条件"⟩
theorem rule_4e29d5ce8ad7_28 (e : Evidence) :
    review check_4e29d5ce8ad7_28 e = .conflict ↔ conflictFacts check_4e29d5ce8ad7_28 e :=
  conflict_iff check_4e29d5ce8ad7_28 e
example : tests check_4e29d5ce8ad7_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第二十二条（节选）　任何单位和个人不得随意侵占城市绿地；
直接禁止行为
-/
def check_3b4c1bf9b062_22 : Rule := ⟨.direct, "任何单位和个人", "", "随意侵占城市绿地"⟩
theorem rule_3b4c1bf9b062_22 (e : Evidence) :
    review check_3b4c1bf9b062_22 e = .conflict ↔ conflictFacts check_3b4c1bf9b062_22 e :=
  conflict_iff check_3b4c1bf9b062_22 e
example : tests check_3b4c1bf9b062_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第三十一条（节选）　古树名木树冠垂直投影线外五米区域为古树名木的保护范围，在保护范围内禁止铺设各种管线。
直接禁止行为
-/
def check_3b4c1bf9b062_31 : Rule := ⟨.direct, "古树名木树冠垂直投影线外五米区域为古树名木的保护范围，在保护范围内", "", "铺设各种管线"⟩
theorem rule_3b4c1bf9b062_31 (e : Evidence) :
    review check_3b4c1bf9b062_31 e = .conflict ↔ conflictFacts check_3b4c1bf9b062_31 e :=
  conflict_iff check_3b4c1bf9b062_31 e
example : tests check_3b4c1bf9b062_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第十四条（节选）　任何单位和个人不得擅自关闭、闲置或者拆除生活垃圾处理设施、场所；
擅自行为限制
-/
def check_233a3a071395_14 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "关闭、闲置或者拆除生活垃圾处理设施、场所"⟩
theorem rule_233a3a071395_14 (e : Evidence) :
    review check_233a3a071395_14 e = .conflict ↔ conflictFacts check_233a3a071395_14 e :=
  conflict_iff check_233a3a071395_14 e
example : tests check_233a3a071395_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第十七条（节选）　禁止违法超限超载货物运输车辆在道路上行驶。
直接禁止行为
-/
def check_bdf1d6c99213_17 : Rule := ⟨.direct, "", "", "违法超限超载货物运输车辆在道路上行驶"⟩
theorem rule_bdf1d6c99213_17 (e : Evidence) :
    review check_bdf1d6c99213_17 e = .conflict ↔ conflictFacts check_bdf1d6c99213_17 e :=
  conflict_iff check_bdf1d6c99213_17 e
example : tests check_bdf1d6c99213_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第二十四条（节选）　不得分割、转让、抵押和出租。
直接禁止行为
-/
def check_2220f4bfd8f0_24 : Rule := ⟨.direct, "", "", "分割、转让、抵押和出租"⟩
theorem rule_2220f4bfd8f0_24 (e : Evidence) :
    review check_2220f4bfd8f0_24 e = .conflict ↔ conflictFacts check_2220f4bfd8f0_24 e :=
  conflict_iff check_2220f4bfd8f0_24 e
example : tests check_2220f4bfd8f0_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
