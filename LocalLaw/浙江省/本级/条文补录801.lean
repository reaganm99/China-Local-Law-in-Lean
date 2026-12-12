import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《浙江省乌溪江环境保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
原文节选
第五条（节选）　省计划、民政、电力、交通、旅游、建设、农业、渔业等行政主管部门应当在各自的职责范围内，支持、配合做好乌溪江流域环境保护的有关工作。
职责分工事项
-/
def check_dd9aa989e981_5 : Rule := ⟨.allocated, "省计划、民政、电力、交通、旅游、建设、农业、渔业等行政主管部门", "支持、配合做好乌溪江流域环境保护的有关工作"⟩
theorem rule_dd9aa989e981_5 (x : Record) :
    assess check_dd9aa989e981_5 x = .missing ↔
      x.inScope check_dd9aa989e981_5.office check_dd9aa989e981_5.matter = .yes ∧
      allocation check_dd9aa989e981_5 x = .yes ∧ x.performed check_dd9aa989e981_5.office check_dd9aa989e981_5.matter = .no :=
  missing_iff _ _
example : tests check_dd9aa989e981_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省乌溪江环境保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
原文节选
第六条（节选）　省环境保护行政主管部门负责组织监测乌溪江干流市界以及与衢江汇合口的水质。
直接负责事项
-/
def check_dd9aa989e981_6 : Rule := ⟨.direct, "省环境保护行政主管部门", "组织监测乌溪江干流市界以及与衢江汇合口的水质"⟩
theorem rule_dd9aa989e981_6 (x : Record) :
    assess check_dd9aa989e981_6 x = .missing ↔
      x.inScope check_dd9aa989e981_6.office check_dd9aa989e981_6.matter = .yes ∧
      allocation check_dd9aa989e981_6 x = .yes ∧ x.performed check_dd9aa989e981_6.office check_dd9aa989e981_6.matter = .no :=
  missing_iff _ _
example : tests check_dd9aa989e981_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责乡村振兴促进工作的统筹协调、政策指导、推动落实和监督检查。
直接负责事项
-/
def check_5ed8b659626d_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "乡村振兴促进工作的统筹协调、政策指导、推动落实和监督检查"⟩
theorem rule_5ed8b659626d_5 (x : Record) :
    assess check_5ed8b659626d_5 x = .missing ↔
      x.inScope check_5ed8b659626d_5.office check_5ed8b659626d_5.matter = .yes ∧
      allocation check_5ed8b659626d_5 x = .yes ∧ x.performed check_5ed8b659626d_5.office check_5ed8b659626d_5.matter = .no :=
  missing_iff _ _
example : tests check_5ed8b659626d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第五十四条（节选）　省农业农村、自然资源主管部门应当按照各自职责，对设区的市、县（市、区）村民住宅建设用地规划保障、用地指标需求计划编制、用地计划指标落实、宅基地管理办法制定和实施等情况定期开展监督、检查。
职责分工事项
-/
def check_5ed8b659626d_54 : Rule := ⟨.allocated, "省农业农村、自然资源主管部门", "对设区的市、县（市、区）村民住宅建设用地规划保障、用地指标需求计划编制、用地计划指标落实、宅基地管理办法制定和实施等情况定期开展监督、检查"⟩
theorem rule_5ed8b659626d_54 (x : Record) :
    assess check_5ed8b659626d_54 x = .missing ↔
      x.inScope check_5ed8b659626d_54.office check_5ed8b659626d_54.matter = .yes ∧
      allocation check_5ed8b659626d_54 x = .yes ∧ x.performed check_5ed8b659626d_54.office check_5ed8b659626d_54.matter = .no :=
  missing_iff _ _
example : tests check_5ed8b659626d_54 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第三条（节选）　其他有关部门在各自的职责范围内负责产品质量监督工作。
职责分工事项
-/
def check_1987789056d3_3 : Rule := ⟨.allocated, "其他有关部门", "负责产品质量监督工作"⟩
theorem rule_1987789056d3_3 (x : Record) :
    assess check_1987789056d3_3 x = .missing ↔
      x.inScope check_1987789056d3_3.office check_1987789056d3_3.matter = .yes ∧
      allocation check_1987789056d3_3 x = .yes ∧ x.performed check_1987789056d3_3.office check_1987789056d3_3.matter = .no :=
  missing_iff _ _
example : tests check_1987789056d3_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第四条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内的计划生育工作和与计划生育有关的人口工作。
直接负责事项
-/
def check_d62b7261030a_4 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内的计划生育工作和与计划生育有关的人口工作"⟩
theorem rule_d62b7261030a_4 (x : Record) :
    assess check_d62b7261030a_4 x = .missing ↔
      x.inScope check_d62b7261030a_4.office check_d62b7261030a_4.matter = .yes ∧
      allocation check_d62b7261030a_4 x = .yes ∧ x.performed check_d62b7261030a_4.office check_d62b7261030a_4.matter = .no :=
  missing_iff _ _
example : tests check_d62b7261030a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第九条（节选）　公安、市场监督管理、人力资源社会保障、卫生健康、医疗保障、民政、住房城乡建设、交通运输等部门应当在各自的职责范围内，做好流动人口计划生育服务和管理工作。
职责分工事项
-/
def check_d62b7261030a_9 : Rule := ⟨.allocated, "公安、市场监督管理、人力资源社会保障、卫生健康、医疗保障、民政、住房城乡建设、交通运输等部门", "做好流动人口计划生育服务和管理工作"⟩
theorem rule_d62b7261030a_9 (x : Record) :
    assess check_d62b7261030a_9 x = .missing ↔
      x.inScope check_d62b7261030a_9.office check_d62b7261030a_9.matter = .yes ∧
      allocation check_d62b7261030a_9 x = .yes ∧ x.performed check_d62b7261030a_9.office check_d62b7261030a_9.matter = .no :=
  missing_iff _ _
example : tests check_d62b7261030a_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第七条（节选）　常务委员会办事机构负责督促省人民政府及其有关部门、省监察委员会、省高级人民法院、省人民检察院在规定的时限内提供有关会议材料。
直接负责事项
-/
def check_47248d851c8c_7 : Rule := ⟨.direct, "常务委员会办事机构", "督促省人民政府及其有关部门、省监察委员会、省高级人民法院、省人民检察院在规定的时限内提供有关会议材料"⟩
theorem rule_47248d851c8c_7 (x : Record) :
    assess check_47248d851c8c_7 x = .missing ↔
      x.inScope check_47248d851c8c_7.office check_47248d851c8c_7.matter = .yes ∧
      allocation check_47248d851c8c_7 x = .yes ∧ x.performed check_47248d851c8c_7.office check_47248d851c8c_7.matter = .no :=
  missing_iff _ _
example : tests check_47248d851c8c_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第五条（节选）　县级以上人民政府其他相关部门在各自的职责范围内负责有关的价格工作。
职责分工事项
-/
def check_f86e7cb33047_5 : Rule := ⟨.allocated, "县级以上人民政府其他相关部门", "负责有关的价格工作"⟩
theorem rule_f86e7cb33047_5 (x : Record) :
    assess check_f86e7cb33047_5 x = .missing ↔
      x.inScope check_f86e7cb33047_5.office check_f86e7cb33047_5.matter = .yes ∧
      allocation check_f86e7cb33047_5 x = .yes ∧ x.performed check_f86e7cb33047_5.office check_f86e7cb33047_5.matter = .no :=
  missing_iff _ _
example : tests check_f86e7cb33047_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第四条（节选）　设区的市、县（市、区）经济和信息化主管部门负责本行政区域中小微企业发展促进工作的综合协调、服务指导和监督检查工作。
直接负责事项
-/
def check_11feac31dc92_4 : Rule := ⟨.direct, "设区的市、县（市、区）经济和信息化主管部门", "本行政区域中小微企业发展促进工作的综合协调、服务指导和监督检查工作"⟩
theorem rule_11feac31dc92_4 (x : Record) :
    assess check_11feac31dc92_4 x = .missing ↔
      x.inScope check_11feac31dc92_4.office check_11feac31dc92_4.matter = .yes ∧
      allocation check_11feac31dc92_4 x = .yes ∧ x.performed check_11feac31dc92_4.office check_11feac31dc92_4.matter = .no :=
  missing_iff _ _
