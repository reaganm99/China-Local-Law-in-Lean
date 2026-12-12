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

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文
第三十四条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_fa5052356a3c_34 := reached 20251201
theorem rule_fa5052356a3c_34 (d : Nat) (h : check_fa5052356a3c_34 d) (later : Nat) (le : d ≤ later) :
    check_fa5052356a3c_34 later := reached_later h le
example : ¬ check_fa5052356a3c_34 20251130 ∧ check_fa5052356a3c_34 20251201 := by
  unfold check_fa5052356a3c_34 reached
  decide

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文
第七十六条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_a06ed38236a5_76 := reached 20240301
theorem rule_a06ed38236a5_76 (d : Nat) (h : check_a06ed38236a5_76 d) (later : Nat) (le : d ≤ later) :
    check_a06ed38236a5_76 later := reached_later h le
example : ¬ check_a06ed38236a5_76 20240229 ∧ check_a06ed38236a5_76 20240301 := by
  unfold check_a06ed38236a5_76 reached
  decide

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文
第六十五条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_a6bfe7439702_65 := reached 20260501
theorem rule_a6bfe7439702_65 (d : Nat) (h : check_a6bfe7439702_65 d) (later : Nat) (le : d ≤ later) :
    check_a6bfe7439702_65 later := reached_later h le
example : ¬ check_a6bfe7439702_65 20260430 ∧ check_a6bfe7439702_65 20260501 := by
  unfold check_a6bfe7439702_65 reached
  decide

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文
第六十二条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_9233738b5baf_62 := reached 20240701
theorem rule_9233738b5baf_62 (d : Nat) (h : check_9233738b5baf_62 d) (later : Nat) (le : d ≤ later) :
    check_9233738b5baf_62 later := reached_later h le
example : ¬ check_9233738b5baf_62 20240630 ∧ check_9233738b5baf_62 20240701 := by
  unfold check_9233738b5baf_62 reached
  decide

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文
第四十一条　负有人口与计划生育工作职责的政府部门有下列情形之一的，由其上级机关责令限期改正：
（一）不督促落实本条例规定的奖励、假期、优待政策的；
（二）不履行对托育机构的监督管理职责的；
（三）不履行保障女性就业合法权益职责的；
（四）其他不履行或者不正确履行人口与计划生育工作职责的情形。
任一情形 · 「负有人口与计划生育工作职责的政府部门有下列情形之一的，由其上级机关责令限期改正：」
-/
def check_5640cfd8d364_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5640cfd8d364_41 (x1 x2 x3 x4 : Bool) :
    check_5640cfd8d364_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5640cfd8d364_41, and_assoc]
example : (check_5640cfd8d364_41 false false false false, check_5640cfd8d364_41 false false false true, check_5640cfd8d364_41 true false false false) =
    (false, true, true) := by decide

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文
第三十五条　根据专题询问的议题，市人民政府及其有关部门、市监察委员会、市高级人民法院、市人民检察院的负责人应当到会，听取意见，回答询问。
有关机关负责人现场不能答复或者多数常务委员会组成人员不满意的，应当说明情况并在专题询问后七日内书面答复。
日数余量 · 「七日内」
-/
def check_69b9fa6a7fff_35 := remaining .day 7
theorem rule_69b9fa6a7fff_35 (used : Nat) :
    (∃ r : Int, check_69b9fa6a7fff_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_69b9fa6a7fff_35 .day 6, check_69b9fa6a7fff_35 .day 7, check_69b9fa6a7fff_35 .day 8, check_69b9fa6a7fff_35 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文
第二十九条　财政经济委员会经初步审查，对发展规划草案、本年度计划执行情况和下年度计划草案初步方案、本年度预算执行情况和下年度市级预算草案初步方案分别提出初步审查意见，交市人民政府有关部门研究处理。
市人民政府有关部门应当自收到财政经济委员会的初步审查意见后十五日内，将研究处理情况书面反馈财政经济委员会。
常务委员会将财政经济委员会提出的初步审查意见和市人民政府有关部门反馈的处理情况报告印发市人民代表大会代表。
市人民代表大会会议召开前，财政经济工作机构（预算工作委员会）可以召开会议，听取市人民政府有关部门对初步审查意见的研究处理情况及发展规划、计划、预算草案变化情况的汇报。
日数余量 · 「十五日内」
-/
def check_c1a93b6a9d2c_29 := remaining .day 15
theorem rule_c1a93b6a9d2c_29 (used : Nat) :
    (∃ r : Int, check_c1a93b6a9d2c_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c1a93b6a9d2c_29 .day 14, check_c1a93b6a9d2c_29 .day 15, check_c1a93b6a9d2c_29 .day 16, check_c1a93b6a9d2c_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文
第四十六条　财政经济委员会提出预算调整初步方案的初步审查意见，交市财政部门研究处理。
市财政部门应当自收到财政经济委员会的初步审查意见后十日内，将研究处理情况书面反馈财政经济委员会。
常务委员会将财政经济委员会提出的初步审查意见和市财政部门反馈的处理情况报告印发市人民代表大会代表。
日数余量 · 「十日内」
-/
def check_c1a93b6a9d2c_46 := remaining .day 10
theorem rule_c1a93b6a9d2c_46 (used : Nat) :
    (∃ r : Int, check_c1a93b6a9d2c_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c1a93b6a9d2c_46 .day 9, check_c1a93b6a9d2c_46 .day 10, check_c1a93b6a9d2c_46 .day 11, check_c1a93b6a9d2c_46 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文
第五十四条　财政经济委员会提出市级决算草案的初步审查意见，交市财政部门研究处理。
市财政部门应当自收到财政经济委员会的初步审查意见后十日内，将研究处理情况书面反馈财政经济委员会。
常务委员会将财政经济委员会提出的初步审查意见和市财政部门反馈的处理情况报告印发市人民代表大会代表。
日数余量 · 「十日内」
-/
def check_c1a93b6a9d2c_54 := remaining .day 10
theorem rule_c1a93b6a9d2c_54 (used : Nat) :
    (∃ r : Int, check_c1a93b6a9d2c_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c1a93b6a9d2c_54 .day 9, check_c1a93b6a9d2c_54 .day 10, check_c1a93b6a9d2c_54 .day 11, check_c1a93b6a9d2c_54 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文
第七十五条　常务委员会加强对预算执行和其他财政收支审计工作情况、审计查出问题整改情况的监督，在听取和审议审计工作报告后的六个月内，听取和审议市人民政府关于审计查出问题整改情况的报告。
常务委员会认为必要时，可以对审计工作报告、审计查出问题整改情况报告作出决议；市人民政府应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
市人民政府应当在常务委员会听取和审议审计工作报告后的二十日内，向常务委员会提交重点整改部门、单位清单。
日数余量 · 「二十日内」
-/
def check_c1a93b6a9d2c_75 := remaining .day 20
theorem rule_c1a93b6a9d2c_75 (used : Nat) :
    (∃ r : Int, check_c1a93b6a9d2c_75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_c1a93b6a9d2c_75 .day 19, check_c1a93b6a9d2c_75 .day 20, check_c1a93b6a9d2c_75 .day 21, check_c1a93b6a9d2c_75 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文
第四十四条　城市新建民用建筑，违反本条例第十六条第一款规定，不修建防空地下室的，由人民防空主管部门给予警告、责令限期修建，可以按下列规定并处罚款：
（一）应建未建面积不到500平方米的，处3万元以下罚款；
（二）应建未建面积在500平方米以上不到1000平方米的，处3万元以上5万元以下罚款；
（三）应建未建面积在1000平方米以上的，处5万元以上10万元以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_233cc09763ac_44 := inBand 3000000 5000000
theorem rule_233cc09763ac_44 (fen : Nat) :
    check_233cc09763ac_44 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_233cc09763ac_44 2999999, check_233cc09763ac_44 3000000, check_233cc09763ac_44 5000000, check_233cc09763ac_44 5000001) =
    (false, true, true, false) := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文
第四十五条　有下列行为之一的，由人民防空主管部门给予警告，责令限期改正，可以对个人并处5000元以下罚款，对单位并处1万元以上5万元以下罚款；造成损失的，应当依法赔偿损失：
（一）违反本条例第十八条第一款规定，不按照国家规定的防护标准和质量标准修建人民防空工程的；
（二）违反本条例第二十二条第二款、第三款规定，改变人民防空工程主体结构、拆除人民防空工程设备设施或者采用其他方法危害人民防空工程安全和防空效能的；
（三）违反本条例第二十三条规定，向人民防空工程内排入废水、废气或者倾倒废弃物的；
（四）违反本条例第二十四条第一款规定，擅自拆除公用的人民防空工程和专用配套工程，拒不补建或者补偿的；
（五）违反本条例第二十七条第一款规定，阻挠安装人民防空通信、警报设施，拒不改正的；
（六）违反本条例第二十七条第二款、第二十九条第二款规定，占用人民防空通信专用频率，使用与人民防空警报相同的音响信号或者擅自拆除人民防空通信、警报设施的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_233cc09763ac_45 := inBand 1000000 5000000
theorem rule_233cc09763ac_45 (fen : Nat) :
    check_233cc09763ac_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_233cc09763ac_45 999999, check_233cc09763ac_45 1000000, check_233cc09763ac_45 5000000, check_233cc09763ac_45 5000001) =
    (false, true, true, false) := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文
第四十七条　违反本条例第二十二条第一款规定，平时利用人民防空工程，未经所在地区、县人民防空主管部门批准或者未按规定使用的，由人民防空主管部门责令限期改正；危害人民防空工程安全和防空效能的，可以对个人并处5000元以下罚款，对单位并处1万元以上5万元以下罚款；造成损失的，应当依法赔偿损失。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_233cc09763ac_47 := inBand 1000000 5000000
theorem rule_233cc09763ac_47 (fen : Nat) :
    check_233cc09763ac_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_233cc09763ac_47 999999, check_233cc09763ac_47 1000000, check_233cc09763ac_47 5000000, check_233cc09763ac_47 5000001) =
    (false, true, true, false) := by decide

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文
第十三条　政府有关部门应当采取下列措施简化经营主体注册登记手续，法律、行政法规另有规定的除外：
（一）申请设立登记或者变更登记事项，申请人承诺所提交的章程、协议、决议和住所使用证明等材料真实、合法、有效的，市场监督管理部门对提交的材料实行形式审查；
（二）对申请设立一般经营项目，提交材料齐全的，应当即时办结，并一次性向申请人提供开展生产经营活动所需的营业执照、公章和票据；不能即时办结的，应当在一个工作日内办结；
（三）允许多个经营主体使用同一地址作为登记住所；
（四）推行企业住所标准化登记，以跨部门数据互联互通方式对申请人自主申报的住所信息进行智能匹配校验，校验通过的，申请人无需提交书面的住所证明材料；
（五）允许在登记住所以外的场所开展生产经营活动，但应当由经营主体通过企业信用信息系统自行公示实际生产经营场所的地址或者联系方式；
（六）设立分支机构的，可以申请在其营业执照上注明分支机构住所，不再单独申请营业执照。
简化注册登记手续的具体办法，由市市场监督管理部门制定，并向社会公布。
在中国（北京）自由贸易试验区试点商事主体登记确认制改革，最大限度尊重经营主体自主经营权。
工作日数余量 · 「一个工作日内」
-/
def check_00d0640f5c72_13 := remaining .workday 1
theorem rule_00d0640f5c72_13 (used : Nat) :
    (∃ r : Int, check_00d0640f5c72_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_00d0640f5c72_13 .workday 0, check_00d0640f5c72_13 .workday 1, check_00d0640f5c72_13 .workday 2, check_00d0640f5c72_13 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文
第二十八条　有下列情形之一的，市场监督管理部门应当为企业办理注销登记：
（一）领取营业执照后未开展生产经营活动或者无债权债务，在国家企业信用信息系统发布拟注销公告满二十日，且无异议的；
（二）破产管理人依据人民法院终结破产程序裁定文书提出申请的；
（三）被吊销营业执照三年以上的公司，其股东书面承诺承担未清偿债务的。
任一情形 · 「有下列情形之一的，市场监督管理部门应当为企业办理注销登记：」
-/
def check_00d0640f5c72_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_00d0640f5c72_28 (x1 x2 x3 : Bool) :
    check_00d0640f5c72_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_00d0640f5c72_28, and_assoc]
example : (check_00d0640f5c72_28 false false false, check_00d0640f5c72_28 false false true, check_00d0640f5c72_28 true false false) =
    (false, true, true) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第六十三条　违反本条例第十三条第一款第（一）项规定，出租住房存在建筑安全隐患的，由住房和城乡建设或者房屋主管部门责令限期改正或者恢复原状，对个人可处二千元以上一万元以下罚款，对单位可处二万元以上十万元以下罚款；逾期不改的，改正前停止出租，对个人处一万元以上五万元以下罚款，对单位处十万元以上五十万元以下罚款。
违反本条例第十三条第一款第（一）项规定，出租住房存在治安隐患的，由公安机关责令限期改正，可处三千元以上三万元以下罚款。
违反本条例第十三条第一款第（三）项至第（五）项规定，未按照规定出租住房的，由住房所在地的街道办事处、乡镇人民政府责令限期改正或者恢复原状，对个人可处二千元以上一万元以下罚款，对单位可处二万元以上十万元以下罚款；逾期不改的，改正前停止出租，对个人处一万元以上五万元以下罚款，对单位处十万元以上五十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_22d355d9b812_63 := inBand 300000 3000000
theorem rule_22d355d9b812_63 (fen : Nat) :
    check_22d355d9b812_63 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_22d355d9b812_63 299999, check_22d355d9b812_63 300000, check_22d355d9b812_63 3000000, check_22d355d9b812_63 3000001) =
    (false, true, true, false) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第六十四条　违反本条例第二十三条第一款规定，集中出租住房不符合治安管理规定的，由公安机关责令限期改正，可处一万元以上五万元以下罚款；逾期不改的，处五万元以上三十万元以下罚款，改正前停止出租；造成严重后果的，由公安机关处三十万元以上五十万元以下罚款，对从事住房租赁业务的企业，由住房和城乡建设或者房屋主管部门责令停业整顿。
违反本条例第二十三条第二款规定，单位承租住房供本单位职工居住未履行安全管理责任的，由公安机关责令限期改正，可处一万元以上十万元以下罚款；造成严重后果的，处十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_22d355d9b812_64 := inBand 1000000 5000000
theorem rule_22d355d9b812_64 (fen : Nat) :
    check_22d355d9b812_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_22d355d9b812_64 999999, check_22d355d9b812_64 1000000, check_22d355d9b812_64 5000000, check_22d355d9b812_64 5000001) =
    (false, true, true, false) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第六十五条　违反本条例第二十四条第二款规定出租短租住房的，由公安机关责令停止出租，对个人可处二千元以上一万元以下罚款，对单位可处二万元以上十万元以下罚款；逾期不改的，对个人处一万元以上五万元以下罚款，对单位处十万元以上五十万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_22d355d9b812_65 := inBand 200000 1000000
theorem rule_22d355d9b812_65 (fen : Nat) :
    check_22d355d9b812_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_22d355d9b812_65 199999, check_22d355d9b812_65 200000, check_22d355d9b812_65 1000000, check_22d355d9b812_65 1000001) =
    (false, true, true, false) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第六十六条　违反本条例第二十六条第二款规定，未经设立登记从事经营活动的，由区市场监督管理部门责令改正，没收违法所得；拒不改正的，处一万元以上十万元以下罚款；情节严重的，依法责令关闭停业，并处十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_22d355d9b812_66 := inBand 1000000 10000000
theorem rule_22d355d9b812_66 (fen : Nat) :
    check_22d355d9b812_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_22d355d9b812_66 999999, check_22d355d9b812_66 1000000, check_22d355d9b812_66 10000000, check_22d355d9b812_66 10000001) =
    (false, true, true, false) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第六十七条　住房租赁企业、房地产经纪机构违反本条例规定，有下列行为之一的，由住房和城乡建设或者房屋主管部门责令限期改正，可处一万元以上二万元以下罚款；逾期不改的，处二万元以上十万元以下罚款：
（一）未按照本条例第二十七条、第四十条规定备案的；
（二）不符合本条例第二十九条规定，不具备与经营规模相适应的自有资金、专业人员或者管理能力，或者未建立健全、组织落实内部管理制度的；
（三）未遵守本条例第三十条第二款、第四十一条第二款相关公示要求的；
（四）未按照本条例第三十一条第一款、第四十二条第一款规定实名从业的；
（五）未按照本条例第三十四条、第四十五条规定编制房屋状况说明书，或者未向意向承租人书面告知的；
（六）违反本条例第四十六条第二款规定再次收取佣金的。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_22d355d9b812_67 := inBand 1000000 2000000
theorem rule_22d355d9b812_67 (fen : Nat) :
    check_22d355d9b812_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_22d355d9b812_67 999999, check_22d355d9b812_67 1000000, check_22d355d9b812_67 2000000, check_22d355d9b812_67 2000001) =
    (false, true, true, false) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第六十八条　住房租赁企业对租赁住房进行装修装饰违反本条例第三十二条规定，经具备资质的检测机构检测，室内空气质量不符合室内空气质量标准的，由住房和城乡建设或者房屋主管部门责令限期改正，可处一万元以上五万元以下罚款；逾期不改的，处五万元以上三十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_22d355d9b812_68 := inBand 1000000 5000000
