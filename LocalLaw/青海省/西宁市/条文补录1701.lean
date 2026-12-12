import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第五条（节选）　村（居）民委员会和业主委员会、物业服务企业应当开展相关法律法规和养犬知识的宣传。
开展活动
-/
def check_b4919a16664c_5 : Rule := ⟨"村（居）民委员会和业主委员会、物业服务企业", .conduct, "相关法律法规和养犬知识的宣传"⟩
theorem rule_b4919a16664c_5 (e : Evidence) :
    review check_b4919a16664c_5 e = .missing ↔ gap check_b4919a16664c_5 e :=
  gap_iff check_b4919a16664c_5 e
example : tests check_b4919a16664c_5 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第四条（节选）　市、区、县人民政府应当加强对城建档案工作的领导，
加强工作
-/
def check_a064dd8dea17_4 : Rule := ⟨"市、区、县人民政府", .strengthen, "对城建档案工作的领导"⟩
theorem rule_a064dd8dea17_4 (e : Evidence) :
    review check_a064dd8dea17_4 e = .missing ↔ gap check_a064dd8dea17_4 e :=
  gap_iff check_a064dd8dea17_4 e
example : tests check_a064dd8dea17_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第三十九条（节选）　市、县（区）人民政府应当加强对建设施工和运输的管理，
加强工作
-/
def check_28e72d5853b2_39 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对建设施工和运输的管理"⟩
theorem rule_28e72d5853b2_39 (e : Evidence) :
    review check_28e72d5853b2_39 e = .missing ↔ gap check_28e72d5853b2_39 e :=
  gap_iff check_28e72d5853b2_39 e
example : tests check_28e72d5853b2_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文节选
第五条（节选）　市、县（区）人民政府应当加强对安全生产工作的领导，
加强工作
-/
def check_19e1887cc19d_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对安全生产工作的领导"⟩
theorem rule_19e1887cc19d_5 (e : Evidence) :
    review check_19e1887cc19d_5 e = .missing ↔ gap check_19e1887cc19d_5 e :=
  gap_iff check_19e1887cc19d_5 e
example : tests check_19e1887cc19d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第六条（节选）　新闻出版、文化、教育等部门应当加强市容环境卫生法律法规和科学知识的宣传教育。
加强工作
-/
def check_c1b654bc03ab_6 : Rule := ⟨"新闻出版、文化、教育等部门", .strengthen, "市容环境卫生法律法规和科学知识的宣传教育"⟩
theorem rule_c1b654bc03ab_6 (e : Evidence) :
    review check_c1b654bc03ab_6 e = .missing ↔ gap check_c1b654bc03ab_6 e :=
  gap_iff check_c1b654bc03ab_6 e
example : tests check_c1b654bc03ab_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第四条（节选）　市、县（区）人民政府应当加强对建设示范中心城市工作的领导，
加强工作
-/
def check_97d706d20909_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对建设示范中心城市工作的领导"⟩
theorem rule_97d706d20909_4 (e : Evidence) :
    review check_97d706d20909_4 e = .missing ↔ gap check_97d706d20909_4 e :=
  gap_iff check_97d706d20909_4 e
example : tests check_97d706d20909_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第十三条（节选）　市、县（区）人民政府发展改革部门应当加强对建设示范中心城市项目的监督管理，
加强工作
-/
def check_97d706d20909_13 : Rule := ⟨"市、县（区）人民政府发展改革部门", .strengthen, "对建设示范中心城市项目的监督管理"⟩
theorem rule_97d706d20909_13 (e : Evidence) :
    review check_97d706d20909_13 e = .missing ↔ gap check_97d706d20909_13 e :=
  gap_iff check_97d706d20909_13 e
example : tests check_97d706d20909_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第二十二条（节选）　市、县（区）人民政府应当开展水流、森林、山岭、草地、湿地、荒地、滩涂以及探明储量的矿产资源等自然资源统一确权登记，
开展活动
-/
def check_1445905ad4fa_22 : Rule := ⟨"市、县（区）人民政府", .conduct, "水流、森林、山岭、草地、湿地、荒地、滩涂以及探明储量的矿产资源等自然资源统一确权登记"⟩
theorem rule_1445905ad4fa_22 (e : Evidence) :
    review check_1445905ad4fa_22 e = .missing ↔ gap check_1445905ad4fa_22 e :=
  gap_iff check_1445905ad4fa_22 e
