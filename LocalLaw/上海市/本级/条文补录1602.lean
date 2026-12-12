import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第四十六条（节选）　市和区总工会应当将企事业单位实行职工代表大会制度的情况纳入工会劳动法律法规监督检查的内容。
纳入或列入事项
-/
def check_2e3e8cbd58a1_46 : Rule := ⟨.includeIn "工会劳动法律法规监督检查的内容", "市和区总工会", "企事业单位实行职工代表大会制度的情况"⟩
theorem rule_2e3e8cbd58a1_46 (e : Evidence) :
    review check_2e3e8cbd58a1_46 e = .missing ↔ gap check_2e3e8cbd58a1_46 e :=
  gap_iff check_2e3e8cbd58a1_46 e
example : tests check_2e3e8cbd58a1_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第十八条（节选）　市、区交通行政管理部门应当制定航道养护计划，
制定文件
-/
def check_3b2b686147cd_18 : Rule := ⟨.formulate, "市、区交通行政管理部门", "航道养护计划"⟩
theorem rule_3b2b686147cd_18 (e : Evidence) :
    review check_3b2b686147cd_18 e = .missing ↔ gap check_3b2b686147cd_18 e :=
  gap_iff check_3b2b686147cd_18 e
example : tests check_3b2b686147cd_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第二十五条（节选）　实施药品分段委托生产的，药品上市许可持有人应当建立覆盖研发、生产、检验、上市后监测与评价全过程的质量管理体系，
建立或设立事项
-/
def check_0b9a2e7e1cb4_25 : Rule := ⟨.establish, "实施药品分段委托生产的，药品上市许可持有人", "覆盖研发、生产、检验、上市后监测与评价全过程的质量管理体系"⟩
theorem rule_0b9a2e7e1cb4_25 (e : Evidence) :
    review check_0b9a2e7e1cb4_25 e = .missing ↔ gap check_0b9a2e7e1cb4_25 e :=
  gap_iff check_0b9a2e7e1cb4_25 e
example : tests check_0b9a2e7e1cb4_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第二十六条（节选）　按照国家规定开展细胞治疗药品生产的，药品上市许可持有人和受托生产企业应当建立覆盖材料验收、生产、检验到成品放行、储存和运输交接等全过程质量管理体系和数字化追溯系统，
建立或设立事项
-/
def check_0b9a2e7e1cb4_26 : Rule := ⟨.establish, "按照国家规定开展细胞治疗药品生产的，药品上市许可持有人和受托生产企业", "覆盖材料验收、生产、检验到成品放行、储存和运输交接等全过程质量管理体系和数字化追溯系统"⟩
theorem rule_0b9a2e7e1cb4_26 (e : Evidence) :
    review check_0b9a2e7e1cb4_26 e = .missing ↔ gap check_0b9a2e7e1cb4_26 e :=
  gap_iff check_0b9a2e7e1cb4_26 e
example : tests check_0b9a2e7e1cb4_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第二十九条（节选）　中药饮片生产企业应当建立符合中药饮片特点的技术管理体系，
建立或设立事项
-/
def check_0b9a2e7e1cb4_29 : Rule := ⟨.establish, "中药饮片生产企业", "符合中药饮片特点的技术管理体系"⟩
theorem rule_0b9a2e7e1cb4_29 (e : Evidence) :
    review check_0b9a2e7e1cb4_29 e = .missing ↔ gap check_0b9a2e7e1cb4_29 e :=
  gap_iff check_0b9a2e7e1cb4_29 e
example : tests check_0b9a2e7e1cb4_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第三十六条（节选）　药品批发企业、医疗器械经营企业开展多仓协同的，应当建立统一质量保证体系，
建立或设立事项
-/
def check_0b9a2e7e1cb4_36 : Rule := ⟨.establish, "药品批发企业、医疗器械经营企业开展多仓协同的，", "统一质量保证体系"⟩
theorem rule_0b9a2e7e1cb4_36 (e : Evidence) :
    review check_0b9a2e7e1cb4_36 e = .missing ↔ gap check_0b9a2e7e1cb4_36 e :=
  gap_iff check_0b9a2e7e1cb4_36 e
example : tests check_0b9a2e7e1cb4_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第十三条（节选）　其他部门和单位应当制定防汛的自保预案。
制定文件
-/
def check_80cb2a349fed_13 : Rule := ⟨.formulate, "其他部门和单位", "防汛的自保预案"⟩
theorem rule_80cb2a349fed_13 (e : Evidence) :
    review check_80cb2a349fed_13 e = .missing ↔ gap check_80cb2a349fed_13 e :=
  gap_iff check_80cb2a349fed_13 e