theorem rule_22d355d9b812_68 (fen : Nat) :
    check_22d355d9b812_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_22d355d9b812_68 999999, check_22d355d9b812_68 1000000, check_22d355d9b812_68 5000000, check_22d355d9b812_68 5000001) =
    (false, true, true, false) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第六十九条　住房租赁企业、以自有住房从事住房租赁业务的企业、房地产经纪机构违反本条例规定，有下列行为之一的，由住房和城乡建设或者房屋主管部门责令限期改正，可处一万元以上五万元以下罚款，并可对相关责任人员处五千元以上一万元以下罚款；逾期不改的，处五万元以上三十万元以下罚款，并可对相关责任人员处一万元以上三万元以下罚款：
（一）违反本条例第十三条第二款规定，住房租赁企业将违法建设或者其他依法不得出租的房屋出租的；
（二）发布房源信息、推荐房源不符合本条例第三十三条、第四十四条第二款规定的；
（三）未按照本条例第三十五条、第四十七条规定提交登记备案的；
（四）未按照本条例第三十六条规定履行押金托管、租金监管，或者未按期退还剩余押金、租金的；
（五）违反本条例第三十七条第一款第（一）项、第（二）项以及第四十八条第一款第（一）项至第（三）项相关禁止规定的。
住房租赁企业从业人员、房地产经纪机构经纪人员违反本条例第三十七条第二款、第四十八条第二款相关禁止规定的，由住房和城乡建设或者房屋主管部门责令限期改正，可处以一万元罚款；逾期不改的，责令停止从业。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_22d355d9b812_69 := inBand 1000000 5000000
theorem rule_22d355d9b812_69 (fen : Nat) :
    check_22d355d9b812_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_22d355d9b812_69 999999, check_22d355d9b812_69 1000000, check_22d355d9b812_69 5000000, check_22d355d9b812_69 5000001) =
    (false, true, true, false) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第七十条　互联网信息平台违反本条例规定，有下列行为之一的，由住房和城乡建设或者房屋主管部门给予警告，责令限期改正；逾期不改的，处二万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款，网信部门应当按照住房和城乡建设或者房屋主管部门的意见对其采取暂停相关业务、停业整顿等措施：
（一）违反本条例第四十九条规定，未进行核验、登记，或者未按照规定建立、留存登记档案的；
（二）未按照本条例第五十条规定进行信息审查的；
（三）未按照本条例第五十一条、第五十二条规定采取必要措施的；
（四）未按照本条例第五十三条第一款规定报送发布房源信息相关记录的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_22d355d9b812_70 := inBand 2000000 10000000
theorem rule_22d355d9b812_70 (fen : Nat) :
    check_22d355d9b812_70 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_22d355d9b812_70 1999999, check_22d355d9b812_70 2000000, check_22d355d9b812_70 10000000, check_22d355d9b812_70 10000001) =
    (false, true, true, false) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第七十二条　违反本条例第五十六条规定将租赁住房用于销售、变相销售或者用于出租短租住房的，由住房和城乡建设或者房屋主管部门责令限期改正，处十万元以上五十万元以下罚款；逾期不改的，处五十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_22d355d9b812_72 := inBand 10000000 50000000
theorem rule_22d355d9b812_72 (fen : Nat) :
    check_22d355d9b812_72 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_22d355d9b812_72 9999999, check_22d355d9b812_72 10000000, check_22d355d9b812_72 50000000, check_22d355d9b812_72 50000001) =
    (false, true, true, false) := by decide

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文
第五十二条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_6c2c6488da41_52 := reached 20201201
theorem rule_6c2c6488da41_52 (d : Nat) (h : check_6c2c6488da41_52 d) (later : Nat) (le : d ≤ later) :
    check_6c2c6488da41_52 later := reached_later h le
example : ¬ check_6c2c6488da41_52 20201130 ∧ check_6c2c6488da41_52 20201201 := by
  unfold check_6c2c6488da41_52 reached
  decide

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文
第四十五条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_832c2986d018_45 := reached 20200101
theorem rule_832c2986d018_45 (d : Nat) (h : check_832c2986d018_45 d) (later : Nat) (le : d ≤ later) :
    check_832c2986d018_45 later := reached_later h le
example : ¬ check_832c2986d018_45 20191231 ∧ check_832c2986d018_45 20200101 := by
  unfold check_832c2986d018_45 reached
  decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文
第十六条　机关、单位应当建立健全国家秘密载体全流程管理制度，按照国家规定制作、收发、传递、使用、复制、保存、清退、维修、销毁国家秘密载体，任何组织和个人不得有下列行为：
（一）使用非涉密信息设备制作、复制国家秘密载体；
（二）委托非国家秘密载体印制资格资质单位制作、复制国家秘密载体；
（三）通过普通邮政、快递等无保密措施的渠道传递国家秘密载体；
（四）在不符合国家保密要求的场所、设施、设备中存放国家秘密载体；
（五）违反规定携带国家秘密载体外出；
（六）赠予、出售、转让、丢弃国家秘密载体；
（七）国家规定禁止的其他行为。
禁止行为 · 「机关、单位应当建立健全国家秘密载体全流程管理制度，按照国家规定制作、收发、传递、使用、复制、保存、清退、维修、销毁国家秘密载体，任何组织和个人不得有下列行为：」
-/
def check_b82d056c48b1_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b82d056c48b1_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b82d056c48b1_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b82d056c48b1_16, and_assoc]
example : (check_b82d056c48b1_16 false false false false false false false, check_b82d056c48b1_16 false false false false false false true, check_b82d056c48b1_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文
第二十一条　机关、单位应当依法确定涉密人员及其涉密等级，实行分类管理，并将涉密人员名单报保密行政管理部门和出入境管理部门备案。确定为涉密人员的，应当符合下列条件：
（一）具有中华人民共和国国籍，无国（境）外永久居留权、长期居留许可；
（二）拥护中华人民共和国宪法，拥护中国共产党领导；
（三）具有涉密岗位要求的业务素质和能力；
（四）无刑事犯罪记录，无吸毒、赌博等违法行为；
（五）无被开除公职记录；
（六）无因严重违反保密规定被调离涉密岗位记录；
（七）国家规定的其他条件。
全部条件 · 「确定为涉密人员的，应当符合下列条件：」
-/
def check_b82d056c48b1_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_b82d056c48b1_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b82d056c48b1_21 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_b82d056c48b1_21, and_assoc]
example : (check_b82d056c48b1_21 true true true true true true true, check_b82d056c48b1_21 true true true true true true false, check_b82d056c48b1_21 false true true true true true true) =
    (true, false, false) := by decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文
第三十七条　机关、单位及其工作人员有下列情形之一的，保密行政管理部门应当责令改正，进行通报批评，并建议有关机关、单位对相关责任人员给予处分：
（一）未落实保密工作责任制，存在重大泄密隐患；
（二）委托无保密资格资质、不具备保密条件或者未经保密审查的单位从事涉密业务；
（三）涉密信息系统未按照规定进行检测评估和审查而投入使用；
（四）逃避、妨碍保密检查或者泄密案件查处；
（五）发生泄密事件未按照规定报告或者未采取补救措施；
（六）国家规定的其他情形。
任一情形 · 「机关、单位及其工作人员有下列情形之一的，保密行政管理部门应当责令改正，进行通报批评，并建议有关机关、单位对相关责任人员给予处分：」
-/
def check_b82d056c48b1_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b82d056c48b1_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b82d056c48b1_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b82d056c48b1_37, and_assoc]
example : (check_b82d056c48b1_37 false false false false false false, check_b82d056c48b1_37 false false false false false true, check_b82d056c48b1_37 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文
第三十九条　涉密人员违反保密法律法规，有下列情形之一的，依法给予处分并调离涉密岗位：
（一）在保密审查中隐瞒犯罪记录等重要情况；
（二）未按照规定报告应当报告事项；
（三）违反规定兼职或者就业；
（四）违反规定出国（境）；
（五）国家规定的其他情形。
任一情形 · 「涉密人员违反保密法律法规，有下列情形之一的，依法给予处分并调离涉密岗位：」
-/
def check_b82d056c48b1_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b82d056c48b1_39 (x1 x2 x3 x4 x5 : Bool) :
    check_b82d056c48b1_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b82d056c48b1_39, and_assoc]
example : (check_b82d056c48b1_39 false false false false false, check_b82d056c48b1_39 false false false false true, check_b82d056c48b1_39 true false false false false) =
    (false, true, true) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第三十五条　人民政府信访工作机构以外的政府工作部门收到信访请求，应当登记，并自收到信访请求之日起15日内分别按下列方式处理：
（一）信访人直接向其提出的信访请求，按照本部门法定职责范围和本条例第二十三条第二款规定作出受理或者不予受理的决定，并书面告知信访人；属于下级工作部门职责范围内的，转送下级工作部门，同时告知信访人；
（二）上级工作部门转送、交办的信访请求，属于本部门法定职责范围的，应当受理，并书面告知信访人，按要求报告上级工作部门；不属于本部门职责范围内的，应当自收到该信访请求之日起5个工作日内向转送、交办工作部门提出异议，并交还相关材料。
日数余量 · 「自收到信访请求之日起15日内」
-/
def check_dc11849470fc_35 := remaining .day 15
theorem rule_dc11849470fc_35 (used : Nat) :
    (∃ r : Int, check_dc11849470fc_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_dc11849470fc_35 .day 14, check_dc11849470fc_35 .day 15, check_dc11849470fc_35 .day 16, check_dc11849470fc_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第三十七条　有下列情形之一的，信访人向受理、办理机关的上级机关再提出同一信访请求的，该上级机关不予受理：
（一）信访请求正在审查期间的；
（二）信访事项已经受理或者正在办理的；
（三）信访事项的办理、复查意见作出后，信访人无正当理由未在规定期限内提出复查、复核申请的。
任一情形 · 「有下列情形之一的，信访人向受理、办理机关的上级机关再提出同一信访请求的，该上级机关不予受理：」
-/
def check_dc11849470fc_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_dc11849470fc_37 (x1 x2 x3 : Bool) :
    check_dc11849470fc_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_dc11849470fc_37, and_assoc]
example : (check_dc11849470fc_37 false false false, check_dc11849470fc_37 false false true, check_dc11849470fc_37 true false false) =
    (false, true, true) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第四十条　人民政府及其工作部门决定受理的信访事项，应当自受理之日起60日内办结；情况复杂的，经本机关负责人批准，可以适当延长办理期限，但延长期限不得超过30日，并告知信访人延期理由。法律、行政法规另有规定的，从其规定。
日数余量 · 「自受理之日起60日内」
-/
def check_dc11849470fc_40 := remaining .day 60
theorem rule_dc11849470fc_40 (used : Nat) :
    (∃ r : Int, check_dc11849470fc_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_dc11849470fc_40 .day 59, check_dc11849470fc_40 .day 60, check_dc11849470fc_40 .day 61, check_dc11849470fc_40 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第四十五条　人民政府及其工作部门自收到信访请求之日起15日内已经办结的信访事项，经信访人同意，可以口头告知、答复。
日数余量 · 「自收到信访请求之日起15日内」
-/
def check_dc11849470fc_45 := remaining .day 15
theorem rule_dc11849470fc_45 (used : Nat) :
    (∃ r : Int, check_dc11849470fc_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_dc11849470fc_45 .day 14, check_dc11849470fc_45 .day 15, check_dc11849470fc_45 .day 16, check_dc11849470fc_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第四十七条　信访人对人民政府及其工作部门作出的信访事项办理意见不服的，可以自收到办理意见之日起30日内请求原办理机关的上一级行政机关复查；对复查意见不服的，可以自收到复查意见之日起30日内请求复查机关的上一级行政机关复核。
信访人的复查、复核申请应当针对答复意见，以书面形式提出，并附办理意见；提出复核申请的，还应当附复查意见。
日数余量 · 「自收到办理意见之日起30日内」
-/
def check_dc11849470fc_47 := remaining .day 30
theorem rule_dc11849470fc_47 (used : Nat) :
    (∃ r : Int, check_dc11849470fc_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_dc11849470fc_47 .day 29, check_dc11849470fc_47 .day 30, check_dc11849470fc_47 .day 31, check_dc11849470fc_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第五十条　复查、复核机关经审查决定受理复查、复核申请的，应当书面告知信访人，自收到申请之日起30日内，按照下列方式作出复查、复核意见，并书面答复：
（一）办理、复查意见认定事实清楚，适用依据正确的，予以维持；
（二）办理、复查意见认定事实不清，适用依据错误，或者违反法定程序的，区分情况，予以撤销、变更或者责令办理、复查机关限期重新作出答复意见。
办理、复查机关由于认定事实不清、适用依据错误，被责令重新作出答复意见的，不得作出与原意见相同或者基本相同的答复意见。
复查、复核机关经审查决定不予受理的复查、复核申请，应当书面告知信访人理由。
复杂、疑难的信访事项在法定期限内无法作出复查、复核意见的，经本级复查、复核委员会批准，可以延长期限，但延长期限不得超过30日，并告知信访人延期理由。
日数余量 · 「自收到申请之日起30日内」
-/
def check_dc11849470fc_50 := remaining .day 30
theorem rule_dc11849470fc_50 (used : Nat) :
    (∃ r : Int, check_dc11849470fc_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_dc11849470fc_50 .day 29, check_dc11849470fc_50 .day 30, check_dc11849470fc_50 .day 31, check_dc11849470fc_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第五十二条　市和区、县人民政府信访工作机构发现下级人民政府及其工作部门有下列情形之一的，应当及时督办，并提出改进建议：
（一）无正当理由未按规定的办理期限办结信访事项的；
（二）未按规定反馈信访事项办理结果的；
（三）未按规定程序办理信访事项的；
（四）办理信访事项推诿、敷衍、拖延的；
（五）不执行信访答复意见的；
（六）答复意见认定事实不清、依据或者程序存在明显错误的；
（七）虚报办理结果或者办理结果不落实的；
（八）其他需要督办的情形。
收到改进建议的行政机关应当在指定时限内书面反馈情况，未采纳建议的，应当在3个工作日内说明理由。
工作日数余量 · 「3个工作日内」
-/
def check_dc11849470fc_52 := remaining .workday 3
theorem rule_dc11849470fc_52 (used : Nat) :
    (∃ r : Int, check_dc11849470fc_52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_dc11849470fc_52 .workday 2, check_dc11849470fc_52 .workday 3, check_dc11849470fc_52 .workday 4, check_dc11849470fc_52 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第五十八条　信访人应当遵守法律、法规和有关规定，不得有下列行为：
（一）在非信访接待场所采用走访形式提出信访请求的；
（二）在国家机关办公场所及其周边、公共场所非法聚集、滋事，围堵、冲击国家机关，拦截公务车辆，堵塞、阻断交通，或者以自杀、自伤、自残相威胁的；
（三）扰乱机关、团体、企业事业单位正常工作、生产、经营秩序的；
（四）携带危险物品、管制器具的；
（五）侮辱、殴打、威胁履行信访工作职责的人员，或者非法限制他人人身自由的；
（六）阻碍国家机关工作人员依法执行职务的；
（七）歪曲、捏造事实，散布谣言或者以其他方法故意扰乱公共秩序的；
（八）煽动、串联、胁迫、以财物诱使、幕后操纵他人信访或者以信访为名借机敛财的；
（九）在信访接待场所滞留，或者将无民事行为能力人、限制民事行为能力人、生活不能自理的人弃留在信访接待场所的；
（十）其他扰乱公共秩序、妨害国家和公共安全的行为。
禁止行为 · 「信访人应当遵守法律、法规和有关规定，不得有下列行为：」
-/
def check_dc11849470fc_58 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_dc11849470fc_58 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_dc11849470fc_58 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_dc11849470fc_58, and_assoc]
example : (check_dc11849470fc_58 false false false false false false false false false false, check_dc11849470fc_58 false false false false false false false false false true, check_dc11849470fc_58 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文
第四十六条　游人游览公园禁止下列行为：
（一）翻越围墙、栏杆、绿篱，在禁烟区吸烟，在非游泳区游泳，在非滑冰区滑冰，在非钓鱼区钓鱼，在非体育运动场所踢球、滑旱冰，随地吐痰、便溺，乱丢果皮（核）、烟头、口香糖等废弃物；
（二）营火、烧烤，捕捞、捕捉动物，采挖植物，恐吓、投打、伤害动物或者在非投喂区投喂动物；
（三）在建筑物、构筑物、设施、树木上涂写、刻划，攀折花木，损坏草坪、树木；
（四）其他影响园容和游览秩序的行为。
禁止行为 · 「游人游览公园禁止下列行为：」
-/
def check_ddf273c16e37_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ddf273c16e37_46 (x1 x2 x3 x4 : Bool) :
    check_ddf273c16e37_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ddf273c16e37_46, and_assoc]
example : (check_ddf273c16e37_46 false false false false, check_ddf273c16e37_46 false false false true, check_ddf273c16e37_46 true false false false) =
    (false, true, true) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文
第五十一条　违反本条例第十一条第一款规定，有下列行为的，按下列规定处罚：
（一）擅自改变公园功能的，责令限期改正，恢复原功能，并可以处1万元以上10万元以下罚款；
（二）侵占公园用地的，责令立即腾退，恢复原状，并可以按照侵占面积每平方米处300元罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_ddf273c16e37_51 := inBand 1000000 10000000
theorem rule_ddf273c16e37_51 (fen : Nat) :
    check_ddf273c16e37_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ddf273c16e37_51 999999, check_ddf273c16e37_51 1000000, check_ddf273c16e37_51 10000000, check_ddf273c16e37_51 10000001) =
    (false, true, true, false) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文
第五十二条　违反本条例第十八条第二款规定，公园未经验收交付使用的，责令改正，并可以处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_ddf273c16e37_52 := inBand 1000000 10000000
theorem rule_ddf273c16e37_52 (fen : Nat) :
    check_ddf273c16e37_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ddf273c16e37_52 999999, check_ddf273c16e37_52 1000000, check_ddf273c16e37_52 10000000, check_ddf273c16e37_52 10000001) =
    (false, true, true, false) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文
第五十三条　违反本条例第二十九条第一款规定，在历史名园保护区内建设影响原有风貌和格局的建筑物、构筑物的，责令限期拆除，恢复原貌；对违法建设建筑物、构筑物的，并可以按照违法建筑物、构筑物的面积每平方米处300元以上3000元以下罚款。对原有文物建筑及其附属物损毁、改建、拆除的，按照文物保护的法律、法规规定予以处罚和赔偿。
违反本条例第二十九条第二款规定，在历史名园周边建设控制地带内的建筑不符合建设控制标准的，责令限期整治、改建或者拆除。
罚款区间 · 「300元以上3000元以下罚款」
-/
def check_ddf273c16e37_53 := inBand 30000 300000
theorem rule_ddf273c16e37_53 (fen : Nat) :
    check_ddf273c16e37_53 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_ddf273c16e37_53 29999, check_ddf273c16e37_53 30000, check_ddf273c16e37_53 300000, check_ddf273c16e37_53 300001) =
    (false, true, true, false) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文
第五十四条　违反本条例第三十条第二款规定，擅自改变无法以人力再造和无法再生的自然景观或者具有特殊历史文化价值的人文景观原有风貌和格局的，责令停止违法行为，并处1万元以上10万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_ddf273c16e37_54 := inBand 1000000 10000000
theorem rule_ddf273c16e37_54 (fen : Nat) :
    check_ddf273c16e37_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ddf273c16e37_54 999999, check_ddf273c16e37_54 1000000, check_ddf273c16e37_54 10000000, check_ddf273c16e37_54 10000001) =
    (false, true, true, false) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文
