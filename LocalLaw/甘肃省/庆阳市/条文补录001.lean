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

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文
第四十九条　市人民代表大会及其常务委员会制定并经省人民代表大会常务委员会批准的地方性法规，应当按照规定，在公布之日起十五日内，将公告、法规文本、法规说明等有关备案材料报送省人民代表大会常务委员会向全国人民代表大会常务委员会和国务院备案。
日数余量 · 「十五日内」
-/
def check_ccda66aa0b63_49 := remaining .day 15
theorem rule_ccda66aa0b63_49 (used : Nat) :
    (∃ r : Int, check_ccda66aa0b63_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ccda66aa0b63_49 .day 14, check_ccda66aa0b63_49 .day 15, check_ccda66aa0b63_49 .day 16, check_ccda66aa0b63_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文
第五十七条　市人民政府规章，应当于发布之日起三十日内报送市人民代表大会常务委员会备案。
规章备案，应当报送下列材料：
（一）备案报告；
（二）公布该规章的公告、正式文本及相应说明；
（三）其他有关资料。
规章报送，应当报送纸质文本一式十份，并附电子文本。
日数余量 · 「三十日内」
-/
def check_ccda66aa0b63_57 := remaining .day 30
theorem rule_ccda66aa0b63_57 (used : Nat) :
    (∃ r : Int, check_ccda66aa0b63_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ccda66aa0b63_57 .day 29, check_ccda66aa0b63_57 .day 30, check_ccda66aa0b63_57 .day 31, check_ccda66aa0b63_57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文
第十四条　禁止下列农村住房建设行为：
（一）在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行农村住房建设的；
（二）农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建住宅的；
（三）其他法律、法规规定的农村住房建设禁止行为。
禁止行为 · 「禁止下列农村住房建设行为：」
-/
def check_f78c0f63a0fc_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f78c0f63a0fc_14 (x1 x2 x3 : Bool) :
    check_f78c0f63a0fc_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f78c0f63a0fc_14, and_assoc]
example : (check_f78c0f63a0fc_14 false false false, check_f78c0f63a0fc_14 false false true, check_f78c0f63a0fc_14 true false false) =
    (false, true, true) := by decide

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文
第十七条　乡（镇）人民政府应当自收到农村村民宅基地和建房（规划许可）申请之日起五个工作日内，组织县（区）人民政府农业农村、自然资源主管部门实地审查建房申请人是否符合条件、拟用地是否符合规划和地类等。经审查不符合条件的，向提出申请的农村村民作出说明；经审查符合条件的，转报县（区）人民政府自然资源主管部门会同有关部门并联审批后核发乡村建设规划许可证，乡（镇）人民政府核发农村宅基地批准书。
农村村民建房不得占用农用地；确需占用农用地的，应当依法办理农用地转用审批手续；涉及未利用地转为建设用地的，按照有关规定办理未利用地转用手续。
工作日数余量 · 「自收到农村村民宅基地和建房（规划许可）申请之日起五个工作日内」
-/
def check_f78c0f63a0fc_17 := remaining .workday 5
theorem rule_f78c0f63a0fc_17 (used : Nat) :
    (∃ r : Int, check_f78c0f63a0fc_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f78c0f63a0fc_17 .workday 4, check_f78c0f63a0fc_17 .workday 5, check_f78c0f63a0fc_17 .workday 6, check_f78c0f63a0fc_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文
第十八条　农村村民申请宅基地，有下列情形之一的，不予批准：
（一）不符合“一户一宅”规定的；
（二）出卖、出租、赠与农村住房后，再申请宅基地的；
（三）原有宅基地及住房被征收，已依法进行安置或者补偿的；
（四）不符合分户申请宅基地条件的；
（五）不符合县（区）、乡（镇）国土空间规划、村庄规划的；
（六）法律、法规和本省规定不予批准的其他情形。
任一情形 · 「农村村民申请宅基地，有下列情形之一的，不予批准：」
-/
def check_f78c0f63a0fc_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f78c0f63a0fc_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f78c0f63a0fc_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f78c0f63a0fc_18, and_assoc]
example : (check_f78c0f63a0fc_18 false false false false false false, check_f78c0f63a0fc_18 false false false false false true, check_f78c0f63a0fc_18 true false false false false false) =
    (false, true, true) := by decide

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文
第二十六条　农村住房建设工程完工后，建房村民应当向乡（镇）人民政府申请宅基地和建房（规划许可）核查验收。
乡（镇）人民政府自收到建房村民核查验收申请之日起五个工作日内，应当组织相关部门现场进行宅基地和建房（规划许可）核查验收，实地核查建房村民是否按照批准面积、四至等要求使用宅基地，是否按照批准面积和规划要求建设住房，并出具验收意见。
工作日数余量 · 「自收到建房村民核查验收申请之日起五个工作日内」
-/
def check_f78c0f63a0fc_26 := remaining .workday 5
theorem rule_f78c0f63a0fc_26 (used : Nat) :
    (∃ r : Int, check_f78c0f63a0fc_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f78c0f63a0fc_26 .workday 4, check_f78c0f63a0fc_26 .workday 5, check_f78c0f63a0fc_26 .workday 6, check_f78c0f63a0fc_26 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文
第三十八条　违反本条例第二十一条第一款规定，未取得设计资质证书承担二层及以上农村住房设计任务或者未按照设计资质证书规定的经营范围，承担设计任务的，由住房和城乡建设主管部门责令停止设计、限期改正；逾期不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_f78c0f63a0fc_38 := inBand 500000 2000000
theorem rule_f78c0f63a0fc_38 (fen : Nat) :
    check_f78c0f63a0fc_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f78c0f63a0fc_38 499999, check_f78c0f63a0fc_38 500000, check_f78c0f63a0fc_38 2000000, check_f78c0f63a0fc_38 2000001) =
    (false, true, true, false) := by decide

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文
第三十九条　违反本条例第二十二条第一款规定，未取得施工资质等级证书或者资质审查证书或者未按照规定的经营范围，承担施工任务的，由住房和城乡建设主管部门责令停止施工、限期改正；逾期不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_f78c0f63a0fc_39 := inBand 500000 2000000
theorem rule_f78c0f63a0fc_39 (fen : Nat) :
    check_f78c0f63a0fc_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f78c0f63a0fc_39 499999, check_f78c0f63a0fc_39 500000, check_f78c0f63a0fc_39 2000000, check_f78c0f63a0fc_39 2000001) =
    (false, true, true, false) := by decide

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文
第四十条　违反本条例第二十三条规定，乡村建设工匠或者建筑施工单位在施工中未按照设计图纸施工或者擅自修改设计图纸的，或者未按照有关技术规定施工或者使用不符合工程质量要求的建筑材料、建筑构件的，或者偷工减料的，由住房和城乡建设主管部门责令停止施工、限期改正；逾期不改正的，处二千元以上一万元以下的罚款；造成建筑工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_f78c0f63a0fc_40 := inBand 200000 1000000
theorem rule_f78c0f63a0fc_40 (fen : Nat) :
    check_f78c0f63a0fc_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f78c0f63a0fc_40 199999, check_f78c0f63a0fc_40 200000, check_f78c0f63a0fc_40 1000000, check_f78c0f63a0fc_40 1000001) =
    (false, true, true, false) := by decide

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文
第四十三条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_f78c0f63a0fc_43 := reached 20240501
theorem rule_f78c0f63a0fc_43 (d : Nat) (h : check_f78c0f63a0fc_43 d) (later : Nat) (le : d ≤ later) :
    check_f78c0f63a0fc_43 later := reached_later h le
