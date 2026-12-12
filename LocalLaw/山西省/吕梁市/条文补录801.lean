import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第五条（节选）　教育、规划和自然资源、住房和城乡建设主管部门应当按照各自职责做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作。
职责分工事项
-/
def check_937947e8bcaf_5 : Rule := ⟨.allocated, "教育、规划和自然资源、住房和城乡建设主管部门", "做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作"⟩
theorem rule_937947e8bcaf_5 (x : Record) :
    assess check_937947e8bcaf_5 x = .missing ↔
      x.inScope check_937947e8bcaf_5.office check_937947e8bcaf_5.matter = .yes ∧
      allocation check_937947e8bcaf_5 x = .yes ∧ x.performed check_937947e8bcaf_5.office check_937947e8bcaf_5.matter = .no :=
  missing_iff _ _
example : tests check_937947e8bcaf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第五条（节选）　市、县（市、区）人民政府林草主管部门负责乡村绿化的组织、实施、指导和监督管理工作。
直接负责事项
-/
def check_9fe9c63433b4_5 : Rule := ⟨.direct, "市、县（市、区）人民政府林草主管部门", "乡村绿化的组织、实施、指导和监督管理工作"⟩
theorem rule_9fe9c63433b4_5 (x : Record) :
    assess check_9fe9c63433b4_5 x = .missing ↔
      x.inScope check_9fe9c63433b4_5.office check_9fe9c63433b4_5.matter = .yes ∧
      allocation check_9fe9c63433b4_5 x = .yes ∧ x.performed check_9fe9c63433b4_5.office check_9fe9c63433b4_5.matter = .no :=
  missing_iff _ _
example : tests check_9fe9c63433b4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第五条（节选）　公安机关交通管理部门负责管理公共通行区域的停车行为。
直接负责事项
-/
def check_c0ab153d938a_5 : Rule := ⟨.direct, "公安机关交通管理部门", "管理公共通行区域的停车行为"⟩
theorem rule_c0ab153d938a_5 (x : Record) :
    assess check_c0ab153d938a_5 x = .missing ↔
      x.inScope check_c0ab153d938a_5.office check_c0ab153d938a_5.matter = .yes ∧
      allocation check_c0ab153d938a_5 x = .yes ∧ x.performed check_c0ab153d938a_5.office check_c0ab153d938a_5.matter = .no :=
  missing_iff _ _
example : tests check_c0ab153d938a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第五条（节选）　城市绿化主管部门负责城市绿化的监督管理工作。
直接负责事项
-/
def check_a7dab256e405_5 : Rule := ⟨.direct, "城市绿化主管部门", "城市绿化的监督管理工作"⟩
theorem rule_a7dab256e405_5 (x : Record) :
    assess check_a7dab256e405_5 x = .missing ↔
      x.inScope check_a7dab256e405_5.office check_a7dab256e405_5.matter = .yes ∧
      allocation check_a7dab256e405_5 x = .yes ∧ x.performed check_a7dab256e405_5.office check_a7dab256e405_5.matter = .no :=
  missing_iff _ _
example : tests check_a7dab256e405_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文节选
第三条（节选）　市、县（市、区）人民政府市政管理部门负责辖区内城市道路挖掘的监督、管理工作。
直接负责事项
-/
def check_05e8330a2d58_3 : Rule := ⟨.direct, "市、县（市、区）人民政府市政管理部门", "辖区内城市道路挖掘的监督、管理工作"⟩
theorem rule_05e8330a2d58_3 (x : Record) :
    assess check_05e8330a2d58_3 x = .missing ↔
      x.inScope check_05e8330a2d58_3.office check_05e8330a2d58_3.matter = .yes ∧
      allocation check_05e8330a2d58_3 x = .yes ∧ x.performed check_05e8330a2d58_3.office check_05e8330a2d58_3.matter = .no :=
  missing_iff _ _