example : tests check_1445905ad4fa_22 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第二十九条（节选）　市、县人民政府应当加强水土流失治理，
加强工作
-/
def check_1445905ad4fa_29 : Rule := ⟨"市、县人民政府", .strengthen, "水土流失治理"⟩
theorem rule_1445905ad4fa_29 (e : Evidence) :
    review check_1445905ad4fa_29 e = .missing ↔ gap check_1445905ad4fa_29 e :=
  gap_iff check_1445905ad4fa_29 e
example : tests check_1445905ad4fa_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第三十一条（节选）　市、县人民政府应当加强森林草原资源保护，
加强工作
-/
def check_1445905ad4fa_31 : Rule := ⟨"市、县人民政府", .strengthen, "森林草原资源保护"⟩
theorem rule_1445905ad4fa_31 (e : Evidence) :
    review check_1445905ad4fa_31 e = .missing ↔ gap check_1445905ad4fa_31 e :=
  gap_iff check_1445905ad4fa_31 e
example : tests check_1445905ad4fa_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第五条（节选）　市、县（区）人民政府应当加强对水资源的统一管理和保护工作，
加强工作
-/
def check_87d5b40165a1_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对水资源的统一管理和保护工作"⟩
theorem rule_87d5b40165a1_5 (e : Evidence) :
    review check_87d5b40165a1_5 e = .missing ↔ gap check_87d5b40165a1_5 e :=
  gap_iff check_87d5b40165a1_5 e
example : tests check_87d5b40165a1_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第二十条（节选）　市、县（区）人民政府城乡建设主管部门应当加强市政排水管网管理，
加强工作
-/
def check_6ace1ba4279a_20 : Rule := ⟨"市、县（区）人民政府城乡建设主管部门", .strengthen, "市政排水管网管理"⟩
theorem rule_6ace1ba4279a_20 (e : Evidence) :
    review check_6ace1ba4279a_20 e = .missing ↔ gap check_6ace1ba4279a_20 e :=
  gap_iff check_6ace1ba4279a_20 e
example : tests check_6ace1ba4279a_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第二十一条（节选）　市、县（区）人民政府城乡建设主管部门应当加强对城镇污水集中处理设施运营的监督管理。
加强工作
-/
def check_6ace1ba4279a_21 : Rule := ⟨"市、县（区）人民政府城乡建设主管部门", .strengthen, "对城镇污水集中处理设施运营的监督管理"⟩
theorem rule_6ace1ba4279a_21 (e : Evidence) :
    review check_6ace1ba4279a_21 e = .missing ↔ gap check_6ace1ba4279a_21 e :=
  gap_iff check_6ace1ba4279a_21 e
example : tests check_6ace1ba4279a_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第二十二条（节选）　市、县（区）人民政府城乡建设主管部门应当加强对污泥处理处置单位的监督管理。
加强工作
-/
def check_6ace1ba4279a_22 : Rule := ⟨"市、县（区）人民政府城乡建设主管部门", .strengthen, "对污泥处理处置单位的监督管理"⟩
theorem rule_6ace1ba4279a_22 (e : Evidence) :
    review check_6ace1ba4279a_22 e = .missing ↔ gap check_6ace1ba4279a_22 e :=
  gap_iff check_6ace1ba4279a_22 e
example : tests check_6ace1ba4279a_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第六十条（节选）　市、县（区）物业管理行政主管部门和街道办事处、乡（镇）人民政府应当组织开展物业管理法律、法规的宣传工作，
组织开展活动
-/
def check_0e50ab69a8e7_60 : Rule := ⟨"市、县（区）物业管理行政主管部门和街道办事处、乡（镇）人民政府", .organizeConduct, "物业管理法律、法规的宣传工作"⟩
theorem rule_0e50ab69a8e7_60 (e : Evidence) :
    review check_0e50ab69a8e7_60 e = .missing ↔ gap check_0e50ab69a8e7_60 e :=
  gap_iff check_0e50ab69a8e7_60 e
example : tests check_0e50ab69a8e7_60 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
原文节选
第十三条（节选）　文化、广播、电视、新闻、出版部门应当加强对文化市场的管理，
加强工作
-/
def check_bafad276c53f_13 : Rule := ⟨"文化、广播、电视、新闻、出版部门", .strengthen, "对文化市场的管理"⟩
theorem rule_bafad276c53f_13 (e : Evidence) :
    review check_bafad276c53f_13 e = .missing ↔ gap check_bafad276c53f_13 e :=
  gap_iff check_bafad276c53f_13 e
example : tests check_bafad276c53f_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
