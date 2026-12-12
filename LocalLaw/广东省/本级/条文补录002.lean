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

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第六十七条　违反本条例第二十条规定，安装国家和省明令淘汰、强制报废、禁止制造和使用的锅炉等燃烧设备，或者安装地级以上市人民政府限制使用的高污染锅炉、炉窑的，由县级以上人民政府市场监督管理部门、生态环境主管部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_2365ca7868c5_67 := inBand 2000000 20000000
theorem rule_2365ca7868c5_67 (fen : Nat) :
    check_2365ca7868c5_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2365ca7868c5_67 1999999, check_2365ca7868c5_67 2000000, check_2365ca7868c5_67 20000000, check_2365ca7868c5_67 20000001) =
    (false, true, true, false) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第六十八条　违反本条例第二十一条第一款规定，安装、使用非专用生物质锅炉或者安装、使用可以燃用煤及其制品的双燃料或者多燃料生物质锅炉的，由县级以上人民政府市场监督管理部门、生态环境主管部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款。
违反本条例第二十一条第二款规定，使用未经过加工的木本植物或者草本植物为燃料，或者在生物质燃料中掺杂添加燃烧后产生有毒有害烟尘和恶臭气体的其他物质的，由县级以上人民政府市场监督管理部门责令改正，处一万元以上二万元以下的罚款。
违反本条例第二十一条第二款规定，生物质锅炉未配备高效除尘设施，未按照国家和省的有关规定安装自动监控或者监测设备的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_2365ca7868c5_68 := inBand 1000000 2000000
theorem rule_2365ca7868c5_68 (fen : Nat) :
    check_2365ca7868c5_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_2365ca7868c5_68 999999, check_2365ca7868c5_68 1000000, check_2365ca7868c5_68 2000000, check_2365ca7868c5_68 2000001) =
    (false, true, true, false) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第六十九条　违反本条例第二十三条第二款规定，企业事业单位和其他生产经营者未按照挥发性有机物排放标准、技术规范规定制定操作规程的，由生态环境主管部门责令改正，处五千元以上五万元以下的罚款。
违反本条例第二十三条第二款规定，企业事业单位和其他生产经营者未按照挥发性有机物排放标准、技术规范规定组织生产管理的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产停业。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_2365ca7868c5_69 := inBand 500000 5000000
theorem rule_2365ca7868c5_69 (fen : Nat) :
    check_2365ca7868c5_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2365ca7868c5_69 499999, check_2365ca7868c5_69 500000, check_2365ca7868c5_69 5000000, check_2365ca7868c5_69 5000001) =
    (false, true, true, false) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第七十条　违反本条例第二十五条规定，产生挥发性有机物的工业企业未按照规定建立、保存台账的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_2365ca7868c5_70 := inBand 2000000 20000000
theorem rule_2365ca7868c5_70 (fen : Nat) :
    check_2365ca7868c5_70 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2365ca7868c5_70 1999999, check_2365ca7868c5_70 2000000, check_2365ca7868c5_70 20000000, check_2365ca7868c5_70 20000001) =
    (false, true, true, false) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第七十一条　违反本条例第二十六条第一款规定，石油、化工、有机医药及其他生产和使用有机溶剂的企业未根据国家和省的标准、技术规范建立泄漏检测与修复制度，对管道、设备进行日常维护、维修，减少物料泄漏或者对泄漏的物料未及时收集处理的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_2365ca7868c5_71 := inBand 2000000 20000000
theorem rule_2365ca7868c5_71 (fen : Nat) :
    check_2365ca7868c5_71 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2365ca7868c5_71 1999999, check_2365ca7868c5_71 2000000, check_2365ca7868c5_71 20000000, check_2365ca7868c5_71 20000001) =
    (false, true, true, false) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第七十四条　违反本条例第三十九条第三款规定，在用柴油车所有人或者使用人未按照规范要求添加车用尿素等氮氧化物还原剂的，由生态环境主管部门责令改正，并处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_2365ca7868c5_74 := inBand 50000 100000
theorem rule_2365ca7868c5_74 (fen : Nat) :
    check_2365ca7868c5_74 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2365ca7868c5_74 49999, check_2365ca7868c5_74 50000, check_2365ca7868c5_74 100000, check_2365ca7868c5_74 100001) =
    (false, true, true, false) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第七十五条　违反本条例第五十条第一款规定，施工单位未建立扬尘污染防治工作台账的，由县级以上人民政府住房城乡建设等主管部门按照职责责令改正，处五千元以上二万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_2365ca7868c5_75 := inBand 500000 2000000
theorem rule_2365ca7868c5_75 (fen : Nat) :
    check_2365ca7868c5_75 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2365ca7868c5_75 499999, check_2365ca7868c5_75 500000, check_2365ca7868c5_75 2000000, check_2365ca7868c5_75 2000001) =
    (false, true, true, false) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第七十六条　施工单位违反本条例第五十二条、第五十五条规定，未安装视频监控设备、颗粒物在线监测系统，在禁止搅拌混凝土、搅拌砂浆范围内现场搅拌混凝土、现场搅拌砂浆，在施工现场铺贴各类瓷砖、石板材等装饰块件采用干式方法进行切割，使用含石棉物质作为建筑材料，在建筑物拆除或者整修前未按照国家和省的有关规定拆除石棉及含石棉物质的，由县级以上人民政府住房城乡建设等主管部门按照职责责令改正，处五万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_2365ca7868c5_76 := inBand 5000000 10000000
theorem rule_2365ca7868c5_76 (fen : Nat) :
    check_2365ca7868c5_76 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2365ca7868c5_76 4999999, check_2365ca7868c5_76 5000000, check_2365ca7868c5_76 10000000, check_2365ca7868c5_76 10000001) =
    (false, true, true, false) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第七十七条　违反本条例第五十四条第一款规定，运输煤炭、垃圾、渣土、土方、砂石和灰浆等散装、流体物料的车辆，未配备卫星定位装置或者未按照规定的时间行驶的，由县级以上人民政府确定的监督管理部门责令改正，处五千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_2365ca7868c5_77 := inBand 500000 2000000
theorem rule_2365ca7868c5_77 (fen : Nat) :
    check_2365ca7868c5_77 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2365ca7868c5_77 499999, check_2365ca7868c5_77 500000, check_2365ca7868c5_77 2000000, check_2365ca7868c5_77 2000001) =
    (false, true, true, false) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第七十八条　违反本条例第五十八条第五款规定，封堵、改变专用烟道或者向城市地下排水管道排放油烟的，由县级以上人民政府确定的监督管理部门责令限期改正；逾期不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_2365ca7868c5_78 := inBand 500000 2000000
theorem rule_2365ca7868c5_78 (fen : Nat) :
    check_2365ca7868c5_78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2365ca7868c5_78 499999, check_2365ca7868c5_78 500000, check_2365ca7868c5_78 2000000, check_2365ca7868c5_78 2000001) =
    (false, true, true, false) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第八十一条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_2365ca7868c5_81 := reached 20260815
theorem rule_2365ca7868c5_81 (d : Nat) (h : check_2365ca7868c5_81 d) (later : Nat) (le : d ≤ later) :
    check_2365ca7868c5_81 later := reached_later h le