example : tests check_05e8330a2d58_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第五条（节选）　市、县（市、区）人民政府生态环境部门负责工业固体废物利用污染防治的监督管理。
直接负责事项
-/
def check_f4bb120028fc_5 : Rule := ⟨.direct, "市、县（市、区）人民政府生态环境部门", "工业固体废物利用污染防治的监督管理"⟩
theorem rule_f4bb120028fc_5 (x : Record) :
    assess check_f4bb120028fc_5 x = .missing ↔
      x.inScope check_f4bb120028fc_5.office check_f4bb120028fc_5.matter = .yes ∧
      allocation check_f4bb120028fc_5 x = .yes ∧ x.performed check_f4bb120028fc_5.office check_f4bb120028fc_5.matter = .no :=
  missing_iff _ _
example : tests check_f4bb120028fc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第五条（节选）　市、县（市、区）人民政府民政部门负责志愿服务组织的年检、评估、执法监督等工作。
直接负责事项
-/
def check_7909668449e0_5 : Rule := ⟨.direct, "市、县（市、区）人民政府民政部门", "志愿服务组织的年检、评估、执法监督等工作"⟩
theorem rule_7909668449e0_5 (x : Record) :
    assess check_7909668449e0_5 x = .missing ↔
      x.inScope check_7909668449e0_5.office check_7909668449e0_5.matter = .yes ∧
      allocation check_7909668449e0_5 x = .yes ∧ x.performed check_7909668449e0_5.office check_7909668449e0_5.matter = .no :=
  missing_iff _ _
example : tests check_7909668449e0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第四条（节选）　规划主管部门、乡（镇）人民政府按照各自职责负责违法建设的控制和查处工作。
职责分工事项
-/
def check_100b8614b602_4 : Rule := ⟨.allocated, "规划主管部门、乡（镇）人民政府", "负责违法建设的控制和查处工作"⟩
theorem rule_100b8614b602_4 (x : Record) :
    assess check_100b8614b602_4 x = .missing ↔
      x.inScope check_100b8614b602_4.office check_100b8614b602_4.matter = .yes ∧
      allocation check_100b8614b602_4 x = .yes ∧ x.performed check_100b8614b602_4.office check_100b8614b602_4.matter = .no :=
  missing_iff _ _
example : tests check_100b8614b602_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第七条（节选）　市、县（市、区）人民政府公安机关交通管理部门负责将机动车排气检验结果纳入机动车交通管理的内容、老旧车淘汰、重污染天气交通管制。
直接负责事项
-/
def check_5b4100ec8d2b_7 : Rule := ⟨.direct, "市、县（市、区）人民政府公安机关交通管理部门", "将机动车排气检验结果纳入机动车交通管理的内容、老旧车淘汰、重污染天气交通管制"⟩
theorem rule_5b4100ec8d2b_7 (x : Record) :
    assess check_5b4100ec8d2b_7 x = .missing ↔
      x.inScope check_5b4100ec8d2b_7.office check_5b4100ec8d2b_7.matter = .yes ∧
      allocation check_5b4100ec8d2b_7 x = .yes ∧ x.performed check_5b4100ec8d2b_7.office check_5b4100ec8d2b_7.matter = .no :=
  missing_iff _ _
example : tests check_5b4100ec8d2b_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第九条（节选）　市、县（市、区）人民政府市场监督管理部门负责对生产、销售的机动车、非道路移动机械和车用燃料质量、机动车排放检验机构资质及机动车维修企业测量设备的监督管理。
直接负责事项
-/
def check_5b4100ec8d2b_9 : Rule := ⟨.direct, "市、县（市、区）人民政府市场监督管理部门", "对生产、销售的机动车、非道路移动机械和车用燃料质量、机动车排放检验机构资质及机动车维修企业测量设备的监督管理"⟩
theorem rule_5b4100ec8d2b_9 (x : Record) :
    assess check_5b4100ec8d2b_9 x = .missing ↔
      x.inScope check_5b4100ec8d2b_9.office check_5b4100ec8d2b_9.matter = .yes ∧
      allocation check_5b4100ec8d2b_9 x = .yes ∧ x.performed check_5b4100ec8d2b_9.office check_5b4100ec8d2b_9.matter = .no :=
  missing_iff _ _
