import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第十九条（节选）　具体收费标准由物价、财政部门核准。
决定审批主体
-/
def check_4695495632b4_19 : Rule := ⟨"具体收费标准", "物价、财政部门", .decide, "核准", false, false⟩
theorem rule_4695495632b4_19 (e : Evidence) :
    review check_4695495632b4_19 e = .missing ↔ gap check_4695495632b4_19 e :=
  gap_iff check_4695495632b4_19 e
example : tests check_4695495632b4_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第五十四条（节选）　报请批准的具体工作由常务委员会法制工作委员会负责办理。
办理管理主体
-/
def check_578ea3df8164_54 : Rule := ⟨"报请批准的具体工作", "常务委员会法制工作委员会", .administer, "负责办理", false, false⟩
theorem rule_578ea3df8164_54 (e : Evidence) :
    review check_578ea3df8164_54 e = .missing ↔ gap check_578ea3df8164_54 e :=
  gap_iff check_578ea3df8164_54 e
example : tests check_578ea3df8164_54 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第十四条（节选）　其他镇的控制性详细规划，由镇人民政府根据镇总体规划的要求组织编制，
制定编制主体
-/
def check_9bed9089730c_14 : Rule := ⟨"其他镇的控制性详细规划，", "镇人民政府根据镇总体规划的要求组织", .prepare, "编制", false, false⟩
theorem rule_9bed9089730c_14 (e : Evidence) :
    review check_9bed9089730c_14 e = .missing ↔ gap check_9bed9089730c_14 e :=
  gap_iff check_9bed9089730c_14 e
example : tests check_9bed9089730c_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第十五条（节选）　城市公共供水工程建设投资交付的标准由价格行政主管部门核定。
决定审批主体
-/
def check_fa176c358cbc_15 : Rule := ⟨"城市公共供水工程建设投资交付的标准", "价格行政主管部门", .decide, "核定", false, false⟩
theorem rule_fa176c358cbc_15 (e : Evidence) :
    review check_fa176c358cbc_15 e = .missing ↔ gap check_fa176c358cbc_15 e :=
  gap_iff check_fa176c358cbc_15 e
example : tests check_fa176c358cbc_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第十六条（节选）　政府投资建设的城市公共汽车客运设施，由交通运输主管部门负责运营管理；
办理管理主体
-/
def check_ff77a28c0f33_16 : Rule := ⟨"政府投资建设的城市公共汽车客运设施，", "交通运输主管部门", .administer, "负责运营管理", false, false⟩
theorem rule_ff77a28c0f33_16 (e : Evidence) :
    review check_ff77a28c0f33_16 e = .missing ↔ gap check_ff77a28c0f33_16 e :=
  gap_iff check_ff77a28c0f33_16 e
example : tests check_ff77a28c0f33_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第十三条（节选）　实行物业管理的由物业服务企业负责；
办理管理主体
-/
def check_2b7615f24642_13 : Rule := ⟨"实行物业管理的", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_2b7615f24642_13 (e : Evidence) :
    review check_2b7615f24642_13 e = .missing ↔ gap check_2b7615f24642_13 e :=
  gap_iff check_2b7615f24642_13 e
example : tests check_2b7615f24642_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第十六条（节选）　城市排水设施验收合格移交后，由城市排水管理单位负责。
办理管理主体
-/
def check_b6fa0ff1c522_16 : Rule := ⟨"城市排水设施验收合格移交后，", "城市排水管理单位", .administer, "负责", false, false⟩
theorem rule_b6fa0ff1c522_16 (e : Evidence) :
    review check_b6fa0ff1c522_16 e = .missing ↔ gap check_b6fa0ff1c522_16 e :=
  gap_iff check_b6fa0ff1c522_16 e
example : tests check_b6fa0ff1c522_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第二十五条（节选）　城市树木、园林绿地及绿化设施的更新，由城市人民政府城市绿化行政主管部门组织实施。
组织实施主体
-/
def check_1639ddf492bc_25 : Rule := ⟨"城市树木、园林绿地及绿化设施的更新，", "城市人民政府城市绿化行政主管部门", .organize, "组织实施", false, false⟩
theorem rule_1639ddf492bc_25 (e : Evidence) :
    review check_1639ddf492bc_25 e = .missing ↔ gap check_1639ddf492bc_25 e :=
  gap_iff check_1639ddf492bc_25 e
example : tests check_1639ddf492bc_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第二十条（节选）　一年以上未动工兴建而闲置耕地的，由土地管理部门收取闲置费；
办理管理主体
-/
def check_057d1334abd3_20 : Rule := ⟨"一年以上未动工兴建而闲置耕地的，", "土地管理部门", .administer, "收取闲置费", false, false⟩
theorem rule_057d1334abd3_20 (e : Evidence) :
    review check_057d1334abd3_20 e = .missing ↔ gap check_057d1334abd3_20 e :=
  gap_iff check_057d1334abd3_20 e
