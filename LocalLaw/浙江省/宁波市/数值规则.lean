import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文
第九条　保税区内的行政管理机构权限内的行政许可实行限时办理制度，除可以当场作出决定的外，应当自受理之日起三个工作日内作出行政许可决定。对符合条件的，依法作出准予行政许可的书面决定；对不符合条件的，依法作出不予行政许可的书面决定，并说明理由。
在前款规定的期限内不能作出行政许可决定的，经行政管理机构负责人批准，可以延长不超过十个工作日的办理期限，延长期限的理由应当告知申请人。
法律、法规对作出行政许可决定的期限有特别规定的，从其规定。
期限余量 · 「自受理之日起三个工作日内」
-/
def left_4028abcc612777930161280d2ba34da5 := remaining .workday 3
theorem rule_4028abcc612777930161280d2ba34da5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280d2ba34da5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc612777930161280d2ba34da5 .workday 2, left_4028abcc612777930161280d2ba34da5 .workday 3, left_4028abcc612777930161280d2ba34da5 .workday 4, left_4028abcc612777930161280d2ba34da5 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文
第十一条　被授予专利权的单位，应当自专利权公告之日起九十日内发给发明人或者设计人奖金。一项发明专利的奖金最低不少于二千元；一项实用新型专利或者外观设计专利的奖金最低不少于五百元。
由于发明人或者设计人的建议被其所属单位采纳而完成的发明创造，被授予专利权的单位应当发给奖金。
发给发明人或者设计人的奖金，企业可以计入成本，事业单位可以从事业费中列支。
期限余量 · 「自专利权公告之日起九十日内」
-/
def left_4028abcc612777930161286e8d192cc5 := remaining .day 90
theorem rule_4028abcc612777930161286e8d192cc5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286e8d192cc5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc612777930161286e8d192cc5 .day 89, left_4028abcc612777930161286e8d192cc5 .day 90, left_4028abcc612777930161286e8d192cc5 .day 91, left_4028abcc612777930161286e8d192cc5 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文
第十五条　市人大常委会代表工作机构应通过网络平台、手机短信、电子邮件等途径向代表和各代表中心组及时告知交办结果。代表对交办结果有不同意见的，可以自告知交办结果之日起十日内向市人大常委会代表工作机构提出，也可以通过代表中心组向市人大常委会代表工作机构提出。市人大常委会代表工作机构会同有关机关、组织研究后及时向代表反馈处理情况。
期限余量 · 「自告知交办结果之日起十日内」
-/
def left_4028abcc612777930161286fa0182dc2 := remaining .day 10
theorem rule_4028abcc612777930161286fa0182dc2 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286fa0182dc2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161286fa0182dc2 .day 9, left_4028abcc612777930161286fa0182dc2 .day 10, left_4028abcc612777930161286fa0182dc2 .day 11, left_4028abcc612777930161286fa0182dc2 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文
第十三条　设立、变更、撤销人民调解委员会或者调解工作室以及人民调解委员会选任、聘任、罢免和解聘调解员的，其设立单位应当在三十个工作日内向所在地县（市）区司法行政机关办理备案，并提交人民调解委员会名称、组成人员和办公地点等相关的材料。
县（市）区司法行政机关应当及时将备案情况通报所在地基层人民法院，并及时在其网站上公布人民调解委员会和人民调解员相关信息。
行业性、专业性人民调解委员会的备案及备案情况通报工作由相关司法行政机关负责。
期限余量 · 「三十个工作日内」
-/
def left_4028abcc612777930161280f093e4f68 := remaining .workday 30
theorem rule_4028abcc612777930161280f093e4f68 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280f093e4f68 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc612777930161280f093e4f68 .workday 29, left_4028abcc612777930161280f093e4f68 .workday 30, left_4028abcc612777930161280f093e4f68 .workday 31, left_4028abcc612777930161280f093e4f68 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文
第三十五条　人力资源和社会保障主管部门自收到工资集体协议文本等材料之日起十五日内未提出异议的，工资集体协议即行生效。提出异议的，企业方代表和职工方代表应当及时对异议部分进行协商修改，并重新报送。
企业应当自工资集体协议生效之日起五个工作日内向全体职工公布。职工方应当将工资集体协议文本报上一级工会备案。
期限余量 · 「自工资集体协议生效之日起五个工作日内」
-/
def left_2c90e5bb617a3f0f0161f3ff361f1ab2 := remaining .workday 5
theorem rule_2c90e5bb617a3f0f0161f3ff361f1ab2 (used : Nat) :
    (∃ r : Int, left_2c90e5bb617a3f0f0161f3ff361f1ab2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_2c90e5bb617a3f0f0161f3ff361f1ab2 .workday 4, left_2c90e5bb617a3f0f0161f3ff361f1ab2 .workday 5, left_2c90e5bb617a3f0f0161f3ff361f1ab2 .workday 6, left_2c90e5bb617a3f0f0161f3ff361f1ab2 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第二十六条　业主大会修改业主大会议事规则、管理规约或者调整业主委员会成员的，业主委员会应当自业主大会决定作出之日起三十日内，将业主大会决定报送所在地的镇（乡）人民政府、街道办事处备案。
期限余量 · 「自业主大会决定作出之日起三十日内」
-/
def left_ff8081819dba1254019dcde082a82d4b := remaining .day 30
theorem rule_ff8081819dba1254019dcde082a82d4b (used : Nat) :
    (∃ r : Int, left_ff8081819dba1254019dcde082a82d4b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819dba1254019dcde082a82d4b .day 29, left_ff8081819dba1254019dcde082a82d4b .day 30, left_ff8081819dba1254019dcde082a82d4b .day 31, left_ff8081819dba1254019dcde082a82d4b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文
第三十条　违反本条例第十四条规定，从事排放、倾倒污染物或者清洗污染物容器等活动的，由生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处以罚款；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）违反第一项规定，处十万元以上一百万元以下罚款；情节严重的，报经县级以上人民政府批准，责令停业、关闭；
（二）违反第二项、第三项规定，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081819014e99a01905e181b32358a := inBand 2000000 20000000
theorem rule_ff8081819014e99a01905e181b32358a (fen : Nat) :
    fine_ff8081819014e99a01905e181b32358a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819014e99a01905e181b32358a 1999999, fine_ff8081819014e99a01905e181b32358a 2000000, fine_ff8081819014e99a01905e181b32358a 20000000, fine_ff8081819014e99a01905e181b32358a 20000001) =
    (false, true, true, false) := by decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文
第四十三条　违反本条例第十二条第二款规定，建设单位未配套建设二次供水设施的，由供水主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80818187c29b140187e597a590569b := inBand 1000000 10000000
theorem rule_ff80818187c29b140187e597a590569b (fen : Nat) :
    fine_ff80818187c29b140187e597a590569b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818187c29b140187e597a590569b 999999, fine_ff80818187c29b140187e597a590569b 1000000, fine_ff80818187c29b140187e597a590569b 10000000, fine_ff80818187c29b140187e597a590569b 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文
第二十六条　各级人民政府及职能部门、其他履行公共管理职能的组织，应当按照有关规定做好政务信息公开工作。
除法律、法规另有规定外，凡涉及经济社会管理、提供公共服务以及其他与公众密切相关的政务信息，有关单位应当自制作或获得该信息之日起十日内在政府门户网站或有关子网站上予以公开。
期限余量 · 「自制作或获得该信息之日起十日内」
-/
def left_4028abcc6127779301612808eb884ad6 := remaining .day 10
theorem rule_4028abcc6127779301612808eb884ad6 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612808eb884ad6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612808eb884ad6 .day 9, left_4028abcc6127779301612808eb884ad6 .day 10, left_4028abcc6127779301612808eb884ad6 .day 11, left_4028abcc6127779301612808eb884ad6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文
第四十三条　违反本条例第三十条规定，公共停车场经营者擅自停止经营的，由城市管理部门责令限期改正，可以处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161286cdccd2b3e := inBand 1000000 3000000
theorem rule_4028abcc612777930161286cdccd2b3e (fen : Nat) :
    fine_4028abcc612777930161286cdccd2b3e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161286cdccd2b3e 999999, fine_4028abcc612777930161286cdccd2b3e 1000000, fine_4028abcc612777930161286cdccd2b3e 3000000, fine_4028abcc612777930161286cdccd2b3e 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文
第四十二条　违反本条例第十八条规定，全民健身设施管理维护责任单位未履行相关管理维护职责的，按照下列规定分别予以处理：
（一）属于公共体育设施的，由体育主管部门责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分；
（二）属于其他全民健身设施并向公众开放的，由体育主管部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817a9a35ae017aae224b6e7d76 := inBand 100000 500000
theorem rule_ff8081817a9a35ae017aae224b6e7d76 (fen : Nat) :
    fine_ff8081817a9a35ae017aae224b6e7d76 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817a9a35ae017aae224b6e7d76 99999, fine_ff8081817a9a35ae017aae224b6e7d76 100000, fine_ff8081817a9a35ae017aae224b6e7d76 500000, fine_ff8081817a9a35ae017aae224b6e7d76 500001) =
    (false, true, true, false) := by decide

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文
第三十条　公共汽车客运管理机构应当加强对公共汽车运营活动的监督检查。监督检查人员应当持有行政执法证件。
公共汽车客运管理机构和经营者应当建立投诉受理制度，接受乘客的投诉。公共汽车客运管理机构应当自受理乘客投诉之日起十日内作出答复，经营者应当自受理乘客投诉之日起七日内作出答复。
期限余量 · 「自受理乘客投诉之日起七日内」
-/
def left_4028abcc612777930161286bacc92a22 := remaining .day 7
theorem rule_4028abcc612777930161286bacc92a22 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286bacc92a22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161286bacc92a22 .day 6, left_4028abcc612777930161286bacc92a22 .day 7, left_4028abcc612777930161286bacc92a22 .day 8, left_4028abcc612777930161286bacc92a22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文
第二十四条　违反本规定第十五条第三款，非法制造、贩卖辅警工作证件、制式服装和标识的，由公安机关予以没收，并处五千元以上五万元以下罚款；非法持有、使用辅警工作证件、制式服装和标识的，由公安机关予以没收，并处一千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808081752b7d4301769387c42224d4 := inBand 100000 1000000
theorem rule_ff808081752b7d4301769387c42224d4 (fen : Nat) :
    fine_ff808081752b7d4301769387c42224d4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081752b7d4301769387c42224d4 99999, fine_ff808081752b7d4301769387c42224d4 100000, fine_ff808081752b7d4301769387c42224d4 1000000, fine_ff808081752b7d4301769387c42224d4 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市公筷使用规定》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f31c72731250
