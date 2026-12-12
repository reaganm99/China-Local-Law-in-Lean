import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第十九条（节选）　在职工代表大会闭会期间，由企业工会负责召集职工代表大会代表团（组）长和专门委员会（小组）负责人举行职工代表大会团（组）长联席会议，
办理管理主体
-/
def check_441b8cf717e2_19 : Rule := ⟨"在职工代表大会闭会期间，", "企业工会", .administer, "负责召集职工代表大会代表团（组）长和专门委员会（小组）负责人举行职工代表大会团（组）长联席会议", false, false⟩
theorem rule_441b8cf717e2_19 (e : Evidence) :
    review check_441b8cf717e2_19 e = .missing ↔ gap check_441b8cf717e2_19 e :=
  gap_iff check_441b8cf717e2_19 e
example : tests check_441b8cf717e2_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第六十八条（节选）　公用企业、中介服务机构和行业协会商会损害营商环境的，由有关部门责令改正，
责令改正主体
-/
def check_3f81740941e3_68 : Rule := ⟨"公用企业、中介服务机构和行业协会商会损害营商环境的，", "有关部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_3f81740941e3_68 (e : Evidence) :
    review check_3f81740941e3_68 e = .missing ↔ gap check_3f81740941e3_68 e :=
  gap_iff check_3f81740941e3_68 e
example : tests check_3f81740941e3_68 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第十九条（节选）　本规定具体应用中的问题由市人民政府主管机关负责解释。
办理管理主体
-/
def check_e679374f2202_19 : Rule := ⟨"本规定具体应用中的问题", "市人民政府主管机关", .administer, "负责解释", false, false⟩
theorem rule_e679374f2202_19 (e : Evidence) :
    review check_e679374f2202_19 e = .missing ↔ gap check_e679374f2202_19 e :=
  gap_iff check_e679374f2202_19 e
example : tests check_e679374f2202_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第九条（节选）　乡道、村道规划由县（市、区）农村公路主管部门协助乡（镇）人民政府编制，
制定编制主体
-/
def check_52e8080f99df_9 : Rule := ⟨"乡道、村道规划", "县（市、区）农村公路主管部门协助乡（镇）人民政府", .prepare, "编制", false, false⟩
theorem rule_52e8080f99df_9 (e : Evidence) :
    review check_52e8080f99df_9 e = .missing ↔ gap check_52e8080f99df_9 e :=
  gap_iff check_52e8080f99df_9 e
example : tests check_52e8080f99df_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第二十一条（节选）　县道的日常养护由县（市、区）农村公路主管部门负责；
办理管理主体
-/
def check_52e8080f99df_21 : Rule := ⟨"县道的日常养护", "县（市、区）农村公路主管部门", .administer, "负责", false, false⟩
theorem rule_52e8080f99df_21 (e : Evidence) :
    review check_52e8080f99df_21 e = .missing ↔ gap check_52e8080f99df_21 e :=
  gap_iff check_52e8080f99df_21 e
example : tests check_52e8080f99df_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第五十三条（节选）　市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_c6e29f0666d5_53 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_c6e29f0666d5_53 (e : Evidence) :
    review check_c6e29f0666d5_53 e = .missing ↔ gap check_c6e29f0666d5_53 e :=
  gap_iff check_c6e29f0666d5_53 e
example : tests check_c6e29f0666d5_53 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第十二条（节选）　县所辖镇的总体规划由镇人民政府组织编制，
组织实施主体
-/
def check_e171b07aa5df_12 : Rule := ⟨"县所辖镇的总体规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_e171b07aa5df_12 (e : Evidence) :
    review check_e171b07aa5df_12 e = .missing ↔ gap check_e171b07aa5df_12 e :=
  gap_iff check_e171b07aa5df_12 e
example : tests check_e171b07aa5df_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第十八条（节选）　县所辖镇的控制性详细规划由镇人民政府组织编制，
组织实施主体
-/
def check_e171b07aa5df_18 : Rule := ⟨"县所辖镇的控制性详细规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_e171b07aa5df_18 (e : Evidence) :
    review check_e171b07aa5df_18 e = .missing ↔ gap check_e171b07aa5df_18 e :=
  gap_iff check_e171b07aa5df_18 e
example : tests check_e171b07aa5df_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第二十五条（节选）　与总体规划同步进行的城市设计，由市、县人民政府组织编制，
组织实施主体
-/
def check_e171b07aa5df_25 : Rule := ⟨"与总体规划同步进行的城市设计，", "市、县人民政府", .organize, "组织编制", false, false⟩
theorem rule_e171b07aa5df_25 (e : Evidence) :
    review check_e171b07aa5df_25 e = .missing ↔ gap check_e171b07aa5df_25 e :=
  gap_iff check_e171b07aa5df_25 e