example : tests check_11feac31dc92_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第五条（节选）　县级以上人民政府其他有关部门在各自职责范围内做好全民健身工作。
职责分工事项
-/
def check_b7d210d21da6_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好全民健身工作"⟩
theorem rule_b7d210d21da6_5 (x : Record) :
    assess check_b7d210d21da6_5 x = .missing ↔
      x.inScope check_b7d210d21da6_5.office check_b7d210d21da6_5.matter = .yes ∧
      allocation check_b7d210d21da6_5 x = .yes ∧ x.performed check_b7d210d21da6_5.office check_b7d210d21da6_5.matter = .no :=
  missing_iff _ _
example : tests check_b7d210d21da6_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第六条（节选）　公共管理和服务机构负责本部门、本系统、本领域公共数据处理和安全管理工作。
直接负责事项
-/
def check_45e0a4ea979f_6 : Rule := ⟨.direct, "公共管理和服务机构", "本部门、本系统、本领域公共数据处理和安全管理工作"⟩
theorem rule_45e0a4ea979f_6 (x : Record) :
    assess check_45e0a4ea979f_6 x = .missing ↔
      x.inScope check_45e0a4ea979f_6.office check_45e0a4ea979f_6.matter = .yes ∧
      allocation check_45e0a4ea979f_6 x = .yes ∧ x.performed check_45e0a4ea979f_6.office check_45e0a4ea979f_6.matter = .no :=
  missing_iff _ _
example : tests check_45e0a4ea979f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第三十八条（节选）　公共数据、网信、公安、国家安全、密码等部门应当按照各自职责，对下级公共数据主管部门、本级公共管理和服务机构的公共数据安全承担监督管理责任。
职责分工事项
-/
def check_45e0a4ea979f_38 : Rule := ⟨.allocated, "公共数据、网信、公安、国家安全、密码等部门", "对下级公共数据主管部门、本级公共管理和服务机构的公共数据安全承担监督管理责任"⟩
theorem rule_45e0a4ea979f_38 (x : Record) :
    assess check_45e0a4ea979f_38 x = .missing ↔
      x.inScope check_45e0a4ea979f_38.office check_45e0a4ea979f_38.matter = .yes ∧
      allocation check_45e0a4ea979f_38 x = .yes ∧ x.performed check_45e0a4ea979f_38.office check_45e0a4ea979f_38.matter = .no :=
  missing_iff _ _
example : tests check_45e0a4ea979f_38 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第五条（节选）　人民法院、人民检察院应当在各自职责范围内做好公共法律服务工作。
职责分工事项
-/
def check_27f7e175cdb4_5 : Rule := ⟨.allocated, "人民法院、人民检察院", "做好公共法律服务工作"⟩
theorem rule_27f7e175cdb4_5 (x : Record) :
    assess check_27f7e175cdb4_5 x = .missing ↔
      x.inScope check_27f7e175cdb4_5.office check_27f7e175cdb4_5.matter = .yes ∧
      allocation check_27f7e175cdb4_5 x = .yes ∧ x.performed check_27f7e175cdb4_5.office check_27f7e175cdb4_5.matter = .no :=
  missing_iff _ _
example : tests check_27f7e175cdb4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第七条（节选）　公安机关负责辅警的招聘、使用、管理和监督等工作。
直接负责事项
-/
def check_27ae4f0e088d_7 : Rule := ⟨.direct, "公安机关", "辅警的招聘、使用、管理和监督等工作"⟩
theorem rule_27ae4f0e088d_7 (x : Record) :
    assess check_27ae4f0e088d_7 x = .missing ↔
      x.inScope check_27ae4f0e088d_7.office check_27ae4f0e088d_7.matter = .yes ∧
      allocation check_27ae4f0e088d_7 x = .yes ∧ x.performed check_27ae4f0e088d_7.office check_27ae4f0e088d_7.matter = .no :=
  missing_iff _ _
example : tests check_27ae4f0e088d_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第五条（节选）　县级以上林业行政主管部门负责本行政区域内公益林和森林公园建设、保护和利用的监督管理工作。
直接负责事项
-/
def check_2aee70f4b30d_5 : Rule := ⟨.direct, "县级以上林业行政主管部门", "本行政区域内公益林和森林公园建设、保护和利用的监督管理工作"⟩
theorem rule_2aee70f4b30d_5 (x : Record) :
    assess check_2aee70f4b30d_5 x = .missing ↔
      x.inScope check_2aee70f4b30d_5.office check_2aee70f4b30d_5.matter = .yes ∧
      allocation check_2aee70f4b30d_5 x = .yes ∧ x.performed check_2aee70f4b30d_5.office check_2aee70f4b30d_5.matter = .no :=
  missing_iff _ _
example : tests check_2aee70f4b30d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第四条（节选）　县级以上人民政府其他有关部门按照各自职责做好公路相关工作。
职责分工事项
-/
def check_d18ec3078464_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好公路相关工作"⟩
theorem rule_d18ec3078464_4 (x : Record) :
    assess check_d18ec3078464_4 x = .missing ↔
      x.inScope check_d18ec3078464_4.office check_d18ec3078464_4.matter = .yes ∧
      allocation check_d18ec3078464_4 x = .yes ∧ x.performed check_d18ec3078464_4.office check_d18ec3078464_4.matter = .no :=
  missing_iff _ _
example : tests check_d18ec3078464_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第九条（节选）　省交通运输主管部门负责编制、发布全省公路发展规划。
直接负责事项
-/
def check_d18ec3078464_9 : Rule := ⟨.direct, "省交通运输主管部门", "编制、发布全省公路发展规划"⟩
theorem rule_d18ec3078464_9 (x : Record) :
    assess check_d18ec3078464_9 x = .missing ↔
      x.inScope check_d18ec3078464_9.office check_d18ec3078464_9.matter = .yes ∧
      allocation check_d18ec3078464_9 x = .yes ∧ x.performed check_d18ec3078464_9.office check_d18ec3078464_9.matter = .no :=
  missing_iff _ _
example : tests check_d18ec3078464_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第四条（节选）　市场监督管理部门负责农产品进入批发、零售市场或者生产加工企业后的质量安全监督管理工作。
直接负责事项
-/
def check_4523d33a27a3_4 : Rule := ⟨.direct, "市场监督管理部门", "农产品进入批发、零售市场或者生产加工企业后的质量安全监督管理工作"⟩
theorem rule_4523d33a27a3_4 (x : Record) :
    assess check_4523d33a27a3_4 x = .missing ↔
      x.inScope check_4523d33a27a3_4.office check_4523d33a27a3_4.matter = .yes ∧
      allocation check_4523d33a27a3_4 x = .yes ∧ x.performed check_4523d33a27a3_4.office check_4523d33a27a3_4.matter = .no :=
  missing_iff _ _
example : tests check_4523d33a27a3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第十七条（节选）　县（市、区）劳动人事争议仲裁委员会负责管辖本区域内发生的劳动人事争议。
直接负责事项
-/
def check_ab03911eb670_17 : Rule := ⟨.direct, "县（市、区）劳动人事争议仲裁委员会", "管辖本区域内发生的劳动人事争议"⟩
theorem rule_ab03911eb670_17 (x : Record) :
    assess check_ab03911eb670_17 x = .missing ↔
      x.inScope check_ab03911eb670_17.office check_ab03911eb670_17.matter = .yes ∧
      allocation check_ab03911eb670_17 x = .yes ∧ x.performed check_ab03911eb670_17.office check_ab03911eb670_17.matter = .no :=
  missing_iff _ _
example : tests check_ab03911eb670_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第五条（节选）　县级以上人民政府民政部门负责华侨捐赠的监督管理工作。
直接负责事项
-/
def check_2e8ccd247d08_5 : Rule := ⟨.direct, "县级以上人民政府民政部门", "华侨捐赠的监督管理工作"⟩
theorem rule_2e8ccd247d08_5 (x : Record) :
    assess check_2e8ccd247d08_5 x = .missing ↔
      x.inScope check_2e8ccd247d08_5.office check_2e8ccd247d08_5.matter = .yes ∧
      allocation check_2e8ccd247d08_5 x = .yes ∧ x.performed check_2e8ccd247d08_5.office check_2e8ccd247d08_5.matter = .no :=
  missing_iff _ _