原文
第八条　违反本规定第四条第一款、第二款规定，餐饮服务提供者未按规定配备公筷的，由商务、文广旅游等行业主管部门责令改正；拒不改正的，处二十元以上二百元以下罚款，并将相关情况纳入餐饮服务行业监管信息。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff80818182ee3a4d0182f31c72731250 := inBand 2000 20000
theorem rule_ff80818182ee3a4d0182f31c72731250 (fen : Nat) :
    fine_ff80818182ee3a4d0182f31c72731250 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff80818182ee3a4d0182f31c72731250 1999, fine_ff80818182ee3a4d0182f31c72731250 2000, fine_ff80818182ee3a4d0182f31c72731250 20000, fine_ff80818182ee3a4d0182f31c72731250 20001) =
    (false, true, true, false) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文
第十九条　重点管理区内，有下列情形之一的，养犬人应当自相关事项发生之日起三十日内，申请办理变更登记或者注销登记：
（一）养犬地、养犬人变更；
（二）犬只死亡、失踪；
（三）放弃饲养并将犬只送至犬只收容留检场所。
期限余量 · 「自相关事项发生之日起三十日内」
-/
def left_ff8080817355b38701735a4d84820760 := remaining .day 30
theorem rule_ff8080817355b38701735a4d84820760 (used : Nat) :
    (∃ r : Int, left_ff8080817355b38701735a4d84820760 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080817355b38701735a4d84820760 .day 29, left_ff8080817355b38701735a4d84820760 .day 30, left_ff8080817355b38701735a4d84820760 .day 31, left_ff8080817355b38701735a4d84820760 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文
第三十五条　违反本条例第十六条规定，由再生资源回收主管部门按照下列规定处理：
（一）违反第二项规定，在回收站点内从事回收物品的清洗、拆解等加工业务的，责令改正；拒不改正的，对单位处二千元以上一万元以下罚款，对个人处五百元以上一千元以下罚款；
（二）违反第三项规定，经营者未及时清运回收物品或者未保持回收设施正常运行的，责令改正；拒不改正的，对单位处一千元以上五千元以下罚款，对个人处二百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817fd9834101804ef8f5bf71f5 := inBand 100000 500000
theorem rule_ff8081817fd9834101804ef8f5bf71f5 (fen : Nat) :
    fine_ff8081817fd9834101804ef8f5bf71f5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817fd9834101804ef8f5bf71f5 99999, fine_ff8081817fd9834101804ef8f5bf71f5 100000, fine_ff8081817fd9834101804ef8f5bf71f5 500000, fine_ff8081817fd9834101804ef8f5bf71f5 500001) =
    (false, true, true, false) := by decide

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文
第二十二条　申请拖拉机、联合收割机登记，申请人应当提交以下证明、凭证：
（一）拖拉机、联合收割机所有人的身份证明；
（二）拖拉机、联合收割机来历证明；
（三）法律、行政法规规定应当在登记时提交的其他证明、凭证。
不属于国务院农业机械主管部门规定免予安全技术检验的机型的，还应当按照国家规定进行安全技术检验。
农业机械管理部门应当自受理申请之日起二个工作日内完成登记审查工作，符合本条第一款、第二款规定条件的，应当发放登记证书、号牌和行驶证；不符合本条第一款、第二款规定条件的，应当退回申请并说明不予登记的理由。
期限余量 · 「自受理申请之日起二个工作日内」
-/
def left_ff80808172b5f24f017312aa614c2a86 := remaining .workday 2
theorem rule_ff80808172b5f24f017312aa614c2a86 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f017312aa614c2a86 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff80808172b5f24f017312aa614c2a86 .workday 1, left_ff80808172b5f24f017312aa614c2a86 .workday 2, left_ff80808172b5f24f017312aa614c2a86 .workday 3, left_ff80808172b5f24f017312aa614c2a86 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文
第三十一条　违反本条例第二十一条第二款规定，擅自在生态公益林区域内进行非抚育性或非更新性采伐的，由县级以上林业行政主管部门责令停止违法行为，并可处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_4028abcc612777930161286cb15e2b16 := inBand 500000 2000000
theorem rule_4028abcc612777930161286cb15e2b16 (fen : Nat) :
    fine_4028abcc612777930161286cb15e2b16 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc612777930161286cb15e2b16 499999, fine_4028abcc612777930161286cb15e2b16 500000, fine_4028abcc612777930161286cb15e2b16 2000000, fine_4028abcc612777930161286cb15e2b16 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文
第四十三条　违反本条例第二十条第二款、第二十四条规定，非居住功能空间单独出租用于居住或者居住出租房不符合必要居住空间标准的，由住房和城乡建设部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081818c24e05b018cd8a6b9dc45ff := inBand 500000 3000000
theorem rule_ff8081818c24e05b018cd8a6b9dc45ff (fen : Nat) :
    fine_ff8081818c24e05b018cd8a6b9dc45ff fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081818c24e05b018cd8a6b9dc45ff 499999, fine_ff8081818c24e05b018cd8a6b9dc45ff 500000, fine_ff8081818c24e05b018cd8a6b9dc45ff 3000000, fine_ff8081818c24e05b018cd8a6b9dc45ff 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第三十四条　出租汽车管理机构应当建立投诉、举报受理制度，公开投诉举报受理方式，接受社会监督。
