import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第二十条（节选）　禁止携带犬只乘坐公共汽车、电车、有轨车辆等公共交通工具；携带犬只乘坐出租车的，应当征得出租车驾驶员的同意。
禁令和义务分句分别核对
-/
def check_617c9c77aa82_20 : Rule :=
  ⟨⟨"", .ban, "携带犬只乘坐公共汽车、电车、有轨车辆等公共交通工具"⟩, ⟨"携带犬只乘坐出租车的，", .duty, "征得出租车驾驶员的同意"⟩⟩
theorem rule_617c9c77aa82_20 (a b : Evidence) :
    verified check_617c9c77aa82_20.first a (review check_617c9c77aa82_20 a b).1 ∧
    verified check_617c9c77aa82_20.second b (review check_617c9c77aa82_20 a b).2 :=
  verified_pair check_617c9c77aa82_20 a b
example : tests check_617c9c77aa82_20 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第十七条（节选）　镇总体规划、乡规划、村庄规划以及有关专项规划、特定区域规划编制的原则和内容，除应当符合有关法律、法规和规章的要求外，还应当符合国家和省有关乡村振兴战略的相关要求。
义务和义务分句分别核对
-/
def check_9565b474d907_17 : Rule :=
  ⟨⟨"镇总体规划、乡规划、村庄规划以及有关专项规划、特定区域规划编制的原则和内容，除", .duty, "符合有关法律、法规和规章的要求外"⟩, ⟨"还", .duty, "符合国家和省有关乡村振兴战略的相关要求"⟩⟩
theorem rule_9565b474d907_17 (a b : Evidence) :
    verified check_9565b474d907_17.first a (review check_9565b474d907_17 a b).1 ∧
    verified check_9565b474d907_17.second b (review check_9565b474d907_17 a b).2 :=
  verified_pair check_9565b474d907_17 a b
example : tests check_9565b474d907_17 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第二十五条（节选）　新建、改建、扩建城镇道路和新区建设，应当推广建设地下综合管廊；已建设地下综合管廊区域范围内的各类市政管线，应当纳入地下综合管廊。
义务和义务分句分别核对
-/
def check_9565b474d907_25 : Rule :=
  ⟨⟨"新建、改建、扩建城镇道路和新区建设，", .duty, "推广建设地下综合管廊"⟩, ⟨"已建设地下综合管廊区域范围内的各类市政管线，", .duty, "纳入地下综合管廊"⟩⟩
theorem rule_9565b474d907_25 (a b : Evidence) :
    verified check_9565b474d907_25.first a (review check_9565b474d907_25 a b).1 ∧
    verified check_9565b474d907_25.second b (review check_9565b474d907_25 a b).2 :=
  verified_pair check_9565b474d907_25 a b
example : tests check_9565b474d907_25 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第十九条（节选）　确需在城镇建成区内临时堆放物料的，应当密闭；不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
义务和义务分句分别核对
-/
def check_8a8b041c14cb_19 : Rule :=
  ⟨⟨"确需在城镇建成区内临时堆放物料的，", .duty, "密闭"⟩, ⟨"不能密闭的，", .duty, "设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染"⟩⟩
theorem rule_8a8b041c14cb_19 (a b : Evidence) :
    verified check_8a8b041c14cb_19.first a (review check_8a8b041c14cb_19 a b).1 ∧
    verified check_8a8b041c14cb_19.second b (review check_8a8b041c14cb_19 a b).2 :=
  verified_pair check_8a8b041c14cb_19 a b
example : tests check_8a8b041c14cb_19 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第二十八条（节选）　城镇道路应当配套安装路灯照明设施，其管理单位应当保证用电安全和路灯亮灯率、设备完好率达到国家规定标准。
义务和义务分句分别核对
-/
def check_8a8b041c14cb_28 : Rule :=
  ⟨⟨"城镇道路", .duty, "配套安装路灯照明设施"⟩, ⟨"其管理单位", .duty, "保证用电安全和路灯亮灯率、设备完好率达到国家规定标准"⟩⟩
theorem rule_8a8b041c14cb_28 (a b : Evidence) :
    verified check_8a8b041c14cb_28.first a (review check_8a8b041c14cb_28 a b).1 ∧
    verified check_8a8b041c14cb_28.second b (review check_8a8b041c14cb_28 a b).2 :=
  verified_pair check_8a8b041c14cb_28 a b
example : tests check_8a8b041c14cb_28 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
