import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文
第十五条　供电企业在依法划定的架空电力线路保护区内发现违法种植或者自然生长的树木、竹子等高杆植物可能危及供电设施安全的，应当在发现后五个工作日内告知高杆植物产权人或者管理人在合理期限内排除妨碍，并书面将需进行妨碍排除的林木数量、范围、位置等有关情况抄送属地人民政府电力管理部门、林业部门。
高杆植物产权人或者管理人收到供电企业通知后，自行修剪或者砍伐危及供电设施安全的高杆植物的，应当在修剪或者砍伐前三个工作日内告知供电企业，供电企业应当到场进行安全监督指导。
高杆植物产权人或者管理人经供电企业通知后未在合理期限内修剪或者砍伐危及供电设施安全的高杆植物的，供电企业可以依法予以修剪或者砍伐，并不予补偿。修剪或者砍伐后的高杆植物，由高杆植物产权人或者管理人依法自行处理。
确需修剪或者迁移重点保护野生植物、古树名木的，应当依法办理有关手续。
工作日数余量 · 「五个工作日内」
-/
def check_0ce5bdf6fc37_15 := remaining .workday 5
theorem rule_0ce5bdf6fc37_15 (used : Nat) :
    (∃ r : Int, check_0ce5bdf6fc37_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0ce5bdf6fc37_15 .workday 4, check_0ce5bdf6fc37_15 .workday 5, check_0ce5bdf6fc37_15 .workday 6, check_0ce5bdf6fc37_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文
第二十七条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_0ce5bdf6fc37_27 := reached 20220901
theorem rule_0ce5bdf6fc37_27 (d : Nat) (h : check_0ce5bdf6fc37_27 d) (later : Nat) (le : d ≤ later) :
    check_0ce5bdf6fc37_27 later := reached_later h le
example : ¬ check_0ce5bdf6fc37_27 20220831 ∧ check_0ce5bdf6fc37_27 20220901 := by
  unfold check_0ce5bdf6fc37_27 reached
  decide

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文
第二十八条　养老机构的设立应当符合国家有关规定，依法办理登记等相关手续。
经登记的养老机构，应当在收住老年人后十个工作日内向服务场所所在地的县（市、区）人民政府民政部门或者向登记管理机关同级的民政部门办理备案。
养老机构办理备案，应当提交备案申请书、营业执照或者登记证书、备案承诺书，并对真实性负责。
备案承诺应当包括对符合养老、建筑、消防、食品安全、医疗卫生等法律、法规和强制性标准的承诺内容。
养老机构名称、法定代表人（主要负责人）、服务场所权属、床位数量、服务设施面积发生变动的，应当及时向原备案民政部门提出备案变更。
工作日数余量 · 「十个工作日内」
-/
def check_f491f052fffd_28 := remaining .workday 10
theorem rule_f491f052fffd_28 (used : Nat) :
    (∃ r : Int, check_f491f052fffd_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_f491f052fffd_28 .workday 9, check_f491f052fffd_28 .workday 10, check_f491f052fffd_28 .workday 11, check_f491f052fffd_28 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文
第四十九条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_f491f052fffd_49 := reached 20240901
theorem rule_f491f052fffd_49 (d : Nat) (h : check_f491f052fffd_49 d) (later : Nat) (le : d ≤ later) :
    check_f491f052fffd_49 later := reached_later h le
example : ¬ check_f491f052fffd_49 20240831 ∧ check_f491f052fffd_49 20240901 := by
  unfold check_f491f052fffd_49 reached
  decide

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文
第十六条　村民住房建设竣工后，建房村民应当向乡镇人民政府提出用地和规划验收核实申请。乡镇人民政府应当在收到申请之日起20个工作日内组织人员到场检查核实。核实合格的，出具农村宅基地和建房（规划许可）验收意见表，并报送县（市、区）人民政府农业农村、自然资源、住房和城乡建设等部门备案。不合格的，应当书面通知建房村民，提出整改措施。
工作日数余量 · 「20个工作日内」
-/
def check_2049b3595901_16 := remaining .workday 20
theorem rule_2049b3595901_16 (used : Nat) :
    (∃ r : Int, check_2049b3595901_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_2049b3595901_16 .workday 19, check_2049b3595901_16 .workday 20, check_2049b3595901_16 .workday 21, check_2049b3595901_16 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文
第十六条　立法规划和立法计划由市人民代表大会常务委员会主任会议通过并向社会公布。
市人民代表大会常务委员会编制的立法计划应当在主任会议通过后的十五日内抄送省人民代表大会常务委员会工作机构。
日数余量 · 「十五日内」
-/
def check_b2c79f8cedf7_16 := remaining .day 15
theorem rule_b2c79f8cedf7_16 (used : Nat) :
    (∃ r : Int, check_b2c79f8cedf7_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b2c79f8cedf7_16 .day 14, check_b2c79f8cedf7_16 .day 15, check_b2c79f8cedf7_16 .day 16, check_b2c79f8cedf7_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文
第十七条　立法规划和立法计划需要进行调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，报请主任会议决定。
立法规划和立法计划的调整情况应当在主任会议通过后的十五日内抄送省人民代表大会常务委员会法制工作机构。
日数余量 · 「十五日内」
-/
def check_b2c79f8cedf7_17 := remaining .day 15
theorem rule_b2c79f8cedf7_17 (used : Nat) :
    (∃ r : Int, check_b2c79f8cedf7_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b2c79f8cedf7_17 .day 14, check_b2c79f8cedf7_17 .day 15, check_b2c79f8cedf7_17 .day 16, check_b2c79f8cedf7_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文
第六十一条　市人民代表大会及其常务委员会制定的地方性法规，应当在通过后的十五日内报请省人民代表大会常务委员会批准。
报请批准地方性法规的报告应当附法规文本及其说明。
修改地方性法规的，还应当提交修改前后的对照文本。
日数余量 · 「十五日内」
-/
def check_b2c79f8cedf7_61 := remaining .day 15
theorem rule_b2c79f8cedf7_61 (used : Nat) :
    (∃ r : Int, check_b2c79f8cedf7_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b2c79f8cedf7_61 .day 14, check_b2c79f8cedf7_61 .day 15, check_b2c79f8cedf7_61 .day 16, check_b2c79f8cedf7_61 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文
第六十三条　常务委员会应当在地方性法规公布后的十五日内按照地方性法规备案要求将常务委员会发布的公告、法规文本及其说明等材料的纸质版本和电子版本报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_b2c79f8cedf7_63 := remaining .day 15
theorem rule_b2c79f8cedf7_63 (used : Nat) :
    (∃ r : Int, check_b2c79f8cedf7_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b2c79f8cedf7_63 .day 14, check_b2c79f8cedf7_63 .day 15, check_b2c79f8cedf7_63 .day 16, check_b2c79f8cedf7_63 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文
第七十一条　地方性法规解释应当在解释作出后的十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_b2c79f8cedf7_71 := remaining .day 15
theorem rule_b2c79f8cedf7_71 (used : Nat) :
    (∃ r : Int, check_b2c79f8cedf7_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b2c79f8cedf7_71 .day 14, check_b2c79f8cedf7_71 .day 15, check_b2c79f8cedf7_71 .day 16, check_b2c79f8cedf7_71 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文
第二十七条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_89a2459f3a48_27 := reached 20260501
theorem rule_89a2459f3a48_27 (d : Nat) (h : check_89a2459f3a48_27 d) (later : Nat) (le : d ≤ later) :
    check_89a2459f3a48_27 later := reached_later h le
example : ¬ check_89a2459f3a48_27 20260430 ∧ check_89a2459f3a48_27 20260501 := by
  unfold check_89a2459f3a48_27 reached
  decide

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文
第二十二条　单位和个人应当维护城市绿地的整洁、美观、完好，在城市绿地内禁止下列行为：
（一）倾倒、排放有毒有害物质，堆放、焚烧物料；
（二）攀、折、钉、拴树木，采摘花草，践踏地被，丢弃废弃物；
（三）损坏绿化的商业、娱乐活动；
（四）以树承重、就树搭建；
（五）采石取土、建坟；
（六）其他破坏城市绿化及其设施的行为。
禁止行为 · 「单位和个人应当维护城市绿地的整洁、美观、完好，在城市绿地内禁止下列行为：」
-/
def check_6d9a4a2ff15a_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6d9a4a2ff15a_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6d9a4a2ff15a_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6d9a4a2ff15a_22, and_assoc]
example : (check_6d9a4a2ff15a_22 false false false false false false, check_6d9a4a2ff15a_22 false false false false false true, check_6d9a4a2ff15a_22 true false false false false false) =
    (false, true, true) := by decide

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文
第二十九条　任何单位和个人都不得在街道两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施。因建设等特殊需要，在街道两侧和公共场地临时堆放物料，搭建非永久性建筑物、构筑物或者其他设施的，必须征得县（市、区）人民政府市容环境卫生行政主管部门同意后，按照有关规定办理审批手续。
单位和个人经批准在街道两侧和公共场地临时堆放物料，搭建非永久性建筑物、构筑物或者其他设施的，应当保持周围市容环境卫生整洁，并在建设或者活动结束后两日内拆除、清理临时设置的设施和产生的废弃物。
任何单位和个人不得擅自占用城市道路、桥梁、人行天桥、地下通道等公共场所摆摊设点、兜售物品。
日数余量 · 「两日内」
-/
def check_6d9a4a2ff15a_29 := remaining .day 2
theorem rule_6d9a4a2ff15a_29 (used : Nat) :
    (∃ r : Int, check_6d9a4a2ff15a_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_6d9a4a2ff15a_29 .day 1, check_6d9a4a2ff15a_29 .day 2, check_6d9a4a2ff15a_29 .day 3, check_6d9a4a2ff15a_29 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文
第三十四条　公共场所禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢口香糖、果皮、纸屑、烟蒂、饮料瓶罐等废弃物；
（三）在省人民政府划定的城市区域内，露天焚烧秸秆、落叶等产生烟尘污染的物质；
（四）其他影响环境卫生的行为。
禁止行为 · 「公共场所禁止下列影响环境卫生的行为：」
-/
def check_6d9a4a2ff15a_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6d9a4a2ff15a_34 (x1 x2 x3 x4 : Bool) :
    check_6d9a4a2ff15a_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6d9a4a2ff15a_34, and_assoc]
example : (check_6d9a4a2ff15a_34 false false false false, check_6d9a4a2ff15a_34 false false false true, check_6d9a4a2ff15a_34 true false false false) =
    (false, true, true) := by decide

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文
第四十三条　违反本条例第十四条第一款、第二款和第三款的第三项，未在指定的地点分类投放生活垃圾的，由市、县（市、区）人民政府环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_6b16d6615c3e_43 := inBand 5000000 50000000
theorem rule_6b16d6615c3e_43 (fen : Nat) :
    check_6b16d6615c3e_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_6b16d6615c3e_43 4999999, check_6b16d6615c3e_43 5000000, check_6b16d6615c3e_43 50000000, check_6b16d6615c3e_43 50000001) =
    (false, true, true, false) := by decide

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文
第四十四条　城市生活垃圾分类收集、运输、处理单位违反本条例第十六条第二项规定，未按规定实行台账制度的，由市、县（市、区）人民政府环境卫生主管部门责令限期改正；逾期不改正的，处五千元以上五万元以下的罚款。餐厨垃圾的收集、运输、处理未按规定实行联单制度的，由市、县（市、区）人民政府环境卫生主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_6b16d6615c3e_44 := inBand 500000 5000000
theorem rule_6b16d6615c3e_44 (fen : Nat) :
    check_6b16d6615c3e_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6b16d6615c3e_44 499999, check_6b16d6615c3e_44 500000, check_6b16d6615c3e_44 5000000, check_6b16d6615c3e_44 5000001) =
    (false, true, true, false) := by decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文
第三十三条　违反本条例第十七条第二款规定，以拖延、围堵、滞留执法人员等方式拒绝、阻挠监督检查，或者在接受监督检查时弄虚作假或者拒不提供必要资料的，由负有扬尘污染防治监督管理职责的行政主管部门按照职责分工责令改正，处五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员，处五千元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_7915c59f7f4d_33 := inBand 5000000 20000000
theorem rule_7915c59f7f4d_33 (fen : Nat) :
    check_7915c59f7f4d_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7915c59f7f4d_33 4999999, check_7915c59f7f4d_33 5000000, check_7915c59f7f4d_33 20000000, check_7915c59f7f4d_33 20000001) =
    (false, true, true, false) := by decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文
第三十四条　违反本条例第二十二条第一项至第五项、第七项至第九项规定，施工单位未按照要求采取有效扬尘污染防治措施的，由县级以上人民政府住房和城乡建设、生态环境、城市管理和综合执法等行政主管部门按照职责分工责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
违反本条例第二十二条第六项规定，施工单位未安装视频监控设备、颗粒物在线监测系统的，由县级以上人民政府住房和城乡建设、生态环境、城市管理和综合执法等行政主管部门按照职责分工责令改正，处五万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7915c59f7f4d_34 := inBand 1000000 10000000
theorem rule_7915c59f7f4d_34 (fen : Nat) :
    check_7915c59f7f4d_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7915c59f7f4d_34 999999, check_7915c59f7f4d_34 1000000, check_7915c59f7f4d_34 10000000, check_7915c59f7f4d_34 10000001) =
    (false, true, true, false) := by decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文
第三十五条　违反本条例第二十三条规定，道路和管线铺设施工单位未按照要求采取有效扬尘污染防治措施的，由县级以上人民政府住房和城乡建设、城市管理和综合执法、交通运输、水等行政主管部门按照职责分工责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7915c59f7f4d_35 := inBand 1000000 10000000
theorem rule_7915c59f7f4d_35 (fen : Nat) :
    check_7915c59f7f4d_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7915c59f7f4d_35 999999, check_7915c59f7f4d_35 1000000, check_7915c59f7f4d_35 10000000, check_7915c59f7f4d_35 10000001) =
    (false, true, true, false) := by decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文
第三十六条　违反本条例第二十四条、第二十五条规定，有关经营管理者未按照要求采取扬尘污染防治措施的，由县级以上人民政府生态环境、城市管理和综合执法、交通运输等行政主管部门按照职责分工责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7915c59f7f4d_36 := inBand 1000000 10000000
theorem rule_7915c59f7f4d_36 (fen : Nat) :
    check_7915c59f7f4d_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7915c59f7f4d_36 999999, check_7915c59f7f4d_36 1000000, check_7915c59f7f4d_36 10000000, check_7915c59f7f4d_36 10000001) =
    (false, true, true, false) := by decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文
第三十七条　违反本条例第二十六条规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭运输、未配备卫星定位装置或者未按照规定时间、路线行驶的，由县级以上人民政府确定的监督管理部门责令改正，处五千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7915c59f7f4d_37 := inBand 500000 2000000
theorem rule_7915c59f7f4d_37 (fen : Nat) :
    check_7915c59f7f4d_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7915c59f7f4d_37 499999, check_7915c59f7f4d_37 500000, check_7915c59f7f4d_37 2000000, check_7915c59f7f4d_37 2000001) =
    (false, true, true, false) := by decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文