投诉人、举报人应当提供出租汽车车辆牌号等有关证据及联系方式，并配合处理；无正当理由不配合导致不能处理的，视为放弃处理。出租汽车经营者或者驾驶员无正当理由不协助调查的，出租汽车管理机构可按投诉人陈述和相关证据依法处理。
出租汽车管理机构应当及时核实投诉举报情况，对属于职责范围内的事项，应当自受理之日起十五个工作日内作出处理和答复；情况复杂的，经出租汽车管理机构负责人批准，处理时限可延长十五个工作日。对不属于职责范围内的事项，应当在三日内告知当事人向有关行政管理部门投诉举报。
期限余量 · 「自受理之日起十五个工作日内」
-/
def left_4028abcc612777930161286cd92b2b3a := remaining .workday 15
theorem rule_4028abcc612777930161286cd92b2b3a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286cd92b2b3a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc612777930161286cd92b2b3a .workday 14, left_4028abcc612777930161286cd92b2b3a .workday 15, left_4028abcc612777930161286cd92b2b3a .workday 16, left_4028abcc612777930161286cd92b2b3a .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文
第五十二条　市人民代表大会常务委员会应当在地方性法规公布之日起十五日内，将公布的地方性法规的公告、地方性法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「十五日内」
-/
def left_4028abcc612777930161282ab51d6da5 := remaining .day 15
theorem rule_4028abcc612777930161282ab51d6da5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282ab51d6da5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161282ab51d6da5 .day 14, left_4028abcc612777930161282ab51d6da5 .day 15, left_4028abcc612777930161282ab51d6da5 .day 16, left_4028abcc612777930161282ab51d6da5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文
第三十四条　医疗纠纷人民调解委员会应当自受理调解申请之日起三十个工作日内调解终结。因特殊情况需要延长调解期限的，医疗纠纷人民调解委员会和双方当事人可以约定延长的期限；超过约定期限仍未达成调解协议的，视为调解不成，应当终止调解，并告知当事人可以依法通过行政、诉讼等途径处理和解决医疗纠纷。调解期限不包含医疗损害鉴定或者医疗事故技术鉴定的时间。
期限余量 · 「自受理调解申请之日起三十个工作日内」
-/
def left_ff80808174bf92f10174cdaa8350086e := remaining .workday 30
theorem rule_ff80808174bf92f10174cdaa8350086e (used : Nat) :
    (∃ r : Int, left_ff80808174bf92f10174cdaa8350086e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff80808174bf92f10174cdaa8350086e .workday 29, left_ff80808174bf92f10174cdaa8350086e .workday 30, left_ff80808174bf92f10174cdaa8350086e .workday 31, left_ff80808174bf92f10174cdaa8350086e .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文
第三十七条　市住房和城乡建设主管部门应当会同市文物主管部门自收到报批的市历史文化名村保护规划之日起三个月内，组织有关部门、专家进行审查，提出审查意见，报市人民政府批准。
保护规划自批准之日起三十日内，由所在地区（县、市）人民政府向社会公布。经依法批准的保护规划不得擅自修改。确需修改的，报经市人民政府同意后，按原审批程序报批。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff8081818c24df58018cd8ab2eb365df := remaining .day 30
theorem rule_ff8081818c24df58018cd8ab2eb365df (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018cd8ab2eb365df .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24df58018cd8ab2eb365df .day 29, left_ff8081818c24df58018cd8ab2eb365df .day 30, left_ff8081818c24df58018cd8ab2eb365df .day 31, left_ff8081818c24df58018cd8ab2eb365df .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文
第二十六条　古树名木主管部门按照下列规定，对违反本规定的行为予以处罚：
（一）违反本规定第十三条第三款的，责令改正，可以处五百元以上五千元以下罚款；
（二）违反本规定第十四条第二项的，责令改正，可以处二百元以上二千元以下罚款；情节严重的，处二千元以上三万元以下罚款；
（三）违反本规定第十四条第三项、第四项的，责令改正，可以处五千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款；
（四）违反本规定第十五条第二款的，责令改正，可以处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款；
（五）违反本规定第十六条第一款的，处三万元以上十万元以下罚款。
违反前款第二项至第五项，造成古树名木死亡的，处十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181927f093101931a75e5313874 := inBand 1000000 3000000
theorem rule_ff808181927f093101931a75e5313874 (fen : Nat) :
    fine_ff808181927f093101931a75e5313874 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f093101931a75e5313874 999999, fine_ff808181927f093101931a75e5313874 1000000, fine_ff808181927f093101931a75e5313874 3000000, fine_ff808181927f093101931a75e5313874 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文
第二十七条　宁波市人民政府设立投诉受理机构，接受台湾同胞投资者的投诉。台湾同胞投资者进行投诉应有书面的投诉材料，写明投诉对象、投诉请求、事实与理由等内容。
投诉受理机构行使下列职权：
（一）对投诉的事项进行调查；
（二）对侵害台湾同胞投资者合法权益的行为，组织协调有关部门处理；
（三）对侵害台湾同胞投资者合法权益的行政行为，建议有关主管部门对其负责人和直接责任人员追究行政责任；
（四）对侵害台湾同胞投资者合法权益的行为，应当由司法机关受理的，转由司法机关处理。
投诉受理机构受理投诉后，对当场能够办理的事项，应当当场办理；对需要调查、取证、协调的事项，应当在十五个工作日内将处理结果答复投诉人。
期限余量 · 「十五个工作日内」
-/
def left_ff80808172b5f24f0173137d4e792ae4 := remaining .workday 15
theorem rule_ff80808172b5f24f0173137d4e792ae4 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f0173137d4e792ae4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80808172b5f24f0173137d4e792ae4 .workday 14, left_ff80808172b5f24f0173137d4e792ae4 .workday 15, left_ff80808172b5f24f0173137d4e792ae4 .workday 16, left_ff80808172b5f24f0173137d4e792ae4 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第六十九条　违反本条例第五十五条规定，房屋所有权人、管理人或者使用人擅自改变建设工程规划许可证确定的房屋用途的，由自然资源和规划主管部门责令限期改正，没收违法所得，对个人处二千元以上二万元以下罚款，对单位处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817a388fca017a6005e8b42697 := inBand 1000000 10000000
theorem rule_ff8081817a388fca017a6005e8b42697 (fen : Nat) :
    fine_ff8081817a388fca017a6005e8b42697 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817a388fca017a6005e8b42697 999999, fine_ff8081817a388fca017a6005e8b42697 1000000, fine_ff8081817a388fca017a6005e8b42697 10000000, fine_ff8081817a388fca017a6005e8b42697 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文
第二十二条　住宅区、楼宇应当设置门楼牌。住宅区、楼宇的门楼牌由建设单位或者产权所有人向所在地的区（县、市）地名行政主管部门申请编制。
地名行政主管部门应当自受理门楼牌设置申请之日起十个工作日内编制。
经地名行政主管部门依法编制的门楼牌，任何单位和个人不得擅自变更。
自然资源规划行政主管部门在办理产权登记时，应当以地名行政主管部门编制的门楼牌号码作为地名记载。
期限余量 · 「自受理门楼牌设置申请之日起十个工作日内」
-/
def left_ff80818198a7ecd40198e0439b772792 := remaining .workday 10
theorem rule_ff80818198a7ecd40198e0439b772792 (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198e0439b772792 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818198a7ecd40198e0439b772792 .workday 9, left_ff80818198a7ecd40198e0439b772792 .workday 10, left_ff80818198a7ecd40198e0439b772792 .workday 11, left_ff80818198a7ecd40198e0439b772792 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文
第十一条　地理信息资源的数据共享开放和政务数据服务，应当纳入政务信息资源平台统一管理。
有关部门和单位应当在地理信息数据采集后十五个工作日内，将地理信息数据在线归集到本级政务信息资源平台；区县（市）政务信息资源主管部门应当在本级政务信息资源平台归集地理信息数据后十五个工作日内，将地理信息数据在线汇集到市政务信息资源平台。
法律、法规规定不能在线归集或者汇集的地理信息数据，有关部门和单位应当在地理信息数据采集或者归集后三十个工作日内，按照规定离线归集或者汇集。
有关部门和单位未依照本条第二款、第三款的规定及时归集、汇集地理信息数据的，政务信息资源主管部门应当予以督促；经督促后仍未归集、汇集的，应当向本级人民政府报告，并可以将相关情况予以通报、公示。
期限余量 · 「三十个工作日内」
-/
def left_2c90e5bb64fa831301653220fc92014a := remaining .workday 30
theorem rule_2c90e5bb64fa831301653220fc92014a (used : Nat) :
    (∃ r : Int, left_2c90e5bb64fa831301653220fc92014a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_2c90e5bb64fa831301653220fc92014a .workday 29, left_2c90e5bb64fa831301653220fc92014a .workday 30, left_2c90e5bb64fa831301653220fc92014a .workday 31, left_2c90e5bb64fa831301653220fc92014a .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第五十三条　违反本条例第二十五条第二款规定，房屋装修时未实施白蚁预防处理的，由房屋所在地的县（市）区住房和城乡建设行政主管部门责令停止施工、限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc612777930161286e168f2c5a := inBand 100000 1000000
theorem rule_4028abcc612777930161286e168f2c5a (fen : Nat) :
    fine_4028abcc612777930161286e168f2c5a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161286e168f2c5a 99999, fine_4028abcc612777930161286e168f2c5a 100000, fine_4028abcc612777930161286e168f2c5a 1000000, fine_4028abcc612777930161286e168f2c5a 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文
第四十六条　违反本条例第二十九条第一款第三项规定，在发生污水冒溢、管道破裂、井盖破损丢失等情况时，维护责任主体未立即赶到现场并采取相应处理措施的，由排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff808181791b8077017969c75b172c9e := inBand 10000000 50000000
theorem rule_ff808181791b8077017969c75b172c9e (fen : Nat) :
    fine_ff808181791b8077017969c75b172c9e fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181791b8077017969c75b172c9e 9999999, fine_ff808181791b8077017969c75b172c9e 10000000, fine_ff808181791b8077017969c75b172c9e 50000000, fine_ff808181791b8077017969c75b172c9e 50000001) =
    (false, true, true, false) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第三十四条　申请迁移、砍伐树木，应当提交树木基本情况及其影响状况、所有权人意见、施工计划等材料；因工程建设需要迁移、砍伐树木的，还应当提交工程建设许可文件。
审批机关应当自受理申请之日起十日内作出是否批准的决定；不予批准的，应当书面说明理由。
经批准迁移或者砍伐树木的，应当按照国家有关规定补植树木或者采取其他补救措施。
期限余量 · 「自受理申请之日起十日内」
-/
def left_2c90e5b96165a7f1016168a2d21e0040 := remaining .day 10
theorem rule_2c90e5b96165a7f1016168a2d21e0040 (used : Nat) :
    (∃ r : Int, left_2c90e5b96165a7f1016168a2d21e0040 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5b96165a7f1016168a2d21e0040 .day 9, left_2c90e5b96165a7f1016168a2d21e0040 .day 10, left_2c90e5b96165a7f1016168a2d21e0040 .day 11, left_2c90e5b96165a7f1016168a2d21e0040 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文
第五十五条　违反本条例第二十五条第二款规定，未按照规定拆除应当限期淘汰的高污染燃料锅炉的，由环境保护主管部门组织拆除高污染燃料锅炉，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_4028abcc612777930161280fddaa5046 := inBand 2000000 20000000
theorem rule_4028abcc612777930161280fddaa5046 (fen : Nat) :
    fine_4028abcc612777930161280fddaa5046 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_4028abcc612777930161280fddaa5046 1999999, fine_4028abcc612777930161280fddaa5046 2000000, fine_4028abcc612777930161280fddaa5046 20000000, fine_4028abcc612777930161280fddaa5046 20000001) =
    (false, true, true, false) := by decide

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文
第十三条　（市）区教育行政部门应当自受理许可申请之日起二十个工作日内作出是否批准的书面决定。准予许可的，应当在十个工作日内核发办学许可证；不予许可的，应当书面说明理由。
学前教育机构取得办学许可证后，应当依照有关法律、法规到登记机关办理登记。
未取得办学许可证和未办理登记手续，任何单位和个人不得举办学前教育机构。
期限余量 · 「自受理许可申请之日起二十个工作日内」
-/
def left_4028abcc6127779301612808ba004ab5 := remaining .workday 20
theorem rule_4028abcc6127779301612808ba004ab5 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612808ba004ab5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc6127779301612808ba004ab5 .workday 19, left_4028abcc6127779301612808ba004ab5 .workday 20, left_4028abcc6127779301612808ba004ab5 .workday 21, left_4028abcc6127779301612808ba004ab5 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文
第三十八条　发生学校安全事故，当事人可以协商解决。当事人不愿协商或者协商不成的，可以向主管的教育部门提出调解申请。当事人申请调解的，主管的教育部门应当受理，并在自受理之日起三十日内完成调解，情况复杂或者有其他特殊情形的，经各方当事人同意，可以延长十日。
当事人不愿协商、调解的，或者协商、调解不成的，可以向人民法院提起诉讼。
期限余量 · 「自受理之日起三十日内」
-/
def left_ff80808172b5f24f0173138b16df2b43 := remaining .day 30
theorem rule_ff80808172b5f24f0173138b16df2b43 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f0173138b16df2b43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808172b5f24f0173138b16df2b43 .day 29, left_ff80808172b5f24f0173138b16df2b43 .day 30, left_ff80808172b5f24f0173138b16df2b43 .day 31, left_ff80808172b5f24f0173138b16df2b43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文
第二十七条　宗教活动场所违反本办法第十三条规定，在殿堂内设置开放式燃香、燃烛点的，由宗教事务部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817b9fa4e9017bbdfe9b225aef := inBand 100000 500000
theorem rule_ff8081817b9fa4e9017bbdfe9b225aef (fen : Nat) :
    fine_ff8081817b9fa4e9017bbdfe9b225aef fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817b9fa4e9017bbdfe9b225aef 99999, fine_ff8081817b9fa4e9017bbdfe9b225aef 100000, fine_ff8081817b9fa4e9017bbdfe9b225aef 500000, fine_ff8081817b9fa4e9017bbdfe9b225aef 500001) =
    (false, true, true, false) := by decide

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文
第四十一条　居家养老服务机构及其从业人员侵害老年人合法权益，情节严重的，由民政部门对居家养老服务机构处两千元以上三万元以下罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；造成居家老年人人身伤害或者财产损失的，依法承担民事责任。
罚款区间 · 「两千元以上三万元以下罚款」
-/
def fine_2c90e5ba6200715a0163fc42c47b70ec := inBand 200000 3000000
theorem rule_2c90e5ba6200715a0163fc42c47b70ec (fen : Nat) :
    fine_2c90e5ba6200715a0163fc42c47b70ec fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (fine_2c90e5ba6200715a0163fc42c47b70ec 199999, fine_2c90e5ba6200715a0163fc42c47b70ec 200000, fine_2c90e5ba6200715a0163fc42c47b70ec 3000000, fine_2c90e5ba6200715a0163fc42c47b70ec 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文
第十八条　劳动者提出投诉、举报后，工会劳动保障法律监督委员会应当在十五日内提出处理意见。
对投诉和实名举报的案件，工会劳动保障法律监督委员会应当将处理意见告知投诉人、举报人。
期限余量 · 「十五日内」
-/
def left_4028abcc612777930161280d7b384ded := remaining .day 15
theorem rule_4028abcc612777930161280d7b384ded (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280d7b384ded .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161280d7b384ded .day 14, left_4028abcc612777930161280d7b384ded .day 15, left_4028abcc612777930161280d7b384ded .day 16, left_4028abcc612777930161280d7b384ded .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文
第六十五条　违反本条例第十五条规定，市容环境卫生责任人不履行环境卫生保洁责任的，责令限期改正，给予警告；逾期不改正的，对单位处五百元以上五千元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016d1f3271aa597c := inBand 5000 20000
theorem rule_2c90e5ba6a291d8f016d1f3271aa597c (fen : Nat) :
    fine_2c90e5ba6a291d8f016d1f3271aa597c fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016d1f3271aa597c 4999, fine_2c90e5ba6a291d8f016d1f3271aa597c 5000, fine_2c90e5ba6a291d8f016d1f3271aa597c 20000, fine_2c90e5ba6a291d8f016d1f3271aa597c 20001) =
    (false, true, true, false) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文
第四十九条　违反本条例第二十二条、第二十九条、第三十二条、第三十五条、第四十条第三款规定，由市政设施主管部门责令停止违法行为，限期改正，并可以处五百元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def fine_4028abcc612777930161286e1bf32c5e := inBand 50000 2000000
theorem rule_4028abcc612777930161286e1bf32c5e (fen : Nat) :
    fine_4028abcc612777930161286e1bf32c5e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (fine_4028abcc612777930161286e1bf32c5e 49999, fine_4028abcc612777930161286e1bf32c5e 50000, fine_4028abcc612777930161286e1bf32c5e 2000000, fine_4028abcc612777930161286e1bf32c5e 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文
第三十二条　公共视听载体运营单位违反本条例第二十一条规定，未履行运营主体责任的，由区县（市）广播电视主管部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5bb6200722a0163fbf75a157083 := inBand 1000000 3000000
theorem rule_2c90e5bb6200722a0163fbf75a157083 (fen : Nat) :
    fine_2c90e5bb6200722a0163fbf75a157083 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5bb6200722a0163fbf75a157083 999999, fine_2c90e5bb6200722a0163fbf75a157083 1000000, fine_2c90e5bb6200722a0163fbf75a157083 3000000, fine_2c90e5bb6200722a0163fbf75a157083 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第十七条　市容环境卫生主管部门应当自收到建设工程垃圾处理方案之日起十日内进行审查，发现不符合规定的，应当告知施工单位及时纠正、补正。
确需调整建设工程垃圾处理方案的，施工单位应当将调整的内容及时报送备案。
施工单位应当在施工现场显著位置，公示经备案的建设工程垃圾处理方案主要内容。
期限余量 · 「自收到建设工程垃圾处理方案之日起十日内」
-/
def left_ff8081817fd9859b01804adfea7a3fdd := remaining .day 10
theorem rule_ff8081817fd9859b01804adfea7a3fdd (used : Nat) :
    (∃ r : Int, left_ff8081817fd9859b01804adfea7a3fdd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817fd9859b01804adfea7a3fdd .day 9, left_ff8081817fd9859b01804adfea7a3fdd .day 10, left_ff8081817fd9859b01804adfea7a3fdd .day 11, left_ff8081817fd9859b01804adfea7a3fdd .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文
第十六条　市、区（县、市）人民政府应当自征收土地公告发布之日起六十日内，足额支付征地房屋补偿资金。对个别未达成征地房屋补偿安置协议的，支付征地房屋补偿资金的期限自征地补偿安置决定作出之日起计算。
征地房屋补偿资金按照有关规定进行管理，专款专用，任何单位和个人不得侵占、挪用。
期限余量 · 「自征收土地公告发布之日起六十日内」
-/
def left_ff8081819b697249019b9216b9d34d0d := remaining .day 60
theorem rule_ff8081819b697249019b9216b9d34d0d (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b9216b9d34d0d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819b697249019b9216b9d34d0d .day 59, left_ff8081819b697249019b9216b9d34d0d .day 60, left_ff8081819b697249019b9216b9d34d0d .day 61, left_ff8081819b697249019b9216b9d34d0d .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文
第十七条　捐赠人有权向慈善组织查询其捐赠财产使用情况的有关信息，慈善组织应当在十个工作日内予以答复；捐赠人对答复有异议的，可以要求慈善组织进行核实，也可以向民政部门反映。
捐赠人要求对其捐赠行为、捐赠财产以及姓名、名称、住所、通讯方式等信息不予公开的，慈善组织应当尊重捐赠人的意愿。
期限余量 · 「十个工作日内」
-/
def left_ff808181927f127601944f4b76ec2bff := remaining .workday 10
theorem rule_ff808181927f127601944f4b76ec2bff (used : Nat) :
    (∃ r : Int, left_ff808181927f127601944f4b76ec2bff .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f127601944f4b76ec2bff .workday 9, left_ff808181927f127601944f4b76ec2bff .workday 10, left_ff808181927f127601944f4b76ec2bff .workday 11, left_ff808181927f127601944f4b76ec2bff .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文
第三十五条　违反本条例第三十条第二款规定，损坏传统建筑的，由慈城古县城保护管理机构予以警告、责令停止违法行为、限期改正或者恢复原状；逾期不改正或者不恢复原状的，可处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_4028abcc61277793016128080cfe49f8 := inBand 500000 5000000
theorem rule_4028abcc61277793016128080cfe49f8 (fen : Nat) :
    fine_4028abcc61277793016128080cfe49f8 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128080cfe49f8 499999, fine_4028abcc61277793016128080cfe49f8 500000, fine_4028abcc61277793016128080cfe49f8 5000000, fine_4028abcc61277793016128080cfe49f8 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文
第十二条　中介服务机构进行房屋租赁中介服务的，应当要求承租人提供本市固定或临时的居住证明或其他合法证件。
中介服务机构自出租人与承租人签订租赁合同之日起七日内，应当将租赁合同的副本及有关情况提交当地房地产管理部门备案。
期限余量 · 「自出租人与承租人签订租赁合同之日起七日内」
-/
def left_4028abcc612777930161286c0d2c2a7c := remaining .day 7
theorem rule_4028abcc612777930161286c0d2c2a7c (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286c0d2c2a7c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161286c0d2c2a7c .day 6, left_4028abcc612777930161286c0d2c2a7c .day 7, left_4028abcc612777930161286c0d2c2a7c .day 8, left_4028abcc612777930161286c0d2c2a7c .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
原文
第十六条　教育督导机构应当在综合督导或者专项督导结束后三十日内向本级人民政府提交督导报告，并报上一级教育督导机构备案。
督导报告应当通过政府网站、政务新媒体以及报刊、广播、电视等载体向社会公布。
社会公众对督导报告有异议的，可以向发布督导报告的教育督导机构反映。教育督导机构接到反映后，应当及时进行调查核实，并将处理情况予以反馈。
期限余量 · 「三十日内」
-/
def left_ff8081817ddb134a017de170062d0f0d := remaining .day 30
theorem rule_ff8081817ddb134a017de170062d0f0d (used : Nat) :
    (∃ r : Int, left_ff8081817ddb134a017de170062d0f0d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817ddb134a017de170062d0f0d .day 29, left_ff8081817ddb134a017de170062d0f0d .day 30, left_ff8081817ddb134a017de170062d0f0d .day 31, left_ff8081817ddb134a017de170062d0f0d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文
第三十六条　违反本条例第九条第三项规定，从建筑物、构筑物内向外抛掷危害安全物品的，由城市管理主管部门或者区（县、市）人民政府确定的其他行政主管部门责令改正，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff80818188c8b06b018900b6a73b396b := inBand 5000 50000
theorem rule_ff80818188c8b06b018900b6a73b396b (fen : Nat) :
    fine_ff80818188c8b06b018900b6a73b396b fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff80818188c8b06b018900b6a73b396b 4999, fine_ff80818188c8b06b018900b6a73b396b 5000, fine_ff80818188c8b06b018900b6a73b396b 50000, fine_ff80818188c8b06b018900b6a73b396b 50001) =
    (false, true, true, false) := by decide

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文
第十四条　除抢险加固工程外，文物保护点的现状修整、重点修缮、建造保护性建筑等修缮工程，由实施单位报公布该文物保护点的文物行政部门审批。报审批时应当提供以下资料：
（一）申请书和设计施工方案；
（二）设计、施工、监理单位的工程资质证明。
文物行政部门应当自受理申请资料之日起十五个工作日内作出审批决定。
期限余量 · 「自受理申请资料之日起十五个工作日内」
-/
def left_4028abcc6127779301612808f6814ade := remaining .workday 15
theorem rule_4028abcc6127779301612808f6814ade (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612808f6814ade .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc6127779301612808f6814ade .workday 14, left_4028abcc6127779301612808f6814ade .workday 15, left_4028abcc6127779301612808f6814ade .workday 16, left_4028abcc6127779301612808f6814ade .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文
第二十条　在地下文物埋藏区、水下文物保护区和规定的文物保护点的保护范围内进行工程建设的，建设单位应当依法报请有权限的文物行政部门进行考古调查、勘探，所需经费由建设单位列入建设工程预算。
在前款规定范围以外进行占地三万平方米以上的工程建设的，应当按照下列规定实施考古调查、勘探：
（一）属于出让国有建设用地使用权的，国土资源管理部门应当在出让该地块前通知文物行政部门，有权限的文物行政部门认为有可能埋藏有文物的，应当依法组织进行考古调查、勘探，所需经费列入土地成本；
（二）属于划拨国有建设用地使用权的，建设单位应当在工程项目选址确定之前报告文物行政部门，有权限的文物行政部门认为有可能埋藏有文物的，应当依法组织进行考古调查、勘探，所需经费由建设单位列入建设工程预算。
对于需要实施考古调查、勘探的，文物行政部门应当自接到通知或报告之日起三十日内，组织力量在工程范围内进行考古调查、勘探，并将考古调查、勘探的处理意见书面告知国土资源管理部门或建设单位。
期限余量 · 「自接到通知或报告之日起三十日内」
-/
def left_4028abcc612777930161286b7d2529f9 := remaining .day 30
theorem rule_4028abcc612777930161286b7d2529f9 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286b7d2529f9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161286b7d2529f9 .day 29, left_4028abcc612777930161286b7d2529f9 .day 30, left_4028abcc612777930161286b7d2529f9 .day 31, left_4028abcc612777930161286b7d2529f9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文
第十三条　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
违反本规定第三条第四款规定，未公布相关信息的，由住房和城乡建设、交通运输、水利等工程行政主管部门责令改正；拒不改正的，处五千元罚款。
违反本规定第六条第一款规定，高考、中考期间在考场周围进行产生噪声的建筑施工作业的，由住房和城乡建设、交通运输、水利等工程行政主管部门责令改正，处一万元以上五万元以下罚款；拒不改正的，处五万元以上十万元以下罚款。
违反本规定第七条第二款规定，在限定时间内进行产生噪声污染的室内装修作业的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818199e72aa4019a13e1f7f63999 := inBand 1000000 5000000
theorem rule_ff80818199e72aa4019a13e1f7f63999 (fen : Nat) :
    fine_ff80818199e72aa4019a13e1f7f63999 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818199e72aa4019a13e1f7f63999 999999, fine_ff80818199e72aa4019a13e1f7f63999 1000000, fine_ff80818199e72aa4019a13e1f7f63999 5000000, fine_ff80818199e72aa4019a13e1f7f63999 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文
第三十条　旅游景区的经营管理者违反本条例，有下列行为之一的，由旅游主管部门依照下列规定予以处理：
（一）违反本条例第十九条第二、三项规定，未制定相关制度、措施和具体应急预案或者未按规定设置游客服务中心和公共信息图形标志的，责令改正，可处五百元以上五千元以下的罚款；
（二）违反本条例第二十条规定，向旅游者提供禁止性游览项目的，责令改正，处二千元以上二万元以下的罚款；有违法所得的，没收非法所得；情节严重的，可以责令停业整顿直至吊销旅游经营从业证书；
（三）违反本条例第二十三条规定，超过旅游容量接待旅游者或者在没有安全保障的区域开展游览活动的，责令改正，可处二千元以上二万元以下的罚款；
（四）违反本条例第二十四条规定，不正确标明旅游景区质量等级或者尚未评定质量等级而使用等级称谓从事经营活动的，责令改正，可处五千元以下罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_4028abcc612777930161280e532e4eba := inBand 50000 500000
theorem rule_4028abcc612777930161280e532e4eba (fen : Nat) :
    fine_4028abcc612777930161280e532e4eba fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc612777930161280e532e4eba 49999, fine_4028abcc612777930161280e532e4eba 50000, fine_4028abcc612777930161280e532e4eba 500000, fine_4028abcc612777930161280e532e4eba 500001) =
    (false, true, true, false) := by decide

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文
第二十七条　违反本条例第二十条第（三）项规定的，由海洋行政主管部门责令停止违法行为，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_4028abcc612777930161280806ec49f0 := inBand 20000 200000
theorem rule_4028abcc612777930161280806ec49f0 (fen : Nat) :
    fine_4028abcc612777930161280806ec49f0 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_4028abcc612777930161280806ec49f0 19999, fine_4028abcc612777930161280806ec49f0 20000, fine_4028abcc612777930161280806ec49f0 200000, fine_4028abcc612777930161280806ec49f0 200001) =
    (false, true, true, false) := by decide

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文
第二十条　各单位应当按照下列期限向有关档案馆或档案工作机构移交、送交档案和文件：
（一）按规定列入市或者区县（市）综合档案馆接收范围的档案，自形成之日起满十年向市或者区县（市）综合档案馆移交；
（二）按规定列入专门档案馆接收范围的档案，自形成之日起六个月内向专门档案馆移交，其中建设项目档案在工程竣工验收后三个月内向城建档案馆移交；
（三）列入各单位档案馆（室）接收范围的档案，在第二年的六月底前向本单位的档案馆（室）移交。其中会计档案可以隔一年度移交，科研课题、试制产品、建设工程、设备更新等技术项目的档案，应在该项目完成后移交；
（四）各级各类开发区管委会的立档单位和直属单位的档案，自形成之日起五年内向开发区档案馆（室）移交。开发区内建设项目档案在工程竣工验收后三个月内向开发区档案馆（室）移交；
（五）列入现行文件查阅中心接收范围的行政规范性文件，自文件发布之日起三十日内向市或区县（市）综合档案馆送交。
本市地方国家档案馆需要改变档案移交期限的，应当经市档案行政管理部门批准。
期限余量 · 「自文件发布之日起三十日内」
-/
def left_ff8080816eb1afb8016ebae6a8596fff := remaining .day 30
theorem rule_ff8080816eb1afb8016ebae6a8596fff (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebae6a8596fff .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ebae6a8596fff .day 29, left_ff8080816eb1afb8016ebae6a8596fff .day 30, left_ff8080816eb1afb8016ebae6a8596fff .day 31, left_ff8080816eb1afb8016ebae6a8596fff .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文
第二十八条　违反本条例第二十一条规定，在公墓、公益性墓地规划区周围三百米范围内开辟采石、取土场地的，由民政部门会同有关部门予以制止，并可处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc612777930161280c1e1b4cbd := inBand 100000 1000000
theorem rule_4028abcc612777930161280c1e1b4cbd (fen : Nat) :
    fine_4028abcc612777930161280c1e1b4cbd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161280c1e1b4cbd 99999, fine_4028abcc612777930161280c1e1b4cbd 100000, fine_4028abcc612777930161280c1e1b4cbd 1000000, fine_4028abcc612777930161280c1e1b4cbd 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文
第三十五条　违反本条例第二十九条第三款规定，气候可行性论证使用的气象资料不符合国家气象技术标准的，由气象主管机构责令改正，给予警告，并可处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161282e50a771b1 := inBand 1000000 5000000
theorem rule_4028abcc612777930161282e50a771b1 (fen : Nat) :
    fine_4028abcc612777930161282e50a771b1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161282e50a771b1 999999, fine_4028abcc612777930161282e50a771b1 1000000, fine_4028abcc612777930161282e50a771b1 5000000, fine_4028abcc612777930161282e50a771b1 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文
第三十三条　违反本条例规定，有下列行为之一的，由气象主管机构或者其他有关部门按照权限责令停止违法行为，处五万元以上十万元以下的罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任：
（一）违反本条例第二十八条规定，防雷装置未经设计审核或者设计审核不合格施工的，未经竣工验收或者竣工验收不合格交付使用的；
（二）无资质或者超越资质许可范围从事防雷装置检测的；
（三）在防雷装置设计、施工、检测中弄虚作假的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebadb4ce56dba := inBand 5000000 10000000
theorem rule_ff8080816eb1afb8016ebadb4ce56dba (fen : Nat) :
    fine_ff8080816eb1afb8016ebadb4ce56dba fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebadb4ce56dba 4999999, fine_ff8080816eb1afb8016ebadb4ce56dba 5000000, fine_ff8080816eb1afb8016ebadb4ce56dba 10000000, fine_ff8080816eb1afb8016ebadb4ce56dba 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文
第三十五条　未经有关部门批准，在河道管理范围内进行采砂、取土等活动的，水行政主管部门有权责令其停止违法行为、采取补救措施或恢复原貌，并可处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc612777930161286c120c2a80 := inBand 100000 1000000
theorem rule_4028abcc612777930161286c120c2a80 (fen : Nat) :
    fine_4028abcc612777930161286c120c2a80 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161286c120c2a80 99999, fine_4028abcc612777930161286c120c2a80 100000, fine_4028abcc612777930161286c120c2a80 1000000, fine_4028abcc612777930161286c120c2a80 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文
第三十八条　违反本条例第二十一条第二款的规定，在景观河道管理范围内实施洗涤、游泳等危害水体、损害市容环境行为的，由水行政主管部门责令停止违法行为，拒不停止的，处五十元以上二百元以下罚款；设立洗车点的，由水行政主管部门责令限期改正、恢复原状，逾期不改正、恢复原状的，处五百元以上两千元以下罚款，情节严重的，处两千元以上五千元以下罚款。
罚款区间 · 「两千元以上五千元以下罚款」
-/
def fine_2c90e5b96c128b4c016d1e327f3224fe := inBand 200000 500000
theorem rule_2c90e5b96c128b4c016d1e327f3224fe (fen : Nat) :
    fine_2c90e5b96c128b4c016d1e327f3224fe fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_2c90e5b96c128b4c016d1e327f3224fe 199999, fine_2c90e5b96c128b4c016d1e327f3224fe 200000, fine_2c90e5b96c128b4c016d1e327f3224fe 500000, fine_2c90e5b96c128b4c016d1e327f3224fe 500001) =
    (false, true, true, false) := by decide

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文
第十六条　村民委员会应当实行村务公开制度。村务公开方案应当经村务监督委员会审查后，通过村务公开栏等形式及时公布。
村民对公开事项存有疑义的，可以向村民委员会提出查询要求，村民委员会应当为村民查询提供便利并作出解释；村民也可以向乡（镇）人民政府或者区县（市）人民政府及其有关部门反映，有关人民政府或者主管部门应当在二十日内调查核实，并予以答复。
期限余量 · 「二十日内」
-/
def left_ff80808177e75f880178fc96f456499a := remaining .day 20
theorem rule_ff80808177e75f880178fc96f456499a (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178fc96f456499a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80808177e75f880178fc96f456499a .day 19, left_ff80808177e75f880178fc96f456499a .day 20, left_ff80808177e75f880178fc96f456499a .day 21, left_ff80808177e75f880178fc96f456499a .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文
第十六条　申请人应当向市、县（市）燃气主管部门提出申请。燃气主管部门应当自受理行政许可申请之日起十日内作出许可决定。不予许可的，应当书面通知申请人并说明理由。
期限余量 · 「自受理行政许可申请之日起十日内」
-/
def left_ff80808174bf92f10174cdafa25e0895 := remaining .day 10
theorem rule_ff80808174bf92f10174cdafa25e0895 (used : Nat) :
    (∃ r : Int, left_ff80808174bf92f10174cdafa25e0895 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80808174bf92f10174cdafa25e0895 .day 9, left_ff80808174bf92f10174cdafa25e0895 .day 10, left_ff80808174bf92f10174cdafa25e0895 .day 11, left_ff80808174bf92f10174cdafa25e0895 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文
第二十六条　违反本条例第十九条规定，在公共场所不开展禁止吸烟活动的，由卫生行政主管部门责令限期改正；逾期不改正的，对责任单位处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_4028abcc6127779301612860044b1f29 := inBand 50000 500000
theorem rule_4028abcc6127779301612860044b1f29 (fen : Nat) :
    fine_4028abcc6127779301612860044b1f29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc6127779301612860044b1f29 49999, fine_4028abcc6127779301612860044b1f29 50000, fine_4028abcc6127779301612860044b1f29 500000, fine_4028abcc6127779301612860044b1f29 500001) =
    (false, true, true, false) := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文
第二十八条　违反本规定第十三条规定，未依法申请变更排污许可证的，由核发环境保护主管部门责令改正；拒不改正且违反排污许可证规定排污的，责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016a9abcd89409e2 := inBand 10000000 100000000
theorem rule_2c90e5ba6a291d8f016a9abcd89409e2 (fen : Nat) :
    fine_2c90e5ba6a291d8f016a9abcd89409e2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016a9abcd89409e2 9999999, fine_2c90e5ba6a291d8f016a9abcd89409e2 10000000, fine_2c90e5ba6a291d8f016a9abcd89409e2 100000000, fine_2c90e5ba6a291d8f016a9abcd89409e2 100000001) =
    (false, true, true, false) := by decide

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文
第二十八条　生产经营单位的主要负责人未履行本规定第五条第八项规定的职责，或者违反本规定第五条第九项规定，未向从业人员通报安全生产工作情况的，由负有安全生产监督管理职责的部门责令其限期改正；逾期未改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff80808177e75f880178fca67be44a98 := inBand 2000000 5000000
theorem rule_ff80808177e75f880178fca67be44a98 (fen : Nat) :
    fine_ff80808177e75f880178fca67be44a98 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff80808177e75f880178fca67be44a98 1999999, fine_ff80808177e75f880178fca67be44a98 2000000, fine_ff80808177e75f880178fca67be44a98 5000000, fine_ff80808177e75f880178fca67be44a98 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文
第五十四条　违反本条例第二十九条第一款规定，收集、运输单位擅自停止收集、运输经营活动的，由市容环境卫生主管部门责令改正，处一万元以上三万元以下罚款。
违反本条例第三十四条第一款规定，处置单位擅自停止处置经营活动的，由市容环境卫生主管部门责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5ba6a291d8f016c238d565e351f := inBand 1000000 3000000
theorem rule_2c90e5ba6a291d8f016c238d565e351f (fen : Nat) :
    fine_2c90e5ba6a291d8f016c238d565e351f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016c238d565e351f 999999, fine_2c90e5ba6a291d8f016c238d565e351f 1000000, fine_2c90e5ba6a291d8f016c238d565e351f 3000000, fine_2c90e5ba6a291d8f016c238d565e351f 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文
第三十二条　违反本条例第二十条规定，在三江河道管理范围附近区域从事堆土、堆物、爆破、打桩等各类活动，危害堤防等水利设施稳定和安全的，由水行政主管部门责令改正；造成堤防等水利设施损害的，责令限期修复或者赔偿，处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_2c90e5b96c128b4c016d1f2f67bd2508 := inBand 1000000 5000000
theorem rule_2c90e5b96c128b4c016d1f2f67bd2508 (fen : Nat) :
    fine_2c90e5b96c128b4c016d1f2f67bd2508 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016d1f2f67bd2508 999999, fine_2c90e5b96c128b4c016d1f2f67bd2508 1000000, fine_2c90e5b96c128b4c016d1f2f67bd2508 5000000, fine_2c90e5b96c128b4c016d1f2f67bd2508 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3
原文
第九条　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
电动自行车所有人、使用人违反本规定第二条第二款规定为电动自行车充电的，由消防救援机构责令改正；拒不改正的，处五十元以上二百元以下罚款。
机关、团体、企业、事业等单位，住宅小区以及住宅小区以外居住人员较为集中的集体宿舍、公寓等场所的管理责任人违反本规定第八条第二款规定，未劝阻和制止不安全充电行为，或者未及时履行报告义务的，由消防救援机构责令改正，可以处五百元以上二千元以下罚款。
依法承接电动自行车充电安全违法行为行政处罚权的镇（乡）人民政府、街道办事处，应当依法实施行政处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081818ba420dc018bd0e0264032f3 := inBand 5000 20000
theorem rule_ff8081818ba420dc018bd0e0264032f3 (fen : Nat) :
    fine_ff8081818ba420dc018bd0e0264032f3 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081818ba420dc018bd0e0264032f3 4999, fine_ff8081818ba420dc018bd0e0264032f3 5000, fine_ff8081818ba420dc018bd0e0264032f3 20000, fine_ff8081818ba420dc018bd0e0264032f3 20001) =
    (false, true, true, false) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第二十五条　非本市登记的电梯维护保养单位，在本市首次开展电梯维护保养业务前，应当将单位名称、负责人、资质、住所、作业人员、应急救援电话等信息书面告知市市场监督管理部门。相关信息发生变更的，应当自变更之日起十日内书面告知变更信息。市场监督管理部门应当为电梯维护保养单位电子化办理提供便利。
期限余量 · 「自变更之日起十日内」
-/
def left_ff808081752b7d430175bb8bd7eb789c := remaining .day 10
theorem rule_ff808081752b7d430175bb8bd7eb789c (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430175bb8bd7eb789c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081752b7d430175bb8bd7eb789c .day 9, left_ff808081752b7d430175bb8bd7eb789c .day 10, left_ff808081752b7d430175bb8bd7eb789c .day 11, left_ff808081752b7d430175bb8bd7eb789c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文
第三十一条　信用主体有权要求屏蔽其推送至市信用信息公共服务平台的市场信用信息和自身的表彰奖励、志愿服务、见义勇为、慈善捐赠等信用信息。
市信用工作机构应当自信用主体要求屏蔽其信用信息的申请之日起两个工作日内完成屏蔽处理。
期限余量 · 「自信用主体要求屏蔽其信用信息的申请之日起两个工作日内」
-/
def left_ff80818187c29b140187e5a326ec56f4 := remaining .workday 2
theorem rule_ff80818187c29b140187e5a326ec56f4 (used : Nat) :
    (∃ r : Int, left_ff80818187c29b140187e5a326ec56f4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff80818187c29b140187e5a326ec56f4 .workday 1, left_ff80818187c29b140187e5a326ec56f4 .workday 2, left_ff80818187c29b140187e5a326ec56f4 .workday 3, left_ff80818187c29b140187e5a326ec56f4 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文
第四十五条　心理健康咨询机构或者从事心理健康咨询服务的人员违反本条例第六条第二款或者第十四条规定，泄露心理健康咨询对象隐私或者未按照执业规范开展咨询服务的，由卫生行政部门予以警告、责令改正；造成严重后果的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc612777930161285fff421f25 := inBand 100000 1000000
theorem rule_4028abcc612777930161285fff421f25 (fen : Nat) :
    fine_4028abcc612777930161285fff421f25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161285fff421f25 99999, fine_4028abcc612777930161285fff421f25 100000, fine_4028abcc612777930161285fff421f25 1000000, fine_4028abcc612777930161285fff421f25 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市经营燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
原文
第十四条　烟花爆竹批发经营企业、零售经营者违反本规定第十条规定，经营本市公布的禁止经营的烟花爆竹的，由应急管理部门责令停止违法行为，没收禁止经营的烟花爆竹和违法所得，对批发企业处二万元以上十万元以下罚款，对零售经营者处一千元以上五千元以下罚款；情节严重的，依法吊销烟花爆竹经营许可证。
违反本规定，燃放本市公布的禁止燃放的烟花爆竹的，由公安机关责令改正，没收禁止燃放的烟花爆竹，可以处一百元以上五百元以下罚款。
庆典、殡仪服务提供者违反第十二条第三款规定，未履行书面告知义务，导致违法燃放烟花爆竹行为发生的，由公安机关处以警告，并可处一百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80808177e75f880178fc9b110a49e4 := inBand 100000 500000
theorem rule_ff80808177e75f880178fc9b110a49e4 (fen : Nat) :
    fine_ff80808177e75f880178fc9b110a49e4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80808177e75f880178fc9b110a49e4 99999, fine_ff80808177e75f880178fc9b110a49e4 100000, fine_ff80808177e75f880178fc9b110a49e4 500000, fine_ff80808177e75f880178fc9b110a49e4 500001) =
    (false, true, true, false) := by decide

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文
第三十九条　职业学校、职业技能培训机构有下列情形之一的，由人力社保部门责令改正，没收违法所得，并处一千元以上一万元以下的罚款；情节严重的，并处一万元以上五万元以下的罚款：
（一）违反有关规定实施职业技能培训的；
（二）在职业技能培训中弄虚作假的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819bdff260019be4a9df5e2275 := inBand 1000000 5000000
theorem rule_ff8081819bdff260019be4a9df5e2275 (fen : Nat) :
    fine_ff8081819bdff260019be4a9df5e2275 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819bdff260019be4a9df5e2275 999999, fine_ff8081819bdff260019be4a9df5e2275 1000000, fine_ff8081819bdff260019be4a9df5e2275 5000000, fine_ff8081819bdff260019be4a9df5e2275 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文
第四十一条　违反本条例第二十条第一款规定，重点用能单位未设立能源计量岗位、确定能源计量人员的，由质量技术监督部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161280e576f4ebe := inBand 1000000 3000000
theorem rule_4028abcc612777930161280e576f4ebe (fen : Nat) :
    fine_4028abcc612777930161280e576f4ebe fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161280e576f4ebe 999999, fine_4028abcc612777930161280e576f4ebe 1000000, fine_4028abcc612777930161280e576f4ebe 3000000, fine_4028abcc612777930161280e576f4ebe 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文
第三十一条　违反本条例第十五条、第十六条规定，举办者未按照规定提供检测服务的，由市场监督管理部门责令改正；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff80808177e75f880178fc9e841b4a1c := inBand 200000 2000000
theorem rule_ff80808177e75f880178fc9e841b4a1c (fen : Nat) :
    fine_ff80808177e75f880178fc9e841b4a1c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80808177e75f880178fc9e841b4a1c 199999, fine_ff80808177e75f880178fc9e841b4a1c 200000, fine_ff80808177e75f880178fc9e841b4a1c 2000000, fine_ff80808177e75f880178fc9e841b4a1c 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文
第四十二条　违反本条例第十八条规定的，由海事管理机构或渔业行政主管部门责令停止违法行为，消除危害，并可处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_4028abcc6127779301612808981b4a94 := inBand 500000 5000000
theorem rule_4028abcc6127779301612808981b4a94 (fen : Nat) :
    fine_4028abcc6127779301612808981b4a94 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612808981b4a94 499999, fine_4028abcc6127779301612808981b4a94 500000, fine_4028abcc6127779301612808981b4a94 5000000, fine_4028abcc6127779301612808981b4a94 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文
第十八条　违反本条例第八条规定，未经市红十字会委托，以红十字会名义开展遗体捐献接受工作的，由市红十字会责令其改正；未经市卫生行政部门审核开展遗体捐献接受工作的，由市卫生行政部门责令其停止违法行为，并处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def fine_ff80808174bf92f10174cdb722df08d5 := inBand 300000 3000000
theorem rule_ff80808174bf92f10174cdb722df08d5 (fen : Nat) :
    fine_ff80808174bf92f10174cdb722df08d5 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff80808174bf92f10174cdb722df08d5 299999, fine_ff80808174bf92f10174cdb722df08d5 300000, fine_ff80808174bf92f10174cdb722df08d5 3000000, fine_ff80808174bf92f10174cdb722df08d5 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文
第三十五条　违反本条例第十条第一款规定，影响防洪的，由水行政主管部门责令停止违法行为，恢复原状或者采取其他补救措施，并可处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_2c90e5b96c128b4c016d1f42cb482527 := inBand 1000000 10000000
theorem rule_2c90e5b96c128b4c016d1f42cb482527 (fen : Nat) :
    fine_2c90e5b96c128b4c016d1f42cb482527 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016d1f42cb482527 999999, fine_2c90e5b96c128b4c016d1f42cb482527 1000000, fine_2c90e5b96c128b4c016d1f42cb482527 10000000, fine_2c90e5b96c128b4c016d1f42cb482527 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文
第四十五条　违反本条例第十五条第一款规定，侵占、挪用、擅自拆除院前医疗急救服务设施，或者擅自改变其功能、用途，或者妨碍其正常运行的，由卫生健康主管部门责令限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f127601931a835d1b09f0 := inBand 1000000 5000000
theorem rule_ff808181927f127601931a835d1b09f0 (fen : Nat) :
    fine_ff808181927f127601931a835d1b09f0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f127601931a835d1b09f0 999999, fine_ff808181927f127601931a835d1b09f0 1000000, fine_ff808181927f127601931a835d1b09f0 5000000, fine_ff808181927f127601931a835d1b09f0 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文
第三十六条　违反本条例第十七条第二款规定,未按照规定佩戴安全头盔的,由公安机关交通管理部门责令改正,可以处警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_2c90e5ba6a291d8f016c23883ae63515 := inBand 2000 5000
theorem rule_2c90e5ba6a291d8f016c23883ae63515 (fen : Nat) :
    fine_2c90e5ba6a291d8f016c23883ae63515 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016c23883ae63515 1999, fine_2c90e5ba6a291d8f016c23883ae63515 2000, fine_2c90e5ba6a291d8f016c23883ae63515 5000, fine_2c90e5ba6a291d8f016c23883ae63515 5001) =
    (false, true, true, false) := by decide

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文
第十八条　违反本条例第十六条规定的，由保护区管理机构责令停止违法行为，限期恢复原状或者采取其他补救措施，没收违法所得，并可处三百元以上二千元以下的罚款；情节较重的，并处二千元以上一万元以下的罚款。
罚款区间 · 「三百元以上二千元以下的罚款」
-/
def fine_2c90e5b96164177a0161653ac67c138e := inBand 30000 200000
theorem rule_2c90e5b96164177a0161653ac67c138e (fen : Nat) :
    fine_2c90e5b96164177a0161653ac67c138e fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 170000 :=
  offset_iff 30000 200000 fen (by decide)
example : (fine_2c90e5b96164177a0161653ac67c138e 29999, fine_2c90e5b96164177a0161653ac67c138e 30000, fine_2c90e5b96164177a0161653ac67c138e 200000, fine_2c90e5b96164177a0161653ac67c138e 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