example : tests check_2e8ccd247d08_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第四条（节选）　保护区管理机构负责保护区的保护、建设、规划和管理。
直接负责事项
-/
def check_c28bcea0a3d9_4 : Rule := ⟨.direct, "保护区管理机构", "保护区的保护、建设、规划和管理"⟩
theorem rule_c28bcea0a3d9_4 (x : Record) :
    assess check_c28bcea0a3d9_4 x = .missing ↔
      x.inScope check_c28bcea0a3d9_4.office check_c28bcea0a3d9_4.matter = .yes ∧
      allocation check_c28bcea0a3d9_4 x = .yes ∧ x.performed check_c28bcea0a3d9_4.office check_c28bcea0a3d9_4.matter = .no :=
  missing_iff _ _
example : tests check_c28bcea0a3d9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第四条（节选）　县级以上人民政府负责本行政区域的行政执法监督工作。
直接负责事项
-/
def check_2df6c33edfb3_4 : Rule := ⟨.direct, "县级以上人民政府", "本行政区域的行政执法监督工作"⟩
theorem rule_2df6c33edfb3_4 (x : Record) :
    assess check_2df6c33edfb3_4 x = .missing ↔
      x.inScope check_2df6c33edfb3_4.office check_2df6c33edfb3_4.matter = .yes ∧
      allocation check_2df6c33edfb3_4 x = .yes ∧ x.performed check_2df6c33edfb3_4.office check_2df6c33edfb3_4.matter = .no :=
  missing_iff _ _
example : tests check_2df6c33edfb3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第二十九条（节选）　县级以上人民政府负责组织实施本级发展规划。
直接负责事项
-/
def check_df5b44209454_29 : Rule := ⟨.direct, "县级以上人民政府", "组织实施本级发展规划"⟩
theorem rule_df5b44209454_29 (x : Record) :
    assess check_df5b44209454_29 x = .missing ↔
      x.inScope check_df5b44209454_29.office check_df5b44209454_29.matter = .yes ∧
      allocation check_df5b44209454_29 x = .yes ∧ x.performed check_df5b44209454_29.office check_df5b44209454_29.matter = .no :=
  missing_iff _ _
example : tests check_df5b44209454_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第四十一条（节选）　监察机关和审计机关在各自职责范围内对规划实施情况依法进行监督。
职责分工事项
-/
def check_df5b44209454_41 : Rule := ⟨.allocated, "监察机关和审计机关", "对规划实施情况依法进行监督"⟩
theorem rule_df5b44209454_41 (x : Record) :
    assess check_df5b44209454_41 x = .missing ↔
      x.inScope check_df5b44209454_41.office check_df5b44209454_41.matter = .yes ∧
      allocation check_df5b44209454_41 x = .yes ∧ x.performed check_df5b44209454_41.office check_df5b44209454_41.matter = .no :=
  missing_iff _ _
example : tests check_df5b44209454_41 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第二十四条（节选）　省司法行政部门负责组织司法鉴定机构资质管理和司法鉴定质量管理评估工作。
直接负责事项
-/
def check_e4ea9ff0f7c0_24 : Rule := ⟨.direct, "省司法行政部门", "组织司法鉴定机构资质管理和司法鉴定质量管理评估工作"⟩
theorem rule_e4ea9ff0f7c0_24 (x : Record) :
    assess check_e4ea9ff0f7c0_24 x = .missing ↔
      x.inScope check_e4ea9ff0f7c0_24.office check_e4ea9ff0f7c0_24.matter = .yes ∧
      allocation check_e4ea9ff0f7c0_24 x = .yes ∧ x.performed check_e4ea9ff0f7c0_24.office check_e4ea9ff0f7c0_24.matter = .no :=
  missing_iff _ _
example : tests check_e4ea9ff0f7c0_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第十八条（节选）　省相关行业主管部门负责指导管理本系统科研诚信建设。
直接负责事项
-/
def check_847150fa57fb_18 : Rule := ⟨.direct, "省相关行业主管部门", "指导管理本系统科研诚信建设"⟩
theorem rule_847150fa57fb_18 (x : Record) :
    assess check_847150fa57fb_18 x = .missing ↔
      x.inScope check_847150fa57fb_18.office check_847150fa57fb_18.matter = .yes ∧
      allocation check_847150fa57fb_18 x = .yes ∧ x.performed check_847150fa57fb_18.office check_847150fa57fb_18.matter = .no :=
  missing_iff _ _
example : tests check_847150fa57fb_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第四十七条（节选）　城市供水、排水、水利、生态环境等主管部门应当按照各自职责加强对污泥和清淤底泥处理活动的监督管理。
职责分工事项
-/
def check_309bb9be6370_47 : Rule := ⟨.allocated, "城市供水、排水、水利、生态环境等主管部门", "加强对污泥和清淤底泥处理活动的监督管理"⟩
theorem rule_309bb9be6370_47 (x : Record) :
    assess check_309bb9be6370_47 x = .missing ↔
      x.inScope check_309bb9be6370_47.office check_309bb9be6370_47.matter = .yes ∧
      allocation check_309bb9be6370_47 x = .yes ∧ x.performed check_309bb9be6370_47.office check_309bb9be6370_47.matter = .no :=
  missing_iff _ _
example : tests check_309bb9be6370_47 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第五条（节选）　自然资源主管部门负责本行政区域内的国土空间规划管理工作。
直接负责事项
-/
def check_60cad60d0f0b_5 : Rule := ⟨.direct, "自然资源主管部门", "本行政区域内的国土空间规划管理工作"⟩
theorem rule_60cad60d0f0b_5 (x : Record) :
    assess check_60cad60d0f0b_5 x = .missing ↔
      x.inScope check_60cad60d0f0b_5.office check_60cad60d0f0b_5.matter = .yes ∧
      allocation check_60cad60d0f0b_5 x = .yes ∧ x.performed check_60cad60d0f0b_5.office check_60cad60d0f0b_5.matter = .no :=
  missing_iff _ _
example : tests check_60cad60d0f0b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第四条（节选）　设区的市、县（市、区）人民政府负责本行政区域的房屋征收与补偿工作。
直接负责事项
-/
def check_384a6841e707_4 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府", "本行政区域的房屋征收与补偿工作"⟩
theorem rule_384a6841e707_4 (x : Record) :
    assess check_384a6841e707_4 x = .missing ↔
      x.inScope check_384a6841e707_4.office check_384a6841e707_4.matter = .yes ∧
      allocation check_384a6841e707_4 x = .yes ∧ x.performed check_384a6841e707_4.office check_384a6841e707_4.matter = .no :=
  missing_iff _ _
example : tests check_384a6841e707_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第九条（节选）　文化宣传、新闻出版、广播电视等部门负责协调、组织媒体等开展国防教育宣传活动。
直接负责事项
-/
def check_f85d4123949c_9 : Rule := ⟨.direct, "文化宣传、新闻出版、广播电视等部门", "协调、组织媒体等开展国防教育宣传活动"⟩
theorem rule_f85d4123949c_9 (x : Record) :
    assess check_f85d4123949c_9 x = .missing ↔
      x.inScope check_f85d4123949c_9.office check_f85d4123949c_9.matter = .yes ∧
      allocation check_f85d4123949c_9 x = .yes ∧ x.performed check_f85d4123949c_9.office check_f85d4123949c_9.matter = .no :=
  missing_iff _ _
example : tests check_f85d4123949c_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第五条（节选）　县级以上人民政府国土资源主管部门负责本行政区域内土地整治活动的业务指导和监督管理。
直接负责事项
-/
def check_0c33a0f57465_5 : Rule := ⟨.direct, "县级以上人民政府国土资源主管部门", "本行政区域内土地整治活动的业务指导和监督管理"⟩
theorem rule_0c33a0f57465_5 (x : Record) :
    assess check_0c33a0f57465_5 x = .missing ↔
      x.inScope check_0c33a0f57465_5.office check_0c33a0f57465_5.matter = .yes ∧
      allocation check_0c33a0f57465_5 x = .yes ∧ x.performed check_0c33a0f57465_5.office check_0c33a0f57465_5.matter = .no :=
  missing_iff _ _