第三十八条　违反本条例第二十八条规定，绿化工程作业单位未按照要求采取扬尘污染防治措施的，由县级以上人民政府城市管理和综合执法等行政主管部门按照职责分工责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7915c59f7f4d_38 := inBand 1000000 10000000
theorem rule_7915c59f7f4d_38 (fen : Nat) :
    check_7915c59f7f4d_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7915c59f7f4d_38 999999, check_7915c59f7f4d_38 1000000, check_7915c59f7f4d_38 10000000, check_7915c59f7f4d_38 10000001) =
    (false, true, true, false) := by decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文
第三十九条　违反本条例第二十九条第一款规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由县级以上人民政府住房和城乡建设等行政主管部门按照职责分工责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7915c59f7f4d_39 := inBand 1000000 10000000
theorem rule_7915c59f7f4d_39 (fen : Nat) :
    check_7915c59f7f4d_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7915c59f7f4d_39 999999, check_7915c59f7f4d_39 1000000, check_7915c59f7f4d_39 10000000, check_7915c59f7f4d_39 10000001) =
    (false, true, true, false) := by decide

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文
第四十四条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_72aa8655c830_44 := reached 20200101
theorem rule_72aa8655c830_44 (d : Nat) (h : check_72aa8655c830_44 d) (later : Nat) (le : d ≤ later) :
    check_72aa8655c830_44 later := reached_later h le