example : ¬ check_f78c0f63a0fc_43 20240430 ∧ check_f78c0f63a0fc_43 20240501 := by
  unfold check_f78c0f63a0fc_43 reached
  decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文
第三十二条　有下列情形之一的，免收机动车停放服务费：
（一）各类停车设施在非营业时段；
（二）进入国家机关、社会团体及其他公益、公用企事业单位办理业务，且在规定停放时间内的车辆；
（三）各类停车设施停放时间不足半小时的车辆；
（四）执行任务的军、警车辆和救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车及殡仪车；
（五）法律、法规规定的其他应当免收停放服务费的车辆。
任一情形 · 「有下列情形之一的，免收机动车停放服务费：」
-/
def check_75c11ec3df8f_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_75c11ec3df8f_32 (x1 x2 x3 x4 x5 : Bool) :
    check_75c11ec3df8f_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_75c11ec3df8f_32, and_assoc]
example : (check_75c11ec3df8f_32 false false false false false, check_75c11ec3df8f_32 false false false false true, check_75c11ec3df8f_32 true false false false false) =
    (false, true, true) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文
第四十条　违反本条例第十九条第二款规定，未按照规定进行价格核定及设置明码标价牌的，由县（区）市场监督管理部门责令改正，没收违法所得，可以并处五千元以下罚款。
违反本条例第十九条第三款规定，将投入使用的公共停车场（库）擅自停止使用或者改作他用的，由县（区）城市管理部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_75c11ec3df8f_40 := inBand 500000 1000000
theorem rule_75c11ec3df8f_40 (fen : Nat) :
    check_75c11ec3df8f_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_75c11ec3df8f_40 499999, check_75c11ec3df8f_40 500000, check_75c11ec3df8f_40 1000000, check_75c11ec3df8f_40 1000001) =
    (false, true, true, false) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文