example : tests check_5b4100ec8d2b_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第十条（节选）　市、县（市、区）人民政府商务管理部门负责对储油库、加油站和车用燃料调整升级、报废机动车拆解企业的监督管理。
直接负责事项
-/
def check_5b4100ec8d2b_10 : Rule := ⟨.direct, "市、县（市、区）人民政府商务管理部门", "对储油库、加油站和车用燃料调整升级、报废机动车拆解企业的监督管理"⟩
theorem rule_5b4100ec8d2b_10 (x : Record) :
    assess check_5b4100ec8d2b_10 x = .missing ↔
      x.inScope check_5b4100ec8d2b_10.office check_5b4100ec8d2b_10.matter = .yes ∧
      allocation check_5b4100ec8d2b_10 x = .yes ∧ x.performed check_5b4100ec8d2b_10.office check_5b4100ec8d2b_10.matter = .no :=
  missing_iff _ _
example : tests check_5b4100ec8d2b_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第六条（节选）　市水行政主管部门负责柳林泉域水资源保护和管理工作。
直接负责事项
-/
def check_df5ebb7a5476_6 : Rule := ⟨.direct, "市水行政主管部门", "柳林泉域水资源保护和管理工作"⟩
theorem rule_df5ebb7a5476_6 (x : Record) :
    assess check_df5ebb7a5476_6 x = .missing ↔
      x.inScope check_df5ebb7a5476_6.office check_df5ebb7a5476_6.matter = .yes ∧
      allocation check_df5ebb7a5476_6 x = .yes ∧ x.performed check_df5ebb7a5476_6.office check_df5ebb7a5476_6.matter = .no :=
  missing_iff _ _
example : tests check_df5ebb7a5476_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第五条（节选）　水行政管理部门负责水源的水域、水工程、水资源、水土保持等监督管理工作。
直接负责事项
-/
def check_d1f860fe7ac5_5 : Rule := ⟨.direct, "水行政管理部门", "水源的水域、水工程、水资源、水土保持等监督管理工作"⟩
theorem rule_d1f860fe7ac5_5 (x : Record) :
    assess check_d1f860fe7ac5_5 x = .missing ↔
      x.inScope check_d1f860fe7ac5_5.office check_d1f860fe7ac5_5.matter = .yes ∧
      allocation check_d1f860fe7ac5_5 x = .yes ∧ x.performed check_d1f860fe7ac5_5.office check_d1f860fe7ac5_5.matter = .no :=
  missing_iff _ _
example : tests check_d1f860fe7ac5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第六条（节选）　市人民政府水库管理机构负责水库水质监测和水库周边安全环境保护设施的保护与管理。
直接负责事项
-/
def check_d1f860fe7ac5_6 : Rule := ⟨.direct, "市人民政府水库管理机构", "水库水质监测和水库周边安全环境保护设施的保护与管理"⟩
theorem rule_d1f860fe7ac5_6 (x : Record) :
    assess check_d1f860fe7ac5_6 x = .missing ↔
      x.inScope check_d1f860fe7ac5_6.office check_d1f860fe7ac5_6.matter = .yes ∧
      allocation check_d1f860fe7ac5_6 x = .yes ∧ x.performed check_d1f860fe7ac5_6.office check_d1f860fe7ac5_6.matter = .no :=
  missing_iff _ _
example : tests check_d1f860fe7ac5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第五条（节选）　市、县（市、区）人民政府水行政主管部门负责本行政区域内的水土保持工作。
直接负责事项
-/
def check_c433522ff25f_5 : Rule := ⟨.direct, "市、县（市、区）人民政府水行政主管部门", "本行政区域内的水土保持工作"⟩
theorem rule_c433522ff25f_5 (x : Record) :
    assess check_c433522ff25f_5 x = .missing ↔
      x.inScope check_c433522ff25f_5.office check_c433522ff25f_5.matter = .yes ∧
      allocation check_c433522ff25f_5 x = .yes ∧ x.performed check_c433522ff25f_5.office check_c433522ff25f_5.matter = .no :=
  missing_iff _ _
