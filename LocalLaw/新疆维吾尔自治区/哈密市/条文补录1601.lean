import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第四条（节选）　市、区（县）人民政府应当将城市供热事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6b3f4aedbbce_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（县）人民政府", "城市供热事业"⟩
theorem rule_6b3f4aedbbce_4 (e : Evidence) :
    review check_6b3f4aedbbce_4 e = .missing ↔ gap check_6b3f4aedbbce_4 e :=
  gap_iff check_6b3f4aedbbce_4 e
example : tests check_6b3f4aedbbce_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第七条（节选）　市、区（县）住房和城乡建设主管部门应当建立供热用热举报和投诉制度，
建立或设立事项
-/
def check_6b3f4aedbbce_7 : Rule := ⟨.establish, "市、区（县）住房和城乡建设主管部门", "供热用热举报和投诉制度"⟩
theorem rule_6b3f4aedbbce_7 (e : Evidence) :
    review check_6b3f4aedbbce_7 e = .missing ↔ gap check_6b3f4aedbbce_7 e :=
  gap_iff check_6b3f4aedbbce_7 e
example : tests check_6b3f4aedbbce_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第八条（节选）　市、区（县）人民政府应当建立城市供热质量综合考核评价制度，
建立或设立事项
-/
def check_6b3f4aedbbce_8 : Rule := ⟨.establish, "市、区（县）人民政府", "城市供热质量综合考核评价制度"⟩
theorem rule_6b3f4aedbbce_8 (e : Evidence) :
    review check_6b3f4aedbbce_8 e = .missing ↔ gap check_6b3f4aedbbce_8 e :=
  gap_iff check_6b3f4aedbbce_8 e
example : tests check_6b3f4aedbbce_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第四条（节选）　市、区（县）人民政府应当将城市更新工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cf8fad24ff9a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（县）人民政府", "城市更新工作"⟩
theorem rule_cf8fad24ff9a_4 (e : Evidence) :
    review check_cf8fad24ff9a_4 e = .missing ↔ gap check_cf8fad24ff9a_4 e :=
  gap_iff check_cf8fad24ff9a_4 e
example : tests check_cf8fad24ff9a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第三十三条（节选）　市、区（县）人民政府应当建立城市更新实施效果评估制度，
建立或设立事项
-/
def check_cf8fad24ff9a_33 : Rule := ⟨.establish, "市、区（县）人民政府", "城市更新实施效果评估制度"⟩
theorem rule_cf8fad24ff9a_33 (e : Evidence) :
    review check_cf8fad24ff9a_33 e = .missing ↔ gap check_cf8fad24ff9a_33 e :=
  gap_iff check_cf8fad24ff9a_33 e
example : tests check_cf8fad24ff9a_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第十九条（节选）　机关、团体、企事业单位应当将文明行为教育纳入入职培训、岗位培训。
纳入或列入事项
-/
def check_6dfdd79723ff_19 : Rule := ⟨.includeIn "入职培训、岗位培训", "机关、团体、企事业单位", "文明行为教育"⟩
theorem rule_6dfdd79723ff_19 (e : Evidence) :
    review check_6dfdd79723ff_19 e = .missing ↔ gap check_6dfdd79723ff_19 e :=
  gap_iff check_6dfdd79723ff_19 e
example : tests check_6dfdd79723ff_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第四条（节选）　市、区（县）人民政府应当将水资源保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e74a124d20f1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（县）人民政府", "水资源保护工作"⟩
theorem rule_e74a124d20f1_4 (e : Evidence) :
    review check_e74a124d20f1_4 e = .missing ↔ gap check_e74a124d20f1_4 e :=
  gap_iff check_e74a124d20f1_4 e
example : tests check_e74a124d20f1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第二十四条（节选）　市、区（县）人民政府应当建立健全取用水总量控制制度，
建立与健全事项
-/
def check_e74a124d20f1_24 : Rule := ⟨.both, "市、区（县）人民政府", "取用水总量控制制度"⟩
theorem rule_e74a124d20f1_24 (e : Evidence) :
    review check_e74a124d20f1_24 e = .missing ↔ gap check_e74a124d20f1_24 e :=
  gap_iff check_e74a124d20f1_24 e
example : tests check_e74a124d20f1_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第二十六条（节选）　市、区（县）人民政府及有关政务服务部门应当建立政府、金融机构与企业信息对接机制，
建立或设立事项
-/
def check_b0f68332bc60_26 : Rule := ⟨.establish, "市、区（县）人民政府及有关政务服务部门", "政府、金融机构与企业信息对接机制"⟩
theorem rule_b0f68332bc60_26 (e : Evidence) :
    review check_b0f68332bc60_26 e = .missing ↔ gap check_b0f68332bc60_26 e :=
  gap_iff check_b0f68332bc60_26 e
example : tests check_b0f68332bc60_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第二十八条（节选）　市、区（县）人民政府及有关政务服务部门应当完善中小投资者权益保护机制，
健全或完善事项
-/
def check_b0f68332bc60_28 : Rule := ⟨.improve, "市、区（县）人民政府及有关政务服务部门", "中小投资者权益保护机制"⟩
theorem rule_b0f68332bc60_28 (e : Evidence) :
    review check_b0f68332bc60_28 e = .missing ↔ gap check_b0f68332bc60_28 e :=
  gap_iff check_b0f68332bc60_28 e
example : tests check_b0f68332bc60_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第二十九条（节选）　市、区（县）人民政府应当建立舆情收集和回应机制，
建立或设立事项
-/
def check_b0f68332bc60_29 : Rule := ⟨.establish, "市、区（县）人民政府", "舆情收集和回应机制"⟩
theorem rule_b0f68332bc60_29 (e : Evidence) :
    review check_b0f68332bc60_29 e = .missing ↔ gap check_b0f68332bc60_29 e :=
  gap_iff check_b0f68332bc60_29 e
example : tests check_b0f68332bc60_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