第五十五条　公园管理机构有下列行为之一的，责令改正，并可以处100元以上1000元以下罚款：
（一）未按照标准做好清扫保洁的；
（二）搭建棚舍、擅自摆摊设点的；
（三）随意堆放物料、拉绳挂物的；
（四）牌示污损、丢失不及时更换或者补设的。
任一情形 · 「公园管理机构有下列行为之一的，责令改正，并可以处100元以上1000元以下罚款：」
-/
def check_ddf273c16e37_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ddf273c16e37_55 (x1 x2 x3 x4 : Bool) :
    check_ddf273c16e37_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ddf273c16e37_55, and_assoc]
example : (check_ddf273c16e37_55 false false false false, check_ddf273c16e37_55 false false false true, check_ddf273c16e37_55 true false false false) =
    (false, true, true) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文
第五十六条　违反本条例第四十六条规定，有下列行为的，按下列规定处罚：
（一）翻越围墙、栏杆、绿篱，在禁烟区吸烟，在非游泳区游泳，在非滑冰区滑冰，在非钓鱼区钓鱼，在非体育运动场所踢球、滑旱冰，随地吐痰、便溺，乱丢果皮（核）、烟头、口香糖等废弃物的，责令改正，并可以处20元以上50元以下罚款；造成损失的，依法承担赔偿责任。
（二）营火、烧烤，捕捞、捕捉动物，采挖植物，恐吓、投打、伤害动物或者在非投喂区投喂动物的，责令改正，并可以处50元以上100元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
（三）在建筑物、构筑物、设施、树木上涂写、刻划，攀折花木，损坏草坪、树木的，给予警告，并处5元以上50元以下罚款；造成损失的，依法承担赔偿责任。
对其他影响园容和游览秩序的行为，责令改正。
罚款区间 · 「20元以上50元以下罚款」
-/
def check_ddf273c16e37_56 := inBand 2000 5000
theorem rule_ddf273c16e37_56 (fen : Nat) :
    check_ddf273c16e37_56 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_ddf273c16e37_56 1999, check_ddf273c16e37_56 2000, check_ddf273c16e37_56 5000, check_ddf273c16e37_56 5001) =
    (false, true, true, false) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文
第五十七条　违反本条例第四十七条规定，在公园内追逐游客强行兜售物品，影响游览秩序的，责令改正，没收违法所得，并处50元以上500元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_ddf273c16e37_57 := inBand 5000 50000
theorem rule_ddf273c16e37_57 (fen : Nat) :
    check_ddf273c16e37_57 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_ddf273c16e37_57 4999, check_ddf273c16e37_57 5000, check_ddf273c16e37_57 50000, check_ddf273c16e37_57 50001) =
    (false, true, true, false) := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文
第二十八条　申请从事本条例第二十七条规定的行为的，应当符合下列条件：
（一）有保障公路及其附属设施安全和通行安全的防护和监测措施；
（二）有降低对交通影响的交通组织和作业方案；
（三）有应急准备措施；
（四）法律、法规和规章规定的其他条件。
全部条件 · 「申请从事本条例第二十七条规定的行为的，应当符合下列条件：」
-/
def check_45c91a7b44e6_28 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_45c91a7b44e6_28 (x1 x2 x3 x4 : Bool) :
    check_45c91a7b44e6_28 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_45c91a7b44e6_28, and_assoc]
example : (check_45c91a7b44e6_28 true true true true, check_45c91a7b44e6_28 true true true false, check_45c91a7b44e6_28 false true true true) =
    (true, false, false) := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文
第五十九条　违反本条例第十七条、第十八条第一款规定，公路养护作业单位未按规定进行养护作业的，由市公路管理机构责令限期改正，予以警告；逾期不改的，处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_45c91a7b44e6_59 := inBand 500000 2000000
theorem rule_45c91a7b44e6_59 (fen : Nat) :
    check_45c91a7b44e6_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_45c91a7b44e6_59 499999, check_45c91a7b44e6_59 500000, check_45c91a7b44e6_59 2000000, check_45c91a7b44e6_59 2000001) =
    (false, true, true, false) := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文
第六十条　违反本条例第五十四条第三款、第五十五条第二款的规定，公路建设、养护和经营管理单位未按照规定制定公路先期应急处置方案或者进行先期应急处置方案演练的，由市公路管理机构责令限期改正，并可处2万元以上5万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_45c91a7b44e6_60 := inBand 2000000 5000000
theorem rule_45c91a7b44e6_60 (fen : Nat) :
    check_45c91a7b44e6_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_45c91a7b44e6_60 1999999, check_45c91a7b44e6_60 2000000, check_45c91a7b44e6_60 5000000, check_45c91a7b44e6_60 5000001) =
    (false, true, true, false) := by decide

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文
第十二条　个人在养犬前，应当征得居民委员会、村民委员会的同意。对符合养犬条件的，居民委员会、村民委员会出具符合养犬条件的证明，并与其签订养犬义务保证书。
养犬人应当自取得居民委员会、村民委员会出具的符合养犬条件的证明之日起30日内，持证明到住所地的区、县公安机关进行养犬登记，领取养犬登记证。
养犬人取得养犬登记证后，携犬到畜牧兽医行政部门批准的动物诊疗机构对犬进行健康检查，免费注射预防狂犬病疫苗，领取动物防疫监督机构出具的动物健康免疫证。
养犬登记证每年年检一次，养犬人在年检时应当出示有效的养犬登记证和动物健康免疫证。养犬登记证年检时间、地点及要求由公安机关予以公告。
日数余量 · 「自取得居民委员会、村民委员会出具的符合养犬条件的证明之日起30日内」
-/
def check_c6ae6edc5ea8_12 := remaining .day 30
theorem rule_c6ae6edc5ea8_12 (used : Nat) :
    (∃ r : Int, check_c6ae6edc5ea8_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c6ae6edc5ea8_12 .day 29, check_c6ae6edc5ea8_12 .day 30, check_c6ae6edc5ea8_12 .day 31, check_c6ae6edc5ea8_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文
第十四条　养犬人住所地变更的，应当自变更之日起30日内，持养犬登记证到新住所地登记机关办理变更登记。
养犬人将在一般管理区登记的犬，转移到重点管理区饲养的，应当符合重点管理区的养犬条件，并自转移之日起30日内，持养犬登记证到饲养地登记机关办理变更登记，补缴管理服务费差额。
养犬人将犬转让给他人的，受让人应当到登记机关办理变更登记。
日数余量 · 「自变更之日起30日内」
-/
def check_c6ae6edc5ea8_14 := remaining .day 30
theorem rule_c6ae6edc5ea8_14 (used : Nat) :
    (∃ r : Int, check_c6ae6edc5ea8_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c6ae6edc5ea8_14 .day 29, check_c6ae6edc5ea8_14 .day 30, check_c6ae6edc5ea8_14 .day 31, check_c6ae6edc5ea8_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文
第八条　出租汽车经营者应当具备下列条件：
（一）有经检验合格的并符合规定数量的车辆；
（二）有固定的经营场所和相应的车辆停放场地；
（三）有合格的驾驶员，经营旅游客运汽车的还应当有合格的乘务员；
（四）有相应的管理人员和管理制度。
全部条件 · 「出租汽车经营者应当具备下列条件：」
-/
def check_c78ade3f8e20_8 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_c78ade3f8e20_8 (x1 x2 x3 x4 : Bool) :
    check_c78ade3f8e20_8 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_c78ade3f8e20_8, and_assoc]
example : (check_c78ade3f8e20_8 true true true true, check_c78ade3f8e20_8 true true true false, check_c78ade3f8e20_8 false true true true) =
    (true, false, false) := by decide

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文
第二十四条　违反本条例规定，未经批准擅自经营出租汽车业务的，由交通行政主管部门暂扣车辆，责令停止经营活动，没收违法所得，并按每辆车1万元至2万元处以罚款。
公安交通管理机关发现无照经营出租汽车业务的，可暂扣车辆，并在5日内移送工商行政管理机关处理。
日数余量 · 「5日内」
-/
def check_c78ade3f8e20_24 := remaining .day 5
theorem rule_c78ade3f8e20_24 (used : Nat) :
    (∃ r : Int, check_c78ade3f8e20_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c78ade3f8e20_24 .day 4, check_c78ade3f8e20_24 .day 5, check_c78ade3f8e20_24 .day 6, check_c78ade3f8e20_24 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文
第二十一条　区、乡、民族乡、镇人民代表大会的代表总名额经确定后，不再变动。如果由于行政区划变动或者重大工程建设等原因造成人口较大变动的，代表总名额依照《选举法》的规定重新确定。
依照前款规定重新确定代表名额的，区人民代表大会常务委员会应当在十五日内将重新确定乡、民族乡、镇代表名额的情况报市人民代表大会常务委员会备案，市人民代表大会常务委员会应当在三十日内将重新确定区、乡、民族乡、镇代表名额的情况报全国人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_ca5e1d356da0_21 := remaining .day 15
theorem rule_ca5e1d356da0_21 (used : Nat) :
    (∃ r : Int, check_ca5e1d356da0_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ca5e1d356da0_21 .day 14, check_ca5e1d356da0_21 .day 15, check_ca5e1d356da0_21 .day 16, check_ca5e1d356da0_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文
第三十六条　选民登记和选民名单核对工作结束后，由选举委员会在投票选举日的二十日以前公布选民名单，公布投票选举日期和地点。
选民对于公布的选民名单有不同意见，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在投票选举日的五日以前向区人民法院起诉，人民法院应当在投票选举日以前作出判决。人民法院的判决为最后决定。
日数余量 · 「五日内」
-/
def check_ca5e1d356da0_36 := remaining .day 5
theorem rule_ca5e1d356da0_36 (used : Nat) :
    (∃ r : Int, check_ca5e1d356da0_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_ca5e1d356da0_36 .day 4, check_ca5e1d356da0_36 .day 5, check_ca5e1d356da0_36 .day 6, check_ca5e1d356da0_36 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文
第二十三条　任何人不得有下列行为：
（一）侮辱、恐吓、威胁、谩骂、推搡和恶意尾随医务人员；
（二）殴打、伤害医务人员；
（三）非法限制医务人员人身自由；
（四）非法携带枪支、弹药，匕首等管制器具，爆炸性、毒害性、放射性、腐蚀性物质，以及菜刀、斧头、棍棒等禁限物品进入医院；
（五）非法占用、故意损毁医院财物；
（六）在医院内大声喧哗、吵闹，借医疗纠纷故意扩大事态、敲诈勒索，在医院及周边违规停尸、设灵堂、摆放花圈、阻塞通道、聚众滋事等；
（七）其他侵犯医务人员安全、扰乱医院安全秩序的行为。
禁止行为 · 「任何人不得有下列行为：」
-/
def check_407049c81aa3_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_407049c81aa3_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_407049c81aa3_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_407049c81aa3_23, and_assoc]
example : (check_407049c81aa3_23 false false false false false false false, check_407049c81aa3_23 false false false false false false true, check_407049c81aa3_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文
第二十五条　实施针对医院和医务人员的违法行为，有下列情形之一的，由公安机关依法从重处罚：
（一）有较严重后果的；
（二）教唆他人实施的；
（三）六个月内曾受过治安管理处罚的。
任一情形 · 「实施针对医院和医务人员的违法行为，有下列情形之一的，由公安机关依法从重处罚：」
-/
def check_407049c81aa3_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_407049c81aa3_25 (x1 x2 x3 : Bool) :
    check_407049c81aa3_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_407049c81aa3_25, and_assoc]
example : (check_407049c81aa3_25 false false false, check_407049c81aa3_25 false false true, check_407049c81aa3_25 true false false) =
    (false, true, true) := by decide

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文
第三十一条　本规定自2020年7月1日起施行。
施行日 · 「本规定自2020年7月1日起施行。」
-/
def check_407049c81aa3_31 := reached 20200701
theorem rule_407049c81aa3_31 (d : Nat) (h : check_407049c81aa3_31 d) (later : Nat) (le : d ≤ later) :
    check_407049c81aa3_31 later := reached_later h le
example : ¬ check_407049c81aa3_31 20200630 ∧ check_407049c81aa3_31 20200701 := by
  unfold check_407049c81aa3_31 reached
  decide

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文
第十一条　经营者有下列情形之一的，不得发行预付卡或者为消费者办理续卡：
（一）被列为失信被执行人的；
（二）法定代表人、主要负责人因供职单位违法行为被列为失信被执行人的；
（三）被列入经营异常名录的；
（四）申请注销或者正在办理注销手续的；
（五）法律、法规规定的其他情形。
任一情形 · 「经营者有下列情形之一的，不得发行预付卡或者为消费者办理续卡：」
-/
def check_490acade2619_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_490acade2619_11 (x1 x2 x3 x4 x5 : Bool) :
    check_490acade2619_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_490acade2619_11, and_assoc]
example : (check_490acade2619_11 false false false false false, check_490acade2619_11 false false false false true, check_490acade2619_11 true false false false false) =
    (false, true, true) := by decide

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文
第二十九条　经营者违反本条例规定，有下列情形之一，责令限期改正；逾期不改的，可以处二千元以上一万元以下罚款，并责令暂时停止发行预付卡：
（一）违反第十三条第一款、第二款规定未向消费者出具载明规定内容的凭据的；
（二）违反第十八条规定未按照规定提供查询或者未按照规定履行告知义务的；
（三）违反第十九条第一款规定未按照规定保存交易记录的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_490acade2619_29 := inBand 200000 1000000
theorem rule_490acade2619_29 (fen : Nat) :
    check_490acade2619_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_490acade2619_29 199999, check_490acade2619_29 200000, check_490acade2619_29 1000000, check_490acade2619_29 1000001) =
    (false, true, true, false) := by decide

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文
第三十条　经营者违反本条例第十六条、第十七条规定故意拖延或者无理拒绝退回预收款的，责令限期改正；逾期不改的，可以处一万元以上五万元以下罚款，并责令暂时停止发行预付卡。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_490acade2619_30 := inBand 1000000 5000000
theorem rule_490acade2619_30 (fen : Nat) :
    check_490acade2619_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_490acade2619_30 999999, check_490acade2619_30 1000000, check_490acade2619_30 5000000, check_490acade2619_30 5000001) =
    (false, true, true, false) := by decide

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文
第三十一条　经营者违反本条例第二十条规定迟报、瞒报、虚报有关信息的，责令限期改正；逾期不改的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_490acade2619_31 := inBand 100000 500000
theorem rule_490acade2619_31 (fen : Nat) :
    check_490acade2619_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_490acade2619_31 99999, check_490acade2619_31 100000, check_490acade2619_31 500000, check_490acade2619_31 500001) =
    (false, true, true, false) := by decide

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文
第三十二条　经营者违反本条例第二十二条规定未按照规定存管资金的，责令存管并暂时停止发行预付卡；逾期不改的，处两万元以上十万元以下罚款，并责令停止发行预付卡；继续发行预付卡的，责令停业。
罚款区间 · 「两万元以上十万元以下罚款」
-/
def check_490acade2619_32 := inBand 2000000 10000000
theorem rule_490acade2619_32 (fen : Nat) :
    check_490acade2619_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_490acade2619_32 1999999, check_490acade2619_32 2000000, check_490acade2619_32 10000000, check_490acade2619_32 10000001) =
    (false, true, true, false) := by decide

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文
第五十二条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_e7a45bffd17e_52 := reached 20200901
theorem rule_e7a45bffd17e_52 (d : Nat) (h : check_e7a45bffd17e_52 d) (later : Nat) (le : d ≤ later) :
    check_e7a45bffd17e_52 later := reached_later h le