example : tests check_e171b07aa5df_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第八十一条（节选）　城市、县城、镇规划区建设用地范围内，未进入规划审批程序的违法建设，由城市管理行政执法部门负责查处。
办理管理主体
-/
def check_e171b07aa5df_81 : Rule := ⟨"城市、县城、镇规划区建设用地范围内，未进入规划审批程序的违法建设，", "城市管理行政执法部门", .administer, "负责查处", false, false⟩
theorem rule_e171b07aa5df_81 (e : Evidence) :
    review check_e171b07aa5df_81 e = .missing ↔ gap check_e171b07aa5df_81 e :=
  gap_iff check_e171b07aa5df_81 e
example : tests check_e171b07aa5df_81 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第十八条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_9af1d8333214_18 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9af1d8333214_18 (e : Evidence) :
    review check_9af1d8333214_18 e = .missing ↔ gap check_9af1d8333214_18 e :=
  gap_iff check_9af1d8333214_18 e
example : tests check_9af1d8333214_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第三十二条（节选）　供用水合同示范文本由供水主管部门和市场监督管理部门制定。
制定编制主体
-/
def check_9af1d8333214_32 : Rule := ⟨"供用水合同示范文本", "供水主管部门和市场监督管理部门", .prepare, "制定", false, false⟩
theorem rule_9af1d8333214_32 (e : Evidence) :
    review check_9af1d8333214_32 e = .missing ↔ gap check_9af1d8333214_32 e :=
  gap_iff check_9af1d8333214_32 e
example : tests check_9af1d8333214_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第十五条（节选）　政府投资建设的城市公共交通设施，由交通运输主管部门负责运营管理；
办理管理主体
-/
def check_480ef3e46de0_15 : Rule := ⟨"政府投资建设的城市公共交通设施，", "交通运输主管部门", .administer, "负责运营管理", false, false⟩
theorem rule_480ef3e46de0_15 (e : Evidence) :
    review check_480ef3e46de0_15 e = .missing ↔ gap check_480ef3e46de0_15 e :=
  gap_iff check_480ef3e46de0_15 e
example : tests check_480ef3e46de0_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第二十条（节选）　城市公共交通线路运营权的具体期限由市和县（市）、长清区人民政府确定并向社会公布。
决定审批主体
-/
def check_480ef3e46de0_20 : Rule := ⟨"城市公共交通线路运营权的具体期限", "市和县（市）、长清区人民政府", .decide, "确定并向社会公布", false, false⟩
theorem rule_480ef3e46de0_20 (e : Evidence) :
    review check_480ef3e46de0_20 e = .missing ↔ gap check_480ef3e46de0_20 e :=
  gap_iff check_480ef3e46de0_20 e
example : tests check_480ef3e46de0_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第十七条（节选）　实施方案由项目所在地区县人民政府审定；
决定审批主体
-/
def check_ee104240cedd_17 : Rule := ⟨"实施方案", "项目所在地区县人民政府", .decide, "审定", false, false⟩
theorem rule_ee104240cedd_17 (e : Evidence) :
    review check_ee104240cedd_17 e = .missing ↔ gap check_ee104240cedd_17 e :=
  gap_iff check_ee104240cedd_17 e
example : tests check_ee104240cedd_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第十四条（节选）　城市轨道交通建设需要征收土地、房屋及其他建（构）筑物的，由城市轨道交通沿线区县人民政府组织实施，
组织实施主体
-/
def check_43b306a64e48_14 : Rule := ⟨"城市轨道交通建设需要征收土地、房屋及其他建（构）筑物的，", "城市轨道交通沿线区县人民政府", .organize, "组织实施", false, false⟩
theorem rule_43b306a64e48_14 (e : Evidence) :
    review check_43b306a64e48_14 e = .missing ↔ gap check_43b306a64e48_14 e :=
  gap_iff check_43b306a64e48_14 e
example : tests check_43b306a64e48_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第十六条（节选）　综合开发利用具体办法由市人民政府制定。
制定编制主体
-/
def check_43b306a64e48_16 : Rule := ⟨"综合开发利用具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_43b306a64e48_16 (e : Evidence) :
    review check_43b306a64e48_16 e = .missing ↔ gap check_43b306a64e48_16 e :=
  gap_iff check_43b306a64e48_16 e
