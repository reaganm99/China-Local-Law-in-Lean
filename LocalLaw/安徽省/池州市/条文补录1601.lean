import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第十八条（节选）　市和县、区人民政府应当建立健全市场主体诉求收集办理、项目和企业帮办代办服务、服务评价反馈等机制，
建立与健全事项
-/
def check_61756dabb70e_18 : Rule := ⟨.both, "市和县、区人民政府", "市场主体诉求收集办理、项目和企业帮办代办服务、服务评价反馈等机制"⟩
theorem rule_61756dabb70e_18 (e : Evidence) :
    review check_61756dabb70e_18 e = .missing ↔ gap check_61756dabb70e_18 e :=
  gap_iff check_61756dabb70e_18 e
example : tests check_61756dabb70e_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第十九条（节选）　市和县、区人民政府应当建立完善惠企政策直达平台，
建立与健全事项
-/
def check_61756dabb70e_19 : Rule := ⟨.both, "市和县、区人民政府", "惠企政策直达平台"⟩
theorem rule_61756dabb70e_19 (e : Evidence) :
    review check_61756dabb70e_19 e = .missing ↔ gap check_61756dabb70e_19 e :=
  gap_iff check_61756dabb70e_19 e
example : tests check_61756dabb70e_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第八条（节选）　县、区和乡镇人民政府应当建立村民违法建设住房举报制度，
建立或设立事项
-/
def check_ae117bee136b_8 : Rule := ⟨.establish, "县、区和乡镇人民政府", "村民违法建设住房举报制度"⟩
theorem rule_ae117bee136b_8 (e : Evidence) :
    review check_ae117bee136b_8 e = .missing ↔ gap check_ae117bee136b_8 e :=
  gap_iff check_ae117bee136b_8 e
example : tests check_ae117bee136b_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第十八条（节选）　市、县、区人民政府和九华山风景区管委会应当编制古建筑保护规划。
编制文件
-/
def check_d8df5b731ae0_18 : Rule := ⟨.compile, "市、县、区人民政府和九华山风景区管委会", "古建筑保护规划"⟩
theorem rule_d8df5b731ae0_18 (e : Evidence) :
    review check_d8df5b731ae0_18 e = .missing ↔ gap check_d8df5b731ae0_18 e :=
  gap_iff check_d8df5b731ae0_18 e
example : tests check_d8df5b731ae0_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第二十一条（节选）　维修古建筑应当制定维修方案，
制定文件
-/
def check_d8df5b731ae0_21 : Rule := ⟨.formulate, "维修古建筑", "维修方案"⟩
theorem rule_d8df5b731ae0_21 (e : Evidence) :
    review check_d8df5b731ae0_21 e = .missing ↔ gap check_d8df5b731ae0_21 e :=
  gap_iff check_d8df5b731ae0_21 e
example : tests check_d8df5b731ae0_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第六条（节选）　城市管理委员会应当设立办公室，
建立或设立事项
-/
def check_9ddf1a8e5ec8_6 : Rule := ⟨.establish, "城市管理委员会", "办公室"⟩
theorem rule_9ddf1a8e5ec8_6 (e : Evidence) :
    review check_9ddf1a8e5ec8_6 e = .missing ↔ gap check_9ddf1a8e5ec8_6 e :=
  gap_iff check_9ddf1a8e5ec8_6 e
example : tests check_9ddf1a8e5ec8_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第五条（节选）　市、县区人民政府应当将居家养老服务工作纳入本区域国民经济和社会发展规划、年度计划，
纳入或列入事项
-/
def check_a25ae08e6792_5 : Rule := ⟨.includeIn "本区域国民经济和社会发展规划、年度计划", "市、县区人民政府", "居家养老服务工作"⟩
theorem rule_a25ae08e6792_5 (e : Evidence) :
    review check_a25ae08e6792_5 e = .missing ↔ gap check_a25ae08e6792_5 e :=
  gap_iff check_a25ae08e6792_5 e
example : tests check_a25ae08e6792_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第二十五条（节选）　市、县区人民政府应当将居家养老服务补贴、公共设施建设等经费列入本级财政预算，
纳入或列入事项
-/
def check_a25ae08e6792_25 : Rule := ⟨.includeIn "本级财政预算", "市、县区人民政府", "居家养老服务补贴、公共设施建设等经费"⟩
theorem rule_a25ae08e6792_25 (e : Evidence) :
    review check_a25ae08e6792_25 e = .missing ↔ gap check_a25ae08e6792_25 e :=
  gap_iff check_a25ae08e6792_25 e