example : ¬ check_e7a45bffd17e_52 20200831 ∧ check_e7a45bffd17e_52 20200901 := by
  unfold check_e7a45bffd17e_52 reached
  decide

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文
第十二条　禁止下列损害古树名木的行为：
(一)在树上刻划钉钉、缠绕绳索，攀树折枝、剥损树皮；
(二)借用树干做支撑物；
(三)擅自采摘果实；
(四)在园林绿化部门按相关技术标准划定的范围内挖坑取土、动用明火、排放烟气、倾倒污水污物、堆放危害树木生长的物料、修建建筑物或者构筑物；
(五)擅自移植；
(六)砍伐；
(七)其他损害行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_f821c3e47422_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f821c3e47422_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f821c3e47422_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f821c3e47422_12, and_assoc]
example : (check_f821c3e47422_12 false false false false false false false, check_f821c3e47422_12 false false false false false false true, check_f821c3e47422_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文
第三十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_b70f2588d1a3_38 := reached 20250501
theorem rule_b70f2588d1a3_38 (d : Nat) (h : check_b70f2588d1a3_38 d) (later : Nat) (le : d ≤ later) :
    check_b70f2588d1a3_38 later := reached_later h le
example : ¬ check_b70f2588d1a3_38 20250430 ∧ check_b70f2588d1a3_38 20250501 := by
  unfold check_b70f2588d1a3_38 reached
  decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文
第十四条　司法鉴定机构有下列情形之一的，市司法行政部门注销其登记，收回《司法鉴定许可证》：
（一）申请终止司法鉴定活动的；
（二）设立司法鉴定机构的法人或者其他组织终止的；
（三）被撤销登记的；
（四）《司法鉴定许可证》有效期届满未申请延续或者延续申请未被审核通过的；
（五）法律、法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，市司法行政部门注销其登记，收回《司法鉴定许可证》：」
-/
def check_366595abd7c7_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_366595abd7c7_14 (x1 x2 x3 x4 x5 : Bool) :
    check_366595abd7c7_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_366595abd7c7_14, and_assoc]
example : (check_366595abd7c7_14 false false false false false, check_366595abd7c7_14 false false false false true, check_366595abd7c7_14 true false false false false) =
    (false, true, true) := by decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文
第十五条　司法鉴定人有下列情形之一的，市司法行政部门注销其登记，收回《司法鉴定人执业证》：
（一）申请终止司法鉴定活动的；
（二）所执业的司法鉴定机构被注销的；
（三）《司法鉴定人执业证》使用期限届满未申请延续或者延续申请未被审核通过的；
（四）因无行为能力或者限制行为能力等原因丧失鉴定能力的；
（五）被撤销登记的；
（六）因故意犯罪或者职务过失犯罪受到刑事处罚的；
（七）公职人员受到开除公职处分的；
（八）相关行业的执业资格被撤销、注销的；
（九）法律、法规规定的其他情形。
任一情形 · 「司法鉴定人有下列情形之一的，市司法行政部门注销其登记，收回《司法鉴定人执业证》：」
-/
def check_366595abd7c7_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_366595abd7c7_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_366595abd7c7_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_366595abd7c7_15, and_assoc]
example : (check_366595abd7c7_15 false false false false false false false false false, check_366595abd7c7_15 false false false false false false false false true, check_366595abd7c7_15 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文
第二十条　司法鉴定机构、司法鉴定人从事司法鉴定业务，应当遵守法律、法规，遵守职业道德和职业纪律，遵守管理规范，不得有下列行为：
（一）超出登记的业务范围或者执业类别开展司法鉴定活动；
（二）未依法办理变更登记；
（三）登记事项发生变化、不再符合登记条件，不及时采取整改措施或者未依法重新办理登记；
（四）涂改、转让、出租、出借《司法鉴定许可证》或者《司法鉴定人执业证》；
（五）支付回扣、介绍费，或者进行虚假宣传等不正当行为；
（六）司法鉴定机构擅自设立分支机构，或者组织未取得《司法鉴定人执业证》的人员从事司法鉴定业务；
（七）司法鉴定机构无正当理由拒绝接受办案机关委托的司法鉴定，或者司法鉴定人私自接受司法鉴定委托；
（八）司法鉴定人在两个以上司法鉴定机构执业，或者在执业过程中违反保密、回避等规定；
（九）拒绝接受司法行政部门监督、检查或者向其提供虚假材料；
（十）法律、法规规定的其他禁止性行为。
禁止行为 · 「司法鉴定机构、司法鉴定人从事司法鉴定业务，应当遵守法律、法规，遵守职业道德和职业纪律，遵守管理规范，不得有下列行为：」
-/
def check_366595abd7c7_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_366595abd7c7_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_366595abd7c7_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_366595abd7c7_20, and_assoc]
example : (check_366595abd7c7_20 false false false false false false false false false false, check_366595abd7c7_20 false false false false false false false false false true, check_366595abd7c7_20 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文
第二十六条　有下列情形之一，办案机关要求重新鉴定的，司法鉴定机构可以接受办案机关的委托进行重新鉴定，重新鉴定的规则、相关费用的处理按照国家有关规定执行：
（一）原司法鉴定人不具有从事委托鉴定事项执业资格的；
（二）原司法鉴定机构超出登记的业务范围开展鉴定的；
（三）原司法鉴定人应当回避而没有回避的；
（四）鉴定程序严重违法的；
（五）鉴定意见明显依据不足的；
（六）鉴定意见不能作为证据使用的其他情形。
任一情形 · 「有下列情形之一，办案机关要求重新鉴定的，司法鉴定机构可以接受办案机关的委托进行重新鉴定，重新鉴定的规则、相关费用的处理按照国家有关规定执行：」
-/
def check_366595abd7c7_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_366595abd7c7_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_366595abd7c7_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_366595abd7c7_26, and_assoc]
example : (check_366595abd7c7_26 false false false false false false, check_366595abd7c7_26 false false false false false true, check_366595abd7c7_26 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文
第三十一条　投诉事项有下列情形之一的，司法行政部门不予受理：
（一）已经司法行政部门或者相关行政管理部门处理，或者经行政复议、行政诉讼结案，且没有提出新的事实和证据的；
（二）对司法鉴定程序规则及技术标准、技术规范的规定，办案机关是否采信司法鉴定意见，或者仅对司法鉴定意见有异议的；
（三）司法鉴定意见已被审判机关生效法律文书作为证据采纳的；
（四）不属于司法行政部门职责或者不属于司法鉴定管理范围的。
任一情形 · 「投诉事项有下列情形之一的，司法行政部门不予受理：」
-/
def check_366595abd7c7_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_366595abd7c7_31 (x1 x2 x3 x4 : Bool) :
    check_366595abd7c7_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_366595abd7c7_31, and_assoc]
example : (check_366595abd7c7_31 false false false false, check_366595abd7c7_31 false false false true, check_366595abd7c7_31 true false false false) =
    (false, true, true) := by decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文
第四十条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_366595abd7c7_40 := reached 20210101
theorem rule_366595abd7c7_40 (d : Nat) (h : check_366595abd7c7_40 d) (later : Nat) (le : d ≤ later) :
    check_366595abd7c7_40 later := reached_later h le