第四十二条　违反本条例第二十五条第一款规定，擅自设置固定或者可移动障碍物的，道路范围内由县（区）公安机关交通管理部门责令停止违法行为，迅速恢复交通；其他公共场所内，由县（区）城市管理部门责令停止违法行为，恢复原状，并处五百元以上一千元以下罚款。
违反本条例第二十五条第二款规定，在机关单位、住宅小区门前、公共停车设施外等其他公共区域停放机动车，影响行人和车辆通行的，由县（区）城市管理部门责令驾驶人驶离，处一百元以上二百元以下罚款；拒不驶离或者驾驶人不在现场的，通知公安机关交通管理部门依法拖移。
违反本条例第二十五条第三款规定，非电动汽车占用电动汽车专用泊位的，由县（区）城市管理部门责令改正；拒不改正的，处一百元以上二百元以下罚款，并通知公安机关交通管理部门依法予以拖移。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_75c11ec3df8f_42 := inBand 50000 100000
theorem rule_75c11ec3df8f_42 (fen : Nat) :
    check_75c11ec3df8f_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_75c11ec3df8f_42 49999, check_75c11ec3df8f_42 50000, check_75c11ec3df8f_42 100000, check_75c11ec3df8f_42 100001) =
    (false, true, true, false) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文
第四十三条　违反本条例第二十八条第三款规定，政府投资设置的停车设施经营管理者拒绝符合条件的停车人要求按照区域停车认证优惠价格付费的，由县（区）城市管理部门责令改正，没收违法所得，可以并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_75c11ec3df8f_43 := inBand 50000 200000
theorem rule_75c11ec3df8f_43 (fen : Nat) :
    check_75c11ec3df8f_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_75c11ec3df8f_43 49999, check_75c11ec3df8f_43 50000, check_75c11ec3df8f_43 200000, check_75c11ec3df8f_43 200001) =
    (false, true, true, false) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文
