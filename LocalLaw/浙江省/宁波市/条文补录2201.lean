import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第三十五条（节选）　具体比例由市人民政府规定。
制定编制主体
-/
def check_97021d2cfcef_35 : Rule := ⟨"具体比例", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_97021d2cfcef_35 (e : Evidence) :
    review check_97021d2cfcef_35 e = .missing ↔ gap check_97021d2cfcef_35 e :=
  gap_iff check_97021d2cfcef_35 e
example : tests check_97021d2cfcef_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第二十七条（节选）　中等职业学校的毕（结）业生，所学专业有国家颁布的技术等级标准的，由劳动部门组织技术等级考核鉴定，
组织实施主体
-/
def check_a89cd1c9031c_27 : Rule := ⟨"中等职业学校的毕（结）业生，所学专业有国家颁布的技术等级标准的，", "劳动部门", .organize, "组织技术等级考核鉴定", false, false⟩
theorem rule_a89cd1c9031c_27 (e : Evidence) :
    review check_a89cd1c9031c_27 e = .missing ↔ gap check_a89cd1c9031c_27 e :=
  gap_iff check_a89cd1c9031c_27 e
example : tests check_a89cd1c9031c_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第九条（节选）　代表在市人民代表大会闭会期间提出的建议、批评和意见，由市人大常委会代表工作机构受理。
办理管理主体
-/
def check_254a9fbecb2d_9 : Rule := ⟨"代表在市人民代表大会闭会期间提出的建议、批评和意见，", "市人大常委会代表工作机构", .administer, "受理", false, false⟩
theorem rule_254a9fbecb2d_9 (e : Evidence) :
    review check_254a9fbecb2d_9 e = .missing ↔ gap check_254a9fbecb2d_9 e :=
  gap_iff check_254a9fbecb2d_9 e
example : tests check_254a9fbecb2d_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第二十七条（节选）　市人大常委会对代表建议、批评和意见的办理情况进行检查、督促，具体工作由市人大常委会代表工作机构负责。
办理管理主体
-/
def check_254a9fbecb2d_27 : Rule := ⟨"市人大常委会对代表建议、批评和意见的办理情况进行检查、督促，具体工作", "市人大常委会代表工作机构", .administer, "负责", false, false⟩
theorem rule_254a9fbecb2d_27 (e : Evidence) :
    review check_254a9fbecb2d_27 e = .missing ↔ gap check_254a9fbecb2d_27 e :=
  gap_iff check_254a9fbecb2d_27 e
example : tests check_254a9fbecb2d_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第十条（节选）　物业管理区域内配建的向社会开放的公共厕所管理和维护，由市容环境卫生主管部门负责；
办理管理主体
-/
def check_b4d71d310d83_10 : Rule := ⟨"物业管理区域内配建的向社会开放的公共厕所管理和维护，", "市容环境卫生主管部门", .administer, "负责", false, false⟩
theorem rule_b4d71d310d83_10 (e : Evidence) :
    review check_b4d71d310d83_10 e = .missing ↔ gap check_b4d71d310d83_10 e :=
  gap_iff check_b4d71d310d83_10 e
example : tests check_b4d71d310d83_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第二十一条（节选）　筹备工作经费由建设单位承担，
办理管理主体
-/
def check_b4d71d310d83_21 : Rule := ⟨"筹备工作经费", "建设单位", .administer, "承担", false, false⟩
theorem rule_b4d71d310d83_21 (e : Evidence) :
    review check_b4d71d310d83_21 e = .missing ↔ gap check_b4d71d310d83_21 e :=
  gap_iff check_b4d71d310d83_21 e
example : tests check_b4d71d310d83_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第二条（节选）　相关支流的范围由市人民政府确定并公告。
决定审批主体
-/
def check_9ffaadf3ac04_2 : Rule := ⟨"相关支流的范围", "市人民政府", .decide, "确定并公告", false, false⟩
theorem rule_9ffaadf3ac04_2 (e : Evidence) :
    review check_9ffaadf3ac04_2 e = .missing ↔ gap check_9ffaadf3ac04_2 e :=
  gap_iff check_9ffaadf3ac04_2 e