example : ¬ check_366595abd7c7_40 20201231 ∧ check_366595abd7c7_40 20210101 := by
  unfold check_366595abd7c7_40 reached
  decide

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文
第六十二条　备案审查工作机构、有关专门委员会、常务委员会工作机构应当坚持有错必纠，经审查认为存在本条例第五十二条所列情形，应当予以纠正的，备案审查工作机构可以与制定机关沟通，要求制定机关及时修改或者废止。制定机关同意修改或者废止，并书面提出明确处理计划和时限的，可以不再向其提出书面审查意见，审查中止。
经沟通，与制定机关意见不一致的，备案审查工作机构应当提出修改或者废止规范性文件的书面审查意见。制定机关应当在三十日内提出书面处理意见。
规范性文件明显违反法律、法规规定的，应当立即停止执行。规范性文件中个别规定明显违反法律、法规规定的，应当立即停止执行相关规定。规范性文件不存在本条例第五十二条所列情形的，或者制定机关已经自行修改、废止相关规范性文件的，审查终止。
日数余量 · 「三十日内」
-/
def check_40a96db71e92_62 := remaining .day 30
theorem rule_40a96db71e92_62 (used : Nat) :
    (∃ r : Int, check_40a96db71e92_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_40a96db71e92_62 .day 29, check_40a96db71e92_62 .day 30, check_40a96db71e92_62 .day 31, check_40a96db71e92_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文
第七十七条　专题询问由常务委员会主任或者副主任主持。
询问人在常务委员会组成人员或者本级人民代表大会代表中产生。
询问人应当围绕专题询问议题进行询问，提出的问题应当清晰明确。询问人经主持人同意，可以就同一问题补充询问。被询问人应当客观准确地回答询问人提出的问题。列席会议的其他代表要求提问的，经主持人同意，也可以询问。
被询问人对现场不能回答或者主持人要求在会后补充回答的问题，应当说明情况并在专题询问后七日内书面答复。
专题询问可以邀请公民旁听，也可以通过网络直播、公布现场问答文字实录等方式向社会公开。
日数余量 · 「七日内」
-/
def check_40a96db71e92_77 := remaining .day 7
theorem rule_40a96db71e92_77 (used : Nat) :
    (∃ r : Int, check_40a96db71e92_77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_40a96db71e92_77 .day 6, check_40a96db71e92_77 .day 7, check_40a96db71e92_77 .day 8, check_40a96db71e92_77 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文
第十八条　有下列情形之一的，本市各级人民代表大会常务委员会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整；
（二）涉及重要法律、法规实施；
（三）涉及人民群众切身利益和社会普遍关注的重大问题；
（四）上级人民代表大会及其常务委员会要求开展专项审查；
（五）特定领域或者相关类别的规范性文件存在共性问题；
（六）需要进行专项审查的其他情形。
任一情形 · 「有下列情形之一的，本市各级人民代表大会常务委员会可以对相关规范性文件进行专项审查：」
-/
def check_7b82e8237dfb_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7b82e8237dfb_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7b82e8237dfb_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7b82e8237dfb_18, and_assoc]
example : (check_7b82e8237dfb_18 false false false false false false, check_7b82e8237dfb_18 false false false false false true, check_7b82e8237dfb_18 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文
第二十三条　对规范性文件开展主动审查，应当自备案登记之日起三个月内完成审查工作。有特殊情况需要延长的，应当经备案审查工作机构负责人批准，延长期限一般不得超过三个月。
有关人民代表大会专门委员会、常务委员会工作机构对分送的规范性文件应当在三十日内提出书面审查意见。有特殊情况需要延长的，应当经相关负责人批准并及时告知备案审查工作机构，延长期限一般不得超过三十日。有关人民代表大会专门委员会、常务委员会工作机构审查结束后，将书面审查意见反馈备案审查工作机构。
日数余量 · 「三十日内」
-/
def check_7b82e8237dfb_23 := remaining .day 30
theorem rule_7b82e8237dfb_23 (used : Nat) :
    (∃ r : Int, check_7b82e8237dfb_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7b82e8237dfb_23 .day 29, check_7b82e8237dfb_23 .day 30, check_7b82e8237dfb_23 .day 31, check_7b82e8237dfb_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文
第二十四条　国家机关、社会组织、企业事业单位以及公民书面提出审查要求、审查建议，应当写明要求或者建议审查的规范性文件名称、审查的事项和理由、审查要求或者审查建议提起人的名称、姓名、联系方式等基本信息。
备案审查工作机构负责对审查要求、审查建议进行接收、登记。对属于本级人民代表大会常务委员会审查范围的审查要求、审查建议，应当及时组织研究处理，提出意见；对不属于本级人民代表大会常务委员会审查范围的审查建议，告知向有权审查的机关提出。
审查要求、审查建议的内容不完整的，备案审查工作机构应当自收到审查要求、审查建议之日起五个工作日内告知补充完整。对不属于规范性文件的，不予登记并告知理由。
工作日数余量 · 「自收到审查要求、审查建议之日起五个工作日内」
-/
def check_7b82e8237dfb_24 := remaining .workday 5
theorem rule_7b82e8237dfb_24 (used : Nat) :
    (∃ r : Int, check_7b82e8237dfb_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7b82e8237dfb_24 .workday 4, check_7b82e8237dfb_24 .workday 5, check_7b82e8237dfb_24 .workday 6, check_7b82e8237dfb_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文
第二十九条　备案审查工作机构、有关人民代表大会专门委员会、常务委员会工作机构坚持有错必纠，经审查均认为规范性文件存在本条例第十四条所列情形，应当予以纠正的，备案审查工作机构可以与制定机关沟通，要求制定机关及时修改或者废止。制定机关同意修改或者废止，并书面提出明确处理计划和时限的，可以不再向其提出书面审查意见，审查中止。
经沟通，与制定机关意见不一致的，备案审查工作机构应当提出修改或者废止规范性文件的书面审查意见。制定机关应当在三十日内提出书面处理意见。
规范性文件明显违反法律、法规规定的，应当立即停止执行。规范性文件中个别规定明显违反法律、法规规定的，应当立即停止执行该规定。
规范性文件不存在本条例第十四条所列情形的，或者制定机关已经自行修改、废止相关规范性文件的，审查终止。
日数余量 · 「三十日内」
-/
def check_7b82e8237dfb_29 := remaining .day 30
theorem rule_7b82e8237dfb_29 (used : Nat) :
    (∃ r : Int, check_7b82e8237dfb_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7b82e8237dfb_29 .day 29, check_7b82e8237dfb_29 .day 30, check_7b82e8237dfb_29 .day 31, check_7b82e8237dfb_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文
第三十二条　经人民代表大会常务委员会会议审议，认为规范性文件存在本条例第十四条所列情形，予以撤销的，人民代表大会常务委员会作出的撤销决定，应当向社会公布；人民代表大会常务委员会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向人民代表大会常务委员会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_7b82e8237dfb_32 := remaining .day 30
theorem rule_7b82e8237dfb_32 (used : Nat) :
    (∃ r : Int, check_7b82e8237dfb_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7b82e8237dfb_32 .day 29, check_7b82e8237dfb_32 .day 30, check_7b82e8237dfb_32 .day 31, check_7b82e8237dfb_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文
第四十五条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_7b82e8237dfb_45 := reached 20241101
theorem rule_7b82e8237dfb_45 (d : Nat) (h : check_7b82e8237dfb_45 d) (later : Nat) (le : d ≤ later) :
    check_7b82e8237dfb_45 later := reached_later h le
example : ¬ check_7b82e8237dfb_45 20241031 ∧ check_7b82e8237dfb_45 20241101 := by
  unfold check_7b82e8237dfb_45 reached
  decide

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文
第四十四条　违反本条例第十八条第一款规定的，按照下列规定处理；构成犯罪的，依法追究刑事责任：
（一）损坏或者侵占公共图书馆的馆舍、设施、设备的，由文化行政主管部门责令限期改正，并依法承担民事责任；
（二）遗失、损坏或者侵占公共图书馆文献信息资料，不能归还原版本式样的，应当按照重置价格予以赔偿，无法重置的，应当按照文献信息资料的价值予以赔偿；文化行政主管部门可以并处50元以上500元以下罚款；
（三）改变或者部分改变公共图书馆馆舍用途的，由文化行政主管部门责令限期改正；对负有直接责任的主管人员和其他直接责任人员，由其所在单位或者上级主管部门给予行政处分。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_f4d13b260f20_44 := inBand 5000 50000
theorem rule_f4d13b260f20_44 (fen : Nat) :
    check_f4d13b260f20_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_f4d13b260f20_44 4999, check_f4d13b260f20_44 5000, check_f4d13b260f20_44 50000, check_f4d13b260f20_44 50001) =
    (false, true, true, false) := by decide

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文
第四十五条　本条例自2002年11月1日起施行。
施行日 · 「本条例自2002年11月1日起施行。」
-/
def check_f4d13b260f20_45 := reached 20021101
theorem rule_f4d13b260f20_45 (d : Nat) (h : check_f4d13b260f20_45 d) (later : Nat) (le : d ≤ later) :
    check_f4d13b260f20_45 later := reached_later h le
example : ¬ check_f4d13b260f20_45 20021031 ∧ check_f4d13b260f20_45 20021101 := by
  unfold check_f4d13b260f20_45 reached
  decide

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文
第五十七条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_29dd9e4fd8af_57 := reached 20210701
theorem rule_29dd9e4fd8af_57 (d : Nat) (h : check_29dd9e4fd8af_57 d) (later : Nat) (le : d ≤ later) :
    check_29dd9e4fd8af_57 later := reached_later h le
example : ¬ check_29dd9e4fd8af_57 20210630 ∧ check_29dd9e4fd8af_57 20210701 := by
  unfold check_29dd9e4fd8af_57 reached
  decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文
第三十八条　建设单位进行城镇建设工程建设的，应当向规划自然资源主管部门申请建设工程规划许可证。符合规划综合实施方案要求的，规划自然资源主管部门应当在七日内核发建设工程规划许可证。
重大城乡基础设施项目，建设单位应当提交经过审查的建设工程扩大初步设计方案。
城镇居民个人申请进行建设的，按照本市有关规定执行。
日数余量 · 「七日内」
-/
def check_6265f046b122_38 := remaining .day 7
theorem rule_6265f046b122_38 (used : Nat) :
    (∃ r : Int, check_6265f046b122_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6265f046b122_38 .day 6, check_6265f046b122_38 .day 7, check_6265f046b122_38 .day 8, check_6265f046b122_38 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文
第七十一条　监督检查城乡规划实施的情况应当依法公开，供公众查阅和监督。
执法机关查处违法建设，在执法决定作出之日起二十个工作日内，向社会公布执法机关、执法对象、执法类别、执法结论等信息，接受公众监督。
工作日数余量 · 「二十个工作日内」
-/
def check_6265f046b122_71 := remaining .workday 20
theorem rule_6265f046b122_71 (used : Nat) :
    (∃ r : Int, check_6265f046b122_71 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_6265f046b122_71 .workday 19, check_6265f046b122_71 .workday 20, check_6265f046b122_71 .workday 21, check_6265f046b122_71 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文
第四十一条　本市各级人民政府和有关部门及其工作人员有下列情形之一的，依法追究责任：
（一）制定与市场主体生产经营活动密切相关的政策措施未进行公平竞争审查或者违反审查标准出台针对外商投资企业的歧视性政策措施；
（二）违法限制外商投资企业平等参与标准制定、修订工作；
（三）违法限制外国投资者汇入、汇出资金；
（四）不履行向外国投资者、外商投资企业依法作出的政策承诺以及依法订立的各类合同，或者因国家利益、社会公共利益改变政策承诺、合同约定，未依法对外国投资者、外商投资企业损失予以补偿；
（五）其他违反法律、法规的行为。
任一情形 · 「本市各级人民政府和有关部门及其工作人员有下列情形之一的，依法追究责任：」
-/
def check_2139762f0f55_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2139762f0f55_41 (x1 x2 x3 x4 x5 : Bool) :
    check_2139762f0f55_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2139762f0f55_41, and_assoc]
example : (check_2139762f0f55_41 false false false false false, check_2139762f0f55_41 false false false false true, check_2139762f0f55_41 true false false false false) =
    (false, true, true) := by decide

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文
第四十四条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_2139762f0f55_44 := reached 20240701
theorem rule_2139762f0f55_44 (d : Nat) (h : check_2139762f0f55_44 d) (later : Nat) (le : d ≤ later) :
    check_2139762f0f55_44 later := reached_later h le
example : ¬ check_2139762f0f55_44 20240630 ∧ check_2139762f0f55_44 20240701 := by
  unfold check_2139762f0f55_44 reached
  decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第十四条　大型活动有下列情形之一的，由承办者在举办大型活动的二十个工作日前向公安机关申请安全许可：
（一）拟印制、发售票证一千张以上的；
（二）组织参加人数一千以上的；
（三）其他预计参加人数一千以上的。
任一情形 · 「大型活动有下列情形之一的，由承办者在举办大型活动的二十个工作日前向公安机关申请安全许可：」
-/
def check_6975d7e377d9_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6975d7e377d9_14 (x1 x2 x3 : Bool) :
    check_6975d7e377d9_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6975d7e377d9_14, and_assoc]
example : (check_6975d7e377d9_14 false false false, check_6975d7e377d9_14 false false true, check_6975d7e377d9_14 true false false) =
    (false, true, true) := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第十九条　公安机关收到申请材料应当依法作出受理或者不予受理的决定。受理申请的，公安机关应当自受理之日起七个工作日内，对申请人提交的材料进行审查，并对大型活动场所、设施进行现场核查，作出许可或者不予许可的决定，并书面通知申请人；不予许可的说明理由。七个工作日不能作出决定的，经本机关负责人批准，可以延长十日，并将延长期限的理由告知申请人。
承办者申请年度内在相同地点举行相同内容的多场次大型活动的，公安机关可以采取一次许可的方式。
工作日数余量 · 「自受理之日起七个工作日内」
-/
def check_6975d7e377d9_19 := remaining .workday 7
theorem rule_6975d7e377d9_19 (used : Nat) :
    (∃ r : Int, check_6975d7e377d9_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_6975d7e377d9_19 .workday 6, check_6975d7e377d9_19 .workday 7, check_6975d7e377d9_19 .workday 8, check_6975d7e377d9_19 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第二十一条　大型活动有下列情形之一的，公安机关不予安全许可：
（一）危害国家安全和社会公共利益的；
（二）影响国事、外交、军事或者其他重大活动的；
（三）严重妨碍道路交通安全秩序和社会公共秩序的；
（四）不符合本条例第二十条规定条件的。
任一情形 · 「大型活动有下列情形之一的，公安机关不予安全许可：」
-/
def check_6975d7e377d9_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6975d7e377d9_21 (x1 x2 x3 x4 : Bool) :
    check_6975d7e377d9_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6975d7e377d9_21, and_assoc]
example : (check_6975d7e377d9_21 false false false false, check_6975d7e377d9_21 false false false true, check_6975d7e377d9_21 true false false false) =
    (false, true, true) := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第三十三条　承办者违反本条例第八条规定，主办者违反本条例第九条规定，以及场所管理者违反本条例第十条规定的，由公安机关或者其他有关部门责令限期改正；逾期不改正的，由公安机关责令其停止或者部分停止大型活动，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_6975d7e377d9_33 := inBand 1000000 5000000
theorem rule_6975d7e377d9_33 (fen : Nat) :
    check_6975d7e377d9_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6975d7e377d9_33 999999, check_6975d7e377d9_33 1000000, check_6975d7e377d9_33 5000000, check_6975d7e377d9_33 5000001) =
    (false, true, true, false) := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第三十四条　承办者违反本条例第二十二条第一款规定，擅自变更大型活动的时间、地点、内容或者扩大大型活动举办规模的，由公安机关处1万元以上5万元以下罚款；有违法所得的，没收违法所得。
依法应当取得安全许可但未经公安机关安全许可，擅自组织大型活动的，由公安机关予以取缔，并对组织者处10万元以上30万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_6975d7e377d9_34 := inBand 1000000 5000000
theorem rule_6975d7e377d9_34 (fen : Nat) :
    check_6975d7e377d9_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6975d7e377d9_34 999999, check_6975d7e377d9_34 1000000, check_6975d7e377d9_34 5000000, check_6975d7e377d9_34 5000001) =
    (false, true, true, false) := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第三十五条　承办者违反本条例第二十六条第一款第（一）项、第（四）项、第（五）项规定的，由公安机关处1万元以上3万元以下罚款；造成严重后果的，处3万元以上5万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_6975d7e377d9_35 := inBand 1000000 3000000
theorem rule_6975d7e377d9_35 (fen : Nat) :
    check_6975d7e377d9_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6975d7e377d9_35 999999, check_6975d7e377d9_35 1000000, check_6975d7e377d9_35 3000000, check_6975d7e377d9_35 3000001) =
    (false, true, true, false) := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第三十六条　承办者、场所管理者违反本条例规定致使发生重大伤亡事故、治安案件或者造成其他严重后果，尚不构成犯罪的，对安全责任人和其他直接责任人员依法给予处分、治安管理处罚，对单位处1万元以上5万元以下罚款；构成犯罪的，依法追究刑事责任。
承办者、场所管理者违反本条例规定造成他人人身、财产损害的，应当依法承担民事责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_6975d7e377d9_36 := inBand 1000000 5000000
theorem rule_6975d7e377d9_36 (fen : Nat) :
    check_6975d7e377d9_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6975d7e377d9_36 999999, check_6975d7e377d9_36 1000000, check_6975d7e377d9_36 5000000, check_6975d7e377d9_36 5000001) =
    (false, true, true, false) := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第三十七条　安全责任人违反本条例第二十八条第二款规定，在大型活动举办过程中发生公共安全事故，不立即启动应急救援预案或者不立即向公安机关报告的，由公安机关对安全责任人和其他直接责任人员处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_6975d7e377d9_37 := inBand 500000 5000000
theorem rule_6975d7e377d9_37 (fen : Nat) :
    check_6975d7e377d9_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6975d7e377d9_37 499999, check_6975d7e377d9_37 500000, check_6975d7e377d9_37 5000000, check_6975d7e377d9_37 5000001) =
    (false, true, true, false) := by decide

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文
第六十六条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_714a6aeecc12_66 := reached 20220801
theorem rule_714a6aeecc12_66 (d : Nat) (h : check_714a6aeecc12_66 d) (later : Nat) (le : d ≤ later) :
    check_714a6aeecc12_66 later := reached_later h le
example : ¬ check_714a6aeecc12_66 20220731 ∧ check_714a6aeecc12_66 20220801 := by
  unfold check_714a6aeecc12_66 reached
  decide

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文
第四十八条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_30bb351ee42a_48 := reached 20201101
theorem rule_30bb351ee42a_48 (d : Nat) (h : check_30bb351ee42a_48 d) (later : Nat) (le : d ≤ later) :
    check_30bb351ee42a_48 later := reached_later h le
example : ¬ check_30bb351ee42a_48 20201031 ∧ check_30bb351ee42a_48 20201101 := by
  unfold check_30bb351ee42a_48 reached
  decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文
第四十一条　本办法自2024年1月1日起施行。
施行日 · 「本办法自2024年1月1日起施行。」
-/
def check_51829f9577e9_41 := reached 20240101
theorem rule_51829f9577e9_41 (d : Nat) (h : check_51829f9577e9_41 d) (later : Nat) (le : d ≤ later) :
    check_51829f9577e9_41 later := reached_later h le
example : ¬ check_51829f9577e9_41 20231231 ∧ check_51829f9577e9_41 20240101 := by
  unfold check_51829f9577e9_41 reached
  decide

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文
第十八条　本规定自2003年8月1日起施行。
施行日 · 「本规定自2003年8月1日起施行。」
-/
def check_99d9be40e227_18 := reached 20030801
theorem rule_99d9be40e227_18 (d : Nat) (h : check_99d9be40e227_18 d) (later : Nat) (le : d ≤ later) :
    check_99d9be40e227_18 later := reached_later h le