第四十四条　违反本条例第三十条第二款规定，建设单位将车位、车库出售给本区域业主以外的其他人的，由市、县（区）住房和城乡建设部门责令限期返还；逾期不改正的，没收违法所得，每违规出售一个车位、车库，处五万元以上十万元以下罚款。建设单位对业主要求承租的车位、车库只售不租的，由市、县（区）住房和城乡建设部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
违反本条例第三十条第三款规定，建设单位将未出售或者未附赠的车位、车库不优先出租给本区域内业主，或者将多余车位、车库出租给本物业管理区域外使用人租赁期限超过六个月的，由市、县（区）住房和城乡建设部门责令限期改正，没收违法所得；逾期不改正的，处五万元以上十万元以下罚款。
违反本条例第三十条第四款规定，经营管理者未将商业与住宅车位、车库区分使用的，由市、县（区）住房和城乡建设部门责令改正；逾期不改正的，按占比每个车位、车库每月处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_75c11ec3df8f_44 := inBand 100000 200000
theorem rule_75c11ec3df8f_44 (fen : Nat) :
    check_75c11ec3df8f_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_75c11ec3df8f_44 99999, check_75c11ec3df8f_44 100000, check_75c11ec3df8f_44 200000, check_75c11ec3df8f_44 200001) =
    (false, true, true, false) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文
第四十五条　违反本条例第三十四条第二款规定，擅自设置、撤除道路临时停车泊位或者据为专用的，由公安机关交通管理部门责令停止违法行为，恢复原状，据为专用的，并处每个泊位五百元以上一千元以下罚款；擅自设置、撤除道路停车泊位的，并处每个泊位一千元以上二千元以下罚款；情节严重的，并处每个泊位五千元罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_75c11ec3df8f_45 := inBand 50000 100000
theorem rule_75c11ec3df8f_45 (fen : Nat) :
    check_75c11ec3df8f_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_75c11ec3df8f_45 49999, check_75c11ec3df8f_45 50000, check_75c11ec3df8f_45 100000, check_75c11ec3df8f_45 100001) =
    (false, true, true, false) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文
第四十六条　违反本条例第三十七条第二款规定，停车人不按照规定缴纳道路泊位停车费用的，由县（区）城市管理部门进行催缴，并处二百元罚款；情节严重的，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_75c11ec3df8f_46 := inBand 50000 100000
theorem rule_75c11ec3df8f_46 (fen : Nat) :
    check_75c11ec3df8f_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_75c11ec3df8f_46 49999, check_75c11ec3df8f_46 50000, check_75c11ec3df8f_46 100000, check_75c11ec3df8f_46 100001) =
    (false, true, true, false) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第六条　进行新区建设、旧区改造，应当按照国土空间规划和燃气发展规划配套建设燃气设施或者预留燃气设施建设用地。