example : tests check_0c33a0f57465_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第三条（节选）　市（地）、县（市、区）土地管理部门负责本行政区域内土地监察工作。
直接负责事项
-/
def check_148161758c79_3 : Rule := ⟨.direct, "市（地）、县（市、区）土地管理部门", "本行政区域内土地监察工作"⟩
theorem rule_148161758c79_3 (x : Record) :
    assess check_148161758c79_3 x = .missing ↔
      x.inScope check_148161758c79_3.office check_148161758c79_3.matter = .yes ∧
      allocation check_148161758c79_3 x = .yes ∧ x.performed check_148161758c79_3.office check_148161758c79_3.matter = .no :=
  missing_iff _ _
example : tests check_148161758c79_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内土地的管理和监督工作。
直接负责事项
-/
def check_e17812b3f9ad_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内土地的管理和监督工作"⟩
theorem rule_e17812b3f9ad_4 (x : Record) :
    assess check_e17812b3f9ad_4 x = .missing ↔
      x.inScope check_e17812b3f9ad_4.office check_e17812b3f9ad_4.matter = .yes ∧
      allocation check_e17812b3f9ad_4 x = .yes ∧ x.performed check_e17812b3f9ad_4.office check_e17812b3f9ad_4.matter = .no :=
  missing_iff _ _
example : tests check_e17812b3f9ad_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第五条（节选）　县级以上人民政府国土资源主管部门负责本行政区域内地质灾害防治的组织、协调、指导、监督以及地质灾害治理工程的质量管理工作。
直接负责事项
-/
def check_ae19cd47572f_5 : Rule := ⟨.direct, "县级以上人民政府国土资源主管部门", "本行政区域内地质灾害防治的组织、协调、指导、监督以及地质灾害治理工程的质量管理工作"⟩
theorem rule_ae19cd47572f_5 (x : Record) :
    assess check_ae19cd47572f_5 x = .missing ↔
      x.inScope check_ae19cd47572f_5.office check_ae19cd47572f_5.matter = .yes ∧
      allocation check_ae19cd47572f_5 x = .yes ∧ x.performed check_ae19cd47572f_5.office check_ae19cd47572f_5.matter = .no :=
  missing_iff _ _
example : tests check_ae19cd47572f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第五条（节选）　省住房城乡建设主管部门负责本省行政区域内市容和环境卫生管理工作。
直接负责事项
-/
def check_6d2c6d399ac6_5 : Rule := ⟨.direct, "省住房城乡建设主管部门", "本省行政区域内市容和环境卫生管理工作"⟩
theorem rule_6d2c6d399ac6_5 (x : Record) :
    assess check_6d2c6d399ac6_5 x = .missing ↔
      x.inScope check_6d2c6d399ac6_5.office check_6d2c6d399ac6_5.matter = .yes ∧
      allocation check_6d2c6d399ac6_5 x = .yes ∧ x.performed check_6d2c6d399ac6_5.office check_6d2c6d399ac6_5.matter = .no :=
  missing_iff _ _
example : tests check_6d2c6d399ac6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第五条（节选）　乡（镇）人民政府负责本行政区域内基本农田保护的管理工作。
直接负责事项
-/
def check_f3076c6bc4a3_5 : Rule := ⟨.direct, "乡（镇）人民政府", "本行政区域内基本农田保护的管理工作"⟩
theorem rule_f3076c6bc4a3_5 (x : Record) :
    assess check_f3076c6bc4a3_5 x = .missing ↔
      x.inScope check_f3076c6bc4a3_5.office check_f3076c6bc4a3_5.matter = .yes ∧
      allocation check_f3076c6bc4a3_5 x = .yes ∧ x.performed check_f3076c6bc4a3_5.office check_f3076c6bc4a3_5.matter = .no :=
  missing_iff _ _
example : tests check_f3076c6bc4a3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第九条（节选）　市场监督管理、海关、生态环境等部门在各自职责范围内对加工、销售、进口、使用的煤炭质量实施监督管理；
职责分工事项
-/
def check_54f0da2e9810_9 : Rule := ⟨.allocated, "市场监督管理、海关、生态环境等部门", "对加工、销售、进口、使用的煤炭质量实施监督管理"⟩
theorem rule_54f0da2e9810_9 (x : Record) :
    assess check_54f0da2e9810_9 x = .missing ↔
      x.inScope check_54f0da2e9810_9.office check_54f0da2e9810_9.matter = .yes ∧
      allocation check_54f0da2e9810_9 x = .yes ∧ x.performed check_54f0da2e9810_9.office check_54f0da2e9810_9.matter = .no :=
  missing_iff _ _
example : tests check_54f0da2e9810_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第四条（节选）　其他有关部门在各自的职责范围内管理体育工作。
职责分工事项
-/
def check_f0cabe18ee21_4 : Rule := ⟨.allocated, "其他有关部门", "管理体育工作"⟩
theorem rule_f0cabe18ee21_4 (x : Record) :
    assess check_f0cabe18ee21_4 x = .missing ↔
      x.inScope check_f0cabe18ee21_4.office check_f0cabe18ee21_4.matter = .yes ∧
      allocation check_f0cabe18ee21_4 x = .yes ∧ x.performed check_f0cabe18ee21_4.office check_f0cabe18ee21_4.matter = .no :=
  missing_iff _ _
example : tests check_f0cabe18ee21_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第四条（节选）　县级以上人民政府及其侨务主管部门负责组织协调、督促、检查本行政区域内归侨、侨眷权益保护工作。
直接负责事项
-/
def check_964c4b0f9b44_4 : Rule := ⟨.direct, "县级以上人民政府及其侨务主管部门", "组织协调、督促、检查本行政区域内归侨、侨眷权益保护工作"⟩
theorem rule_964c4b0f9b44_4 (x : Record) :
    assess check_964c4b0f9b44_4 x = .missing ↔
      x.inScope check_964c4b0f9b44_4.office check_964c4b0f9b44_4.matter = .yes ∧
      allocation check_964c4b0f9b44_4 x = .yes ∧ x.performed check_964c4b0f9b44_4.office check_964c4b0f9b44_4.matter = .no :=
  missing_iff _ _
example : tests check_964c4b0f9b44_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第十条（节选）　县级人民政府民政部门和乡、镇人民政府负责对村民委员会成员的培训工作。
直接负责事项
-/
def check_d911870738d1_10 : Rule := ⟨.direct, "县级人民政府民政部门和乡、镇人民政府", "对村民委员会成员的培训工作"⟩
theorem rule_d911870738d1_10 (x : Record) :
    assess check_d911870738d1_10 x = .missing ↔
      x.inScope check_d911870738d1_10.office check_d911870738d1_10.matter = .yes ∧
      allocation check_d911870738d1_10 x = .yes ∧ x.performed check_d911870738d1_10.office check_d911870738d1_10.matter = .no :=
  missing_iff _ _
example : tests check_d911870738d1_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第三条（节选）　献血管理机构负责年度献血工作计划的拟订、献血的宣传发动以及血源调配等具体事务。
直接负责事项
-/
def check_652dc64df345_3 : Rule := ⟨.direct, "献血管理机构", "年度献血工作计划的拟订、献血的宣传发动以及血源调配等具体事务"⟩
theorem rule_652dc64df345_3 (x : Record) :
    assess check_652dc64df345_3 x = .missing ↔
      x.inScope check_652dc64df345_3.office check_652dc64df345_3.matter = .yes ∧
      allocation check_652dc64df345_3 x = .yes ∧ x.performed check_652dc64df345_3.office check_652dc64df345_3.matter = .no :=
  missing_iff _ _
example : tests check_652dc64df345_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第十二条（节选）　县级以上人民政府妇女儿童工作委员会负责组织、协调、指导、督促有关部门和单位做好家庭教育指导和管理工作。
直接负责事项
-/
def check_454992841977_12 : Rule := ⟨.direct, "县级以上人民政府妇女儿童工作委员会", "组织、协调、指导、督促有关部门和单位做好家庭教育指导和管理工作"⟩
theorem rule_454992841977_12 (x : Record) :
    assess check_454992841977_12 x = .missing ↔
      x.inScope check_454992841977_12.office check_454992841977_12.matter = .yes ∧
      allocation check_454992841977_12 x = .yes ∧ x.performed check_454992841977_12.office check_454992841977_12.matter = .no :=
  missing_iff _ _