example : tests check_9ffaadf3ac04_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第二十六条（节选）　造成经济损失的，由排污单位承担相应的赔偿责任。
办理管理主体
-/
def check_9ffaadf3ac04_26 : Rule := ⟨"造成经济损失的，", "排污单位", .administer, "承担相应的赔偿责任", false, false⟩
theorem rule_9ffaadf3ac04_26 (e : Evidence) :
    review check_9ffaadf3ac04_26 e = .missing ↔ gap check_9ffaadf3ac04_26 e :=
  gap_iff check_9ffaadf3ac04_26 e
example : tests check_9ffaadf3ac04_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第二十五条（节选）　本市政务信息资源共享的具体办法由市人民政府另行规定。
制定编制主体
-/
def check_ee8ab006d478_25 : Rule := ⟨"本市政务信息资源共享的具体办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_ee8ab006d478_25 (e : Evidence) :
    review check_ee8ab006d478_25 e = .missing ↔ gap check_ee8ab006d478_25 e :=
  gap_iff check_ee8ab006d478_25 e
example : tests check_ee8ab006d478_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第十二条（节选）　高速公路、国道、省道公路的绿化由公路主管部门和县（市）、区人民政府负责；
办理管理主体
-/
def check_c6b6ef9adba5_12 : Rule := ⟨"高速公路、国道、省道公路的绿化", "公路主管部门和县（市）、区人民政府", .administer, "负责", false, false⟩
theorem rule_c6b6ef9adba5_12 (e : Evidence) :
    review check_c6b6ef9adba5_12 e = .missing ↔ gap check_c6b6ef9adba5_12 e :=
  gap_iff check_c6b6ef9adba5_12 e
example : tests check_c6b6ef9adba5_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第六条（节选）　医疗纠纷人民调解委员会调解医疗纠纷不收取费用，调解工作经费由本级人民政府保障。
办理管理主体
-/
def check_50d1ce11ad48_6 : Rule := ⟨"医疗纠纷人民调解委员会调解医疗纠纷不收取费用，调解工作经费", "本级人民政府", .administer, "保障", false, false⟩
theorem rule_50d1ce11ad48_6 (e : Evidence) :
    review check_50d1ce11ad48_6 e = .missing ↔ gap check_50d1ce11ad48_6 e :=
  gap_iff check_50d1ce11ad48_6 e
example : tests check_50d1ce11ad48_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第十一条（节选）　古树名木分级保护、特殊保护的具体办法由市人民政府制定。
制定编制主体
-/
def check_e3bf2e6c2ac3_11 : Rule := ⟨"古树名木分级保护、特殊保护的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e3bf2e6c2ac3_11 (e : Evidence) :
    review check_e3bf2e6c2ac3_11 e = .missing ↔ gap check_e3bf2e6c2ac3_11 e :=
  gap_iff check_e3bf2e6c2ac3_11 e
example : tests check_e3bf2e6c2ac3_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第十五条（节选）　制定古树名木保护方案和实施古树名木保护措施所需经费由建设单位承担。
办理管理主体
-/
def check_e3bf2e6c2ac3_15 : Rule := ⟨"制定古树名木保护方案和实施古树名木保护措施所需经费", "建设单位", .administer, "承担", false, false⟩
theorem rule_e3bf2e6c2ac3_15 (e : Evidence) :
    review check_e3bf2e6c2ac3_15 e = .missing ↔ gap check_e3bf2e6c2ac3_15 e :=
  gap_iff check_e3bf2e6c2ac3_15 e
example : tests check_e3bf2e6c2ac3_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第十八条（节选）　无物业管理的，由镇（乡）人民政府、街道办事处确定养护责任人；
决定审批主体
-/
def check_e3bf2e6c2ac3_18 : Rule := ⟨"无物业管理的，", "镇（乡）人民政府、街道办事处", .decide, "确定养护责任人", false, false⟩
theorem rule_e3bf2e6c2ac3_18 (e : Evidence) :
    review check_e3bf2e6c2ac3_18 e = .missing ↔ gap check_e3bf2e6c2ac3_18 e :=
  gap_iff check_e3bf2e6c2ac3_18 e