example : ¬ check_2365ca7868c5_81 20260814 ∧ check_2365ca7868c5_81 20260815 := by
  unfold check_2365ca7868c5_81 reached
  decide

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文
第三十二条　失业人员申请领取失业保险金，可以选择政务服务平台或者到现场办理。选择现场办理的，应当向失业保险金领取地社会保险经办机构或者公共就业服务机构提出申请，并提供本人身份证明。最先收到失业保险金领取申请的机构应当受理。公共就业服务机构受理的，应当及时转送社会保险经办机构审核。
社会保险经办机构应当自受理申请之日起七个工作日内进行审核，对符合失业保险金领取条件的，作出书面支付决定，送达申请人，并于作出决定的次月起发放失业保险金；对不符合失业保险金领取条件的，书面说明理由并告知申请人。
失业人员在办理失业登记之日起七个工作日内申请领取失业保险金的，失业保险金领取期限自失业登记之日起计算；超过时限申请的，失业保险金领取期限自申请领取失业保险金之日起计算。
失业人员在失业保险金领取地以外存在失业保险关系的，社会保险经办机构应当在受理申请之日起十个工作日内归集其在本省行政区域内的失业保险关系，归集时间不计入失业保险金审核期限。
工作日数余量 · 「自受理申请之日起七个工作日内」
-/
def check_9a248f14b8e5_32 := remaining .workday 7
theorem rule_9a248f14b8e5_32 (used : Nat) :
    (∃ r : Int, check_9a248f14b8e5_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_9a248f14b8e5_32 .workday 6, check_9a248f14b8e5_32 .workday 7, check_9a248f14b8e5_32 .workday 8, check_9a248f14b8e5_32 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文
第七十四条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_1f6be3fb7d81_74 := reached 20200901
theorem rule_1f6be3fb7d81_74 (d : Nat) (h : check_1f6be3fb7d81_74 d) (later : Nat) (le : d ≤ later) :
    check_1f6be3fb7d81_74 later := reached_later h le
example : ¬ check_1f6be3fb7d81_74 20200831 ∧ check_1f6be3fb7d81_74 20200901 := by
  unfold check_1f6be3fb7d81_74 reached
  decide

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文
第四十七条　违反本条例规定，有下列行为之一的，由宗教事务部门会同相关部门责令停止活动，予以警告，可以并处五千元以下罚款；情节严重的，并处五千元以上五万元以下罚款；有违法所得、非法财物的，予以没收；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）违反本条例第三十一条第二款规定，在非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点设置用于集体宗教活动的宗教设施的；
（二）违反本条例第三十一条第三款规定，在广场、公园、景点、车站、码头、机场、医院、学校、体育场馆等公共场所散发宗教类出版物、印刷品或者音像制品等进行传教的；
（三）违反本条例第三十七条第二款规定，接受境外的宗教津贴和传教经费的。
宗教团体、宗教院校、宗教活动场所有前款行为，由宗教事务部门责令其撤换直接负责的主管人员；情节严重的，责令其撤换主要负责人，改组管理组织。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_64a6d65d61f0_47 := inBand 500000 5000000
theorem rule_64a6d65d61f0_47 (fen : Nat) :
    check_64a6d65d61f0_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_64a6d65d61f0_47 499999, check_64a6d65d61f0_47 500000, check_64a6d65d61f0_47 5000000, check_64a6d65d61f0_47 5000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文
第十二条　有下列情形之一的，人民调解委员会或者人民调解委员会的设立单位应当在三十日内，向人民调解组织所在地县级或者不设区的地级市人民政府司法行政部门报送相关信息和材料：
（一）设立、变更、撤销人民调解组织的；
（二）选任、聘任、罢免、解聘人民调解员的。
县级或者不设区的地级市人民政府司法行政部门应当对本行政区域内人民调解组织的设立、变更、撤销情况进行统计，及时将人民调解组织及其人员组成和调整情况报告上一级人民政府司法行政部门，通报所在地基层人民法院，并定期向社会公布相关信息。
日数余量 · 「三十日内」
-/
def check_7bba3c8420ee_12 := remaining .day 30
theorem rule_7bba3c8420ee_12 (used : Nat) :
    (∃ r : Int, check_7bba3c8420ee_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7bba3c8420ee_12 .day 29, check_7bba3c8420ee_12 .day 30, check_7bba3c8420ee_12 .day 31, check_7bba3c8420ee_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文
第二十三条　人民调解员从事人民调解工作，不得有下列行为：
（一）偏袒一方当事人；
（二）压制、侮辱、欺骗、威胁当事人；
（三）索取、收受财物或者牟取其他不正当利益；
（四）泄露当事人的个人隐私、商业秘密；
（五）隐匿、毁灭当事人的证据材料；
（六）阻止当事人依法通过仲裁、行政、司法等途径维护自己的权利；
（七）收费或者变相收费；
（八）其他违反人民调解相关规定的行为。
禁止行为 · 「人民调解员从事人民调解工作，不得有下列行为：」
-/
def check_7bba3c8420ee_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7bba3c8420ee_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7bba3c8420ee_23 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7bba3c8420ee_23, and_assoc]
example : (check_7bba3c8420ee_23 false false false false false false false false, check_7bba3c8420ee_23 false false false false false false false true, check_7bba3c8420ee_23 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文
第三十八条　人民调解委员会调解纠纷，一般在受理后三十日内调结；行业、专业领域的纠纷应当在受理后六十日内调结。
因特殊情况需要延长调解期限的，人民调解委员会和当事人可以约定延长的期限；不能约定延长期限或者超过约定期限仍未达成调解协议的，视为调解不成。
法律、法规、规章对调解期限另有规定的，从其规定。
日数余量 · 「三十日内」
-/
def check_7bba3c8420ee_38 := remaining .day 30
theorem rule_7bba3c8420ee_38 (used : Nat) :
    (∃ r : Int, check_7bba3c8420ee_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7bba3c8420ee_38 .day 29, check_7bba3c8420ee_38 .day 30, check_7bba3c8420ee_38 .day 31, check_7bba3c8420ee_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文
第三十九条　调解活动中有下列情形之一的，人民调解员应当终止调解，并依据有关法律、法规的规定，告知当事人可以依法通过仲裁、行政、司法等途径维护自己的权利：
（一）查明纠纷不属于人民调解范围的；
（二）一方当事人拒绝或者退出调解的；
（三）超过调解期限未能达成调解协议的；
（四）发生特定事由使调解不能进行的；
（五）法律、法规规定应当终止调解的其他情形。
任一情形 · 「调解活动中有下列情形之一的，人民调解员应当终止调解，并依据有关法律、法规的规定，告知当事人可以依法通过仲裁、行政、司法等途径维护自己的权利：」
-/
def check_7bba3c8420ee_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7bba3c8420ee_39 (x1 x2 x3 x4 x5 : Bool) :
    check_7bba3c8420ee_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7bba3c8420ee_39, and_assoc]
example : (check_7bba3c8420ee_39 false false false false false, check_7bba3c8420ee_39 false false false false true, check_7bba3c8420ee_39 true false false false false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文
第十五条　政府指导价、政府定价的定价权限和具体适用范围，以中央定价目录和地方定价目录为依据。
省人民政府价格主管部门应当按照中央定价目录规定的定价权限和具体适用范围，制定、调整地方定价目录，经省人民政府审核同意，报国务院价格主管部门审定后公布实施。
尚未列入地方定价目录，但有下列情形之一的，应当实行政府指导价或者政府定价，并及时列入地方定价目录：
（一）法律、行政法规规定实行政府指导价或者政府定价的；
（二）新列入中央定价目录的；
（三）国务院或者国务院价格主管部门规定实行政府指导价或者政府定价的。
任一情形 · 「尚未列入地方定价目录，但有下列情形之一的，应当实行政府指导价或者政府定价，并及时列入地方定价目录：」
-/
def check_a286ee24b324_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a286ee24b324_15 (x1 x2 x3 : Bool) :
    check_a286ee24b324_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a286ee24b324_15, and_assoc]
example : (check_a286ee24b324_15 false false false, check_a286ee24b324_15 false false true, check_a286ee24b324_15 true false false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文
第四十五条　经营者违反本办法第八条第二项、第十一条第二项规定的，由县级以上人民政府价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，按照下列规定处以罚款；情节严重的，责令停业整顿，或者由相关部门吊销营业执照：
（一）违反本办法第八条第二项规定，采取回扣、补贴、赠送等方式使商品或者服务的实际价格低于自身生产、经营成本的，处十万元以上一百万元以下的罚款；
（二）违反本办法第十一条第二项规定，以降低服务标准、减少服务内容方式变相提高价格或者压低价格的，处二万元以上二十万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_a286ee24b324_45 := inBand 10000000 100000000
theorem rule_a286ee24b324_45 (fen : Nat) :
    check_a286ee24b324_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_a286ee24b324_45 9999999, check_a286ee24b324_45 10000000, check_a286ee24b324_45 100000000, check_a286ee24b324_45 100000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文
第四十六条　经营者违反本办法第二十条、第三十二条第二款规定，有下列行为之一的，由县级以上人民政府价格主管部门按照下列规定予以处罚：
（一）拒绝提供或者迟延提供有关资料的，责令其限期改正，给予警告，逾期不改正的，可以根据情节轻重，处二千元以上一万元以下罚款；
（二）伪造、篡改、虚报、瞒报有关资料的，处一万元以上五万元以下罚款。
任一情形 · 「经营者违反本办法第二十条、第三十二条第二款规定，有下列行为之一的，由县级以上人民政府价格主管部门按照下列规定予以处罚：」
-/
def check_a286ee24b324_46 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a286ee24b324_46 (x1 x2 : Bool) :
    check_a286ee24b324_46 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a286ee24b324_46]
example : (check_a286ee24b324_46 false false, check_a286ee24b324_46 false true, check_a286ee24b324_46 true false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文
第四十七条　行业组织违反本办法第十三条规定的，县级以上人民政府价格主管部门可以处十万元以上五十万元以下的罚款，情节严重的，社会团体登记管理机关可以依法撤销登记。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_a286ee24b324_47 := inBand 10000000 50000000
theorem rule_a286ee24b324_47 (fen : Nat) :
    check_a286ee24b324_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a286ee24b324_47 9999999, check_a286ee24b324_47 10000000, check_a286ee24b324_47 50000000, check_a286ee24b324_47 50000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文
第四十条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_50cc24033005_40 := reached 20260101
theorem rule_50cc24033005_40 (d : Nat) (h : check_50cc24033005_40 d) (later : Nat) (le : d ≤ later) :
    check_50cc24033005_40 later := reached_later h le
example : ¬ check_50cc24033005_40 20251231 ∧ check_50cc24033005_40 20260101 := by
  unfold check_50cc24033005_40 reached
  decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文
第十七条　经营者的合法权益受到不正当竞争行为侵害时，有权向监督检查部门投诉；监督检查部门收到当事人的投诉后，应当在十日内作出是否受理的决定，并通知当事人。监督检查部门对决定受理的投诉，应当在国家规定的期限内作出处理。
日数余量 · 「十日内」
-/
def check_1cd413525f61_17 := remaining .day 10
theorem rule_1cd413525f61_17 (used : Nat) :
    (∃ r : Int, check_1cd413525f61_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1cd413525f61_17 .day 9, check_1cd413525f61_17 .day 10, check_1cd413525f61_17 .day 11, check_1cd413525f61_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文
第二十一条　违反本办法第七条第（一）、（二）、（三）、（四）项规定的，监督检查部门应当责令其公开改正、没收违法所得，并根据情节处以违法所得一倍以上五倍以下罚款，没有违法所得的，处以一千元以上五万元以下的罚款。
违反第七条第（五）项规定的，责令改正，情节严重的，可以责令停止生产或销售，并可处违法所得百分之十五至百分之二十的罚款。
罚款区间 · 「一千元以上五万元以下的罚款」
-/
def check_1cd413525f61_21 := inBand 100000 5000000
theorem rule_1cd413525f61_21 (fen : Nat) :
    check_1cd413525f61_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_1cd413525f61_21 99999, check_1cd413525f61_21 100000, check_1cd413525f61_21 5000000, check_1cd413525f61_21 5000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文
第二十二条　经营者违反本办法第八条第一款、第九条规定的，监督检查部门应当责令其停止违法行为，消除影响，并没收违法所得，可根据情节，处以五万元以上二十万元以下罚款。
违反本办法第八条第二款规定的，监督检查部门应当责令其公开检讨，有违法所得的，没收违法所得，并处以二万元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_1cd413525f61_22 := inBand 5000000 20000000
theorem rule_1cd413525f61_22 (fen : Nat) :
    check_1cd413525f61_22 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_1cd413525f61_22 4999999, check_1cd413525f61_22 5000000, check_1cd413525f61_22 20000000, check_1cd413525f61_22 20000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文
第三十条　当事人对监督检查部门及政府有关部门作出的处罚决定不服的，可按《中华人民共和国行政复议法》的规定申请复议，也可以直接向人民法院起诉。
当事人在处罚决定书送达之日起十五日内既不申请复议，也不向人民法院起诉，又不执行处罚决定的，作出处罚决定的机关可以依法强制执行或者申请人民法院强制执行。
日数余量 · 「十五日内」
-/
def check_1cd413525f61_30 := remaining .day 15
theorem rule_1cd413525f61_30 (used : Nat) :
    (∃ r : Int, check_1cd413525f61_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1cd413525f61_30 .day 14, check_1cd413525f61_30 .day 15, check_1cd413525f61_30 .day 16, check_1cd413525f61_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文
第二十五条　家庭暴力行为情节较轻，依法不给予治安管理处罚的，由公安机关对加害人给予批评教育或者出具告诫书；具有下列情形之一的，应当出具告诫书：
（一）未能取得受害人谅解的；
（二）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者实施家庭暴力的；
（三）因实施家庭暴力曾被公安机关给予批评教育或者出具告诫书的；
（四）其他依法应当出具告诫书的情形。
任一情形 · 「具有下列情形之一的，应当出具告诫书：」
-/
def check_ba712d508c39_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ba712d508c39_25 (x1 x2 x3 x4 : Bool) :
    check_ba712d508c39_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ba712d508c39_25, and_assoc]
example : (check_ba712d508c39_25 false false false false, check_ba712d508c39_25 false false false true, check_ba712d508c39_25 true false false false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文
第五十一条　本办法自2020年10月1日起施行。
施行日 · 「本办法自2020年10月1日起施行。」
-/
def check_ba712d508c39_51 := reached 20201001
theorem rule_ba712d508c39_51 (d : Nat) (h : check_ba712d508c39_51 d) (later : Nat) (le : d ≤ later) :
    check_ba712d508c39_51 later := reached_later h le
example : ¬ check_ba712d508c39_51 20200930 ∧ check_ba712d508c39_51 20201001 := by
  unfold check_ba712d508c39_51 reached
  decide

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文
第十六条　妇女的人身自由以及生命权、身体权、健康权不受侵犯。禁止下列行为：
（一）虐待、遗弃、殴打、残害妇女；
（二）非法拘禁和以其他手段非法剥夺或者限制妇女的人身自由，非法搜查妇女的身体；
（三）拐卖、绑架妇女，收买被拐卖、绑架的妇女，阻碍解救被拐卖、绑架的妇女；
（四）非医学需要的胎儿性别鉴定和选择性别的人工终止妊娠，以任何形式买卖配子、合子、胚胎；
（五）溺、弃、残害女婴，买卖女婴，谎报、瞒报女婴死亡、失踪；
（六）组织、强迫、引诱、容留、介绍妇女卖淫或者对妇女进行猥亵活动，或者为上述行为提供场所或者其他便利条件；
（七）其他侵犯妇女人身权益的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_085a7ebd5578_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_085a7ebd5578_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_085a7ebd5578_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_085a7ebd5578_16, and_assoc]
example : (check_085a7ebd5578_16 false false false false false false false, check_085a7ebd5578_16 false false false false false false true, check_085a7ebd5578_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文
第十七条　妇女的人格尊严不受侵犯，妇女的姓名权、肖像权、名誉权、荣誉权、隐私权和个人信息等人格权益受法律保护。禁止下列行为：
（一）侮辱、诽谤妇女；
（二）以刺探、侵扰、泄露、公开等方式侵害妇女的隐私权；
（三）违背妇女意愿，以言语、文字、音视频、图像、肢体行为等方式对妇女实施性骚扰；
（四）通过广播、电视、报刊、互联网等媒体或者在广告宣传、商业经营等活动中贬低损害妇女人格尊严；
（五）其他侵犯妇女人格权益的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_085a7ebd5578_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_085a7ebd5578_17 (x1 x2 x3 x4 x5 : Bool) :
    check_085a7ebd5578_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_085a7ebd5578_17, and_assoc]
example : (check_085a7ebd5578_17 false false false false false, check_085a7ebd5578_17 false false false false true, check_085a7ebd5578_17 true false false false false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文
第五十九条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_085a7ebd5578_59 := reached 20260101
theorem rule_085a7ebd5578_59 (d : Nat) (h : check_085a7ebd5578_59 d) (later : Nat) (le : d ≤ later) :
    check_085a7ebd5578_59 later := reached_later h le
example : ¬ check_085a7ebd5578_59 20251231 ∧ check_085a7ebd5578_59 20260101 := by
  unfold check_085a7ebd5578_59 reached
  decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文
第三十一条　用人单位招用劳动者，应当于用工之日起三十日内到就业地公共就业服务机构为劳动者办理就业登记手续；用人单位与劳动者终止或者解除劳动关系，应当于十五日内办理备案手续。
劳动者从事个体经营或者灵活就业的，由本人到就业地公共就业服务机构办理就业登记。
日数余量 · 「三十日内」
-/
def check_2445601d2c54_31 := remaining .day 30
theorem rule_2445601d2c54_31 (used : Nat) :
    (∃ r : Int, check_2445601d2c54_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2445601d2c54_31 .day 29, check_2445601d2c54_31 .day 30, check_2445601d2c54_31 .day 31, check_2445601d2c54_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文
第四十四条　在法定劳动年龄内、有劳动能力和就业意愿、处于无业状态的本省户籍人员有下列情形之一的，各级人民政府应当作为就业困难人员对其实行优先扶持和重点帮助：
（一）具有城镇户籍，女四十周岁以上、男五十周岁以上的；
（二）经残疾等级评定机构评定为残疾的；
（三）享受最低生活保障待遇的；
（四）属于城镇零就业家庭成员的；
（五）属于农村零转移就业贫困家庭成员的；
（六）因被征地而失去全部土地的农民；
（七）连续失业一年以上的；
（八）省、地级以上市人民政府规定的其他情形。
任一情形 · 「在法定劳动年龄内、有劳动能力和就业意愿、处于无业状态的本省户籍人员有下列情形之一的，各级人民政府应当作为就业困难人员对其实行优先扶持和重点帮助：」
-/
def check_2445601d2c54_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2445601d2c54_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2445601d2c54_44 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2445601d2c54_44, and_assoc]
example : (check_2445601d2c54_44 false false false false false false false false, check_2445601d2c54_44 false false false false false false false true, check_2445601d2c54_44 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文
第四十五条　符合就业困难人员条件的劳动者，可以持本人身份证件、就业失业登记凭证、如实填写的核定申请表和其他相关材料，向其户籍所在地街道（乡镇）人力资源和社会保障工作机构提出就业困难人员核定申请。
申请材料完备的，街道（乡镇）人力资源和社会保障工作机构应当于五个工作日内完成初审。符合条件的，应当将申请人情况在其居住地村（居）民委员会公示三个工作日以上。公示无异议的，应当于三个工作日内将申请材料上报县（市、区）公共就业服务机构审核。符合条件的，应当予以核定，并在申请人的就业失业登记凭证中标注；不符合条件的，应当书面告知申请人并说明理由。
申请人对核定结果有异议的，可以向做出核定的公共就业服务机构同级人民政府人力资源和社会保障主管部门提出复核申请。
工作日数余量 · 「五个工作日内」
-/
def check_2445601d2c54_45 := remaining .workday 5
theorem rule_2445601d2c54_45 (used : Nat) :
    (∃ r : Int, check_2445601d2c54_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2445601d2c54_45 .workday 4, check_2445601d2c54_45 .workday 5, check_2445601d2c54_45 .workday 6, check_2445601d2c54_45 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文
第五十四条　用人单位未按照本办法第三十一条第一款规定为劳动者办理登记或者备案手续的，由人力资源和社会保障主管部门责令改正，并可按未办理登记或者备案人数处以每人一百元以上三百元以下的罚款；对劳动者造成损害的，应当承担赔偿责任。
罚款区间 · 「一百元以上三百元以下的罚款」
-/
def check_2445601d2c54_54 := inBand 10000 30000
theorem rule_2445601d2c54_54 (fen : Nat) :
    check_2445601d2c54_54 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_2445601d2c54_54 9999, check_2445601d2c54_54 10000, check_2445601d2c54_54 30000, check_2445601d2c54_54 30001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文
第五十五条　企业未按照本办法第三十九条规定足额提取或者使用职工教育经费的，由人力资源和社会保障主管部门责令改正，并可处以两万元以上五万元以下的罚款。
罚款区间 · 「两万元以上五万元以下的罚款」
-/
def check_2445601d2c54_55 := inBand 2000000 5000000
theorem rule_2445601d2c54_55 (fen : Nat) :
    check_2445601d2c54_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_2445601d2c54_55 1999999, check_2445601d2c54_55 2000000, check_2445601d2c54_55 5000000, check_2445601d2c54_55 5000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文
第五十六条　用人单位未按照本办法第四十六条规定发布公益性岗位信息或者录用就业困难人员，属于国家机关、事业单位的，由具有管理权限的部门对有关责任人员依法给予处分；属于其他单位的，由人力资源和社会保障主管部门责令改正，并可处以一万元以上两万元以下的罚款。
罚款区间 · 「一万元以上两万元以下的罚款」
-/
def check_2445601d2c54_56 := inBand 1000000 2000000
theorem rule_2445601d2c54_56 (fen : Nat) :
    check_2445601d2c54_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_2445601d2c54_56 999999, check_2445601d2c54_56 1000000, check_2445601d2c54_56 2000000, check_2445601d2c54_56 2000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文
第五十八条　不符合规定条件被认定为就业困难人员或者享受有关补贴、资助、贴息等待遇的，人力资源和社会保障主管部门应当取消认定，追回相应款项。
单位或者个人提供虚假资料，获取有关补贴、资助、贴息的，由人力资源和社会保障主管部门责令退还相应款项，并处以两千元以上两万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「两千元以上两万元以下的罚款」
-/
def check_2445601d2c54_58 := inBand 200000 2000000
theorem rule_2445601d2c54_58 (fen : Nat) :
    check_2445601d2c54_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2445601d2c54_58 199999, check_2445601d2c54_58 200000, check_2445601d2c54_58 2000000, check_2445601d2c54_58 2000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文
第二十二条　企业、事业单位、社会组织违反劳动法律、法规规定，有下列侵犯职工劳动权益情形之一的，工会应当代表职工与其交涉，要求停止侵害，采取措施予以改正；企业、事业单位、社会组织应当研究处理，并在接到工会意见之日起十五日内书面答复工会；逾期不答复或者不改正的，工会可以提请劳动行政部门或者其他有关部门依法处理，劳动行政部门和其他有关部门应当在法定查处期限内作出处理，并将处理情况书面通知工会：
（一）克扣、拖欠职工工资，或者支付职工工资低于当地最低工资标准的；
（二）不提供劳动安全卫生设施、条件，或者劳动安全卫生设施、条件不符合国家规定的；
（三）随意延长劳动时间或者不按规定支付加班工资的；
（四）未依法为职工缴纳社会保险费的；
（五）侵犯女职工或者年满16周岁未满18周岁的未成年职工特殊权益的；
（六）不依法签订劳动合同或者违法解除劳动合同的；
（七）不依法支付解除劳动合同经济补偿金、赔偿金的；
（八）严重侵犯职工劳动权益的其他行为。
日数余量 · 「十五日内」
-/
def check_9aa041a76dfb_22 := remaining .day 15
theorem rule_9aa041a76dfb_22 (used : Nat) :
    (∃ r : Int, check_9aa041a76dfb_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9aa041a76dfb_22 .day 14, check_9aa041a76dfb_22 .day 15, check_9aa041a76dfb_22 .day 16, check_9aa041a76dfb_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文
第二十七条　工会依法对劳动安全卫生工作实施监督。企业、事业单位、社会组织违反劳动安全卫生法律、法规的，工会有权要求纠正；拒不纠正的，工会可以要求有关部门依法处理。
企业、事业单位、社会组织发生伤亡事故或者出现严重危害职工安全和健康的情况时，工会应当及时向所在单位和有关部门提出处理意见，并向上一级工会报告。所在单位和有关部门应当及时处理，并在收到意见之日起十五日内书面答复。
日数余量 · 「十五日内」
-/
def check_9aa041a76dfb_27 := remaining .day 15
theorem rule_9aa041a76dfb_27 (used : Nat) :
    (∃ r : Int, check_9aa041a76dfb_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9aa041a76dfb_27 .day 14, check_9aa041a76dfb_27 .day 15, check_9aa041a76dfb_27 .day 16, check_9aa041a76dfb_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文
第四十条　企业、事业单位和社会组织对依法履行职责的工会工作人员进行打击报复，有下列情形之一的，由劳动行政部门依法予以处理：
（一）不按照《工会法》规定的程序调动工会主席、副主席工作岗位，又拒不纠正的；
（二）对依法履行职责的工会工作人员无正当理由调动工作岗位的；
（三）无正当理由降低工会工作人员工资的；
（四）无正当理由解除工会工作人员劳动合同的；
（五）违反法律、法规有关劳动合同延长期的规定解除劳动合同的；
（六）其他打击报复的行为。
任一情形 · 「企业、事业单位和社会组织对依法履行职责的工会工作人员进行打击报复，有下列情形之一的，由劳动行政部门依法予以处理：」
-/
def check_9aa041a76dfb_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9aa041a76dfb_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9aa041a76dfb_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9aa041a76dfb_40, and_assoc]
example : (check_9aa041a76dfb_40 false false false false false false, check_9aa041a76dfb_40 false false false false false true, check_9aa041a76dfb_40 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文
第四十三条　本办法自2024年1月1日起施行。
施行日 · 「本办法自2024年1月1日起施行。」
-/
def check_9aa041a76dfb_43 := reached 20240101
theorem rule_9aa041a76dfb_43 (d : Nat) (h : check_9aa041a76dfb_43 d) (later : Nat) (le : d ≤ later) :
    check_9aa041a76dfb_43 later := reached_later h le
example : ¬ check_9aa041a76dfb_43 20231231 ∧ check_9aa041a76dfb_43 20240101 := by
  unfold check_9aa041a76dfb_43 reached
  decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第十四条　律师事务所在终止事由发生后三十日内，应当向社会公告，并依照有关规定进行清算，依法处置资产分割、债务清偿等事务。律师事务所不公告的，地级以上市人民政府司法行政部门应当向社会公告。
律师事务所自终止事由发生后，不得受理新的业务。
日数余量 · 「三十日内」
-/
def check_3f7309f9e04f_14 := remaining .day 30
theorem rule_3f7309f9e04f_14 (used : Nat) :
    (∃ r : Int, check_3f7309f9e04f_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3f7309f9e04f_14 .day 29, check_3f7309f9e04f_14 .day 30, check_3f7309f9e04f_14 .day 31, check_3f7309f9e04f_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第二十三条　辩护律师要求会见侦查机关正在侦查的危害国家安全犯罪、恐怖活动犯罪、特别重大贿赂犯罪案件在押的犯罪嫌疑人的，应当向侦查机关提出申请。
侦查机关应当接收申请并出具收件回执；在三日内书面答复辩护律师，并告知负责部门及工作人员的联系方式。
对许可会见的，侦查机关应当向辩护律师出具许可决定文书；因有碍侦查或者可能泄露国家秘密不许可会见的，应当向辩护律师出具不许可会见通知书，并书面说明理由。有碍侦查或者可能泄露国家秘密的情形消失后，应当许可会见，并及时通知看守所和辩护律师。
特别重大贿赂案件在侦查终结前，侦查机关许可辩护律师会见犯罪嫌疑人的次数不得少于两次，第一次许可会见应当安排在犯罪嫌疑人被执行逮捕后的三十日内。
日数余量 · 「三十日内」
-/
def check_3f7309f9e04f_23 := remaining .day 30
theorem rule_3f7309f9e04f_23 (used : Nat) :
    (∃ r : Int, check_3f7309f9e04f_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3f7309f9e04f_23 .day 29, check_3f7309f9e04f_23 .day 30, check_3f7309f9e04f_23 .day 31, check_3f7309f9e04f_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第二十五条　律师助理凭律师事务所证明和律师执业证书或者申请律师执业人员实习证书，可以随同辩护律师会见。参与会见的律师助理人数为一人，法律法规另有规定的除外。
律师需翻译人员随同会见的，应当提前向办案机关提出申请，并提交翻译人员身份证明及其所在单位出具的证明，办案机关应当在三日内作出是否许可的决定。翻译人员应当持办案机关许可决定文书和本人身份证明，随同辩护律师参加会见。
律师助理、翻译人员随同会见危害国家安全犯罪、恐怖活动犯罪、特别重大贿赂犯罪案件在押的犯罪嫌疑人的，参照本办法第二十三条规定执行。
日数余量 · 「三日内」
-/
def check_3f7309f9e04f_25 := remaining .day 3
theorem rule_3f7309f9e04f_25 (used : Nat) :
    (∃ r : Int, check_3f7309f9e04f_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3f7309f9e04f_25 .day 2, check_3f7309f9e04f_25 .day 3, check_3f7309f9e04f_25 .day 4, check_3f7309f9e04f_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第二十七条　辩护律师与犯罪嫌疑人、被告人的往来信件，看守所应当在三个工作日内传递。看守所可以对信件进行必要的检查，除内容涉及危害国家安全、公共安全、严重危害他人人身安全以及涉嫌串供、毁灭证据等情形外，不得截留、复制、删改信件，不得向办案机关提供信件内容。
辩护律师与被监视居住的犯罪嫌疑人、被告人通信，适用前款规定。
工作日数余量 · 「三个工作日内」
-/
def check_3f7309f9e04f_27 := remaining .workday 3
theorem rule_3f7309f9e04f_27 (used : Nat) :
    (∃ r : Int, check_3f7309f9e04f_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_3f7309f9e04f_27 .workday 2, check_3f7309f9e04f_27 .workday 3, check_3f7309f9e04f_27 .workday 4, check_3f7309f9e04f_27 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第二十八条　犯罪嫌疑人、被告人提供给辩护律师的自书意见和材料，看守所应当在三个工作日内传递。看守所可以对自书意见和材料进行检查，但不得对意见和材料进行截留、复制、删改。看守所应当为犯罪嫌疑人、被告人自书与案件相关的意见和材料提供相应的条件。
看守所不得向办案机关提供自书意见和材料的内容，但内容涉及危害国家安全、公共安全、严重危害他人人身安全以及涉嫌串供、毁灭证据等情形的除外。
工作日数余量 · 「三个工作日内」
-/
def check_3f7309f9e04f_28 := remaining .workday 3
theorem rule_3f7309f9e04f_28 (used : Nat) :
    (∃ r : Int, check_3f7309f9e04f_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_3f7309f9e04f_28 .workday 2, check_3f7309f9e04f_28 .workday 3, check_3f7309f9e04f_28 .workday 4, check_3f7309f9e04f_28 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第四十一条　有关单位和个人违反法律、法规或者本办法规定，侵犯律师执业权利的，律师可以通过律师协会或者司法行政部门向有关单位反映，也可以直接向有关单位或者其上一级主管部门投诉。
律师向有关单位投诉、申诉或者控告的，该单位应当在受理后十日内进行审查，并将处理情况书面答复提出投诉的律师。情况属实的，应当予以纠正。
人民法院、人民检察院、公安机关、国家安全机关、司法行政部门、律师协会等单位应当建立健全维护律师执业权利快速联动处置机制。
日数余量 · 「十日内」
-/
def check_3f7309f9e04f_41 := remaining .day 10
theorem rule_3f7309f9e04f_41 (used : Nat) :
    (∃ r : Int, check_3f7309f9e04f_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3f7309f9e04f_41 .day 9, check_3f7309f9e04f_41 .day 10, check_3f7309f9e04f_41 .day 11, check_3f7309f9e04f_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第五十条　律师会见在押的犯罪嫌疑人、被告人时，应当遵守法律、法规和监管场所的规定，不得有下列行为：
（一）违反有关规定，携带犯罪嫌疑人、被告人的近亲属或者其他利害关系人；
（二）违反有关规定传递物品、文件，或者将通讯工具提供给在押的犯罪嫌疑人、被告人使用。
禁止行为 · 「律师会见在押的犯罪嫌疑人、被告人时，应当遵守法律、法规和监管场所的规定，不得有下列行为：」
-/
def check_3f7309f9e04f_50 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3f7309f9e04f_50 (x1 x2 : Bool) :
    check_3f7309f9e04f_50 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3f7309f9e04f_50]
example : (check_3f7309f9e04f_50 false false, check_3f7309f9e04f_50 false true, check_3f7309f9e04f_50 true false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第六十七条　本办法自2017年11月1日起施行。
施行日 · 「本办法自2017年11月1日起施行。」
-/
def check_3f7309f9e04f_67 := reached 20171101
theorem rule_3f7309f9e04f_67 (d : Nat) (h : check_3f7309f9e04f_67 d) (later : Nat) (le : d ≤ later) :
    check_3f7309f9e04f_67 later := reached_later h le
example : ¬ check_3f7309f9e04f_67 20171031 ∧ check_3f7309f9e04f_67 20171101 := by
  unfold check_3f7309f9e04f_67 reached
  decide

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文
第五十一条　违反本办法第四十条第二款规定，有关单位和个人将建筑废弃物混入生活垃圾或者将危险废弃物混入建筑废弃物的，由县级以上人民政府市容环境卫生部门责令限期改正，给予警告，对单位处三千元以下罚款，对个人处二百元以下罚款。
违反本办法第四十条第二款规定，有关单位和个人擅自设立弃置场所受纳建筑废弃物的，由县级以上人民政府市容环境卫生部门责令限期改正，给予警告，对单位处五千元以上一万元以下罚款，对个人处三千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_c16cb11b4deb_51 := inBand 500000 1000000
theorem rule_c16cb11b4deb_51 (fen : Nat) :
    check_c16cb11b4deb_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c16cb11b4deb_51 499999, check_c16cb11b4deb_51 500000, check_c16cb11b4deb_51 1000000, check_c16cb11b4deb_51 1000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文
第二十二条　依法必须进行招标的项目的中标人确定后，招标人应当在中标人确定之日起七日内向中标人发出中标通知书，并将中标结果通知其他投标人。
日数余量 · 「七日内」
-/
def check_5a53884468f0_22 := remaining .day 7
theorem rule_5a53884468f0_22 (used : Nat) :
    (∃ r : Int, check_5a53884468f0_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5a53884468f0_22 .day 6, check_5a53884468f0_22 .day 7, check_5a53884468f0_22 .day 8, check_5a53884468f0_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文
第二十三条　招标人应当自中标通知书发出之日起三十日内，按照招标文件、中标人的投标文件与中标人订立书面合同。
合同的标的、质量、履行期限条款和合同的价款、单价、比例条款等主要条款，应当与招标文件、中标人的投标文件的内容一致。
日数余量 · 「自中标通知书发出之日起三十日内」
-/
def check_5a53884468f0_23 := remaining .day 30
theorem rule_5a53884468f0_23 (used : Nat) :
    (∃ r : Int, check_5a53884468f0_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5a53884468f0_23 .day 29, check_5a53884468f0_23 .day 30, check_5a53884468f0_23 .day 31, check_5a53884468f0_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文
第三十条　任何单位和个人有下列行为之一的，由有关机关责令改正，对单位直接负责的主管人员、其他直接责任人员和个人依法给予处分：
（一）违反本办法第三条第二款规定，强制非依法必须进行招标的项目进行招标的；
（二）违反本办法第六条第二款规定，为招标人指定招标投标交易平台的，或者因招标投标交易平台建设主体、所处地区、行业、所有制的不同而对其限制、歧视的；
（三）以其他方式非法干涉招标投标活动的。
任一情形 · 「任何单位和个人有下列行为之一的，由有关机关责令改正，对单位直接负责的主管人员、其他直接责任人员和个人依法给予处分：」
-/
def check_5a53884468f0_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5a53884468f0_30 (x1 x2 x3 : Bool) :
    check_5a53884468f0_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5a53884468f0_30, and_assoc]
example : (check_5a53884468f0_30 false false false, check_5a53884468f0_30 false false true, check_5a53884468f0_30 true false false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文
第三十一条　招标人在不具备本办法第十一条规定条件的情况下进行招标的，由有关行政监督部门责令改正，可以处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_5a53884468f0_31 := inBand 1000000 3000000
theorem rule_5a53884468f0_31 (fen : Nat) :
    check_5a53884468f0_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5a53884468f0_31 999999, check_5a53884468f0_31 1000000, check_5a53884468f0_31 3000000, check_5a53884468f0_31 3000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文
第三十二条　招标人违反本办法第二十一条第三款规定，采取抽签、摇号等随机方式进行资格预审、评标评审或者确定中标人的，由有关行政监督部门责令改正，可以处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_5a53884468f0_32 := inBand 1000000 3000000
theorem rule_5a53884468f0_32 (fen : Nat) :
    check_5a53884468f0_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5a53884468f0_32 999999, check_5a53884468f0_32 1000000, check_5a53884468f0_32 3000000, check_5a53884468f0_32 3000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文
第三十四条　本办法自2019年3月1日起施行。
施行日 · 「本办法自2019年3月1日起施行。」
-/
def check_5a53884468f0_34 := reached 20190301
theorem rule_5a53884468f0_34 (d : Nat) (h : check_5a53884468f0_34 d) (later : Nat) (le : d ≤ later) :
    check_5a53884468f0_34 later := reached_later h le
example : ¬ check_5a53884468f0_34 20190228 ∧ check_5a53884468f0_34 20190301 := by
  unfold check_5a53884468f0_34 reached
  decide

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文
第十四条　申报省级文物保护单位的，应当具备下列条件：
（一）已拟定保护范围和建设控制地带的划定方案；
（二）已作出标志说明；
（三）已建立记录档案；
（四）已设置专门机构或者指定专人负责管理。
全部条件 · 「申报省级文物保护单位的，应当具备下列条件：」
-/
def check_796684305ebc_14 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_796684305ebc_14 (x1 x2 x3 x4 : Bool) :
    check_796684305ebc_14 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_796684305ebc_14, and_assoc]
example : (check_796684305ebc_14 true true true true, check_796684305ebc_14 true true true false, check_796684305ebc_14 false true true true) =
    (true, false, false) := by decide

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文
第二十七条　任何单位和个人发现水下文物或者疑似水下文物时，应当维持现场完整，并立即报告所在地文物行政主管部门，文物行政主管部门接到报告后，应当在七日内提出处理意见。
日数余量 · 「七日内」
-/
def check_796684305ebc_27 := remaining .day 7
theorem rule_796684305ebc_27 (used : Nat) :
    (∃ r : Int, check_796684305ebc_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_796684305ebc_27 .day 6, check_796684305ebc_27 .day 7, check_796684305ebc_27 .day 8, check_796684305ebc_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文
第三十六条　违反本办法第十八条，擅自对不可移动文物进行装饰、装修，明显改变文物原状的，由县级以上文物行政主管部门责令改正；造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_796684305ebc_36 := inBand 5000000 50000000
theorem rule_796684305ebc_36 (fen : Nat) :
    check_796684305ebc_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_796684305ebc_36 4999999, check_796684305ebc_36 5000000, check_796684305ebc_36 50000000, check_796684305ebc_36 50000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文
第十九条　村民小组五分之一以上十八周岁以上的村民或者三分之一以上的户的代表，可以向村民委员会提出罢免本村民小组长的要求。罢免要求应当书面提出，并列明罢免理由。村民委员会应当受理并在三十日内召开村民小组会议或者户代表会议进行无记名投票表决，并在村民小组会议后五日内公告决定。
日数余量 · 「三十日内」
-/
def check_232e4e643036_19 := remaining .day 30
theorem rule_232e4e643036_19 (used : Nat) :
    (∃ r : Int, check_232e4e643036_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_232e4e643036_19 .day 29, check_232e4e643036_19 .day 30, check_232e4e643036_19 .day 31, check_232e4e643036_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文
第二十一条　村民小组长出现缺额时，村民委员会应当在三十日内召集村民小组会议、户代表会议进行补选并予以公告。补选的村民小组长的任期至本届村民委员会任期届满时止。
日数余量 · 「三十日内」
-/
def check_232e4e643036_21 := remaining .day 30
theorem rule_232e4e643036_21 (used : Nat) :
    (∃ r : Int, check_232e4e643036_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_232e4e643036_21 .day 29, check_232e4e643036_21 .day 30, check_232e4e643036_21 .day 31, check_232e4e643036_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文
第二十三条　村民会议由本村十八周岁以上的村民组成。
村民会议一般每半年举行一次。村民会议由村民委员会召集；村民委员会不召集的，由村务监督委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当在三十日内召开村民会议。召集村民会议，应当提前十日通知村民。
召开村民会议，应当有本村十八周岁以上的村民的过半数，或者本村三分之二以上的户的代表参加，村民会议所作的决定应当经到会人员的过半数通过。法律、法规对召开村民会议及作出决定另有规定的，依照其规定。
召开村民会议，根据需要可以邀请驻本村的企业、事业单位和群众组织派代表列席。
日数余量 · 「三十日内」
-/
def check_232e4e643036_23 := remaining .day 30
theorem rule_232e4e643036_23 (used : Nat) :
    (∃ r : Int, check_232e4e643036_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_232e4e643036_23 .day 29, check_232e4e643036_23 .day 30, check_232e4e643036_23 .day 31, check_232e4e643036_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文
第二十八条　村民代表会议一般每季度举行一次。有五分之一以上的村民代表提议，应当召集村民代表会议，村民委员会应当自受理之日起十五日内召集村民代表会议成员召开村民代表会议。村民委员会不召集的，村务监督委员会应当督促村民委员会召集；经督促村民委员会仍不召集的，由村务监督委员会召集。召集村民代表会议，一般应当提前五日通知村民代表会议成员。如遇救灾等特殊情况可以临时召开。
村民代表会议有三分之二以上的村民代表会议成员参加方可召开，所作决定应当经到会村民代表会议成员的过半数通过；村民代表会议的决定不得与村民会议的决定、决议相抵触。
村民会议和村民代表会议的决定、决议应当于会议结束后报镇（乡）人民政府备案，并在村民委员会和各村民小组所在地公布。
日数余量 · 「自受理之日起十五日内」
-/
def check_232e4e643036_28 := remaining .day 15
theorem rule_232e4e643036_28 (used : Nat) :
    (∃ r : Int, check_232e4e643036_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_232e4e643036_28 .day 14, check_232e4e643036_28 .day 15, check_232e4e643036_28 .day 16, check_232e4e643036_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文
第三十八条　村民委员会成员、村民小组长实行任期和离任经济责任审计。
村民委员会成员的任期和离任经济责任审计，由不设区的市、市辖区、县、自治县人民政府农业部门、财政部门或者镇（乡）人民政府负责组织，也可以委托社会中介机构进行审计。
审计结果应当公布，其中因被罢免或者辞职进行经济责任审计的，审计结果应当在被罢免或者辞职正式生效之日起三十日内公布；因任期届满进行离任经济责任审计的，审计结果应当在下一届村民委员会选举之前公布。
村民小组长被提出罢免或者村民小组长提出辞职的，村民委员会应当在自受理之日起三十日内组织对其经济责任进行审计，并公布审计结果。经济总量大的地方或者有条件的地方，按照本条第二款的规定对村民小组长实行任期和离任经济责任审计。
日数余量 · 「自受理之日起三十日内」
-/
def check_232e4e643036_38 := remaining .day 30
theorem rule_232e4e643036_38 (used : Nat) :
    (∃ r : Int, check_232e4e643036_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_232e4e643036_38 .day 29, check_232e4e643036_38 .day 30, check_232e4e643036_38 .day 31, check_232e4e643036_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文
第三十九条　村民委员会应当建立印章使用的审批、登记、备案、移交制度。
印章应当由专人保管，保管人由村民委员会提名，并经村民代表会议讨论后确定。印章使用审批和印章保管应当分开，使用印章应当做好记录。涉及贷款、承包、对外签订合同等重大问题需要使用印章时，村民委员会应当及时召开村民会议或者村民代表会议，经讨论同意并经村民委员会主任签字后方可使用。对违反印章使用管理规定的，视情节轻重给予批评教育，违反法律的，依法追究法律责任。
村民委员会的印章，由镇（乡）人民政府负责制发，并报不设区的市、市辖区、县、自治县人民政府公安部门备案。换届选举工作结束后，上一届村民委员会应当在十日内向本届村民委员会移交印章。拒不移交村民委员会印章的，由制发机关负责追缴，并追究责任。
日数余量 · 「十日内」
-/
def check_232e4e643036_39 := remaining .day 10
theorem rule_232e4e643036_39 (used : Nat) :
    (∃ r : Int, check_232e4e643036_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_232e4e643036_39 .day 9, check_232e4e643036_39 .day 10, check_232e4e643036_39 .day 11, check_232e4e643036_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文
第八十二条　本办法自2018年9月1日起施行。
施行日 · 「本办法自2018年9月1日起施行。」
-/
def check_effc2d126e0f_82 := reached 20180901
theorem rule_effc2d126e0f_82 (d : Nat) (h : check_effc2d126e0f_82 d) (later : Nat) (le : d ≤ later) :
    check_effc2d126e0f_82 later := reached_later h le
example : ¬ check_effc2d126e0f_82 20180831 ∧ check_effc2d126e0f_82 20180901 := by
  unfold check_effc2d126e0f_82 reached
  decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第五十五条　违反本办法第二十条第三款规定，取用水单位和工程管理单位不执行水量调度的，由县级以上人民政府水行政主管部门给予警告，并处二万元以上十万元以下罚款；情节严重的，责令限期关闭取水口或者停止运行。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_f60d1610963a_55 := inBand 2000000 10000000
theorem rule_f60d1610963a_55 (fen : Nat) :
    check_f60d1610963a_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f60d1610963a_55 1999999, check_f60d1610963a_55 2000000, check_f60d1610963a_55 10000000, check_f60d1610963a_55 10000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第五十六条　违反本办法第二十五条第一款、第二十六条第二款规定，开采地下水导致地面沉降、水源枯竭、水质恶化、海水入侵，或者在地下水禁止开采区内新建、改建、扩建地下水取水工程的，由县级以上人民政府水行政主管部门责令停止违法行为，限期封闭其取水工程，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_f60d1610963a_56 := inBand 2000000 10000000
theorem rule_f60d1610963a_56 (fen : Nat) :
    check_f60d1610963a_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f60d1610963a_56 1999999, check_f60d1610963a_56 2000000, check_f60d1610963a_56 10000000, check_f60d1610963a_56 10000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第五十七条　违反本办法第二十五条第二款规定，在城市公共供水管网能够满足用水需要的地区开采地下水的，由县级以上人民政府水行政主管部门责令停止违法行为，限期封闭其取水工程，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_f60d1610963a_57 := inBand 200000 1000000
theorem rule_f60d1610963a_57 (fen : Nat) :
    check_f60d1610963a_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f60d1610963a_57 199999, check_f60d1610963a_57 200000, check_f60d1610963a_57 1000000, check_f60d1610963a_57 1000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第五十八条　违反本办法第二十九条规定，不配合安装取水监控设施、破坏取水监控设施或者妨碍监控设施正常运行的，由县级以上人民政府水行政主管部门责令停止违法行为，限期改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_f60d1610963a_58 := inBand 500000 2000000
theorem rule_f60d1610963a_58 (fen : Nat) :
    check_f60d1610963a_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f60d1610963a_58 499999, check_f60d1610963a_58 500000, check_f60d1610963a_58 2000000, check_f60d1610963a_58 2000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第五十九条　违反本办法第三十九条规定，城市新建、改建、扩建的建设项目未按照规定配套建设排水设施的，由城市排水主管部门责令停止违法行为，限期采取补救措施，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f60d1610963a_59 := inBand 1000000 5000000
theorem rule_f60d1610963a_59 (fen : Nat) :
    check_f60d1610963a_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f60d1610963a_59 999999, check_f60d1610963a_59 1000000, check_f60d1610963a_59 5000000, check_f60d1610963a_59 5000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第六十条　违反本办法第四十条第一款规定，在水库的管理和保护范围内从事开矿、采石、取土、陡坡开荒以及擅自敷设管道等破坏水安全的活动的，或者违反本办法第四十条第二款规定，在有供水功能水库的管理和保护范围内从事网箱养殖、开办畜禽养殖场等污染水质的活动的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款。
违反本办法第四十条第三款规定，采用炼山或者全垦方式更新造林以及栽种桉树等不利于水源涵养和保护的树种的，由县级以上人民政府林业、水行政主管部门依照职权，责令其限期改正，对单位处五千元以上五万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f60d1610963a_60 := inBand 1000000 5000000
theorem rule_f60d1610963a_60 (fen : Nat) :
    check_f60d1610963a_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f60d1610963a_60 999999, check_f60d1610963a_60 1000000, check_f60d1610963a_60 5000000, check_f60d1610963a_60 5000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第六十一条　违反本办法第四十二条第一款规定，围库筑塘的，由县级以上人民政府水行政主管部门责令停止违法行为，限期清除障碍或者采取其他补救措施，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f60d1610963a_61 := inBand 1000000 5000000
theorem rule_f60d1610963a_61 (fen : Nat) :
    check_f60d1610963a_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f60d1610963a_61 999999, check_f60d1610963a_61 1000000, check_f60d1610963a_61 5000000, check_f60d1610963a_61 5000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第六十二条　违反本办法第四十三条、第四十四条规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除违法建筑物、构筑物；逾期不拆除的，由县级以上人民政府水行政主管部门依法强制拆除，所需费用由违法行为单位和个人承担，并处二万元以上十万元以下罚款：
（一）未经批准在河道管理范围内新建、改建、扩建工程设施的；
（二）未申请办理延期手续而开工建设的；
（三）未经批准或者未办理延期手续建设临时设施、堆放物品以及临时占用期满后不恢复原状的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_f60d1610963a_62 := inBand 2000000 10000000
theorem rule_f60d1610963a_62 (fen : Nat) :
    check_f60d1610963a_62 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f60d1610963a_62 1999999, check_f60d1610963a_62 2000000, check_f60d1610963a_62 10000000, check_f60d1610963a_62 10000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第六十三条　违反本办法第五十二条第二款规定，拒绝或妨碍监督检查的，由县级以上人民政府水行政主管部门责令停止违法行为，限期改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_f60d1610963a_63 := inBand 500000 2000000
theorem rule_f60d1610963a_63 (fen : Nat) :
    check_f60d1610963a_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f60d1610963a_63 499999, check_f60d1610963a_63 500000, check_f60d1610963a_63 2000000, check_f60d1610963a_63 2000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文
第八条　国家规定或者经营者与消费者约定包修、包换、包退（以下简称“三包”）的商品，经营者在出售时必须出具“三包”的凭证，并确定具备条件的维修单位。“三包”凭证应当明确注明消费者的权利和义务。
实行“三包”的商品有质量问题的，自售出之日起七日内，经营者应当根据消费者的要求予以退货、更换或者修理；十五日内，应当根据消费者的要求予以更换或者修理。经营者承诺的时间超出本款规定时限的，依经营者的承诺。
日数余量 · 「自售出之日起七日内」
-/
def check_4b7ae1f89117_8 := remaining .day 7
theorem rule_4b7ae1f89117_8 (used : Nat) :
    (∃ r : Int, check_4b7ae1f89117_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4b7ae1f89117_8 .day 6, check_4b7ae1f89117_8 .day 7, check_4b7ae1f89117_8 .day 8, check_4b7ae1f89117_8 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文
第十一条　经营者对消费者提出的修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失的要求，应当按规定或者约定履行义务，不得故意拖延或者无理拒绝。
以下情形为前款所称的故意拖延或者无理拒绝：
（一）经营者自接到消费者向其提出履行义务的要求或者行政管理部门、消费者委员会要求处理争议的通知之日起五日内不作答复的；
（二）经营者在允诺履行义务后三日内或者在消费者同意的期限内仍不实际履行允诺履行的义务的；
（三）不履行行政管理部门作出的决定或者消费者委员会作出的调解的。
日数余量 · 「自接到消费者向其提出履行义务的要求或者行政管理部门、消费者委员会要求处理争议的通知之日起五日内」
-/
def check_4b7ae1f89117_11 := remaining .day 5
theorem rule_4b7ae1f89117_11 (used : Nat) :
    (∃ r : Int, check_4b7ae1f89117_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_4b7ae1f89117_11 .day 4, check_4b7ae1f89117_11 .day 5, check_4b7ae1f89117_11 .day 6, check_4b7ae1f89117_11 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文
第十二条　经营者在经营活动中，应当遵守公平、自愿、诚实信用的原则，不得有下列行为：
（一）以暴力、威胁、隐瞒、欺骗等手段强迫、诱导消费者购买商品或者服务；
（二）违背消费者意愿搭售商品或者在销售商品时附加其他条件；
（三）不向消费者明示经营范围；
（四）法律、法规禁止的其他行为。
禁止行为 · 「经营者在经营活动中，应当遵守公平、自愿、诚实信用的原则，不得有下列行为：」
-/
def check_4b7ae1f89117_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4b7ae1f89117_12 (x1 x2 x3 x4 : Bool) :
    check_4b7ae1f89117_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4b7ae1f89117_12, and_assoc]
example : (check_4b7ae1f89117_12 false false false false, check_4b7ae1f89117_12 false false false true, check_4b7ae1f89117_12 true false false false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文
第十四条　经营者以邮购、电视购物、网上购物方式销售商品的，应当按照约定提供；未约定提供商品时限的，应当在收到消费者的汇款之日起三个工作日内交寄商品。违者，应当按照消费者的要求履行约定或退回货款，并承担消费者因此而产生的合理费用。
工作日数余量 · 「三个工作日内」
-/
def check_4b7ae1f89117_14 := remaining .workday 3
theorem rule_4b7ae1f89117_14 (used : Nat) :
    (∃ r : Int, check_4b7ae1f89117_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4b7ae1f89117_14 .workday 2, check_4b7ae1f89117_14 .workday 3, check_4b7ae1f89117_14 .workday 4, check_4b7ae1f89117_14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文
第二十九条　消费者委员会对消费者的投诉，应当自收到投诉之日起十个工作日内，作出受理或者不予受理的决定并告知投诉人。不予受理的，应当说明原因；决定受理的，应当自受理之日起一个月内调解完毕。需要检测、鉴定的，检测、鉴定时间不计在内。期满未达成调解协议或者达成调解协议后当事人不履行的，消费者委员会应当告知消费者通过其他法定途径解决争议。
工作日数余量 · 「自收到投诉之日起十个工作日内」
-/
def check_4b7ae1f89117_29 := remaining .workday 10
theorem rule_4b7ae1f89117_29 (used : Nat) :
    (∃ r : Int, check_4b7ae1f89117_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4b7ae1f89117_29 .workday 9, check_4b7ae1f89117_29 .workday 10, check_4b7ae1f89117_29 .workday 11, check_4b7ae1f89117_29 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文
第四十四条　物业服务人违反本办法第十二条第一款第一项、第二项、第五项以及第三款规定，未履行消防安全责任的，由消防救援机构或者住房城乡建设主管部门按照职权责令限期改正；逾期不改正的，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款。
违反前款规定，物业服务人为个人的，处警告或者五百元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_376e2d9f083a_44 := inBand 500000 2000000
theorem rule_376e2d9f083a_44 (fen : Nat) :
    check_376e2d9f083a_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_376e2d9f083a_44 499999, check_376e2d9f083a_44 500000, check_376e2d9f083a_44 2000000, check_376e2d9f083a_44 2000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文
第四十七条　违反本办法第二十三条第二款、第三款规定，人员密集场所未在明显位置设置疏散示意图，或者歌舞娱乐放映游艺场所及其包房内未设置声音或者视像警报的，由消防救援机构责令限期改正；逾期不改正的，按照下列规定处罚：
（一）建筑面积不足一千平方米的，处五千元以上二万元以下罚款；
（二）建筑面积超过一千平方米的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_376e2d9f083a_47 := inBand 500000 2000000
theorem rule_376e2d9f083a_47 (fen : Nat) :
    check_376e2d9f083a_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_376e2d9f083a_47 499999, check_376e2d9f083a_47 500000, check_376e2d9f083a_47 2000000, check_376e2d9f083a_47 2000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文
第四十八条　违反本办法第二十四条规定，储存可燃物资仓库未执行消防技术标准和管理规定的，由消防救援机构责令限期改正；逾期不改正的，按照下列规定处罚：
（一）建筑面积为一千平方米以上一万平方米以下的，处五千元以上二万元以下罚款；
（二）建筑面积超过一万平方米的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_376e2d9f083a_48 := inBand 500000 2000000
theorem rule_376e2d9f083a_48 (fen : Nat) :
    check_376e2d9f083a_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_376e2d9f083a_48 499999, check_376e2d9f083a_48 500000, check_376e2d9f083a_48 2000000, check_376e2d9f083a_48 2000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文
第四十九条　违反本办法第二十五条第三款规定，在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所停放电动自行车、电动摩托车或者为电动自行车、电动摩托车及其电池充电，或者携带电动自行车、电动摩托车及其电池进入电梯轿厢的，由消防救援机构责令立即改正；拒不改正的，对单位处一千元以上五千元以下罚款，对个人处五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_376e2d9f083a_49 := inBand 100000 500000
theorem rule_376e2d9f083a_49 (fen : Nat) :
    check_376e2d9f083a_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_376e2d9f083a_49 99999, check_376e2d9f083a_49 100000, check_376e2d9f083a_49 500000, check_376e2d9f083a_49 500001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文
第五十一条　本办法自2022年7月1日起施行。
施行日 · 「本办法自2022年7月1日起施行。」
-/
def check_376e2d9f083a_51 := reached 20220701
theorem rule_376e2d9f083a_51 (d : Nat) (h : check_376e2d9f083a_51 d) (later : Nat) (le : d ≤ later) :
    check_376e2d9f083a_51 later := reached_later h le
example : ¬ check_376e2d9f083a_51 20220630 ∧ check_376e2d9f083a_51 20220701 := by
  unfold check_376e2d9f083a_51 reached
  decide

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文
第十八条　矿山企业之间因矿产资源纠纷影响安全生产的，由矿山企业或其主管部门按隶属关系报告矿产资源管理部门，矿产资源管理部门在收到矿山企业或其主管部门书面报告之日起十五日内必须作出防止事故发生的处理决定。
日数余量 · 「十五日内」
-/
def check_0450a1482a92_18 := remaining .day 15
theorem rule_0450a1482a92_18 (used : Nat) :
    (∃ r : Int, check_0450a1482a92_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0450a1482a92_18 .day 14, check_0450a1482a92_18 .day 15, check_0450a1482a92_18 .day 16, check_0450a1482a92_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文
第二十二条　违反《[矿山安全法](javascript:go(1,151,0))》和本办法有关条款的，按下列规定处理：\
（一）有《[矿山安全法](javascript:go(1,151,0))》[第四十条](javascript:go(1,151,40))（一）至（五）项规定的行为的由安监部门责令改正，并对矿山企业处以五千元以上二万元以下的罚款，情节严重的提请县级以上人民政府决定责令其停产整顿，对主管人员和直接责任人员由其所在单位或者上级主管机关给予行政处分；\
（二）各级人民政府安全生产责任人和主管部门的负责人因对矿山安全工作失职而发生重大伤亡事故和造成严重经济损失的，由上一级安监部门提出处理意见，按干部管理权限报有关部门批准给予行政处分，构成犯罪的由司法机关追究其刑事责任，并将处理结果向社会公布；\
（三）无《矿山生产企业安全生产许可证》或《施工安全资格证》而擅自开采或施工的矿山企业或施工单位，由安监部门提请县级以上人民政府决定予以停产或停止施工，限期办理上述证件，并处以二千元以上五千元以下罚款；\
（四）作业场所的劳动条件达不到国家或省规定的劳动安全卫生标准，在接到《事故隐患整改通知书》后仍不改正的，由安监部门提请县级以上人民政府决定停产整顿或由有关部门吊销其《采矿许可证》和停止爆破物品供应，并对矿山企业处以五千元以上一万元以下罚款；\
（五）矿山企业发生责任事故，造成人员伤亡的，除按《[矿山安全法](javascript:go(1,151,0))》的有关规定追究事故责任人的责任外，按《[广东省安全生产条例](javascript:go(70,87962,0))》的有关规定对矿山企业进行处罚；\
（六）矿山建设工程、爆破工程的安全设施设计未经安监部门审查同意而施工的，由安监部门责令改正，并对建设单位处以二万元以下罚款；\
（七）矿山建设工程、爆破工程的安全设施未经安监部门验收或者验收不合格而擅自投产的，由安监部门会同管理矿山企业的主管部门责令停止生产，并由安监部门对建设单位处以五万元以上十万元以下罚款。\
违反本办法造成严重后果，构成犯罪的，由司法机关依法追究其刑事责任。\
上述各项罚款，属企业单位的，应在税后利润中开支，不得计入生产成本；属事业单位的，应在自有资金中开支；属当事者个人的，应在个人的工资中开支，不得由单位代缴。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_0450a1482a92_22 := inBand 500000 2000000
theorem rule_0450a1482a92_22 (fen : Nat) :
    check_0450a1482a92_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0450a1482a92_22 499999, check_0450a1482a92_22 500000, check_0450a1482a92_22 2000000, check_0450a1482a92_22 2000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第九条　计量标准器具（以下简称计量标准）的使用，必须具备下列条件：
（一）经计量检定合格；
（二）有正常工作所需的环境条件；
（三）有称职的保存、维护、使用人员；
（四）有完善的管理制度。
全部条件 · 「计量标准器具（以下简称计量标准）的使用，必须具备下列条件：」
-/
def check_ee598fe0c04e_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_ee598fe0c04e_9 (x1 x2 x3 x4 : Bool) :
    check_ee598fe0c04e_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_ee598fe0c04e_9, and_assoc]
example : (check_ee598fe0c04e_9 true true true true, check_ee598fe0c04e_9 true true true false, check_ee598fe0c04e_9 false true true true) =
    (true, false, false) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第十五条　任何单位和个人不得有下列行为：
（一）擅自改动、拆装强制检定计量器具；
（二）擅自开启、破坏检定封印或者防作弊装置；
（三）设计、销售、使用具有改变强制检定计量器具准确性功能的计算机软件，损害经营者或者消费者的利益；
（四）销售、使用擅自改动、拆装的强制检定计量器具；
（五）违反国家有关技术规范安装、使用强制检定计量器具。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_ee598fe0c04e_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ee598fe0c04e_15 (x1 x2 x3 x4 x5 : Bool) :
    check_ee598fe0c04e_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ee598fe0c04e_15, and_assoc]
example : (check_ee598fe0c04e_15 false false false false false, check_ee598fe0c04e_15 false false false false true, check_ee598fe0c04e_15 true false false false false) =
    (false, true, true) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第四十四条　实施计量监督检查或者查处计量违法行为需要抽取检验、检定样品的，应当按照国家和省的有关标准，在市场上或者企业待销产品中随机抽取，并填写抽样单。
所需检验、检定样品由被检查者无偿提供，但抽取样品的数量不得超过检验、检定的合理需要。
计量行政主管部门应当自抽取样品之日起五个工作日内委托计量技术机构检验、检定样品，计量技术机构应当按照约定的期限将检验、检定结果送计量行政主管部门，计量行政主管部门应当自接到检验、检定结果之日起五个工作日内将检验、检定结果书面告知被检查者。
工作日数余量 · 「自抽取样品之日起五个工作日内」
-/
def check_ee598fe0c04e_44 := remaining .workday 5
theorem rule_ee598fe0c04e_44 (used : Nat) :
    (∃ r : Int, check_ee598fe0c04e_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ee598fe0c04e_44 .workday 4, check_ee598fe0c04e_44 .workday 5, check_ee598fe0c04e_44 .workday 6, check_ee598fe0c04e_44 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第四十五条　被检查者对检验、检定结果有异议的，可以自接到检验、检定结果之日起十五日内，书面向抽取检验、检定样品的计量行政主管部门或者其上一级计量行政主管部门申请复检一次。
计量行政主管部门应当自接到复检申请之日起五个工作日内组织调查。具备复检条件的，应当另行指定计量技术机构对原样品或者备用样品进行复检，并做出复检结论；不具备复检条件的，应当作出不予受理复检申请的决定，并说明理由。
复检结论与原检验、检定结果不一致的，以复检结论为准，复检费用由原检验、检定机构承担；复检结论与原检验、检定结果一致的，复检费用由申请人承担。
日数余量 · 「自接到检验、检定结果之日起十五日内」
-/
def check_ee598fe0c04e_45 := remaining .day 15
theorem rule_ee598fe0c04e_45 (used : Nat) :
    (∃ r : Int, check_ee598fe0c04e_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ee598fe0c04e_45 .day 14, check_ee598fe0c04e_45 .day 15, check_ee598fe0c04e_45 .day 16, check_ee598fe0c04e_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第四十八条　任何单位和个人有权向计量行政主管部门举报或者投诉计量违法行为。
计量行政主管部门应当在接到举报或者投诉后五日内决定是否受理，并告知举报人或者投诉人；不予受理的，应当说明理由。
计量行政主管部门对决定受理的案件，应当及时组织调查，并将处理结果告知举报人或者投诉人，同时向社会公开。
日数余量 · 「五日内」
-/
def check_ee598fe0c04e_48 := remaining .day 5
theorem rule_ee598fe0c04e_48 (used : Nat) :
    (∃ r : Int, check_ee598fe0c04e_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_ee598fe0c04e_48 .day 4, check_ee598fe0c04e_48 .day 5, check_ee598fe0c04e_48 .day 6, check_ee598fe0c04e_48 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第五十一条　违反本办法第十四条第一款规定，未取得相应制造计量器具许可证而接受委托制造计量器具或者委托未取得相应制造计量器具许可证的企业制造计量器具的，由计量行政主管部门责令停止制造，没收违法制造计量器具，对委托双方分别并处一万元以上三万元以下罚款；有违法所得的，没收违法所得。
违反本办法第十四条第二款规定，未标注或者未按规定标注被委托方的许可证标志、编号及相关信息的，由计量行政主管部门对被委托方予以警告，并责令限期改正；逾期不改的，处一万元以上三万元以下罚款。
违反本办法第十四条第三款规定，委托双方未按规定报备委托合同的，由计量行政主管部门予以警告，并责令限期改正；逾期不改的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_ee598fe0c04e_51 := inBand 100000 300000
theorem rule_ee598fe0c04e_51 (fen : Nat) :
    check_ee598fe0c04e_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_ee598fe0c04e_51 99999, check_ee598fe0c04e_51 100000, check_ee598fe0c04e_51 300000, check_ee598fe0c04e_51 300001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第五十二条　违反本办法第十五条规定，有下列行为之一的，由计量行政主管部门没收计量器具和违法所得，并可以处一万元以上三万元以下罚款；违法所得超过三万元的，处违法所得一倍以上三倍以下罚款：
（一）擅自改动、拆装强制检定计量器具的；
（二）擅自开启、破坏检定封印或者防作弊装置的；
（三）设计、销售、使用具有改变强制检定计量器具准确性功能的计算机软件，损害经营者或者消费者利益的；
（四）销售、使用擅自改动、拆装的强制检定计量器具的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ee598fe0c04e_52 := inBand 1000000 3000000
theorem rule_ee598fe0c04e_52 (fen : Nat) :
    check_ee598fe0c04e_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ee598fe0c04e_52 999999, check_ee598fe0c04e_52 1000000, check_ee598fe0c04e_52 3000000, check_ee598fe0c04e_52 3000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第五十四条　违反本办法第十条、第十一条第二款、第十七条第一款、第二十条、第二十三条、第二十四条、第二十五条规定，有下列行为之一的，由计量行政主管部门处一万元以上三万元以下罚款；有违法所得的，没收违法所得。法律法规另有规定的，从其规定：
（一）未依法取得计量标准考核证书或者使用超过计量标准考核证书有效期限的计量标准开展计量检定、校准工作的；
（二）用于贸易结算的水表、电能表、燃气表、热量计等工作计量器具不依法申请首次强制检定或者使用期限届满不更换的；
（三）未经委托人同意转委托承接的计量校准业务的；
（四）伪造数据，出具虚假的计量检定、校准报告的；
（五）未经计量认证，擅自向社会出具检验检测公证数据、计量公正数据或者伪造数据，出具虚假报告的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ee598fe0c04e_54 := inBand 1000000 3000000
theorem rule_ee598fe0c04e_54 (fen : Nat) :
    check_ee598fe0c04e_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ee598fe0c04e_54 999999, check_ee598fe0c04e_54 1000000, check_ee598fe0c04e_54 3000000, check_ee598fe0c04e_54 3000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第五十五条　违反本办法第二十八条第一款、第二十九条、第三十一条规定，有下列行为之一的，计量行政主管部门可以处三千元以上一万元以下罚款；有违法所得的，没收违法所得：
（一）经营者不以计量器具指示的量值作为结算依据或者计量偏差超出国家或者本省规定范围的；
（二）市场、商场主办者未设置公平秤、公平尺等计量器具的；
（三）经营者利用计量器具压低农副产品、农业生产资料的等级或者伪造数据的。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_ee598fe0c04e_55 := inBand 300000 1000000
theorem rule_ee598fe0c04e_55 (fen : Nat) :
    check_ee598fe0c04e_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_ee598fe0c04e_55 299999, check_ee598fe0c04e_55 300000, check_ee598fe0c04e_55 1000000, check_ee598fe0c04e_55 1000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第五十七条　违反本办法第三十二条、第三十三条、第三十四条规定，有下列行为之一的，由计量行政主管部门没收违法所得及涉案的计量器具，并处一万元以上三万元以下罚款；违法所得超过三万元的，处违法所得一倍以上三倍以下罚款：
（一）加油站经营者使用不符合要求的计量器具加油或者不按要求维修燃油加油机的；
（二）眼镜制配经营者使用不符合要求的计量器具制配眼镜的；
（三）供水、供电、供气、供热（冷）经营者不按照用户、消费者使用的计量器具指示的量值进行结算，或者将户外管线或者其他设施的能源损耗和损失转嫁给用户、消费者的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ee598fe0c04e_57 := inBand 1000000 3000000
theorem rule_ee598fe0c04e_57 (fen : Nat) :
    check_ee598fe0c04e_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ee598fe0c04e_57 999999, check_ee598fe0c04e_57 1000000, check_ee598fe0c04e_57 3000000, check_ee598fe0c04e_57 3000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第五十八条　违反本办法第四十三条规定，擅自处理、转移被查封、扣押物品的，由计量行政主管部门处一万元以上三万元以下的罚款；被查封、扣押物品货值金额在三万元以上的，处货值金额一倍以上三倍以下罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_ee598fe0c04e_58 := inBand 1000000 3000000
theorem rule_ee598fe0c04e_58 (fen : Nat) :
    check_ee598fe0c04e_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ee598fe0c04e_58 999999, check_ee598fe0c04e_58 1000000, check_ee598fe0c04e_58 3000000, check_ee598fe0c04e_58 3000001) =
    (false, true, true, false) := by decide

/- 《广东省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a7e7c5b209bb
原文
第十一条　本办法自2018年6月1日起施行。
施行日 · 「本办法自2018年6月1日起施行。」
-/
def check_d806900a1916_11 := reached 20180601
theorem rule_d806900a1916_11 (d : Nat) (h : check_d806900a1916_11 d) (later : Nat) (le : d ≤ later) :
    check_d806900a1916_11 later := reached_later h le
example : ¬ check_d806900a1916_11 20180531 ∧ check_d806900a1916_11 20180601 := by
  unfold check_d806900a1916_11 reached
  decide

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文
第三十八条　本条例自2011年9月1日起施行。
施行日 · 「本条例自2011年9月1日起施行。」
-/
def check_7ac62ae1d96d_38 := reached 20110901
theorem rule_7ac62ae1d96d_38 (d : Nat) (h : check_7ac62ae1d96d_38 d) (later : Nat) (le : d ≤ later) :
    check_7ac62ae1d96d_38 later := reached_later h le
example : ¬ check_7ac62ae1d96d_38 20110831 ∧ check_7ac62ae1d96d_38 20110901 := by
  unfold check_7ac62ae1d96d_38 reached
  decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文
第八条　申请实验动物生产许可证的单位和个人，应当符合下列条件：
（一）有工商营业执照或者事业单位法人证书；
（二）实验动物种子来自国家实验动物种子中心或者国家认可的保种单位、种源单位，遗传背景清楚，质量符合国家标准；
（三）实验动物的生产环境及设施、笼器具、饲料、饮用水等符合国家标准和有关规定；
（四）具有保证正常生产实验动物所需要的专业技术人员和实验动物质量的检测能力；
（五）有健全的饲养、繁育等管理制度和相应的操作规程。
全部条件 · 「申请实验动物生产许可证的单位和个人，应当符合下列条件：」
-/
def check_ffc39548f648_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_ffc39548f648_8 (x1 x2 x3 x4 x5 : Bool) :
    check_ffc39548f648_8 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_ffc39548f648_8, and_assoc]
example : (check_ffc39548f648_8 true true true true true, check_ffc39548f648_8 true true true true false, check_ffc39548f648_8 false true true true true) =
    (true, false, false) := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文
第九条　申请实验动物使用许可证的单位和个人，应当符合下列条件：
（一）有工商营业执照或者事业单位法人证书；
（二）使用的实验动物及其相关产品应当来自有实验动物生产许可证的单位，质量符合国家标准；
（三）实验动物的饲料、垫料、笼器具、饮用水等符合国家标准和有关规定；
（四）有符合国家标准的动物实验环境设施；
（五）具有保证正常使用实验动物所需要的专业技术人员，以及动物实验设施环境质量的检测能力；
（六）有健全的实验室管理制度和相应的动物实验技术操作规程。
全部条件 · 「申请实验动物使用许可证的单位和个人，应当符合下列条件：」
-/
def check_ffc39548f648_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_ffc39548f648_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ffc39548f648_9 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_ffc39548f648_9, and_assoc]
example : (check_ffc39548f648_9 true true true true true true, check_ffc39548f648_9 true true true true true false, check_ffc39548f648_9 false true true true true true) =
    (true, false, false) := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文
第三十七条　对实验动物检测结果有异议的单位和个人，可以在收到检测报告之日起十五个工作日内向省实验动物监测机构提出复检。
工作日数余量 · 「十五个工作日内」
-/
def check_ffc39548f648_37 := remaining .workday 15
theorem rule_ffc39548f648_37 (used : Nat) :
    (∃ r : Int, check_ffc39548f648_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ffc39548f648_37 .workday 14, check_ffc39548f648_37 .workday 15, check_ffc39548f648_37 .workday 16, check_ffc39548f648_37 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文
第四十二条　任何单位和个人对违反本条例的行为有权向省人民政府科学技术主管部门举报或者投诉。
省人民政府科学技术主管部门应当在接到举报或者投诉之日起十五个工作日内决定是否受理，并告知举报人或者投诉人。
对决定受理的案件，省人民政府科学技术主管部门应当及时组织调查，并将处理结果告知举报人或者投诉人。
工作日数余量 · 「十五个工作日内」
-/
def check_ffc39548f648_42 := remaining .workday 15
theorem rule_ffc39548f648_42 (used : Nat) :
    (∃ r : Int, check_ffc39548f648_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ffc39548f648_42 .workday 14, check_ffc39548f648_42 .workday 15, check_ffc39548f648_42 .workday 16, check_ffc39548f648_42 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文
第四十三条　违反本条例第七条、第十二条规定，未取得实验动物的生产、使用许可证或者许可证已过期，擅自从事实验动物生产或者使用的，由省人民政府科学技术主管部门没收违法所得，并可以处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_ffc39548f648_43 := inBand 1000000 3000000
theorem rule_ffc39548f648_43 (fen : Nat) :
    check_ffc39548f648_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ffc39548f648_43 999999, check_ffc39548f648_43 1000000, check_ffc39548f648_43 3000000, check_ffc39548f648_43 3000001) =
    (false, true, true, false) := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文
第四十四条　违反本条例规定，有下列情形之一的，由省人民政府科学技术主管部门责令限期改正；逾期不改的，暂扣实验动物的生产、使用许可证，并处二千元以上一万元以下的罚款：
（一）实验动物的饲育室和实验室不分开设立的；
（二）对不同品种、品系、等级和不同实验目的的实验动物不分开饲养的；
（三）将不同品种、品系和等级的实验动物混装运输的；
（四）检测过程和检测数据的记录不完整、不准确的；
（五）销售不合格的实验动物或者使用不合格的动物实验场所的。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_ffc39548f648_44 := inBand 200000 1000000
theorem rule_ffc39548f648_44 (fen : Nat) :
    check_ffc39548f648_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ffc39548f648_44 199999, check_ffc39548f648_44 200000, check_ffc39548f648_44 1000000, check_ffc39548f648_44 1000001) =
    (false, true, true, false) := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文
第四十五条　违反本条例第二十四条规定，将使用后的实验动物流入消费市场的，由省人民政府科学技术主管部门责令改正，没收违法所得，并处一万元以上三万元以下的罚款；情节严重或者逾期不改的，吊销实验动物的生产、使用许可证。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_ffc39548f648_45 := inBand 1000000 3000000
theorem rule_ffc39548f648_45 (fen : Nat) :
    check_ffc39548f648_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ffc39548f648_45 999999, check_ffc39548f648_45 1000000, check_ffc39548f648_45 3000000, check_ffc39548f648_45 3000001) =
    (false, true, true, false) := by decide

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文
第四十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_b7f049e921a7_48 := reached 20250501
theorem rule_b7f049e921a7_48 (d : Nat) (h : check_b7f049e921a7_48 d) (later : Nat) (le : d ≤ later) :
    check_b7f049e921a7_48 later := reached_later h le
example : ¬ check_b7f049e921a7_48 20250430 ∧ check_b7f049e921a7_48 20250501 := by
  unfold check_b7f049e921a7_48 reached
  decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文
第五十八条　违反本条例第二十九条规定，影响岭南中药材生产的生态环境，对岭南中药材产地造成破坏的，由县级以上人民政府农业农村或者林业主管部门责令改正，恢复原状，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_9a527fc6e3f4_58 := inBand 5000000 10000000
theorem rule_9a527fc6e3f4_58 (fen : Nat) :
    check_9a527fc6e3f4_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9a527fc6e3f4_58 4999999, check_9a527fc6e3f4_58 5000000, check_9a527fc6e3f4_58 10000000, check_9a527fc6e3f4_58 10000001) =
    (false, true, true, false) := by decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文
第五十九条　违反本条例第三十条第一款规定，在优质岭南中药材生产基地及周边新建、改建、扩建影响岭南中药材生产的建设项目的，由县级以上人民政府相关部门依法责令改正，恢复原状，并处五千元以上三万元以下的罚款；情节严重的，处三万元以上五万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_9a527fc6e3f4_59 := inBand 500000 3000000
theorem rule_9a527fc6e3f4_59 (fen : Nat) :
    check_9a527fc6e3f4_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9a527fc6e3f4_59 499999, check_9a527fc6e3f4_59 500000, check_9a527fc6e3f4_59 3000000, check_9a527fc6e3f4_59 3000001) =
    (false, true, true, false) := by decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文
第六十一条　违反本条例第三十三条规定，使用国家禁用、淘汰的种植投入品，或者使用高毒、剧毒及高残留农药，或者滥用农药、抗生素、化肥、植物生长调节剂和除草剂的，由县级以上人民政府农业农村或者林业主管部门处五千元以上二万元以下的罚款；造成他人人身伤害、财产损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_9a527fc6e3f4_61 := inBand 500000 2000000
theorem rule_9a527fc6e3f4_61 (fen : Nat) :
    check_9a527fc6e3f4_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_9a527fc6e3f4_61 499999, check_9a527fc6e3f4_61 500000, check_9a527fc6e3f4_61 2000000, check_9a527fc6e3f4_61 2000001) =
    (false, true, true, false) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第九条　职工有下列情形之一的，应当认定为工伤：
（一）在工作时间和工作场所内，因工作原因受到事故伤害的；
（二）工作时间前后在工作场所内，从事与工作有关的预备性或者收尾性工作受到事故伤害的；
（三）在工作时间和工作场所内，因履行工作职责受到暴力等意外伤害的；
（四）患职业病的；
（五）因工外出期间，由于工作原因受到伤害或者发生事故下落不明的；
（六）在上下班途中，受到非本人主要责任的交通事故或者城市轨道交通、客运轮渡、火车事故伤害的；
（七）法律、行政法规规定应当认定为工伤的其他情形。
任一情形 · 「职工有下列情形之一的，应当认定为工伤：」
-/
def check_bc79c915c2e6_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_bc79c915c2e6_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_bc79c915c2e6_9 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_bc79c915c2e6_9, and_assoc]
example : (check_bc79c915c2e6_9 false false false false false false false, check_bc79c915c2e6_9 false false false false false false true, check_bc79c915c2e6_9 true false false false false false false) =
    (false, true, true) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第十二条　用人单位应当在职工发生事故伤害或者按照职业病防治法规定被诊断、鉴定为职业病后的第一个工作日，通知参加工伤保险所在地市、县（区）社会保险行政部门及社会保险经办机构，并自事故伤害发生之日或者按照职业病防治法规定被诊断、鉴定为职业病之日起三十日内，向参加工伤保险所在地市、县（区）社会保险行政部门提出工伤认定申请。遇有特殊情况，经报社会保险行政部门同意，申请时限可以适当延长。
用人单位未按照前款规定提出工伤认定申请的，该职工或者其近亲属、工会组织自事故伤害发生之日或者按照职业病防治法规定被诊断、鉴定为职业病之日起一年内，可以直接向用人单位参加工伤保险所在地市、县（区）社会保险行政部门提出工伤认定申请；未参加工伤保险的，向用人单位生产经营所在地市、县（区）社会保险行政部门提出工伤认定申请。
用人单位未在本条第一款规定的时限内提交工伤认定申请的，在提出工伤认定申请之前发生的符合本条例规定的工伤待遇等有关费用由用人单位承担。
日数余量 · 「自事故伤害发生之日或者按照职业病防治法规定被诊断、鉴定为职业病之日起三十日内」
-/
def check_bc79c915c2e6_12 := remaining .day 30
theorem rule_bc79c915c2e6_12 (used : Nat) :
    (∃ r : Int, check_bc79c915c2e6_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bc79c915c2e6_12 .day 29, check_bc79c915c2e6_12 .day 30, check_bc79c915c2e6_12 .day 31, check_bc79c915c2e6_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第十五条　社会保险行政部门应当自受理工伤认定申请之日起六十日内作出工伤认定的决定，并书面通知申请工伤认定的职工或者其近亲属以及该职工所在单位。
社会保险行政部门对受理的事实清楚、权利义务明确的工伤认定申请，应当自受理工伤认定申请之日起十五日内作出工伤认定的决定。
作出工伤认定决定需要以司法机关或者有关行政主管部门的结论为依据的，在司法机关或者有关行政主管部门尚未作出结论期间，作出工伤认定决定的时限中止。
社会保险行政部门工作人员与工伤认定申请人或者利害关系人有利害关系的，应当回避。
日数余量 · 「自受理工伤认定申请之日起六十日内」
-/
def check_bc79c915c2e6_15 := remaining .day 60
theorem rule_bc79c915c2e6_15 (used : Nat) :
    (∃ r : Int, check_bc79c915c2e6_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_bc79c915c2e6_15 .day 59, check_bc79c915c2e6_15 .day 60, check_bc79c915c2e6_15 .day 61, check_bc79c915c2e6_15 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第十九条　劳动能力鉴定委员会收到劳动能力鉴定申请后，应当从其建立的医疗卫生专家库中随机抽取三名或者五名相关专家组成专家组，由专家组提出鉴定意见。劳动能力鉴定委员会根据专家组的鉴定意见作出工伤职工劳动能力鉴定结论，必要时，可以委托具备资格的医疗机构协助进行有关的诊断。
劳动能力鉴定委员会应当自收到劳动能力鉴定申请书之日起六十日内作出劳动能力鉴定结论，必要时，作出劳动能力鉴定结论的期限可以延长三十日。劳动能力鉴定结论应当及时送达申请鉴定的单位和个人。
劳动能力鉴定工作应当客观、公正。劳动能力鉴定委员会组成人员或者参加鉴定的专家与当事人有利害关系的，应当回避。
医疗卫生专家库的设置办法及劳动能力鉴定工作程序由省劳动能力鉴定委员会另行制定。
日数余量 · 「自收到劳动能力鉴定申请书之日起六十日内」
-/
def check_bc79c915c2e6_19 := remaining .day 60
theorem rule_bc79c915c2e6_19 (used : Nat) :
    (∃ r : Int, check_bc79c915c2e6_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_bc79c915c2e6_19 .day 59, check_bc79c915c2e6_19 .day 60, check_bc79c915c2e6_19 .day 61, check_bc79c915c2e6_19 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第三十八条　工伤职工有下列情形之一的，停止享受工伤保险待遇：
（一）丧失享受待遇条件的；
（二）拒不接受劳动能力鉴定的；
（三）拒绝治疗的。
任一情形 · 「工伤职工有下列情形之一的，停止享受工伤保险待遇：」
-/
def check_bc79c915c2e6_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bc79c915c2e6_38 (x1 x2 x3 : Bool) :
    check_bc79c915c2e6_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bc79c915c2e6_38, and_assoc]
example : (check_bc79c915c2e6_38 false false false, check_bc79c915c2e6_38 false false true, check_bc79c915c2e6_38 true false false) =
    (false, true, true) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第五十三条　有下列情形之一的，有关单位或者个人可以依法申请行政复议，也可以依法向人民法院提起诉讼：
（一）申请工伤认定的职工或者其近亲属、该职工所在单位对工伤认定申请不予受理的决定不服的；
（二）申请工伤认定的职工或者其近亲属、该职工所在单位对工伤认定结论不服的；
（三）用人单位对社会保险经办机构确定的单位缴费费率不服的；
（四）签订服务协议的医疗机构、康复机构、辅助器具配置机构认为社会保险经办机构未履行有关协议或者规定的；
（五）工伤职工或者其近亲属对社会保险经办机构核定的工伤保险待遇有异议的。
任一情形 · 「有下列情形之一的，有关单位或者个人可以依法申请行政复议，也可以依法向人民法院提起诉讼：」
-/
def check_bc79c915c2e6_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bc79c915c2e6_53 (x1 x2 x3 x4 x5 : Bool) :
    check_bc79c915c2e6_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bc79c915c2e6_53, and_assoc]
example : (check_bc79c915c2e6_53 false false false false false, check_bc79c915c2e6_53 false false false false true, check_bc79c915c2e6_53 true false false false false) =
    (false, true, true) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第五十八条　用人单位未按照本条例第十四条第一款规定提供证据，或者提供虚假资料的，由社会保险行政部门对其处以二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_bc79c915c2e6_58 := inBand 200000 2000000
theorem rule_bc79c915c2e6_58 (fen : Nat) :
    check_bc79c915c2e6_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_bc79c915c2e6_58 199999, check_bc79c915c2e6_58 200000, check_bc79c915c2e6_58 2000000, check_bc79c915c2e6_58 2000001) =
    (false, true, true, false) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第六十一条　从事劳动能力鉴定的组织或者个人有下列情形之一的，由社会保险行政部门责令改正，处二千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）提供虚假鉴定意见的；
（二）提供虚假诊断证明的；
（三）收受当事人财物的。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_bc79c915c2e6_61 := inBand 200000 1000000
theorem rule_bc79c915c2e6_61 (fen : Nat) :
    check_bc79c915c2e6_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_bc79c915c2e6_61 199999, check_bc79c915c2e6_61 200000, check_bc79c915c2e6_61 1000000, check_bc79c915c2e6_61 1000001) =
    (false, true, true, false) := by decide

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文
第三十八条　违反本条例规定，采取不正当手段取得省传统工艺美术品种和技艺、省工艺美术珍品证书的，由工艺美术主管部门对组织处三万元以上十万元以下的罚款，对个人处一万元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任。
违反本条例规定，采取不正当手段取得省工艺美术大师称号的，由工艺美术主管部门处一万元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_b2616f76cfd7_38 := inBand 3000000 10000000
theorem rule_b2616f76cfd7_38 (fen : Nat) :
    check_b2616f76cfd7_38 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_b2616f76cfd7_38 2999999, check_b2616f76cfd7_38 3000000, check_b2616f76cfd7_38 10000000, check_b2616f76cfd7_38 10000001) =
    (false, true, true, false) := by decide

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文
第三十九条　违反本条例第二十条第一款规定，冒用工艺美术大师署名、个人标识的，依照著作、商标等相关法律规定处罚；冒用工艺美术大师称号的，由工艺美术主管部门责令改正，处一万元以上三万元以下的罚款。
违反本条例第二十条第二款规定，工艺美术大师在没有参加创作的作品上署名、使用个人标识或者称号的，由工艺美术主管部门或者法律法规规定的部门责令改正，构成侵权的依法承担民事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_b2616f76cfd7_39 := inBand 1000000 3000000
theorem rule_b2616f76cfd7_39 (fen : Nat) :
    check_b2616f76cfd7_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b2616f76cfd7_39 999999, check_b2616f76cfd7_39 1000000, check_b2616f76cfd7_39 3000000, check_b2616f76cfd7_39 3000001) =
    (false, true, true, false) := by decide

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文
第四十五条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_b2616f76cfd7_45 := reached 20210701
theorem rule_b2616f76cfd7_45 (d : Nat) (h : check_b2616f76cfd7_45 d) (later : Nat) (le : d ≤ later) :
    check_b2616f76cfd7_45 later := reached_later h le
example : ¬ check_b2616f76cfd7_45 20210630 ∧ check_b2616f76cfd7_45 20210701 := by
  unfold check_b2616f76cfd7_45 reached
  decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文
第四十七条　用人单位有下列情形之一的，劳动者有权向人力资源社会保障部门举报投诉：
（一）拖欠或者克扣劳动者工资的；
（二）支付劳动者工资低于当地最低工资标准的；
（三）拒不支付或者不按规定支付劳动者加班或者延长工作时间工资的；
（四）其他侵害劳动者合法工资报酬权益的行为。
任一情形 · 「用人单位有下列情形之一的，劳动者有权向人力资源社会保障部门举报投诉：」
-/
def check_f9550d03b971_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f9550d03b971_47 (x1 x2 x3 x4 : Bool) :
    check_f9550d03b971_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f9550d03b971_47, and_assoc]
example : (check_f9550d03b971_47 false false false false, check_f9550d03b971_47 false false false true, check_f9550d03b971_47 true false false false) =
    (false, true, true) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文
第五十四条　用人单位有下列情形之一的，由县级以上人力资源社会保障部门责令限期改正；逾期未改正的，可以对用人单位处以五千元以上一万元以下的罚款，并可以对其法定代表人处以一千元以上五千元以下的罚款：
（一）未依法制定工资支付制度并告知本单位全体劳动者的；
（二）未以货币形式支付劳动者工资的；
（三）未在终止或者解除劳动关系当日结清并一次性支付劳动者工资的；
（四）未如实编制工资支付台账的；
（五）未向劳动者本人提供其工资清单的。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_f9550d03b971_54 := inBand 500000 1000000
theorem rule_f9550d03b971_54 (fen : Nat) :
    check_f9550d03b971_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f9550d03b971_54 499999, check_f9550d03b971_54 500000, check_f9550d03b971_54 1000000, check_f9550d03b971_54 1000001) =
    (false, true, true, false) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文
第五十七条　用人单位有下列行为之一的，由人力资源社会保障部门视情节轻重，处以二千元以上二万元以下的罚款：
（一）拒绝、阻碍劳动保障行政执法人员依法执行公务的；
（二）不按照人力资源社会保障部门的要求报送书面材料、隐瞒事实真相、出具伪证或者隐匿、毁灭证据的；
（三）经人力资源社会保障部门责令改正拒不改正，或者拒不履行人力资源社会保障部门的行政处理决定的。
任一情形 · 「用人单位有下列行为之一的，由人力资源社会保障部门视情节轻重，处以二千元以上二万元以下的罚款：」
-/
def check_f9550d03b971_57 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f9550d03b971_57 (x1 x2 x3 : Bool) :
    check_f9550d03b971_57 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f9550d03b971_57, and_assoc]
example : (check_f9550d03b971_57 false false false, check_f9550d03b971_57 false false true, check_f9550d03b971_57 true false false) =
    (false, true, true) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文
第五十八条　对采取逃匿等方式拖欠工资，致使劳动者难以追偿其工资而引发严重影响公共秩序事件的用人单位的法定代表人或者经营者，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
因用人单位拖欠、克扣工资而引发严重影响公共秩序事件的，用人单位法定代表人或者主要经营者应当在二十四小时内到现场协助人力资源社会保障部门处理事件；未到现场的，由人力资源社会保障部门处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f9550d03b971_58 := inBand 1000000 5000000
theorem rule_f9550d03b971_58 (fen : Nat) :
    check_f9550d03b971_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f9550d03b971_58 999999, check_f9550d03b971_58 1000000, check_f9550d03b971_58 5000000, check_f9550d03b971_58 5000001) =
    (false, true, true, false) := by decide

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文
第二十三条　省人民政府监管部门应当组织制定统一的监管信息数据归集标准。
县级以上人民政府应当按照全省统一的数据归集标准，依托各级政务大数据中心归集监管信息。
监管部门应当在市场监管信息产生、更新之日起二十个工作日内，将市场主体的商事登记、行政许可、备案、行政检查、行政处罚、行政强制、表彰奖励等监管信息通过政务信息共享平台进行共享，并对所提供信息的真实性负责。
工作日数余量 · 「二十个工作日内」
-/
def check_4dc9ee201108_23 := remaining .workday 20
theorem rule_4dc9ee201108_23 (used : Nat) :
    (∃ r : Int, check_4dc9ee201108_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_4dc9ee201108_23 .workday 19, check_4dc9ee201108_23 .workday 20, check_4dc9ee201108_23 .workday 21, check_4dc9ee201108_23 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文
第四十二条　监管部门在履行监管职责过程中，需要其他监管部门协助的，应当以书面形式提出。其他监管部门应当在收到书面函件之日起十五个工作日内予以协助并完成相关工作。需要延期完成或者无法协助的，应当在期限届满前告知提出协助请求的监管部门。
工作日数余量 · 「十五个工作日内」
-/
def check_4dc9ee201108_42 := remaining .workday 15
theorem rule_4dc9ee201108_42 (used : Nat) :
    (∃ r : Int, check_4dc9ee201108_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_4dc9ee201108_42 .workday 14, check_4dc9ee201108_42 .workday 15, check_4dc9ee201108_42 .workday 16, check_4dc9ee201108_42 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文
第七十一条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_4dc9ee201108_71 := reached 20211201
theorem rule_4dc9ee201108_71 (d : Nat) (h : check_4dc9ee201108_71 d) (later : Nat) (le : d ≤ later) :
    check_4dc9ee201108_71 later := reached_later h le
example : ¬ check_4dc9ee201108_71 20211130 ∧ check_4dc9ee201108_71 20211201 := by
  unfold check_4dc9ee201108_71 reached
  decide

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文
第二十一条　违反本条例第十条第二款、第十一条第一款第一项、第十四条、第十七条第二款规定，相关单位未建立管理台账或者生产台账的，由县级以上人民政府建筑垃圾主管部门责令限期改正；逾期不改正的，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_c9fd52e585b6_21 := inBand 2000000 20000000
theorem rule_c9fd52e585b6_21 (fen : Nat) :
    check_c9fd52e585b6_21 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_c9fd52e585b6_21 1999999, check_c9fd52e585b6_21 2000000, check_c9fd52e585b6_21 20000000, check_c9fd52e585b6_21 20000001) =
    (false, true, true, false) := by decide

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文
第二十三条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_c9fd52e585b6_23 := reached 20230301
theorem rule_c9fd52e585b6_23 (d : Nat) (h : check_c9fd52e585b6_23 d) (later : Nat) (le : d ≤ later) :
    check_c9fd52e585b6_23 later := reached_later h le
example : ¬ check_c9fd52e585b6_23 20230228 ∧ check_c9fd52e585b6_23 20230301 := by
  unfold check_c9fd52e585b6_23 reached
  decide

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文
第九条　建设工程勘察、设计单位不得有下列行为：
（一）超越资质等级许可范围承揽业务；
（二）伪造、买卖、出租或者以其他形式转让证书或者图章；
（三）以其他建设工程勘察、设计单位的名义承揽业务；
（四）允许其他单位或者个人以本单位名义从事勘察、设计活动；
（五）将所承揽的建设工程勘察、设计转包或者违法分包；
（六）选用国家明令禁止或者不符合质量标准的材料、构配件、设备，或者指定材料、构配件、设备的品牌、生产厂、供应商；
（七）违反合同擅自拖延勘察、设计周期；
（八）扣押注册执业人员的注册证书、执业印章等法定执业凭证。
禁止行为 · 「建设工程勘察、设计单位不得有下列行为：」
-/
def check_7dc95508f848_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7dc95508f848_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7dc95508f848_9 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7dc95508f848_9, and_assoc]
example : (check_7dc95508f848_9 false false false false false false false false, check_7dc95508f848_9 false false false false false false false true, check_7dc95508f848_9 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文
第十一条　施工图审查单位不得有下列行为：
（一）超越业务范围从事施工图设计文件审查；
（二）由不具备专业技术要求的人员进行审查；
（三）未按照规定的审查内容进行审查；
（四）未按照规定在审查合格书和施工图设计文件上签字盖章；
（五）出具虚假审查合格书。
禁止行为 · 「施工图审查单位不得有下列行为：」
-/
def check_7dc95508f848_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7dc95508f848_11 (x1 x2 x3 x4 x5 : Bool) :
    check_7dc95508f848_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7dc95508f848_11, and_assoc]
example : (check_7dc95508f848_11 false false false false false, check_7dc95508f848_11 false false false false true, check_7dc95508f848_11 true false false false false) =
    (false, true, true) := by decide

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文
第二十八条　建设工程勘察、设计单位违反本条例第九条第（一）、（三）、（四）项规定的，责令停止违法行为，处合同约定的勘察费、设计费一倍以上二倍以下罚款，有违法所得的，予以没收；可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书。
建设工程勘察、设计单位违反本条例第九条第（五）项规定的，责令改正，没收违法所得，处合同约定的勘察费、设计费百分之二十五以上百分之五十以下罚款；可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书。
建设工程勘察、设计单位未按照工程建设强制性标准进行勘察、设计，或者违反本条例第九条第（六）项规定的，处十万元以上三十万元以下罚款；造成工程质量事故的，责令停业整顿，降低资质等级；情节严重的，吊销资质证书。
建设工程勘察、设计单位违反本条例第九条规定，给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_7dc95508f848_28 := inBand 10000000 30000000
theorem rule_7dc95508f848_28 (fen : Nat) :
    check_7dc95508f848_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_7dc95508f848_28 9999999, check_7dc95508f848_28 10000000, check_7dc95508f848_28 30000000, check_7dc95508f848_28 30000001) =
    (false, true, true, false) := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文
第四十六条　有违反本条例第八条第二项、第三项、第四项、第五项，第九条第二项、第三项、第五项，第十条第一项、第二项、第六项、第八项，第十一条第一项、第二项、第六项、第七项、第八项，第十二条第一项、第四项、第六项，第十四条第一项、第二项、第四项、第五项、第六项，第十九条第二款规定行为之一的，责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_fd2496bc8ea2_46 := inBand 1000000 3000000
theorem rule_fd2496bc8ea2_46 (fen : Nat) :
    check_fd2496bc8ea2_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fd2496bc8ea2_46 999999, check_fd2496bc8ea2_46 1000000, check_fd2496bc8ea2_46 3000000, check_fd2496bc8ea2_46 3000001) =
    (false, true, true, false) := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文
第四十八条　违反本条例第十四条第三项规定，使用未经检验、检验不合格的原材料，或者供应未经检验、检验不合格的商品混凝土、混凝土预制构件的，处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_fd2496bc8ea2_48 := inBand 10000000 20000000
theorem rule_fd2496bc8ea2_48 (fen : Nat) :
    check_fd2496bc8ea2_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_fd2496bc8ea2_48 9999999, check_fd2496bc8ea2_48 10000000, check_fd2496bc8ea2_48 20000000, check_fd2496bc8ea2_48 20000001) =
    (false, true, true, false) := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文
第四十九条　违反本条例规定，有下列行为之一的，责令改正，处二十万元以上五十万元以下罚款：
（一）违反第七条第一项，采购不合格的商品混凝土、混凝土预制构件的；
（二）违反第十八条，施工图设计文件未经审查或者审查不合格，擅自施工的。
任一情形 · 「违反本条例规定，有下列行为之一的，责令改正，处二十万元以上五十万元以下罚款：」
-/
def check_fd2496bc8ea2_49 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_fd2496bc8ea2_49 (x1 x2 : Bool) :
    check_fd2496bc8ea2_49 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_fd2496bc8ea2_49]
example : (check_fd2496bc8ea2_49 false false, check_fd2496bc8ea2_49 false true, check_fd2496bc8ea2_49 true false) =
    (false, true, true) := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文
第五十四条　工程质量违法行为构成犯罪的，依法追究刑事责任。
住房城乡建设、交通运输、水行政等主管部门依法查处工程质量案件，发现违法行为涉嫌犯罪的，应当在七日内移送公安机关或者其他有权机关查处。移送案件时，应当将调查材料和查封扣押财物一并移送，不得将涉案人员和财物分开处理。
接到移送的案件后，公安机关或者其他有权机关应当在案件移送书的回执上签字，决定立案的，应当将立案决定书面告知移送部门；不予立案的，应当将理由书面告知移送部门。
公安机关或者其他有权机关查处工程质量违法犯罪行为，发现依法不需要追究刑事责任或者免予刑事处罚，但应当给予行政处罚的，应当及时将案件移送有关行政机关。
日数余量 · 「七日内」
-/
def check_fd2496bc8ea2_54 := remaining .day 7
theorem rule_fd2496bc8ea2_54 (used : Nat) :
    (∃ r : Int, check_fd2496bc8ea2_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_fd2496bc8ea2_54 .day 6, check_fd2496bc8ea2_54 .day 7, check_fd2496bc8ea2_54 .day 8, check_fd2496bc8ea2_54 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文
第三十条　本规定自2026年5月1日起施行。
施行日 · 「本规定自2026年5月1日起施行。」
-/
def check_6d95c28e5955_30 := reached 20260501
theorem rule_6d95c28e5955_30 (d : Nat) (h : check_6d95c28e5955_30 d) (later : Nat) (le : d ≤ later) :
    check_6d95c28e5955_30 later := reached_later h le
example : ¬ check_6d95c28e5955_30 20260430 ∧ check_6d95c28e5955_30 20260501 := by
  unfold check_6d95c28e5955_30 reached
  decide

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文
第三十七条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_2965f1952397_37 := reached 20210101
theorem rule_2965f1952397_37 (d : Nat) (h : check_2965f1952397_37 d) (later : Nat) (le : d ≤ later) :
    check_2965f1952397_37 later := reached_later h le
example : ¬ check_2965f1952397_37 20201231 ∧ check_2965f1952397_37 20210101 := by
  unfold check_2965f1952397_37 reached
  decide

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文
第二十八条　有下列情形之一的，快递经营企业应当停止快递业务经营，邮政管理机构应当依法注销其快递业务经营许可并向社会公告：
（一）快递业务经营许可有效期届满未延续的；
（二）企业法人资格依法终止的；
（三）快递业务经营许可被依法撤销、撤回，或者快递业务经营许可证依法被吊销的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，快递经营企业应当停止快递业务经营，邮政管理机构应当依法注销其快递业务经营许可并向社会公告：」
-/
def check_cddbaa8c4725_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cddbaa8c4725_28 (x1 x2 x3 x4 : Bool) :
    check_cddbaa8c4725_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cddbaa8c4725_28, and_assoc]
example : (check_cddbaa8c4725_28 false false false false, check_cddbaa8c4725_28 false false false true, check_cddbaa8c4725_28 true false false false) =
    (false, true, true) := by decide

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文
第十九条　因抢险救灾、灾后重建、应急工程等特殊情况需要，县级以上人民政府可以统筹设置符合安全要求的加油装置临时供应成品油，并在特殊情况消失之日起十日内组织拆除加油装置。
日数余量 · 「十日内」
-/
def check_c1cb9277218b_19 := remaining .day 10
theorem rule_c1cb9277218b_19 (used : Nat) :
    (∃ r : Int, check_c1cb9277218b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c1cb9277218b_19 .day 9, check_c1cb9277218b_19 .day 10, check_c1cb9277218b_19 .day 11, check_c1cb9277218b_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文
第二十二条　成品油批发、仓储和零售经营企业不得经营无合法来源、不符合产品质量标准的成品油。
成品油批发、仓储经营企业不得对外采用直接加注的方式向机动车船、非道路移动机械提供成品油。
成品油零售经营企业不得有下列行为：
（一）涂改、倒卖、出租、出借成品油零售经营批准证书，或者以其他形式非法转让成品油零售经营批准证书；
（二）超越成品油零售经营许可范围进行活动；
（三）掺杂掺假、以假充真、以次充好；
（四）使用不合格计量器具或者破坏计量器具准确度和伪造数据；
（五）强制搭售商品或者服务；
（六）擅自停业或者歇业；
（七）法律、法规、规章规定的其他违法行为。
禁止行为 · 「成品油零售经营企业不得有下列行为：」
-/
def check_c1cb9277218b_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c1cb9277218b_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c1cb9277218b_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c1cb9277218b_22, and_assoc]
example : (check_c1cb9277218b_22 false false false false false false false, check_c1cb9277218b_22 false false false false false false true, check_c1cb9277218b_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文
第二十八条　违反本条例第十三条第二款规定，未取得成品油零售经营许可从事成品油零售经营的，由县级以上人民政府成品油流通主管部门责令停止经营活动，没收违法经营的成品油及违法所得，并处十万元以上二十万元以下罚款。
有下列情形之一的，按照前款规定处理：
（一）违反本条例第二十条第一款规定，企业利用自用的加油装置对外提供加油服务；
（二）违反本条例第二十二条第二款规定，成品油批发、仓储经营企业对外采用直接加注的方式向机动车船、非道路移动机械提供成品油。
任一情形 · 「有下列情形之一的，按照前款规定处理：」
-/
def check_c1cb9277218b_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c1cb9277218b_28 (x1 x2 : Bool) :
    check_c1cb9277218b_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c1cb9277218b_28]
example : (check_c1cb9277218b_28 false false, check_c1cb9277218b_28 false true, check_c1cb9277218b_28 true false) =
    (false, true, true) := by decide

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文
第三十三条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_c1cb9277218b_33 := reached 20241201
theorem rule_c1cb9277218b_33 (d : Nat) (h : check_c1cb9277218b_33 d) (later : Nat) (le : d ≤ later) :
    check_c1cb9277218b_33 later := reached_later h le
example : ¬ check_c1cb9277218b_33 20241130 ∧ check_c1cb9277218b_33 20241201 := by
  unfold check_c1cb9277218b_33 reached
  decide

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文
第十四条　土地使用权的转让和建筑物、构筑物及其附属设施连同其土地使用权的一并转让，应在双方签订转让合同之日起三十日内，向县以上不动产登记机构申请办理不动产转移登记。
日数余量 · 「三十日内」
-/
def check_b412aa7e86aa_14 := remaining .day 30
theorem rule_b412aa7e86aa_14 (used : Nat) :
    (∃ r : Int, check_b412aa7e86aa_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b412aa7e86aa_14 .day 29, check_b412aa7e86aa_14 .day 30, check_b412aa7e86aa_14 .day 31, check_b412aa7e86aa_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文
第十八条　预售房屋必须具备下列条件：
（一）已取得开发资质证书、营业执照、建设工程规划许可证、使用土地的批准文件；
（二）已在当地注册的银行开立代收房屋预售款的帐户；
（三）已签订房屋建筑合同；
（四）除缴足地价款外投入该房屋建设的资金已达投资总额的20％以上，或者该房屋建设项目的基础工程已经完成；
（五）法律、法规规定的其他条件。
全部条件 · 「预售房屋必须具备下列条件：」
-/
def check_b412aa7e86aa_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_b412aa7e86aa_18 (x1 x2 x3 x4 x5 : Bool) :
    check_b412aa7e86aa_18 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_b412aa7e86aa_18, and_assoc]
example : (check_b412aa7e86aa_18 true true true true true, check_b412aa7e86aa_18 true true true true false, check_b412aa7e86aa_18 false true true true true) =
    (true, false, false) := by decide

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文
第十九条　预售房屋时，买卖双方须订立预购合同，并在订立预购合同之日起三十日内，持预购合同到县以上房地产管理部门办理预购登记。
预购合同应包括房屋的位置、地点、配套设施、装修标准、售价、竣工交付使用时间等内容。
预购的房屋在未竣工并取得房屋所有权证之前，不得转让。法律、法规另有规定的从其规定。
日数余量 · 「三十日内」
-/
def check_b412aa7e86aa_19 := remaining .day 30
theorem rule_b412aa7e86aa_19 (used : Nat) :
    (∃ r : Int, check_b412aa7e86aa_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b412aa7e86aa_19 .day 29, check_b412aa7e86aa_19 .day 30, check_b412aa7e86aa_19 .day 31, check_b412aa7e86aa_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文
第八条　设立房地产评估机构必须符合下列条件：
（一）有自己的名称、组织机构和章程；
（二）合伙形式的评估机构，应当有两名以上评估师；公司形式的评估机构，应当有八名以上评估师；
（三）有固定服务场所；
（四）法律、法规规定的其他条件。
全部条件 · 「设立房地产评估机构必须符合下列条件：」
-/
def check_975a2db0da3d_8 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_975a2db0da3d_8 (x1 x2 x3 x4 : Bool) :
    check_975a2db0da3d_8 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_975a2db0da3d_8, and_assoc]
example : (check_975a2db0da3d_8 true true true true, check_975a2db0da3d_8 true true true false, check_975a2db0da3d_8 false true true true) =
    (true, false, false) := by decide

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文
第三十七条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_eeaad685b987_37 := reached 20240701
theorem rule_eeaad685b987_37 (d : Nat) (h : check_eeaad685b987_37 d) (later : Nat) (le : d ≤ later) :
    check_eeaad685b987_37 later := reached_later h le
example : ¬ check_eeaad685b987_37 20240630 ∧ check_eeaad685b987_37 20240701 := by
  unfold check_eeaad685b987_37 reached
  decide

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文
第三十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_dfc53b17879f_34 := reached 20240101
theorem rule_dfc53b17879f_34 (d : Nat) (h : check_dfc53b17879f_34 d) (later : Nat) (le : d ≤ later) :
    check_dfc53b17879f_34 later := reached_later h le
example : ¬ check_dfc53b17879f_34 20231231 ∧ check_dfc53b17879f_34 20240101 := by
  unfold check_dfc53b17879f_34 reached
  decide

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文
第七十二条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_d52d99da2583_72 := reached 20210901
theorem rule_d52d99da2583_72 (d : Nat) (h : check_d52d99da2583_72 d) (later : Nat) (le : d ≤ later) :
    check_d52d99da2583_72 later := reached_later h le
example : ¬ check_d52d99da2583_72 20210831 ∧ check_d52d99da2583_72 20210901 := by
  unfold check_d52d99da2583_72 reached
  decide

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文
第十五条　各级文化行政主管部门应当建立所辖地区的文化设施管理档案，并向公众公布文化设施名录。
公共文化设施管理单位应当在设施正式投入使用之日起三十日内将设施的名称、地址、规模、服务和经营项目等报所在地文化行政主管部门备案。
日数余量 · 「三十日内」
-/
def check_296539ecca20_15 := remaining .day 30
theorem rule_296539ecca20_15 (used : Nat) :
    (∃ r : Int, check_296539ecca20_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_296539ecca20_15 .day 29, check_296539ecca20_15 .day 30, check_296539ecca20_15 .day 31, check_296539ecca20_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文
第四十八条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_74e9b18dd9da_48 := reached 20210901
theorem rule_74e9b18dd9da_48 (d : Nat) (h : check_74e9b18dd9da_48 d) (later : Nat) (le : d ≤ later) :
    check_74e9b18dd9da_48 later := reached_later h le
example : ¬ check_74e9b18dd9da_48 20210831 ∧ check_74e9b18dd9da_48 20210901 := by
  unfold check_74e9b18dd9da_48 reached
  decide

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文
第二十条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_dcaef41681b2_20 := reached 20250501
theorem rule_dcaef41681b2_20 (d : Nat) (h : check_dcaef41681b2_20 d) (later : Nat) (le : d ≤ later) :
    check_dcaef41681b2_20 later := reached_later h le
example : ¬ check_dcaef41681b2_20 20250430 ∧ check_dcaef41681b2_20 20250501 := by
  unfold check_dcaef41681b2_20 reached
  decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第十条　旅游者在旅游活动中不得有下列行为：
（一）损害当地居民、旅游经营者和旅游从业人员的合法权益或者干扰他人的旅游活动；
（二）扰乱公共汽车、火车、船舶、航空器或者其他公共交通工具上的秩序；
（三）破坏公共环境卫生、公共设施，以刻划、涂污等方式损坏旅游地文物古迹；
（四）参观或者参与违反我国法律、法规和社会公德的项目或者活动；
（五）法律、法规规定的其他严重扰乱旅游秩序的行为。
禁止行为 · 「旅游者在旅游活动中不得有下列行为：」
-/
def check_42272f657f0e_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_42272f657f0e_10 (x1 x2 x3 x4 x5 : Bool) :
    check_42272f657f0e_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_42272f657f0e_10, and_assoc]
example : (check_42272f657f0e_10 false false false false false, check_42272f657f0e_10 false false false false true, check_42272f657f0e_10 true false false false false) =
    (false, true, true) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第十三条　旅游经营者在旅游经营活动中，不得有下列行为：
（一）不执行政府定价、政府指导价相关规定或者不履行价格承诺；
（二）诱骗、强迫或者变相强迫旅游者购买商品、接受服务；
（三）给予或者收受贿赂；
（四）泄露、公开和非法使用旅游者个人信息；
（五）法律、法规禁止的其他行为。
禁止行为 · 「旅游经营者在旅游经营活动中，不得有下列行为：」
-/
def check_42272f657f0e_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_42272f657f0e_13 (x1 x2 x3 x4 x5 : Bool) :
    check_42272f657f0e_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_42272f657f0e_13, and_assoc]
example : (check_42272f657f0e_13 false false false false false, check_42272f657f0e_13 false false false false true, check_42272f657f0e_13 true false false false false) =
    (false, true, true) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第十六条　旅游从业人员从事旅游业务，不得有下列行为：
（一）向旅游者索取小费；
（二）拒绝履行旅游合同；
（三）强行滞留旅游团队或者在旅途中甩团、甩客；
（四）诱骗或者以殴打、弃置、恐吓、辱骂、限制活动自由等方式，强迫或者变相强迫旅游者购买旅游商品或者服务；
（五）未经旅游者同意公开其信息；
（六）法律、法规禁止的其他行为。
禁止行为 · 「旅游从业人员从事旅游业务，不得有下列行为：」
-/
def check_42272f657f0e_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_42272f657f0e_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_42272f657f0e_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_42272f657f0e_16, and_assoc]
example : (check_42272f657f0e_16 false false false false false false, check_42272f657f0e_16 false false false false false true, check_42272f657f0e_16 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第十八条　旅行社组织旅游活动，应当保障旅游服务质量，维护旅游者的合法权益，不得有下列行为：
（一）以零负团费和其他不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣等不正当利益；
（二）向不合格的供应商订购产品和服务；
（三）发布虚假旅游服务信息，误导旅游者；
（四）进行虚假广告、合同欺诈以及未经旅游者书面同意转团、拼团或者擅自变更行程；
（五）未经旅游者书面同意安排购物，或者通过对旅游者实施人身威胁、恐吓等行为强迫或者变相强迫旅游者购物、接受服务；
（六）与购物场所经营者串通，安排的购物场所销售商品掺杂、掺假，以假充真、以次充好，以不合格产品冒充合格产品；
（七）未经旅游者书面同意，安排另行付费项目；
（八）法律、法规禁止的其他行为。
禁止行为 · 「旅行社组织旅游活动，应当保障旅游服务质量，维护旅游者的合法权益，不得有下列行为：」
-/
def check_42272f657f0e_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_42272f657f0e_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_42272f657f0e_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_42272f657f0e_18, and_assoc]
example : (check_42272f657f0e_18 false false false false false false false false, check_42272f657f0e_18 false false false false false false false true, check_42272f657f0e_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第二十条　利用公共资源建设的景区应当明示优惠政策，按照国家的规定对残疾人、老年人、未成年人、现役军人、教师、高校学生以及其他符合条件的旅游者实行门票减免。
在景区内从事商品销售等服务活动的商品销售者或者其他服务经营者，应当依法取得相应资质，诚信经营、公平交易，服从景区管理，不得有下列行为：
（一）强迫或者变相强迫旅游者购物消费；
（二）与旅行社或者旅游从业人员串通，以停车费、茶水费、人头费等形式对旅行社或者旅游从业人员给予贿赂，安排旅游团队购物或者兜售商品；
（三）以烧香、解签等为名诱骗、胁迫旅游者消费；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在景区内从事商品销售等服务活动的商品销售者或者其他服务经营者，应当依法取得相应资质，诚信经营、公平交易，服从景区管理，不得有下列行为：」
-/
def check_42272f657f0e_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_42272f657f0e_20 (x1 x2 x3 x4 : Bool) :
    check_42272f657f0e_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_42272f657f0e_20, and_assoc]
example : (check_42272f657f0e_20 false false false false, check_42272f657f0e_20 false false false true, check_42272f657f0e_20 true false false false) =
    (false, true, true) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第四十九条　县级以上人民政府应当完善旅游投诉机制，指定或者设立统一的旅游投诉受理机构，并公布投诉电话等联系方式。
县级以上人民政府旅游主管部门接到旅游者投诉后，属于本地区、本部门职责范围的，应当在四十五日内作出处理；属于其他地区、其他部门处理的，应当在三个工作日内移交有关地区、有关部门处理并告知投诉者。
县级以上人民政府市场监督管理、商务、公安、交通运输、税务、通信管理、城管等有关部门，可以根据各自职责在旅游旺季旅游者密集的景区、景点现场受理和解决旅游投诉。对事实清楚，证据确凿的违法旅游经营行为，应当及时处理；可以现场处理的，应当现场依法作出处理决定。
日数余量 · 「四十五日内」
-/
def check_42272f657f0e_49 := remaining .day 45
theorem rule_42272f657f0e_49 (used : Nat) :
    (∃ r : Int, check_42272f657f0e_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_42272f657f0e_49 .day 44, check_42272f657f0e_49 .day 45, check_42272f657f0e_49 .day 46, check_42272f657f0e_49 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第五十三条　旅游经营者违反本条例第十三条第（一）项规定，不执行政府定价、政府指导价相关规定或者不履行价格承诺的，由市场监督管理部门按照《中华人民共和国价格法》有关规定予以处罚。
旅游经营者违反本条例第十三条第（二）项规定，诱骗、强迫或者变相强迫旅游者购买商品、接受服务的，由市场监督管理部门按照《广东省实施〈中华人民共和国消费者权益保护法〉办法》有关规定予以处罚，法律、法规另有规定的，从其规定；构成违反治安管理行为的，由公安机关按照《中华人民共和国治安管理处罚法》有关规定予以处罚。
旅游经营者违反本条例第十三条第（三）项规定，给予或者收受贿赂的，由市场监督管理部门按照有关法律、法规的规定处罚；情节严重的，并由旅游主管部门吊销旅行社业务经营许可证。
旅游经营者违反本条例第十三条第（四）项规定，泄露、公开和非法使用旅游者个人信息的，由有关主管部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_42272f657f0e_53 := inBand 1000000 5000000
theorem rule_42272f657f0e_53 (fen : Nat) :
    check_42272f657f0e_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_42272f657f0e_53 999999, check_42272f657f0e_53 1000000, check_42272f657f0e_53 5000000, check_42272f657f0e_53 5000001) =
    (false, true, true, false) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第五十四条　导游、领队违反本条例第十六条第（一）项规定，向旅游者索取小费的，由旅游主管部门责令退还，处一千元以上一万元以下罚款；情节严重的，并暂扣或者吊销导游证。
导游、领队违反本条例第十六条第（二）项规定，拒绝履行旅游合同的，由旅游主管部门处二千元以上二万元以下罚款，并暂扣或者吊销导游证。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_42272f657f0e_54 := inBand 100000 1000000
theorem rule_42272f657f0e_54 (fen : Nat) :
    check_42272f657f0e_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_42272f657f0e_54 99999, check_42272f657f0e_54 100000, check_42272f657f0e_54 1000000, check_42272f657f0e_54 1000001) =
    (false, true, true, false) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第五十五条　旅行社违反本条例第十八条第（一）项、第（七）项规定，以零负团费和其他不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣等不正当利益，或者未经旅游者书面同意，安排另行付费项目的，由旅游主管部门责令改正，没收违法所得，责令停业整顿，并处三万元以上三十万元以下罚款；违法所得三十万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，没收违法所得，处二千元以上二万元以下罚款，并暂扣或者吊销导游证。
旅行社有下列行为之一的，由旅游主管部门或者有关部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款：
（一）违反本条例第十八条第（二）项、第（三）项规定，向不合格供应商订购产品和服务，或者发布虚假旅游服务信息，误导旅游者的；
（二）违反本条例第十八条第（四）项规定，进行虚假广告的；
（三）违反本条例第四十条第三款规定，选择不具备相应资质的承运人或者使用不符合要求的客运车辆、船舶承担旅游运输的。
违反本条例第十八条第（四）项规定，未经旅游者书面同意，委托其他旅行社履行包价旅游合同，或者在旅游行程中擅自变更旅游行程安排，严重损害旅游者权益的，由旅游主管部门责令改正，处三万元以上三十万元以下罚款，并责令停业整顿；造成旅游者滞留等严重后果的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款，并暂扣或者吊销导游证。
违反本条例第十八条第（五）项规定，诱骗、强迫、变相强迫旅游消费的，由旅游主管部门或者市场监督管理部门责令改正，处十万元以上五十万元以下罚款；对导游人员、领队人员，由旅游主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，吊销旅行社业务经营许可证、导游证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_42272f657f0e_55 := inBand 500000 2000000
theorem rule_42272f657f0e_55 (fen : Nat) :
    check_42272f657f0e_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_42272f657f0e_55 499999, check_42272f657f0e_55 500000, check_42272f657f0e_55 2000000, check_42272f657f0e_55 2000001) =
    (false, true, true, false) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第五十六条　违反本条例第十九条第一款规定，未经许可经营旅行社业务的，由旅游主管部门或者市场监督管理部门责令改正，没收违法所得，并处一万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上二万元以下罚款。
违反本条例第十九条第二款规定，未取得导游证或者不具备领队条件从事导游、领队活动的，由旅游主管部门责令改正，没收违法所得，并处一千元以上一万元以下罚款，予以公告。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_42272f657f0e_56 := inBand 1000000 10000000
theorem rule_42272f657f0e_56 (fen : Nat) :
    check_42272f657f0e_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_42272f657f0e_56 999999, check_42272f657f0e_56 1000000, check_42272f657f0e_56 10000000, check_42272f657f0e_56 10000001) =
    (false, true, true, false) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第五十八条　网络经营旅行社违反本条例第二十二条规定，未公开营业执照登载的信息、许可证、风险提示和联系方式等信息的，由市场监督管理部门依法予以警告，责令改正；拒不改正的，责令停止营业，并处二千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_42272f657f0e_58 := inBand 200000 1000000
theorem rule_42272f657f0e_58 (fen : Nat) :
    check_42272f657f0e_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_42272f657f0e_58 199999, check_42272f657f0e_58 200000, check_42272f657f0e_58 1000000, check_42272f657f0e_58 1000001) =
    (false, true, true, false) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第五十九条　网络交易第三方平台提供者违反本条例第二十三条规定，未对旅游经营者进行实名登记或者未对旅游产品、服务信息的真实性进行审查并进行公布的，由市场监督管理部门依法予以警告，责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_42272f657f0e_59 := inBand 1000000 3000000
theorem rule_42272f657f0e_59 (fen : Nat) :
    check_42272f657f0e_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_42272f657f0e_59 999999, check_42272f657f0e_59 1000000, check_42272f657f0e_59 3000000, check_42272f657f0e_59 3000001) =
    (false, true, true, false) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第六十二条　违反本条例第五十条规定，旅游经营者提供的设施或者服务低于其实际获得的质量等级、星级的，或者未获得质量等级、星级而用其标识和称谓进行宣传和经营，误导旅游者的，由旅游主管部门或者有关部门依法责令改正，没收违法所得，并处五千元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销业务经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_42272f657f0e_62 := inBand 500000 5000000
theorem rule_42272f657f0e_62 (fen : Nat) :
    check_42272f657f0e_62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_42272f657f0e_62 499999, check_42272f657f0e_62 500000, check_42272f657f0e_62 5000000, check_42272f657f0e_62 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
