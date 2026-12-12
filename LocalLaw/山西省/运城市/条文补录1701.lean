import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第七条（节选）　市、永济市人民政府应当加强伍姓湖保护的宣传教育，
加强工作
-/
def check_20af533136c1_7 : Rule := ⟨"市、永济市人民政府", .strengthen, "伍姓湖保护的宣传教育"⟩
theorem rule_20af533136c1_7 (e : Evidence) :
    review check_20af533136c1_7 e = .missing ↔ gap check_20af533136c1_7 e :=
  gap_iff check_20af533136c1_7 e
example : tests check_20af533136c1_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当组织农业农村、住房和城乡建设、生态环境、卫生健康、自然资源和商务等主管部门开展农村环境卫生管理联合执法。
组织活动
-/
def check_d49ce57f65e5_29 : Rule := ⟨"市、县（市、区）人民政府", .organize, "农业农村、住房和城乡建设、生态环境、卫生健康、自然资源和商务等主管部门开展农村环境卫生管理联合执法"⟩
theorem rule_d49ce57f65e5_29 (e : Evidence) :
    review check_d49ce57f65e5_29 e = .missing ↔ gap check_d49ce57f65e5_29 e :=
  gap_iff check_d49ce57f65e5_29 e
example : tests check_d49ce57f65e5_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文节选
第六条（节选）　市、新绛县人民政府应当加强对古堆泉水资源节约和保护的宣传教育。
加强工作
-/
def check_a5a2842ebe55_6 : Rule := ⟨"市、新绛县人民政府", .strengthen, "对古堆泉水资源节约和保护的宣传教育"⟩
theorem rule_a5a2842ebe55_6 (e : Evidence) :
    review check_a5a2842ebe55_6 e = .missing ↔ gap check_a5a2842ebe55_6 e :=
  gap_iff check_a5a2842ebe55_6 e
example : tests check_a5a2842ebe55_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第十七条（节选）　国家湿地公园所在地的县（市、区）人民政府应当加强国家湿地公园范围内的湿地修复工作，
加强工作
-/
def check_e4ea228da7ef_17 : Rule := ⟨"国家湿地公园所在地的县（市、区）人民政府", .strengthen, "国家湿地公园范围内的湿地修复工作"⟩
theorem rule_e4ea228da7ef_17 (e : Evidence) :
    review check_e4ea228da7ef_17 e = .missing ↔ gap check_e4ea228da7ef_17 e :=
  gap_iff check_e4ea228da7ef_17 e
example : tests check_e4ea228da7ef_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第十三条（节选）　市人民政府和流域内县（市、区）人民政府林业和水行政主管部门应当加强对涑水河流域内盐池、伍姓湖、硝池滩（西源湖水库）、北门滩、鸭子池、汤里滩等天然湖泊和流域水库水域湿地的恢复治理。
加强工作
-/
def check_9e1b5bf1216a_13 : Rule := ⟨"市人民政府和流域内县（市、区）人民政府林业和水行政主管部门", .strengthen, "对涑水河流域内盐池、伍姓湖、硝池滩（西源湖水库）、北门滩、鸭子池、汤里滩等天然湖泊和流域水库水域湿地的恢复治理"⟩
theorem rule_9e1b5bf1216a_13 (e : Evidence) :
    review check_9e1b5bf1216a_13 e = .missing ↔ gap check_9e1b5bf1216a_13 e :=
  gap_iff check_9e1b5bf1216a_13 e
example : tests check_9e1b5bf1216a_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第三十一条（节选）　流域内县（市、区）人民政府应当组织水利、环境保护、国土资源、林业、农业、气象等行政主管部门，
组织活动
-/
def check_9e1b5bf1216a_31 : Rule := ⟨"流域内县（市、区）人民政府", .organize, "水利、环境保护、国土资源、林业、农业、气象等行政主管部门"⟩
theorem rule_9e1b5bf1216a_31 (e : Evidence) :
    review check_9e1b5bf1216a_31 e = .missing ↔ gap check_9e1b5bf1216a_31 e :=
  gap_iff check_9e1b5bf1216a_31 e
example : tests check_9e1b5bf1216a_31 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第二十条（节选）　使用电动自行车从事快递、外卖等经营活动的企业应当加强安全生产教育和管理，
加强工作
-/
def check_d2a646298fb4_20 : Rule := ⟨"使用电动自行车从事快递、外卖等经营活动的企业", .strengthen, "安全生产教育和管理"⟩
theorem rule_d2a646298fb4_20 (e : Evidence) :
    review check_d2a646298fb4_20 e = .missing ↔ gap check_d2a646298fb4_20 e :=
  gap_iff check_d2a646298fb4_20 e
example : tests check_d2a646298fb4_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第六条（节选）　市、盐湖所在地的县（区）人民政府应当加强盐湖保护的宣传教育，
加强工作
-/
def check_4e761cd0c6ec_6 : Rule := ⟨"市、盐湖所在地的县（区）人民政府", .strengthen, "盐湖保护的宣传教育"⟩
theorem rule_4e761cd0c6ec_6 (e : Evidence) :
    review check_4e761cd0c6ec_6 e = .missing ↔ gap check_4e761cd0c6ec_6 e :=
  gap_iff check_4e761cd0c6ec_6 e
example : tests check_4e761cd0c6ec_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