example : ¬ check_72aa8655c830_44 20191231 ∧ check_72aa8655c830_44 20200101 := by
  unfold check_72aa8655c830_44 reached
  decide

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文
第三十二条　违反本条例第二十九条第（九）项规定，在禁止区域内使用遥控飞机、电子遥控船和升放风筝的，由城市管理和综合执法行政主管部门责令停止违法行为，拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_ee056cda4e03_32 := inBand 5000 50000
theorem rule_ee056cda4e03_32 (fen : Nat) :
    check_ee056cda4e03_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_ee056cda4e03_32 4999, check_ee056cda4e03_32 5000, check_ee056cda4e03_32 50000, check_ee056cda4e03_32 50001) =
    (false, true, true, false) := by decide

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文
第三十三条　违反本条例第二十九条第（十）项规定，在七星岩景区范围内游泳；在水体及其沿岸清洗衣物或者其他物品的，由城市管理和综合执法行政主管部门责令停止违法行为，拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_ee056cda4e03_33 := inBand 5000 50000
theorem rule_ee056cda4e03_33 (fen : Nat) :
    check_ee056cda4e03_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_ee056cda4e03_33 4999, check_ee056cda4e03_33 5000, check_ee056cda4e03_33 50000, check_ee056cda4e03_33 50001) =
    (false, true, true, false) := by decide

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文
第三十六条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_ee056cda4e03_36 := reached 20210101
theorem rule_ee056cda4e03_36 (d : Nat) (h : check_ee056cda4e03_36 d) (later : Nat) (le : d ≤ later) :
    check_ee056cda4e03_36 later := reached_later h le