example : tests check_43b306a64e48_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第四条（节选）　未办理验收交接手续的工程，其井盖设施的维护、更新由建设单位负责，
办理管理主体
-/
def check_50cc0b53432a_4 : Rule := ⟨"未办理验收交接手续的工程，其井盖设施的维护、更新", "建设单位", .administer, "负责", false, false⟩
theorem rule_50cc0b53432a_4 (e : Evidence) :
    review check_50cc0b53432a_4 e = .missing ↔ gap check_50cc0b53432a_4 e :=
  gap_iff check_50cc0b53432a_4 e
example : tests check_50cc0b53432a_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第七条（节选）　本市实行大气污染防治违法行为有奖举报制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_c779bbecc27a_7 : Rule := ⟨"本市实行大气污染防治违法行为有奖举报制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_c779bbecc27a_7 (e : Evidence) :
    review check_c779bbecc27a_7 e = .missing ↔ gap check_c779bbecc27a_7 e :=
  gap_iff check_c779bbecc27a_7 e
example : tests check_c779bbecc27a_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第二十一条（节选）　提倡、鼓励准备结婚的男女双方在办理结婚登记前进行婚前医学检查，所需费用由公共财政承担。
办理管理主体
-/
def check_579dbfe4c4c3_21 : Rule := ⟨"提倡、鼓励准备结婚的男女双方在办理结婚登记前进行婚前医学检查，所需费用", "公共财政", .administer, "承担", false, false⟩
theorem rule_579dbfe4c4c3_21 (e : Evidence) :
    review check_579dbfe4c4c3_21 e = .missing ↔ gap check_579dbfe4c4c3_21 e :=
  gap_iff check_579dbfe4c4c3_21 e
example : tests check_579dbfe4c4c3_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第十三条（节选）　市区范围内的市政设施建设项目施工许可，由市市政设施主管部门实施；
组织实施主体
-/
def check_1d68ba7b3e30_13 : Rule := ⟨"市区范围内的市政设施建设项目施工许可，", "市市政设施主管部门", .organize, "实施", false, false⟩
theorem rule_1d68ba7b3e30_13 (e : Evidence) :
    review check_1d68ba7b3e30_13 e = .missing ↔ gap check_1d68ba7b3e30_13 e :=
  gap_iff check_1d68ba7b3e30_13 e
example : tests check_1d68ba7b3e30_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第二十三条（节选）　重大志愿服务活动由志愿服务工作委员会负责协调，
办理管理主体
-/
def check_11dc18d790f9_23 : Rule := ⟨"重大志愿服务活动", "志愿服务工作委员会", .administer, "负责协调", false, false⟩
theorem rule_11dc18d790f9_23 (e : Evidence) :
    review check_11dc18d790f9_23 e = .missing ↔ gap check_11dc18d790f9_23 e :=
  gap_iff check_11dc18d790f9_23 e
example : tests check_11dc18d790f9_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第七条（节选）　任命专职督学和聘任兼职督学由本级人民政府颁发《督学证》。
办理管理主体
-/
def check_193bb6ef1ee3_7 : Rule := ⟨"任命专职督学和聘任兼职督学", "本级人民政府", .administer, "颁发《督学证》", false, false⟩
theorem rule_193bb6ef1ee3_7 (e : Evidence) :
    review check_193bb6ef1ee3_7 e = .missing ↔ gap check_193bb6ef1ee3_7 e :=
  gap_iff check_193bb6ef1ee3_7 e
example : tests check_193bb6ef1ee3_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第十一条（节选）　市级以上文物保护单位具体保护措施的制定、公告、通知，由市文物行政主管部门负责；
办理管理主体
-/
def check_6c4074b13540_11 : Rule := ⟨"市级以上文物保护单位具体保护措施的制定、公告、通知，", "市文物行政主管部门", .administer, "负责", false, false⟩
theorem rule_6c4074b13540_11 (e : Evidence) :
    review check_6c4074b13540_11 e = .missing ↔ gap check_6c4074b13540_11 e :=
  gap_iff check_6c4074b13540_11 e
example : tests check_6c4074b13540_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第二条（节选）　行政村的集体财务由村民委员会负责管理。
办理管理主体
-/
def check_d3bbc6e4d1fc_2 : Rule := ⟨"行政村的集体财务", "村民委员会", .administer, "负责管理", false, false⟩
theorem rule_d3bbc6e4d1fc_2 (e : Evidence) :
    review check_d3bbc6e4d1fc_2 e = .missing ↔ gap check_d3bbc6e4d1fc_2 e :=
  gap_iff check_d3bbc6e4d1fc_2 e
