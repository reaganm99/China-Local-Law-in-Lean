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

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第六条　对物业管理活动中的违法行为，业主委员会、业主或者物业使用人、物业服务企业可以向物业管理主管部门、街道办事处或者乡镇人民政府以及其他有关部门投诉。
物业管理主管部门、街道办事处或者乡镇人民政府以及其他有关部门应当自收到投诉之日起七个工作日内予以处理，并告知投诉人；属于其他部门、单位职责的，应当及时转交有关部门或者单位，并告知投诉人。
物业管理主管部门、街道办事处或者乡镇人民政府、其他有关部门、居（村）民委员会及其工作人员，不依法履行物业管理相关工作职责的，业主委员会、业主或者物业使用人、物业服务企业可以向上级机关、主管部门或者监察机关反映情况，或者投诉举报。
工作日数余量 · 「自收到投诉之日起七个工作日内」
-/
def check_2b54dc849111_6 := remaining .workday 7
theorem rule_2b54dc849111_6 (used : Nat) :
    (∃ r : Int, check_2b54dc849111_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_2b54dc849111_6 .workday 6, check_2b54dc849111_6 .workday 7, check_2b54dc849111_6 .workday 8, check_2b54dc849111_6 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第十五条　住宅区物业管理区域内，房屋出售并交付的建筑物总面积达到百分之五十以上的，建设单位应当在三十日内向物业所在地的街道办事处或者乡镇人民政府提出召开首次业主大会的书面报告。街道办事处或者乡镇人民政府应当会同县（区）物业管理主管部门组建业主大会筹备组，组织召开首次业主大会会议并选举产生业主委员会。经指导仍未成立业主大会的，街道办事处或者乡镇人民政府应当指导、组织业主讨论决定住宅区公共管理事务。
业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
日数余量 · 「三十日内」
-/
def check_2b54dc849111_15 := remaining .day 30
theorem rule_2b54dc849111_15 (used : Nat) :
    (∃ r : Int, check_2b54dc849111_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2b54dc849111_15 .day 29, check_2b54dc849111_15 .day 30, check_2b54dc849111_15 .day 31, check_2b54dc849111_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第二十条　业主委员会成员有下列情形之一的，其成员资格自行终止，由业主委员会在住宅区显著位置公示并告知其本人：
（一）不具备业主身份的；
（二）不具备完全民事行为能力，或者因疾病等原因丧失履行职务能力的；
（三）以书面形式向业主大会或者业主委员会提出辞职的；
（四）法律、法规以及管理规约规定的其他情形。
任一情形 · 「业主委员会成员有下列情形之一的，其成员资格自行终止，由业主委员会在住宅区显著位置公示并告知其本人：」
-/
def check_2b54dc849111_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2b54dc849111_20 (x1 x2 x3 x4 : Bool) :
    check_2b54dc849111_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2b54dc849111_20, and_assoc]
example : (check_2b54dc849111_20 false false false false, check_2b54dc849111_20 false false false true, check_2b54dc849111_20 true false false false) =
    (false, true, true) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第二十六条　前期物业服务合同、物业服务合同应当载明物业服务项目和质量要求、收费项目和收费标准、物业服务不符合要求的违约责任。
共用电梯、公共照明、消防设施、视频监控、公共绿地、公共道路等共用设施设备的日常运行、维修、养护、管理费用，以及住宅区内公共环境清洁费用、安全保卫费用，应当纳入物业服务收费标准，不得要求另行分摊。
前期物业服务合同或者物业服务合同有效期内，物业服务企业提出调整物业服务项目、质量要求或者收费项目、收费标准的，应当将其与业主委员会协商草拟的调整方案在住宅区显著位置公示三十日，经依法召开业主大会获得参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意后，与业主委员会签订物业服务变更协议。
物业服务企业应当自物业服务合同或者物业服务变更协议签订之日起十日内，向物业所在地的县（区）物业管理主管部门、街道办事处或者乡镇人民政府备案，并在显著位置公示。
日数余量 · 「自物业服务合同或者物业服务变更协议签订之日起十日内」
-/
def check_2b54dc849111_26 := remaining .day 10
theorem rule_2b54dc849111_26 (used : Nat) :
    (∃ r : Int, check_2b54dc849111_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2b54dc849111_26 .day 9, check_2b54dc849111_26 .day 10, check_2b54dc849111_26 .day 11, check_2b54dc849111_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第二十七条　前期物业服务合同、物业服务合同依法解除或者终止的，物业服务企业、业主委员会应当在十日内书面告知物业所在地的县（区）物业管理主管部门、街道办事处或者乡镇人民政府，并在住宅区显著位置公示。
日数余量 · 「十日内」
-/
def check_2b54dc849111_27 := remaining .day 10
theorem rule_2b54dc849111_27 (used : Nat) :
    (∃ r : Int, check_2b54dc849111_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2b54dc849111_27 .day 9, check_2b54dc849111_27 .day 10, check_2b54dc849111_27 .day 11, check_2b54dc849111_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第三十条　物业服务企业不得有下列行为：
（一）擅自改变住宅区内公共建筑、物业管理用房以及其他共用部位场所和共用设施设备的用途；
（二）擅自占用或者擅自允许他人占用住宅区内道路、绿地、场地等共用部位场所和共用设施设备开办停车场、设置广告、开展经营等活动，损害业主共同利益；
（三）骗取、挪用或者侵占住宅专项维修资金；
（四）将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；
（五）前期物业服务合同、物业服务合同终止前，擅自停止物业管理；
（六）违反合同约定或者法律、法规规定，擅自增加收费项目、提高收费标准，或者重复收费；
（七）未按照合同约定和法律、法规规定履行物业维护、管理义务；
（八）招用不符合国务院《保安服务管理条例》规定条件的人员担任保安员，或者对保安员疏于管理、教育和培训；
（九）接受供水、供电等单位委托代收供水、供电等费用时，向业主收取手续费等额外费用；
（十）非法限制业主进出住宅区、楼栋，骚扰、恐吓、打击报复业主，或者对业主实施暴力、擅自停水停电等侵害业主合法权益的行为；
（十一）法律、法规和管理规约禁止的其他行为。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_2b54dc849111_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_2b54dc849111_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_2b54dc849111_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_2b54dc849111_30, and_assoc]
example : (check_2b54dc849111_30 false false false false false false false false false false false, check_2b54dc849111_30 false false false false false false false false false false true, check_2b54dc849111_30 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第四十三条　业主、物业使用人装修、使用物业，禁止下列行为：
（一）损坏或者擅自变动房屋承重结构、主体结构，以及危及房屋安全的其他行为；
（二）违法搭建建筑物、构筑物；
（三）将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方；
（四）晚20时至晨8时、12时至14时在已竣工交付使用的住宅楼进行产生噪声污染的室内装修；
（五）进行家庭娱乐等活动时发出严重干扰周围居民生活的环境噪声；
（六）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险性物品，存放、铺设超负荷物品，或者排放有毒、有害物质；
（七）损毁或者侵占共用的道路、绿地、楼道等场地部位和共用的照明、消防等设施设备，占用、阻塞、封闭疏散通道、安全出口、消防车通道；
（八）乱倒垃圾，乱倒污水，高空抛物；
（九）违反规定饲养动物，影响住宅区的卫生和业主正常生活；
（十）乱停车辆妨碍行人和其他车辆的正常通行；
（十一）法律、法规和管理规约或者临时管理规约禁止的其他行为。
禁止行为 · 「业主、物业使用人装修、使用物业，禁止下列行为：」
-/
def check_2b54dc849111_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_2b54dc849111_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_2b54dc849111_43 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_2b54dc849111_43, and_assoc]
example : (check_2b54dc849111_43 false false false false false false false false false false false, check_2b54dc849111_43 false false false false false false false false false false true, check_2b54dc849111_43 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第四十六条　建设单位违反本条例第十六条第一款规定，未按时交存首次业主大会筹备经费的，由物业管理主管部门责令限期交存；逾期不交存的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2b54dc849111_46 := inBand 1000000 5000000
theorem rule_2b54dc849111_46 (fen : Nat) :
    check_2b54dc849111_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2b54dc849111_46 999999, check_2b54dc849111_46 1000000, check_2b54dc849111_46 5000000, check_2b54dc849111_46 5000001) =
    (false, true, true, false) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第四十七条　建设单位、物业服务企业违反本条例第二十三条第二款规定，未进行前期物业承接查验、整修并作记录的，由物业管理主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
建设单位、物业服务企业在前期物业承接查验过程中恶意串通、弄虚作假，侵害业主利益的，由物业管理主管部门处五万元以上二十万元以下罚款；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_2b54dc849111_47 := inBand 1000000 10000000
theorem rule_2b54dc849111_47 (fen : Nat) :
    check_2b54dc849111_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2b54dc849111_47 999999, check_2b54dc849111_47 1000000, check_2b54dc849111_47 10000000, check_2b54dc849111_47 10000001) =
    (false, true, true, false) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第四十八条　建设单位或者物业服务企业违反本条例第二十二条第二款、第二十六条第四款或者第二十八条第二款规定，未按时将相关材料报送备案的，由物业管理主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_2b54dc849111_48 := inBand 500000 1000000
theorem rule_2b54dc849111_48 (fen : Nat) :
    check_2b54dc849111_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_2b54dc849111_48 499999, check_2b54dc849111_48 500000, check_2b54dc849111_48 1000000, check_2b54dc849111_48 1000001) =
    (false, true, true, false) := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第四十九条　违反本条例规定，在住宅区内乱停车辆妨碍行人和其他车辆正常通行的，由城市管理部门责令改正，拒不改正或者驾驶人不在现场的，对机动车驾驶人处二十元以上二百元以下罚款，对非机动车驾驶人处五元以上五十元以下罚款。但是，法律、法规另有规定的，适用其规定。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_2b54dc849111_49 := inBand 2000 20000