example : ¬ check_ee056cda4e03_36 20201231 ∧ check_ee056cda4e03_36 20210101 := by
  unfold check_ee056cda4e03_36 reached
  decide

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文
第四十九条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_05738ec084b0_49 := reached 20251201
theorem rule_05738ec084b0_49 (d : Nat) (h : check_05738ec084b0_49 d) (later : Nat) (le : d ≤ later) :
    check_05738ec084b0_49 later := reached_later h le
example : ¬ check_05738ec084b0_49 20251130 ∧ check_05738ec084b0_49 20251201 := by
  unfold check_05738ec084b0_49 reached
  decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第十一条　市、县（市、区）燃气主管部门应当建立举报和投诉制度，公开举报和投诉电话、信箱或者电子邮件地址，受理有关燃气安全、经营和服务的举报和投诉，并自收到举报或者投诉之日起十五日内予以处理。
任何单位和个人发现燃气安全隐患应当及时向市、县（市、区）燃气主管部门报告，经查实并有效避免事故发生的，按规定给予奖励。
日数余量 · 「自收到举报或者投诉之日起十五日内」
-/
def check_bffdb70d1a41_11 := remaining .day 15
theorem rule_bffdb70d1a41_11 (used : Nat) :
    (∃ r : Int, check_bffdb70d1a41_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bffdb70d1a41_11 .day 14, check_bffdb70d1a41_11 .day 15, check_bffdb70d1a41_11 .day 16, check_bffdb70d1a41_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第十七条　燃气工程项目竣工后，建设单位应当依法组织竣工验收。未经验收或者验收不合格的，不得交付使用。
建设单位应当在燃气工程项目竣工验收合格之日起十五日内，按照有关规定向燃气主管部门备案。
燃气工程项目竣工验收后，建设单位应当按照档案管理规定，收集、整理燃气工程文件资料，及时向城建档案管理机构和有关部门移交。
管道燃气工程的保修期限不得低于两年，自该工程验收合格之日起计算。
日数余量 · 「十五日内」
-/
def check_bffdb70d1a41_17 := remaining .day 15
theorem rule_bffdb70d1a41_17 (used : Nat) :
    (∃ r : Int, check_bffdb70d1a41_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bffdb70d1a41_17 .day 14, check_bffdb70d1a41_17 .day 15, check_bffdb70d1a41_17 .day 16, check_bffdb70d1a41_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第十八条　从事燃气经营活动的企业应当依法向燃气主管部门申请燃气经营许可，并在许可事项规定的范围内经营，不得以合作、挂靠等名义委托其他单位和个人开展经营活动。
燃气主管部门应当自受理申请之日起十二个工作日内完成审查，经审查符合条件的，颁发燃气经营许可证。十二个工作日内不能作出许可决定的，经部门负责人批准，可以延长十个工作日，并应当将延长期限及理由告知申请人。不符合条件的，书面通知申请人并说明理由。
工作日数余量 · 「自受理申请之日起十二个工作日内」
-/
def check_bffdb70d1a41_18 := remaining .workday 12
theorem rule_bffdb70d1a41_18 (used : Nat) :
    (∃ r : Int, check_bffdb70d1a41_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 12 :=
  remaining_iff .workday 12 used
example : (check_bffdb70d1a41_18 .workday 11, check_bffdb70d1a41_18 .workday 12, check_bffdb70d1a41_18 .workday 13, check_bffdb70d1a41_18 .day 12) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第二十七条　首次向用户供气前，燃气经营企业应当对其进行安全检查，用户应当配合。有下列情形之一的，燃气经营企业不得供气，并在十五日内报告所在县（市、区）燃气主管部门：
（一）燃气储存或者用气场所的通风、排烟等不符合安全用气条件的；
（二）家用燃气器具、商用燃气燃烧器具、燃气用具连接用软管、燃气紧急切断阀等强制性产品认证目录内的燃气燃烧器具及其安全附件未取得强制性产品认证或者未正确加施强制性产品认证标志的；
（三）法律、法规或者国家有关标准规范规定的其他存在安全隐患情形的。
任一情形 · 「有下列情形之一的，燃气经营企业不得供气，并在十五日内报告所在县（市、区）燃气主管部门：」
-/
def check_bffdb70d1a41_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bffdb70d1a41_27 (x1 x2 x3 : Bool) :
    check_bffdb70d1a41_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bffdb70d1a41_27, and_assoc]
example : (check_bffdb70d1a41_27 false false false, check_bffdb70d1a41_27 false false true, check_bffdb70d1a41_27 true false false) =
    (false, true, true) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第四十九条　违反本条例第二十三条规定，燃气经营企业未实行实名制销售或者未建立用户档案的，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_bffdb70d1a41_49 := inBand 1000000 10000000
theorem rule_bffdb70d1a41_49 (fen : Nat) :
    check_bffdb70d1a41_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bffdb70d1a41_49 999999, check_bffdb70d1a41_49 1000000, check_bffdb70d1a41_49 10000000, check_bffdb70d1a41_49 10000001) =
    (false, true, true, false) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第五十条　违反本条例第三十二条第（十一）项规定，燃气经营企业向地下或者半地下建筑物、高层建筑用户供应瓶装燃气的，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_bffdb70d1a41_50 := inBand 1000000 10000000
theorem rule_bffdb70d1a41_50 (fen : Nat) :
    check_bffdb70d1a41_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bffdb70d1a41_50 999999, check_bffdb70d1a41_50 1000000, check_bffdb70d1a41_50 10000000, check_bffdb70d1a41_50 10000001) =
    (false, true, true, false) := by decide

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文
第五十一条　违反本条例第三十五条第一款第（一）项规定，使用燃气的餐饮经营单位违规使用气液双相瓶装燃气或者违规使用瓶组供气的，由燃气主管部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_bffdb70d1a41_51 := inBand 1000000 10000000
theorem rule_bffdb70d1a41_51 (fen : Nat) :
    check_bffdb70d1a41_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bffdb70d1a41_51 999999, check_bffdb70d1a41_51 1000000, check_bffdb70d1a41_51 10000000, check_bffdb70d1a41_51 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
