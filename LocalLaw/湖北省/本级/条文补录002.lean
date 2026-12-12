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

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文
第十六条　设置户外广告，法律、法规规定须事先征求有关部门意见的，有关部门应自收到申请之日起七日内作出答复。
户外广告应当做到整齐、安全、美观。
经批准设置的户外广告，在有效期内，任何单位和个人不得擅自拆除、遮盖、损坏。确因城市建设需要拆除的，必须事先告知广告经营者，并按有关规定办理。
日数余量 · 「自收到申请之日起七日内」
-/
def check_926344260f0c_16 := remaining .day 7
theorem rule_926344260f0c_16 (used : Nat) :
    (∃ r : Int, check_926344260f0c_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_926344260f0c_16 .day 6, check_926344260f0c_16 .day 7, check_926344260f0c_16 .day 8, check_926344260f0c_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文
第二十二条　违反本办法规定，有下列行为之一的，由县级以上市场监督管理部门分别对负有责任的广告主、广告经营者、广告发布者进行处罚：
（一）违反第七条第一款规定的，责令改正或者停止发布；
（二）违反第七条第二款规定的，责令改正或者停止广告活动，没收非法所得，处以1千元以上1万元以下罚款；
（三）违反第八条规定的，责令停止发布或者公开更正，没收广告费用，可以并处广告费用一倍以上五倍以下的罚款；
（四）违反第十三条规定的，责令限期申报或者改正；逾期不申报或者不改正的依法停止其广告业务。
任一情形 · 「违反本办法规定，有下列行为之一的，由县级以上市场监督管理部门分别对负有责任的广告主、广告经营者、广告发布者进行处罚：」
-/
def check_926344260f0c_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_926344260f0c_22 (x1 x2 x3 x4 : Bool) :
    check_926344260f0c_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_926344260f0c_22, and_assoc]