example : tests check_a25ae08e6792_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第二十五条（节选）　公安机关、发展改革、自然资源和规划、住房和城乡建设、城市管理、民政、交通运输、农业农村、林业、文化和旅游、卫生健康、生态环境、市场监管等部门，应当完善检查监督、投诉举报、教育指导、奖励惩戒等文明行为促进工作机制，
健全或完善事项
-/
def check_13d2d2e04aa2_25 : Rule := ⟨.improve, "公安机关、发展改革、自然资源和规划、住房和城乡建设、城市管理、民政、交通运输、农业农村、林业、文化和旅游、卫生健康、生态环境、市场监管等部门，", "检查监督、投诉举报、教育指导、奖励惩戒等文明行为促进工作机制"⟩
theorem rule_13d2d2e04aa2_25 (e : Evidence) :
    review check_13d2d2e04aa2_25 e = .missing ↔ gap check_13d2d2e04aa2_25 e :=
  gap_iff check_13d2d2e04aa2_25 e
example : tests check_13d2d2e04aa2_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第十四条（节选）　市和县、区人民政府应当建立健全投诉举报制度，
建立与健全事项
-/
def check_258bd5866c6b_14 : Rule := ⟨.both, "市和县、区人民政府", "投诉举报制度"⟩
theorem rule_258bd5866c6b_14 (e : Evidence) :
    review check_258bd5866c6b_14 e = .missing ↔ gap check_258bd5866c6b_14 e :=
  gap_iff check_258bd5866c6b_14 e
example : tests check_258bd5866c6b_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第八条（节选）　水行政主管部门和乡镇人民政府、街道办事处应当建立河道采砂违法行为举报制度，
建立或设立事项
-/
def check_5d04df693b27_8 : Rule := ⟨.establish, "水行政主管部门和乡镇人民政府、街道办事处", "河道采砂违法行为举报制度"⟩
theorem rule_5d04df693b27_8 (e : Evidence) :
    review check_5d04df693b27_8 e = .missing ↔ gap check_5d04df693b27_8 e :=
  gap_iff check_5d04df693b27_8 e
example : tests check_5d04df693b27_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第三十一条（节选）　水行政主管部门和乡镇人民政府、街道办事处应当建立和完善行政执法全过程记录制度和行政执法公示制度，
建立与健全事项
-/
def check_5d04df693b27_31 : Rule := ⟨.both, "水行政主管部门和乡镇人民政府、街道办事处", "行政执法全过程记录制度和行政执法公示制度"⟩
theorem rule_5d04df693b27_31 (e : Evidence) :
    review check_5d04df693b27_31 e = .missing ↔ gap check_5d04df693b27_31 e :=
  gap_iff check_5d04df693b27_31 e
example : tests check_5d04df693b27_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第四条（节选）　市和县、区人民政府应当将海绵城市建设和管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6f9b970f7a58_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和县、区人民政府", "海绵城市建设和管理工作"⟩
theorem rule_6f9b970f7a58_4 (e : Evidence) :
    review check_6f9b970f7a58_4 e = .missing ↔ gap check_6f9b970f7a58_4 e :=
  gap_iff check_6f9b970f7a58_4 e
example : tests check_6f9b970f7a58_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第十六条（节选）　市和县、区人民政府住房城乡建设行政主管部门应当将海绵城市建设项目纳入建设工程质量管理范围，
纳入或列入事项
-/
def check_6f9b970f7a58_16 : Rule := ⟨.includeIn "建设工程质量管理范围", "市和县、区人民政府住房城乡建设行政主管部门", "海绵城市建设项目"⟩
theorem rule_6f9b970f7a58_16 (e : Evidence) :
    review check_6f9b970f7a58_16 e = .missing ↔ gap check_6f9b970f7a58_16 e :=
  gap_iff check_6f9b970f7a58_16 e
example : tests check_6f9b970f7a58_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第七条（节选）　机关、社会团体、企业事业单位和其他组织应当建立健全卫生管理制度，
建立与健全事项
-/
def check_1d40e6196a55_7 : Rule := ⟨.both, "机关、社会团体、企业事业单位和其他组织", "卫生管理制度"⟩
theorem rule_1d40e6196a55_7 (e : Evidence) :
    review check_1d40e6196a55_7 e = .missing ↔ gap check_1d40e6196a55_7 e :=
  gap_iff check_1d40e6196a55_7 e
example : tests check_1d40e6196a55_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第十九条（节选）　爱卫会应当建立健全投诉举报制度，
建立与健全事项
-/
def check_1d40e6196a55_19 : Rule := ⟨.both, "爱卫会", "投诉举报制度"⟩
theorem rule_1d40e6196a55_19 (e : Evidence) :
    review check_1d40e6196a55_19 e = .missing ↔ gap check_1d40e6196a55_19 e :=
  gap_iff check_1d40e6196a55_19 e
example : tests check_1d40e6196a55_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