example : ¬ check_99d9be40e227_18 20030731 ∧ check_99d9be40e227_18 20030801 := by
  unfold check_99d9be40e227_18 reached
  decide

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文
第十九条　选举居民委员会，采取全体有选举权的居民选举方式的，有选民的过半数参加投票，选举有效；采取每户派代表选举方式的，有户代表的过半数参加投票，选举有效；采取居民代表选举方式的，有超过三分之二的居民代表参加投票，选举有效。
候选人获得参加投票的人员过半数的选票，始得当选。获得过半数选票的候选人人数多于应选名额时，以得票多的当选。如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
当选的居民委员会成员人数不足应选名额的，应当在十五日内就不足的名额另行选举。
日数余量 · 「十五日内」
-/
def check_d951e40849cc_19 := remaining .day 15
theorem rule_d951e40849cc_19 (used : Nat) :
    (∃ r : Int, check_d951e40849cc_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d951e40849cc_19 .day 14, check_d951e40849cc_19 .day 15, check_d951e40849cc_19 .day 16, check_d951e40849cc_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文
第三十九条　本办法自2026年12月1日起施行。
施行日 · 「本办法自2026年12月1日起施行。」
-/
def check_d951e40849cc_39 := reached 20261201
theorem rule_d951e40849cc_39 (d : Nat) (h : check_d951e40849cc_39 d) (later : Nat) (le : d ≤ later) :
    check_d951e40849cc_39 later := reached_later h le
example : ¬ check_d951e40849cc_39 20261130 ∧ check_d951e40849cc_39 20261201 := by
  unfold check_d951e40849cc_39 reached
  decide

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文
第五十七条　本办法自2026年5月1日起施行。
施行日 · 「本办法自2026年5月1日起施行。」
-/
def check_b6dee3f2f244_57 := reached 20260501
theorem rule_b6dee3f2f244_57 (d : Nat) (h : check_b6dee3f2f244_57 d) (later : Nat) (le : d ≤ later) :
    check_b6dee3f2f244_57 later := reached_later h le
example : ¬ check_b6dee3f2f244_57 20260430 ∧ check_b6dee3f2f244_57 20260501 := by
  unfold check_b6dee3f2f244_57 reached
  decide

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文
第二十七条　市文物部门应当建立文物购销、拍卖信息与信用管理系统。文物商店购买、销售文物，拍卖企业拍卖文物，应当按照国家有关规定作出记录，并于销售、拍卖文物后三十日内报市文物部门备案。
拍卖文物时，委托人、买受人要求对其身份保密的，文物部门应当为其保密；但是，法律、行政法规另有规定的除外。
日数余量 · 「三十日内」
-/
def check_d7fd767c9e16_27 := remaining .day 30
theorem rule_d7fd767c9e16_27 (used : Nat) :
    (∃ r : Int, check_d7fd767c9e16_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d7fd767c9e16_27 .day 29, check_d7fd767c9e16_27 .day 30, check_d7fd767c9e16_27 .day 31, check_d7fd767c9e16_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文
第十八条　选举村民委员会，有登记参加选举的村民过半数投票，选举有效。
候选人获得参加投票的村民过半数的选票，始得当选。获得过半数选票的候选人人数多于应选名额时，以得票多的当选。如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
当选的村民委员会成员人数不足应选名额的，应当在十五日内就不足的名额另行选举。
日数余量 · 「十五日内」
-/
def check_7a1c3c943ebe_18 := remaining .day 15
theorem rule_7a1c3c943ebe_18 (used : Nat) :
    (∃ r : Int, check_7a1c3c943ebe_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7a1c3c943ebe_18 .day 14, check_7a1c3c943ebe_18 .day 15, check_7a1c3c943ebe_18 .day 16, check_7a1c3c943ebe_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文
第十九条　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以提出罢免村民委员会成员的要求。罢免要求和理由应当以书面形式同时向村民委员会和村务监督委员会提出。
村民委员会应当在接到罢免要求之日起三十日内，就罢免理由和联名情况进行调查核实，并依法召集登记参加选举的村民进行无记名投票表决。村务监督委员会应当对村民委员会成员的罢免工作进行监督。
村民委员会逾期不召集登记参加选举的村民投票表决罢免要求的，乡、民族乡、镇人民政府可以督促村民委员会召集登记参加选举的村民投票表决。
乡、民族乡、镇人民政府对严重违反法律、法规受到处罚的村民委员会成员，可以向村民委员会提出罢免建议。
被提出罢免的村民委员会成员有权提出申辩意见。
日数余量 · 「三十日内」
-/
def check_7a1c3c943ebe_19 := remaining .day 30
theorem rule_7a1c3c943ebe_19 (used : Nat) :
    (∃ r : Int, check_7a1c3c943ebe_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7a1c3c943ebe_19 .day 29, check_7a1c3c943ebe_19 .day 30, check_7a1c3c943ebe_19 .day 31, check_7a1c3c943ebe_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文
第二十四条　单位需要携带、运输、邮寄档案及其复制件出境的，应当经市有关主管部门同意并报市档案行政管理部门批准，海关凭批准文件放行。
个人需要携带、运输、邮寄对国家和社会具有保存价值或者应当保密的档案及其复制件出境的，应当在三十日前向市档案行政管理部门申报，市档案行政管理部门自受理之日起七日内作出审批决定，海关凭批准文件放行。
日数余量 · 「自受理之日起七日内」
-/
def check_0a6927abf77a_24 := remaining .day 7
theorem rule_0a6927abf77a_24 (used : Nat) :
    (∃ r : Int, check_0a6927abf77a_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0a6927abf77a_24 .day 6, check_0a6927abf77a_24 .day 7, check_0a6927abf77a_24 .day 8, check_0a6927abf77a_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文
第三十三条　市、区人民政府，有关主管部门和企业事业单位对有下列情形之一的档案机构、档案工作人员和其他组织与个人予以奖励：
（一）在档案的收集、整理、保护和提供利用等方面成绩突出的；
（二）在档案学研究中做出重要贡献的；
（三）将重要或者珍贵的档案捐献给国家的；
（四）举报、制止档案违法行为，查处档案违法案件表现突出的；
（五）热心资助档案事业事迹突出的；
（六）在其他方面对档案事业做出突出贡献的。
任一情形 · 「市、区人民政府，有关主管部门和企业事业单位对有下列情形之一的档案机构、档案工作人员和其他组织与个人予以奖励：」
-/
def check_0a6927abf77a_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0a6927abf77a_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0a6927abf77a_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0a6927abf77a_33, and_assoc]
example : (check_0a6927abf77a_33 false false false false false false, check_0a6927abf77a_33 false false false false false true, check_0a6927abf77a_33 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文
第三十五条　有本办法第三十四条第（一）项、第（二）项、第（三）项行为的，由市或者区档案行政管理部门给予警告，根据有关档案的价值和数量，对责任单位可以并处1万元以上10万元以下罚款，对直接负责的主管人员或者其他直接责任人员可以并处500元以上5000元以下罚款；造成档案损失的，由市或者区档案行政管理部门、有关主管部门根据损失档案的价值，责令赔偿损失。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_0a6927abf77a_35 := inBand 1000000 10000000
theorem rule_0a6927abf77a_35 (fen : Nat) :
    check_0a6927abf77a_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0a6927abf77a_35 999999, check_0a6927abf77a_35 1000000, check_0a6927abf77a_35 10000000, check_0a6927abf77a_35 10000001) =
    (false, true, true, false) := by decide

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文
第三十六条　企业事业组织或者个人有本办法第三十四条第（四）项、第（五）项行为的，由市或者区档案行政管理部门给予警告，根据有关档案的价值和数量，对责任单位可以并处1万元以上10万元以下罚款，对直接负责的主管人员或者其他直接责任人员可以并处500元以上5000元以下罚款；有违法所得的，没收违法所得；并可以依照本办法第二十二条的规定征购所出卖或者赠送的档案。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_0a6927abf77a_36 := inBand 1000000 10000000
theorem rule_0a6927abf77a_36 (fen : Nat) :
    check_0a6927abf77a_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0a6927abf77a_36 999999, check_0a6927abf77a_36 1000000, check_0a6927abf77a_36 10000000, check_0a6927abf77a_36 10000001) =
    (false, true, true, false) := by decide

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文
第六十一条　用人单位违反本办法，有下列情形之一的，由人力资源社会保障等部门责令改正，并依法承担相应的法律责任：
（一）无正当理由拒不安排残疾人就业的；
（二）无正当理由解除或者终止与残疾职工签订的劳动合同、聘用合同的；
（三）未依法为残疾人缴纳社会保险费的；
（四）其他侵犯残疾人劳动权益的。
任一情形 · 「用人单位违反本办法，有下列情形之一的，由人力资源社会保障等部门责令改正，并依法承担相应的法律责任：」
-/
def check_d4c0b22ca88a_61 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d4c0b22ca88a_61 (x1 x2 x3 x4 : Bool) :
    check_d4c0b22ca88a_61 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d4c0b22ca88a_61, and_assoc]
example : (check_d4c0b22ca88a_61 false false false false, check_d4c0b22ca88a_61 false false false true, check_d4c0b22ca88a_61 true false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文
第二十四条　当事人申请鉴定应当向鉴定委员会提出书面申请，提供与鉴定有关的材料。鉴定收费办法由市卫生健康部门会同有关部门制定。
母婴保健医学技术鉴定委员会应当在接到申请之日起三十日内作出鉴定结论，并将鉴定书送达当事人。
日数余量 · 「三十日内」
-/
def check_2d953da17fac_24 := remaining .day 30
theorem rule_2d953da17fac_24 (used : Nat) :
    (∃ r : Int, check_2d953da17fac_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2d953da17fac_24 .day 29, check_2d953da17fac_24 .day 30, check_2d953da17fac_24 .day 31, check_2d953da17fac_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文
第三十四条　市、区人民政府或者卫生健康部门对有下列情形之一的单位和个人给予表彰或者奖励：
（一）在母婴保健的组织领导、监督管理和服务工作中做出显著成绩的；
（二）在研究推广母婴保健先进实用技术、普及母婴保健知识和宣传教育中作出突出贡献的；
（三）从事母婴保健工作二十年以上并尽职尽责的。
任一情形 · 「市、区人民政府或者卫生健康部门对有下列情形之一的单位和个人给予表彰或者奖励：」
-/
def check_2d953da17fac_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2d953da17fac_34 (x1 x2 x3 : Bool) :
    check_2d953da17fac_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2d953da17fac_34, and_assoc]
example : (check_2d953da17fac_34 false false false, check_2d953da17fac_34 false false true, check_2d953da17fac_34 true false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文
第十六条　消费者协会受理消费者的投诉后，应当对投诉事项进行调查、调解，经营者应当积极配合。经营者不接受调解或者不履行调解协议的，消费者协会可以根据消费者的要求，将案件移送有关行政部门处理。
有关行政部门对消费者的申诉或者消费者协会提请处理的案件，应当在接到申诉书或者消费者协会的建议书后10日内，作出是否受理的决定。决定受理的，应当在45日内作出处理决定。
对损害消费者合法权益的重大案件，有关行政部门可以公布处理结果。
日数余量 · 「10日内」
-/
def check_6a7f1ac0321c_16 := remaining .day 10
theorem rule_6a7f1ac0321c_16 (used : Nat) :
    (∃ r : Int, check_6a7f1ac0321c_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6a7f1ac0321c_16 .day 9, check_6a7f1ac0321c_16 .day 10, check_6a7f1ac0321c_16 .day 11, check_6a7f1ac0321c_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文
第二十六条　违反本办法规定的，由渔政监督管理机构予以处罚：
（一）违反本办法第九条第二款规定，在渔业生产过程中使用禁止使用的药品、饲料、饲料添加剂及其他化合物的，责令改正，并处1万元以上5万元以下罚款。
（二）违反本办法第十条规定，未按规定建立和保存水产养殖生产记录、水产养殖用药记录的，责令限期改正；逾期不改或者伪造记录的，处200元以上2000元以下罚款。
（三）违反本办法第十三条第三款规定，销售不符合质量安全标准水产品的，责令停止销售，追回已经销售的水产品，对违法销售的水产品进行无害化处理或者予以监督销毁，并没收违法所得，处2000元以上2万元以下罚款。
（四）违反本办法第十九条第二款、第三款规定，增殖放流水生动物和水生植物的水域、品种和质量不符合规定的，处50元以上500元以下罚款；情节严重的，处500元以上5000元以下罚款。
（五）违反本办法第二十一条第一款第七项规定，在禁止垂钓的水域垂钓的，责令停止违法行为，没收渔具，并可以处50元以上500元以下罚款。
有上述行为，属于违反环境保护、城市管理等法律法规的，由有关部门予以处罚。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_a9d6f84a4a88_26 := inBand 1000000 5000000
theorem rule_a9d6f84a4a88_26 (fen : Nat) :
    check_a9d6f84a4a88_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a9d6f84a4a88_26 999999, check_a9d6f84a4a88_26 1000000, check_a9d6f84a4a88_26 5000000, check_a9d6f84a4a88_26 5000001) =
    (false, true, true, false) := by decide

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文
第六十六条　负有突发事件应对管理职责的行政机关违反本办法规定，不履行或者未按照规定履行法定职责的，由其上级行政机关或者监察机关责令改正；有下列情形之一的，根据情节对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）违反本办法第十二条第二、三、四款规定，未制定应急预案的；
（二）违反本办法第十四条第一款规定，未按照规定制定应急预案的；
（三）违反本办法第十六条第一款规定，未对不符合突发事件应对需要的建筑物、构筑物和其他设施采取必要的防范措施，或者未制定改造计划的；
（四）违反本办法第十六条第二款规定，未设置应急避难场所标志，或者未按照有关规定向社会公布应急避难场所的；
（五）违反本办法第十八条第一款规定，未履行对危险源、危险区域管理职责的；
（六）违反本办法第二十五条规定，未组织应急管理培训的。
任一情形 · 「有下列情形之一的，根据情节对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_c747a087ce4a_66 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c747a087ce4a_66 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c747a087ce4a_66 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c747a087ce4a_66, and_assoc]
example : (check_c747a087ce4a_66 false false false false false false, check_c747a087ce4a_66 false false false false false true, check_c747a087ce4a_66 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文
第六十七条　有关单位有下列情形之一，未采取预防措施，导致发生较大、重大、特别重大突发事件或者突发事件危害扩大的，由市和区、县人民政府责令停产停业，暂扣或者吊销许可证或者营业执照，并处5万元以上20万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）违反本办法第十六条第三款规定，未对应急避难场所进行维护、管理，保证其正常使用的；
（二）违反本办法第十九条第二款规定，未建立安全巡检制度，或者未及时消除事故隐患的；
（三）违反本办法第二十条规定，未遵守有关安全管理规定的；
（四）违反本办法第二十一条第一款规定，未为公共交通工具配备报警装置和应急救援设备的。
前款规定的行为，其他法律、行政法规规定由人民政府有关部门依法决定处罚的，依照其规定执行。
罚款区间 · 「5万元以上20万元以下的罚款」
-/
def check_c747a087ce4a_67 := inBand 5000000 20000000
theorem rule_c747a087ce4a_67 (fen : Nat) :
    check_c747a087ce4a_67 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c747a087ce4a_67 4999999, check_c747a087ce4a_67 5000000, check_c747a087ce4a_67 20000000, check_c747a087ce4a_67 20000001) =
    (false, true, true, false) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第八十二条　行人有下列行为之一的，处10元罚款：
（一）违反交通信号、未走人行道或者未按照规定靠路边行走的；
（二）通过路口或者横过道路，未走人行横道或者过街设施的；
（三）在道路上使用滑板、滑轮、旱冰鞋等滑行工具的；
（四）在车行道内坐卧、停留、嬉闹的；
（五）在道路上有追车、抛物击车等妨碍道路交通安全的行为的；
（六）在机动车道上拦乘机动车的；
（七）跨越、倚坐道路隔离设施、扒车、强行拦车或者实施妨碍道路交通安全的其他行为的；
（八）通过铁路道口未按照管理人员指挥通行的；
（九）在车行道内行走或者兜售、发送物品的；
（十）未被交通信号放行的行人进入路口的。
任一情形 · 「行人有下列行为之一的，处10元罚款：」
-/
def check_b63be49b9f98_82 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_b63be49b9f98_82 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_b63be49b9f98_82 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_b63be49b9f98_82, and_assoc]
example : (check_b63be49b9f98_82 false false false false false false false false false false, check_b63be49b9f98_82 false false false false false false false false false true, check_b63be49b9f98_82 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第八十三条　乘车人有下列行为之一的，处10元罚款：
（一）违反规定在机动车道上从机动车左侧上下车的；
（二）开关车门时妨碍其他车辆和行人通行的；
（三）在机动车行驶中将身体任何部分伸出车外、跳车的；
（四）乘坐二轮摩托车未在后座正向骑坐的；
（五）乘坐货运机动车时，站立或者坐在车厢栏板上的；
（六）违反规定搭乘自行车、电动自行车、人力货运三轮车、残疾人机动轮椅车和轻便摩托车的。
任一情形 · 「乘车人有下列行为之一的，处10元罚款：」
-/
def check_b63be49b9f98_83 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b63be49b9f98_83 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b63be49b9f98_83 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b63be49b9f98_83, and_assoc]
example : (check_b63be49b9f98_83 false false false false false false, check_b63be49b9f98_83 false false false false false true, check_b63be49b9f98_83 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第八十四条　行人、乘车人有下列行为之一的，处20元罚款：
（一）行人违反限制通行规定的；
（二）乘车人向车外抛撒物品的；
（三）乘车人影响驾驶人安全驾驶的；
（四）乘车人未按照规定使用安全带的。
任一情形 · 「行人、乘车人有下列行为之一的，处20元罚款：」
-/
def check_b63be49b9f98_84 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b63be49b9f98_84 (x1 x2 x3 x4 : Bool) :
    check_b63be49b9f98_84 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b63be49b9f98_84, and_assoc]
example : (check_b63be49b9f98_84 false false false false, check_b63be49b9f98_84 false false false true, check_b63be49b9f98_84 true false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第八十六条　驾驶非机动车有下列行为之一的，处20元罚款：
（一）违反交通信号通行的；
（二）违反限制通行规定的；
（三）在非机动车道内逆向行驶或者违反规定在机动车道上行驶、停车滞留的；
（四）违反路口通行规定的；
（五）在人行道、人行横道上骑行的；
（六）未按照规定横过机动车道的；
（七）行经人行横道未避让行人的；
（八）突然猛拐或者在其他车辆之间穿行的；
（九）扶身并行、互相追逐或者曲折竞驶的；
（十）牵引、攀扶车辆或者被其他车辆牵引，双手离把或者手中持物的；
（十一）未被交通信号放行的非机动车进入路口的；
（十二）制动器失效在道路上骑行的。
任一情形 · 「驾驶非机动车有下列行为之一的，处20元罚款：」
-/
def check_b63be49b9f98_86 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_b63be49b9f98_86 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_b63be49b9f98_86 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_b63be49b9f98_86, and_assoc]
example : (check_b63be49b9f98_86 false false false false false false false false false false false false, check_b63be49b9f98_86 false false false false false false false false false false false true, check_b63be49b9f98_86 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第八十七条　驾驶非机动车有下列行为之一的，处20元罚款：
（一）未依法登记上路行驶的；
（二）违反载物规定的；
（三）违反载人规定的；
（四）独轮自行车、二人以上骑行的自行车上道路行驶的；
（五）在道路上学习驾驶的；
（六）驾驶残疾人机动轮椅车未携带行驶证的。
任一情形 · 「驾驶非机动车有下列行为之一的，处20元罚款：」
-/
def check_b63be49b9f98_87 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b63be49b9f98_87 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b63be49b9f98_87 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b63be49b9f98_87, and_assoc]
example : (check_b63be49b9f98_87 false false false false false false, check_b63be49b9f98_87 false false false false false true, check_b63be49b9f98_87 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第八十八条　驾驭畜力车有下列行为之一的，处20元罚款：
（一）违反限制通行规定的；
（二）未按照规定下车牵引牲畜的；
（三）未按照规定超车的；
（四）并行或者驾驭人离开车辆的；
（五）使用未驯服牲畜驾车、随车幼畜未拴系的；
（六）停放车辆时未拉紧车闸、拴系牲畜的。
任一情形 · 「驾驭畜力车有下列行为之一的，处20元罚款：」
-/
def check_b63be49b9f98_88 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b63be49b9f98_88 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b63be49b9f98_88 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b63be49b9f98_88, and_assoc]
example : (check_b63be49b9f98_88 false false false false false false, check_b63be49b9f98_88 false false false false false true, check_b63be49b9f98_88 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第九十一条　驾驶机动车有下列情形之一的，处50元罚款：
（一）未按照规定使用安全带的；
（二）驾驶摩托车未按照规定佩戴安全头盔的；
（三）车门、车厢未关好时行车的；
（四）未配备有效的灭火器具、反光的故障车警告标志的；
（五）进出停车场或者道路停车泊位妨碍其他车辆或者行人正常通行的。
任一情形 · 「驾驶机动车有下列情形之一的，处50元罚款：」
-/
def check_b63be49b9f98_91 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b63be49b9f98_91 (x1 x2 x3 x4 x5 : Bool) :
    check_b63be49b9f98_91 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b63be49b9f98_91, and_assoc]
example : (check_b63be49b9f98_91 false false false false false, check_b63be49b9f98_91 false false false false true, check_b63be49b9f98_91 true false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第九十二条　驾驶机动车有下列情形之一的，处100元罚款：
（一）未携带行驶证、驾驶证的；
（二）驾驶证丢失、损毁期间驾驶机动车的；
（三）驾驶摩托车时手离车把或者在车把上悬挂物品的；
（四）在机动车驾驶室的前后窗范围内悬挂、放置或者粘贴、喷涂妨碍安全驾驶的物品或者文字、图案的；
（五）公路营运客车、重型货车、半挂牵引车未按照规定安装或者使用行驶记录仪的；
（六）未按照规定粘贴或者悬挂实习标志的；
（七）道路施工养护、环卫清扫、设施维修及绿化等专业作业车辆不符合国家和本市的道路作业车辆安全标准的。
任一情形 · 「驾驶机动车有下列情形之一的，处100元罚款：」
-/
def check_b63be49b9f98_92 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b63be49b9f98_92 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b63be49b9f98_92 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b63be49b9f98_92, and_assoc]
example : (check_b63be49b9f98_92 false false false false false false false, check_b63be49b9f98_92 false false false false false false true, check_b63be49b9f98_92 true false false false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第九十四条　驾驶机动车有下列情形之一的，处100元罚款：
（一）行经交叉路口、环形路口、道路出入口或者进出、穿越道路未按照规定行车、停车或者让行的；
（二）通过无交通信号控制路口未减速让行的；
（三）通过无交通信号或者无管理人员的铁路道口未减速或者停车确认安全的；
（四）行经无交通信号的道路，遇行人横过道路未按照规定避让的。
任一情形 · 「驾驶机动车有下列情形之一的，处100元罚款：」
-/
def check_b63be49b9f98_94 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b63be49b9f98_94 (x1 x2 x3 x4 : Bool) :
    check_b63be49b9f98_94 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b63be49b9f98_94, and_assoc]
example : (check_b63be49b9f98_94 false false false false, check_b63be49b9f98_94 false false false true, check_b63be49b9f98_94 true false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第九十五条　机动车载人、载物有下列情形之一的，处100元罚款：
（一）非公路客运车辆载人超过核定人数未达到20%的；
（二）驾驶摩托车违反规定载人的；
（三）驾驶拖拉机违反规定载人的；
（四）载客汽车违反规定载货的；
（五）违反规定标准载物的；
（六）运载超限的不可解体物品，未按照公安机关交通管理部门的规定行驶的。
任一情形 · 「机动车载人、载物有下列情形之一的，处100元罚款：」
-/
def check_b63be49b9f98_95 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b63be49b9f98_95 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b63be49b9f98_95 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b63be49b9f98_95, and_assoc]
example : (check_b63be49b9f98_95 false false false false false false, check_b63be49b9f98_95 false false false false false true, check_b63be49b9f98_95 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第九十六条　驾驶机动车有下列情形之一的，处200元罚款：
（一）驾驶安全设施不齐全的车辆上道路行驶的；
（二）驾驶机件不符合机动车国家安全技术标准的机动车上道路行驶的；
（三）服用国家管制的精神药品或者麻醉药品后驾驶机动车的；
（四）患有妨碍安全驾驶机动车的疾病仍驾驶机动车的；
（五）使用他人机动车驾驶证的。
任一情形 · 「驾驶机动车有下列情形之一的，处200元罚款：」
-/
def check_b63be49b9f98_96 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b63be49b9f98_96 (x1 x2 x3 x4 x5 : Bool) :
    check_b63be49b9f98_96 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b63be49b9f98_96, and_assoc]
example : (check_b63be49b9f98_96 false false false false false, check_b63be49b9f98_96 false false false false true, check_b63be49b9f98_96 true false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第九十七条　驾驶机动车有下列情形之一的，处200元罚款：
（一）未悬挂机动车号牌的；
（二）未按照规定安装号牌的；
（三）故意遮挡或者污损机动车号牌的；
（四）机动车号牌不清晰或者不完整的；
（五）改变车身颜色、更换发动机、更换车身或者车架，未办理变更登记的；
（六）货运机动车及其挂车的车身或者车厢后未喷涂放大的牌号、放大的牌号不清晰的；
（七）大、中型客运机动车未按照规定喷涂准乘人数或者经营单位名称的；
（八）机动车未按照规定期限进行安全技术检验或者未放置有效的检验合格标志、保险标志、环保合格标志的；
（九）机动车喷涂、粘贴标识或者车身广告影响安全驾驶的；
（十）总质量在3.5吨以上的货运汽车、挂车，未按照规定安装侧、后防护装置的。
任一情形 · 「驾驶机动车有下列情形之一的，处200元罚款：」
-/
def check_b63be49b9f98_97 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_b63be49b9f98_97 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_b63be49b9f98_97 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_b63be49b9f98_97, and_assoc]
example : (check_b63be49b9f98_97 false false false false false false false false false false, check_b63be49b9f98_97 false false false false false false false false false true, check_b63be49b9f98_97 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第九十九条　驾驶机动车有下列情形之一的，处200元罚款：
（一）拨打、接听电话、观看电视的；
（二）下陡坡时熄火或者空档滑行的；
（三）连续驾驶超过4个小时，未停车休息或者停车休息时间少于20分钟的；
（四）警车、消防车、救护车、工程救险车违反规定使用警报器、标志灯具的；
（五）违反规定在应急车道内行驶或者停车的。
任一情形 · 「驾驶机动车有下列情形之一的，处200元罚款：」
-/
def check_b63be49b9f98_99 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b63be49b9f98_99 (x1 x2 x3 x4 x5 : Bool) :
    check_b63be49b9f98_99 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b63be49b9f98_99, and_assoc]
example : (check_b63be49b9f98_99 false false false false false, check_b63be49b9f98_99 false false false false true, check_b63be49b9f98_99 true false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第一百条　遇前方道路受阻或者前方车辆排队等候、缓慢行驶时，驾驶机动车有下列情形之一的，处200元罚款：
（一）违反规定进入路口的；
（二）违反规定在人行横道或者网状线区域内停车等候的；
（三）借道超车的；
（四）占用对面车道的；
（五）穿插等候车辆的；
（六）进入非机动车道、人行道行驶的。
任一情形 · 「遇前方道路受阻或者前方车辆排队等候、缓慢行驶时，驾驶机动车有下列情形之一的，处200元罚款：」
-/
def check_b63be49b9f98_100 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b63be49b9f98_100 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b63be49b9f98_100 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b63be49b9f98_100, and_assoc]
example : (check_b63be49b9f98_100 false false false false false false, check_b63be49b9f98_100 false false false false false true, check_b63be49b9f98_100 true false false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第一百零一条　驾驶机动车有下列情形之一的，处200元罚款：
（一）违反规定停放车辆的；
（二）违反规定临时停车的；
（三）出租汽车违反规定停车上下乘客的；
（四）出租汽车违反规定在道路上停车待客、揽客的；
（五）公共汽车、电车违反驶入停靠站规定的。
任一情形 · 「驾驶机动车有下列情形之一的，处200元罚款：」
-/
def check_b63be49b9f98_101 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b63be49b9f98_101 (x1 x2 x3 x4 x5 : Bool) :
    check_b63be49b9f98_101 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b63be49b9f98_101, and_assoc]
example : (check_b63be49b9f98_101 false false false false false, check_b63be49b9f98_101 false false false false true, check_b63be49b9f98_101 true false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第一百零二条　驾驶机动车发生故障或者事故，有下列情形之一的，处200元罚款：
（一）未按照规定开启危险报警闪光灯的；
（二）未按照规定设置警告标志的；
（三）夜间未开启示廓灯和后位灯的；
（四）发生交通事故后，未按照规定撤离现场，造成交通堵塞的；
（五）机动车发生故障后尚能移动，未移至不妨碍交通地点的。
任一情形 · 「驾驶机动车发生故障或者事故，有下列情形之一的，处200元罚款：」
-/
def check_b63be49b9f98_102 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b63be49b9f98_102 (x1 x2 x3 x4 x5 : Bool) :
    check_b63be49b9f98_102 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b63be49b9f98_102, and_assoc]
example : (check_b63be49b9f98_102 false false false false false, check_b63be49b9f98_102 false false false false true, check_b63be49b9f98_102 true false false false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第一百零三条　学习驾驶或者实习期间驾驶机动车，有下列行为之一的，处200元罚款：
（一）未按照指定路线、时间学习驾驶或者教练车乘坐无关人员的；
（二）在实习期间内驾驶禁止驾驶的机动车的；
（三）在实习期间内驾驶机动车在快速车道内行驶的。
任一情形 · 「学习驾驶或者实习期间驾驶机动车，有下列行为之一的，处200元罚款：」
-/
def check_b63be49b9f98_103 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b63be49b9f98_103 (x1 x2 x3 : Bool) :
    check_b63be49b9f98_103 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b63be49b9f98_103, and_assoc]
example : (check_b63be49b9f98_103 false false false, check_b63be49b9f98_103 false false true, check_b63be49b9f98_103 true false false) =
    (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第一百零四条　机动车在高速公路、城市快速路行驶，有下列行为之一的，处200元罚款：
（一）驾驶禁止驶入高速公路的机动车驶入高速公路的；
（二）非救援车、清障车在高速公路上拖曳、牵引机动车的；
（三）救援车、清障车执行救援、清障任务时，未开启示警灯和危险报警闪光灯的；
（四）行驶速度低于规定的最低时速的；
（五）未按照规定保持行车间距的；
（六）低能见度气象条件下未按照规定行驶的；
（七）倒车、逆行、穿越中央分隔带掉头或者在车行道内停车的；
（八）在匝道、加速车道或者减速车道上超车的；
（九）骑、轧车行道分界线或者在路肩上行驶的；
（十）试车或者学习驾驶机动车的；
（十一）货运机动车车厢内载人的；
（十二）二轮摩托车载人的。
任一情形 · 「机动车在高速公路、城市快速路行驶，有下列行为之一的，处200元罚款：」
-/
def check_b63be49b9f98_104 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_b63be49b9f98_104 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_b63be49b9f98_104 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_b63be49b9f98_104, and_assoc]
example : (check_b63be49b9f98_104 false false false false false false false false false false false false, check_b63be49b9f98_104 false false false false false false false false false false false true, check_b63be49b9f98_104 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文
第二十七条　审计人员不得有下列行为：
（一）接受被审计单位的馈赠、报酬、福利待遇；
（二）在被审计单位报销费用；
（三）参加被审计单位安排并支付费用的宴请、娱乐、旅游、出访等活动；
（四）在被审计单位为自己、亲友或者其他人谋取私利；
（五）其他可能影响审计工作客观、公正的行为。
禁止行为 · 「审计人员不得有下列行为：」
-/
def check_acffbde165ae_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_acffbde165ae_27 (x1 x2 x3 x4 x5 : Bool) :
    check_acffbde165ae_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_acffbde165ae_27, and_assoc]
example : (check_acffbde165ae_27 false false false false false, check_acffbde165ae_27 false false false false true, check_acffbde165ae_27 true false false false false) =
    (false, true, true) := by decide

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文
第三十一条　本规定自2019年7月1日起施行。
施行日 · 「本规定自2019年7月1日起施行。」
-/
def check_02061cc0a627_31 := reached 20190701
theorem rule_02061cc0a627_31 (d : Nat) (h : check_02061cc0a627_31 d) (later : Nat) (le : d ≤ later) :
    check_02061cc0a627_31 later := reached_later h le
example : ¬ check_02061cc0a627_31 20190630 ∧ check_02061cc0a627_31 20190701 := by
  unfold check_02061cc0a627_31 reached
  decide

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文
第三十七条　市和区人民政府以及有关部门，对有下列情形之一的单位或者个人，给予表彰、奖励：
（一）认真贯彻执行法律、法规和民族政策，为维护祖国统一，增进民族团结，维护社会稳定作出突出贡献的；
（二）在少数民族经济、文化、教育、科技等项工作中取得显著成绩的；
（三）在支援民族地区社会主义物质文明和精神文明建设事业中取得显著成绩的；
（四）长期从事民族工作，全心全意为各民族服务，并取得突出成绩的。
任一情形 · 「市和区人民政府以及有关部门，对有下列情形之一的单位或者个人，给予表彰、奖励：」
-/
def check_3a418b23f3a3_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3a418b23f3a3_37 (x1 x2 x3 x4 : Bool) :
    check_3a418b23f3a3_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3a418b23f3a3_37, and_assoc]
example : (check_3a418b23f3a3_37 false false false false, check_3a418b23f3a3_37 false false false true, check_3a418b23f3a3_37 true false false false) =
    (false, true, true) := by decide

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文
第三十九条　违反本条例第二十九条的规定，转让、出租、买卖、借用清真专用标志，经营非清真食品使用清真标志的，由市或者区民族事务行政部门对其清真标志予以撤除，并可处以200元以上2000元以下罚款。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_3a418b23f3a3_39 := inBand 20000 200000
theorem rule_3a418b23f3a3_39 (fen : Nat) :
    check_3a418b23f3a3_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3a418b23f3a3_39 19999, check_3a418b23f3a3_39 20000, check_3a418b23f3a3_39 200000, check_3a418b23f3a3_39 200001) =
    (false, true, true, false) := by decide

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文
第四十条　违反本条例第三十条第二款的规定，对清真食品的运输车辆、计量器具、储藏容器和加工、销售场地等未实行专用的，由市或者区民族事务行政部门责令立即改正，情节严重的可处以1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_3a418b23f3a3_40 := inBand 100000 1000000
theorem rule_3a418b23f3a3_40 (fen : Nat) :
    check_3a418b23f3a3_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3a418b23f3a3_40 99999, check_3a418b23f3a3_40 100000, check_3a418b23f3a3_40 1000000, check_3a418b23f3a3_40 1000001) =
    (false, true, true, false) := by decide

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文
第十九条　职业中介机构、职业技能培训机构、职业技能鉴定机构、用人单位违反本规定，以欺诈、伪造证明材料或者其他手段骗取补贴的，由人力资源和社会保障行政部门责令退回骗取的补贴，并处1万元以上5万元以下罚款，同时将违法行为信息记入企业信用信息系统。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_41920b4784ac_19 := inBand 1000000 5000000
theorem rule_41920b4784ac_19 (fen : Nat) :
    check_41920b4784ac_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_41920b4784ac_19 999999, check_41920b4784ac_19 1000000, check_41920b4784ac_19 5000000, check_41920b4784ac_19 5000001) =
    (false, true, true, false) := by decide

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文
第六十一条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_869b4067cc8c_61 := reached 20240301
theorem rule_869b4067cc8c_61 (d : Nat) (h : check_869b4067cc8c_61 d) (later : Nat) (le : d ≤ later) :
    check_869b4067cc8c_61 later := reached_later h le