example : tests check_d3bbc6e4d1fc_2 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第十九条（节选）　建立饮用水水源地保护补偿机制，具体办法由市人民政府制定。
制定编制主体
-/
def check_c2dd07cbd482_19 : Rule := ⟨"建立饮用水水源地保护补偿机制，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_c2dd07cbd482_19 (e : Evidence) :
    review check_c2dd07cbd482_19 e = .missing ↔ gap check_c2dd07cbd482_19 e :=
  gap_iff check_c2dd07cbd482_19 e
example : tests check_c2dd07cbd482_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第七条（节选）　小清河、徒骇河、德惠新河、大汶河的济南段，在省水行政主管部门的组织协调下，由市水行政主管部门实施管理，
组织实施主体
-/
def check_6699a2a37f4b_7 : Rule := ⟨"小清河、徒骇河、德惠新河、大汶河的济南段，在省水行政主管部门的组织协调下，", "市水行政主管部门", .organize, "实施管理", false, false⟩
theorem rule_6699a2a37f4b_7 (e : Evidence) :
    review check_6699a2a37f4b_7 e = .missing ↔ gap check_6699a2a37f4b_7 e :=
  gap_iff check_6699a2a37f4b_7 e
example : tests check_6699a2a37f4b_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第二十一条（节选）　未实行物业管理的农村集中居住区，由村民委员会负责。
办理管理主体
-/
def check_5792722dfe78_21 : Rule := ⟨"未实行物业管理的农村集中居住区，", "村民委员会", .administer, "负责", false, false⟩
theorem rule_5792722dfe78_21 (e : Evidence) :
    review check_5792722dfe78_21 e = .missing ↔ gap check_5792722dfe78_21 e :=
  gap_iff check_5792722dfe78_21 e
example : tests check_5792722dfe78_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第十九条（节选）　综合绩效考核由绩效管理工作机构组织实施；
组织实施主体
-/
def check_183554a0a20c_19 : Rule := ⟨"综合绩效考核", "绩效管理工作机构", .organize, "组织实施", false, false⟩
theorem rule_183554a0a20c_19 (e : Evidence) :
    review check_183554a0a20c_19 e = .missing ↔ gap check_183554a0a20c_19 e :=
  gap_iff check_183554a0a20c_19 e
example : tests check_183554a0a20c_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第二十四条（节选）　综合绩效考核结果、专项绩效考核结果由绩效管理工作机构报绩效管理委员会批准；
决定审批主体
-/
def check_183554a0a20c_24 : Rule := ⟨"综合绩效考核结果、专项绩效考核结果", "绩效管理工作机构报绩效管理委员会", .decide, "批准", false, false⟩
theorem rule_183554a0a20c_24 (e : Evidence) :
    review check_183554a0a20c_24 e = .missing ↔ gap check_183554a0a20c_24 e :=
  gap_iff check_183554a0a20c_24 e
example : tests check_183554a0a20c_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第十九条（节选）　对年龄有特殊要求的职业（工种）及提前或越级申请职业技能鉴定的条件，由市劳动行政部门另行规定。
制定编制主体
-/
def check_55e8a2cee520_19 : Rule := ⟨"对年龄有特殊要求的职业（工种）及提前或越级申请职业技能鉴定的条件，", "市劳动行政部门", .prepare, "规定", false, true⟩
theorem rule_55e8a2cee520_19 (e : Evidence) :
    review check_55e8a2cee520_19 e = .missing ↔ gap check_55e8a2cee520_19 e :=
  gap_iff check_55e8a2cee520_19 e
example : tests check_55e8a2cee520_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第十四条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_4e3e1f2a03cc_14 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_4e3e1f2a03cc_14 (e : Evidence) :
    review check_4e3e1f2a03cc_14 e = .missing ↔ gap check_4e3e1f2a03cc_14 e :=
  gap_iff check_4e3e1f2a03cc_14 e
example : tests check_4e3e1f2a03cc_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第二十六条（节选）　对高新技术发展做出突出贡献的引进人才，由市人民政府颁发科技贡献奖，
办理管理主体
-/
def check_83f3af86cb9d_26 : Rule := ⟨"对高新技术发展做出突出贡献的引进人才，", "市人民政府", .administer, "颁发科技贡献奖", false, false⟩
theorem rule_83f3af86cb9d_26 (e : Evidence) :
    review check_83f3af86cb9d_26 e = .missing ↔ gap check_83f3af86cb9d_26 e :=
  gap_iff check_83f3af86cb9d_26 e
example : tests check_83f3af86cb9d_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
