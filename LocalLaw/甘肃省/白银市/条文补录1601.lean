import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第五条（节选）　市、县（区）人民政府应当将农作物秸秆露天禁烧和利用工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_16ae6e7e3757_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "农作物秸秆露天禁烧和利用工作"⟩
theorem rule_16ae6e7e3757_5 (e : Evidence) :
    review check_16ae6e7e3757_5 e = .missing ↔ gap check_16ae6e7e3757_5 e :=
  gap_iff check_16ae6e7e3757_5 e
example : tests check_16ae6e7e3757_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第十八条（节选）　市生态环境主管部门及其派出机构、乡（镇）人民政府、街道办事处应当建立露天焚烧农作物秸秆举报制度，
建立或设立事项
-/
def check_16ae6e7e3757_18 : Rule := ⟨.establish, "市生态环境主管部门及其派出机构、乡（镇）人民政府、街道办事处", "露天焚烧农作物秸秆举报制度"⟩
theorem rule_16ae6e7e3757_18 (e : Evidence) :
    review check_16ae6e7e3757_18 e = .missing ↔ gap check_16ae6e7e3757_18 e :=
  gap_iff check_16ae6e7e3757_18 e
example : tests check_16ae6e7e3757_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第七条（节选）　市、县（区）人民政府应当建立健全协调联动、集约高效的全流程诉求办理体系，
建立与健全事项
-/
def check_6a8630801f77_7 : Rule := ⟨.both, "市、县（区）人民政府", "协调联动、集约高效的全流程诉求办理体系"⟩
theorem rule_6a8630801f77_7 (e : Evidence) :
    review check_6a8630801f77_7 e = .missing ↔ gap check_6a8630801f77_7 e :=
  gap_iff check_6a8630801f77_7 e
example : tests check_6a8630801f77_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第十六条（节选）　承担公共服务职责的企业事业单位应当建立完善公共服务保障和应急处置等工作机制，
建立与健全事项
-/
def check_6a8630801f77_16 : Rule := ⟨.both, "承担公共服务职责的企业事业单位", "公共服务保障和应急处置等工作机制"⟩
theorem rule_6a8630801f77_16 (e : Evidence) :
    review check_6a8630801f77_16 e = .missing ↔ gap check_6a8630801f77_16 e :=
  gap_iff check_6a8630801f77_16 e
example : tests check_6a8630801f77_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第四条（节选）　市、县（区）人民政府应当将爱国卫生工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e01d2490cd33_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "爱国卫生工作"⟩
theorem rule_e01d2490cd33_4 (e : Evidence) :
    review check_e01d2490cd33_4 e = .missing ↔ gap check_e01d2490cd33_4 e :=
  gap_iff check_e01d2490cd33_4 e
example : tests check_e01d2490cd33_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第十八条（节选）　人员聚集场所、易孳生病媒生物的场所应当建立健全病媒生物预防控制制度，
建立与健全事项
-/
def check_e01d2490cd33_18 : Rule := ⟨.both, "人员聚集场所、易孳生病媒生物的场所", "病媒生物预防控制制度"⟩
theorem rule_e01d2490cd33_18 (e : Evidence) :
    review check_e01d2490cd33_18 e = .missing ↔ gap check_e01d2490cd33_18 e :=
  gap_iff check_e01d2490cd33_18 e
example : tests check_e01d2490cd33_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第二十五条（节选）　市、县（区）人民政府文化和旅游主管部门应当健全非物质文化遗产代表性项目名录体系，
健全或完善事项
-/
def check_4f6fbe856662_25 : Rule := ⟨.improve, "市、县（区）人民政府文化和旅游主管部门", "非物质文化遗产代表性项目名录体系"⟩
theorem rule_4f6fbe856662_25 (e : Evidence) :
    review check_4f6fbe856662_25 e = .missing ↔ gap check_4f6fbe856662_25 e :=
  gap_iff check_4f6fbe856662_25 e
example : tests check_4f6fbe856662_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