example : tests check_454992841977_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第四条（节选）　发展改革、人力资源社会保障、教育、公安、民政、财政、卫生健康、市场监督管理等部门按照各自职责，做好家政服务业相关工作。
职责分工事项
-/
def check_78ffd45f68da_4 : Rule := ⟨.allocated, "发展改革、人力资源社会保障、教育、公安、民政、财政、卫生健康、市场监督管理等部门", "做好家政服务业相关工作"⟩
theorem rule_78ffd45f68da_4 (x : Record) :
    assess check_78ffd45f68da_4 x = .missing ↔
      x.inScope check_78ffd45f68da_4.office check_78ffd45f68da_4.matter = .yes ∧
      allocation check_78ffd45f68da_4 x = .yes ∧ x.performed check_78ffd45f68da_4.office check_78ffd45f68da_4.matter = .no :=
  missing_iff _ _
example : tests check_78ffd45f68da_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第四十条（节选）　工商行政管理、文化、新闻出版广电等部门应当按照各自职责，依法作出处理。
职责分工事项
-/
def check_adda88e9c657_40 : Rule := ⟨.allocated, "工商行政管理、文化、新闻出版广电等部门", "依法作出处理"⟩
theorem rule_adda88e9c657_40 (x : Record) :
    assess check_adda88e9c657_40 x = .missing ↔
      x.inScope check_adda88e9c657_40.office check_adda88e9c657_40.matter = .yes ∧
      allocation check_adda88e9c657_40 x = .yes ∧ x.performed check_adda88e9c657_40.office check_adda88e9c657_40.matter = .no :=
  missing_iff _ _
example : tests check_adda88e9c657_40 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第四十条（节选）　其他有关部门应当按照各自职责开展职业培训。
职责分工事项
-/
def check_14fe127ce9b8_40 : Rule := ⟨.allocated, "其他有关部门", "开展职业培训"⟩
theorem rule_14fe127ce9b8_40 (x : Record) :
    assess check_14fe127ce9b8_40 x = .missing ↔
      x.inScope check_14fe127ce9b8_40.office check_14fe127ce9b8_40.matter = .yes ∧
      allocation check_14fe127ce9b8_40 x = .yes ∧ x.performed check_14fe127ce9b8_40.office check_14fe127ce9b8_40.matter = .no :=
  missing_iff _ _
example : tests check_14fe127ce9b8_40 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第二十一条（节选）　设区的市劳动能力鉴定委员会负责本辖区内的劳动能力初次鉴定、复查鉴定。
直接负责事项
-/
def check_01e6c2befb13_21 : Rule := ⟨.direct, "设区的市劳动能力鉴定委员会", "本辖区内的劳动能力初次鉴定、复查鉴定"⟩
theorem rule_01e6c2befb13_21 (x : Record) :
    assess check_01e6c2befb13_21 x = .missing ↔
      x.inScope check_01e6c2befb13_21.office check_01e6c2befb13_21.matter = .yes ∧
      allocation check_01e6c2befb13_21 x = .yes ∧ x.performed check_01e6c2befb13_21.office check_01e6c2befb13_21.matter = .no :=
  missing_iff _ _
example : tests check_01e6c2befb13_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第七条（节选）　发展改革、财政、税务、教育、市场监督管理、公安、国家安全、著作权行政管理、无线电管理等部门应当按照各自的职责，配合广播电视主管部门做好广播电视管理工作。
职责分工事项
-/
def check_572cf33c114c_7 : Rule := ⟨.allocated, "发展改革、财政、税务、教育、市场监督管理、公安、国家安全、著作权行政管理、无线电管理等部门", "配合广播电视主管部门做好广播电视管理工作"⟩
theorem rule_572cf33c114c_7 (x : Record) :
    assess check_572cf33c114c_7 x = .missing ↔
      x.inScope check_572cf33c114c_7.office check_572cf33c114c_7.matter = .yes ∧
      allocation check_572cf33c114c_7 x = .yes ∧ x.performed check_572cf33c114c_7.office check_572cf33c114c_7.matter = .no :=
  missing_iff _ _
example : tests check_572cf33c114c_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第五条（节选）　县级以上人民政府建设行政主管部门负责本行政区域内工程勘察设计行业的统一管理工作。
直接负责事项
-/
def check_9a4dde59e5ff_5 : Rule := ⟨.direct, "县级以上人民政府建设行政主管部门", "本行政区域内工程勘察设计行业的统一管理工作"⟩
theorem rule_9a4dde59e5ff_5 (x : Record) :
    assess check_9a4dde59e5ff_5 x = .missing ↔
      x.inScope check_9a4dde59e5ff_5.office check_9a4dde59e5ff_5.matter = .yes ∧
      allocation check_9a4dde59e5ff_5 x = .yes ∧ x.performed check_9a4dde59e5ff_5.office check_9a4dde59e5ff_5.matter = .no :=
  missing_iff _ _
example : tests check_9a4dde59e5ff_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第六条（节选）　省发展改革主管部门负责全省开发区建设发展的统筹规划工作。
直接负责事项
-/
def check_5c1378a6bab0_6 : Rule := ⟨.direct, "省发展改革主管部门", "全省开发区建设发展的统筹规划工作"⟩
theorem rule_5c1378a6bab0_6 (x : Record) :
    assess check_5c1378a6bab0_6 x = .missing ↔
      x.inScope check_5c1378a6bab0_6.office check_5c1378a6bab0_6.matter = .yes ∧
      allocation check_5c1378a6bab0_6 x = .yes ∧ x.performed check_5c1378a6bab0_6.office check_5c1378a6bab0_6.matter = .no :=
  missing_iff _ _
example : tests check_5c1378a6bab0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第四条（节选）　县级以上人民政府科技主管部门负责本行政区域技术市场的监督管理工作。
直接负责事项
-/
def check_ab5d506e1e08_4 : Rule := ⟨.direct, "县级以上人民政府科技主管部门", "本行政区域技术市场的监督管理工作"⟩
theorem rule_ab5d506e1e08_4 (x : Record) :
    assess check_ab5d506e1e08_4 x = .missing ↔
      x.inScope check_ab5d506e1e08_4.office check_ab5d506e1e08_4.matter = .yes ∧
      allocation check_ab5d506e1e08_4 x = .yes ∧ x.performed check_ab5d506e1e08_4.office check_ab5d506e1e08_4.matter = .no :=
  missing_iff _ _
example : tests check_ab5d506e1e08_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第五条（节选）　省经济和信息化主管部门负责推进、协调、督促全省数字经济发展工作。
直接负责事项
-/
def check_8874c67ea657_5 : Rule := ⟨.direct, "省经济和信息化主管部门", "推进、协调、督促全省数字经济发展工作"⟩
theorem rule_8874c67ea657_5 (x : Record) :
    assess check_8874c67ea657_5 x = .missing ↔
      x.inScope check_8874c67ea657_5.office check_8874c67ea657_5.matter = .yes ∧
      allocation check_8874c67ea657_5 x = .yes ∧ x.performed check_8874c67ea657_5.office check_8874c67ea657_5.matter = .no :=
  missing_iff _ _
example : tests check_8874c67ea657_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第四条（节选）　各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_50e39c7537f2_4 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_50e39c7537f2_4 (x : Record) :
    assess check_50e39c7537f2_4 x = .missing ↔
      x.inScope check_50e39c7537f2_4.office check_50e39c7537f2_4.matter = .yes ∧
      allocation check_50e39c7537f2_4 x = .yes ∧ x.performed check_50e39c7537f2_4.office check_50e39c7537f2_4.matter = .no :=
  missing_iff _ _
example : tests check_50e39c7537f2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第五条（节选）　旅游主管部门负责本行政区域内旅游业发展的统筹协调、行业指导和监督管理等工作。
直接负责事项
-/
def check_41aaf2065c3f_5 : Rule := ⟨.direct, "旅游主管部门", "本行政区域内旅游业发展的统筹协调、行业指导和监督管理等工作"⟩
theorem rule_41aaf2065c3f_5 (x : Record) :
    assess check_41aaf2065c3f_5 x = .missing ↔
      x.inScope check_41aaf2065c3f_5.office check_41aaf2065c3f_5.matter = .yes ∧
      allocation check_41aaf2065c3f_5 x = .yes ∧ x.performed check_41aaf2065c3f_5.office check_41aaf2065c3f_5.matter = .no :=
  missing_iff _ _