example : ¬ check_869b4067cc8c_61 20240229 ∧ check_869b4067cc8c_61 20240301 := by
  unfold check_869b4067cc8c_61 reached
  decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第四十二条　发现检测结果不合格且涉及结构安全的，工程质量检测单位应当自出具报告之日起2个工作日内，报告住房城乡建设或者其他专业工程行政主管部门。行政主管部门应当及时进行处理。
任何单位不得篡改或者伪造检测报告。
工作日数余量 · 「自出具报告之日起2个工作日内」
-/
def check_635dcb8af2d1_42 := remaining .workday 2
theorem rule_635dcb8af2d1_42 (used : Nat) :
    (∃ r : Int, check_635dcb8af2d1_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_635dcb8af2d1_42 .workday 1, check_635dcb8af2d1_42 .workday 2, check_635dcb8af2d1_42 .workday 3, check_635dcb8af2d1_42 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第四十六条　建设工程发生涉及结构安全的重大工程质量问题的，建设、施工、监理单位应当自发现之日起3日内报告住房城乡建设或者其他专业工程行政主管部门。
日数余量 · 「自发现之日起3日内」
-/
def check_635dcb8af2d1_46 := remaining .day 3
theorem rule_635dcb8af2d1_46 (used : Nat) :
    (∃ r : Int, check_635dcb8af2d1_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_635dcb8af2d1_46 .day 2, check_635dcb8af2d1_46 .day 3, check_635dcb8af2d1_46 .day 4, check_635dcb8af2d1_46 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第七十四条　违反本条例第九条规定，勘察单位勘探、测试、测量和试验原始记录不真实、准确、完备或者签署不齐全的，由规划行政主管部门责令改正，处1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_635dcb8af2d1_74 := inBand 1000000 3000000
theorem rule_635dcb8af2d1_74 (fen : Nat) :
    check_635dcb8af2d1_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_635dcb8af2d1_74 999999, check_635dcb8af2d1_74 1000000, check_635dcb8af2d1_74 3000000, check_635dcb8af2d1_74 3000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第七十六条　违反本条例第十四条规定，工程质量检测单位、房屋安全鉴定单位未按照有关法律法规、工程建设标准开展检测、鉴定活动的，由住房城乡建设行政主管部门责令改正，处1万元以上3万元以下的罚款，暂停承接相关业务3个月至9个月。
工程质量检测单位、房屋安全鉴定单位出具虚假、错误检测、鉴定报告的，由住房城乡建设行政主管部门责令改正，处5万元以上10万元以下的罚款，一年内暂停承接工程质量检测、房屋安全鉴定业务；情节严重的，依法吊销资质证书。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_635dcb8af2d1_76 := inBand 1000000 3000000
theorem rule_635dcb8af2d1_76 (fen : Nat) :
    check_635dcb8af2d1_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_635dcb8af2d1_76 999999, check_635dcb8af2d1_76 1000000, check_635dcb8af2d1_76 3000000, check_635dcb8af2d1_76 3000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第七十七条　违反本条例第十五条规定，工程监测单位未按照有关法律法规、工程建设强制性标准和施工图设计文件实施监测的，由规划行政主管部门责令改正，处1万元以上3万元以下的罚款，一年内暂停承接相关项目监测业务。
工程监测单位伪造监测数据，或者出具虚假监测报告的，由规划行政主管部门责令改正，处5万元以上10万元以下的罚款，一年内暂停承接全部监测业务；情节严重的，依法吊销资质证书。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_635dcb8af2d1_77 := inBand 1000000 3000000
theorem rule_635dcb8af2d1_77 (fen : Nat) :
    check_635dcb8af2d1_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_635dcb8af2d1_77 999999, check_635dcb8af2d1_77 1000000, check_635dcb8af2d1_77 3000000, check_635dcb8af2d1_77 3000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第七十八条　违反本条例第十六条第二款、第十八条第二款、第二十六条规定，建设、勘察、设计、施工、监理等单位的项目负责人，供应涉及建筑主体和承重结构材料的单位的法定代表人未签署工程质量终身责任承诺书，或者建设单位未提交工程质量终身责任承诺书的，由住房城乡建设、规划或者专业工程行政主管部门责令限期改正，逾期未改正的，处1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_635dcb8af2d1_78 := inBand 1000000 3000000
theorem rule_635dcb8af2d1_78 (fen : Nat) :
    check_635dcb8af2d1_78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_635dcb8af2d1_78 999999, check_635dcb8af2d1_78 1000000, check_635dcb8af2d1_78 3000000, check_635dcb8af2d1_78 3000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第七十九条　违反本条例第十七条第二款规定，预拌混凝土生产单位未进行配合比设计或者未按照配合比通知单生产、使用未经检验或者检验不合格的原材料、供应未经验收或者验收不合格的预拌混凝土的，由住房城乡建设或者其他行政主管部门责令改正，处10万元以上20万元以下的罚款；情节严重的，责令停业整顿或者吊销资质证书。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def check_635dcb8af2d1_79 := inBand 10000000 20000000
theorem rule_635dcb8af2d1_79 (fen : Nat) :
    check_635dcb8af2d1_79 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_635dcb8af2d1_79 9999999, check_635dcb8af2d1_79 10000000, check_635dcb8af2d1_79 20000000, check_635dcb8af2d1_79 20000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第八十条　违反本条例第二十条规定，从事工程建设活动的专业技术人员签署虚假、错误技术文件的，由住房城乡建设、规划或者专业工程行政主管部门责令改正，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_635dcb8af2d1_80 := inBand 1000000 5000000
theorem rule_635dcb8af2d1_80 (fen : Nat) :
    check_635dcb8af2d1_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_635dcb8af2d1_80 999999, check_635dcb8af2d1_80 1000000, check_635dcb8af2d1_80 5000000, check_635dcb8af2d1_80 5000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第八十一条　违反本条例第二十一条、第二十二条规定，建设工程有关单位有下列情形之一的，由住房城乡建设、规划或者专业工程行政主管部门责令改正，处1万元以上5万元以下的罚款：
（一）使用不具备相应专业技术资格或者注册执业资格人员的；
（二）使用未按照规定接受继续教育的专业技术人员的；
（三）使用未通过培训考核的关键岗位专业技术人员的；
（四）使用未通过培训考核的一线作业人员的；
（五）未建立一线作业人员教育培训制度，或者未按照教育培训制度定期对一线作业人员开展职业技能培训的。
任一情形 · 「违反本条例第二十一条、第二十二条规定，建设工程有关单位有下列情形之一的，由住房城乡建设、规划或者专业工程行政主管部门责令改正，处1万元以上5万元以下的罚款：」
-/
def check_635dcb8af2d1_81 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_635dcb8af2d1_81 (x1 x2 x3 x4 x5 : Bool) :
    check_635dcb8af2d1_81 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_635dcb8af2d1_81, and_assoc]
example : (check_635dcb8af2d1_81 false false false false false, check_635dcb8af2d1_81 false false false false true, check_635dcb8af2d1_81 true false false false false) =
    (false, true, true) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第八十五条　违反本条例第三十六条、第四十一条规定，监理单位未对关键部位和关键工序进行旁站，或者见证过程弄虚作假的，由住房城乡建设或者专业工程行政主管部门责令改正，处3万元以上10万元以下的罚款。
罚款区间 · 「3万元以上10万元以下的罚款」
-/
def check_635dcb8af2d1_85 := inBand 3000000 10000000
theorem rule_635dcb8af2d1_85 (fen : Nat) :
    check_635dcb8af2d1_85 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_635dcb8af2d1_85 2999999, check_635dcb8af2d1_85 3000000, check_635dcb8af2d1_85 10000000, check_635dcb8af2d1_85 10000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第八十六条　违反本条例第三十九条规定，建设单位采购混凝土预制构件、钢筋和钢结构构件，未组织进场检验的，由住房城乡建设或者专业工程行政主管部门责令改正，处10万以上20万以下的罚款；建设单位采购的建筑材料、建筑构配件和设备不合格且用于工程的，由住房城乡建设或者专业工程行政主管部门责令改正，处20万元以上50万元以下的罚款。
罚款区间 · 「20万元以上50万元以下的罚款」
-/
def check_635dcb8af2d1_86 := inBand 20000000 50000000
theorem rule_635dcb8af2d1_86 (fen : Nat) :
    check_635dcb8af2d1_86 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_635dcb8af2d1_86 19999999, check_635dcb8af2d1_86 20000000, check_635dcb8af2d1_86 50000000, check_635dcb8af2d1_86 50000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第八十七条　违反本条例第四十条第一款、第四十四条规定，施工单位有下列行为之一的，由住房城乡建设或者专业工程行政主管部门责令改正，处3万元以上10万元以下的罚款；造成质量事故的，责令停业整顿，降低资质等级或者吊销资质证书：
（一）使用未经监理单位审查的建筑材料、建筑构配件和设备、预拌混凝土、混凝土预制构件及有关专业工程材料的；
（二）对送检样品或者进场检验弄虚作假的；
（三）隐蔽工程、检验批、分项工程、分部工程未经监理单位验收或者验收不合格，进行下一工序施工的。
罚款区间 · 「3万元以上10万元以下的罚款」
-/
def check_635dcb8af2d1_87 := inBand 3000000 10000000
theorem rule_635dcb8af2d1_87 (fen : Nat) :
    check_635dcb8af2d1_87 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_635dcb8af2d1_87 2999999, check_635dcb8af2d1_87 3000000, check_635dcb8af2d1_87 10000000, check_635dcb8af2d1_87 10000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第八十八条　违反本条例第四十一条规定，建设单位未按照规定委托检测单位进行检测的，由住房城乡建设或者专业工程行政主管部门责令改正，处10万元以上30万元以下的罚款。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_635dcb8af2d1_88 := inBand 10000000 30000000
theorem rule_635dcb8af2d1_88 (fen : Nat) :
    check_635dcb8af2d1_88 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_635dcb8af2d1_88 9999999, check_635dcb8af2d1_88 10000000, check_635dcb8af2d1_88 30000000, check_635dcb8af2d1_88 30000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第八十九条　违反本条例第四十二条第二款规定，篡改或者伪造检测报告的，由住房城乡建设或者专业工程行政主管部门责令改正，处3万元以上10万元以下的罚款。
罚款区间 · 「3万元以上10万元以下的罚款」
-/
def check_635dcb8af2d1_89 := inBand 3000000 10000000
theorem rule_635dcb8af2d1_89 (fen : Nat) :
    check_635dcb8af2d1_89 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_635dcb8af2d1_89 2999999, check_635dcb8af2d1_89 3000000, check_635dcb8af2d1_89 10000000, check_635dcb8af2d1_89 10000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第九十条　违反本条例第四十三条第二款和第三款、第四十四条第二款、第四十五条规定，监理单位未要求施工单位立即停工整改，或者施工单位拒不停工整改时未报告的，由住房城乡建设或者专业工程行政主管部门责令改正，处1万元以上5万元以下的罚款。
施工单位不执行监理单位停工整改要求的，由住房城乡建设或者专业工程行政主管部门责令改正，处3万元以上10万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_635dcb8af2d1_90 := inBand 1000000 5000000
theorem rule_635dcb8af2d1_90 (fen : Nat) :
    check_635dcb8af2d1_90 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_635dcb8af2d1_90 999999, check_635dcb8af2d1_90 1000000, check_635dcb8af2d1_90 5000000, check_635dcb8af2d1_90 5000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第九十一条　违反本条例第四十四条第二款、第四十七条第一款规定，监理单位将不合格的隐蔽工程、检验批、分项工程和分部工程按照合格进行验收，或者在单位工程质量竣工预验收中将质量不合格工程按照质量合格工程预验收的，由住房城乡建设或者专业工程行政主管部门责令改正，处3万元以上10万元以下的罚款。
罚款区间 · 「3万元以上10万元以下的罚款」
-/
def check_635dcb8af2d1_91 := inBand 3000000 10000000
theorem rule_635dcb8af2d1_91 (fen : Nat) :
    check_635dcb8af2d1_91 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_635dcb8af2d1_91 2999999, check_635dcb8af2d1_91 3000000, check_635dcb8af2d1_91 10000000, check_635dcb8af2d1_91 10000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第九十二条　违反本条例第四十六条规定，建设、施工、监理单位未在3日内报告涉及结构安全的重大工程质量问题的，由住房城乡建设或者专业工程行政主管部门责令改正，处3万元以上10万元以下的罚款。
罚款区间 · 「3万元以上10万元以下的罚款」
-/
def check_635dcb8af2d1_92 := inBand 3000000 10000000
theorem rule_635dcb8af2d1_92 (fen : Nat) :
    check_635dcb8af2d1_92 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_635dcb8af2d1_92 2999999, check_635dcb8af2d1_92 3000000, check_635dcb8af2d1_92 10000000, check_635dcb8af2d1_92 10000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第九十六条　违反本条例第五十四条规定，建设单位未履行质量保修义务的，由住房城乡建设或者专业工程行政主管部门责令改正，处10万元以上50万元以下的罚款，并对质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「10万元以上50万元以下的罚款」
-/
def check_635dcb8af2d1_96 := inBand 10000000 50000000
theorem rule_635dcb8af2d1_96 (fen : Nat) :
    check_635dcb8af2d1_96 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_635dcb8af2d1_96 9999999, check_635dcb8af2d1_96 10000000, check_635dcb8af2d1_96 50000000, check_635dcb8af2d1_96 50000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第九十七条　违反本条例第五十五条第一款规定，建设单位未向房屋建筑所有权人提供房屋建筑质量保证书或者使用说明书的，由住房城乡建设或者专业工程行政主管部门责令改正，并可以处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_635dcb8af2d1_97 := inBand 1000000 5000000
theorem rule_635dcb8af2d1_97 (fen : Nat) :
    check_635dcb8af2d1_97 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_635dcb8af2d1_97 999999, check_635dcb8af2d1_97 1000000, check_635dcb8af2d1_97 5000000, check_635dcb8af2d1_97 5000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第九十九条　违反本条例第六十一条第二款规定，任何单位任意压缩合理勘察、设计周期或者施工工期的，由住房城乡建设、规划或者专业工程行政主管部门责令改正，处20万元以上50万元以下的罚款。
罚款区间 · 「20万元以上50万元以下的罚款」
-/
def check_635dcb8af2d1_99 := inBand 20000000 50000000
theorem rule_635dcb8af2d1_99 (fen : Nat) :
    check_635dcb8af2d1_99 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_635dcb8af2d1_99 19999999, check_635dcb8af2d1_99 20000000, check_635dcb8af2d1_99 50000000, check_635dcb8af2d1_99 50000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第一百条　违反本条例第六十三条第二款规定，从事住宅工程房地产开发的建设单位未按照规定办理住宅工程质量保修担保的，由住房城乡建设行政主管部门责令限期改正，逾期未改正的，处10万元以上30万元以下的罚款。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_635dcb8af2d1_100 := inBand 10000000 30000000
theorem rule_635dcb8af2d1_100 (fen : Nat) :
    check_635dcb8af2d1_100 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_635dcb8af2d1_100 9999999, check_635dcb8af2d1_100 10000000, check_635dcb8af2d1_100 30000000, check_635dcb8af2d1_100 30000001) =
    (false, true, true, false) := by decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文