example : tests check_c433522ff25f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第五条（节选）　市、县（市、区）人民政府其他有关部门按照各自职责对水污染防治实施监督管理。
职责分工事项
-/
def check_f9920f949fbf_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他有关部门", "对水污染防治实施监督管理"⟩
theorem rule_f9920f949fbf_5 (x : Record) :
    assess check_f9920f949fbf_5 x = .missing ↔
      x.inScope check_f9920f949fbf_5.office check_f9920f949fbf_5.matter = .yes ∧
      allocation check_f9920f949fbf_5 x = .yes ∧ x.performed check_f9920f949fbf_5.office check_f9920f949fbf_5.matter = .no :=
  missing_iff _ _
example : tests check_f9920f949fbf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第六条（节选）　公安机关交通管理部门负责电动自行车的交通安全管理工作。
直接负责事项
-/
def check_a5576143d476_6 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车的交通安全管理工作"⟩
theorem rule_a5576143d476_6 (x : Record) :
    assess check_a5576143d476_6 x = .missing ↔
      x.inScope check_a5576143d476_6.office check_a5576143d476_6.matter = .yes ∧
      allocation check_a5576143d476_6 x = .yes ∧ x.performed check_a5576143d476_6.office check_a5576143d476_6.matter = .no :=
  missing_iff _ _
example : tests check_a5576143d476_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第五条（节选）　住房和城乡建设主管部门负责电梯井道、底坑和机房等工程质量、电梯选型配置、电梯安装期间的安全监督管理。
直接负责事项
-/
def check_b33ce7ed29b7_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "电梯井道、底坑和机房等工程质量、电梯选型配置、电梯安装期间的安全监督管理"⟩
theorem rule_b33ce7ed29b7_5 (x : Record) :
    assess check_b33ce7ed29b7_5 x = .missing ↔
      x.inScope check_b33ce7ed29b7_5.office check_b33ce7ed29b7_5.matter = .yes ∧
      allocation check_b33ce7ed29b7_5 x = .yes ∧ x.performed check_b33ce7ed29b7_5.office check_b33ce7ed29b7_5.matter = .no :=
  missing_iff _ _
example : tests check_b33ce7ed29b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第五条（节选）　市、县（市、区）人民政府供热行政主管部门负责本辖区内集中供热监督管理工作。
直接负责事项
-/
def check_a3c4bd92e616_5 : Rule := ⟨.direct, "市、县（市、区）人民政府供热行政主管部门", "本辖区内集中供热监督管理工作"⟩
theorem rule_a3c4bd92e616_5 (x : Record) :
    assess check_a3c4bd92e616_5 x = .missing ↔
      x.inScope check_a3c4bd92e616_5.office check_a3c4bd92e616_5.matter = .yes ∧
      allocation check_a3c4bd92e616_5 x = .yes ∧ x.performed check_a3c4bd92e616_5.office check_a3c4bd92e616_5.matter = .no :=
  missing_iff _ _
example : tests check_a3c4bd92e616_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第七条（节选）　市、县（市、区）人民政府其他相关部门在各自的职责范围内，负责有关非物质文化遗产的保护工作。
职责分工事项
-/
def check_ee9e0fdf7f8b_7 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他相关部门", "负责有关非物质文化遗产的保护工作"⟩
theorem rule_ee9e0fdf7f8b_7 (x : Record) :
    assess check_ee9e0fdf7f8b_7 x = .missing ↔
      x.inScope check_ee9e0fdf7f8b_7.office check_ee9e0fdf7f8b_7.matter = .yes ∧
      allocation check_ee9e0fdf7f8b_7 x = .yes ∧ x.performed check_ee9e0fdf7f8b_7.office check_ee9e0fdf7f8b_7.matter = .no :=
  missing_iff _ _
example : tests check_ee9e0fdf7f8b_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