example : tests check_e3bf2e6c2ac3_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第十一条（节选）　台湾同胞投资者办理企业的登记注册，由市场监督管理部门依法办理。
办理管理主体
-/
def check_3009c9eba3c9_11 : Rule := ⟨"台湾同胞投资者办理企业的登记注册，", "市场监督管理部门", .administer, "办理", true, false⟩
theorem rule_3009c9eba3c9_11 (e : Evidence) :
    review check_3009c9eba3c9_11 e = .missing ↔ gap check_3009c9eba3c9_11 e :=
  gap_iff check_3009c9eba3c9_11 e
example : tests check_3009c9eba3c9_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第八条（节选）　专属网格服务管理人员的配备办法由区（县、市）网格化主管单位另行制定。
制定编制主体
-/
def check_17b46ae77474_8 : Rule := ⟨"专属网格服务管理人员的配备办法", "区（县、市）网格化主管单位", .prepare, "制定", false, true⟩
theorem rule_17b46ae77474_8 (e : Evidence) :
    review check_17b46ae77474_8 e = .missing ↔ gap check_17b46ae77474_8 e :=
  gap_iff check_17b46ae77474_8 e
example : tests check_17b46ae77474_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第三十七条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_6ce645655e0c_37 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_6ce645655e0c_37 (e : Evidence) :
    review check_6ce645655e0c_37 e = .missing ↔ gap check_6ce645655e0c_37 e :=
  gap_iff check_6ce645655e0c_37 e
example : tests check_6ce645655e0c_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第三十条（节选）　低效产业用地认定的具体办法由市人民政府另行制定。
制定编制主体
-/
def check_f29068d5e79f_30 : Rule := ⟨"低效产业用地认定的具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_f29068d5e79f_30 (e : Evidence) :
    review check_f29068d5e79f_30 e = .missing ↔ gap check_f29068d5e79f_30 e :=
  gap_iff check_f29068d5e79f_30 e
example : tests check_f29068d5e79f_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第二十九条（节选）　工会劳动保障法律监督员聘任和管理的具体办法，由宁波市总工会另行制定。
制定编制主体
-/
def check_832f856add25_29 : Rule := ⟨"工会劳动保障法律监督员聘任和管理的具体办法，", "宁波市总工会", .prepare, "制定", false, true⟩
theorem rule_832f856add25_29 (e : Evidence) :
    review check_832f856add25_29 e = .missing ↔ gap check_832f856add25_29 e :=
  gap_iff check_832f856add25_29 e
example : tests check_832f856add25_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第十四条（节选）　跨行政区域的，由共同的上一级市容环境卫生行政主管部门确定。
决定审批主体
-/
def check_df9634484fae_14 : Rule := ⟨"跨行政区域的，", "共同的上一级市容环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_df9634484fae_14 (e : Evidence) :
    review check_df9634484fae_14 e = .missing ↔ gap check_df9634484fae_14 e :=
  gap_iff check_df9634484fae_14 e
example : tests check_df9634484fae_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第三十二条（节选）　大型户外广告设施的具体标准，由市人民政府制定。
制定编制主体
-/
def check_df9634484fae_32 : Rule := ⟨"大型户外广告设施的具体标准，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_df9634484fae_32 (e : Evidence) :
    review check_df9634484fae_32 e = .missing ↔ gap check_df9634484fae_32 e :=
  gap_iff check_df9634484fae_32 e
example : tests check_df9634484fae_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第四十五条（节选）　新建、改建、扩建的建（构）筑物和公共设施，按照照明专项规划需要设置景观照明的，由建设单位负责建设，
办理管理主体
-/
def check_d9814042bbfa_45 : Rule := ⟨"新建、改建、扩建的建（构）筑物和公共设施，按照照明专项规划需要设置景观照明的，", "建设单位", .administer, "负责建设", false, false⟩
theorem rule_d9814042bbfa_45 (e : Evidence) :
    review check_d9814042bbfa_45 e = .missing ↔ gap check_d9814042bbfa_45 e :=
  gap_iff check_d9814042bbfa_45 e
