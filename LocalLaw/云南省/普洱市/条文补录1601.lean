import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第五十八条（节选）　常务委员会应当建立健全地方性法规贯彻实施机制，
建立与健全事项
-/
def check_d7c735d0cee7_58 : Rule := ⟨.both, "常务委员会", "地方性法规贯彻实施机制"⟩
theorem rule_d7c735d0cee7_58 (e : Evidence) :
    review check_d7c735d0cee7_58 e = .missing ↔ gap check_d7c735d0cee7_58 e :=
  gap_iff check_d7c735d0cee7_58 e
example : tests check_d7c735d0cee7_58 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第二十三条（节选）　市、县（区）人民政府及其卫生健康、医保、文化和旅游、民政等部门应当制定完善医疗卫生、健康、养老相结合的政策措施，
制定文件
-/
def check_0e62bd00764a_23 : Rule := ⟨.formulate, "市、县（区）人民政府及其卫生健康、医保、文化和旅游、民政等部门", "完善医疗卫生、健康、养老相结合的政策措施"⟩
theorem rule_0e62bd00764a_23 (e : Evidence) :
    review check_0e62bd00764a_23 e = .missing ↔ gap check_0e62bd00764a_23 e :=
  gap_iff check_0e62bd00764a_23 e
example : tests check_0e62bd00764a_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第二十九条（节选）　市、县（区）人民政府应当建立健全养老服务财政补贴制度，
建立与健全事项
-/
def check_0e62bd00764a_29 : Rule := ⟨.both, "市、县（区）人民政府", "养老服务财政补贴制度"⟩
theorem rule_0e62bd00764a_29 (e : Evidence) :
    review check_0e62bd00764a_29 e = .missing ↔ gap check_0e62bd00764a_29 e :=
  gap_iff check_0e62bd00764a_29 e
example : tests check_0e62bd00764a_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立智慧养老服务信息化系统，
建立或设立事项
-/
def check_0e62bd00764a_31 : Rule := ⟨.establish, "市、县（区）人民政府", "智慧养老服务信息化系统"⟩
theorem rule_0e62bd00764a_31 (e : Evidence) :
    review check_0e62bd00764a_31 e = .missing ↔ gap check_0e62bd00764a_31 e :=
  gap_iff check_0e62bd00764a_31 e
example : tests check_0e62bd00764a_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第三十五条（节选）　市、县（区）民政、财政、人力资源社会保障等部门应当健全养老服务人才激励评价机制。
健全或完善事项
-/
def check_0e62bd00764a_35 : Rule := ⟨.improve, "市、县（区）民政、财政、人力资源社会保障等部门", "养老服务人才激励评价机制"⟩
theorem rule_0e62bd00764a_35 (e : Evidence) :
    review check_0e62bd00764a_35 e = .missing ↔ gap check_0e62bd00764a_35 e :=
  gap_iff check_0e62bd00764a_35 e
example : tests check_0e62bd00764a_35 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第四十二条（节选）　市、县（区）人民政府应当建立养老服务举报投诉制度，
建立或设立事项
-/
def check_0e62bd00764a_42 : Rule := ⟨.establish, "市、县（区）人民政府", "养老服务举报投诉制度"⟩
theorem rule_0e62bd00764a_42 (e : Evidence) :
    review check_0e62bd00764a_42 e = .missing ↔ gap check_0e62bd00764a_42 e :=
  gap_iff check_0e62bd00764a_42 e
example : tests check_0e62bd00764a_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第五条（节选）　市、县（区）人民政府应当将古茶树资源保护纳入国民经济和社会发展总体规划，
纳入或列入事项
-/
def check_c20b556d0919_5 : Rule := ⟨.includeIn "国民经济和社会发展总体规划", "市、县（区）人民政府", "古茶树资源保护"⟩
theorem rule_c20b556d0919_5 (e : Evidence) :
    review check_c20b556d0919_5 e = .missing ↔ gap check_c20b556d0919_5 e :=
  gap_iff check_c20b556d0919_5 e
example : tests check_c20b556d0919_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第十条（节选）　市、县（区）林业行政部门应当制定古茶树资源普查方案，
制定文件
-/
def check_c20b556d0919_10 : Rule := ⟨.formulate, "市、县（区）林业行政部门", "古茶树资源普查方案"⟩
theorem rule_c20b556d0919_10 (e : Evidence) :
    review check_c20b556d0919_10 e = .missing ↔ gap check_c20b556d0919_10 e :=
  gap_iff check_c20b556d0919_10 e
example : tests check_c20b556d0919_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第十四条（节选）　市、县（区）林业行政部门应当制定野生型、过渡型古茶树管护技术规范，
制定文件
-/
def check_c20b556d0919_14 : Rule := ⟨.formulate, "市、县（区）林业行政部门", "野生型、过渡型古茶树管护技术规范"⟩
theorem rule_c20b556d0919_14 (e : Evidence) :
    review check_c20b556d0919_14 e = .missing ↔ gap check_c20b556d0919_14 e :=
  gap_iff check_c20b556d0919_14 e
example : tests check_c20b556d0919_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第二十四条（节选）　市、县（区）人民政府应当建立古茶树资源保护综合信息平台。
建立或设立事项
-/
def check_c20b556d0919_24 : Rule := ⟨.establish, "市、县（区）人民政府", "古茶树资源保护综合信息平台"⟩
theorem rule_c20b556d0919_24 (e : Evidence) :
    review check_c20b556d0919_24 e = .missing ↔ gap check_c20b556d0919_24 e :=
  gap_iff check_c20b556d0919_24 e
example : tests check_c20b556d0919_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第九条（节选）　市人民政府、澜沧县人民政府应当将保护和管理经费列入本级财政预算，
纳入或列入事项
-/
def check_a29d372d04ca_9 : Rule := ⟨.includeIn "本级财政预算", "市人民政府、澜沧县人民政府", "保护和管理经费"⟩
theorem rule_a29d372d04ca_9 (e : Evidence) :
    review check_a29d372d04ca_9 e = .missing ↔ gap check_a29d372d04ca_9 e :=
  gap_iff check_a29d372d04ca_9 e
example : tests check_a29d372d04ca_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第二十四条（节选）　市人民政府、澜沧县人民政府应当制定文化景观保护突发事件应急预案，
制定文件
-/
def check_a29d372d04ca_24 : Rule := ⟨.formulate, "市人民政府、澜沧县人民政府", "文化景观保护突发事件应急预案"⟩
theorem rule_a29d372d04ca_24 (e : Evidence) :
    review check_a29d372d04ca_24 e = .missing ↔ gap check_a29d372d04ca_24 e :=
  gap_iff check_a29d372d04ca_24 e
example : tests check_a29d372d04ca_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第四条（节选）　市、县（区）人民政府应当建立健全基层党组织领导下的村（居）民委员会、业主委员会、物业管理委员会和物业服务人等共同参与的治理机制，
建立与健全事项
-/
def check_445492ab2ce7_4 : Rule := ⟨.both, "市、县（区）人民政府", "基层党组织领导下的村（居）民委员会、业主委员会、物业管理委员会和物业服务人等共同参与的治理机制"⟩
theorem rule_445492ab2ce7_4 (e : Evidence) :
    review check_445492ab2ce7_4 e = .missing ↔ gap check_445492ab2ce7_4 e :=
  gap_iff check_445492ab2ce7_4 e
example : tests check_445492ab2ce7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