example : tests check_41aaf2065c3f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第二十一条（节选）　交通运输主管部门、海事管理机构、渔业主管部门应当按照各自职责，加强对船舶污染的监管。
职责分工事项
-/
def check_cd402b52b1fa_21 : Rule := ⟨.allocated, "交通运输主管部门、海事管理机构、渔业主管部门", "加强对船舶污染的监管"⟩
theorem rule_cd402b52b1fa_21 (x : Record) :
    assess check_cd402b52b1fa_21 x = .missing ↔
      x.inScope check_cd402b52b1fa_21.office check_cd402b52b1fa_21.matter = .yes ∧
      allocation check_cd402b52b1fa_21 x = .yes ∧ x.performed check_cd402b52b1fa_21.office check_cd402b52b1fa_21.matter = .no :=
  missing_iff _ _
example : tests check_cd402b52b1fa_21 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第五条（节选）　县级以上人民政府财政部门负责本级机关运行的预算保障、资产综合管理及其监督工作。
直接负责事项
-/
def check_85e494e48f28_5 : Rule := ⟨.direct, "县级以上人民政府财政部门", "本级机关运行的预算保障、资产综合管理及其监督工作"⟩
theorem rule_85e494e48f28_5 (x : Record) :
    assess check_85e494e48f28_5 x = .missing ↔
      x.inScope check_85e494e48f28_5.office check_85e494e48f28_5.matter = .yes ∧
      allocation check_85e494e48f28_5 x = .yes ∧ x.performed check_85e494e48f28_5.office check_85e494e48f28_5.matter = .no :=
  missing_iff _ _
example : tests check_85e494e48f28_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第五条（节选）　县级以上人民政府有关部门按照各自职责，做好机动车排气污染防治的相关工作。
职责分工事项
-/
def check_77ad534b25e0_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好机动车排气污染防治的相关工作"⟩
theorem rule_77ad534b25e0_5 (x : Record) :
    assess check_77ad534b25e0_5 x = .missing ↔
      x.inScope check_77ad534b25e0_5.office check_77ad534b25e0_5.matter = .yes ∧
      allocation check_77ad534b25e0_5 x = .yes ∧ x.performed check_77ad534b25e0_5.office check_77ad534b25e0_5.matter = .no :=
  missing_iff _ _
example : tests check_77ad534b25e0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第九条（节选）　省、市、县（区）人民政府农业农村主管部门负责本行政区域内村经济合作社的业务指导、服务和监督工作。
直接负责事项
-/
def check_edb23f184acc_9 : Rule := ⟨.direct, "省、市、县（区）人民政府农业农村主管部门", "本行政区域内村经济合作社的业务指导、服务和监督工作"⟩
theorem rule_edb23f184acc_9 (x : Record) :
    assess check_edb23f184acc_9 x = .missing ↔
      x.inScope check_edb23f184acc_9.office check_edb23f184acc_9.matter = .yes ∧
      allocation check_edb23f184acc_9 x = .yes ∧ x.performed check_edb23f184acc_9.office check_edb23f184acc_9.matter = .no :=
  missing_iff _ _
example : tests check_edb23f184acc_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第三条（节选）　残疾人工作委员会的办事机构负责日常工作。
直接负责事项
-/
def check_b8ea50ba8504_3 : Rule := ⟨.direct, "残疾人工作委员会的办事机构", "日常工作"⟩
theorem rule_b8ea50ba8504_3 (x : Record) :
    assess check_b8ea50ba8504_3 x = .missing ↔
      x.inScope check_b8ea50ba8504_3.office check_b8ea50ba8504_3.matter = .yes ∧
      allocation check_b8ea50ba8504_3 x = .yes ∧ x.performed check_b8ea50ba8504_3.office check_b8ea50ba8504_3.matter = .no :=
  missing_iff _ _
example : tests check_b8ea50ba8504_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第八条（节选）　各级工商、公安、卫生、土地管理、规划、物价、林业等部门应当按照各自职责，协同民政部门做好殡葬管理工作。
职责分工事项
-/
def check_a5d48e7916ba_8 : Rule := ⟨.allocated, "各级工商、公安、卫生、土地管理、规划、物价、林业等部门", "协同民政部门做好殡葬管理工作"⟩
theorem rule_a5d48e7916ba_8 (x : Record) :
    assess check_a5d48e7916ba_8 x = .missing ↔
      x.inScope check_a5d48e7916ba_8.office check_a5d48e7916ba_8.matter = .yes ∧
      allocation check_a5d48e7916ba_8 x = .yes ∧ x.performed check_a5d48e7916ba_8.office check_a5d48e7916ba_8.matter = .no :=
  missing_iff _ _
example : tests check_a5d48e7916ba_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第七条（节选）　水行政主管部门负责本行政区域内河湖的监督管理；
直接负责事项
-/
def check_0f4c5c2f849f_7 : Rule := ⟨.direct, "水行政主管部门", "本行政区域内河湖的监督管理"⟩
theorem rule_0f4c5c2f849f_7 (x : Record) :
    assess check_0f4c5c2f849f_7 x = .missing ↔
      x.inScope check_0f4c5c2f849f_7.office check_0f4c5c2f849f_7.matter = .yes ∧
      allocation check_0f4c5c2f849f_7 x = .yes ∧ x.performed check_0f4c5c2f849f_7.office check_0f4c5c2f849f_7.matter = .no :=
  missing_iff _ _
example : tests check_0f4c5c2f849f_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第十一条（节选）　海洋与渔业、交通运输、海事等部门应当按照各自职责，协作配合做好小型船舶的管理工作。
职责分工事项
-/
def check_2a1744aeb26f_11 : Rule := ⟨.allocated, "海洋与渔业、交通运输、海事等部门", "协作配合做好小型船舶的管理工作"⟩
theorem rule_2a1744aeb26f_11 (x : Record) :
    assess check_2a1744aeb26f_11 x = .missing ↔
      x.inScope check_2a1744aeb26f_11.office check_2a1744aeb26f_11.matter = .yes ∧
      allocation check_2a1744aeb26f_11 x = .yes ∧ x.performed check_2a1744aeb26f_11.office check_2a1744aeb26f_11.matter = .no :=
  missing_iff _ _
example : tests check_2a1744aeb26f_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第四条（节选）　县级以上人民政府公安机关负责流动人口的居住登记和居住证管理工作。
直接负责事项
-/
def check_cd41d87a21bb_4 : Rule := ⟨.direct, "县级以上人民政府公安机关", "流动人口的居住登记和居住证管理工作"⟩
theorem rule_cd41d87a21bb_4 (x : Record) :
    assess check_cd41d87a21bb_4 x = .missing ↔
      x.inScope check_cd41d87a21bb_4.office check_cd41d87a21bb_4.matter = .yes ∧
      allocation check_cd41d87a21bb_4 x = .yes ∧ x.performed check_cd41d87a21bb_4.office check_cd41d87a21bb_4.matter = .no :=
  missing_iff _ _
example : tests check_cd41d87a21bb_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第五条（节选）　省海洋主管部门负责全省海域使用的监督管理。
直接负责事项
-/
def check_9f30a973ea2c_5 : Rule := ⟨.direct, "省海洋主管部门", "全省海域使用的监督管理"⟩
theorem rule_9f30a973ea2c_5 (x : Record) :
    assess check_9f30a973ea2c_5 x = .missing ↔
      x.inScope check_9f30a973ea2c_5.office check_9f30a973ea2c_5.matter = .yes ∧
      allocation check_9f30a973ea2c_5 x = .yes ∧ x.performed check_9f30a973ea2c_5.office check_9f30a973ea2c_5.matter = .no :=
  missing_iff _ _
