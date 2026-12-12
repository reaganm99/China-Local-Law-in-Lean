import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第四十七条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供条文注释和必要的参阅资料。
并列行为核对
-/
def check_d7c735d0cee7_47 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供条文注释和必要的参阅资料"⟩
theorem rule_d7c735d0cee7_47 (e : Evidence) :
    review check_d7c735d0cee7_47 e = .met ↔ fulfilled check_d7c735d0cee7_47 e :=
  met_iff check_d7c735d0cee7_47 e
example : tests check_d7c735d0cee7_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第十一条（节选）　对古茶园、古茶林、野生茶树群落，县（区）人民政府应当建立保护区，划定保护范围，并设立保护标志。
并列行为核对
-/
def check_c20b556d0919_11 : Rule := ⟨"对古茶园、古茶林、野生茶树群落，县（区）人民政府", "建立保护区，划定保护范围", .none, "设立保护标志"⟩
theorem rule_c20b556d0919_11 (e : Evidence) :
    review check_c20b556d0919_11 e = .met ↔ fulfilled check_c20b556d0919_11 e :=
  met_iff check_c20b556d0919_11 e
example : tests check_c20b556d0919_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第二十五条（节选）　市、县（区）林业行政部门应当增强服务意识，公正、文明执法，不断提升服务质量和水平，并建立便民服务制度和古茶树资源管理违法行为举报、投诉制度。
并列行为核对
-/
def check_c20b556d0919_25 : Rule := ⟨"市、县（区）林业行政部门", "增强服务意识，公正、文明执法，不断提升服务质量和水平", .none, "建立便民服务制度和古茶树资源管理违法行为举报、投诉制度"⟩
theorem rule_c20b556d0919_25 (e : Evidence) :
    review check_c20b556d0919_25 e = .met ↔ fulfilled check_c20b556d0919_25 e :=
  met_iff check_c20b556d0919_25 e
example : tests check_c20b556d0919_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第二十八条（节选）　市、县（区）人民政府有关部门应当根据公民出行需求、城市承载能力和停放设施资源，科学核定共享交通工具运营总量，并督促共享交通工具运营企业合理投放车辆，
并列行为核对
-/
def check_0e8aec98c0c4_28 : Rule := ⟨"市、县（区）人民政府有关部门", "根据公民出行需求、城市承载能力和停放设施资源，科学核定共享交通工具运营总量", .none, "督促共享交通工具运营企业合理投放车辆"⟩
theorem rule_0e8aec98c0c4_28 (e : Evidence) :
    review check_0e8aec98c0c4_28 e = .met ↔ fulfilled check_0e8aec98c0c4_28 e :=
  met_iff check_0e8aec98c0c4_28 e
example : tests check_0e8aec98c0c4_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