example : tests check_80cb2a349fed_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第四条（节选）　企业与职工一方应当建立集体协商机制，
建立或设立事项
-/
def check_1a6e6038a7bd_4 : Rule := ⟨.establish, "企业与职工一方", "集体协商机制"⟩
theorem rule_1a6e6038a7bd_4 (e : Evidence) :
    review check_1a6e6038a7bd_4 e = .missing ↔ gap check_1a6e6038a7bd_4 e :=
  gap_iff check_1a6e6038a7bd_4 e
example : tests check_1a6e6038a7bd_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第八条（节选）　公安、商务、市场监管、交通、邮政管理、消防救援、城管执法等部门应当建立信息共享和执法协作机制，
建立或设立事项
-/
def check_6ce655c35f24_8 : Rule := ⟨.establish, "公安、商务、市场监管、交通、邮政管理、消防救援、城管执法等部门", "信息共享和执法协作机制"⟩
theorem rule_6ce655c35f24_8 (e : Evidence) :
    review check_6ce655c35f24_8 e = .missing ↔ gap check_6ce655c35f24_8 e :=
  gap_iff check_6ce655c35f24_8 e
example : tests check_6ce655c35f24_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第十三条（节选）　市文化行政管理部门应当制定统一的非物质文化遗产代表性项目认定标准和程序。
制定文件
-/
def check_866ab8169fa6_13 : Rule := ⟨.formulate, "市文化行政管理部门", "统一的非物质文化遗产代表性项目认定标准和程序"⟩
theorem rule_866ab8169fa6_13 (e : Evidence) :
    review check_866ab8169fa6_13 e = .missing ↔ gap check_866ab8169fa6_13 e :=
  gap_iff check_866ab8169fa6_13 e
example : tests check_866ab8169fa6_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第四十一条（节选）　接受非物质文化遗产相关资料、实物捐赠的单位应当建立健全登记入库、管理使用等制度，
建立与健全事项
-/
def check_866ab8169fa6_41 : Rule := ⟨.both, "接受非物质文化遗产相关资料、实物捐赠的单位", "登记入库、管理使用等制度"⟩
theorem rule_866ab8169fa6_41 (e : Evidence) :
    review check_866ab8169fa6_41 e = .missing ↔ gap check_866ab8169fa6_41 e :=
  gap_iff check_866ab8169fa6_41 e
example : tests check_866ab8169fa6_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第五十八条（节选）　本市应当建立健全人大预算审查监督与纪检监察监督、审计监督、出资人监督等各类监督的贯通协调机制，
建立与健全事项
-/
def check_9b22b1f1488f_58 : Rule := ⟨.both, "本市", "人大预算审查监督与纪检监察监督、审计监督、出资人监督等各类监督的贯通协调机制"⟩
theorem rule_9b22b1f1488f_58 (e : Evidence) :
    review check_9b22b1f1488f_58 e = .missing ↔ gap check_9b22b1f1488f_58 e :=
  gap_iff check_9b22b1f1488f_58 e
example : tests check_9b22b1f1488f_58 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第十一条（节选）　各级各类学校应当将食品安全知识纳入相关教育课程。
纳入或列入事项
-/
def check_aabc3adf7d85_11 : Rule := ⟨.includeIn "相关教育课程", "各级各类学校", "食品安全知识"⟩
theorem rule_aabc3adf7d85_11 (e : Evidence) :
    review check_aabc3adf7d85_11 e = .missing ↔ gap check_aabc3adf7d85_11 e :=
  gap_iff check_aabc3adf7d85_11 e
example : tests check_aabc3adf7d85_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第二十四条（节选）　高等学校实施教师和其他专业技术人员分类评价制度的，应当制定科学合理的分类评价标准，
制定文件
-/
def check_5afeaa5b644d_24 : Rule := ⟨.formulate, "高等学校实施教师和其他专业技术人员分类评价制度的，", "科学合理的分类评价标准"⟩
theorem rule_5afeaa5b644d_24 (e : Evidence) :
    review check_5afeaa5b644d_24 e = .missing ↔ gap check_5afeaa5b644d_24 e :=
  gap_iff check_5afeaa5b644d_24 e
example : tests check_5afeaa5b644d_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
