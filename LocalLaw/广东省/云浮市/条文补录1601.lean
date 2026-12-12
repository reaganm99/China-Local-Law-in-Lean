import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立健全全民阅读激励机制，
建立与健全事项
-/
def check_e2026add92f2_7 : Rule := ⟨.both, "市、县（市、区）人民政府", "全民阅读激励机制"⟩
theorem rule_e2026add92f2_7 (e : Evidence) :
    review check_e2026add92f2_7 e = .missing ↔ gap check_e2026add92f2_7 e :=
  gap_iff check_e2026add92f2_7 e
example : tests check_e2026add92f2_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第八条（节选）　市、县（市、区）人民政府应当将全民阅读服务设施建设纳入本级国土空间规划，
纳入或列入事项
-/
def check_e2026add92f2_8 : Rule := ⟨.includeIn "本级国土空间规划", "市、县（市、区）人民政府", "全民阅读服务设施建设"⟩
theorem rule_e2026add92f2_8 (e : Evidence) :
    review check_e2026add92f2_8 e = .missing ↔ gap check_e2026add92f2_8 e :=
  gap_iff check_e2026add92f2_8 e
example : tests check_e2026add92f2_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第九条（节选）　市、县级公共图书馆应当完善数字化、网络化服务和配送体系，
健全或完善事项
-/
def check_e2026add92f2_9 : Rule := ⟨.improve, "市、县级公共图书馆", "数字化、网络化服务和配送体系"⟩
theorem rule_e2026add92f2_9 (e : Evidence) :
    review check_e2026add92f2_9 e = .missing ↔ gap check_e2026add92f2_9 e :=
  gap_iff check_e2026add92f2_9 e
example : tests check_e2026add92f2_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第二十二条（节选）　市、县（市、区）新闻出版、教育、科技、文化广电旅游体育等部门应当建立科学、公开的全民阅读优秀书目遴选机制，
建立或设立事项
-/
def check_e2026add92f2_22 : Rule := ⟨.establish, "市、县（市、区）新闻出版、教育、科技、文化广电旅游体育等部门", "科学、公开的全民阅读优秀书目遴选机制"⟩
theorem rule_e2026add92f2_22 (e : Evidence) :
    review check_e2026add92f2_22 e = .missing ↔ gap check_e2026add92f2_22 e :=
  gap_iff check_e2026add92f2_22 e
example : tests check_e2026add92f2_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第三十五条（节选）　城市集贸市场和其他商品交易市场的开办者、经营管理者应当建立健全环境卫生管理制度，
建立与健全事项
-/
def check_00aef399f7f7_35 : Rule := ⟨.both, "城市集贸市场和其他商品交易市场的开办者、经营管理者", "环境卫生管理制度"⟩
theorem rule_00aef399f7f7_35 (e : Evidence) :
    review check_00aef399f7f7_35 e = .missing ↔ gap check_00aef399f7f7_35 e :=
  gap_iff check_00aef399f7f7_35 e
example : tests check_00aef399f7f7_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门、工业园区管理机构应当建立入园产业项目评估机制，
建立或设立事项
-/
def check_116f64bd05ae_14 : Rule := ⟨.establish, "市、县（市、区）人民政府及其有关部门、工业园区管理机构", "入园产业项目评估机制"⟩
theorem rule_116f64bd05ae_14 (e : Evidence) :
    review check_116f64bd05ae_14 e = .missing ↔ gap check_116f64bd05ae_14 e :=
  gap_iff check_116f64bd05ae_14 e
example : tests check_116f64bd05ae_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立工业园区用地保障机制，
建立或设立事项
-/
def check_116f64bd05ae_17 : Rule := ⟨.establish, "市、县（市、区）人民政府", "工业园区用地保障机制"⟩
theorem rule_116f64bd05ae_17 (e : Evidence) :
    review check_116f64bd05ae_17 e = .missing ↔ gap check_116f64bd05ae_17 e :=
  gap_iff check_116f64bd05ae_17 e
example : tests check_116f64bd05ae_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立健全招商引资工作的组织协调机制，
建立与健全事项
-/
def check_116f64bd05ae_25 : Rule := ⟨.both, "市、县（市、区）人民政府", "招商引资工作的组织协调机制"⟩
theorem rule_116f64bd05ae_25 (e : Evidence) :
    review check_116f64bd05ae_25 e = .missing ↔ gap check_116f64bd05ae_25 e :=
  gap_iff check_116f64bd05ae_25 e