对燃气发展规划范围内的燃气设施建设工程，城乡规划主管部门在依法核发选址意见书时，应当对燃气设施建设是否符合燃气发展规划征求住房和城乡建设部门的意见；不需要核发选址意见书的，城乡规划主管部门在依法核发建设用地规划许可证或者乡村建设规划许可证时，应当对燃气设施建设是否符合燃气发展规划征求住房和城乡建设部门的意见。
燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起十五日内，将竣工验收情况报住房和城乡建设部门备案。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_a9765f70e928_6 := remaining .day 15
theorem rule_a9765f70e928_6 (used : Nat) :
    (∃ r : Int, check_a9765f70e928_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a9765f70e928_6 .day 14, check_a9765f70e928_6 .day 15, check_a9765f70e928_6 .day 16, check_a9765f70e928_6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第十六条　燃气经营者不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动。
禁止行为 · 「燃气经营者不得有下列行为：」
-/
def check_a9765f70e928_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_a9765f70e928_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_a9765f70e928_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_a9765f70e928_16, and_assoc]
example : (check_a9765f70e928_16 false false false false false false false false false, check_a9765f70e928_16 false false false false false false false false true, check_a9765f70e928_16 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第二十六条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）盗用燃气；
（七）改变燃气用途或者转供燃气。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_a9765f70e928_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a9765f70e928_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a9765f70e928_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a9765f70e928_26, and_assoc]
example : (check_a9765f70e928_26 false false false false false false false, check_a9765f70e928_26 false false false false false false true, check_a9765f70e928_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第三十条　市政道路或者公路行政主管部门在批准涉及燃气管道设施的道路挖掘申请前，应当征求住房和城乡建设部门和燃气经营者的意见，并在两个工作日内予以答复。
新建、扩建、改建建设工程，不得影响燃气设施安全。
建设工程开工前，建设单位或者施工单位应当向燃气经营者或者城建档案管理机构查明地下燃气设施的有关情况。燃气经营者应当在接到查询要求后三日内书面告知地下燃气设施情况。住房和城乡建设部门以及其他有关部门和单位应当及时提供相关资料。
在燃气设施保护范围内，从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的，建设单位应当委托具有相应施工资质的单位施工，会同燃气经营者制定燃气设施安全保护方案，签订安全协议，并在施工中落实相应的安全保护措施。建设单位应当至少在开工前二十四小时书面通知燃气经营者，燃气经营者应当派专业人员到施工现场指导和监护。
工作日数余量 · 「两个工作日内」
-/
def check_a9765f70e928_30 := remaining .workday 2
theorem rule_a9765f70e928_30 (used : Nat) :
    (∃ r : Int, check_a9765f70e928_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_a9765f70e928_30 .workday 1, check_a9765f70e928_30 .workday 2, check_a9765f70e928_30 .workday 3, check_a9765f70e928_30 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第四十八条　市、县（区）住房和城乡建设部门应当按照规定对燃气经营者进行监督检查。
市场监管、交通运输、公安机关、消防救援机构等主管部门应当按照规定组织燃气相关安全专项检查。
对不属于本行政主管部门职责范围的，应当及时书面移交相关部门并做好记录，受理移送的行政主管部门应当在三十个工作日内查处，并将处理结果反馈移交部门。
工作日数余量 · 「三十个工作日内」
-/
def check_a9765f70e928_48 := remaining .workday 30
theorem rule_a9765f70e928_48 (used : Nat) :
    (∃ r : Int, check_a9765f70e928_48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_a9765f70e928_48 .workday 29, check_a9765f70e928_48 .workday 30, check_a9765f70e928_48 .workday 31, check_a9765f70e928_48 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第五十条　违反本条例第十三条第一款规定，新建管道未安装泄漏自动切断和报警功能的装置或者既有管道未进行改造安装的，由市、县（区）住房和城乡建设部门责令整改；拒不整改或者整改不到位的，处五万元以上二十万元以下罚款。
违反本条例第十三条第二款规定，新建使用燃气的建筑未在燃气使用终端安装具有远传功能、流量报警以及泄漏自动切断、方便用户购气等功能的智能燃气计量表的，由市、县（区）住房和城乡建设部门责令整改，督促限期安装；拒不整改或者整改不到位的，处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_a9765f70e928_50 := inBand 5000000 20000000
theorem rule_a9765f70e928_50 (fen : Nat) :
    check_a9765f70e928_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a9765f70e928_50 4999999, check_a9765f70e928_50 5000000, check_a9765f70e928_50 20000000, check_a9765f70e928_50 20000001) =
    (false, true, true, false) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第五十一条　违反本条例第二十四条第四款的规定，瓶装燃气经营者向高层建筑提供瓶装燃气，或者向用气环境不符合安全用气条件的场所提供燃气的，由市、县（区）住房和城乡建设部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a9765f70e928_51 := inBand 1000000 5000000
theorem rule_a9765f70e928_51 (fen : Nat) :
    check_a9765f70e928_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a9765f70e928_51 999999, check_a9765f70e928_51 1000000, check_a9765f70e928_51 5000000, check_a9765f70e928_51 5000001) =
    (false, true, true, false) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第五十二条　违反本条例第三十条第二款规定，新建、扩建、改建建设工程，影响燃气设施安全的，由市、县（区）住房和城乡建设部门责令改正，并处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第三十条第三款规定，燃气经营者拒绝提供地下燃气设施相关资料的，由市、县（区）住房和城乡建设部门责令改正，并处一万元以上五万元以下罚款。
违反本条例第三十条第四款规定，建设单位未及时书面通知燃气经营者，或者燃气经营者未指派专业人员到施工现场指导和监护的，由市、县（区）住房和城乡建设部门责令改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a9765f70e928_52 := inBand 1000000 10000000
theorem rule_a9765f70e928_52 (fen : Nat) :
    check_a9765f70e928_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a9765f70e928_52 999999, check_a9765f70e928_52 1000000, check_a9765f70e928_52 10000000, check_a9765f70e928_52 10000001) =
    (false, true, true, false) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第十三条　符合召开首次业主大会会议条件的，建设单位应当向街道办事处或者乡（镇）人民政府提出筹备首次业主大会会议的申请，十名以上业主也可以联名申请。