example : tests check_9f30a973ea2c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第五条（节选）　发展改革、经济和信息化、科学技术、自然资源、生态环境、交通运输、农业农村、商务、应急管理、海警、海关、海事等部门应当按照各自职责，做好促进海洋经济发展的相关工作。
职责分工事项
-/
def check_b83d6c81f783_5 : Rule := ⟨.allocated, "发展改革、经济和信息化、科学技术、自然资源、生态环境、交通运输、农业农村、商务、应急管理、海警、海关、海事等部门", "做好促进海洋经济发展的相关工作"⟩
theorem rule_b83d6c81f783_5 (x : Record) :
    assess check_b83d6c81f783_5 x = .missing ↔
      x.inScope check_b83d6c81f783_5.office check_b83d6c81f783_5.matter = .yes ∧
      allocation check_b83d6c81f783_5 x = .yes ∧ x.performed check_b83d6c81f783_5.office check_b83d6c81f783_5.matter = .no :=
  missing_iff _ _
example : tests check_b83d6c81f783_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第三条（节选）　县级以上人民政府渔业行政主管部门负责本行政区域内渔港、渔业船舶监督管理工作。
直接负责事项
-/
def check_2b02537c1054_3 : Rule := ⟨.direct, "县级以上人民政府渔业行政主管部门", "本行政区域内渔港、渔业船舶监督管理工作"⟩
theorem rule_2b02537c1054_3 (x : Record) :
    assess check_2b02537c1054_3 x = .missing ↔
      x.inScope check_2b02537c1054_3.office check_2b02537c1054_3.matter = .yes ∧
      allocation check_2b02537c1054_3 x = .yes ∧ x.performed check_2b02537c1054_3.office check_2b02537c1054_3.matter = .no :=
  missing_iff _ _
example : tests check_2b02537c1054_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第四条（节选）　其他有关部门按照各自职责，做好湿地保护相关工作。
职责分工事项
-/
def check_bb778b941e24_4 : Rule := ⟨.allocated, "其他有关部门", "做好湿地保护相关工作"⟩
theorem rule_bb778b941e24_4 (x : Record) :
    assess check_bb778b941e24_4 x = .missing ↔
      x.inScope check_bb778b941e24_4.office check_bb778b941e24_4.matter = .yes ∧
      allocation check_bb778b941e24_4 x = .yes ∧ x.performed check_bb778b941e24_4.office check_bb778b941e24_4.matter = .no :=
  missing_iff _ _
example : tests check_bb778b941e24_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第四条（节选）　县级以上人民政府有关行政管理部门按照各自职责，协助做好本行政区域内物业管理的监督管理工作。
职责分工事项
-/
def check_5c9164b4ade8_4 : Rule := ⟨.allocated, "县级以上人民政府有关行政管理部门", "协助做好本行政区域内物业管理的监督管理工作"⟩
theorem rule_5c9164b4ade8_4 (x : Record) :
    assess check_5c9164b4ade8_4 x = .missing ↔
      x.inScope check_5c9164b4ade8_4.office check_5c9164b4ade8_4.matter = .yes ∧
      allocation check_5c9164b4ade8_4 x = .yes ∧ x.performed check_5c9164b4ade8_4.office check_5c9164b4ade8_4.matter = .no :=
  missing_iff _ _
example : tests check_5c9164b4ade8_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第四条（节选）　县级以上人民政府其他有关部门按照各自职责，共同做好特种设备的安全监督管理工作。
职责分工事项
-/
def check_1b573c856149_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "共同做好特种设备的安全监督管理工作"⟩
theorem rule_1b573c856149_4 (x : Record) :
    assess check_1b573c856149_4 x = .missing ↔
      x.inScope check_1b573c856149_4.office check_1b573c856149_4.matter = .yes ∧
      allocation check_1b573c856149_4 x = .yes ∧ x.performed check_1b573c856149_4.office check_1b573c856149_4.matter = .no :=
  missing_iff _ _
example : tests check_1b573c856149_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第五条（节选）　省农业农村主管部门负责全省农村生活垃圾管理工作。
直接负责事项
-/
def check_8356279fe0f8_5 : Rule := ⟨.direct, "省农业农村主管部门", "全省农村生活垃圾管理工作"⟩
theorem rule_8356279fe0f8_5 (x : Record) :
    assess check_8356279fe0f8_5 x = .missing ↔
      x.inScope check_8356279fe0f8_5.office check_8356279fe0f8_5.matter = .yes ∧
      allocation check_8356279fe0f8_5 x = .yes ∧ x.performed check_8356279fe0f8_5.office check_8356279fe0f8_5.matter = .no :=
  missing_iff _ _
example : tests check_8356279fe0f8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第四条（节选）　公安机关交通管理部门负责电动自行车的登记和道路交通安全管理。
直接负责事项
-/
def check_a30362540735_4 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车的登记和道路交通安全管理"⟩
theorem rule_a30362540735_4 (x : Record) :
    assess check_a30362540735_4 x = .missing ↔
      x.inScope check_a30362540735_4.office check_a30362540735_4.matter = .yes ∧
      allocation check_a30362540735_4 x = .yes ∧ x.performed check_a30362540735_4.office check_a30362540735_4.matter = .no :=
  missing_iff _ _
example : tests check_a30362540735_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第四条（节选）　县级以上人民政府商务主管部门负责本行政区域内电子商务综合协调和发展促进工作。
直接负责事项
-/
def check_c1d8ab18291e_4 : Rule := ⟨.direct, "县级以上人民政府商务主管部门", "本行政区域内电子商务综合协调和发展促进工作"⟩
theorem rule_c1d8ab18291e_4 (x : Record) :
    assess check_c1d8ab18291e_4 x = .missing ↔
      x.inScope check_c1d8ab18291e_4.office check_c1d8ab18291e_4.matter = .yes ∧
      allocation check_c1d8ab18291e_4 x = .yes ∧ x.performed check_c1d8ab18291e_4.office check_c1d8ab18291e_4.matter = .no :=
  missing_iff _ _
example : tests check_c1d8ab18291e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第五条（节选）　县级以上人民政府农业农村、林业主管部门按照各自职责依法承担植物新品种保护和促进的具体工作。
职责分工事项
-/
def check_d649c9985651_5 : Rule := ⟨.allocated, "县级以上人民政府农业农村、林业主管部门", "依法承担植物新品种保护和促进的具体工作"⟩
theorem rule_d649c9985651_5 (x : Record) :
    assess check_d649c9985651_5 x = .missing ↔
      x.inScope check_d649c9985651_5.office check_d649c9985651_5.matter = .yes ∧
      allocation check_d649c9985651_5 x = .yes ∧ x.performed check_d649c9985651_5.office check_d649c9985651_5.matter = .no :=
  missing_iff _ _
example : tests check_d649c9985651_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第九条（节选）　县级以上人民政府老龄工作机构负责协调、督促、指导有关部门做好社会养老服务的相关工作。
直接负责事项
-/
def check_cc537830a43c_9 : Rule := ⟨.direct, "县级以上人民政府老龄工作机构", "协调、督促、指导有关部门做好社会养老服务的相关工作"⟩
theorem rule_cc537830a43c_9 (x : Record) :
    assess check_cc537830a43c_9 x = .missing ↔
      x.inScope check_cc537830a43c_9.office check_cc537830a43c_9.matter = .yes ∧
      allocation check_cc537830a43c_9 x = .yes ∧ x.performed check_cc537830a43c_9.office check_cc537830a43c_9.matter = .no :=
  missing_iff _ _
example : tests check_cc537830a43c_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第五条（节选）　省科学技术主管部门负责全省科学技术进步工作的宏观管理、统筹协调、服务保障和监督实施。
直接负责事项
-/
def check_84498656d85e_5 : Rule := ⟨.direct, "省科学技术主管部门", "全省科学技术进步工作的宏观管理、统筹协调、服务保障和监督实施"⟩
theorem rule_84498656d85e_5 (x : Record) :
    assess check_84498656d85e_5 x = .missing ↔
      x.inScope check_84498656d85e_5.office check_84498656d85e_5.matter = .yes ∧
      allocation check_84498656d85e_5 x = .yes ∧ x.performed check_84498656d85e_5.office check_84498656d85e_5.matter = .no :=
  missing_iff _ _