theorem rule_2b54dc849111_49 (fen : Nat) :
    check_2b54dc849111_49 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_2b54dc849111_49 1999, check_2b54dc849111_49 2000, check_2b54dc849111_49 20000, check_2b54dc849111_49 20001) =
    (false, true, true, false) := by decide

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文
第二十条　违反本规定第十条规定，电梯制造单位采用技术手段限制电梯正常的维护保养影响电梯正常使用的，由市、县（区）人民政府市场监督管理部门责令限期改正；逾期未改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_7de882cb0b8e_20 := inBand 2000000 10000000
theorem rule_7de882cb0b8e_20 (fen : Nat) :
    check_7de882cb0b8e_20 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_7de882cb0b8e_20 1999999, check_7de882cb0b8e_20 2000000, check_7de882cb0b8e_20 10000000, check_7de882cb0b8e_20 10000001) =
    (false, true, true, false) := by decide

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文
第二十一条　违反本规定第十五条第七项规定，电梯维护保养单位将业务转包、分包，或者变相转包、分包的，由市、县（区）人民政府市场监督管理部门责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7de882cb0b8e_21 := inBand 1000000 10000000
theorem rule_7de882cb0b8e_21 (fen : Nat) :
    check_7de882cb0b8e_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7de882cb0b8e_21 999999, check_7de882cb0b8e_21 1000000, check_7de882cb0b8e_21 10000000, check_7de882cb0b8e_21 10000001) =
    (false, true, true, false) := by decide

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文
第十七条　本规定自2024年3月1日起施行。
施行日 · 「本规定自2024年3月1日起施行。」
-/
def check_7ff552eea3f1_17 := reached 20240301
theorem rule_7ff552eea3f1_17 (d : Nat) (h : check_7ff552eea3f1_17 d) (later : Nat) (le : d ≤ later) :
    check_7ff552eea3f1_17 later := reached_later h le