街道办事处或者乡（镇）人民政府应当在接到申请后六十日内组织成立首次业主大会会议筹备组。筹备组成立之日起七日内，建设单位应当向街道办事处或者乡（镇）人民政府及筹备组报送建筑物面积清册、业主名册、建筑物规划总平面图、共用设施设备交接资料、物业管理用房配置确认资料等。
日数余量 · 「六十日内」
-/
def check_e39cb1f0f207_13 := remaining .day 60
theorem rule_e39cb1f0f207_13 (used : Nat) :
    (∃ r : Int, check_e39cb1f0f207_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_e39cb1f0f207_13 .day 59, check_e39cb1f0f207_13 .day 60, check_e39cb1f0f207_13 .day 61, check_e39cb1f0f207_13 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第十五条　业主大会会议筹备组由业主推选代表、建设单位代表、街道办事处或者乡（镇）人民政府代表、居民委员会代表组成。筹备组人数应当为七至十三人的单数，其中业主推选代表不得少于百分之五十。筹备组组长由街道办事处或者乡（镇）人民政府代表担任。
筹备组应当自成立之日起七日内将成员名单和工作职责予以公示，公示时间不得少于七日。
筹备组中的业主成员被提名为业主委员会委员候选人的，其筹备组成员资格即行终止，筹备组应当从符合条件的推选人员中依次递补。
日数余量 · 「自成立之日起七日内」
-/
def check_e39cb1f0f207_15 := remaining .day 7
theorem rule_e39cb1f0f207_15 (used : Nat) :
    (∃ r : Int, check_e39cb1f0f207_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e39cb1f0f207_15 .day 6, check_e39cb1f0f207_15 .day 7, check_e39cb1f0f207_15 .day 8, check_e39cb1f0f207_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第十六条　首次业主大会会议筹备组负责下列工作：
（一）确定首次业主大会会议召开的时间、地点和议题；
（二）起草业主大会议事规则、管理规约、业主委员会选举办法、业主委员会工作规则；
（三）确认业主身份、人数及业主投票权数；
（四）组织业主推选业主委员会委员候选人；
（五）确定首次业主大会会议表决规则；
（六）召开首次业主大会会议的其他准备工作。
筹备组应当在首次业主大会会议召开十五日前公示会议通知、业主及投票权数确认情况、业主委员会委员候选人情况、业主大会会议表决规则以及前款第二项规定的材料文本，公示时间不得少于七日。业主对公示内容有异议的，筹备组应当复核或者修改，并书面告知异议人。
筹备组应当自成立之日起九十日内完成筹备工作，组织召开首次业主大会会议。筹备组在业主委员会成立后即自行解散。
业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则，并选举产生业主委员会之日起成立。
日数余量 · 「自成立之日起九十日内」
-/
def check_e39cb1f0f207_16 := remaining .day 90
theorem rule_e39cb1f0f207_16 (used : Nat) :
    (∃ r : Int, check_e39cb1f0f207_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_e39cb1f0f207_16 .day 89, check_e39cb1f0f207_16 .day 90, check_e39cb1f0f207_16 .day 91, check_e39cb1f0f207_16 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第二十二条　业主委员会由业主大会会议选举产生，由五至十一人单数组成。业主委员会委员实行任期制，每届任期不超过五年，可以连选连任，业主委员会委员具有同等表决权。
业主委员会委员应当具备下列条件：
（一）本物业管理区域内业主；
（二）具有完全民事行为能力；
（三）遵守国家有关法律、法规；
（四）遵守业主大会议事规则、管理规约，模范履行业主义务；
（五）热心公益事业，责任心强，具有一定的组织协调能力和必要的工作时间；
（六）本人及其近亲属不在为本物业管理区域提供服务的物业服务企业任职。
业主委员会候选人由业主推荐或者自荐，筹备组应当检查参选人资格，根据物业规模、物权份额、委员的代表性和广泛性等因素，按照多于应选人数三至五人确定候选人名单。
业主委员会应当自选举成立之日起七日内召开首次会议，在业主委员会委员中，推选产生业主委员会主任和副主任。
业主委员会委员候选人的选举材料应当载明候选人是否受到过刑事处罚，是否违反临时管理规约、管理规约、业主大会议事规则的情况等信息，并向业主公开。
日数余量 · 「自选举成立之日起七日内」
-/
def check_e39cb1f0f207_22 := remaining .day 7
theorem rule_e39cb1f0f207_22 (used : Nat) :
    (∃ r : Int, check_e39cb1f0f207_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e39cb1f0f207_22 .day 6, check_e39cb1f0f207_22 .day 7, check_e39cb1f0f207_22 .day 8, check_e39cb1f0f207_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第二十七条　业主委员会委员资格终止的，应当自终止之日起三日内将其保管的档案资料、印章及属于业主共有的其他财物移交业主委员会。拒不移交的，业主委员会、业主、居民委员会、其他业主委员会委员可以请求物业所在地的公安机关协助移交。
日数余量 · 「自终止之日起三日内」
-/
def check_e39cb1f0f207_27 := remaining .day 3
theorem rule_e39cb1f0f207_27 (used : Nat) :
    (∃ r : Int, check_e39cb1f0f207_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e39cb1f0f207_27 .day 2, check_e39cb1f0f207_27 .day 3, check_e39cb1f0f207_27 .day 4, check_e39cb1f0f207_27 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第三十条　业主委员会任期届满前三个月，应当组织召开业主大会会议进行换届选举；逾期未换届的，街道办事处或者乡（镇）人民政府应当指导协助其限期换届选举。
业主委员会应当自任期届满之日起十日内，将保管的档案资料、印章及业主共有的其他财物移交新一届业主委员会。
业主委员会任期届满后，拒不移交所保管的档案资料、印章及其他属于全体业主所有的财物，新一届业主委员会可以请求物业所在地的公安机关协助移交。
日数余量 · 「自任期届满之日起十日内」
-/
def check_e39cb1f0f207_30 := remaining .day 10
theorem rule_e39cb1f0f207_30 (used : Nat) :
    (∃ r : Int, check_e39cb1f0f207_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e39cb1f0f207_30 .day 9, check_e39cb1f0f207_30 .day 10, check_e39cb1f0f207_30 .day 11, check_e39cb1f0f207_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第三十八条　物业承接应当现场查验并形成书面记录，参与人员共同签字予以确认。
经现场查验，符合本条例第三十七条规定的，前期物业服务人应当与建设单位签订物业承接协议；不符合的，应当制作书面整改计划，由建设单位按照计划要求整改，并于整改完毕后组织复验。
前期物业服务人应当自物业承接协议签订之日起三日内，将承接查验情况和承接协议予以公示，公示时间不得少于十五日。
日数余量 · 「自物业承接协议签订之日起三日内」
-/
def check_e39cb1f0f207_38 := remaining .day 3
theorem rule_e39cb1f0f207_38 (used : Nat) :
    (∃ r : Int, check_e39cb1f0f207_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e39cb1f0f207_38 .day 2, check_e39cb1f0f207_38 .day 3, check_e39cb1f0f207_38 .day 4, check_e39cb1f0f207_38 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第七十七条　违反本条例第四十八条第一款和第二款规定，物业服务人未按照要求公布相关信息的，由县（区）住房和城乡建设主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_e39cb1f0f207_77 := inBand 500000 3000000
theorem rule_e39cb1f0f207_77 (fen : Nat) :
    check_e39cb1f0f207_77 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e39cb1f0f207_77 499999, check_e39cb1f0f207_77 500000, check_e39cb1f0f207_77 3000000, check_e39cb1f0f207_77 3000001) =
    (false, true, true, false) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第七十八条　违反本条例第五十七条第三款规定，物业服务人采取停止供电、供水、供热、供燃气等方式催交物业费的，由市、县（区）住房和城乡建设主管部门责令改正，拒不改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_e39cb1f0f207_78 := inBand 500000 5000000
theorem rule_e39cb1f0f207_78 (fen : Nat) :
    check_e39cb1f0f207_78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e39cb1f0f207_78 499999, check_e39cb1f0f207_78 500000, check_e39cb1f0f207_78 5000000, check_e39cb1f0f207_78 5000001) =
    (false, true, true, false) := by decide

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文
第十一条　禁牧区域内禁止下列行为：
（一）放养羊、牛、驴、骡、马等草食动物的；
（二）盗窃、抢夺、故意损毁或者擅自移动禁牧围网、标志、标牌和界桩等设施的；
（三）法律、法规禁止的其他行为。
禁止行为 · 「禁牧区域内禁止下列行为：」
-/
def check_bfba18517205_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bfba18517205_11 (x1 x2 x3 : Bool) :
    check_bfba18517205_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bfba18517205_11, and_assoc]
example : (check_bfba18517205_11 false false false, check_bfba18517205_11 false false true, check_bfba18517205_11 true false false) =
    (false, true, true) := by decide

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文
第十七条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_bfba18517205_17 := reached 20211001
theorem rule_bfba18517205_17 (d : Nat) (h : check_bfba18517205_17 d) (later : Nat) (le : d ≤ later) :
    check_bfba18517205_17 later := reached_later h le
example : ¬ check_bfba18517205_17 20210930 ∧ check_bfba18517205_17 20211001 := by
  unfold check_bfba18517205_17 reached
  decide

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文
第四十一条　违反本条例第二十二条规定，在董志塬未经批准擅自打井取水，或者未依照批准的取水许可规定条件取水的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，处五万元以上五十万元以下罚款；情节严重的，依法吊销取水许可证。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_56798317ad8d_41 := inBand 5000000 50000000
theorem rule_56798317ad8d_41 (fen : Nat) :
    check_56798317ad8d_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_56798317ad8d_41 4999999, check_56798317ad8d_41 5000000, check_56798317ad8d_41 50000000, check_56798317ad8d_41 50000001) =
    (false, true, true, false) := by decide

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文
第四十二条　违反本条例第二十四条第三款规定，建设单位未按照排水设计方案建设连接管网等设施，投入使用的，由县级以上人民政府住房和城乡建设部门责令限期改正，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_56798317ad8d_42 := inBand 5000000 10000000
theorem rule_56798317ad8d_42 (fen : Nat) :
    check_56798317ad8d_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_56798317ad8d_42 4999999, check_56798317ad8d_42 5000000, check_56798317ad8d_42 10000000, check_56798317ad8d_42 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