example : tests check_84498656d85e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第四条（节选）　县级以上人民政府粮食行政主管部门负责粮食收储加工、产销合作、储备监管、应急调控等行政管理和行业指导工作。
直接负责事项
-/
def check_eb63b04da706_4 : Rule := ⟨.direct, "县级以上人民政府粮食行政主管部门", "粮食收储加工、产销合作、储备监管、应急调控等行政管理和行业指导工作"⟩
theorem rule_eb63b04da706_4 (x : Record) :
    assess check_eb63b04da706_4 x = .missing ↔
      x.inScope check_eb63b04da706_4.office check_eb63b04da706_4.matter = .yes ∧
      allocation check_eb63b04da706_4 x = .yes ∧ x.performed check_eb63b04da706_4.office check_eb63b04da706_4.matter = .no :=
  missing_iff _ _
example : tests check_eb63b04da706_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文节选
第四条（节选）　县级以上人民政府发展改革、财政、司法行政、民政、公安、教育、医疗保障、人力资源社会保障等部门在各自职责范围内负责精神卫生相关工作。
职责分工事项
-/
def check_66259d4643ca_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、司法行政、民政、公安、教育、医疗保障、人力资源社会保障等部门", "负责精神卫生相关工作"⟩
theorem rule_66259d4643ca_4 (x : Record) :
    assess check_66259d4643ca_4 x = .missing ↔
      x.inScope check_66259d4643ca_4.office check_66259d4643ca_4.matter = .yes ∧
      allocation check_66259d4643ca_4 x = .yes ∧ x.performed check_66259d4643ca_4.office check_66259d4643ca_4.matter = .no :=
  missing_iff _ _
example : tests check_66259d4643ca_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第四条（节选）　县级以上人民政府城乡建设主管部门负责本行政区域内绿色建筑活动的指导和监督管理工作。
直接负责事项
-/
def check_1084ab218d70_4 : Rule := ⟨.direct, "县级以上人民政府城乡建设主管部门", "本行政区域内绿色建筑活动的指导和监督管理工作"⟩
theorem rule_1084ab218d70_4 (x : Record) :
    assess check_1084ab218d70_4 x = .missing ↔
      x.inScope check_1084ab218d70_4.office check_1084ab218d70_4.matter = .yes ∧
      allocation check_1084ab218d70_4 x = .yes ∧ x.performed check_1084ab218d70_4.office check_1084ab218d70_4.matter = .no :=
  missing_iff _ _
example : tests check_1084ab218d70_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第六条（节选）　县级以上劳动保障行政部门所属的社会保险经办机构负责办理职工基本养老保险具体事务。
直接负责事项
-/
def check_e81b1a594a42_6 : Rule := ⟨.direct, "县级以上劳动保障行政部门所属的社会保险经办机构", "办理职工基本养老保险具体事务"⟩
theorem rule_e81b1a594a42_6 (x : Record) :
    assess check_e81b1a594a42_6 x = .missing ↔
      x.inScope check_e81b1a594a42_6.office check_e81b1a594a42_6.matter = .yes ∧
      allocation check_e81b1a594a42_6 x = .yes ∧ x.performed check_e81b1a594a42_6.office check_e81b1a594a42_6.matter = .no :=
  missing_iff _ _
example : tests check_e81b1a594a42_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第六条（节选）　省自然资源主管部门负责指导、监督全省违法建筑处置工作；
直接负责事项
-/
def check_da4b94333363_6 : Rule := ⟨.direct, "省自然资源主管部门", "指导、监督全省违法建筑处置工作"⟩
theorem rule_da4b94333363_6 (x : Record) :
    assess check_da4b94333363_6 x = .missing ↔
      x.inScope check_da4b94333363_6.office check_da4b94333363_6.matter = .yes ∧
      allocation check_da4b94333363_6 x = .yes ∧ x.performed check_da4b94333363_6.office check_da4b94333363_6.matter = .no :=
  missing_iff _ _
example : tests check_da4b94333363_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第七条（节选）　省农业农村主管部门负责指导、监督铁路沿线农用薄膜、塑料大棚等农业种植、养殖设施的安全隐患排查整治工作。
直接负责事项
-/
def check_e87d283d2616_7 : Rule := ⟨.direct, "省农业农村主管部门", "指导、监督铁路沿线农用薄膜、塑料大棚等农业种植、养殖设施的安全隐患排查整治工作"⟩
theorem rule_e87d283d2616_7 (x : Record) :
    assess check_e87d283d2616_7 x = .missing ↔
      x.inScope check_e87d283d2616_7.office check_e87d283d2616_7.matter = .yes ∧
      allocation check_e87d283d2616_7 x = .yes ∧ x.performed check_e87d283d2616_7.office check_e87d283d2616_7.matter = .no :=
  missing_iff _ _
example : tests check_e87d283d2616_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第四条（节选）　县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作。
直接负责事项
-/
def check_3c5f1e60fb23_4 : Rule := ⟨.direct, "县级以上人民政府抗震救灾指挥机构", "统一领导、指挥和协调本行政区域的抗震救灾工作"⟩
theorem rule_3c5f1e60fb23_4 (x : Record) :
    assess check_3c5f1e60fb23_4 x = .missing ↔
      x.inScope check_3c5f1e60fb23_4.office check_3c5f1e60fb23_4.matter = .yes ∧
      allocation check_3c5f1e60fb23_4 x = .yes ∧ x.performed check_3c5f1e60fb23_4.office check_3c5f1e60fb23_4.matter = .no :=
  missing_iff _ _
example : tests check_3c5f1e60fb23_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第五条（节选）　卫生健康主管部门负责组织、协调、指导和监督管理院前医疗急救工作。
直接负责事项
-/
def check_eadb481e1c82_5 : Rule := ⟨.direct, "卫生健康主管部门", "组织、协调、指导和监督管理院前医疗急救工作"⟩
theorem rule_eadb481e1c82_5 (x : Record) :
    assess check_eadb481e1c82_5 x = .missing ↔
      x.inScope check_eadb481e1c82_5.office check_eadb481e1c82_5.matter = .yes ∧
      allocation check_eadb481e1c82_5 x = .yes ∧ x.performed check_eadb481e1c82_5.office check_eadb481e1c82_5.matter = .no :=
  missing_iff _ _
example : tests check_eadb481e1c82_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第六条（节选）　省人民政府建设主管部门负责本省风景名胜区的监督管理工作。
直接负责事项
-/
def check_5e3d94522811_6 : Rule := ⟨.direct, "省人民政府建设主管部门", "本省风景名胜区的监督管理工作"⟩
theorem rule_5e3d94522811_6 (x : Record) :
    assess check_5e3d94522811_6 x = .missing ↔
      x.inScope check_5e3d94522811_6.office check_5e3d94522811_6.matter = .yes ∧
      allocation check_5e3d94522811_6 x = .yes ∧ x.performed check_5e3d94522811_6.office check_5e3d94522811_6.matter = .no :=
  missing_iff _ _
example : tests check_5e3d94522811_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第四条（节选）　县级以上人民政府发展改革、经济和信息化、教育、财政、商务、卫生健康、粮食等部门按照各自职责，做好食品安全数字化追溯相关工作。
职责分工事项
-/
def check_d3d79a263e8a_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、经济和信息化、教育、财政、商务、卫生健康、粮食等部门", "做好食品安全数字化追溯相关工作"⟩
theorem rule_d3d79a263e8a_4 (x : Record) :
    assess check_d3d79a263e8a_4 x = .missing ↔
      x.inScope check_d3d79a263e8a_4.office check_d3d79a263e8a_4.matter = .yes ∧
      allocation check_d3d79a263e8a_4 x = .yes ∧ x.performed check_d3d79a263e8a_4.office check_d3d79a263e8a_4.matter = .no :=
  missing_iff _ _
example : tests check_d3d79a263e8a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第四条（节选）　省示范区建设议事协调机构的办事机构负责统筹推进示范区建设具体工作。
直接负责事项
-/
def check_968e59c30dc9_4 : Rule := ⟨.direct, "省示范区建设议事协调机构的办事机构", "统筹推进示范区建设具体工作"⟩
theorem rule_968e59c30dc9_4 (x : Record) :
    assess check_968e59c30dc9_4 x = .missing ↔
      x.inScope check_968e59c30dc9_4.office check_968e59c30dc9_4.matter = .yes ∧
      allocation check_968e59c30dc9_4 x = .yes ∧ x.performed check_968e59c30dc9_4.office check_968e59c30dc9_4.matter = .no :=
  missing_iff _ _
example : tests check_968e59c30dc9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