example : ¬ check_7ff552eea3f1_17 20240229 ∧ check_7ff552eea3f1_17 20240301 := by
  unfold check_7ff552eea3f1_17 reached
  decide

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文
第十五条　本市实行养犬登记制度。市人民政府公安机关根据国家、省有关规定和本条例制定养犬登记办法。
单位和个人饲养犬只，应当依法向所在地公安机关指定的养犬登记点申请养犬登记。
市、县（区）人民政府公安机关应当自收到养犬登记申请之日起五个工作日内，作出是否准予登记的决定。符合条件的，予以登记，发放养犬登记证、犬牌，并对犬只植入电子识别标识；不符合条件的，不予登记，说明理由并告知申请人十日内自行妥善处理犬只或者送交犬只收留救助机构或者场所。
养犬登记证有效期至犬只狂犬病免疫有效期届满之日。养犬人应当在养犬登记证有效期届满前三十日内，依法申请养犬续期登记。
工作日数余量 · 「自收到养犬登记申请之日起五个工作日内」
-/
def check_ed088fda0b03_15 := remaining .workday 5
theorem rule_ed088fda0b03_15 (used : Nat) :
    (∃ r : Int, check_ed088fda0b03_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ed088fda0b03_15 .workday 4, check_ed088fda0b03_15 .workday 5, check_ed088fda0b03_15 .workday 6, check_ed088fda0b03_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文
第二十九条　违反本条例规定，对饲养的犬只未定期免疫接种狂犬病疫苗的，由市、县（区）人民政府农业农村主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村主管部门委托代为免疫接种，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ed088fda0b03_29 := inBand 100000 500000
theorem rule_ed088fda0b03_29 (fen : Nat) :
    check_ed088fda0b03_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ed088fda0b03_29 99999, check_ed088fda0b03_29 100000, check_ed088fda0b03_29 500000, check_ed088fda0b03_29 500001) =
    (false, true, true, false) := by decide

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文
第三十条　违反本条例规定，饲养犬只未办理养犬登记或者续期登记的，由市、县（区）人民政府公安机关责令限期改正；逾期不改正的，督促养犬人在规定期限内依法办理登记，对个人处一百元以上五百元以下罚款，对单位处一千元以上五千元以下罚款；逾期仍未依法办理登记的，没收犬只。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_ed088fda0b03_30 := inBand 10000 50000
theorem rule_ed088fda0b03_30 (fen : Nat) :
    check_ed088fda0b03_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_ed088fda0b03_30 9999, check_ed088fda0b03_30 10000, check_ed088fda0b03_30 50000, check_ed088fda0b03_30 50001) =
    (false, true, true, false) := by decide

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文
第三十一条　违反本条例规定，在重点管理区内饲养、繁殖、经营危险犬只的，由市、县（区）人民政府公安机关责令限期自行处理，有违法所得的予以没收，对个人处每只一千元以上五千元以下罚款，对单位处每只二千元以上一万元以下罚款；逾期不处理的，没收犬只，吊销养犬登记证。
违反本条例规定，携带危险犬只进入重点管理区，或者在一般管理区内饲养危险犬只未实行圈养、拴养，或者在一般管理区内违法携带危险犬只外出的，由市、县（区）人民政府公安机关责令改正，对个人处二百元以上一千元以下罚款，对单位处二千元以上一万元以下罚款。
违反本条例规定，在一般管理区内饲养危险犬只未设置醒目的警示标识或者未采取有效防范措施的，由市、县（区）人民政府公安机关责令限期改正；逾期未改正的，对个人处二百元以上一千元以下罚款，对单位处二千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ed088fda0b03_31 := inBand 100000 500000
theorem rule_ed088fda0b03_31 (fen : Nat) :
    check_ed088fda0b03_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ed088fda0b03_31 99999, check_ed088fda0b03_31 100000, check_ed088fda0b03_31 500000, check_ed088fda0b03_31 500001) =
    (false, true, true, false) := by decide

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文
第三十二条　违反本条例规定，在禁止养犬区域或者场所饲养犬只的，由市、县（区）人民政府公安机关责令限期自行处理，对个人处二百元以上一千元以下罚款，对单位处二千元以上一万元以下罚款；逾期不处理的，没收犬只，吊销养犬登记证。
违反本条例规定，携带犬只进入犬只禁入区域或者场所的，由市、县（区）人民政府公安机关责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ed088fda0b03_32 := inBand 20000 100000
theorem rule_ed088fda0b03_32 (fen : Nat) :
    check_ed088fda0b03_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ed088fda0b03_32 19999, check_ed088fda0b03_32 20000, check_ed088fda0b03_32 100000, check_ed088fda0b03_32 100001) =
    (false, true, true, false) := by decide

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文
第三十三条　违反本条例规定，养犬人遗弃犬只的，由市、县（区）人民政府公安机关责令领回犬只或者责令改正；拒不领回犬只、拒不改正的，吊销养犬登记证，对个人处一千元以上五千元以下罚款，对单位处二千元以上一万元以下罚款。
违反本条例规定，饲养犬只干扰他人正常生活，或者放任犬只恐吓他人、驱使犬只伤害他人的，由市、县（区）人民政府公安机关依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任。
违反本条例第十九条第四项至第九项，或者在重点管理区内携犬出户违反本条例第二十条第一项至第三项、第五项规定的，由市、县（区）人民政府公安机关责令改正，处一百元以上五百元以下罚款。
在重点管理区内携犬出户违反本条例第二十条第四项规定，未即时清理犬只排泄物的，由市、县（区）人民政府城市管理部门责令改正；拒不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ed088fda0b03_33 := inBand 100000 500000
theorem rule_ed088fda0b03_33 (fen : Nat) :
    check_ed088fda0b03_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ed088fda0b03_33 99999, check_ed088fda0b03_33 100000, check_ed088fda0b03_33 500000, check_ed088fda0b03_33 500001) =
    (false, true, true, false) := by decide

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文
第三十六条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_ed088fda0b03_36 := reached 20220501
theorem rule_ed088fda0b03_36 (d : Nat) (h : check_ed088fda0b03_36 d) (later : Nat) (le : d ≤ later) :
    check_ed088fda0b03_36 later := reached_later h le
