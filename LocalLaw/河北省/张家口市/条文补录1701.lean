import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第七条（节选）　市人民政府、桥西区人民政府应当组织编制张家口堡文物保护规划、历史文化街区规划、相关专项规划、保护利用实施细则、风貌导则、业态导则等规划文件，
组织活动
-/
def check_31bb5a12b321_7 : Rule := ⟨"市人民政府、桥西区人民政府", .organize, "编制张家口堡文物保护规划、历史文化街区规划、相关专项规划、保护利用实施细则、风貌导则、业态导则等规划文件"⟩
theorem rule_31bb5a12b321_7 (e : Evidence) :
    review check_31bb5a12b321_7 e = .missing ↔ gap check_31bb5a12b321_7 e :=
  gap_iff check_31bb5a12b321_7 e
example : tests check_31bb5a12b321_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第九条（节选）　市人民政府、桥西区人民政府应当加强对张家口堡保护、管理、展示和利用活动相关法律法规的宣传教育工作。
加强工作
-/
def check_31bb5a12b321_9 : Rule := ⟨"市人民政府、桥西区人民政府", .strengthen, "对张家口堡保护、管理、展示和利用活动相关法律法规的宣传教育工作"⟩
theorem rule_31bb5a12b321_9 (e : Evidence) :
    review check_31bb5a12b321_9 e = .missing ↔ gap check_31bb5a12b321_9 e :=
  gap_iff check_31bb5a12b321_9 e
example : tests check_31bb5a12b321_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第二十条（节选）　市、县级人民政府应当加强对地下水污染防治的监督与管理，
加强工作
-/
def check_cbef9b900c60_20 : Rule := ⟨"市、县级人民政府", .strengthen, "对地下水污染防治的监督与管理"⟩
theorem rule_cbef9b900c60_20 (e : Evidence) :
    review check_cbef9b900c60_20 e = .missing ↔ gap check_cbef9b900c60_20 e :=
  gap_iff check_cbef9b900c60_20 e
example : tests check_cbef9b900c60_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第三十一条（节选）　市、县级人民政府应当加强棚户区安全管理，
加强工作
-/
def check_6bddf5aebdfd_31 : Rule := ⟨"市、县级人民政府", .strengthen, "棚户区安全管理"⟩
theorem rule_6bddf5aebdfd_31 (e : Evidence) :
    review check_6bddf5aebdfd_31 e = .missing ↔ gap check_6bddf5aebdfd_31 e :=
  gap_iff check_6bddf5aebdfd_31 e
example : tests check_6bddf5aebdfd_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第四条（节选）　市、县级人民政府应当加强对快递业工作的领导，
加强工作
-/
def check_8b7e3df0e11c_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对快递业工作的领导"⟩
theorem rule_8b7e3df0e11c_4 (e : Evidence) :
    review check_8b7e3df0e11c_4 e = .missing ↔ gap check_8b7e3df0e11c_4 e :=
  gap_iff check_8b7e3df0e11c_4 e
example : tests check_8b7e3df0e11c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第四条（节选）　市、县级人民政府应当加强对气候资源保护和开发利用工作的领导，
加强工作
-/
def check_cdee6ecf3ff7_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对气候资源保护和开发利用工作的领导"⟩
theorem rule_cdee6ecf3ff7_4 (e : Evidence) :
    review check_cdee6ecf3ff7_4 e = .missing ↔ gap check_cdee6ecf3ff7_4 e :=
  gap_iff check_cdee6ecf3ff7_4 e
example : tests check_cdee6ecf3ff7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第十二条（节选）　市、县级人民政府应当组织气象、能源、发展改革、自然资源和规划、生态环境、住房城乡建设、数据和政务服务、水务、科技、农业农村、林草、文化广电和旅游、工业和信息化、应急管理、城市管理等部门，
组织活动
-/
def check_cdee6ecf3ff7_12 : Rule := ⟨"市、县级人民政府", .organize, "气象、能源、发展改革、自然资源和规划、生态环境、住房城乡建设、数据和政务服务、水务、科技、农业农村、林草、文化广电和旅游、工业和信息化、应急管理、城市管理等部门"⟩
theorem rule_cdee6ecf3ff7_12 (e : Evidence) :
    review check_cdee6ecf3ff7_12 e = .missing ↔ gap check_cdee6ecf3ff7_12 e :=
  gap_iff check_cdee6ecf3ff7_12 e
example : tests check_cdee6ecf3ff7_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第二十二条（节选）　市、县级人民政府应当组织开展沿河环库水源涵养林、水土保持林、防风固沙林等防护林工程建设，
组织开展活动
-/
def check_2d43a677dec4_22 : Rule := ⟨"市、县级人民政府", .organizeConduct, "沿河环库水源涵养林、水土保持林、防风固沙林等防护林工程建设"⟩
theorem rule_2d43a677dec4_22 (e : Evidence) :
    review check_2d43a677dec4_22 e = .missing ↔ gap check_2d43a677dec4_22 e :=
  gap_iff check_2d43a677dec4_22 e
example : tests check_2d43a677dec4_22 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第十六条（节选）　市、县级人民政府农业农村、商务等主管部门应当加强果蔬生产基地、农贸市场、标准化菜市场和超市管理，
加强工作
-/
def check_1f51a4a674b7_16 : Rule := ⟨"市、县级人民政府农业农村、商务等主管部门", .strengthen, "果蔬生产基地、农贸市场、标准化菜市场和超市管理"⟩
theorem rule_1f51a4a674b7_16 (e : Evidence) :
    review check_1f51a4a674b7_16 e = .missing ↔ gap check_1f51a4a674b7_16 e :=
  gap_iff check_1f51a4a674b7_16 e
example : tests check_1f51a4a674b7_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第七条（节选）　市、蔚县人民政府及其有关部门应当加强法律法规的宣传教育，
加强工作
-/
def check_87f7cfd59687_7 : Rule := ⟨"市、蔚县人民政府及其有关部门", .strengthen, "法律法规的宣传教育"⟩
theorem rule_87f7cfd59687_7 (e : Evidence) :
    review check_87f7cfd59687_7 e = .missing ↔ gap check_87f7cfd59687_7 e :=
  gap_iff check_87f7cfd59687_7 e
example : tests check_87f7cfd59687_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