example : tests check_d9814042bbfa_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第三十三条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_4308aac2db1e_33 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_4308aac2db1e_33 (e : Evidence) :
    review check_4308aac2db1e_33 e = .missing ↔ gap check_4308aac2db1e_33 e :=
  gap_iff check_4308aac2db1e_33 e
example : tests check_4308aac2db1e_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第九条（节选）　文物保护点确定和取消的具体办法由市人民政府另行制定。
制定编制主体
-/
def check_d78dbc6c625a_9 : Rule := ⟨"文物保护点确定和取消的具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_d78dbc6c625a_9 (e : Evidence) :
    review check_d78dbc6c625a_9 e = .missing ↔ gap check_d78dbc6c625a_9 e :=
  gap_iff check_d78dbc6c625a_9 e
example : tests check_d78dbc6c625a_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第十六条（节选）　国有文物保护单位由管理单位负责修缮；
办理管理主体
-/
def check_0620c51a80d2_16 : Rule := ⟨"国有文物保护单位", "管理单位", .administer, "负责修缮", false, false⟩
theorem rule_0620c51a80d2_16 (e : Evidence) :
    review check_0620c51a80d2_16 e = .missing ↔ gap check_0620c51a80d2_16 e :=
  gap_iff check_0620c51a80d2_16 e
example : tests check_0620c51a80d2_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第十五条（节选）　对重点收集和保管的档案实行登记制度，具体办法由市档案行政管理部门制定。
制定编制主体
-/
def check_3cae32e0732e_15 : Rule := ⟨"对重点收集和保管的档案实行登记制度，具体办法", "市档案行政管理部门", .prepare, "制定", false, false⟩
theorem rule_3cae32e0732e_15 (e : Evidence) :
    review check_3cae32e0732e_15 e = .missing ↔ gap check_3cae32e0732e_15 e :=
  gap_iff check_3cae32e0732e_15 e
example : tests check_3cae32e0732e_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第二十八条（节选）　对裁决不服的，由市或区县（市）人民政府决定。
决定审批主体
-/
def check_3cae32e0732e_28 : Rule := ⟨"对裁决不服的，", "市或区县（市）人民政府", .decide, "决定", false, false⟩
theorem rule_3cae32e0732e_28 (e : Evidence) :
    review check_3cae32e0732e_28 e = .missing ↔ gap check_3cae32e0732e_28 e :=
  gap_iff check_3cae32e0732e_28 e
example : tests check_3cae32e0732e_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第二十六条（节选）　民办教育发展专项资金使用和管理的具体办法由市和县（市）、区人民政府制定。
制定编制主体
-/
def check_3ee3c60b51c1_26 : Rule := ⟨"民办教育发展专项资金使用和管理的具体办法", "市和县（市）、区人民政府", .prepare, "制定", false, false⟩
theorem rule_3ee3c60b51c1_26 (e : Evidence) :
    review check_3ee3c60b51c1_26 e = .missing ↔ gap check_3ee3c60b51c1_26 e :=
  gap_iff check_3ee3c60b51c1_26 e
example : tests check_3ee3c60b51c1_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第二十三条（节选）　协商处理不成的，由上一级人民政府或水行政主管部门处理。
办理管理主体
-/
def check_684860845023_23 : Rule := ⟨"协商处理不成的，", "上一级人民政府或水行政主管部门", .administer, "处理", false, false⟩
theorem rule_684860845023_23 (e : Evidence) :
    review check_684860845023_23 e = .missing ↔ gap check_684860845023_23 e :=
  gap_iff check_684860845023_23 e
example : tests check_684860845023_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第二十四条（节选）　城市化管理区域内产生的生活垃圾，由市容环境卫生主管部门组织相关单位分类收集、运输。
组织实施主体
-/
def check_1532cc55f251_24 : Rule := ⟨"城市化管理区域内产生的生活垃圾，", "市容环境卫生主管部门", .organize, "组织相关单位分类收集、运输", false, false⟩
theorem rule_1532cc55f251_24 (e : Evidence) :
    review check_1532cc55f251_24 e = .missing ↔ gap check_1532cc55f251_24 e :=
  gap_iff check_1532cc55f251_24 e