example : ¬ check_ed088fda0b03_36 20220430 ∧ check_ed088fda0b03_36 20220501 := by
  unfold check_ed088fda0b03_36 reached
  decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文
第十条　地下管线建设单位应当根据地下管线综合规划和专项规划，结合道路年度建设计划，向城市管理部门报送地下管线年度建设需求。
城市管理部门应当统筹道路年度建设计划和地下管线建设单位年度建设需求，征求地下管线行业主管部门意见，编制地下管线年度建设计划，报本级人民政府批准后公布实施。当年地下管线年度建设计划未组织实施的，应当重新编制。
地下管线年度建设计划一经批准，不得擅自调整。特殊情况需要调整的，建设单位应当向城市管理部门申报；城市管理部门会同有关部门审核，报本级人民政府批准后公布实施。
建设单位应当按照地下管线年度建设计划组织实施地下管线建设。地下管线工程未列入地下管线年度建设计划的，不得开工建设；因应急抢修等特殊原因实施的地下管线年度建设计划外的地下管线工程，建设单位应当在工程完工后五个工作日内书面报告城市管理部门。
工作日数余量 · 「五个工作日内」
-/
def check_d8dcdb765c55_10 := remaining .workday 5
theorem rule_d8dcdb765c55_10 (used : Nat) :
    (∃ r : Int, check_d8dcdb765c55_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d8dcdb765c55_10 .workday 4, check_d8dcdb765c55_10 .workday 5, check_d8dcdb765c55_10 .workday 6, check_d8dcdb765c55_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文
第二十一条　地下管线工程竣工后，建设单位应当依法组织竣工验收。经竣工验收合格的，方可交付使用。地下管线档案信息资料的准确性、完整性和规范性，应当纳入地下管线工程竣工验收内容。
建设单位应当在工程竣工验收合格之日起十五日内，将建设工程竣工验收报告和自然资源、消防救援、国防动员等部门或者机构出具的认可文件或者准许使用文件报送住房和城乡建设、城市管理或者其他有关部门备案。
建设单位应当在工程竣工验收合格后三个月内，将地下管线工程移交给地下管线权属单位维护管理，法律、法规另有规定的除外。
日数余量 · 「十五日内」
-/
def check_d8dcdb765c55_21 := remaining .day 15
theorem rule_d8dcdb765c55_21 (used : Nat) :
    (∃ r : Int, check_d8dcdb765c55_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d8dcdb765c55_21 .day 14, check_d8dcdb765c55_21 .day 15, check_d8dcdb765c55_21 .day 16, check_d8dcdb765c55_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文
第二十三条　地下管线权属单位应当及时抢修地下管线故障；地下管线发生事故的，应当及时向城市管理、应急管理等部门报告。
抢修后发生管线位置变化或者管线迁移的，地下管线权属单位应当在抢修结束之日起十五日内，将有关信息资料报送住房和城乡建设、城市管理部门。
日数余量 · 「十五日内」
-/
def check_d8dcdb765c55_23 := remaining .day 15
theorem rule_d8dcdb765c55_23 (used : Nat) :
    (∃ r : Int, check_d8dcdb765c55_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d8dcdb765c55_23 .day 14, check_d8dcdb765c55_23 .day 15, check_d8dcdb765c55_23 .day 16, check_d8dcdb765c55_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文
第三十九条　违反本条例规定，危及地下管线安全或者妨碍地下管线正常使用的，由城市管理部门责令限期改正，恢复原状或者采取其他补救措施；逾期不改正或者造成严重后果的，对单位处五万元以上十万元以下的罚款，对个人处五千元以上二万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_d8dcdb765c55_39 := inBand 5000000 10000000
theorem rule_d8dcdb765c55_39 (fen : Nat) :
    check_d8dcdb765c55_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d8dcdb765c55_39 4999999, check_d8dcdb765c55_39 5000000, check_d8dcdb765c55_39 10000000, check_d8dcdb765c55_39 10000001) =
    (false, true, true, false) := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文
第四十条　违反本条例规定，地下管线建设单位或者权属单位未按照规定报送地下管线档案信息资料，或者未按照规定移交依法无需办理竣工验收的迁移、变更、废弃地下管线的档案信息资料的，由城市管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_d8dcdb765c55_40 := inBand 1000000 5000000
theorem rule_d8dcdb765c55_40 (fen : Nat) :
    check_d8dcdb765c55_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d8dcdb765c55_40 999999, check_d8dcdb765c55_40 1000000, check_d8dcdb765c55_40 5000000, check_d8dcdb765c55_40 5000001) =
    (false, true, true, false) := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文
第四十三条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_d8dcdb765c55_43 := reached 20240901
theorem rule_d8dcdb765c55_43 (d : Nat) (h : check_d8dcdb765c55_43 d) (later : Nat) (le : d ≤ later) :
    check_d8dcdb765c55_43 later := reached_later h le
example : ¬ check_d8dcdb765c55_43 20240831 ∧ check_d8dcdb765c55_43 20240901 := by
  unfold check_d8dcdb765c55_43 reached
  decide

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文
第三十条　本条例自2018年6月1日起施行。
施行日 · 「本条例自2018年6月1日起施行。」
-/
def check_fa826f46ec5b_30 := reached 20180601
theorem rule_fa826f46ec5b_30 (d : Nat) (h : check_fa826f46ec5b_30 d) (later : Nat) (le : d ≤ later) :
    check_fa826f46ec5b_30 later := reached_later h le
example : ¬ check_fa826f46ec5b_30 20180531 ∧ check_fa826f46ec5b_30 20180601 := by
  unfold check_fa826f46ec5b_30 reached
  decide

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文
第十五条　在道路上驾驶电动自行车不得有下列行为：
（一）扶身并行、互相追逐或者曲折竞驶；
（二）逆向行驶；
（三）牵引、攀扶车辆或者被其他车辆牵引，牵引动物，双手离把或者手中持物；
（四）拨打接听手持电话、观看视频等妨碍安全驾驶的行为；
（五）进入高速公路、城市快速路或者其他封闭的机动车专用道；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在道路上驾驶电动自行车不得有下列行为：」
-/
def check_3508e9d211d4_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3508e9d211d4_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3508e9d211d4_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3508e9d211d4_15, and_assoc]
example : (check_3508e9d211d4_15 false false false false false false, check_3508e9d211d4_15 false false false false false true, check_3508e9d211d4_15 true false false false false false) =
    (false, true, true) := by decide

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文
第二十二条　违反本条例号牌管理规定的，由公安机关交通管理部门责令改正，并按照下列规定处理：
（一）违反本条例第九条第二款规定，驾驶应当登记而未登记的电动自行车上道路行驶的，处三十元罚款；
（二）违反本条例第九条第三款规定，驾驶未取得临时号牌的非标电动自行车，或者临时号牌有效期满后驾驶非标电动自行车上道路行驶的，处二百元罚款；
（三）违反本条例第十三条第一款规定，驾驶的电动自行车未按照规定安装或者故意遮挡、污损号牌的，处二十元罚款；
（四）违反本条例第十三条第二款规定，转让、转借电动自行车号牌和登记证的，收缴牌证，没收违法所得，并处五十元罚款；伪造、变造或者销售伪造、变造的电动自行车号牌的，收缴号牌，没收违法所得，并处二百元以上一千元以下罚款；伪造、变造或者销售伪造、变造的电动自行车登记证，构成违反治安管理行为的，依法给予治安管理处罚；
（五）违反本条例第十三条第三款规定，使用伪造、变造或者其他电动自行车号牌和登记证的，收缴牌证，处五十元罚款；属于非标电动自行车的，处二百元罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3508e9d211d4_22 := inBand 20000 100000
theorem rule_3508e9d211d4_22 (fen : Nat) :
    check_3508e9d211d4_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3508e9d211d4_22 19999, check_3508e9d211d4_22 20000, check_3508e9d211d4_22 100000, check_3508e9d211d4_22 100001) =
    (false, true, true, false) := by decide

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文
第二十五条　互联网租赁电动自行车经营企业违反本条例第十七条第二款规定，投放未登记挂牌的电动自行车，由交通运输主管部门责令改正，处二千元以上一万元以下罚款；未按照规定将车辆投放和租赁等信息提供给监管部门的，由交通运输主管部门约谈其相关负责人、责令改正，拒不改正的，可以依法限制车辆投放。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_3508e9d211d4_25 := inBand 200000 1000000
theorem rule_3508e9d211d4_25 (fen : Nat) :
    check_3508e9d211d4_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3508e9d211d4_25 199999, check_3508e9d211d4_25 200000, check_3508e9d211d4_25 1000000, check_3508e9d211d4_25 1000001) =
    (false, true, true, false) := by decide

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文
第二十七条　国家机关及其工作人员在电动自行车监督管理工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依照本条例规定办理电动自行车登记的；
（二）发现违法行为不予查处，或者接到投诉、举报不予处理的；
（三）无法定依据或者违反法定程序执法的；
（四）其他滥用职权、玩忽职守、徇私舞弊行为。
任一情形 · 「国家机关及其工作人员在电动自行车监督管理工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_3508e9d211d4_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3508e9d211d4_27 (x1 x2 x3 x4 : Bool) :
    check_3508e9d211d4_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3508e9d211d4_27, and_assoc]