example : tests check_116f64bd05ae_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立健全激励和风险补偿机制，
建立与健全事项
-/
def check_116f64bd05ae_27 : Rule := ⟨.both, "市、县（市、区）人民政府", "激励和风险补偿机制"⟩
theorem rule_116f64bd05ae_27 (e : Evidence) :
    review check_116f64bd05ae_27 e = .missing ↔ gap check_116f64bd05ae_27 e :=
  gap_iff check_116f64bd05ae_27 e
example : tests check_116f64bd05ae_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第四十七条（节选）　农村生活污水收集处理设施的维护运营单位应当建立污水集中处理设施维护运营管理台账，
建立或设立事项
-/
def check_a17d194bf51c_47 : Rule := ⟨.establish, "农村生活污水收集处理设施的维护运营单位", "污水集中处理设施维护运营管理台账"⟩
theorem rule_a17d194bf51c_47 (e : Evidence) :
    review check_a17d194bf51c_47 e = .missing ↔ gap check_a17d194bf51c_47 e :=
  gap_iff check_a17d194bf51c_47 e
example : tests check_a17d194bf51c_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第五十条（节选）　县（市、区）人民政府应当建立筹集农村生活污水处理资金制度，
建立或设立事项
-/
def check_a17d194bf51c_50 : Rule := ⟨.establish, "县（市、区）人民政府", "筹集农村生活污水处理资金制度"⟩
theorem rule_a17d194bf51c_50 (e : Evidence) :
    review check_a17d194bf51c_50 e = .missing ↔ gap check_a17d194bf51c_50 e :=
  gap_iff check_a17d194bf51c_50 e
example : tests check_a17d194bf51c_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第二十一条（节选）　市、县（市、区）人民政府及有关部门应当建立健全对见义勇为人员、道德模范、身边好人、优秀志愿者等文明行为促进先进典型的奖励制度和困难帮扶制度。
建立与健全事项
-/
def check_d797307f3cdf_21 : Rule := ⟨.both, "市、县（市、区）人民政府及有关部门", "对见义勇为人员、道德模范、身边好人、优秀志愿者等文明行为促进先进典型的奖励制度和困难帮扶制度"⟩
theorem rule_d797307f3cdf_21 (e : Evidence) :
    review check_d797307f3cdf_21 e = .missing ↔ gap check_d797307f3cdf_21 e :=
  gap_iff check_d797307f3cdf_21 e
example : tests check_d797307f3cdf_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立健全文明行为记录制度和激励机制，
建立与健全事项
-/
def check_d797307f3cdf_22 : Rule := ⟨.both, "市、县（市、区）人民政府", "文明行为记录制度和激励机制"⟩
theorem rule_d797307f3cdf_22 (e : Evidence) :
    review check_d797307f3cdf_22 e = .missing ↔ gap check_d797307f3cdf_22 e :=
  gap_iff check_d797307f3cdf_22 e
example : tests check_d797307f3cdf_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立健全暴雨灾害预报预警信息传播机制，
建立与健全事项
-/
def check_a3bfdf7b4694_21 : Rule := ⟨.both, "市、县（市、区）人民政府", "暴雨灾害预报预警信息传播机制"⟩
theorem rule_a3bfdf7b4694_21 (e : Evidence) :
    review check_a3bfdf7b4694_21 e = .missing ↔ gap check_a3bfdf7b4694_21 e :=
  gap_iff check_a3bfdf7b4694_21 e
example : tests check_a3bfdf7b4694_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当将村庄规划建设管理工作纳入乡村振兴工作进行考核。
纳入或列入事项
-/
def check_598401ebae92_47 : Rule := ⟨.includeIn "乡村振兴工作进行考核", "市、县（市、区）人民政府", "村庄规划建设管理工作"⟩
theorem rule_598401ebae92_47 (e : Evidence) :
    review check_598401ebae92_47 e = .missing ↔ gap check_598401ebae92_47 e :=
  gap_iff check_598401ebae92_47 e
example : tests check_598401ebae92_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第十九条（节选）　城乡结合部、人口密集的农村地区和其他有条件的地方应当建立城乡一体的生活垃圾管理系统。
建立或设立事项
-/
def check_00da94801d25_19 : Rule := ⟨.establish, "城乡结合部、人口密集的农村地区和其他有条件的地方", "城乡一体的生活垃圾管理系统"⟩
theorem rule_00da94801d25_19 (e : Evidence) :
    review check_00da94801d25_19 e = .missing ↔ gap check_00da94801d25_19 e :=
  gap_iff check_00da94801d25_19 e
example : tests check_00da94801d25_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