example : tests check_057d1334abd3_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第二十八条（节选）　工程施工需要迁移、拆除、利用城市道路照明设施的，由市政设施管理单位负责迁移、拆除及相关工作，
办理管理主体
-/
def check_5357dddde63f_28 : Rule := ⟨"工程施工需要迁移、拆除、利用城市道路照明设施的，", "市政设施管理单位", .administer, "负责迁移、拆除及相关工作", false, false⟩
theorem rule_5357dddde63f_28 (e : Evidence) :
    review check_5357dddde63f_28 e = .missing ↔ gap check_5357dddde63f_28 e :=
  gap_iff check_5357dddde63f_28 e
example : tests check_5357dddde63f_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第十三条（节选）　实行自我管理的住宅小区，由业主委员会负责；
办理管理主体
-/
def check_72e9a35c3025_13 : Rule := ⟨"实行自我管理的住宅小区，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_72e9a35c3025_13 (e : Evidence) :
    review check_72e9a35c3025_13 e = .missing ↔ gap check_72e9a35c3025_13 e :=
  gap_iff check_72e9a35c3025_13 e
example : tests check_72e9a35c3025_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第六条（节选）　属于国家所有的文物保护单位，由当地文物行政管理部门统一管理。
办理管理主体
-/
def check_57bc783eebab_6 : Rule := ⟨"属于国家所有的文物保护单位，", "当地文物行政管理部门", .administer, "统一管理", false, false⟩
theorem rule_57bc783eebab_6 (e : Evidence) :
    review check_57bc783eebab_6 e = .missing ↔ gap check_57bc783eebab_6 e :=
  gap_iff check_57bc783eebab_6 e
example : tests check_57bc783eebab_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第九条（节选）　工程竣工后，由审批部门组织验收。
组织实施主体
-/
def check_57bc783eebab_9 : Rule := ⟨"工程竣工后，", "审批部门", .organize, "组织验收", false, false⟩
theorem rule_57bc783eebab_9 (e : Evidence) :
    review check_57bc783eebab_9 e = .missing ↔ gap check_57bc783eebab_9 e :=
  gap_iff check_57bc783eebab_9 e
example : tests check_57bc783eebab_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第十四条（节选）　配合基本建设和生产建设进行的考古调查、勘探、发掘，所需一切费用由建设单位负责承担。
办理管理主体
-/
def check_57bc783eebab_14 : Rule := ⟨"配合基本建设和生产建设进行的考古调查、勘探、发掘，所需一切费用", "建设单位", .administer, "负责承担", false, false⟩
theorem rule_57bc783eebab_14 (e : Evidence) :
    review check_57bc783eebab_14 e = .missing ↔ gap check_57bc783eebab_14 e :=
  gap_iff check_57bc783eebab_14 e
example : tests check_57bc783eebab_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第四条（节选）　具有水利基础设施功能的桥梁，由水行政主管部门负责管理养护。
办理管理主体
-/
def check_5c1e708df34f_4 : Rule := ⟨"具有水利基础设施功能的桥梁，", "水行政主管部门", .administer, "负责管理养护", false, false⟩
theorem rule_5c1e708df34f_4 (e : Evidence) :
    review check_5c1e708df34f_4 e = .missing ↔ gap check_5c1e708df34f_4 e :=
  gap_iff check_5c1e708df34f_4 e
example : tests check_5c1e708df34f_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第十二条（节选）　具体实施办法由市人民政府制定。
制定编制主体
-/
def check_5c1e708df34f_12 : Rule := ⟨"具体实施办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_5c1e708df34f_12 (e : Evidence) :
    review check_5c1e708df34f_12 e = .missing ↔ gap check_5c1e708df34f_12 e :=
  gap_iff check_5c1e708df34f_12 e
example : tests check_5c1e708df34f_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第十五条（节选）　有水土流失的县级人民政府负责制定本地水土保持总体规划，并将年度治理任务落实到乡（镇），由乡（镇）人民政府负责组织村民委员会予以实施。
办理管理主体
-/
def check_77b68d9072af_15 : Rule := ⟨"有水土流失的县级人民政府负责制定本地水土保持总体规划，并将年度治理任务落实到乡（镇），", "乡（镇）人民政府", .administer, "负责组织村民委员会予以实施", false, false⟩
theorem rule_77b68d9072af_15 (e : Evidence) :
    review check_77b68d9072af_15 e = .missing ↔ gap check_77b68d9072af_15 e :=
  gap_iff check_77b68d9072af_15 e
example : tests check_77b68d9072af_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第二十条（节选）　水网骨干灌排河渠沿岸道路系乡村道路的，由县（市、区）、乡人民政府管理养护；
办理管理主体
-/
def check_f6018a5a9fe2_20 : Rule := ⟨"水网骨干灌排河渠沿岸道路系乡村道路的，", "县（市、区）、乡人民政府", .administer, "管理养护", false, false⟩
theorem rule_f6018a5a9fe2_20 (e : Evidence) :
    review check_f6018a5a9fe2_20 e = .missing ↔ gap check_f6018a5a9fe2_20 e :=
  gap_iff check_f6018a5a9fe2_20 e
