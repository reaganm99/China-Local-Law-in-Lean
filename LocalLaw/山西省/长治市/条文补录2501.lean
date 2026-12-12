import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第九条（节选）　国家湿地公园应当按照总体规划确定的范围进行标桩定界，
行动与明示依据核对
-/
def check_812771473c87_9 : Rule := ⟨"国家湿地公园", .reference, "按照总体规划确定的范围", "进行标桩定界"⟩
theorem rule_812771473c87_9 (e : Evidence) :
    review check_812771473c87_9 e = .met ↔ fulfilled check_812771473c87_9 e :=
  met_iff check_812771473c87_9 e
example : tests check_812771473c87_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第十二条（节选）　市、县人民政府及其有关部门应当严格执行生态保护红线制度，
办理程度核对
-/
def check_812771473c87_12 : Rule := ⟨"市、县人民政府及其有关部门", .quality, "严格", "执行生态保护红线制度"⟩
theorem rule_812771473c87_12 (e : Evidence) :
    review check_812771473c87_12 e = .met ↔ fulfilled check_812771473c87_12 e :=
  met_iff check_812771473c87_12 e
example : tests check_812771473c87_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第十九条（节选）　市、县人民政府林业草原、自然资源、水行政、住房城乡建设、生态环境、农业农村主管部门，应当按照职责分工对国家湿地公园的保护、修复、利用等活动进行监督检查，
行动与明示依据核对
-/
def check_812771473c87_19 : Rule := ⟨"市、县人民政府林业草原、自然资源、水行政、住房城乡建设、生态环境、农业农村主管部门，", .reference, "按照职责分工", "对国家湿地公园的保护、修复、利用等活动进行监督检查"⟩
theorem rule_812771473c87_19 (e : Evidence) :
    review check_812771473c87_19 e = .met ↔ fulfilled check_812771473c87_19 e :=
  met_iff check_812771473c87_19 e
example : tests check_812771473c87_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第二十一条（节选）　市人民代表大会专门委员会、常务委员会有关工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_ff67299ea24b_21 : Rule := ⟨"市人民代表大会专门委员会、常务委员会有关工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_ff67299ea24b_21 (e : Evidence) :
    review check_ff67299ea24b_21 e = .met ↔ fulfilled check_ff67299ea24b_21 e :=
  met_iff check_ff67299ea24b_21 e
example : tests check_ff67299ea24b_21 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第十条（节选）　市、县（区）人民政府在编制城乡规划等规划时，应当充分考虑本行政区域内自然地貌形态、气象条件，
办理程度核对
-/
def check_7d1c0d672e3e_10 : Rule := ⟨"市、县（区）人民政府在编制城乡规划等规划时，", .quality, "充分", "考虑本行政区域内自然地貌形态、气象条件"⟩
theorem rule_7d1c0d672e3e_10 (e : Evidence) :
    review check_7d1c0d672e3e_10 e = .met ↔ fulfilled check_7d1c0d672e3e_10 e :=
  met_iff check_7d1c0d672e3e_10 e
example : tests check_7d1c0d672e3e_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第二十条（节选）　市、县（区）人民政府应当全面推动节水型社会建设，
办理程度核对
-/
def check_c4f8107887d8_20 : Rule := ⟨"市、县（区）人民政府", .quality, "全面", "推动节水型社会建设"⟩
theorem rule_c4f8107887d8_20 (e : Evidence) :
    review check_c4f8107887d8_20 e = .met ↔ fulfilled check_c4f8107887d8_20 e :=
  met_iff check_c4f8107887d8_20 e
example : tests check_c4f8107887d8_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第二十四条（节选）　商品的生产者和销售者应当严格执行国家对限制产品过度包装的标准和要求，
办理程度核对
-/
def check_49cfae28f287_24 : Rule := ⟨"商品的生产者和销售者", .quality, "严格", "执行国家对限制产品过度包装的标准和要求"⟩
theorem rule_49cfae28f287_24 (e : Evidence) :
    review check_49cfae28f287_24 e = .met ↔ fulfilled check_49cfae28f287_24 e :=
  met_iff check_49cfae28f287_24 e
example : tests check_49cfae28f287_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第三十四条（节选）　对家庭经济困难的见义勇为人员及其子女，教育部门应当优先给予教育资助。
行动优先性核对
-/
def check_510a1c28f8af_34 : Rule := ⟨"对家庭经济困难的见义勇为人员及其子女，教育部门", .priority, "优先", "给予教育资助"⟩
theorem rule_510a1c28f8af_34 (e : Evidence) :
    review check_510a1c28f8af_34 e = .met ↔ fulfilled check_510a1c28f8af_34 e :=
  met_iff check_510a1c28f8af_34 e
example : tests check_510a1c28f8af_34 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