example : tests check_1532cc55f251_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第三条（节选）　按区域分级管理的具体办法由市人民政府另行制定。
制定编制主体
-/
def check_786be5bc8a2a_3 : Rule := ⟨"按区域分级管理的具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_786be5bc8a2a_3 (e : Evidence) :
    review check_786be5bc8a2a_3 e = .missing ↔ gap check_786be5bc8a2a_3 e :=
  gap_iff check_786be5bc8a2a_3 e
example : tests check_786be5bc8a2a_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第十一条（节选）　逐步推进既有电梯轿厢和井道通信信号有效覆盖，具体办法由市人民政府制定。
制定编制主体
-/
def check_9d4dc449bf19_11 : Rule := ⟨"逐步推进既有电梯轿厢和井道通信信号有效覆盖，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9d4dc449bf19_11 (e : Evidence) :
    review check_9d4dc449bf19_11 e = .missing ↔ gap check_9d4dc449bf19_11 e :=
  gap_iff check_9d4dc449bf19_11 e
example : tests check_9d4dc449bf19_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第三十一条（节选）　电梯按需维护保养的具体办法，由市市场监督管理部门制定。
制定编制主体
-/
def check_9d4dc449bf19_31 : Rule := ⟨"电梯按需维护保养的具体办法，", "市市场监督管理部门", .prepare, "制定", false, false⟩
theorem rule_9d4dc449bf19_31 (e : Evidence) :
    review check_9d4dc449bf19_31 e = .missing ↔ gap check_9d4dc449bf19_31 e :=
  gap_iff check_9d4dc449bf19_31 e
example : tests check_9d4dc449bf19_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第四条（节选）　终身教育与学习型社会促进委员会的日常工作由本级人民政府教育行政部门承担。
办理管理主体
-/
def check_c6d7483ef278_4 : Rule := ⟨"终身教育与学习型社会促进委员会的日常工作", "本级人民政府教育行政部门", .administer, "承担", false, false⟩
theorem rule_c6d7483ef278_4 (e : Evidence) :
    review check_c6d7483ef278_4 e = .missing ↔ gap check_c6d7483ef278_4 e :=
  gap_iff check_c6d7483ef278_4 e
example : tests check_c6d7483ef278_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第十六条（节选）　大中型水库，由管理单位具体负责日常安全管理；
办理管理主体
-/
def check_80df588a594a_16 : Rule := ⟨"大中型水库，", "管理单位", .administer, "具体负责日常安全管理", false, false⟩
theorem rule_80df588a594a_16 (e : Evidence) :
    review check_80df588a594a_16 e = .missing ↔ gap check_80df588a594a_16 e :=
  gap_iff check_80df588a594a_16 e
example : tests check_80df588a594a_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第十九条（节选）　在本市依法限制人力三轮车通行的区域，因市政公用、环卫、再生资源回收、餐厨垃圾收运、送菜、送奶等需要使用人力三轮车的，其总量控制和具体办法由市人民政府规定。
制定编制主体
-/
def check_019cb12078a6_19 : Rule := ⟨"在本市依法限制人力三轮车通行的区域，因市政公用、环卫、再生资源回收、餐厨垃圾收运、送菜、送奶等需要使用人力三轮车的，其总量控制和具体办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_019cb12078a6_19 (e : Evidence) :
    review check_019cb12078a6_19 e = .missing ↔ gap check_019cb12078a6_19 e :=
  gap_iff check_019cb12078a6_19 e
example : tests check_019cb12078a6_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第十三条（节选）　在实验区开展参观、旅游活动的，由保护区管理机构编制方案，
制定编制主体
-/
def check_a390109c28f6_13 : Rule := ⟨"在实验区开展参观、旅游活动的，", "保护区管理机构", .prepare, "编制方案", false, false⟩
theorem rule_a390109c28f6_13 (e : Evidence) :
    review check_a390109c28f6_13 e = .missing ↔ gap check_a390109c28f6_13 e :=
  gap_iff check_a390109c28f6_13 e
example : tests check_a390109c28f6_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