example : tests check_f6018a5a9fe2_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第二十一条（节选）　水网河渠上国省道干线和县道上的桥梁，由交通运输部门管理养护；
办理管理主体
-/
def check_f6018a5a9fe2_21 : Rule := ⟨"水网河渠上国省道干线和县道上的桥梁，", "交通运输部门", .administer, "管理养护", false, false⟩
theorem rule_f6018a5a9fe2_21 (e : Evidence) :
    review check_f6018a5a9fe2_21 e = .missing ↔ gap check_f6018a5a9fe2_21 e :=
  gap_iff check_f6018a5a9fe2_21 e
example : tests check_f6018a5a9fe2_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第二十二条（节选）　水网管理范围内的护堤、护岸林建设纳入水网建设工程规划，由水网管理单位组织实施。
组织实施主体
-/
def check_f6018a5a9fe2_22 : Rule := ⟨"水网管理范围内的护堤、护岸林建设纳入水网建设工程规划，", "水网管理单位", .organize, "组织实施", false, false⟩
theorem rule_f6018a5a9fe2_22 (e : Evidence) :
    review check_f6018a5a9fe2_22 e = .missing ↔ gap check_f6018a5a9fe2_22 e :=
  gap_iff check_f6018a5a9fe2_22 e
example : tests check_f6018a5a9fe2_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第十四条（节选）　市级以上发放取水许可证的和本市主城区使用集中供水用水量较大的单位，由市人民政府水行政主管部门负责计划管理。
办理管理主体
-/
def check_f0d16e0372f3_14 : Rule := ⟨"市级以上发放取水许可证的和本市主城区使用集中供水用水量较大的单位，", "市人民政府水行政主管部门", .administer, "负责计划管理", false, false⟩
theorem rule_f0d16e0372f3_14 (e : Evidence) :
    review check_f0d16e0372f3_14 e = .missing ↔ gap check_f0d16e0372f3_14 e :=
  gap_iff check_f0d16e0372f3_14 e
example : tests check_f0d16e0372f3_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第二十六条（节选）　滏阳河的防洪预案，由市防汛指挥机构编制，
制定编制主体
-/
def check_f146e5a771be_26 : Rule := ⟨"滏阳河的防洪预案，", "市防汛指挥机构", .prepare, "编制", false, false⟩
theorem rule_f146e5a771be_26 (e : Evidence) :
    review check_f146e5a771be_26 e = .missing ↔ gap check_f146e5a771be_26 e :=
  gap_iff check_f146e5a771be_26 e
example : tests check_f146e5a771be_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第二十八条（节选）　对在滏阳河管理范围内影响行洪安全的阻水障碍物，由沿河县（区）人民政府水行政主管部门提出清障计划和实施方案，
制定编制主体
-/
def check_f146e5a771be_28 : Rule := ⟨"对在滏阳河管理范围内影响行洪安全的阻水障碍物，", "沿河县（区）人民政府水行政主管部门", .prepare, "提出清障计划和实施方案", false, false⟩
theorem rule_f146e5a771be_28 (e : Evidence) :
    review check_f146e5a771be_28 e = .missing ↔ gap check_f146e5a771be_28 e :=
  gap_iff check_f146e5a771be_28 e
example : tests check_f146e5a771be_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第二十二条（节选）　具体方案由市人民政府确定。
决定审批主体
-/
def check_27b225a0a9f6_22 : Rule := ⟨"具体方案", "市人民政府", .decide, "确定", false, false⟩
theorem rule_27b225a0a9f6_22 (e : Evidence) :
    review check_27b225a0a9f6_22 e = .missing ↔ gap check_27b225a0a9f6_22 e :=
  gap_iff check_27b225a0a9f6_22 e
example : tests check_27b225a0a9f6_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第十一条（节选）　跃峰渠工程管理范围和安全保护范围内具有水利基础设施功能的桥梁，由水行政主管部门负责维护管理；
办理管理主体
-/
def check_caa4d2abf55d_11 : Rule := ⟨"跃峰渠工程管理范围和安全保护范围内具有水利基础设施功能的桥梁，", "水行政主管部门", .administer, "负责维护管理", false, false⟩
theorem rule_caa4d2abf55d_11 (e : Evidence) :
    review check_caa4d2abf55d_11 e = .missing ↔ gap check_caa4d2abf55d_11 e :=
  gap_iff check_caa4d2abf55d_11 e
example : tests check_caa4d2abf55d_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第七条（节选）　表彰和奖励办法由市和县（市）、区人民政府制定。
制定编制主体
-/
def check_2870ed6439a8_7 : Rule := ⟨"表彰和奖励办法", "市和县（市）、区人民政府", .prepare, "制定", false, false⟩
theorem rule_2870ed6439a8_7 (e : Evidence) :
    review check_2870ed6439a8_7 e = .missing ↔ gap check_2870ed6439a8_7 e :=
  gap_iff check_2870ed6439a8_7 e
example : tests check_2870ed6439a8_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