example : (check_3508e9d211d4_27 false false false false, check_3508e9d211d4_27 false false false true, check_3508e9d211d4_27 true false false false) =
    (false, true, true) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文
第二十七条　拟提请常务委员会会议第一次审议的法规案，一般应当在常务委员会会议召开二十日前，按照本条例第十六条的要求，将法规草案相关材料送常务委员会办事机构。
常务委员会办事机构应当在收到法规草案相关材料之日起一个工作日内，将法规草案相关材料送常务委员会法制工作机构审查，常务委员会法制工作机构应当在收到法规草案相关材料之日起两个工作日内进行审查。对材料齐全、符合要求的，由常务委员会办事机构转送有关的专门委员会或者常务委员会工作机构；对材料不齐全或者不符合要求的，由常务委员会办事机构通知提请机关在常务委员会会议召开十日前补充完善材料。
法规草案相关材料提交时间不符合第一款要求，或者材料不齐全、不符合要求，又不能按照第二款规定补充完善的，常务委员会法制工作机构可以向主任会议建议暂不列入本次常务委员会会议议程。
列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办事机构应当在会议举行的七日前将该法规草案及其说明发给常务委员会组成人员。
工作日数余量 · 「一个工作日内」
-/
def check_69034bfeb53f_27 := remaining .workday 1
theorem rule_69034bfeb53f_27 (used : Nat) :
    (∃ r : Int, check_69034bfeb53f_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_69034bfeb53f_27 .workday 0, check_69034bfeb53f_27 .workday 1, check_69034bfeb53f_27 .workday 2, check_69034bfeb53f_27 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文
第四十八条　市人民代表大会及其常务委员会制定、修改和废止地方性法规，以及常务委员会作出本市法规解释的，自通过之日起三十日内由市人民代表大会常务委员会向省人民代表大会常务委员会提出报请批准的报告和法规文本或者法规解释文本，并附送有关说明及参阅资料。
日数余量 · 「自通过之日起三十日内」
-/
def check_69034bfeb53f_48 := remaining .day 30
theorem rule_69034bfeb53f_48 (used : Nat) :
    (∃ r : Int, check_69034bfeb53f_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_69034bfeb53f_48 .day 29, check_69034bfeb53f_48 .day 30, check_69034bfeb53f_48 .day 31, check_69034bfeb53f_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文
第五十条　报经省人民代表大会常务委员会批准的本市法规或者法规解释，市人民代表大会常务委员会应当自获得批准之日起十五个工作日内发布公告予以公布。
省人民代表大会常务委员会附修改意见批准本市法规或者法规解释的，市人民代表大会常务委员会应当依照修改意见进行修改后发布公告予以公布。
法规公告应当载明该法规的通过机关、批准机关、通过和批准及施行日期。法规解释公告应当载明该法规解释的通过机关、批准机关、通过和批准日期。
法规被修改的，应当公布新的法规文本。
工作日数余量 · 「自获得批准之日起十五个工作日内」
-/
def check_69034bfeb53f_50 := remaining .workday 15
theorem rule_69034bfeb53f_50 (used : Nat) :
    (∃ r : Int, check_69034bfeb53f_50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_69034bfeb53f_50 .workday 14, check_69034bfeb53f_50 .workday 15, check_69034bfeb53f_50 .workday 16, check_69034bfeb53f_50 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文
第五十七条　本市法规规定明确要求有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当自法规施行之日起一年内作出规定，并自其配套的具体规定公布之日起三十日内报送市人民代表大会常务委员会备案。法规对配套的具体规定制定期限另有规定的，从其规定。
有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
日数余量 · 「自其配套的具体规定公布之日起三十日内」
-/
def check_69034bfeb53f_57 := remaining .day 30
theorem rule_69034bfeb53f_57 (used : Nat) :
    (∃ r : Int, check_69034bfeb53f_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_69034bfeb53f_57 .day 29, check_69034bfeb53f_57 .day 30, check_69034bfeb53f_57 .day 31, check_69034bfeb53f_57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文
第六十二条　本条例自2017年3月31日起施行。
施行日 · 「本条例自2017年3月31日起施行。」
-/
def check_69034bfeb53f_62 := reached 20170331
theorem rule_69034bfeb53f_62 (d : Nat) (h : check_69034bfeb53f_62 d) (later : Nat) (le : d ≤ later) :
    check_69034bfeb53f_62 later := reached_later h le
example : ¬ check_69034bfeb53f_62 20170330 ∧ check_69034bfeb53f_62 20170331 := by
  unfold check_69034bfeb53f_62 reached
  decide

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文
第二十一条　本规定自2021年10月1日起施行。
施行日 · 「本规定自2021年10月1日起施行。」
-/
def check_8a5e562fd23f_21 := reached 20211001
theorem rule_8a5e562fd23f_21 (d : Nat) (h : check_8a5e562fd23f_21 d) (later : Nat) (le : d ≤ later) :
    check_8a5e562fd23f_21 later := reached_later h le
example : ¬ check_8a5e562fd23f_21 20210930 ∧ check_8a5e562fd23f_21 20211001 := by
  unfold check_8a5e562fd23f_21 reached
  decide

end LocalLaw.Supplement