第一百零一条　违反本条例第六十四条第三款规定，建设单位未及时出具撤销保函申请书或者返还保证金的，由住房城乡建设或者专业工程行政主管部门责令限期改正，逾期未改正的，处10万元以上50万元以下的罚款。
罚款区间 · 「10万元以上50万元以下的罚款」
-/
def check_635dcb8af2d1_101 := inBand 10000000 50000000
theorem rule_635dcb8af2d1_101 (fen : Nat) :
    check_635dcb8af2d1_101 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_635dcb8af2d1_101 9999999, check_635dcb8af2d1_101 10000000, check_635dcb8af2d1_101 50000000, check_635dcb8af2d1_101 50000001) =
    (false, true, true, false) := by decide

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文
第二十八条　任何组织和个人不得有下列行为：
（一）未经志愿者、志愿服务对象本人同意，公开或者泄露其有关信息；
（二）向志愿服务对象收取或者变相收取报酬；
（三）以志愿服务名义从事非法、营利、违背社会公德及与志愿服务无关的活动；
（四）伪造志愿服务记录、出具虚假记录证明。
禁止行为 · 「任何组织和个人不得有下列行为：」
-/
def check_1c2eccfbe339_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c2eccfbe339_28 (x1 x2 x3 x4 : Bool) :
    check_1c2eccfbe339_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c2eccfbe339_28, and_assoc]
example : (check_1c2eccfbe339_28 false false false false, check_1c2eccfbe339_28 false false false true, check_1c2eccfbe339_28 true false false false) =
    (false, true, true) := by decide

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文
第四十七条　有下列情形之一的，由民政部门依法查处：
（一）志愿服务组织未经志愿者和志愿服务对象本人同意，公开或者泄露其有关信息的；
（二）志愿者、志愿服务组织向志愿服务对象收取或者变相收取报酬的；
（三）志愿服务组织不依法记录志愿服务信息或者出具志愿服务记录证明的。
任一情形 · 「有下列情形之一的，由民政部门依法查处：」
-/
def check_1c2eccfbe339_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1c2eccfbe339_47 (x1 x2 x3 : Bool) :
    check_1c2eccfbe339_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1c2eccfbe339_47, and_assoc]
example : (check_1c2eccfbe339_47 false false false, check_1c2eccfbe339_47 false false true, check_1c2eccfbe339_47 true false false) =
    (false, true, true) := by decide

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文
第五十条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_1c2eccfbe339_50 := reached 20210301
theorem rule_1c2eccfbe339_50 (d : Nat) (h : check_1c2eccfbe339_50 d) (later : Nat) (le : d ≤ later) :
    check_1c2eccfbe339_50 later := reached_later h le
example : ¬ check_1c2eccfbe339_50 20210228 ∧ check_1c2eccfbe339_50 20210301 := by
  unfold check_1c2eccfbe339_50 reached
  decide

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文
第二十五条　为举办商品交易、产品展销、商业庆典等临时性商业活动设置临时性商业户外广告设施的，应当符合临时性商业户外广告设施的设置要求，其设置范围不得超出活动举办场所；没有活动举办场所的，不得设置。
临时性商业户外广告设施应当于活动结束后二日内撤除。
日数余量 · 「二日内」
-/
def check_a7be32fafc73_25 := remaining .day 2
theorem rule_a7be32fafc73_25 (used : Nat) :
    (∃ r : Int, check_a7be32fafc73_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_a7be32fafc73_25 .day 1, check_a7be32fafc73_25 .day 2, check_a7be32fafc73_25 .day 3, check_a7be32fafc73_25 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文
第五十七条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_a7be32fafc73_57 := reached 20210901
theorem rule_a7be32fafc73_57 (d : Nat) (h : check_a7be32fafc73_57 d) (later : Nat) (le : d ≤ later) :
    check_a7be32fafc73_57 later := reached_later h le
example : ¬ check_a7be32fafc73_57 20210831 ∧ check_a7be32fafc73_57 20210901 := by
  unfold check_a7be32fafc73_57 reached
  decide

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文
第五十三条　本条例自2026年4月1日起施行。
施行日 · 「本条例自2026年4月1日起施行。」
-/
def check_0358d2cfdd3e_53 := reached 20260401
theorem rule_0358d2cfdd3e_53 (d : Nat) (h : check_0358d2cfdd3e_53 d) (later : Nat) (le : d ≤ later) :
    check_0358d2cfdd3e_53 later := reached_later h le
example : ¬ check_0358d2cfdd3e_53 20260331 ∧ check_0358d2cfdd3e_53 20260401 := by
  unfold check_0358d2cfdd3e_53 reached
  decide

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文
第十条　在技术交易活动中，禁止下列行为：
（一）非法垄断技术和妨碍技术进步的；
（二）侵犯他人专利权、技术秘密以及其他科技成果权的；
（三）作虚假广告、宣传的；
（四）串通投标的；
（五）以欺诈、胁迫等手段签订技术合同的；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，禁止下列行为：」
-/
def check_c045ca4c6261_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c045ca4c6261_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c045ca4c6261_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c045ca4c6261_10, and_assoc]
example : (check_c045ca4c6261_10 false false false false false false, check_c045ca4c6261_10 false false false false false true, check_c045ca4c6261_10 true false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