example : (check_926344260f0c_22 false false false false, check_926344260f0c_22 false false false true, check_926344260f0c_22 true false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文
第十五条　进行大型基本建设工程，建设单位应当事先报请省文物行政部门组织从事文物考古发掘的单位在工程范围内有可能埋藏文物的地方进行考古调查、勘探。
在工程建设、生产活动以及房屋拆迁过程中发现文物或者可能属于文物的，施工、生产单位和个人必须及时停止施工、生产，保护现场，并立即报告当地文物行政部门。文物行政部门接到报告后，如无特殊情况，应当在24小时内赶到现场，并在7日内提出处理意见；发现重要文物的，应当立即上报国务院文物行政部门。当地公安机关应当协助做好现场安全保卫工作。
需要考古发掘的，文物行政部门应当依照法定程序迅速组织考古发掘，考古发掘结束后应当立即通知恢复施工、生产。
任何单位和个人不得阻扰文物行政部门和考古发掘单位及其工作人员依法进行调查、勘探和考古发掘工作。
日数余量 · 「7日内」
-/
def check_803b2cd5f430_15 := remaining .day 7
theorem rule_803b2cd5f430_15 (used : Nat) :
    (∃ r : Int, check_803b2cd5f430_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_803b2cd5f430_15 .day 6, check_803b2cd5f430_15 .day 7, check_803b2cd5f430_15 .day 8, check_803b2cd5f430_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文
第四十五条　公安机关和其他有管辖权的机关接到未成年人受侵害案件的投诉、举报后应当及时受理，并在受理之日起30日内作出处理决定；重大复杂案件经其上级主管部门批准可延长15日。法律法规另有规定的除外。
处理决定应当及时通知举报人、投诉人、被害人及其监护人。
日数余量 · 「30日内」
-/
def check_e363feb4d1f9_45 := remaining .day 30
theorem rule_e363feb4d1f9_45 (used : Nat) :
    (∃ r : Int, check_e363feb4d1f9_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e363feb4d1f9_45 .day 29, check_e363feb4d1f9_45 .day 30, check_e363feb4d1f9_45 .day 31, check_e363feb4d1f9_45 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文
第四十九条　违反本办法第三十一条规定，互联网上网服务营业场所接纳未成年人进入的，由文化行政部门责令改正，并可处500元以上2000元以下罚款；拒不改正的，处2000元以上15000元以下罚款；情节严重的，责令停业整顿，直至吊销《网络文化经营许可证》。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_e363feb4d1f9_49 := inBand 50000 200000
theorem rule_e363feb4d1f9_49 (fen : Nat) :
    check_e363feb4d1f9_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e363feb4d1f9_49 49999, check_e363feb4d1f9_49 50000, check_e363feb4d1f9_49 200000, check_e363feb4d1f9_49 200001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文
第四十四条　有下列情形之一的，由县级人民政府及其有关主管部门或者乡级人民政府责令改正：
（一）村民自治章程、村规民约以及村民会议、村民代表会议的决定与宪法、法律、法规相抵触的；
（二）村民委员会对应当召开的村民会议、村民代表会议，无正当理由拒不组织召开的；
（三）村民委员会对应当经村民会议或者村民代表会议讨论决定的事项，未经村民会议或者村民代表会议讨论就作出决定或者处理的；
（四）村民委员会擅自变更或者不执行村民会议、村民代表会议决定的；
（五）村民委员会、村务监督委员会不依照法律、法规、规章的规定履行职责的。
任一情形 · 「有下列情形之一的，由县级人民政府及其有关主管部门或者乡级人民政府责令改正：」
-/
def check_d83a689ed2cf_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d83a689ed2cf_44 (x1 x2 x3 x4 x5 : Bool) :
    check_d83a689ed2cf_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d83a689ed2cf_44, and_assoc]
example : (check_d83a689ed2cf_44 false false false false false, check_d83a689ed2cf_44 false false false false true, check_d83a689ed2cf_44 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文
第十一条　经产前检查，有下列情形之一的孕妇，应当进行产前诊断：
（一）年龄超过35周岁的；
（二）有可能出生严重遗传性疾病和先天畸形婴儿的；
（三）怀孕早期曾服用具有致畸副作用的药物或有与致畸理化因子接触史、致畸微生物感染史的孕妇；
（四）羊水过多或过少，原因不明的多次流产、死胎、死产、胎儿发育迟缓，未触到正常胎体的；
（五）省以上卫生健康主管部门规定的其他情形。
任一情形 · 「经产前检查，有下列情形之一的孕妇，应当进行产前诊断：」
-/
def check_55aa4e3a1c75_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_55aa4e3a1c75_11 (x1 x2 x3 x4 x5 : Bool) :
    check_55aa4e3a1c75_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_55aa4e3a1c75_11, and_assoc]
example : (check_55aa4e3a1c75_11 false false false false false, check_55aa4e3a1c75_11 false false false false true, check_55aa4e3a1c75_11 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文
第二十三条　当事人要求进行医学技术鉴定的，应当在收到检查诊断结果之日起15日内，向出具结果单位所在地的母婴保健医学技术鉴定委员会申请医学技术鉴定。当事人对鉴定结论不服的，应当在收到鉴定之日起15日内向上一级母婴保健医学技术鉴定委员会申请重新鉴定。母婴保健医学技术鉴定委员会应当在收到鉴定申请之日起30日内作出医学技术鉴定结论，并及时通知申请人。
省母婴保健医学技术鉴定委员会的鉴定为最终鉴定。
日数余量 · 「30日内」
-/
def check_55aa4e3a1c75_23 := remaining .day 30
theorem rule_55aa4e3a1c75_23 (used : Nat) :
    (∃ r : Int, check_55aa4e3a1c75_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_55aa4e3a1c75_23 .day 29, check_55aa4e3a1c75_23 .day 30, check_55aa4e3a1c75_23 .day 31, check_55aa4e3a1c75_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文
第二十八条　违反本办法规定，水土保持技术服务机构弄虚作假，伪造、虚报、瞒报有关数据的，由县级以上人民政府水行政主管部门责令改正，没收违法所得，并处违法所得一倍以上三倍以下罚款；没有违法所得的，处1万元以上5万元以下罚款；情节严重的，列入不良行为记录名单，并向社会公布。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_278d154d3bcf_28 := inBand 1000000 5000000
theorem rule_278d154d3bcf_28 (fen : Nat) :
    check_278d154d3bcf_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_278d154d3bcf_28 999999, check_278d154d3bcf_28 1000000, check_278d154d3bcf_28 5000000, check_278d154d3bcf_28 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文
第二十一条　烟草专卖品的运输实行准运证制度。跨县级以上行政区域运输烟草专卖品的，按照规定到烟草专卖行政主管部门办理准运证。无准运证的，任何单位和个人不得运输。
有下列情形之一的，属于无证运输：
（一）超过烟草专卖品准运证规定的数量和范围运输烟草专卖品的；
（二）使用过期、涂改、复印的烟草专卖品准运证的；
（三）无烟草专卖品准运证又无法提供在当地购买的有效证明的；
（四）无烟草专卖品准运证运输烟草专卖品的其他行为。
任一情形 · 「有下列情形之一的，属于无证运输：」
-/
def check_2ebef7767791_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2ebef7767791_21 (x1 x2 x3 x4 : Bool) :
    check_2ebef7767791_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2ebef7767791_21, and_assoc]
example : (check_2ebef7767791_21 false false false false, check_2ebef7767791_21 false false false true, check_2ebef7767791_21 true false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文
第四十条　本办法自2024年1月1日起施行。
施行日 · 「本办法自2024年1月1日起施行。」
-/
def check_2ebef7767791_40 := reached 20240101
theorem rule_2ebef7767791_40 (d : Nat) (h : check_2ebef7767791_40 d) (later : Nat) (le : d ≤ later) :
    check_2ebef7767791_40 later := reached_later h le
example : ¬ check_2ebef7767791_40 20231231 ∧ check_2ebef7767791_40 20240101 := by
  unfold check_2ebef7767791_40 reached
  decide

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文
第十九条　有下列行为之一的，由县级以上卫生行政部门予以取缔，没收违法所得，并处一万元以上五万元以下的罚款，情节严重的，处五万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
（一）非法采集血液；
（二）非法组织雇佣他人出卖血液；
（三）血站、医疗机构违反规定出售无偿献血的血液。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_464f23542bda_19 := inBand 1000000 5000000
theorem rule_464f23542bda_19 (fen : Nat) :
    check_464f23542bda_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_464f23542bda_19 999999, check_464f23542bda_19 1000000, check_464f23542bda_19 5000000, check_464f23542bda_19 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文
第十三条　固定资产投资项目由其管理部门按照管理权限和有关规定进行节能评估审查。有下列情形之一的固定资产投资项目，不得审查通过：
（一）使用国家和省明令淘汰的用能产品、设备、生产工艺的；
（二）用能设备不符合强制性能源效率标准的；
（三）不符合单位产品能耗限额标准的；
（四）不符合国家和省规定的其他节能要求的。
任一情形 · 「有下列情形之一的固定资产投资项目，不得审查通过：」
-/
def check_60eb3371f326_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_60eb3371f326_13 (x1 x2 x3 x4 : Bool) :
    check_60eb3371f326_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_60eb3371f326_13, and_assoc]
example : (check_60eb3371f326_13 false false false false, check_60eb3371f326_13 false false false true, check_60eb3371f326_13 true false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文
第二十五条　县级以上人民政府节能行政主管部门应当对重点用能单位报送的能源利用状况报告进行审查。经审查，发现有下列情形之一的，应当进行调查处理，必要时委托节能服务机构实施用能设备能源效率检测，责令实施能源审计，并提出书面整改要求，限期整改：
（一）无正当理由，未完成上年度节能目标的；
（二）能源计量数据、统计数据有明显错误的；
（三）能源利用效率低于同行业平均水平的；
（四）节能管理制度不健全、节能措施不落实、能源利用效率低的其他情形。
任一情形 · 「经审查，发现有下列情形之一的，应当进行调查处理，必要时委托节能服务机构实施用能设备能源效率检测，责令实施能源审计，并提出书面整改要求，限期整改：」
-/
def check_60eb3371f326_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_60eb3371f326_25 (x1 x2 x3 x4 : Bool) :
    check_60eb3371f326_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_60eb3371f326_25, and_assoc]
example : (check_60eb3371f326_25 false false false false, check_60eb3371f326_25 false false false true, check_60eb3371f326_25 true false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文
第四十五条　从事节能咨询、设计、评估、检测、审计、认证等服务的机构提供虚假信息的，由节能行政主管部门责令改正，没收违法所得，并处5万元以上10万元以下罚款，违法行为信息记入企业信用信息系统。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_60eb3371f326_45 := inBand 5000000 10000000
theorem rule_60eb3371f326_45 (fen : Nat) :
    check_60eb3371f326_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_60eb3371f326_45 4999999, check_60eb3371f326_45 5000000, check_60eb3371f326_45 10000000, check_60eb3371f326_45 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文
第四十六条　违反本办法第二十二条规定，能源生产经营单位有下列情形之一的，由节能行政主管部门责令限期改正；逾期不改正的，处5万元以上20万元以下罚款：
（一）无偿或者低价向本单位职工提供能源的；
（二）向本单位职工按照能源消费量给予补贴的；
（三）对能源消费实行包费制的。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_60eb3371f326_46 := inBand 5000000 20000000
theorem rule_60eb3371f326_46 (fen : Nat) :
    check_60eb3371f326_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_60eb3371f326_46 4999999, check_60eb3371f326_46 5000000, check_60eb3371f326_46 20000000, check_60eb3371f326_46 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第四十六条　公安机关交通管理部门对经过勘验、检查现场的交通事故应当在勘查现场之日起10内制作交通事故认定书。对需要进行检验、鉴定的，应当在检验、鉴定结果确定之日起5日内制作交通事故认定书。交通事故认定书应当及时送达当事人。
日数余量 · 「5日内」
-/
def check_c95c89e21102_46 := remaining .day 5
theorem rule_c95c89e21102_46 (used : Nat) :
    (∃ r : Int, check_c95c89e21102_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c95c89e21102_46 .day 4, check_c95c89e21102_46 .day 5, check_c95c89e21102_46 .day 6, check_c95c89e21102_46 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第六十七条　机动车驾驶人驾驶机动车有下列行为之一的，处警告或者20元罚款：
（一）未随车携带行驶证或者驾驶证的；
（二）驾驶证丢失或者损毁期间仍驾驶机动车的；
（三）未按规定放置检验合格标志和强制保险标志的；
（四）在驾驶室前后窗范围内悬挂、放置妨碍驾驶人视线的物品的；
（五）在实习期内未粘贴或者悬挂实习标志的；
（六）喷涂、粘贴标识或者车身广告影响安全驾驶的；
（七）未按规定鸣喇叭示意或者在禁止鸣喇叭的区域、路段鸣喇叭的；
（八）使用教练车教学时，与教学无关人员乘坐教练车的。
任一情形 · 「机动车驾驶人驾驶机动车有下列行为之一的，处警告或者20元罚款：」
-/
def check_c95c89e21102_67 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c95c89e21102_67 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c95c89e21102_67 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c95c89e21102_67, and_assoc]
example : (check_c95c89e21102_67 false false false false false false false false, check_c95c89e21102_67 false false false false false false false true, check_c95c89e21102_67 true false false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第七十一条　在高速公路上驾驶机动车，有下列行为之一的，处警告或者200元罚款：
（一）驾驶禁止进入高速公路的车辆进入高速公路的；
（二）在车道内停车或者非紧急情况在应急车道内停车的；
（三）倒车、逆行、穿越中央隔离带掉头的；
（四）试车或者学习驾驶机动车的；
（五）骑、轧车行道分界线或者在路肩上行驶的；
（六）从匝道进入高速公路时，妨碍已在高速公路上的机动车正常行驶的；
（七）正常情况下以低于规定最低时速行驶的；
（八）低能见度气象条件下不按规定行驶的；
（九）驾驶载货汽车车厢载人或者驾驶二轮摩托车载人的；
（十）发生故障或者交通事故后，未按规定设置警示标志或者使用警示灯光的；
（十一）救援、清障车辆未按照规定安装示警灯，喷涂明显标志图案，或者执行救援、清障任务时，未开启示警灯和危险报警闪光灯的；
（十二）违反规定牵引故障机动车的。
任一情形 · 「在高速公路上驾驶机动车，有下列行为之一的，处警告或者200元罚款：」
-/
def check_c95c89e21102_71 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_c95c89e21102_71 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_c95c89e21102_71 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_c95c89e21102_71, and_assoc]
example : (check_c95c89e21102_71 false false false false false false false false false false false false, check_c95c89e21102_71 false false false false false false false false false false false true, check_c95c89e21102_71 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文
第九条　申请举行集会、游行、示威要求解决具体问题的，主管机关可先通知有关单位同申请集会、游行、示威的负责人协商解决问题，并可将申请举行的时间推迟五日。
有关单位应在接到通知后一日内，作出同意或者不同意协商的答复。同意协商的应当将协商结果五日内告知主管机关。
日数余量 · 「一日内」
-/
def check_f5ce9bba9c43_9 := remaining .day 1
theorem rule_f5ce9bba9c43_9 (used : Nat) :
    (∃ r : Int, check_f5ce9bba9c43_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (check_f5ce9bba9c43_9 .day 0, check_f5ce9bba9c43_9 .day 1, check_f5ce9bba9c43_9 .day 2, check_f5ce9bba9c43_9 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文
第十九条　游行、示威在行进中遇有下列情形之一，不能按许可的路线行进时，人民警察现场负责人可以临时改变其行进路线：
（一）发生重大交通事故或者交通堵塞的；
（二）发生火灾事故的；
（三）发生重大治安、刑事案件的；
（四）发生严重自然灾害事故或者意外事件的；
（五）有关法律、法规规定的其他情况。
任一情形 · 「游行、示威在行进中遇有下列情形之一，不能按许可的路线行进时，人民警察现场负责人可以临时改变其行进路线：」
-/
def check_f5ce9bba9c43_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f5ce9bba9c43_19 (x1 x2 x3 x4 x5 : Bool) :
    check_f5ce9bba9c43_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f5ce9bba9c43_19, and_assoc]
example : (check_f5ce9bba9c43_19 false false false false false, check_f5ce9bba9c43_19 false false false false true, check_f5ce9bba9c43_19 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文
第五十条　学校、幼儿园有下列情形之一的，县级以上人民政府教育行政主管部门应当责令改正，并依法进行处理：
（一）未按照要求开展家庭教育指导工作的；
（二）违反规定收取家庭教育服务费用或者以营利为目的开展家庭教育指导活动的；
（三）其他不依法履行家庭教育指导职责的行为。
任一情形 · 「学校、幼儿园有下列情形之一的，县级以上人民政府教育行政主管部门应当责令改正，并依法进行处理：」
-/
def check_ab603a8d45d2_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ab603a8d45d2_50 (x1 x2 x3 : Bool) :
    check_ab603a8d45d2_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ab603a8d45d2_50, and_assoc]
example : (check_ab603a8d45d2_50 false false false, check_ab603a8d45d2_50 false false true, check_ab603a8d45d2_50 true false false) =
    (false, true, true) := by decide

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文
第五十二条　从事家庭教育服务的机构及其工作人员有下列情形之一的，由有关行政主管部门责令改正，依法进行处理：
（一）唆使、引诱未成年人违法犯罪的；
（二）宣传封建迷信、邪教、暴力、色情等非法内容的；
（三）泄露未成年人及其家庭隐私或者其他个人信息的；
（四）未依法登记的；
（五）违规收取费用的；
（六）其他违反相关法律法规的行为。
任一情形 · 「从事家庭教育服务的机构及其工作人员有下列情形之一的，由有关行政主管部门责令改正，依法进行处理：」
-/
def check_ab603a8d45d2_52 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ab603a8d45d2_52 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ab603a8d45d2_52 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ab603a8d45d2_52, and_assoc]
example : (check_ab603a8d45d2_52 false false false false false false, check_ab603a8d45d2_52 false false false false false true, check_ab603a8d45d2_52 true false false false false false) =
    (false, true, true) := by decide

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文
第五十五条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_ab603a8d45d2_55 := reached 20210501
theorem rule_ab603a8d45d2_55 (d : Nat) (h : check_ab603a8d45d2_55 d) (later : Nat) (le : d ≤ later) :
    check_ab603a8d45d2_55 later := reached_later h le
example : ¬ check_ab603a8d45d2_55 20210430 ∧ check_ab603a8d45d2_55 20210501 := by
  unfold check_ab603a8d45d2_55 reached
  decide

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文
第二十条　存入社会保险基金和担保基金的金融机构，应当落实国家有关促进就业的金融政策，承办小额担保贷款业务，并按照存入担保基金额度的五倍发放贷款。
担保机构、金融机构应当实行联合会审制度，对符合放贷条件的借款人，简化贷款手续，在收到贷款申请之日起的十五日内发放贷款。
借款人按期归还贷款后再次申请贷款的，担保机构应当提供担保，金融机构应当根据其生产经营需要发放贷款，适当提高贷款额度，并在贷款期限、利率上给予优惠。
劳动密集型中小企业吸纳失业人员达到规定比例的，金融机构应当按照国家规定的额度给予贷款支持，财政部门按照国家和省的规定给予贴息扶持。
日数余量 · 「十五日内」
-/
def check_436973e351c5_20 := remaining .day 15
theorem rule_436973e351c5_20 (used : Nat) :
    (∃ r : Int, check_436973e351c5_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_436973e351c5_20 .day 14, check_436973e351c5_20 .day 15, check_436973e351c5_20 .day 16, check_436973e351c5_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文
第四十七条　职业中介机构不得有下列行为：
（一）提供虚假就业信息；
（二）为无合法证照的用人单位提供职业中介服务；
（三）伪造、涂改、转让职业中介许可证；
（四）扣押劳动者的居民身份证和其他证件，或者向劳动者收取押金；
（五）介绍未满十六周岁的未成年人就业；
（六）违规收取职业中介费用；
（七）发布的就业信息中包含歧视性内容；
（八）介绍劳动者从事法律、法规禁止从事的职业；
（九）以暴力、胁迫、欺诈等方式进行职业中介活动；
（十）其他违反法律、法规规定的行为。
禁止行为 · 「职业中介机构不得有下列行为：」
-/
def check_436973e351c5_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_436973e351c5_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_436973e351c5_47 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_436973e351c5_47, and_assoc]
example : (check_436973e351c5_47 false false false false false false false false false false, check_436973e351c5_47 false false false false false false false false false true, check_436973e351c5_47 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文
第五十七条　违反本条例第三十二条第二款规定，对用人单位由县级以上人民政府人力资源和社会保障部门责令改正，并处以一千元以上五千元以下的罚款，情节严重的，处以五千元以上一万元以下的罚款；对医疗卫生机构由县级以上人民政府卫生健康部门责令改正，给予通报批评；对当事人造成损害的，应当承担赔偿责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_436973e351c5_57 := inBand 100000 500000
theorem rule_436973e351c5_57 (fen : Nat) :
    check_436973e351c5_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_436973e351c5_57 99999, check_436973e351c5_57 100000, check_436973e351c5_57 500000, check_436973e351c5_57 500001) =
    (false, true, true, false) := by decide

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文
第五十八条　违反本条例第四十七条第（六）项至第（十）项规定的，由县级以上人民政府人力资源和社会保障部门责令改正，没收违法所得，并处二千元以上一万元以下罚款，情节严重的，处一万元以上五万元以下罚款；对当事人造成损害的，承担赔偿责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_436973e351c5_58 := inBand 200000 1000000
theorem rule_436973e351c5_58 (fen : Nat) :
    check_436973e351c5_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_436973e351c5_58 199999, check_436973e351c5_58 200000, check_436973e351c5_58 1000000, check_436973e351c5_58 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第十八条　居民选举委员会应当在选举日的二十日前公布经登记的选民名单。采取每户派代表或者居民代表选举方式的，应当同时公布户的代表或者新一届居民代表名单。有条件的居民选举委员会可以采取现代信息技术公布上述名单。
对名单有异议的，应当自名单公布之日起五日内向居民选举委员会提出申诉，居民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
居民选举委员会应当在选举日的五日前发放选举证。采取每户派代表或者居民代表选举方式的，发放代表证。
日数余量 · 「自名单公布之日起五日内」
-/
def check_a588f2b4c5d3_18 := remaining .day 5
theorem rule_a588f2b4c5d3_18 (used : Nat) :
    (∃ r : Int, check_a588f2b4c5d3_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a588f2b4c5d3_18 .day 4, check_a588f2b4c5d3_18 .day 5, check_a588f2b4c5d3_18 .day 6, check_a588f2b4c5d3_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第二十四条　居民选举委员会对提名推荐的候选人进行资格审查后，在选举日的十日前公布候选人名单。
对候选人名单有异议的，可以在名单公布之日起二日内向居民选举委员会提出。居民选举委员会应当在接到异议之日起三日内进行复核，并予以答复。
本人不愿意被列为候选人的，应当在候选人名单公布之日起二日内向居民选举委员会提出书面意见。
候选人出缺的，按照提名情况依次递补，经过候选人资格审查后予以确认并公布。
日数余量 · 「三日内」
-/
def check_a588f2b4c5d3_24 := remaining .day 3
theorem rule_a588f2b4c5d3_24 (used : Nat) :
    (∃ r : Int, check_a588f2b4c5d3_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a588f2b4c5d3_24 .day 2, check_a588f2b4c5d3_24 .day 3, check_a588f2b4c5d3_24 .day 4, check_a588f2b4c5d3_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第三十七条　居民对选举过程或者结果有异议的，可以向街道居民委员会选举工作指导组或者街道办事处、县（市、区）人民政府及其有关主管部门提出书面申诉。街道居民委员会选举工作指导组或者街道办事处、县（市、区）人民政府应当在收到申诉之日起七日内进行调查并作出处理决定。
日数余量 · 「七日内」
-/
def check_a588f2b4c5d3_37 := remaining .day 7
theorem rule_a588f2b4c5d3_37 (used : Nat) :
    (∃ r : Int, check_a588f2b4c5d3_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a588f2b4c5d3_37 .day 6, check_a588f2b4c5d3_37 .day 7, check_a588f2b4c5d3_37 .day 8, check_a588f2b4c5d3_37 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第四十条　居民委员会成员申请辞去职务，应当向居民委员会提出，并经居民会议或者居民代表会议讨论决定，其职务自居民会议或者居民代表会议讨论通过之日起终止。居民委员会应当自讨论通过之日起五日内公告，并报街道办事处和县（市、区）基层群众自治指导监督部门备案。
日数余量 · 「自讨论通过之日起五日内」
-/
def check_a588f2b4c5d3_40 := remaining .day 5
theorem rule_a588f2b4c5d3_40 (used : Nat) :
    (∃ r : Int, check_a588f2b4c5d3_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a588f2b4c5d3_40 .day 4, check_a588f2b4c5d3_40 .day 5, check_a588f2b4c5d3_40 .day 6, check_a588f2b4c5d3_40 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第四十六条　违反本办法规定，有下列行为之一的，由街道办事处或者县（市、区）人民政府及其有关部门责令改正，对负有责任的领导人员和直接责任人员依法处理：
（一）未经法定程序，调整、变更居民委员会成员候选人的；
（二）指定、委派、撤换居民委员会成员的；
（三）未经依法批准，提前或者延期换届选举的；
（四）对举报、申诉或者发现的违法行为拒绝或者无故拖延调查处理的；
（五）其他违反居民委员会选举相关规定的行为。
任一情形 · 「违反本办法规定，有下列行为之一的，由街道办事处或者县（市、区）人民政府及其有关部门责令改正，对负有责任的领导人员和直接责任人员依法处理：」
-/
def check_a588f2b4c5d3_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a588f2b4c5d3_46 (x1 x2 x3 x4 x5 : Bool) :
    check_a588f2b4c5d3_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a588f2b4c5d3_46, and_assoc]
example : (check_a588f2b4c5d3_46 false false false false false, check_a588f2b4c5d3_46 false false false false true, check_a588f2b4c5d3_46 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第五十一条　本办法自2026年9月1日起施行。
施行日 · 「本办法自2026年9月1日起施行。」
-/
def check_a588f2b4c5d3_51 := reached 20260901
theorem rule_a588f2b4c5d3_51 (d : Nat) (h : check_a588f2b4c5d3_51 d) (later : Nat) (le : d ≤ later) :
    check_a588f2b4c5d3_51 later := reached_later h le
example : ¬ check_a588f2b4c5d3_51 20260831 ∧ check_a588f2b4c5d3_51 20260901 := by
  unfold check_a588f2b4c5d3_51 reached
  decide

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文
第二十二条　用人单位存在违反劳动法律法规、侵害职工合法权益行为的，基层工会应当与用人单位沟通，督促其改正；必要时，可以组织职工和用人单位协商沟通解决。
经督促拒不改正或者协商沟通解决不成的，由基层工会向用人单位发出《工会劳动法律监督提示函》。用人单位应当研究处理，并在收到提示函之日起十五日内作出书面答复。
县级以上地方总工会可以就本区域劳动用工普遍性问题，公开发布《工会劳动法律监督提示函》。
日数余量 · 「十五日内」
-/
def check_72726385ed4a_22 := remaining .day 15
theorem rule_72726385ed4a_22 (used : Nat) :
    (∃ r : Int, check_72726385ed4a_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_72726385ed4a_22 .day 14, check_72726385ed4a_22 .day 15, check_72726385ed4a_22 .day 16, check_72726385ed4a_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文
第二十三条　经《工会劳动法律监督提示函》提示无效的，根据实际情况，由基层工会或者县级以上地方总工会向用人单位发出《工会劳动法律监督意见书》。
用人单位应当自收到《工会劳动法律监督意见书》之日起三十日内，向发出意见书的工会作出书面答复；未在规定期限内答复或者无正当理由拒不改正的，由县级以上地方总工会向同级人民政府有关部门发出《工会劳动法律监督建议书》，并提交相关材料。
日数余量 · 「自收到《工会劳动法律监督意见书》之日起三十日内」
-/
def check_72726385ed4a_23 := remaining .day 30
theorem rule_72726385ed4a_23 (used : Nat) :
    (∃ r : Int, check_72726385ed4a_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_72726385ed4a_23 .day 29, check_72726385ed4a_23 .day 30, check_72726385ed4a_23 .day 31, check_72726385ed4a_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文
第三十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_72726385ed4a_39 := reached 20250101
theorem rule_72726385ed4a_39 (d : Nat) (h : check_72726385ed4a_39 d) (later : Nat) (le : d ≤ later) :
    check_72726385ed4a_39 later := reached_later h le
example : ¬ check_72726385ed4a_39 20241231 ∧ check_72726385ed4a_39 20250101 := by
  unfold check_72726385ed4a_39 reached
  decide

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文
第三十三条　利用公共视听载体播放视听节目的，运营单位应当在运营开播后十五日内，报所在地县级人民政府广播电视行政部门备案。
公共视听载体，是指固定在广场、建筑物（构筑物）内外以及公共交通工具内，向公众播放节目的视听显示装置，仅发布广告的除外。
日数余量 · 「十五日内」
-/
def check_361ff688f952_33 := remaining .day 15
theorem rule_361ff688f952_33 (used : Nat) :
    (∃ r : Int, check_361ff688f952_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_361ff688f952_33 .day 14, check_361ff688f952_33 .day 15, check_361ff688f952_33 .day 16, check_361ff688f952_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文
第四十八条　违反本条例规定,有下列行为之一的，由县级以上人民政府广播电视行政部门给予警告、责令改正，可以并处1万元以上3万元以下罚款；同时，可以对其主要出资者和经营者给予警告，可以并处5千元以上2万元以下罚款：
（一）未在播出界面显著位置标注经批准的播出标识、名称、信息网络传播视听节目许可证或者备案编号的；
（二）向无许可证或者未经备案的单位提供代收费以及信号传输、服务器托管等服务的；
（三）以虚假证明、文件等手段骗取信息网络传播视听节目许可证的。
有前款第三项规定行为的，依法撤销许可证。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_361ff688f952_48 := inBand 1000000 3000000
theorem rule_361ff688f952_48 (fen : Nat) :
    check_361ff688f952_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_361ff688f952_48 999999, check_361ff688f952_48 1000000, check_361ff688f952_48 3000000, check_361ff688f952_48 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文
第四十九条　违反本条例规定，转播、链接、聚合、集成非法的广播电视节目和信息网络视听节目的，由县级以上人民政府广播电视行政部门给予警告、责令改正，没收违法所得，可以并处1万元以上3万元以下罚款；情节严重的，依法吊销许可证。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_361ff688f952_49 := inBand 1000000 3000000
theorem rule_361ff688f952_49 (fen : Nat) :
    check_361ff688f952_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_361ff688f952_49 999999, check_361ff688f952_49 1000000, check_361ff688f952_49 3000000, check_361ff688f952_49 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文
第五十条　违反本条例规定，广播电视播出机构、广播电视传送服务单位、信息网络传播视听节目服务单位、公共视听载体运营单位有下列行为之一的，由县级以上人民政府广播电视行政部门责令限期改正；逾期不改正的，处1万元以上3万元以下罚款；情节严重的，责令停播整顿或者依法吊销许可证：
（一）未按照规定为节目监控、预警应急等公共管理系统提供信号接入条件，保障相关设备设施的正常运行，并提供相关数据资料的；
（二）未按照规定对已播放的节目予以保存的；
（三）发现节目中含有非法内容或者有非法信息侵入，未立即停止传送、播放，并向广播电视行政部门报告的；
（四）拒绝、阻挠广播电视行政部门依法进行监督检查的。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_361ff688f952_50 := inBand 1000000 3000000
theorem rule_361ff688f952_50 (fen : Nat) :
    check_361ff688f952_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_361ff688f952_50 999999, check_361ff688f952_50 1000000, check_361ff688f952_50 3000000, check_361ff688f952_50 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文
第五十三条　本条例自2018年8月1日起施行。
施行日 · 「本条例自2018年8月1日起施行。」
-/
def check_361ff688f952_53 := reached 20180801
theorem rule_361ff688f952_53 (d : Nat) (h : check_361ff688f952_53 d) (later : Nat) (le : d ≤ later) :
    check_361ff688f952_53 later := reached_later h le
example : ¬ check_361ff688f952_53 20180731 ∧ check_361ff688f952_53 20180801 := by
  unfold check_361ff688f952_53 reached
  decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文
第十二条　禁止发包单位从事下列行为：
（一）将应当由一个承包单位完成的建设工程支解成若干部分发包给几个承包单位；
（二）低于工程成本发包工程；
（三）以降低建设工程不可竞争费用为条件发包工程；
（四）压缩合理建设工期；
（五）明示或者暗示勘察、设计、施工等单位违反工程建设强制性标准，降低工程质量和安全生产条件；
（六）明示或者暗示施工单位使用不合格的建筑材料、建筑构配件和设备；
（七）法律、法规禁止的其他行为。
禁止行为 · 「禁止发包单位从事下列行为：」
-/
def check_6f4ef5f0be3e_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6f4ef5f0be3e_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6f4ef5f0be3e_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6f4ef5f0be3e_12, and_assoc]
example : (check_6f4ef5f0be3e_12 false false false false false false false, check_6f4ef5f0be3e_12 false false false false false false true, check_6f4ef5f0be3e_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文
第三十条　依法必须进行招标的建设工程，竣工结算文件经承包单位和发包单位双方确认后10日内由发包单位报工程所在地工程造价管理机构备案。
日数余量 · 「10日内」
-/
def check_6f4ef5f0be3e_30 := remaining .day 10
theorem rule_6f4ef5f0be3e_30 (used : Nat) :
    (∃ r : Int, check_6f4ef5f0be3e_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6f4ef5f0be3e_30 .day 9, check_6f4ef5f0be3e_30 .day 10, check_6f4ef5f0be3e_30 .day 11, check_6f4ef5f0be3e_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文
第五十二条　违反本条例第七条规定，未依法取得相应的资质或者超越资质范围，擅自承担建设工程质量检测业务的，由建设行政主管部门责令停止违法行为，没收违法所得，并处1万元以上5万元以下罚款，其检测报告无效；情节严重的，处5万元以上10万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_6f4ef5f0be3e_52 := inBand 1000000 5000000
theorem rule_6f4ef5f0be3e_52 (fen : Nat) :
    check_6f4ef5f0be3e_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6f4ef5f0be3e_52 999999, check_6f4ef5f0be3e_52 1000000, check_6f4ef5f0be3e_52 5000000, check_6f4ef5f0be3e_52 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文
第五十三条　违反本条例第十二条规定，以降低建设工程不可竞争费用为条件发包工程的，由建设行政主管部门责令改正；逾期未改正的，处20万元以上50万元以下罚款。
罚款区间 · 「20万元以上50万元以下罚款」
-/
def check_6f4ef5f0be3e_53 := inBand 20000000 50000000
theorem rule_6f4ef5f0be3e_53 (fen : Nat) :
    check_6f4ef5f0be3e_53 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_6f4ef5f0be3e_53 19999999, check_6f4ef5f0be3e_53 20000000, check_6f4ef5f0be3e_53 50000000, check_6f4ef5f0be3e_53 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文
第五十五条　违反本条例第二十七条规定，依法必须进行招标的建设工程不按国家和省现行计价依据开展计价活动的，由建设行政主管部门责令限期改正，并处1万元以上5万元以下罚款；相互串通、高估冒算牟取非法利益的，没收违法所得，并处3万元以上10万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_6f4ef5f0be3e_55 := inBand 1000000 5000000
theorem rule_6f4ef5f0be3e_55 (fen : Nat) :
    check_6f4ef5f0be3e_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6f4ef5f0be3e_55 999999, check_6f4ef5f0be3e_55 1000000, check_6f4ef5f0be3e_55 5000000, check_6f4ef5f0be3e_55 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文
第五十六条　违反本条例第四十四条规定，工程质量检测机构出具虚假检测报告的，由建设行政主管部门责令改正，没收违法所得，并处2万元以上5万元以下罚款；情节严重的，处5万元以上10万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_6f4ef5f0be3e_56 := inBand 2000000 5000000
theorem rule_6f4ef5f0be3e_56 (fen : Nat) :
    check_6f4ef5f0be3e_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_6f4ef5f0be3e_56 1999999, check_6f4ef5f0be3e_56 2000000, check_6f4ef5f0be3e_56 5000000, check_6f4ef5f0be3e_56 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文
第五十七条　违反本条例第四十五条规定，工程竣工验收后，建设单位不及时移交建设项目档案或者移交档案不完整的，由建设行政主管部门责令限期改正；逾期未改正的，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_6f4ef5f0be3e_57 := inBand 1000000 10000000
theorem rule_6f4ef5f0be3e_57 (fen : Nat) :
    check_6f4ef5f0be3e_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6f4ef5f0be3e_57 999999, check_6f4ef5f0be3e_57 1000000, check_6f4ef5f0be3e_57 10000000, check_6f4ef5f0be3e_57 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文
第五十条　机关、团体、企业事业单位拒绝完成征兵工作任务、阻挠公民履行兵役义务、提供虚假证明或者有其他妨害征兵工作行为的，由县级以上人民政府责令改正，可以处1万元以上5万元以下罚款；对直接负责的主管人员和其他直接责任人员，依法予以处罚。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_968c326561c4_50 := inBand 1000000 5000000
theorem rule_968c326561c4_50 (fen : Nat) :
    check_968c326561c4_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_968c326561c4_50 999999, check_968c326561c4_50 1000000, check_968c326561c4_50 5000000, check_968c326561c4_50 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文
第五十二条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_968c326561c4_52 := reached 20260701
theorem rule_968c326561c4_52 (d : Nat) (h : check_968c326561c4_52 d) (later : Nat) (le : d ≤ later) :
    check_968c326561c4_52 later := reached_later h le
example : ¬ check_968c326561c4_52 20260630 ∧ check_968c326561c4_52 20260701 := by
  unfold check_968c326561c4_52 reached
  decide

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文
第二十一条　志愿者、志愿服务组织和志愿服务对象应当就志愿服务有关事项协商一致。
志愿服务组织安排志愿者参加志愿服务活动，有下列情形之一的，有关方面应当签订书面志愿服务协议：
（一）有较高人身安全风险的；
（二）连续提供三个月以上专职服务的；
（三）为大型社会活动提供志愿服务的；
（四）组织境外人员开展志愿服务活动的；
（五）法律、法规规定的其他情形。
任一情形 · 「志愿服务组织安排志愿者参加志愿服务活动，有下列情形之一的，有关方面应当签订书面志愿服务协议：」
-/
def check_2ea001829bc1_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2ea001829bc1_21 (x1 x2 x3 x4 x5 : Bool) :
    check_2ea001829bc1_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2ea001829bc1_21, and_assoc]
example : (check_2ea001829bc1_21 false false false false false, check_2ea001829bc1_21 false false false false true, check_2ea001829bc1_21 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文
第五十二条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_43035e93b678_52 := reached 20210901
theorem rule_43035e93b678_52 (d : Nat) (h : check_43035e93b678_52 d) (later : Nat) (le : d ≤ later) :
    check_43035e93b678_52 later := reached_later h le
example : ¬ check_43035e93b678_52 20210831 ∧ check_43035e93b678_52 20210901 := by
  unfold check_43035e93b678_52 reached
  decide

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文
第六十九条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_20f8718c0a5b_69 := reached 20251001
theorem rule_20f8718c0a5b_69 (d : Nat) (h : check_20f8718c0a5b_69 d) (later : Nat) (le : d ≤ later) :
    check_20f8718c0a5b_69 later := reached_later h le
example : ¬ check_20f8718c0a5b_69 20250930 ∧ check_20f8718c0a5b_69 20251001 := by
  unfold check_20f8718c0a5b_69 reached
  decide

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文
第五十二条　县级以上人民政府应当建立健全旅游投诉处理制度，指定或者设立统一的旅游投诉受理机构，公布旅游投诉监督电话、网站等，及时处理旅游投诉。旅游投诉受理机构收到投诉申请后，对符合受理条件的，应当在45日内处理完毕并告知投诉者；可以当场处理的，应当当场作出处理决定。对不符合受理条件的，应当在5日内通知投诉者并说明理由。对由其他主管部门处理的，应当即时移交有关部门处理并告知投诉者。
日数余量 · 「45日内」
-/
def check_f1ee77ccddae_52 := remaining .day 45
theorem rule_f1ee77ccddae_52 (used : Nat) :
    (∃ r : Int, check_f1ee77ccddae_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_f1ee77ccddae_52 .day 44, check_f1ee77ccddae_52 .day 45, check_f1ee77ccddae_52 .day 46, check_f1ee77ccddae_52 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文
第四十三条　违反本条例第二十二条规定，超出业余无线电台使用属性之外的目的使用业余无线电台，或者利用业余无线电台从事营利性活动的，由省无线电管理机构责令改正，没收违法所得，可以并处3万元以下罚款；造成严重后果的，吊销业余无线电台执照，并处3万元以上10万元以下罚款。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_f4f7a9a06d81_43 := inBand 3000000 10000000
theorem rule_f4f7a9a06d81_43 (fen : Nat) :
    check_f4f7a9a06d81_43 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_f4f7a9a06d81_43 2999999, check_f4f7a9a06d81_43 3000000, check_f4f7a9a06d81_43 10000000, check_f4f7a9a06d81_43 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文
第四十四条　违反本条例第三十条第三款规定，侵占、损毁、擅自拆除无线电监测设施或者妨碍其正常运行的，由省无线电管理机构责令改正；拒不改正的，处2千元以上1万元以下罚款；情节严重的，处1万元以上5万元以下罚款；造成损失的，应当依法赔偿损失。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_f4f7a9a06d81_44 := inBand 1000000 5000000
theorem rule_f4f7a9a06d81_44 (fen : Nat) :
    check_f4f7a9a06d81_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f4f7a9a06d81_44 999999, check_f4f7a9a06d81_44 1000000, check_f4f7a9a06d81_44 5000000, check_f4f7a9a06d81_44 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文
第四十六条　本条例自2026年12月1日起施行。
施行日 · 「本条例自2026年12月1日起施行。」
-/
def check_f4f7a9a06d81_46 := reached 20261201
theorem rule_f4f7a9a06d81_46 (d : Nat) (h : check_f4f7a9a06d81_46 d) (later : Nat) (le : d ≤ later) :
    check_f4f7a9a06d81_46 later := reached_later h le
example : ¬ check_f4f7a9a06d81_46 20261130 ∧ check_f4f7a9a06d81_46 20261201 := by
  unfold check_f4f7a9a06d81_46 reached
  decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第十六条　村民选举委员会应当对登记参加选举的村民名单进行审核确认，于选举日的二十日前，在村民委员会和各村民小组所在地公布，有条件的应当同步采用现代信息技术公布。对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
日数余量 · 「自名单公布之日起五日内」
-/
def check_1fce0984abe0_16 := remaining .day 5
theorem rule_1fce0984abe0_16 (used : Nat) :
    (∃ r : Int, check_1fce0984abe0_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_1fce0984abe0_16 .day 4, check_1fce0984abe0_16 .day 5, check_1fce0984abe0_16 .day 6, check_1fce0984abe0_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第二十一条　村民选举委员会对提名推荐的候选人进行资格审查后，在选举日的十日前公布候选人名单。对候选人名单有异议的，可以在名单公布之日起二日内向村民选举委员会提出。村民选举委员会应当在接到异议之日起三日内进行复核，并予以答复。本人不愿意被列为候选人的，应当在候选人名单公布之日起二日内向村民选举委员会提出书面意见。
候选人出缺的，按照提名情况依次递补，经过资格审查后确认并公布。
日数余量 · 「三日内」
-/
def check_1fce0984abe0_21 := remaining .day 3
theorem rule_1fce0984abe0_21 (used : Nat) :
    (∃ r : Int, check_1fce0984abe0_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1fce0984abe0_21 .day 2, check_1fce0984abe0_21 .day 3, check_1fce0984abe0_21 .day 4, check_1fce0984abe0_21 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第三十一条　经投票选举，村民委员会成员当选人数不足应选名额的，不足的名额另行选举。另行选举的，第一次投票未当选的人员得票多的为候选人，候选人以得票多的当选，但是所得票数不得少于已投选票总数的三分之一。当选人数少于三人的，不足的名额应当在选举日之后的十五日内选出。当选人数已达三人或者三人以上的，可以组成新一届村民委员会，不足的名额应当在选举日之后的三个月内选出。主任暂缺的，由当选得票多的副主任暂时主持工作；主任、副主任暂缺的，由当选得票多的委员暂时主持工作。
日数余量 · 「十五日内」
-/
def check_1fce0984abe0_31 := remaining .day 15
theorem rule_1fce0984abe0_31 (used : Nat) :
    (∃ r : Int, check_1fce0984abe0_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1fce0984abe0_31 .day 14, check_1fce0984abe0_31 .day 15, check_1fce0984abe0_31 .day 16, check_1fce0984abe0_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第三十三条　村民对选举过程或者结果有异议的，可以向乡镇村民委员会选举工作指导组或者乡镇人民政府、县（市、区）人民政府及其有关主管部门提出申诉。乡镇村民委员会选举工作指导组、乡镇或者县（市、区）人民政府应当在收到申诉之日起七日内进行调查并依法处理。
日数余量 · 「七日内」
-/
def check_1fce0984abe0_33 := remaining .day 7
theorem rule_1fce0984abe0_33 (used : Nat) :
    (∃ r : Int, check_1fce0984abe0_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1fce0984abe0_33 .day 6, check_1fce0984abe0_33 .day 7, check_1fce0984abe0_33 .day 8, check_1fce0984abe0_33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第三十六条　村民委员会成员申请辞去职务，应当向村民委员会提出，并经村民会议或者村民代表会议讨论决定，其职务自村民会议或者村民代表会议讨论通过之日起终止。村民委员会应当自讨论通过之日起五日内公告，并报乡镇人民政府和县（市、区）基层群众自治指导监督部门备案。
日数余量 · 「自讨论通过之日起五日内」
-/
def check_1fce0984abe0_36 := remaining .day 5
theorem rule_1fce0984abe0_36 (used : Nat) :
    (∃ r : Int, check_1fce0984abe0_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_1fce0984abe0_36 .day 4, check_1fce0984abe0_36 .day 5, check_1fce0984abe0_36 .day 6, check_1fce0984abe0_36 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第四十二条　违反本办法规定，有下列行为之一的，由乡镇人民政府或者县（市、区）人民政府及其有关部门责令改正，对负有责任的领导人员和直接责任人员依法处理：
（一）未经法定程序，调整、变更村民委员会成员候选人的；
（二）指定、委派、撤换村民委员会成员的；
（三）未经依法批准，提前或者延期换届选举的；
（四）对举报、申诉或者发现的违法行为拒绝或者无故拖延调查处理的；
（五）其他违反村民委员会选举相关规定的行为。
任一情形 · 「违反本办法规定，有下列行为之一的，由乡镇人民政府或者县（市、区）人民政府及其有关部门责令改正，对负有责任的领导人员和直接责任人员依法处理：」
-/
def check_1fce0984abe0_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1fce0984abe0_42 (x1 x2 x3 x4 x5 : Bool) :
    check_1fce0984abe0_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1fce0984abe0_42, and_assoc]
example : (check_1fce0984abe0_42 false false false false false, check_1fce0984abe0_42 false false false false true, check_1fce0984abe0_42 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第四十六条　本办法自2026年9月1日起施行。
施行日 · 「本办法自2026年9月1日起施行。」
-/
def check_1fce0984abe0_46 := reached 20260901
theorem rule_1fce0984abe0_46 (d : Nat) (h : check_1fce0984abe0_46 d) (later : Nat) (le : d ≤ later) :
    check_1fce0984abe0_46 later := reached_later h le
example : ¬ check_1fce0984abe0_46 20260831 ∧ check_1fce0984abe0_46 20260901 := by
  unfold check_1fce0984abe0_46 reached
  decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文
第三十九条　违反本条例第十一条第二款，擅自发布或者伪造、篡改林业有害生物预警预报信息的，由林业主管部门给予警告，责令改正，并处5千元以上1万元以下罚款；造成严重后果的，处1万元以上2万元以下罚款。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def check_1b3e925060c1_39 := inBand 1000000 2000000
theorem rule_1b3e925060c1_39 (fen : Nat) :
    check_1b3e925060c1_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_1b3e925060c1_39 999999, check_1b3e925060c1_39 1000000, check_1b3e925060c1_39 2000000, check_1b3e925060c1_39 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文
第四十三条　违反本条例第二十条第一款，从国外引进林木种子、苗木未按照规定隔离试种即种植的，由林业有害生物防治检疫机构责令限期改正，没收违法所得；逾期不改正的，予以封存、销毁，并处2万元以上10万元以下罚款；造成外来危险性有害生物入侵的，处10万元以上30万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_1b3e925060c1_43 := inBand 2000000 10000000
theorem rule_1b3e925060c1_43 (fen : Nat) :
    check_1b3e925060c1_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1b3e925060c1_43 1999999, check_1b3e925060c1_43 2000000, check_1b3e925060c1_43 10000000, check_1b3e925060c1_43 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文
第四十四条　违反本条例第二十二条第二款，建设单位在施工结束后未及时回收、销毁松木或者其他可能携带疫病的木质材料的，由林业有害生物防治检疫机构责令限期回收、销毁，处1万元以上2万元以下罚款；逾期不回收、销毁的，依法确定第三方代为回收、销毁，所需费用由违法行为人承担；造成疫情扩散的，处5万元以上10万元以下罚款。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def check_1b3e925060c1_44 := inBand 1000000 2000000
theorem rule_1b3e925060c1_44 (fen : Nat) :
    check_1b3e925060c1_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_1b3e925060c1_44 999999, check_1b3e925060c1_44 1000000, check_1b3e925060c1_44 2000000, check_1b3e925060c1_44 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文
第四十六条　违反本条例第二十九条第三款，未按照规定对疫木进行定点安全利用的，由林业有害生物防治检疫机构责令改正，没收违法所得；拒不改正或者造成疫木流失的，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_1b3e925060c1_46 := inBand 1000000 5000000
theorem rule_1b3e925060c1_46 (fen : Nat) :
    check_1b3e925060c1_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1b3e925060c1_46 999999, check_1b3e925060c1_46 1000000, check_1b3e925060c1_46 5000000, check_1b3e925060c1_46 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文
第五十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_068a878dedaa_52 := reached 20250101
theorem rule_068a878dedaa_52 (d : Nat) (h : check_068a878dedaa_52 d) (later : Nat) (le : d ≤ later) :
    check_068a878dedaa_52 later := reached_later h le
example : ¬ check_068a878dedaa_52 20241231 ∧ check_068a878dedaa_52 20250101 := by
  unfold check_068a878dedaa_52 reached
  decide

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文
第十五条　森林火灾有下列情形之一的，各市（州）、县（市、区）森林防火指挥部应当及时报告省森林防火指挥部：
（一）森林过火面积五十公顷以上的；
（二）造成一人以上死亡或者三人以上重伤的；
（三）发生在森林自然保护区、森林风景名胜区、国有林场、森林公园范围内的；
（四）十二小时内明人尚未扑灭的；
（五）威胁居民区和重要设施安全的；
（六）发生在县级以上行政区域毗邻地区的；
（七）需要上级和辖区外单位支援扑救的。
任一情形 · 「森林火灾有下列情形之一的，各市（州）、县（市、区）森林防火指挥部应当及时报告省森林防火指挥部：」
-/
def check_92b41408f060_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_92b41408f060_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_92b41408f060_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_92b41408f060_15, and_assoc]
example : (check_92b41408f060_15 false false false false false false false, check_92b41408f060_15 false false false false false false true, check_92b41408f060_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文
第三十五条　违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）批准向新建、改建、扩建粘土砖生产企业供地，发放采矿许可证的；
（二）对规划设计方案不符合建筑节能强制性标准的建筑项目颁发建设工程规划许可证的；
（三）对施工图设计文件不符合建筑节能强制性标准的建筑项目予以备案和颁发施工许可证的；
（四）对不符合建筑节能强制性标准的建筑项目予以竣工验收备案的；
（五）其他不依法履行监督管理职责的行为。
任一情形 · 「违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_eb0208c26ead_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_eb0208c26ead_35 (x1 x2 x3 x4 x5 : Bool) :
    check_eb0208c26ead_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_eb0208c26ead_35, and_assoc]
example : (check_eb0208c26ead_35 false false false false false, check_eb0208c26ead_35 false false false false true, check_eb0208c26ead_35 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文
第十条　规划行政主管部门在审批民用机场净空保护区域内的建筑物或者设施项目时，应当书面征求民航管理部门的意见。民航管理部门应当在收到征求意见书之日起15日内作出书面答复。
日数余量 · 「15日内」
-/
def check_d4fdb04e05a8_10 := remaining .day 15
theorem rule_d4fdb04e05a8_10 (used : Nat) :
    (∃ r : Int, check_d4fdb04e05a8_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d4fdb04e05a8_10 .day 14, check_d4fdb04e05a8_10 .day 15, check_d4fdb04e05a8_10 .day 16, check_d4fdb04e05a8_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文
第十五条　在民用机场净空保护区边界接壤的区域使用飞艇、热气球、滑翔机、动力伞等航空器从事航空飞行的单位或者个人，需要划定临时飞行空域的，应当持有关升空物体的种类、放飞起止时间、放飞高度、活动范围等文字材料，依法向空中交通管理部门提出书面申请；受理部门在收到申请之日起3日内，决定是否予以批准，并书面告知申请人。
日数余量 · 「3日内」
-/
def check_d4fdb04e05a8_15 := remaining .day 3
theorem rule_d4fdb04e05a8_15 (used : Nat) :
    (∃ r : Int, check_d4fdb04e05a8_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d4fdb04e05a8_15 .day 2, check_d4fdb04e05a8_15 .day 3, check_d4fdb04e05a8_15 .day 4, check_d4fdb04e05a8_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文
第二十八条　违反本条例第十三条、第十四条规定，未经批准升放无人驾驶自由气球、系留气球或者升放后发生异常情形时不及时报告的，按照职责分工由民用机场所在地的市、州以上人民政府气象主管机构或者空中交通管理部门责令改正，给予警告；情节严重的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_d4fdb04e05a8_28 := inBand 1000000 5000000
theorem rule_d4fdb04e05a8_28 (fen : Nat) :
    check_d4fdb04e05a8_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d4fdb04e05a8_28 999999, check_d4fdb04e05a8_28 1000000, check_d4fdb04e05a8_28 5000000, check_d4fdb04e05a8_28 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文
第二十九条　违反本条例第十五条规定，未经批准使用飞艇、热气球、滑翔机、动力伞等航空器从事航空飞行或者未按批准的飞行计划飞行的，由空中交通管理部门责令改正，给予警告；情节严重的，处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_d4fdb04e05a8_29 := inBand 2000000 10000000
theorem rule_d4fdb04e05a8_29 (fen : Nat) :
    check_d4fdb04e05a8_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d4fdb04e05a8_29 1999999, check_d4fdb04e05a8_29 2000000, check_d4fdb04e05a8_29 10000000, check_d4fdb04e05a8_29 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文
第三十六条　违反本条例第二十三条第三款规定，应当进行气候可行性论证而未进行论证的项目，项目建设单位擅自开工建设的，由县级以上气象主管机构责令改正，给予警告，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_abc73e5515db_36 := inBand 1000000 5000000
theorem rule_abc73e5515db_36 (fen : Nat) :
    check_abc73e5515db_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_abc73e5515db_36 999999, check_abc73e5515db_36 1000000, check_abc73e5515db_36 5000000, check_abc73e5515db_36 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文
第三十八条　本条例自2018年8月1日起施行。
施行日 · 「本条例自2018年8月1日起施行。」
-/
def check_abc73e5515db_38 := reached 20180801
theorem rule_abc73e5515db_38 (d : Nat) (h : check_abc73e5515db_38 d) (later : Nat) (le : d ≤ later) :
    check_abc73e5515db_38 later := reached_later h le
example : ¬ check_abc73e5515db_38 20180731 ∧ check_abc73e5515db_38 20180801 := by
  unfold check_abc73e5515db_38 reached
  decide

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文
第三十六条　违反本条例第十九条第二款，水利工程管理者未按照规定执行经批准的调度规程（方案）、调度运用计划和调度指令的，由县级以上人民政府水行政主管部门责令限期改正，处警告；逾期未改正的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_8fea2cc63fca_36 := inBand 1000000 5000000
theorem rule_8fea2cc63fca_36 (fen : Nat) :
    check_8fea2cc63fca_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8fea2cc63fca_36 999999, check_8fea2cc63fca_36 1000000, check_8fea2cc63fca_36 5000000, check_8fea2cc63fca_36 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第七十一条　违反本条例规定，新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，未依法进行生态环境影响评价，建设单位擅自开工建设的，由生态环境主管部门责令其停止建设，并可以责令恢复原状，报批、审核类型为生态环境影响报告书的，处20万元以上100万元以下罚款，情节严重的，处100万元以上1000万元以下罚款；报批、审核类型为生态环境影响报告表的，处10万元以上50万元以下罚款，情节严重的，处50万元以上500万元以下罚款。被责令停止建设或者恢复原状，拒不执行的，由公安机关对其直接负责的主管人员和其他直接责任人员依法予以处罚。
罚款区间 · 「20万元以上100万元以下罚款」
-/
def check_11584eabb1f8_71 := inBand 20000000 100000000
theorem rule_11584eabb1f8_71 (fen : Nat) :
    check_11584eabb1f8_71 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_11584eabb1f8_71 19999999, check_11584eabb1f8_71 20000000, check_11584eabb1f8_71 100000000, check_11584eabb1f8_71 100000001) =
    (false, true, true, false) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第七十二条　餐饮、洗浴、洗涤、洗车经营者直接向水体排放污水的，由生态环境主管部门责令停止违法行为，限期改正，没收违法所得，并处2万元以上5万元以下罚款；情节严重的，责令停业，依法吊销许可证。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_11584eabb1f8_72 := inBand 2000000 5000000
theorem rule_11584eabb1f8_72 (fen : Nat) :
    check_11584eabb1f8_72 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_11584eabb1f8_72 1999999, check_11584eabb1f8_72 2000000, check_11584eabb1f8_72 5000000, check_11584eabb1f8_72 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第七十三条　违反本条例规定，通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行水污染防治设施等逃避监管的方式排放水污染物的，由生态环境主管部门责令改正，处10万元以上100万元以下罚款，责令限制生产、停产整治，由公安机关对其直接负责的主管人员和其他直接责任人员依法予以处罚；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭，并由公安机关对其直接负责的主管人员和其他直接责任人员依法予以处罚。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_11584eabb1f8_73 := inBand 10000000 100000000
theorem rule_11584eabb1f8_73 (fen : Nat) :
    check_11584eabb1f8_73 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_11584eabb1f8_73 9999999, check_11584eabb1f8_73 10000000, check_11584eabb1f8_73 100000000, check_11584eabb1f8_73 100000001) =
    (false, true, true, false) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第七十四条　在江河、湖泊、水库、运河、塘堰养殖珍珠的，由农业农村主管部门责令停止违法行为，没收违法所得，并处5万元以上10万元以下罚款。
在江河、湖泊、水库、运河违法围栏围网养殖的，由农业农村主管部门责令限期拆除，没收违法所得；逾期不拆除的，由农业农村主管部门依法确定有关单位代为拆除，所需费用由违法行为人承担，并处1万元以上5万元以下罚款。
在江河、湖泊、水库、运河投肥（粪）养殖的，由农业农村主管部门责令停止违法行为，采取补救措施，处500元以上1万元以下罚款。污染水体的，由生态环境主管部门责令停止违法行为，没收违法所得，并处5万元以上10万元以下罚款；情节严重的，处10万元以上30万元以下罚款，由发证机关吊销养殖证。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_11584eabb1f8_74 := inBand 1000000 5000000
theorem rule_11584eabb1f8_74 (fen : Nat) :
    check_11584eabb1f8_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_11584eabb1f8_74 999999, check_11584eabb1f8_74 1000000, check_11584eabb1f8_74 5000000, check_11584eabb1f8_74 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第七十六条　违反本条例规定，损毁或者擅自移动饮用水水源保护区地理界标、护栏围网和警示标志的，由生态环境主管部门责令停止违法行为，恢复原状；情节严重的，处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_11584eabb1f8_76 := inBand 200000 1000000
theorem rule_11584eabb1f8_76 (fen : Nat) :
    check_11584eabb1f8_76 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_11584eabb1f8_76 199999, check_11584eabb1f8_76 200000, check_11584eabb1f8_76 1000000, check_11584eabb1f8_76 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第七十七条　违反本条例规定，未按照规定对所排放的水污染物进行监测，未建立管理台账，或者未安装水污染物排放监测设备，未按照规定与生态环境主管部门的监控设备联网，未保证监测设备正常运行，或者未保存原始监测记录、管理台账的，由生态环境主管部门责令改正，处2万元以上20万元以下罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_11584eabb1f8_77 := inBand 2000000 20000000
theorem rule_11584eabb1f8_77 (fen : Nat) :
    check_11584eabb1f8_77 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_11584eabb1f8_77 1999999, check_11584eabb1f8_77 2000000, check_11584eabb1f8_77 20000000, check_11584eabb1f8_77 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第七十八条　违反本条例规定，排污单位发生事故或者其他突发性事件，造成或者可能造成水污染事故，未及时报告的，由生态环境主管部门或者其他负有水污染防治监督管理职责的部门责令改正，处5万元以上50万元以下罚款，对直接负责的主管人员和其他直接责任人员处1万元以上10万元以下罚款，并可以暂扣或者吊销相关任职资格许可。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_11584eabb1f8_78 := inBand 5000000 50000000
theorem rule_11584eabb1f8_78 (fen : Nat) :
    check_11584eabb1f8_78 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_11584eabb1f8_78 4999999, check_11584eabb1f8_78 5000000, check_11584eabb1f8_78 50000000, check_11584eabb1f8_78 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文
第二十六条　禁止下列危害航道通航安全的行为：
（一）在航道内设置渔具或者水产养殖设施的；
（二）在航道和航道保护范围内倾倒砂石、泥土、垃圾以及其他废弃物的；
（三）在通航建筑物及其引航道和船舶调度区内从事货物装卸、水上加油、船舶维修、捕鱼等，影响通航建筑物正常运行的；
（四）在航道内游泳、漂流，严重影响通航安全的；
（五）危害通航建筑物、航标等航道设施安全的；
（六）其他危害航道通航安全的行为。
禁止行为 · 「禁止下列危害航道通航安全的行为：」
-/
def check_9e49b8e8a7f1_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9e49b8e8a7f1_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9e49b8e8a7f1_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9e49b8e8a7f1_26, and_assoc]
example : (check_9e49b8e8a7f1_26 false false false false false false, check_9e49b8e8a7f1_26 false false false false false true, check_9e49b8e8a7f1_26 true false false false false false) =
    (false, true, true) := by decide

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文
第五十三条　有下列情形之一的，交通运输主管部门可以根据情况采取限时航行、单航、封航等临时性措施，并予公告：
（一）恶劣天气、异常水情、自然灾害；
（二）大范围水上施工作业；
（三）影响航行的水上交通事故；
（四）水上大型群众性活动或者体育比赛；
（五）应急抢险；
（六）对航行安全影响较大的其他情形。
任一情形 · 「有下列情形之一的，交通运输主管部门可以根据情况采取限时航行、单航、封航等临时性措施，并予公告：」
-/
def check_9e49b8e8a7f1_53 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9e49b8e8a7f1_53 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9e49b8e8a7f1_53 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9e49b8e8a7f1_53, and_assoc]
example : (check_9e49b8e8a7f1_53 false false false false false false, check_9e49b8e8a7f1_53 false false false false false true, check_9e49b8e8a7f1_53 true false false false false false) =
    (false, true, true) := by decide

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文
第七十条　违反本条例第三十九条第二款规定，水路运输经营者使用未取得船舶营运证件的船舶从事水路运输，或者擅自改装船舶增加载客定额、载货定额的，由交通运输主管部门责令该船停止经营，没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得或者违法所得不足2万元的，处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_9e49b8e8a7f1_70 := inBand 2000000 10000000
theorem rule_9e49b8e8a7f1_70 (fen : Nat) :
    check_9e49b8e8a7f1_70 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9e49b8e8a7f1_70 1999999, check_9e49b8e8a7f1_70 2000000, check_9e49b8e8a7f1_70 10000000, check_9e49b8e8a7f1_70 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文
第七十三条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_9e49b8e8a7f1_73 := reached 20260801
theorem rule_9e49b8e8a7f1_73 (d : Nat) (h : check_9e49b8e8a7f1_73 d) (later : Nat) (le : d ≤ later) :
    check_9e49b8e8a7f1_73 later := reached_later h le
example : ¬ check_9e49b8e8a7f1_73 20260731 ∧ check_9e49b8e8a7f1_73 20260801 := by
  unfold check_9e49b8e8a7f1_73 reached
  decide

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文
第六十八条　违反本条例第二十条第四款规定，未依法取得排污许可排放水污染物的，由生态环境主管部门责令改正，处20万元以上100万元以下罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放水污染物的，由公安机关对其直接负责的主管人员和其他直接责任人员依法予以处罚。
违反本条例第二十条第四款规定，未按照排污许可规定排放水污染物的，由生态环境主管部门责令改正，处10万元以上100万元以下罚款，并可以责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「20万元以上100万元以下罚款」
-/
def check_c678db679fa1_68 := inBand 20000000 100000000
theorem rule_c678db679fa1_68 (fen : Nat) :
    check_c678db679fa1_68 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_c678db679fa1_68 19999999, check_c678db679fa1_68 20000000, check_c678db679fa1_68 100000000, check_c678db679fa1_68 100000001) =
    (false, true, true, false) := by decide

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文
第六十九条　违反本条例第二十五条第三款规定，在汉江流域销售剧毒、高毒、高残留农药（含除草剂）及其混剂的，由农业农村主管部门责令停止销售，没收违法所得和违法经营的农药以及用于违法经营的工具、设备等，违法销售的农药货值金额不足1万元的，并处5千元以上5万元以下罚款；货值金额1万元以上的，并处货值金额五倍以上十倍以下罚款。
使用剧毒、高毒、高残留农药（含除草剂）及其混剂，使用者为单位的，处5万元以上10万元以下罚款；使用者为个人的，处500元以上2千元以下罚款，情节严重的，处2千元以上1万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_c678db679fa1_69 := inBand 5000000 10000000
theorem rule_c678db679fa1_69 (fen : Nat) :
    check_c678db679fa1_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c678db679fa1_69 4999999, check_c678db679fa1_69 5000000, check_c678db679fa1_69 10000000, check_c678db679fa1_69 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文
第七十条　违反本条例第二十八条第二款规定，纳入排放标准管理的水产养殖者超过污染物排放标准排放水产养殖尾水的，由生态环境主管部门责令改正，处10万元以上100万元以下罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第二十八条第二款规定，未纳入排放标准管理的水产养殖者直接排放未经无害化处理的水产养殖尾水的，由生态环境主管部门予以警告，责令停止违法行为。污染水体的，处2万元以上20万元以下罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_c678db679fa1_70 := inBand 10000000 100000000
theorem rule_c678db679fa1_70 (fen : Nat) :
    check_c678db679fa1_70 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_c678db679fa1_70 9999999, check_c678db679fa1_70 10000000, check_c678db679fa1_70 100000000, check_c678db679fa1_70 100000001) =
    (false, true, true, false) := by decide

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文
第七十一条　违反本条例第三十一条第三款规定，在汉江流域生产、销售含磷洗涤用品的，由市场监督管理部门责令停止生产、销售，没收违法所得和违法生产、销售的产品，并处违法生产、销售产品货值金额等值以上三倍以下罚款。
服务业经营者以及工业企业使用含磷洗涤用品的，由生态环境主管部门予以警告，责令停止使用，处2千元以上1万元以下罚款；情节严重的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_c678db679fa1_71 := inBand 1000000 3000000
theorem rule_c678db679fa1_71 (fen : Nat) :
    check_c678db679fa1_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c678db679fa1_71 999999, check_c678db679fa1_71 1000000, check_c678db679fa1_71 3000000, check_c678db679fa1_71 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文
第十六条　申请从事河道采砂的单位和个人应当符合下列条件：
（一）有依法取得的营业执照；
（二）有符合环保等要求的采砂作业方式；
（三）有符合要求的采砂设备和采砂技术人员；
（四）用船舶采砂的，船舶、船员的证书齐全有效；
（五）无非法采砂失信行为和不良记录；
（六）法律、法规规定的其他条件。
全部条件 · 「申请从事河道采砂的单位和个人应当符合下列条件：」
-/
def check_4eae8bf072a2_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_4eae8bf072a2_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4eae8bf072a2_16 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_4eae8bf072a2_16, and_assoc]
example : (check_4eae8bf072a2_16 true true true true true true, check_4eae8bf072a2_16 true true true true true false, check_4eae8bf072a2_16 false true true true true true) =
    (true, false, false) := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文
第三十八条　违反本条例第十二条第一款、第十四条第三款规定，未依法取得许可从事采砂活动或者在禁采区和禁采期从事采砂活动的，由河道采砂主管部门责令停止违法行为，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额二倍以上二十倍以下罚款；货值金额不足10万元的，并处20万元以上200万元以下罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「20万元以上200万元以下罚款」
-/
def check_4eae8bf072a2_38 := inBand 20000000 200000000
theorem rule_4eae8bf072a2_38 (fen : Nat) :
    check_4eae8bf072a2_38 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_4eae8bf072a2_38 19999999, check_4eae8bf072a2_38 20000000, check_4eae8bf072a2_38 200000000, check_4eae8bf072a2_38 200000001) =
    (false, true, true, false) := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文
第三十九条　违反本条例第二十一条第四款规定，伪造、涂改、买卖、出租、出借或者以其他方式非法转让河道采砂许可证的，由河道采砂主管部门吊销河道采砂许可证或者收缴伪造的河道采砂许可证，没收违法所得，并处3万元以上10万元以下罚款。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_4eae8bf072a2_39 := inBand 3000000 10000000
theorem rule_4eae8bf072a2_39 (fen : Nat) :
    check_4eae8bf072a2_39 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_4eae8bf072a2_39 2999999, check_4eae8bf072a2_39 3000000, check_4eae8bf072a2_39 10000000, check_4eae8bf072a2_39 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文
第四十条　违反本条例第二十四条第一项规定，未按照河道采砂许可规定采砂的，由河道采砂主管部门责令停止违法行为，扣押违法采砂船舶（机具），没收违法所得，并处3万元以上10万元以下罚款；情节严重的，吊销河道采砂许可证，并处10万元以上20万元以下罚款。
违反本条例第二十四条第四项规定，在河道管理范围内擅自设置砂场、堆积砂石或者弃料的，由河道采砂主管部门责令限期改正，清除堆积的砂石、弃料或者采取其他措施恢复原貌；逾期未改正的，处1万元以上5万元以下罚款。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_4eae8bf072a2_40 := inBand 3000000 10000000
theorem rule_4eae8bf072a2_40 (fen : Nat) :
    check_4eae8bf072a2_40 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_4eae8bf072a2_40 2999999, check_4eae8bf072a2_40 3000000, check_4eae8bf072a2_40 10000000, check_4eae8bf072a2_40 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文
第四十二条　违反本条例第二十六条规定，采砂船舶在禁采区滞留，未取得河道采砂许可证的采砂船舶在可采区滞留或者采砂船舶在禁采期未按指定位置集中停放或者擅自离开的，由河道采砂主管部门责令限期改正，并处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_4eae8bf072a2_42 := inBand 1000000 3000000
theorem rule_4eae8bf072a2_42 (fen : Nat) :
    check_4eae8bf072a2_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4eae8bf072a2_42 999999, check_4eae8bf072a2_42 1000000, check_4eae8bf072a2_42 3000000, check_4eae8bf072a2_42 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文
第四十三条　违反本条例第二十七条第一款规定，在河道管理范围内装运没有合法来源凭证的河道砂石的，由交通运输主管部门扣押违法运砂船舶（车辆），没收违法所得和所运砂石，并处1万元以上5万元以下罚款。在河道管理范围内收购、销售没有合法来源凭证的河道砂石的，由河道采砂主管部门没收违法所得和砂石，并处5万元以上20万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_4eae8bf072a2_43 := inBand 1000000 5000000
theorem rule_4eae8bf072a2_43 (fen : Nat) :
    check_4eae8bf072a2_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4eae8bf072a2_43 999999, check_4eae8bf072a2_43 1000000, check_4eae8bf072a2_43 5000000, check_4eae8bf072a2_43 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文
第二十二条　申请人有下列情形之一的，法律援助机构可以直接认定为符合法律援助条件，无须出具经济困难承诺书：
（一）属于农村五保供养对象的；
（二）正在领取最低生活保障金、孤儿保障金或者生活困难救助金的；
（三）在社会福利机构由政府供养的；
（四）无固定生活来源的城镇零就业家庭，有特殊困难的残疾人、老年人、患有重大疾病的人；
（五）农村进城务工人员请求支付劳动报酬或者工伤赔偿的；
（六）主张因见义勇为行为或者为保护社会公共利益产生民事权益的。
任一情形 · 「申请人有下列情形之一的，法律援助机构可以直接认定为符合法律援助条件，无须出具经济困难承诺书：」
-/
def check_09bf010a5a0e_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_09bf010a5a0e_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_09bf010a5a0e_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_09bf010a5a0e_22, and_assoc]
example : (check_09bf010a5a0e_22 false false false false false false, check_09bf010a5a0e_22 false false false false false true, check_09bf010a5a0e_22 true false false false false false) =
    (false, true, true) := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文
第二十三条　申请人有下列情形之一的，法律援助机构可以先行提供法律援助，事后由申请人补交有关材料：
（一）申请人面临重大人身或者财产损害危险的；
（二）申请事项法定期限即将届满的；
（三）有其他紧急或者特殊情形的。
任一情形 · 「申请人有下列情形之一的，法律援助机构可以先行提供法律援助，事后由申请人补交有关材料：」
-/
def check_09bf010a5a0e_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_09bf010a5a0e_23 (x1 x2 x3 : Bool) :
    check_09bf010a5a0e_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_09bf010a5a0e_23, and_assoc]
example : (check_09bf010a5a0e_23 false false false, check_09bf010a5a0e_23 false false true, check_09bf010a5a0e_23 true false false) =
    (false, true, true) := by decide

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文
第四十五条　流动人口到居住地居住登记半年以上，符合有合法稳定就业、合法稳定住所、连续就读条件之一的，可以申领居住证。
社区流动人口服务和管理站收到流动人口申领居住证的材料后，应当在三日内送交公安派出所。
公安机关接到流动人口申领居住证的材料后，应当及时审核，并自受理之日起十五日内制作发放居住证。在偏远地区、交通不便的地区或者因特殊情况，不能按期制作发放居住证的，设区的市级以上地方人民政府在实施办法中可以对制作发放时限作出延长规定，但延长后最长不得超过三十日。
日数余量 · 「三日内」
-/
def check_176346ce7c47_45 := remaining .day 3
theorem rule_176346ce7c47_45 (used : Nat) :
    (∃ r : Int, check_176346ce7c47_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_176346ce7c47_45 .day 2, check_176346ce7c47_45 .day 3, check_176346ce7c47_45 .day 4, check_176346ce7c47_45 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文
第五十二条　流动人口承租房屋，应当如实向房屋出租人说明租住人数，出示有效身份证件，按照本条例规定申报居住登记、申领居住证。共同居住人员发生变更，应当在三日内告知房屋出租人以及居住地公安派出所或者社区流动人口服务和管理站。
日数余量 · 「三日内」
-/
def check_176346ce7c47_52 := remaining .day 3
theorem rule_176346ce7c47_52 (used : Nat) :
    (∃ r : Int, check_176346ce7c47_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_176346ce7c47_52 .day 2, check_176346ce7c47_52 .day 3, check_176346ce7c47_52 .day 4, check_176346ce7c47_52 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文
第五十六条　违反本条例第四十三条规定，流动人口不按照规定申报居住登记的，由公安机关给予警告，责令限期改正。
违反本条例第四十四条、第四十六条规定，负责登记的相关单位未按规定办理登记、报送信息或者登记不实的，由公安机关对相关单位予以警告，责令限期改正；逾期不改正的，处1000元以上5000元以下罚款；违反治安管理法律法规的，依法给予治安处罚。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_176346ce7c47_56 := inBand 100000 500000
theorem rule_176346ce7c47_56 (fen : Nat) :
    check_176346ce7c47_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_176346ce7c47_56 99999, check_176346ce7c47_56 100000, check_176346ce7c47_56 500000, check_176346ce7c47_56 500001) =
    (false, true, true, false) := by decide

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文
第五十七条　违反本条例第五十条第一款第一项、第二项、第三项规定，由公安机关给予警告、责令改正，处200元以下罚款。违反本条例第五十条第一款第四项、第五项规定，由公安机关处200元以上1000元以下罚款。上述违法行为有违法所得的，没收违法所得。伪造、变造的居住证和骗领的居住证，由公安机关予以收缴。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_176346ce7c47_57 := inBand 20000 100000
theorem rule_176346ce7c47_57 (fen : Nat) :
    check_176346ce7c47_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_176346ce7c47_57 19999, check_176346ce7c47_57 20000, check_176346ce7c47_57 100000, check_176346ce7c47_57 100001) =
    (false, true, true, false) := by decide

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文
第二十七条　编制公开出版的本省各类地图和制作附有地图图形的产品（以下统称地图），应当在出版或者制作前将样图报省测绘行政主管部门审核，并在出版或者制作后30日内将出版样本报省测绘行政主管部门备案。
编制公开出版的市、州、县（区）各类地图，应当事先在当地测绘行政主管部门登记；编制公开出版涉及专业内容的地图，应当事先将专业内容报省人民政府有关部门审核。
日数余量 · 「30日内」
-/
def check_ee0d4604dfa3_27 := remaining .day 30
theorem rule_ee0d4604dfa3_27 (used : Nat) :
    (∃ r : Int, check_ee0d4604dfa3_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ee0d4604dfa3_27 .day 29, check_ee0d4604dfa3_27 .day 30, check_ee0d4604dfa3_27 .day 31, check_ee0d4604dfa3_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文
第三十五条　违反本条例规定，有下列行为之一的，由测绘行政主管部门给予警告，责令改正，有违法所得的，没收违法所得；逾期不改正的，可并处2000元以上3万元以下罚款，由主管部门对负有直接责任的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任。
（一）擅自发布本省行政区域内重要地理信息数据的；
（二）承担测绘项目的单位施测前未按照规定履行登记手续的；
（三）未经测绘成果所有者许可，擅自使用或者向第三方提供使用的。
罚款区间 · 「2000元以上3万元以下罚款」
-/
def check_ee0d4604dfa3_35 := inBand 200000 3000000
theorem rule_ee0d4604dfa3_35 (fen : Nat) :
    check_ee0d4604dfa3_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (check_ee0d4604dfa3_35 199999, check_ee0d4604dfa3_35 200000, check_ee0d4604dfa3_35 3000000, check_ee0d4604dfa3_35 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文
第十九条　经营者提供商品或者服务，有下列情形之一，且不能证明自己并非欺骗、误导消费者的，属于欺诈行为：
（一）提供不符合保障人身财产安全要求的商品或者服务；
（二）提供失效、变质的商品；
（三）提供伪造或者冒用厂名厂址、伪造产地或者篡改生产日期的商品；
（四）提供伪造或者冒用认证标志等质量标志的商品；
（五）提供侵犯他人注册商标专用权的商品或者服务；
（六）提供伪造或者冒用他人特有的名称、包装、装潢的商品或者服务；
（七）法律法规规定的其他行为。
任一情形 · 「经营者提供商品或者服务，有下列情形之一，且不能证明自己并非欺骗、误导消费者的，属于欺诈行为：」
-/
def check_95bd2cc527c3_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_95bd2cc527c3_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_95bd2cc527c3_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_95bd2cc527c3_19, and_assoc]
example : (check_95bd2cc527c3_19 false false false false false false false, check_95bd2cc527c3_19 false false false false false false true, check_95bd2cc527c3_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文
第二十条　经营者不得故意拖延、无理拒绝消费者的合法要求。经营者有下列情形之一的，视为故意拖延或者无理拒绝：
（一）不符合质量要求的商品或者服务，自当事人约定期满之日起或者消费者提出要求之日起超过十五日，无正当理由拒不履行修理、重作、更换、退货、补足商品数量、退还货款或者服务费用、赔偿损失等义务的；
（二）适用无理由退货的商品，自收到消费者退货要求之日起超过十五日未办理退货手续，自收到退货商品之日起超过十五日未退还消费者支付的商品价款，或者以消费者已拆封、查验影响商品完好为由拒绝退货的；
（三）以单用途商业预付卡的方式提供商品或者服务，应当予以退款，自当事人约定期满之日起或者消费者提出退款要求之日起超过十五日未退款的；
（四）法律法规规定的其他行为。
任一情形 · 「经营者有下列情形之一的，视为故意拖延或者无理拒绝：」
-/
def check_95bd2cc527c3_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_95bd2cc527c3_20 (x1 x2 x3 x4 : Bool) :
    check_95bd2cc527c3_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_95bd2cc527c3_20, and_assoc]
example : (check_95bd2cc527c3_20 false false false false, check_95bd2cc527c3_20 false false false true, check_95bd2cc527c3_20 true false false false) =
    (false, true, true) := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文
第二十六条　非学历教育培训服务业经营者应当如实告知消费者办学性质、教育项目、课程设置、师资情况、教学地址及设施、收费项目、收费标准、发放证书的认可机构等信息。法律法规对其有资质资格要求的，应当依法取得资质资格。
非学历教育培训服务经营者应当与教育培训对象或者其监护人订立合同，可以采用书面形式、口头形式或者其他形式，并开具本教育培训机构的合法收费凭证。
有下列情形之一，消费者有权要求经营者退还有关费用：
（一）不具备合法资格招收受教育者；
（二）以招生简章、招生广告等方式作虚假或者引人误解的宣传、允诺；
（三）擅自提高收费标准或者增加收费项目；
（四）未按照规定安排具备相应资质的人员从事教学活动；
（五）不能提供保障人身安全和符合教学要求的场所、设施设备；
（六）颁发的证书与承诺不一致；
（七）有辱骂、体罚受教育者等严重违反教育规范的行为；
（八）法律法规规定的其他侵害消费者合法权益的行为。
任一情形 · 「有下列情形之一，消费者有权要求经营者退还有关费用：」
-/
def check_95bd2cc527c3_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_95bd2cc527c3_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_95bd2cc527c3_26 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_95bd2cc527c3_26, and_assoc]
example : (check_95bd2cc527c3_26 false false false false false false false false, check_95bd2cc527c3_26 false false false false false false false true, check_95bd2cc527c3_26 true false false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文
第四十一条　消费者委员会就消费者合法权益保护问题，向有关行政部门反映、查询的，有关行政部门应当在七日内答复。
消费者委员会对消费者权益保护工作提出合理建议的，有关行政部门应当予以研究、采纳。
日数余量 · 「七日内」
-/
def check_95bd2cc527c3_41 := remaining .day 7
theorem rule_95bd2cc527c3_41 (used : Nat) :
    (∃ r : Int, check_95bd2cc527c3_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_95bd2cc527c3_41 .day 6, check_95bd2cc527c3_41 .day 7, check_95bd2cc527c3_41 .day 8, check_95bd2cc527c3_41 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文
第五十一条　经营者违反本条例第十二条第一款，未按照规定发放单用途商业预付卡或者备案的，由商务主管部门责令限期改正；逾期不改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_95bd2cc527c3_51 := inBand 1000000 3000000
theorem rule_95bd2cc527c3_51 (fen : Nat) :
    check_95bd2cc527c3_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_95bd2cc527c3_51 999999, check_95bd2cc527c3_51 1000000, check_95bd2cc527c3_51 3000000, check_95bd2cc527c3_51 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第十七条　从事生产加工、销售、餐饮、休闲娱乐、住宿服务等的个体工商业主应当根据生产经营特点，加强生产经营场所用火、用电、用油、用气以及仓储物品的消防安全管理，落实防火措施，配置必要的消防设备，保证疏散通道畅通，开展经常性的防火安全自查，消除火灾隐患。
个体工商业主生产经营中具有下列情形之一的，应当履行单位的消防安全职责：
（一）生产、经营、储存易燃易爆危险品的；
（二）经营、使用建筑面积二百平方米以上的人员密集场所的；
（三）从业人员十人以上的；
（四）较大火灾危险性的其他情形。
任一情形 · 「个体工商业主生产经营中具有下列情形之一的，应当履行单位的消防安全职责：」
-/
def check_0292a1a33743_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0292a1a33743_17 (x1 x2 x3 x4 : Bool) :
    check_0292a1a33743_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0292a1a33743_17, and_assoc]
example : (check_0292a1a33743_17 false false false false, check_0292a1a33743_17 false false false true, check_0292a1a33743_17 true false false false) =
    (false, true, true) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第二十三条　公众聚集场所投入使用、营业前消防安全检查实行告知承诺管理。公众聚集场所在投入使用、营业前，建设单位或者使用单位应当向场所所在地的县级以上人民政府消防救援机构申请消防安全检查，作出场所符合消防技术标准和管理规定的承诺，提交规定的材料，并对其承诺和材料的真实性负责。
消防救援机构对申请人提交的材料进行审查；申请材料齐全、符合法定形式的，应当予以许可。消防救援机构应当根据消防技术标准和管理规定，及时对作出承诺的公众聚集场所进行核查。
申请人选择不采用告知承诺方式办理的，消防救援机构应当自受理申请之日起十个工作日内，根据消防技术标准和管理规定，对该场所进行检查。经检查符合消防安全要求的，应当予以许可。
公众聚集场所未经消防救援机构许可的，不得投入使用、营业。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_0292a1a33743_23 := remaining .workday 10
theorem rule_0292a1a33743_23 (used : Nat) :
    (∃ r : Int, check_0292a1a33743_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_0292a1a33743_23 .workday 9, check_0292a1a33743_23 .workday 10, check_0292a1a33743_23 .workday 11, check_0292a1a33743_23 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第五十二条　消防救援机构应当向社会公布消防安全违法行为监督举报、投诉电话。
接到消防安全违法行为的举报、投诉，应当依法受理、登记，并按照下列规定进行实地核查：
（一）对举报或者投诉占用、堵塞、封闭疏散通道、安全出口或者其他妨碍安全疏散行为，以及损坏、擅自停用消防设施器材的，应当在接到举报、投诉后二十四小时内进行核查；
（二）对举报、投诉本款第（一）项以外的消防安全违法行为，应当在接到举报或者投诉之日起三日内进行核查。
核查后，对消防安全违法行为依法处理。处理情况应当及时告知举报、投诉人；无法告知的，应当在受理登记中注明。
日数余量 · 「三日内」
-/
def check_0292a1a33743_52 := remaining .day 3
theorem rule_0292a1a33743_52 (used : Nat) :
    (∃ r : Int, check_0292a1a33743_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0292a1a33743_52 .day 2, check_0292a1a33743_52 .day 3, check_0292a1a33743_52 .day 4, check_0292a1a33743_52 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第五十三条　消防救援机构、公安派出所在消防监督检查中发现火灾隐患的，应当责令有关单位或者个人立即采取措施消除隐患；对存在重大火灾隐患的，消防救援机构应当向社会公布，提示公众注意消防安全。
有关单位和个人应当按照消防救援机构和公安派出所的整改意见，在规定期限内整改。消防救援机构和公安派出所应当对整改情况进行检查。
不及时消除火灾隐患可能严重威胁公共安全的，消防救援机构应当依照规定对危险部位或者场所采取临时查封措施。
火灾隐患消除后，当事人申请解除查封的，消防救援机构应当自收到申请之日起三日内进行检查，自检查之日起三日内作出是否同意解除临时查封的决定，并送达当事人。
日数余量 · 「自收到申请之日起三日内」
-/
def check_0292a1a33743_53 := remaining .day 3
theorem rule_0292a1a33743_53 (used : Nat) :
    (∃ r : Int, check_0292a1a33743_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0292a1a33743_53 .day 2, check_0292a1a33743_53 .day 3, check_0292a1a33743_53 .day 4, check_0292a1a33743_53 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第六十条　违反本条例第十七条第一款规定，个体工商业主不依法履行消防安全职责的，由消防救援机构责令限期改正；逾期不改正的，责令停产停业，并处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_0292a1a33743_60 := inBand 100000 1000000
theorem rule_0292a1a33743_60 (fen : Nat) :
    check_0292a1a33743_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0292a1a33743_60 99999, check_0292a1a33743_60 100000, check_0292a1a33743_60 1000000, check_0292a1a33743_60 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第六十一条　违反本条例第二十二条规定，施工现场不符合消防安全规定的，由消防救援机构责令限期改正；逾期不改正的，责令停止施工，并处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_0292a1a33743_61 := inBand 500000 5000000
theorem rule_0292a1a33743_61 (fen : Nat) :
    check_0292a1a33743_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0292a1a33743_61 499999, check_0292a1a33743_61 500000, check_0292a1a33743_61 5000000, check_0292a1a33743_61 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第六十二条　违反本条例第二十四条第一款规定，生产、销售不合格的消防产品或者国家明令淘汰的消防产品的，由市场监督管理部门依照《中华人民共和国产品质量法》的规定从重处罚。人员密集场所使用不合格的消防产品或者国家明令淘汰的消防产品的，由消防救援机构责令限期改正；逾期不改正的，处5000元以上5万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处500元以上2000元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_0292a1a33743_62 := inBand 500000 5000000
theorem rule_0292a1a33743_62 (fen : Nat) :
    check_0292a1a33743_62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0292a1a33743_62 499999, check_0292a1a33743_62 500000, check_0292a1a33743_62 5000000, check_0292a1a33743_62 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第六十三条　违反本条例第二十九条规定，人员密集场所未依法提示消防安全事项的，由消防救援机构责令限期改正；逾期不改正的，处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_0292a1a33743_63 := inBand 200000 1000000
theorem rule_0292a1a33743_63 (fen : Nat) :
    check_0292a1a33743_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0292a1a33743_63 199999, check_0292a1a33743_63 200000, check_0292a1a33743_63 1000000, check_0292a1a33743_63 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第六十四条　违反本条例第三十一条第一款规定，有关单位未依法对自动消防系统进行检测和维修的，由消防救援机构责令限期改正；逾期不改正的，处1000元以上1万元以下罚款。
违反本条例第三十一条第二款规定，消防控制室没有操作人员二十四小时值守的，由消防救援机构处500元以上5000元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_0292a1a33743_64 := inBand 100000 1000000
theorem rule_0292a1a33743_64 (fen : Nat) :
    check_0292a1a33743_64 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0292a1a33743_64 99999, check_0292a1a33743_64 100000, check_0292a1a33743_64 1000000, check_0292a1a33743_64 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第六十五条　违反本条例第三十五条第三款规定，有关消防从业人员未经消防行业职业技能鉴定并持证上岗的，由消防救援机构责令录用单位限期改正；逾期不改正的，处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_0292a1a33743_65 := inBand 100000 1000000
theorem rule_0292a1a33743_65 (fen : Nat) :
    check_0292a1a33743_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0292a1a33743_65 99999, check_0292a1a33743_65 100000, check_0292a1a33743_65 1000000, check_0292a1a33743_65 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第七条　县级以上人民政府价格主管部门及其工作人员在涉案财物价格认定中不得有下列行为：
（一）出具虚假的价格认定结论书；
（二）泄露国家秘密、商业秘密、工作秘密或者个人隐私；
（三）索取、收受当事人的财物或者牟取其他不正当利益；
（四）法律、法规禁止的其他行为。
禁止行为 · 「县级以上人民政府价格主管部门及其工作人员在涉案财物价格认定中不得有下列行为：」
-/
def check_b5ad06b48b6d_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b5ad06b48b6d_7 (x1 x2 x3 x4 : Bool) :
    check_b5ad06b48b6d_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b5ad06b48b6d_7, and_assoc]
example : (check_b5ad06b48b6d_7 false false false false, check_b5ad06b48b6d_7 false false false true, check_b5ad06b48b6d_7 true false false false) =
    (false, true, true) := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第十一条　县级以上人民政府价格主管部门应当自收到价格认定协助书之日起五个工作日内决定是否受理。决定受理的，应当出具受理通知书；不予受理的，应当出具不予受理通知书。
有下列情形之一的，县级以上人民政府价格主管部门应当书面告知提出机关补充相关材料：
（一）价格认定协助书内容不符合要求的；
（二）相关材料不齐全的；
（三）应当提供有效的真伪、质量、技术等检测、鉴定报告而未提供的；
（四）提出价格认定时，价格认定标的已灭失或者其状态与价格认定基准日发生较大变化，提出机关未确定其在价格认定基准日状态的。
提出机关补足相关材料后，符合受理条件的，县级以上人民政府价格主管部门应当及时受理。
工作日数余量 · 「自收到价格认定协助书之日起五个工作日内」
-/
def check_b5ad06b48b6d_11 := remaining .workday 5
theorem rule_b5ad06b48b6d_11 (used : Nat) :
    (∃ r : Int, check_b5ad06b48b6d_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b5ad06b48b6d_11 .workday 4, check_b5ad06b48b6d_11 .workday 5, check_b5ad06b48b6d_11 .workday 6, check_b5ad06b48b6d_11 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第十二条　有下列情形之一的，县级以上人民政府价格主管部门可以不予受理：
（一）不符合本条例规定的价格认定范围的；
（二）提出机关不予配合、隐瞒或者拒绝提供相关资料的；
（三）涉案财物已经灭失、提出机关无法提供详实资料的；
（四）法律、法规规定无需进行价格认定的；
（五）具有其他不予受理的情形的。
任一情形 · 「有下列情形之一的，县级以上人民政府价格主管部门可以不予受理：」
-/
def check_b5ad06b48b6d_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b5ad06b48b6d_12 (x1 x2 x3 x4 x5 : Bool) :
    check_b5ad06b48b6d_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b5ad06b48b6d_12, and_assoc]
example : (check_b5ad06b48b6d_12 false false false false false, check_b5ad06b48b6d_12 false false false false true, check_b5ad06b48b6d_12 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第十七条　县级以上人民政府价格主管部门应当自受理之日起七个工作日内向提出机关出具价格认定结论书。
对重大、疑难的价格认定事项，县级以上人民政府价格主管部门可以在受理时与提出机关约定办理期限，并在约定期限内向提出机关出具价格认定结论书。
提出机关在收到价格认定结论书后，应当及时告知当事人、利害关系人。
工作日数余量 · 「自受理之日起七个工作日内」
-/
def check_b5ad06b48b6d_17 := remaining .workday 7
theorem rule_b5ad06b48b6d_17 (used : Nat) :
    (∃ r : Int, check_b5ad06b48b6d_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_b5ad06b48b6d_17 .workday 6, check_b5ad06b48b6d_17 .workday 7, check_b5ad06b48b6d_17 .workday 8, check_b5ad06b48b6d_17 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第二十二条　提出机关认为有下列情形之一的，可以向作出价格认定结论的县级以上人民政府价格主管部门提出补充认定：
（一）同一案件有新的涉案财物；
（二）价格认定有遗漏；
（三）新的影响价格认定结论的其他情形。
任一情形 · 「提出机关认为有下列情形之一的，可以向作出价格认定结论的县级以上人民政府价格主管部门提出补充认定：」
-/
def check_b5ad06b48b6d_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b5ad06b48b6d_22 (x1 x2 x3 : Bool) :
    check_b5ad06b48b6d_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b5ad06b48b6d_22, and_assoc]
example : (check_b5ad06b48b6d_22 false false false, check_b5ad06b48b6d_22 false false true, check_b5ad06b48b6d_22 true false false) =
    (false, true, true) := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第二十三条　提出机关对价格认定结论有异议的，应当自收到价格认定结论书之日起三十日内向上一级人民政府价格主管部门申请复核。
当事人和利害关系人对价格认定结论有异议的，可以自被告知价格认定结论之日起十五日内向提出机关提出复核请求，并提供理由和依据，由提出机关向上一级人民政府价格主管部门提出申请。
对同一价格认定事项不得以同一理由向已作出复核决定的人民政府价格主管部门重复提出复核。
日数余量 · 「自收到价格认定结论书之日起三十日内」
-/
def check_b5ad06b48b6d_23 := remaining .day 30
theorem rule_b5ad06b48b6d_23 (used : Nat) :
    (∃ r : Int, check_b5ad06b48b6d_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b5ad06b48b6d_23 .day 29, check_b5ad06b48b6d_23 .day 30, check_b5ad06b48b6d_23 .day 31, check_b5ad06b48b6d_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文
第五十五条　违反本条例第二十一条第一款规定，将污泥排入水体的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处20万元以上200万元以下罚款，对直接负责的主管人员和其他直接责任人员处2万元以上10万元以下罚款；情节严重的，责令限制生产、停产整治；造成严重后果的，处200万元以上500万元以下罚款；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「20万元以上200万元以下罚款」
-/
def check_c29499afb362_55 := inBand 20000000 200000000
theorem rule_c29499afb362_55 (fen : Nat) :
    check_c29499afb362_55 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_c29499afb362_55 19999999, check_c29499afb362_55 20000000, check_c29499afb362_55 200000000, check_c29499afb362_55 200000001) =
    (false, true, true, false) := by decide

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文
第五十六条　违反本条例第二十四条第二款规定，在清江流域销售剧毒、高毒、高残留农药及其混剂的，由农业农村主管部门责令停止销售，没收违法所得和违法经营的农药以及用于违法经营的工具、设备等，违法销售的农药货值金额不足1万元的，并处5千元以上5万元以下罚款，货值金额1万元以上的，并处货值金额五倍以上十倍以下罚款。使用剧毒、高毒、高残留农药及其混剂，使用者为单位的，处5万元以上10万元以下罚款；使用者为个人的，处500元以上2千元以下罚款，情节严重的，处2千元以上1万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_c29499afb362_56 := inBand 5000000 10000000
theorem rule_c29499afb362_56 (fen : Nat) :
    check_c29499afb362_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c29499afb362_56 4999999, check_c29499afb362_56 5000000, check_c29499afb362_56 10000000, check_c29499afb362_56 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文
第五十七条　违反本条例第二十九条第一款规定，在清江流域生产、销售含磷洗涤用品的，由市场监督管理部门责令其停止生产、销售，没收违法生产、销售的产品和违法所得，并处违法生产、销售产品货值金额等值以上三倍以下罚款。服务业经营者以及工业企业使用含磷洗涤用品的，由生态环境主管部门予以警告，责令停止使用，处2千元以上1万元以下罚款；情节严重的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_c29499afb362_57 := inBand 1000000 3000000
theorem rule_c29499afb362_57 (fen : Nat) :
    check_c29499afb362_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c29499afb362_57 999999, check_c29499afb362_57 1000000, check_c29499afb362_57 3000000, check_c29499afb362_57 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文
第五十九条　违反本条例第三十六条第三款规定，使用外来物种、杂交物种、转基因物种或者其他非本地原有物种进行增殖放流的，由农业农村主管部门责令限期捕回，处5万元以上10万元以下罚款；造成严重后果的，处10万元以上100万元以下罚款；逾期不捕回的，由农业农村主管部门代为捕回或者采取降低负面影响的措施，所需费用由违法者承担。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_c29499afb362_59 := inBand 5000000 10000000
theorem rule_c29499afb362_59 (fen : Nat) :
    check_c29499afb362_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c29499afb362_59 4999999, check_c29499afb362_59 5000000, check_c29499afb362_59 10000000, check_c29499afb362_59 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文
第六十条　违反本条例第三十九条第二款规定，水电站未按照规定保证下泄生态流量的，由生态环境主管部门责令改正，处5万元以上20万元以下罚款；拒不改正的，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚；造成严重后果的，责令停产或者关闭。
配套建设的生态流量泄放设施未建成、未经验收或者经验收不合格，水电站即投入生产的，或者在验收中弄虚作假的，由生态环境主管部门责令限期改正，处20万元以上100万元以下罚款；逾期不改正的，处100万元以上200万元以下罚款；对直接负责的主管人员和其他责任人员处5万元以上10万元以下罚款；造成严重后果的，责令停产或者关闭。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_c29499afb362_60 := inBand 5000000 20000000
theorem rule_c29499afb362_60 (fen : Nat) :
    check_c29499afb362_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c29499afb362_60 4999999, check_c29499afb362_60 5000000, check_c29499afb362_60 20000000, check_c29499afb362_60 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文
第五十九条　违反本条例第二十一条第一款的规定，在湖泊保护区内建设与防洪、改善水环境、生态保护、航运和道路等公共设施无关的建筑物、构筑物的，由县级以上人民政府水行政、自然资源等主管部门按照职责分工，责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，没收违法所得，并处5万元以上50万元以下罚款。
违反本条例第二十一条第三款规定，未及时清除影响湖泊保护的施工便道、施工围堰的，由县级以上人民政府水行政主管部门责令限期恢复原状，处5万元以上10万元以下罚款；逾期不清除的，由水行政主管部门指定有关单位代为清除，所需费用由违法行为人承担。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_a6386d3bf255_59 := inBand 5000000 50000000
theorem rule_a6386d3bf255_59 (fen : Nat) :
    check_a6386d3bf255_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a6386d3bf255_59 4999999, check_a6386d3bf255_59 5000000, check_a6386d3bf255_59 50000000, check_a6386d3bf255_59 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文
第六十一条　违反本条例第四十条第二款规定，围网、围栏养殖的，由县级以上人民政府农业农村主管部门责令限期拆除，没收违法所得；逾期不拆除的，由农业农村主管部门指定有关单位代为清除，所需费用由违法行为人承担，处1万元以上5万元以下罚款。
违反本条例第四十条第三款在湖泊水域养殖珍珠的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法所得，并处5万元以上10万元以下罚款。
违反本条例第四十条第三款在湖泊水域投肥（粪）养殖的，由县级以上人民政府农业农村主管部门责令停止违法行为，采取补救措施，处500元以上1万元以下罚款。污染水体的，由县级以上人民政府生态环境主管部门责令停止违法行为，没收违法所得，并处5万元以上10万元以下罚款；情节严重的，处10万元以上30万元以下罚款，由发证机关吊销养殖证。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_a6386d3bf255_61 := inBand 1000000 5000000
theorem rule_a6386d3bf255_61 (fen : Nat) :
    check_a6386d3bf255_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a6386d3bf255_61 999999, check_a6386d3bf255_61 1000000, check_a6386d3bf255_61 5000000, check_a6386d3bf255_61 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第十五条　从事燃气设施勘察、设计、施工和监理活动，应当遵守有关法律、法规规定，执行国家和省有关标准、规范。燃气设施建设工程选用的设备、材料、工艺，应当符合国家标准或者行业标准。燃气设施建设工程施工图设计文件未经具有相应资质的审查机构审查或者审查不合格的，不得使用。国家、省另有规定免于审查的除外。燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，自竣工验收合格之日起十五日内将竣工验收情况报燃气管理部门备案，并在三个月内向所在地城建档案管理机构移交建设工程档案。未经验收或者验收不合格的，不得交付使用。县级以上人民政府建设工程管理部门依法加强对燃气设施建设工程质量的监督管理。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_1b1bd60fbc4c_15 := remaining .day 15
theorem rule_1b1bd60fbc4c_15 (used : Nat) :
    (∃ r : Int, check_1b1bd60fbc4c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1b1bd60fbc4c_15 .day 14, check_1b1bd60fbc4c_15 .day 15, check_1b1bd60fbc4c_15 .day 16, check_1b1bd60fbc4c_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第二十一条　禁止燃气经营企业实施下列行为：（一）拒绝向市政燃气管网覆盖范围、供气服务范围内符合用气条件的单位或者个人供气；（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业、歇业；（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；（五）在不具备安全条件的场所储存燃气，或者向不具备安全条件的场所供气；（六）在有燃气异常泄漏、燃气压力异常、雷击天气等危险情况下卸气或者充装燃气气瓶；（七）强制或变相强制燃气用户购买其指定的产品或者接受其提供的服务，对燃气用户自行建设的燃气设施指定勘察、设计、施工、监理等单位；（八）向燃气用户收取不合理的费用；（九）向燃气用户提供不符合国家标准和安全技术规范要求的燃气燃烧器具、连接管、阀门、调压器、燃气气瓶、燃气计量装置、燃气泄漏报警和切断装置等设施设备；（十）冒用其他企业名称或者标识从事燃气经营、服务活动；（十一）法律、法规禁止的其他行为。
禁止行为 · 「禁止燃气经营企业实施下列行为：」
-/
def check_1b1bd60fbc4c_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_1b1bd60fbc4c_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_1b1bd60fbc4c_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_1b1bd60fbc4c_21, and_assoc]
example : (check_1b1bd60fbc4c_21 false false false false false false false false false false false, check_1b1bd60fbc4c_21 false false false false false false false false false false true, check_1b1bd60fbc4c_21 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第三十二条　燃气用户及相关单位和个人禁止实施下列行为：（一）擅自操作公用燃气阀门；（二）将燃气管道作为负重支架或者接地引线，侵占、毁损或者擅自安装、改装、拆除、迁移燃气设施和燃气计量装置；（三）实施危害燃气设施安全的装饰装修活动；（四）安装、使用不符合国家标准、气源要求的燃气燃烧器具、连接管、调压器和燃气气瓶；（五）在不具备安全条件的场所使用、储存燃气，在地下室、半地下室及其他地下空间或者高层民用建筑内使用瓶装燃气；（六）加热、摔砸、倒置燃气气瓶或者拆卸、改装、拆修燃气气瓶、瓶阀及附件；（七）擅自涂改燃气气瓶检验标志、电子识读标志和颜色标志；（八）用燃气气瓶相互倒灌燃气、倾倒残液；（九）擅自改变燃气用途或者转供燃气；（十）盗用燃气；（十一）室内燃气泄漏时，动用明火、启闭电器开关、在漏气现场拨打电话；（十二）其他使用燃气危害安全的行为和法律、法规禁止的其他行为。
禁止行为 · 「燃气用户及相关单位和个人禁止实施下列行为：」
-/
def check_1b1bd60fbc4c_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_1b1bd60fbc4c_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_1b1bd60fbc4c_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_1b1bd60fbc4c_32, and_assoc]
example : (check_1b1bd60fbc4c_32 false false false false false false false false false false false false, check_1b1bd60fbc4c_32 false false false false false false false false false false false true, check_1b1bd60fbc4c_32 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第三十四条　管道燃气用户需要改变燃气用途和用量，或者改变用户燃气设施的，应当向管道燃气经营企业提出申请，管道燃气经营企业应当自收到申请之日起三个工作日内予以答复。安装、改装、拆除、迁移用户燃气设施应当由具有相应资质的单位按照国家、省有关工程建设标准、规范实施，收费项目和标准应当按照国家和省的规定合理确定并向社会公示。
工作日数余量 · 「自收到申请之日起三个工作日内」
-/
def check_1b1bd60fbc4c_34 := remaining .workday 3
theorem rule_1b1bd60fbc4c_34 (used : Nat) :
    (∃ r : Int, check_1b1bd60fbc4c_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1b1bd60fbc4c_34 .workday 2, check_1b1bd60fbc4c_34 .workday 3, check_1b1bd60fbc4c_34 .workday 4, check_1b1bd60fbc4c_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第三十五条　燃气用户有权就燃气经营服务质量及收费等事项向燃气经营企业、燃气燃烧器具安装维修企业查询、投诉，相关企业应当自收到查询、投诉之日起五个工作日内予以答复或者处理。对拒不答复或者处理的，燃气用户有权向县级以上人民政府燃气管理、市场监督管理等有关部门和消费者协会投诉。县级以上人民政府燃气管理以及其他有关部门应当建立健全举报投诉制度，公开举报投诉方式，依法及时受理有关燃气经营服务、安全管理等的举报投诉，并自受理之日起十五个工作日内予以处理。
工作日数余量 · 「自收到查询、投诉之日起五个工作日内」
-/
def check_1b1bd60fbc4c_35 := remaining .workday 5
theorem rule_1b1bd60fbc4c_35 (used : Nat) :
    (∃ r : Int, check_1b1bd60fbc4c_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1b1bd60fbc4c_35 .workday 4, check_1b1bd60fbc4c_35 .workday 5, check_1b1bd60fbc4c_35 .workday 6, check_1b1bd60fbc4c_35 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第三十七条　市（州）、县（市、区）人民政府燃气管理部门应当会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，经本级人民政府批准后向社会公布。在燃气设施保护范围内禁止实施下列行为：（一）建设占压地下燃气管线的建筑物、构筑物或者影响燃气设施安全的其他设施；（二）倾倒、排放腐蚀性物质，放置易燃易爆物或者影响燃气设施安全的其他物品；（三）进行爆破、取土等作业或者动用明火，擅自进行敷设管道、打桩、顶进、挖掘、钻探等作业，或者种植深根植物；（四）法律、法规规定的其他危及燃气设施安全的行为。
禁止行为 · 「在燃气设施保护范围内禁止实施下列行为：」
-/
def check_1b1bd60fbc4c_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1b1bd60fbc4c_37 (x1 x2 x3 x4 : Bool) :
    check_1b1bd60fbc4c_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1b1bd60fbc4c_37, and_assoc]
example : (check_1b1bd60fbc4c_37 false false false false, check_1b1bd60fbc4c_37 false false false true, check_1b1bd60fbc4c_37 true false false false) =
    (false, true, true) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第三十九条　建设工程开工前，建设单位应当向城建档案管理机构、燃气管理部门或者燃气经营企业查询燃气设施的相关资料。城建档案管理机构、燃气管理部门或者燃气经营企业应当在接到查询要求后三日内提供。建设工程施工范围内有燃气管线等燃气设施的，建设单位应当会同施工单位与燃气经营企业共同制定燃气设施保护方案，签订燃气设施保护协议。建设单位、施工单位应当采取相应的安全保护措施后方可施工。施工过程中，燃气经营企业应当指派专业人员进行现场指导。燃气经营企业发现燃气设施保护范围内有施工作业活动，但未制定燃气设施保护方案或者未按照保护方案采取相应的安全保护措施的，应当及时予以劝阻并向所在地燃气管理部门报告，由燃气管理部门依法处理。因施工造成燃气设施损坏的，建设单位、施工单位应当立即通知燃气经营企业，采取应急措施，协助燃气经营企业进行抢修，并承担相关的抢修费用；造成经济损失的，依法给予赔偿。
日数余量 · 「三日内」
-/
def check_1b1bd60fbc4c_39 := remaining .day 3
theorem rule_1b1bd60fbc4c_39 (used : Nat) :
    (∃ r : Int, check_1b1bd60fbc4c_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1b1bd60fbc4c_39 .day 2, check_1b1bd60fbc4c_39 .day 3, check_1b1bd60fbc4c_39 .day 4, check_1b1bd60fbc4c_39 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第五十二条　违反本条例第十四条第二款规定，在燃气管网规划区域内擅自建设瓶组气化等燃气设施的，由燃气管理部门责令停止建设，限期拆除；逾期未拆除的，对建设单位处3万元以上20万元以下罚款。
罚款区间 · 「3万元以上20万元以下罚款」
-/
def check_1b1bd60fbc4c_52 := inBand 3000000 20000000
theorem rule_1b1bd60fbc4c_52 (fen : Nat) :
    check_1b1bd60fbc4c_52 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_1b1bd60fbc4c_52 2999999, check_1b1bd60fbc4c_52 3000000, check_1b1bd60fbc4c_52 20000000, check_1b1bd60fbc4c_52 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第五十三条　燃气经营企业违反本条例第二十一条第一项、第五项、第六项、第七项规定的，由燃气管理部门责令限期改正，处1万元以上10万元以下罚款；有违法所得的，没收违法所得；情节严重的，依法吊销燃气经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_1b1bd60fbc4c_53 := inBand 1000000 10000000
theorem rule_1b1bd60fbc4c_53 (fen : Nat) :
    check_1b1bd60fbc4c_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1b1bd60fbc4c_53 999999, check_1b1bd60fbc4c_53 1000000, check_1b1bd60fbc4c_53 10000000, check_1b1bd60fbc4c_53 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第五十四条　瓶装燃气经营企业违反本条例第二十四条第一款第一项、第七项、第八项规定，未实行实名制销售、统一配送入户、随瓶安检，将漏气燃气气瓶运出储配站、灌装站、供应站，用储罐、槽车直接向燃气气瓶充装燃气或者用燃气气瓶相互倒灌燃气的，由燃气管理部门责令限期改正；逾期未改正的，处1万元以上10万元以下罚款；情节严重的，依法吊销燃气经营许可证。违反本条例第二十四条第一款第四项、第五项规定的，由市场监督管理部门责令改正，处2万元以上20万元以下罚款；情节严重的，依法吊销充装许可证。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_1b1bd60fbc4c_54 := inBand 1000000 10000000
theorem rule_1b1bd60fbc4c_54 (fen : Nat) :
    check_1b1bd60fbc4c_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1b1bd60fbc4c_54 999999, check_1b1bd60fbc4c_54 1000000, check_1b1bd60fbc4c_54 10000000, check_1b1bd60fbc4c_54 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第五十五条　车用燃气经营企业违反本条例第二十六条第二项、第三项、第四项规定的，由市场监督管理部门责令改正，处2万元以上20万元以下罚款；情节严重的，依法吊销充装许可证。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_1b1bd60fbc4c_55 := inBand 2000000 20000000
theorem rule_1b1bd60fbc4c_55 (fen : Nat) :
    check_1b1bd60fbc4c_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_1b1bd60fbc4c_55 1999999, check_1b1bd60fbc4c_55 2000000, check_1b1bd60fbc4c_55 20000000, check_1b1bd60fbc4c_55 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第五十六条　燃气用户及相关单位和个人违反本条例第三十二条第五项、第六项、第七项、第八项规定的，由燃气管理部门给予警告，责令限期改正；逾期不改正、情节严重的，对单位处1万元以上10万元以下罚款，对个人处500元以上1千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_1b1bd60fbc4c_56 := inBand 1000000 10000000
theorem rule_1b1bd60fbc4c_56 (fen : Nat) :
    check_1b1bd60fbc4c_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1b1bd60fbc4c_56 999999, check_1b1bd60fbc4c_56 1000000, check_1b1bd60fbc4c_56 10000000, check_1b1bd60fbc4c_56 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第五十七条　燃气经营企业违反本条例第四十一条第一款规定，未定期对燃气管网等燃气设施进行检查、检测、监测或者维护、检修的，由燃气管理部门责令限期改正，处1万元以上10万元以下罚款；情节严重的，依法吊销燃气经营许可证。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_1b1bd60fbc4c_57 := inBand 1000000 10000000
theorem rule_1b1bd60fbc4c_57 (fen : Nat) :
    check_1b1bd60fbc4c_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1b1bd60fbc4c_57 999999, check_1b1bd60fbc4c_57 1000000, check_1b1bd60fbc4c_57 10000000, check_1b1bd60fbc4c_57 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文
第十五条　公民应当自觉维护城市环境卫生。禁止下列行为：
（一）城区的街道、广场、绿地、居民区和其他公共场所随地吐痰、便溺，乱倒垃圾、污水、粪便，乱弃动物尸体，乱扔烟头、纸屑、瓜果皮（核）、口香糖和食品包装物等废弃物，在建筑物、公共设施上随意涂写、刻画或者未经批准随意张挂、张贴；
（二）城区内饲养鸡、鸭、鹅、鸽（以食用为目的）、兔、羊、猪等家禽家畜，携带、遛放的宠物随地便溺不予清理；
（三）携带犬（猫）等宠物乘坐公共交通工具、进入室内公共场所。
禁止行为 · 「禁止下列行为：」
-/
def check_9b9720f8ac2b_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9b9720f8ac2b_15 (x1 x2 x3 : Bool) :
    check_9b9720f8ac2b_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9b9720f8ac2b_15, and_assoc]
example : (check_9b9720f8ac2b_15 false false false, check_9b9720f8ac2b_15 false false true, check_9b9720f8ac2b_15 true false false) =
    (false, true, true) := by decide

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文
第二十二条　有害生物的预防和控制，实行政府组织、爱卫会协调、专业机构实施、群众参与、有关职能部门监督指导的工作机制。
申请从事有害生物预防和控制的经营单位和个人，经市场监督管理部门登记注册后，应当在十日内持营业执照到所在地的县级以上爱卫会办公室备案。
日数余量 · 「十日内」
-/
def check_9b9720f8ac2b_22 := remaining .day 10
theorem rule_9b9720f8ac2b_22 (used : Nat) :
    (∃ r : Int, check_9b9720f8ac2b_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9b9720f8ac2b_22 .day 9, check_9b9720f8ac2b_22 .day 10, check_9b9720f8ac2b_22 .day 11, check_9b9720f8ac2b_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第十条　建设单位应当在取得房屋预售许可或者现房销售前，向房产行政主管部门提出划分物业区域的备案申请。房产行政主管部门应当征求城乡规划行政主管部门、街道办事处、乡镇人民政府、居（村）民委员会等单位的意见，自受理备案申请之日起二十日内核定并予以答复。
建设单位应当在核定的物业区域内显著位置公示物业区域详细分布图，以及属于全体业主共有部分、共用设施设备的配置和建设标准，并在房屋买卖合同中明示。
日数余量 · 「自受理备案申请之日起二十日内」
-/
def check_298c3d502484_10 := remaining .day 20
theorem rule_298c3d502484_10 (used : Nat) :
    (∃ r : Int, check_298c3d502484_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_298c3d502484_10 .day 19, check_298c3d502484_10 .day 20, check_298c3d502484_10 .day 21, check_298c3d502484_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第二十一条　符合首次业主大会会议召开条件的，建设单位应当书面报告房产行政主管部门；业主也可以向房产行政主管部门提出召开首次业主大会会议的书面报告；房产行政主管部门应当书面通知街道办事处、乡镇人民政府。
街道办事处、乡镇人民政府应当在收到通知之日起三十日内组织成立业主大会会议筹备组，并自筹备组成立之日起六十日内组织召开首次业主大会会议。
日数余量 · 「三十日内」
-/
def check_298c3d502484_21 := remaining .day 30
theorem rule_298c3d502484_21 (used : Nat) :
    (∃ r : Int, check_298c3d502484_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_298c3d502484_21 .day 29, check_298c3d502484_21 .day 30, check_298c3d502484_21 .day 31, check_298c3d502484_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第二十八条　业主委员会应当自选举产生之日起三十日内，将业主大会决议和业主委员会委员名单向房产行政主管部门和街道办事处、乡镇人民政府备案。
业主委员会持备案证明向公安机关申请刻制业主大会和业主委员会印章。业主大会印章根据业主大会决定使用；业主委员会印章经半数以上委员签字同意方可使用。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_298c3d502484_28 := remaining .day 30
theorem rule_298c3d502484_28 (used : Nat) :
    (∃ r : Int, check_298c3d502484_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_298c3d502484_28 .day 29, check_298c3d502484_28 .day 30, check_298c3d502484_28 .day 31, check_298c3d502484_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第三十一条　业主委员会委员有下列情形之一的，其委员职务自行终止：
（一）以书面形式向业主大会、业主委员会或者居（村）民委员会提出辞职的；
（二）不再具备业主身份的；
（三）不再具备履行职责能力的；
（四）任职期间被追究刑事责任的；
（五）法律、法规和业主公约或者管理规约规定的其他情形。
任一情形 · 「业主委员会委员有下列情形之一的，其委员职务自行终止：」
-/
def check_298c3d502484_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_298c3d502484_31 (x1 x2 x3 x4 x5 : Bool) :
    check_298c3d502484_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_298c3d502484_31, and_assoc]
example : (check_298c3d502484_31 false false false false false, check_298c3d502484_31 false false false false true, check_298c3d502484_31 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第三十三条　业主委员会应当自任期届满之日起十日内，将其保管的档案资料、印章及其他属于全体业主所有的财物，移交新一届业主委员会。
业主委员会委员职务在任期内终止的，应当自终止之日起三日内将其保管的前款所列财物移交业主委员会。
拒不移交的，街道办事处、乡镇人民政府应当督促其移交，公安机关应当依法协助。
日数余量 · 「自任期届满之日起十日内」
-/
def check_298c3d502484_33 := remaining .day 10
theorem rule_298c3d502484_33 (used : Nat) :
    (∃ r : Int, check_298c3d502484_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_298c3d502484_33 .day 9, check_298c3d502484_33 .day 10, check_298c3d502484_33 .day 11, check_298c3d502484_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第四十六条　物业服务企业应当将承接查验有关的文件、资料和记录建档保存。
物业承接查验档案属于全体业主所有，业主有权免费查询。前期物业服务企业应当在业主大会成立之日起十日内，向业主委员会移交物业承接查验档案。
日数余量 · 「十日内」
-/
def check_298c3d502484_46 := remaining .day 10
theorem rule_298c3d502484_46 (used : Nat) :
    (∃ r : Int, check_298c3d502484_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_298c3d502484_46 .day 9, check_298c3d502484_46 .day 10, check_298c3d502484_46 .day 11, check_298c3d502484_46 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第四十七条　业主大会成立后，业主委员会应当与业主大会决定选聘的物业服务企业签订物业服务合同。鼓励业主大会采用招标投标方式选聘物业服务企业。
物业服务合同应当对物业服务内容、服务标准、收费项目、收费标准及调整办法、收费方式、双方权利义务、物业服务用房、住宅专项维修资金的管理与使用、共用部位和共用设施设备的管理与使用、合同期限、物业服务企业的退出、资料的移交、违约责任等内容进行约定。
物业服务企业应当自物业服务合同签订之日起十五日内，将物业服务合同报房产行政主管部门备案。
日数余量 · 「自物业服务合同签订之日起十五日内」
-/
def check_298c3d502484_47 := remaining .day 15
theorem rule_298c3d502484_47 (used : Nat) :
    (∃ r : Int, check_298c3d502484_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_298c3d502484_47 .day 14, check_298c3d502484_47 .day 15, check_298c3d502484_47 .day 16, check_298c3d502484_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第六十七条　建设单位有下列行为之一的，由县级以上人民政府房产行政主管部门依照下列规定处罚，并录入企业信用档案：
（一）违反本条例第二十三条、第四十一条第三款，未按照规定报送相关资料或者备案的，责令限期改正；逾期未改正的，处1万元以上3万元以下罚款；
（二）违反本条例第四十一条第一款，未通过招标投标方式或者未经批准擅自采用协议方式选聘前期物业服务企业的，责令限期改正，处5万元以上10万元以下罚款；
（三）违反本条例第六十条，在物业保修期内未按照规定履行保修责任的，责令限期改正；逾期未改正的，依法确定有法定资质的第三方进行维修，所需费用由建设单位承担，并处所需维修费用一倍以上三倍以下罚款。
任一情形 · 「建设单位有下列行为之一的，由县级以上人民政府房产行政主管部门依照下列规定处罚，并录入企业信用档案：」
-/
def check_298c3d502484_67 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_298c3d502484_67 (x1 x2 x3 : Bool) :
    check_298c3d502484_67 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_298c3d502484_67, and_assoc]
example : (check_298c3d502484_67 false false false, check_298c3d502484_67 false false true, check_298c3d502484_67 true false false) =
    (false, true, true) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第六十九条　物业服务企业有下列行为之一的，由县级以上人民政府房产行政主管部门依照下列规定处罚，并录入物业服务企业信用档案：
（一）违反本条例第三十七条第二款，中断或者以限时限量等方式变相中断供水、供电、供气、供热以及实施损害业主合法权益的其他行为的，责令限期改正，处1万元以上5万元以下罚款；逾期未改正的，按照原处罚数额按日连续处罚；
（二）违反本条例第三十八条第一款，未按照规定在物业区域内公示有关信息的，责令限期改正；逾期未改正的，处1万元以上3万元以下罚款；
（三）违反本条例第三十九条第一款规定的，责令限期改正，处1万元以上5万元以下罚款；有收益的，用于物业区域内共用部位、共用设施设备的维修和养护；逾期未改正的，按照原处罚数额按日连续处罚；
（四）违反本条例第四十五条、第四十六条第一款、第四十七条第三款，未按照规定备案或者保存、移交物业承接查验资料、档案的，责令限期改正；逾期未改正的，处1万元以上3万元以下罚款；
（五）违反本条例第四十九条，擅自撤离物业区域、停止物业服务的，或者被解聘的物业服务企业未按照规定办理交接手续、拒不退出的，责令限期改正，处5万元以上10万元以下罚款；逾期未改正的，按照原处罚数额按日连续处罚。
任一情形 · 「物业服务企业有下列行为之一的，由县级以上人民政府房产行政主管部门依照下列规定处罚，并录入物业服务企业信用档案：」
-/
def check_298c3d502484_69 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_298c3d502484_69 (x1 x2 x3 x4 x5 : Bool) :
    check_298c3d502484_69 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_298c3d502484_69, and_assoc]
example : (check_298c3d502484_69 false false false false false, check_298c3d502484_69 false false false false true, check_298c3d502484_69 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第七十三条　国家机关及其工作人员有下列情形之一的，由其主管机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分：
（一）未按照规定履行监督管理职责的；
（二）未按照规定筹备、组织召开业主大会会议的；
（三）未按照规定在物业区域内显著位置公布联系方式或者对物业服务活动中的投诉，不及时受理、依法处理的；
（四）发现违法行为或者接到举报后不及时查处的；
（五）截留、挪用、侵占或者未按时审核拨付住宅专项维修资金的；
（六）违法实施行政许可或者行政处罚的；
（七）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「国家机关及其工作人员有下列情形之一的，由其主管机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_298c3d502484_73 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_298c3d502484_73 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_298c3d502484_73 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_298c3d502484_73, and_assoc]
example : (check_298c3d502484_73 false false false false false false false, check_298c3d502484_73 false false false false false false true, check_298c3d502484_73 true false false false false false false) =
    (false, true, true) := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文
第三十九条　有下列情形之一的，电力设施所有人、管理人可以对林木先行采取修剪、砍伐或者其他处理措施，事后应当及时通知林木所有人或者管理人，并按照有关规定补办相关手续：
（一）林木已经严重危及电力设施安全或者人身安全，需要采取紧急措施处理的；
（二）因林木造成电力供应中断，需要尽快恢复供电的；
（三）处置电力设施突发事件，需要采取相应应急措施的。
任一情形 · 「有下列情形之一的，电力设施所有人、管理人可以对林木先行采取修剪、砍伐或者其他处理措施，事后应当及时通知林木所有人或者管理人，并按照有关规定补办相关手续：」
-/
def check_1bdfdbe77caf_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1bdfdbe77caf_39 (x1 x2 x3 : Bool) :
    check_1bdfdbe77caf_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1bdfdbe77caf_39, and_assoc]
example : (check_1bdfdbe77caf_39 false false false, check_1bdfdbe77caf_39 false false true, check_1bdfdbe77caf_39 true false false) =
    (false, true, true) := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文
第五十二条　违反本条例第二十六条规定，危害电力线路设施的，由县级以上人民政府电力行政主管部门责令限期改正；逾期不改正的，对单位处5000元以上2万元以下罚款，对个人处200元以上2000元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_1bdfdbe77caf_52 := inBand 500000 2000000
theorem rule_1bdfdbe77caf_52 (fen : Nat) :
    check_1bdfdbe77caf_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1bdfdbe77caf_52 499999, check_1bdfdbe77caf_52 500000, check_1bdfdbe77caf_52 2000000, check_1bdfdbe77caf_52 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文
第五十三条　违反本条例第二十七条、第二十八条、第二十九条、第三十条的规定，由县级以上人民政府电力行政主管部门责令停止违法行为，恢复原状；拒不停止违法行为的，对单位处5000元以上2万元以下罚款，对个人处200元以上2000元以下罚款；需要拆除违法建筑物、构筑物的，由当地人民政府依法责令强制拆除。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_1bdfdbe77caf_53 := inBand 500000 2000000
theorem rule_1bdfdbe77caf_53 (fen : Nat) :
    check_1bdfdbe77caf_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1bdfdbe77caf_53 499999, check_1bdfdbe77caf_53 500000, check_1bdfdbe77caf_53 2000000, check_1bdfdbe77caf_53 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第四十八条　违反本条例第十条规定，电梯制造单位有下列行为之一的，由市场监督管理部门责令限期改正，给予警告；逾期未改正的，处2万元以上10万元以下罚款：
（一）在电梯质量保证期限内，不履行免费修理、更换责任；
（二）通过设置密码等手段设置技术障碍，影响电梯正常运行或者修理、维护保养。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_12ea15f0c5c4_48 := inBand 2000000 10000000
theorem rule_12ea15f0c5c4_48 (fen : Nat) :
    check_12ea15f0c5c4_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_12ea15f0c5c4_48 1999999, check_12ea15f0c5c4_48 2000000, check_12ea15f0c5c4_48 10000000, check_12ea15f0c5c4_48 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第四十九条　违反本条例第十三条规定，电梯安装、改造、修理单位有下列行为之一的，由市场监督管理部门责令限期改正，给予警告；逾期未改正的，处2万元以上10万元以下罚款：
（一）转包分包或者以授权、委托、挂靠等方式变相转包分包电梯安装、改造、修理业务；
（二）通过更改软件程序、变动硬件设施、设置密码等手段设置技术障碍，影响电梯正常运行或者修理、维护保养。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_12ea15f0c5c4_49 := inBand 2000000 10000000
theorem rule_12ea15f0c5c4_49 (fen : Nat) :
    check_12ea15f0c5c4_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_12ea15f0c5c4_49 1999999, check_12ea15f0c5c4_49 2000000, check_12ea15f0c5c4_49 10000000, check_12ea15f0c5c4_49 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第五十条　违反本条例第十七条、第二十二条规定，电梯使用管理单位有下列行为之一的，由市场监督管理部门责令限期改正，给予警告；逾期未改正的，处1万元以上5万元以下罚款：
（一）未能确保电梯紧急报警装置与安全管理值班人员实现有效联系；
（二）委托不具备相应资质的单位实施电梯改造、修理或者维护保养。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_12ea15f0c5c4_50 := inBand 1000000 5000000
theorem rule_12ea15f0c5c4_50 (fen : Nat) :
    check_12ea15f0c5c4_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_12ea15f0c5c4_50 999999, check_12ea15f0c5c4_50 1000000, check_12ea15f0c5c4_50 5000000, check_12ea15f0c5c4_50 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第五十二条　违反本条例第二十四条、第二十五条规定，电梯维护保养单位有下列行为之一的，由市场监督管理部门责令限期改正，给予警告；逾期未改正的，处2万元以上10万元以下罚款：
（一）接到电梯困人故障或者事故通知后，其维护保养人员未及时赶赴现场实施救援；
（二）发现电梯存在严重事故隐患或者严重故障时，未立即通知电梯使用管理单位停止使用电梯；
（三）转包分包，或者以授权、委托、挂靠等方式变相转包分包电梯维护保养业务；
（四）通过更改软件程序、变动硬件设施、设置密码等手段设置技术障碍，影响电梯正常运行或者修理、维护保养。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_12ea15f0c5c4_52 := inBand 2000000 10000000
theorem rule_12ea15f0c5c4_52 (fen : Nat) :
    check_12ea15f0c5c4_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_12ea15f0c5c4_52 1999999, check_12ea15f0c5c4_52 2000000, check_12ea15f0c5c4_52 10000000, check_12ea15f0c5c4_52 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第五十四条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_12ea15f0c5c4_54 := reached 20250701
theorem rule_12ea15f0c5c4_54 (d : Nat) (h : check_12ea15f0c5c4_54 d) (later : Nat) (le : d ≤ later) :
    check_12ea15f0c5c4_54 later := reached_later h le
example : ¬ check_12ea15f0c5c4_54 20250630 ∧ check_12ea15f0c5c4_54 20250701 := by
  unfold check_12ea15f0c5c4_54 reached
  decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文
第四十八条　违反本条例第二十条、第三十一条、第三十二条规定，畜禽养殖者或者畜禽产品经营者有下列行为之一的，由县级以上人民政府畜牧兽医行政主管部门、食品安全监督管理部门按照各自职责分工予以处罚：
（一）使用违禁物、未经国家批准的兽药产品、人药或者其他有毒有害物质饲喂、注射畜禽的，责令对畜禽进行无害化处理，没收违法所得，对畜禽养殖企业、畜禽产品经营者处以3万元以上5万元以下罚款；对畜禽养殖户处以2000元以上5000元以下罚款；
（二）销售含有违禁物、药物残留量超过国家规定限量的畜禽产品的，或者销售在用药期、休药期内的畜禽产品的，责令对畜禽产品进行无害化处理，没收违法所得，对畜禽养殖企业、畜禽产品经营者处以3万元以上10万元以下罚款；对畜禽养殖户处以5000元以上2万元以下罚款。
有前款第一项、第二项行为，违反《中华人民共和国农产品质量安全法》等有关法律、法规规定的，依照其规定予以处罚。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_84aaa05e14de_48 := inBand 3000000 5000000
theorem rule_84aaa05e14de_48 (fen : Nat) :
    check_84aaa05e14de_48 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_84aaa05e14de_48 2999999, check_84aaa05e14de_48 3000000, check_84aaa05e14de_48 5000000, check_84aaa05e14de_48 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
