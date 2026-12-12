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

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第二十六条　班车客运、包车客运和旅游客运经营不得有下列行为：
（一）超过机动车核定载客人数载客；
（二）中途将乘客交给他人运输或者甩客；
（三）在高速公路上下乘客、装卸行李和包裹。
禁止行为 · 「班车客运、包车客运和旅游客运经营不得有下列行为：」
-/
def check_58bf283e4050_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_58bf283e4050_26 (x1 x2 x3 : Bool) :
    check_58bf283e4050_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_58bf283e4050_26, and_assoc]
example : (check_58bf283e4050_26 false false false, check_58bf283e4050_26 false false true, check_58bf283e4050_26 true false false) =
    (false, true, true) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第三十一条　出租汽车客运经营不得有下列行为：
（一）出租、出借、转让、涂改道路运输许可证件以及巡游车服务监督卡；
（二）在巡游车车窗上贴有色膜或者使用有色玻璃；
（三）巡游车拒绝载客；
（四）网约车巡游揽客。
禁止行为 · 「出租汽车客运经营不得有下列行为：」
-/
def check_58bf283e4050_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_58bf283e4050_31 (x1 x2 x3 x4 : Bool) :
    check_58bf283e4050_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_58bf283e4050_31, and_assoc]
example : (check_58bf283e4050_31 false false false false, check_58bf283e4050_31 false false false true, check_58bf283e4050_31 true false false false) =
    (false, true, true) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第四十二条　机动车驾驶员培训机构不得有下列行为：
（一）未与学员签订驾驶培训合同或者不按教学大纲、合同约定进行培训；
（二）使用不符合规定的车辆以及设施、设备或者改装培训车辆车载计时终端进行培训活动；
（三）采取异地培训、恶意压价、欺骗学员等不正当手段进行培训；
（四）委托其他不具备资质的机构，或者以报名点、招生处、分校等形式开展培训；
（五）未建立学员档案、培训记录或者伪造、篡改培训记录。
禁止行为 · 「机动车驾驶员培训机构不得有下列行为：」
-/
def check_58bf283e4050_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_58bf283e4050_42 (x1 x2 x3 x4 x5 : Bool) :
    check_58bf283e4050_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_58bf283e4050_42, and_assoc]
example : (check_58bf283e4050_42 false false false false false, check_58bf283e4050_42 false false false false true, check_58bf283e4050_42 true false false false false) =
    (false, true, true) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第四十三条　从事汽车租赁经营应当具备下列条件：
（一）具有符合国家标准的九座以下小型客车；
（二）具有与其经营规模相适应的经营场所、停车场地；
（三）具有符合国家和本省规定的安全管理制度、服务规程、应急保障措施以及相应的技术服务人员；
（四）法律、行政法规规定的其他条件。
全部条件 · 「从事汽车租赁经营应当具备下列条件：」
-/
def check_58bf283e4050_43 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_58bf283e4050_43 (x1 x2 x3 x4 : Bool) :
    check_58bf283e4050_43 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_58bf283e4050_43, and_assoc]
example : (check_58bf283e4050_43 true true true true, check_58bf283e4050_43 true true true false, check_58bf283e4050_43 false true true true) =
    (true, false, false) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第五十八条　违反本条例规定，客运经营者、货运经营者不按照规定维护和检测运输车辆的，由县级以上人民政府交通运输主管部门责令改正，处一千元以上三千元以下的罚款；情节严重的，处三千元以上五千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_58bf283e4050_58 := inBand 100000 300000
theorem rule_58bf283e4050_58 (fen : Nat) :
    check_58bf283e4050_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_58bf283e4050_58 99999, check_58bf283e4050_58 100000, check_58bf283e4050_58 300000, check_58bf283e4050_58 300001) =
    (false, true, true, false) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第六十条　违反本条例规定，擅自转让或者以承包、出租等方式变相转让城市公共汽电车客运线路经营权的，由县级以上人民政府交通运输主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下的罚款；情节严重的，依法取消相关城市公共汽电车客运经营者的特许经营权。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_58bf283e4050_60 := inBand 1000000 3000000
theorem rule_58bf283e4050_60 (fen : Nat) :
    check_58bf283e4050_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_58bf283e4050_60 999999, check_58bf283e4050_60 1000000, check_58bf283e4050_60 3000000, check_58bf283e4050_60 3000001) =
    (false, true, true, false) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第六十一条　违反本条例规定，有下列行为之一的，由县级以上人民政府交通运输主管部门责令限期改正，对相关城市公共汽电车客运经营者处一千元以上三千元以下的罚款；情节严重的，由原许可机关吊销道路运输经营许可证：
（一）不按照确定的线路、站点、班次和时间经营的；
（二）不按照核准收费标准收费的；
（三）拒绝享受减免票待遇的乘客乘车的。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_58bf283e4050_61 := inBand 100000 300000
theorem rule_58bf283e4050_61 (fen : Nat) :
    check_58bf283e4050_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_58bf283e4050_61 99999, check_58bf283e4050_61 100000, check_58bf283e4050_61 300000, check_58bf283e4050_61 300001) =
    (false, true, true, false) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第六十二条　违反本条例规定，包车客运经营者按照班车模式定点定线运营，或者招揽包车合同外的旅客乘车的，由县级以上人民政府交通运输主管部门责令改正，处一千元以上三千元以下的罚款；情节严重的，由原许可机关吊销道路运输经营许可证或者吊销相应的经营范围。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_58bf283e4050_62 := inBand 100000 300000
theorem rule_58bf283e4050_62 (fen : Nat) :
    check_58bf283e4050_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_58bf283e4050_62 99999, check_58bf283e4050_62 100000, check_58bf283e4050_62 300000, check_58bf283e4050_62 300001) =
    (false, true, true, false) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第六十三条　违反本条例规定，班车客运经营、包车客运经营和旅游客运经营中途将乘客交给他人运输、甩客或者在高速公路上下乘客、装卸行李和包裹的，由县级以上人民政府交通运输主管部门责令限期改正，处一千元以上三千元以下的罚款；情节严重的，吊销相关车辆道路运输证件。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_58bf283e4050_63 := inBand 100000 300000
theorem rule_58bf283e4050_63 (fen : Nat) :
    check_58bf283e4050_63 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_58bf283e4050_63 99999, check_58bf283e4050_63 100000, check_58bf283e4050_63 300000, check_58bf283e4050_63 300001) =
    (false, true, true, false) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第六十四条　违反本条例规定，在非巡游车上使用巡游车车体颜色、专用标志、计价器的，由县级以上人民政府交通运输主管部门责令限期改正，没收相关专用标志、计价器，并处三千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_58bf283e4050_64 := inBand 300000 1000000
theorem rule_58bf283e4050_64 (fen : Nat) :
    check_58bf283e4050_64 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_58bf283e4050_64 299999, check_58bf283e4050_64 300000, check_58bf283e4050_64 1000000, check_58bf283e4050_64 1000001) =
    (false, true, true, false) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第六十五条　违反本条例规定，出租汽车客运经营者在巡游车车窗上贴有色膜、使用有色玻璃或者巡游车拒绝载客、网约车巡游揽客的，由县级以上人民政府交通运输主管部门责令限期改正，处五百元以上二千元以下的罚款；出租、出借、转让、涂改道路运输许可证件以及巡游车服务监督卡的，由县级以上人民政府交通运输主管部门责令限期改正，处二千元以上五千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_58bf283e4050_65 := inBand 50000 200000
theorem rule_58bf283e4050_65 (fen : Nat) :
    check_58bf283e4050_65 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_58bf283e4050_65 49999, check_58bf283e4050_65 50000, check_58bf283e4050_65 200000, check_58bf283e4050_65 200001) =
    (false, true, true, false) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第六十七条　违反本条例规定，机动车驾驶员培训机构有下列行为之一的，由县级以上人民政府交通运输主管部门责令改正，并按照下列规定予以处罚：
（一）未建立学员档案、培训记录或者伪造、篡改培训记录的，处二千元以上五千元以下的罚款；
（二）使用不符合规定的车辆以及设施、设备或者改装培训车辆车载计时终端进行培训活动的，处三千元以上一万元以下的罚款；
（三）采取异地培训、恶意压价、欺骗学员等不正当手段进行培训，或者委托其他不具备资质的机构培训，或者以报名点、招生处、分校等形式开展培训的，处一万元以上三万元以下的罚款。
任一情形 · 「违反本条例规定，机动车驾驶员培训机构有下列行为之一的，由县级以上人民政府交通运输主管部门责令改正，并按照下列规定予以处罚：」
-/
def check_58bf283e4050_67 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_58bf283e4050_67 (x1 x2 x3 : Bool) :
    check_58bf283e4050_67 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_58bf283e4050_67, and_assoc]
example : (check_58bf283e4050_67 false false false, check_58bf283e4050_67 false false true, check_58bf283e4050_67 true false false) =
    (false, true, true) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第六十八条　违反本条例规定，使用未办理租赁车辆备案、未领取车辆备案证明文件的车辆从事汽车租赁经营的，由县级以上人民政府交通运输主管部门责令限期改正，并按照非法从事汽车租赁经营的车辆数量，处每辆车二千元以上五千元以下的罚款；非法从事汽车租赁经营的车辆数量超过十辆的，责令汽车租赁经营者停业整顿并暂扣道路运输经营许可证件。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_58bf283e4050_68 := inBand 200000 500000
theorem rule_58bf283e4050_68 (fen : Nat) :
    check_58bf283e4050_68 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_58bf283e4050_68 199999, check_58bf283e4050_68 200000, check_58bf283e4050_68 500000, check_58bf283e4050_68 500001) =
    (false, true, true, false) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第十八条　对具备国家规定的通邮条件的用户，邮政企业应当在用户办理邮件投递登记手续后的七日内予以通邮。
对尚不具备通邮条件的用户，邮政企业应当将邮件投递至用户指定的已通邮的邮件代收点或者用户租用的邮政信箱。
邮政企业应当将以邮政信箱为名址的收件人报邮政管理部门备案。
日数余量 · 「七日内」
-/
def check_65ee4754b1f2_18 := remaining .day 7
theorem rule_65ee4754b1f2_18 (used : Nat) :
    (∃ r : Int, check_65ee4754b1f2_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_65ee4754b1f2_18 .day 6, check_65ee4754b1f2_18 .day 7, check_65ee4754b1f2_18 .day 8, check_65ee4754b1f2_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第五十三条　邮政企业提供邮政普遍服务不符合邮政普遍服务标准的，由邮政管理部门责令改正，可以处一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_65ee4754b1f2_53 := inBand 1000000 5000000
theorem rule_65ee4754b1f2_53 (fen : Nat) :
    check_65ee4754b1f2_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_65ee4754b1f2_53 999999, check_65ee4754b1f2_53 1000000, check_65ee4754b1f2_53 5000000, check_65ee4754b1f2_53 5000001) =
    (false, true, true, false) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第五十四条　违反本条例规定，擅自迁移、毁损、拆除邮政设施的，由邮政管理部门责令限期恢复原状或者采取其他补救措施，可以处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_65ee4754b1f2_54 := inBand 200000 2000000
theorem rule_65ee4754b1f2_54 (fen : Nat) :
    check_65ee4754b1f2_54 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_65ee4754b1f2_54 199999, check_65ee4754b1f2_54 200000, check_65ee4754b1f2_54 2000000, check_65ee4754b1f2_54 2000001) =
    (false, true, true, false) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第五十五条　违反本条例规定，未按照时间要求，为具备通邮条件的用户通邮的，由邮政管理部门责令限期改正；逾期不改正的，处一千元以上二万元以下的罚款。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def check_65ee4754b1f2_55 := inBand 100000 2000000
theorem rule_65ee4754b1f2_55 (fen : Nat) :
    check_65ee4754b1f2_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_65ee4754b1f2_55 99999, check_65ee4754b1f2_55 100000, check_65ee4754b1f2_55 2000000, check_65ee4754b1f2_55 2000001) =
    (false, true, true, false) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第五十六条　违反本条例第二十四条第（一）项、第（二）项、第（三）项、第（五）项、第（六）项、第（七）项，第三十二条第（三）项、第（四）项规定的，由邮政管理部门责令改正，没收非法物品和违法所得，可以并处一千元以上一万元以下的罚款。
违反本条例第二十四条第（四）项、第三十二条第（一）项规定的，依据《中华人民共和国邮政法》《中华人民共和国反恐怖主义法》有关规定予以处罚。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_65ee4754b1f2_56 := inBand 100000 1000000
theorem rule_65ee4754b1f2_56 (fen : Nat) :
    check_65ee4754b1f2_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_65ee4754b1f2_56 99999, check_65ee4754b1f2_56 100000, check_65ee4754b1f2_56 1000000, check_65ee4754b1f2_56 1000001) =
    (false, true, true, false) := by decide

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文
第七条　稽察特派员应当具备下列条件：
（一）具有较高的贯彻执行有关法律、法规和国家政策的水平；
（二）坚持原则、公正廉洁、忠实履行职责，自觉维护国家利益；
（三）熟悉项目建设和管理，具有开展稽察工作应有的专业知识，并有相应的综合分析和判断能力。
全部条件 · 「稽察特派员应当具备下列条件：」
-/
def check_a0af615bae36_7 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_a0af615bae36_7 (x1 x2 x3 : Bool) :
    check_a0af615bae36_7 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_a0af615bae36_7, and_assoc]
example : (check_a0af615bae36_7 true true true, check_a0af615bae36_7 true true false, check_a0af615bae36_7 false true true) =
    (true, false, false) := by decide

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文
第六条　法官在执法活动中有下列情形之一的，应当追究责任：
（一）对公民、法人或者其他组织提起的诉讼和申诉，应当受理而不受理的；
（二）办理的刑事案件，定罪量刑错误的；
（三）办理的民事、经济纠纷案件，裁判结果全部错误或者部分错误的；
（四）对行政机关作出的错误处罚和处理决定予以维持，或者对行政机关作出的正确处罚和处理决定予以否定的；
（五）滥用强制措施，非法限制公民人身自由的；
（六）弄虚作假，隐瞒、歪曲事实，涂改、隐匿、销毁证据或者出具错误鉴定的；
（七）超审限，越权办案的；
（八）拒不执行上级人民法院判决、裁定的；
（九）滥用职权，徇私枉法、贪赃枉法的；
（十）其他违法行为。
任一情形 · 「法官在执法活动中有下列情形之一的，应当追究责任：」
-/
def check_cf68aa3299a4_6 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_cf68aa3299a4_6 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_cf68aa3299a4_6 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_cf68aa3299a4_6, and_assoc]
example : (check_cf68aa3299a4_6 false false false false false false false false false false, check_cf68aa3299a4_6 false false false false false false false false false true, check_cf68aa3299a4_6 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文
第七条　检察官在执法活动中有下列情形之一的，应当追究责任：
（一）应当立案侦查的案件而不予立案侦查，或者不应当立案而立案侦查的；
（二）应当逮捕的犯罪嫌疑人，不批准逮捕、不决定逮捕，或者应当起诉而不予起诉的；
（三）对不应当逮捕的人决定逮捕、批准逮捕，或者不应当提起公诉而提起公诉的；
（四）对人民法院确有错误的判决、裁定，不依法提起抗诉的；
（五）对于侦查、审判、监管、看守工作中的违法行为不予监督纠正的；
（六）滥用强制措施，非法限制公民人身自由或者刑讯逼供的；
（七）弄虚作假，隐瞒、歪曲事实，涂改、隐匿、销毁证据或者出具错误鉴定、勘验结论的；
（八）超期限，越权办案的；
（九）滥用职权，徇私枉法、贪赃枉法的；
（十）其了违法行为。
任一情形 · 「检察官在执法活动中有下列情形之一的，应当追究责任：」
-/
def check_cf68aa3299a4_7 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_cf68aa3299a4_7 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_cf68aa3299a4_7 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_cf68aa3299a4_7, and_assoc]
example : (check_cf68aa3299a4_7 false false false false false false false false false false, check_cf68aa3299a4_7 false false false false false false false false false true, check_cf68aa3299a4_7 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文
第八条　人民警察在执法活动中有下列情形之一的，应当追究责任：
（一）应当立案侦查的案件而不予立案侦查，或者不应当立案而立案侦查的；
（二）应当逮捕的犯罪嫌疑人不提请批捕，或者提请批捕明显不当的；
（三）侦查终结后应当移送起诉而不移送起诉，或者不应当移送起诉而移送起诉的；
（四）弄虚作假，隐瞒、歪曲事实，涂改、隐匿、销毁证据或者出具错误鉴定、勘险结论的；
（五）错误决定刑事拘留、取保候审、监视居住和治安处罚的；
（六）违法使用警械、武器，实施暴力行为或者唆使他人实施暴力，刑讯逼供，侵犯公民人身权利的；
（七）非法搜查、没收、扣押、查封、冻结公私财物的；
（八）超期限，越权办案的；
（九）伪造事实或者不按法定条件提请批准在押罪犯保外就医或者提请减刑、假释的；
（十）滥用职权，徇私枉法、贪赃枉法的；
（十一）其他违法行为。
任一情形 · 「人民警察在执法活动中有下列情形之一的，应当追究责任：」
-/
def check_cf68aa3299a4_8 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_cf68aa3299a4_8 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_cf68aa3299a4_8 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_cf68aa3299a4_8, and_assoc]
example : (check_cf68aa3299a4_8 false false false false false false false false false false false, check_cf68aa3299a4_8 false false false false false false false false false false true, check_cf68aa3299a4_8 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文
第九条　行政执法人员在执法活动中有下列情形之一的，应当追究责任：
（一）超越法定权限的；
（二）所办案件认定事实不清，主要证据不足的；
（三）适用法律、法规、规章错误的；
（四）违反法定程序和期限的；
（五）处理结果显失公正的；
（六）依法应当作为而不作为的；
（七）滥用职权，徇私枉法、贪赃枉法的；
（八）其他违法行为。
任一情形 · 「行政执法人员在执法活动中有下列情形之一的，应当追究责任：」
-/
def check_cf68aa3299a4_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_cf68aa3299a4_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_cf68aa3299a4_9 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_cf68aa3299a4_9, and_assoc]
example : (check_cf68aa3299a4_9 false false false false false false false false, check_cf68aa3299a4_9 false false false false false false false true, check_cf68aa3299a4_9 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文
第二十二条　司法、行政执法人员在执法活动中有下列情形之一，尚未造成严重后果的，不予追究责任：
（一）司法实践中难以认定的疑难案件；
（二）定案后出现新的证据，使原认定事实和案件性质发生变化的；
（三）错误的裁判或者处理决定，于执行前自行发现并积极纠正的。
任一情形 · 「司法、行政执法人员在执法活动中有下列情形之一，尚未造成严重后果的，不予追究责任：」
-/
def check_cf68aa3299a4_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cf68aa3299a4_22 (x1 x2 x3 : Bool) :
    check_cf68aa3299a4_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cf68aa3299a4_22, and_assoc]
example : (check_cf68aa3299a4_22 false false false, check_cf68aa3299a4_22 false false true, check_cf68aa3299a4_22 true false false) =
    (false, true, true) := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文
第五十九条　违反本条例规定，有下列情形之一的，由县级人民政府文物主管部门责令改正，造成严重后果的，对个人处一万元以上五万元以下的罚款，对单位处五万元以上五十万元以下的罚款：
（一）在长城上架设、安装与长城保护无关的设施、设备的；
（二）在长城上驾驶交通工具或者利用交通工具等跨越长城的；
（三）在长城上展示可能损坏长城的器具的；
（四）在长城保护范围内从事探矿采矿、采石采砂、爆破、钻探、挖掘、开山活动的。
任一情形 · 「违反本条例规定，有下列情形之一的，由县级人民政府文物主管部门责令改正，造成严重后果的，对个人处一万元以上五万元以下的罚款，对单位处五万元以上五十万元以下的罚款：」
-/
def check_ef59704e481b_59 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ef59704e481b_59 (x1 x2 x3 x4 : Bool) :
    check_ef59704e481b_59 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ef59704e481b_59, and_assoc]
example : (check_ef59704e481b_59 false false false false, check_ef59704e481b_59 false false false true, check_ef59704e481b_59 true false false false) =
    (false, true, true) := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文
第六十条　违反本条例规定，有下列情形之一的，由县级人民政府文物主管部门责令改正，给予警告；情节严重的，对个人并处一千元以上五千元以下的罚款，对单位并处一万元以上五万元以下的罚款：
（一）在长城上取土、取砖（石）、挖掘的；
（二）在长城上种植、养殖、放牧的；
（三）在长城保护范围内堆放垃圾、修建坟墓的；
（四）在长城保护范围内种植树木对长城本体造成挤压或者破坏的；
（五）有组织地在未辟为参观游览区的长城举办活动的。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_ef59704e481b_60 := inBand 100000 500000
theorem rule_ef59704e481b_60 (fen : Nat) :
    check_ef59704e481b_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ef59704e481b_60 99999, check_ef59704e481b_60 100000, check_ef59704e481b_60 500000, check_ef59704e481b_60 500001) =
    (false, true, true, false) := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文
第六十二条　违反本条例规定，倒卖长城砖、石碑石刻、铁炮、匾额等长城文物，尚不构成犯罪的，由县级以上人民政府文物主管部门责令改正，没收违法所得，违法经营额一万元以上的，并处违法经营额二倍以上五倍以下的罚款；违法经营额不足一万元的，并处五千元以上二万元以下的罚款。
文物商店、拍卖企业有前款规定的违法行为的，由县级以上人民政府文物主管部门没收违法所得、非法经营的文物，违法经营额五万元以上的，并处违法经营额一倍以上三倍以下的罚款；违法经营额不足五万元的，并处五千元以上五万元以下的罚款；情节严重的，由原发证机关吊销许可证书。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_ef59704e481b_62 := inBand 500000 2000000
theorem rule_ef59704e481b_62 (fen : Nat) :
    check_ef59704e481b_62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ef59704e481b_62 499999, check_ef59704e481b_62 500000, check_ef59704e481b_62 2000000, check_ef59704e481b_62 2000001) =
    (false, true, true, false) := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文
第六十六条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_ef59704e481b_66 := reached 20210601
theorem rule_ef59704e481b_66 (d : Nat) (h : check_ef59704e481b_66 d) (later : Nat) (le : d ≤ later) :
    check_ef59704e481b_66 later := reached_later h le
example : ¬ check_ef59704e481b_66 20210531 ∧ check_ef59704e481b_66 20210601 := by
  unfold check_ef59704e481b_66 reached
  decide

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文
第五十一条　违反本条例规定，有下列行为之一的，由县级以上人民政府地震工作主管部门责令停止违法行为，恢复原状或者采取其他补救措施；造成损失的，依法承担赔偿责任：
（一）侵占、损毁、拆除或者擅自移动地震监测设施的；
（二）危害地震观测环境的；
（三）破坏典型地震遗址、遗迹的。
单位有前款所列违法行为，情节严重的，处二万元以上二十万元以下的罚款；个人有前款所列违法行为，情节严重的，处二千元以下的罚款。违反治安管理法律的，由公安机关依法给予处罚。构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_61f683a2d737_51 := inBand 2000000 20000000
theorem rule_61f683a2d737_51 (fen : Nat) :
    check_61f683a2d737_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_61f683a2d737_51 1999999, check_61f683a2d737_51 2000000, check_61f683a2d737_51 20000000, check_61f683a2d737_51 20000001) =
    (false, true, true, false) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文
第二十六条　非煤矿山企业生产中不得有下列行为：
（一）超越批准的矿区范围采矿；
（二）采富弃贫、采厚弃薄、采易弃难，破坏或者浪费矿产资源；
（三）采用可能危及相邻矿山生产安全的决水、爆破、贯通巷道等危险方式作业；
（四）擅自开采或者毁坏保安矿柱、岩柱；
（五）存在重大安全生产隐患未整改到位仍进行生产；
（六）法律法规禁止的其他行为。
禁止行为 · 「非煤矿山企业生产中不得有下列行为：」
-/
def check_7508e01623e8_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7508e01623e8_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7508e01623e8_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7508e01623e8_26, and_assoc]
example : (check_7508e01623e8_26 false false false false false false, check_7508e01623e8_26 false false false false false true, check_7508e01623e8_26 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文
第五十一条　违反本条例规定，非煤矿山企业有下列情形之一的，由县级以上人民政府应急管理部门和其他负有安全生产监督管理职责的部门责令改正或者限期消除隐患；拒不改正的，责令停产停业整顿，并处二十万元以上五十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款：
（一）采用可能危及相邻矿山生产安全的决水、爆破、贯通巷道等危险方式作业的；
（二）擅自开采或者毁坏保安矿柱、岩柱的；
（三）存在重大安全生产隐患未整改到位仍进行生产的。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_7508e01623e8_51 := inBand 20000000 50000000
theorem rule_7508e01623e8_51 (fen : Nat) :
    check_7508e01623e8_51 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_7508e01623e8_51 19999999, check_7508e01623e8_51 20000000, check_7508e01623e8_51 50000000, check_7508e01623e8_51 50000001) =
    (false, true, true, false) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文
第五十二条　违反本条例规定，非煤矿山企业使用国家和本省列入淘汰名录的技术、工艺、设备和材料的，由县级以上人民政府循环经济发展综合管理部门责令停止使用，没收违法使用的设备、材料，并处五万元以上二十万元以下的罚款；情节严重的，依法责令停业或者关闭。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_7508e01623e8_52 := inBand 5000000 20000000
theorem rule_7508e01623e8_52 (fen : Nat) :
    check_7508e01623e8_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7508e01623e8_52 4999999, check_7508e01623e8_52 5000000, check_7508e01623e8_52 20000000, check_7508e01623e8_52 20000001) =
    (false, true, true, false) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文
第五十三条　违反本条例规定，非煤矿山企业未采取相关措施控制、减少粉尘和气态污染物排放的，由县级以上人民政府生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
违反本条例规定，非煤矿山企业未采取相关措施控制、减少扬尘排放的，由县级以上人民政府生态环境主管部门和其他负有环境保护监督管理职责的部门按照职责责令改正，处一万元以上三万元以下的罚款；情节较重的，处三万元以上十万元以下的罚款；拒不改正的，责令其停工停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_7508e01623e8_53 := inBand 2000000 20000000
theorem rule_7508e01623e8_53 (fen : Nat) :
    check_7508e01623e8_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_7508e01623e8_53 1999999, check_7508e01623e8_53 2000000, check_7508e01623e8_53 20000000, check_7508e01623e8_53 20000001) =
    (false, true, true, false) := by decide

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文
第五十四条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_7de628630cf4_54 := reached 20240601
theorem rule_7de628630cf4_54 (d : Nat) (h : check_7de628630cf4_54 d) (later : Nat) (le : d ≤ later) :
    check_7de628630cf4_54 later := reached_later h le
example : ¬ check_7de628630cf4_54 20240531 ∧ check_7de628630cf4_54 20240601 := by
  unfold check_7de628630cf4_54 reached
  decide

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文
第十九条　各级人民政府应当将家庭教育指导服务纳入城乡公共服务体系，开展家庭教育知识宣传，鼓励和支持有关人民团体、社会组织、企业事业单位开展家庭教育指导服务。
县级以上人民政府应当通过多种途径和方式确定家庭教育指导机构。家庭教育指导机构应当对辖区内社区家长学校、学校家长学校及其他家庭教育指导服务站点进行指导，及时向有需求的家庭提供服务。鼓励和支持依托学校、工人文化宫、青少年宫、妇女儿童活动中心、未成年人成长指导中心、未成年人社会实践基地、校外教育等公共机构，设立家庭教育指导服务站点。
有下列情形之一的，各级人民政府及有关部门、司法机关、共产主义青年团、妇女联合会、居民委员会、村民委员会、学校以及有关社会组织应当根据需求提供家庭教育指导服务：
（一）沉迷网络、实施中小学生欺凌等不良行为的未成年人家庭；
（二）离异或者重组家庭、父母长期分居家庭、收养家庭、留守未成年人家庭、残疾人家庭、曾遭受违法犯罪侵害的未成年人家庭；
（三）强制隔离戒毒人员家庭、服刑人员家庭；
（四）父母或者其他监护人侵犯未成年人合法权益；
（五）父母或者其他监护人对未成年人监护教育不当或者失管失教的其他情形。
任一情形 · 「有下列情形之一的，各级人民政府及有关部门、司法机关、共产主义青年团、妇女联合会、居民委员会、村民委员会、学校以及有关社会组织应当根据需求提供家庭教育指导服务：」
-/
def check_b7359f663cf3_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b7359f663cf3_19 (x1 x2 x3 x4 x5 : Bool) :
    check_b7359f663cf3_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b7359f663cf3_19, and_assoc]
example : (check_b7359f663cf3_19 false false false false false, check_b7359f663cf3_19 false false false false true, check_b7359f663cf3_19 true false false false false) =
    (false, true, true) := by decide

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文
第四十一条　对有严重不良行为的未成年人，其父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育行政部门提出接受专门教育申请，经教育行政部门提请专门教育指导委员会评估同意后，由教育行政部门决定送入专门学校接受专门教育。
未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：
（一）实施严重危害社会的行为，情节恶劣或者造成严重后果；
（二）多次实施严重危害社会的行为；
（三）拒不接受或者配合公安机关依法采取的矫治教育措施；
（四）法律、行政法规规定的其他情形。
任一情形 · 「未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：」
-/
def check_b7359f663cf3_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b7359f663cf3_41 (x1 x2 x3 x4 : Bool) :
    check_b7359f663cf3_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b7359f663cf3_41, and_assoc]
example : (check_b7359f663cf3_41 false false false false, check_b7359f663cf3_41 false false false true, check_b7359f663cf3_41 true false false false) =
    (false, true, true) := by decide

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文
第五十五条　有下列情形之一，公安机关、人民检察院、人民法院可以依法责令未成年人的父母或者其他监护人接受家庭教育指导：
（一）未成年人被公安机关处以行政处罚，或者因未达到法定年龄不予行政处罚的；
（二）未成年人因犯罪情节轻微被人民检察院依法作出不起诉决定，或者被人民检察院依法作出附条件不起诉决定的；
（三）未成年人被依法追究刑事责任或者因不满刑事责任年龄不予刑事处罚的；
（四）未成年人遭受父母或者其他监护人侵害的；
（五）妨碍阻挠实施矫治教育措施或者放任不管等拒不履行家庭教育责任的；
（六）应当接受家庭教育指导的其他情形。
任一情形 · 「有下列情形之一，公安机关、人民检察院、人民法院可以依法责令未成年人的父母或者其他监护人接受家庭教育指导：」
-/
def check_b7359f663cf3_55 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b7359f663cf3_55 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b7359f663cf3_55 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b7359f663cf3_55, and_assoc]
example : (check_b7359f663cf3_55 false false false false false false, check_b7359f663cf3_55 false false false false false true, check_b7359f663cf3_55 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文
第六十四条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_b7359f663cf3_64 := reached 20260501
theorem rule_b7359f663cf3_64 (d : Nat) (h : check_b7359f663cf3_64 d) (later : Nat) (le : d ≤ later) :
    check_b7359f663cf3_64 later := reached_later h le
example : ¬ check_b7359f663cf3_64 20260430 ∧ check_b7359f663cf3_64 20260501 := by
  unfold check_b7359f663cf3_64 reached
  decide

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文
第三十七条　违反本条例规定，有下列行为之一的，由风景名胜区管理机构或者县级以上人民政府生态环境主管部门责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下的罚款：
（一）在风景名胜区内进行开山、采石、开矿等破坏景观、植被、地形地貌的活动的；
（二）在风景名胜区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的；
（三）在核心景区内建设宾馆、招待所、培训中心、疗养院、会所以及与风景名胜资源保护无关的其他建筑物的。
县级以上地方人民政府及其有关主管部门批准实施本条第一款规定的行为的，对负有责任的领导人员和其他直接责任人员依法给予降级或者撤职的处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_f177ee929501_37 := inBand 50000000 100000000
theorem rule_f177ee929501_37 (fen : Nat) :
    check_f177ee929501_37 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_f177ee929501_37 49999999, check_f177ee929501_37 50000000, check_f177ee929501_37 100000000, check_f177ee929501_37 100000001) =
    (false, true, true, false) := by decide

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文
第三十八条　违反本条例规定，个人在风景名胜区内进行开荒、修坟立碑等破坏景观、植被、地形地貌的活动的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，处以一千元以上三千元以下的罚款；情节严重的，处以五千元以上一万元以下的罚款。
违反本条例规定，在景物、设施上刻划、涂污或者在风景名胜区内乱扔垃圾的，由风景名胜区管理机构责令恢复原状或者采取其他补救措施，处五十元的罚款；刻划、涂污或者以其他方式故意损坏国家保护的文物、名胜古迹的，按照治安管理处罚法的有关规定予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_f177ee929501_38 := inBand 100000 300000
theorem rule_f177ee929501_38 (fen : Nat) :
    check_f177ee929501_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_f177ee929501_38 99999, check_f177ee929501_38 100000, check_f177ee929501_38 300000, check_f177ee929501_38 300001) =
    (false, true, true, false) := by decide

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文
第四十条　违反本条例规定，有下列行为之一的，由风景名胜区管理机构责令改正，处以五十元以上一百元以下的罚款；情节严重的，处以五百元以上一千元以下的罚款：
（一）在指定地点、区域外，揽客、兜售商品的；
（二）在风景名胜区内圈占摄影、摄像位置或者向自行摄影、摄像的游客收取费用的。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_f177ee929501_40 := inBand 5000 10000
theorem rule_f177ee929501_40 (fen : Nat) :
    check_f177ee929501_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_f177ee929501_40 4999, check_f177ee929501_40 5000, check_f177ee929501_40 10000, check_f177ee929501_40 10001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第二十条　开办小作坊应当符合下列条件：
（一）有独立的生产加工场所，场所面积与生产加工能力相适应，布局符合工艺流程要求；
（二）具备与生产加工食品品种、规模相适应的设备设施以及卫生防护设施，有相应的消毒、更衣、照明、通风、防腐、防尘、防蝇、防鼠、防虫、洗涤和处理废水、油烟以及存放垃圾和废弃物的设备设施；
（三）有食品安全管理人员和保证食品安全的管理制度。
全部条件 · 「开办小作坊应当符合下列条件：」
-/
def check_aa22771d1c87_20 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_aa22771d1c87_20 (x1 x2 x3 : Bool) :
    check_aa22771d1c87_20 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_aa22771d1c87_20, and_assoc]
example : (check_aa22771d1c87_20 true true true, check_aa22771d1c87_20 true true false, check_aa22771d1c87_20 false true true) =
    (true, false, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第二十六条　开办小餐饮应当符合下列条件：
（一）有固定经营场所，场所面积与经营食品品种、数量相适应，各功能区布局合理；
（二）采光、照明、通风等符合国家卫生标准和要求；
（三）厨房粗加工、烹饪、餐具用具清洗消毒、食品原辅料贮存区域等场所分区明确，防止交叉污染；操作间与就餐场所、卫生间有效隔离；
（四）配备有效的冷藏、洗涤、消毒、油烟净化、防尘、防蝇、防鼠、防虫设施，以及处理废水、存放餐厨废弃物的容器或者设施；
（五）有保证食品安全的人员和管理制度。
全部条件 · 「开办小餐饮应当符合下列条件：」
-/
def check_aa22771d1c87_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_aa22771d1c87_26 (x1 x2 x3 x4 x5 : Bool) :
    check_aa22771d1c87_26 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_aa22771d1c87_26, and_assoc]
example : (check_aa22771d1c87_26 true true true true true, check_aa22771d1c87_26 true true true true false, check_aa22771d1c87_26 false true true true true) =
    (true, false, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第五十一条　小作坊、小餐饮未取得登记证从事食品生产经营活动的，由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的食品，以及用于违法生产加工的工具、设备、原料等物品。对小作坊违法生产经营的食品货值金额不足一万元的，并处一万元以上二万元以下罚款，货值金额一万元以上的，并处二万元以上五万元以下罚款；对小餐饮并处一千元以上三千元以下罚款。
小摊点未取得备案卡从事食品经营活动的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，没收违法所得和违法经营的食品，并处五百元以上一千元以下罚款；情节严重的，没收用于违法经营的工具、设备、原料等物品。
城市建成区户外公共场所未取得备案卡的小摊点，由设区的市、县级人民政府确定的部门依照前款规定进行处罚。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_aa22771d1c87_51 := inBand 1000000 2000000
theorem rule_aa22771d1c87_51 (fen : Nat) :
    check_aa22771d1c87_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_aa22771d1c87_51 999999, check_aa22771d1c87_51 1000000, check_aa22771d1c87_51 2000000, check_aa22771d1c87_51 2000001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第五十二条　违反本条例第十二条规定，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，对小作坊、小餐饮处一千元以上五千元以下罚款，对小摊点处二百元以上一千元以下罚款；情节严重的，责令停产停业，直至吊销登记证、取消备案卡。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_aa22771d1c87_52 := inBand 100000 500000
theorem rule_aa22771d1c87_52 (fen : Nat) :
    check_aa22771d1c87_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_aa22771d1c87_52 99999, check_aa22771d1c87_52 100000, check_aa22771d1c87_52 500000, check_aa22771d1c87_52 500001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第五十三条　违反本条例第十三条第一项至第五项规定，尚不构成犯罪的，由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品。对小作坊并处二万元以上五万元以下罚款，对小餐饮并处一万元以上二万元以下罚款，对小摊点并处一千元以上五千元以下罚款；情节严重的，责令停产停业，直至吊销登记证、取消备案卡。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_aa22771d1c87_53 := inBand 2000000 5000000
theorem rule_aa22771d1c87_53 (fen : Nat) :
    check_aa22771d1c87_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_aa22771d1c87_53 1999999, check_aa22771d1c87_53 2000000, check_aa22771d1c87_53 5000000, check_aa22771d1c87_53 5000001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第五十四条　违反本条例第十三条第六项至第十三项规定，尚不构成犯罪的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得和违法生产经营的食品。对小作坊并处五千元以上二万元以下罚款，对小餐饮并处一千元以上五千元以下罚款，对小摊点并处二百元以上一千元以下罚款；情节严重的，责令停产停业，直至吊销登记证、取消备案卡，并可以没收用于违法生产经营的工具、设备、原料等物品。
违反第十三条第十四项规定，尚不构成犯罪的，没收违法所得和违法生产经营的食品、食品添加剂。对小作坊、小餐饮并处二千元以上一万元以下罚款，对小摊点并处一千元以上五千元以下罚款；情节严重的，责令停产停业，直至吊销登记证、取消备案卡，并可以没收违法生产经营的工具、设备、原料等物品。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_aa22771d1c87_54 := inBand 500000 2000000
theorem rule_aa22771d1c87_54 (fen : Nat) :
    check_aa22771d1c87_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_aa22771d1c87_54 499999, check_aa22771d1c87_54 500000, check_aa22771d1c87_54 2000000, check_aa22771d1c87_54 2000001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第五十五条　违反本条例第十三条第十五项规定，由县级以上人民政府市场监督管理部门给予警告，责令召回并改正；拒不改正的，对小作坊处五百元以上一千元以下罚款，对小餐饮处二百元以上五百元以下罚款，对小摊点处二百元以下罚款。
生产经营的食品标签存在瑕疵但不影响食品安全且不会对消费者造成误导的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，对小作坊、小餐饮处五百元以下罚款，对小摊点给予警告，并可以处一百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_aa22771d1c87_55 := inBand 50000 100000
theorem rule_aa22771d1c87_55 (fen : Nat) :
    check_aa22771d1c87_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_aa22771d1c87_55 49999, check_aa22771d1c87_55 50000, check_aa22771d1c87_55 100000, check_aa22771d1c87_55 100001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第五十六条　违反本条例第十四条第二款规定，未取得有效健康证明从事食品生产经营活动的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，对小作坊、小餐饮处二百元以上五百元以下罚款，对小摊点处二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_aa22771d1c87_56 := inBand 20000 50000
theorem rule_aa22771d1c87_56 (fen : Nat) :
    check_aa22771d1c87_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_aa22771d1c87_56 19999, check_aa22771d1c87_56 20000, check_aa22771d1c87_56 50000, check_aa22771d1c87_56 50001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第五十七条　违反本条例第十五条规定，隐瞒真实情况或者以提交虚假材料等不正当手段获取登记证、备案卡的，由原发证机关撤销登记证、取消备案卡，由县级以上人民政府市场监督管理部门按照本条例第五十一条第一款、第二款规定给予处罚。
伪造、冒用登记证、备案卡的，由县级以上人民政府市场监督管理部门按照本条例第五十一条第一款、第二款规定给予处罚。
出租、出借或者以其他形式转让登记证、备案卡的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，对小作坊、小餐饮处一千元以上三千元以下罚款，对小摊点处二百元以上五百元以下罚款；情节严重的，吊销登记证、取消备案卡。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_aa22771d1c87_57 := inBand 100000 300000
theorem rule_aa22771d1c87_57 (fen : Nat) :
    check_aa22771d1c87_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_aa22771d1c87_57 99999, check_aa22771d1c87_57 100000, check_aa22771d1c87_57 300000, check_aa22771d1c87_57 300001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第五十九条　违反本条例第十八条规定，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，对小作坊、小餐饮处五百元以上二千元以下罚款，对小摊点处一百元以上三百元以下罚款。
小餐饮、小摊点履行了本条例第十八条规定进货查验等义务，有充分证据证明其不知道所采购的食品等不符合食品安全标准，并能如实说明其进货来源且有有效凭证的，可以免予处罚，但应当依法没收其不符合食品安全标准的食品。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_aa22771d1c87_59 := inBand 50000 200000
theorem rule_aa22771d1c87_59 (fen : Nat) :
    check_aa22771d1c87_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_aa22771d1c87_59 49999, check_aa22771d1c87_59 50000, check_aa22771d1c87_59 200000, check_aa22771d1c87_59 200001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第六十条　违反本条例第二十三条、第二十九条、第三十三条规定，由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的食品。违法生产经营的食品货值金额不足二千元的，对小作坊处五千元以上一万元以下罚款，对小餐饮处一千元以上三千元以下罚款，对小摊点处二百元以上五百元以下罚款；货值金额二千元以上的，处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销登记证、取消备案卡，并可以没收用于违法生产经营的工具、设备、原料等物品。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_aa22771d1c87_60 := inBand 500000 1000000
theorem rule_aa22771d1c87_60 (fen : Nat) :
    check_aa22771d1c87_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_aa22771d1c87_60 499999, check_aa22771d1c87_60 500000, check_aa22771d1c87_60 1000000, check_aa22771d1c87_60 1000001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第六十二条　违反本条例第四十条规定，集中交易市场开办者、柜台出租者、展销会举办者未履行检查、报告等义务的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得，并处二千元以上二万元以下罚款；使消费者的合法权益受到损害的，应当与小作坊、小餐饮、小摊点承担连带责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_aa22771d1c87_62 := inBand 200000 2000000
theorem rule_aa22771d1c87_62 (fen : Nat) :
    check_aa22771d1c87_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_aa22771d1c87_62 199999, check_aa22771d1c87_62 200000, check_aa22771d1c87_62 2000000, check_aa22771d1c87_62 2000001) =
    (false, true, true, false) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第六十六条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_aa22771d1c87_66 := reached 20260501
theorem rule_aa22771d1c87_66 (d : Nat) (h : check_aa22771d1c87_66 d) (later : Nat) (le : d ≤ later) :
    check_aa22771d1c87_66 later := reached_later h le
example : ¬ check_aa22771d1c87_66 20260430 ∧ check_aa22771d1c87_66 20260501 := by
  unfold check_aa22771d1c87_66 reached
  decide

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文
第八十条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_c3cbbfd622d8_80 := reached 20210901
theorem rule_c3cbbfd622d8_80 (d : Nat) (h : check_c3cbbfd622d8_80 d) (later : Nat) (le : d ≤ later) :
    check_c3cbbfd622d8_80 later := reached_later h le
example : ¬ check_c3cbbfd622d8_80 20210831 ∧ check_c3cbbfd622d8_80 20210901 := by
  unfold check_c3cbbfd622d8_80 reached
  decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文
第十七条　禁止下列危害轨道快线设施设备安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、通风亭、冷却塔、变电站、管线等；
（二）损坏车辆、机电、电缆、自动售检票等设备，干扰通信信号、视频监控设备等；
（三）擅自在高架桥梁及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（四）损坏或者擅自移动、遮挡标志标识、监控设备、安全防护设备；
（五）危害轨道快线设施设备安全的其他行为。
禁止行为 · 「禁止下列危害轨道快线设施设备安全的行为：」
-/
def check_0c61d0d66c1f_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0c61d0d66c1f_17 (x1 x2 x3 x4 x5 : Bool) :
    check_0c61d0d66c1f_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0c61d0d66c1f_17, and_assoc]
example : (check_0c61d0d66c1f_17 false false false false false, check_0c61d0d66c1f_17 false false false false true, check_0c61d0d66c1f_17 true false false false false) =
    (false, true, true) := by decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文
第三十六条　违反本条例规定，运营单位有下列行为之一的，由雄安新区或者轨道快线沿线设区的市、县级人民政府交通运输主管部门责令限期改正；逾期未改正的，处五千元以上三万元以下的罚款，并可以对其主要负责人处一万元以下的罚款：
（一）未向社会公布运营服务质量承诺或者定期报告履行情况；
（二）未对安全保护区开展安全巡查；
（三）进行改建、扩建、设施设备重大养护维修、更新改造或者系统调试等作业，未制定安全防护方案；
（四）未按照规定开展内部运营安全检查；
（五）未按照规定报告轨道快线运营情况，或者未及时处置运营安全事故；
（六）未依法履行安全检查主体责任；
（七）未按照规定发布运营信息。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_0c61d0d66c1f_36 := inBand 500000 3000000
theorem rule_0c61d0d66c1f_36 (fen : Nat) :
    check_0c61d0d66c1f_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_0c61d0d66c1f_36 499999, check_0c61d0d66c1f_36 500000, check_0c61d0d66c1f_36 3000000, check_0c61d0d66c1f_36 3000001) =
    (false, true, true, false) := by decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文
第三十七条　违反本条例第十二条规定，作业单位有下列行为之一的，由雄安新区或者轨道快线沿线设区的市、县级人民政府交通运输主管部门责令改正，暂时停止作业：
（一）未征得运营单位同意进行作业的；
（二）未制定和落实安全防护方案的；
（三）未在作业过程中对作业影响区域进行动态监测或者未及时消除发现的安全隐患的；
（四）作业完工后未及时组织评估并报送评估结果，或者未按照评估结果立即采取措施消除影响的。
有前款第一项至第三项行为之一的，可以处五万元以下的罚款；拒不改正的，责令停止作业，处五万元以上二十万元以下的罚款；造成轨道快线设施设备损坏或者影响运营安全的，处二十万元以上一百万元以下的罚款。有第四项行为的，处二千元以上二万元以下的罚款；情节严重的，处二万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_0c61d0d66c1f_37 := inBand 5000000 20000000
theorem rule_0c61d0d66c1f_37 (fen : Nat) :
    check_0c61d0d66c1f_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_0c61d0d66c1f_37 4999999, check_0c61d0d66c1f_37 5000000, check_0c61d0d66c1f_37 20000000, check_0c61d0d66c1f_37 20000001) =
    (false, true, true, false) := by decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文
第四十二条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_0c61d0d66c1f_42 := reached 20260701
theorem rule_0c61d0d66c1f_42 (d : Nat) (h : check_0c61d0d66c1f_42 d) (later : Nat) (le : d ≤ later) :
    check_0c61d0d66c1f_42 later := reached_later h le
example : ¬ check_0c61d0d66c1f_42 20260630 ∧ check_0c61d0d66c1f_42 20260701 := by
  unfold check_0c61d0d66c1f_42 reached
  decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第五十二条　白洋淀流域县级以上人民政府及其有关部门应当对非法排污、设障、捕捞、养殖、采砂、采矿、围垦、侵占水域岸线等活动进行清理整治，防止水域污染、水土流失、河道淤积，维护堤防安全，保持河道通畅。在白洋淀流域内禁止下列行为：
（一）在河道管理范围内建设妨碍行洪的建筑物、构筑物，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪活动；
（二）在行洪河道内种植阻碍行洪的林木和高秆作物；
（三）破坏、侵占、毁损水库大坝、堤防、水闸、护岸、抽水站、排水渠系等防洪工程和水文、通信设施以及防汛备用器材、物料等物资；
（四）在水工程保护范围内从事影响水工程运行或者危害水工程安全的爆破、打井、采砂、采石、取土等活动；
（五）围湖、围淀造地，擅自围垦河道或者围堰筑坝；
（六）法律法规规定的其他违法行为。
禁止行为 · 「在白洋淀流域内禁止下列行为：」
-/
def check_907bf1a50a3d_52 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_907bf1a50a3d_52 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_907bf1a50a3d_52 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_907bf1a50a3d_52, and_assoc]
example : (check_907bf1a50a3d_52 false false false false false false, check_907bf1a50a3d_52 false false false false false true, check_907bf1a50a3d_52 true false false false false false) =
    (false, true, true) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第七十七条　有下列情形之一的，省人民政府生态环境、水行政主管部门应当会同有关部门约谈该地区人民政府的主要负责人，要求其采取措施及时整改，并将约谈情况向社会公开：
（一）未完成生态环境质量改善目标的；
（二）超过重点污染物排放总量控制指标的；
（三）发生重大、特别重大生态环境事件的；
（四）入河排污口问题突出，对水环境保护目标造成严重影响的；
（五）存在公众反映强烈、影响社会稳定的突出生态环境问题的；
（六）未落实防洪排涝规划，推进防洪排涝工程建设不力，存在突出问题的；
（七）围湖围淀造地、围垦河道或者围堰筑坝问题严重的；
（八）其他依法应当约谈的情形。
任一情形 · 「有下列情形之一的，省人民政府生态环境、水行政主管部门应当会同有关部门约谈该地区人民政府的主要负责人，要求其采取措施及时整改，并将约谈情况向社会公开：」
-/
def check_907bf1a50a3d_77 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_907bf1a50a3d_77 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_907bf1a50a3d_77 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_907bf1a50a3d_77, and_assoc]
example : (check_907bf1a50a3d_77 false false false false false false false false, check_907bf1a50a3d_77 false false false false false false false true, check_907bf1a50a3d_77 true false false false false false false false) =
    (false, true, true) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第八十三条　违反本条例第二十四条第一项至第八项规定的，由生态环境主管部门责令停止违法行为，并限期采取治理措施，消除污染；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
违反本条例第二十四条第二项、第四项、第五项规定的，处十万元以上二十万元以下的罚款；违反本条例第二十四条第一项、第三项、第六项、第七项、第八项规定的，处五十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第二十三条第二款、第二十四条第九项规定的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处五十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_907bf1a50a3d_83 := inBand 10000000 20000000
theorem rule_907bf1a50a3d_83 (fen : Nat) :
    check_907bf1a50a3d_83 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_907bf1a50a3d_83 9999999, check_907bf1a50a3d_83 10000000, check_907bf1a50a3d_83 20000000, check_907bf1a50a3d_83 20000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第八十五条　违反本条例规定，企业事业单位和其他生产经营者超过许可排放浓度、许可排放量排放污染物或者未取得排污许可证排放污染物的，由生态环境主管部门责令改正或者限制生产、停产整治，并处五十万元以上一百万元以下的罚款；情节严重的，除依法吊销排污许可证以外，还应报经有批准权的人民政府批准，责令停业、关闭。
在饮用水水源保护区内设置排污口的，由县级以上人民政府责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整治。
除前款规定外，违反本条例规定设置排污口的，由生态环境主管部门责令限期拆除，并处五万元以上十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，并处二十万元以上五十万元以下的罚款；情节严重的，责令停产整治。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_907bf1a50a3d_85 := inBand 5000000 10000000
theorem rule_907bf1a50a3d_85 (fen : Nat) :
    check_907bf1a50a3d_85 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_907bf1a50a3d_85 4999999, check_907bf1a50a3d_85 5000000, check_907bf1a50a3d_85 10000000, check_907bf1a50a3d_85 10000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第八十六条　违反本条例规定，擅自倾倒、堆放、丢弃、遗撒城镇污水处理设施产生的污泥和处理后的污泥的，由城镇排水主管部门责令改正，处二十万元以上二百万元以下的罚款，对直接负责的主管人员和其他直接责任人员处二万元以上十万元以下的罚款；造成严重后果的，处二百万元以上五百万元以下的罚款，对直接负责的主管人员和其他直接责任人员处五万元以上五十万元以下的罚款；拒不改正的，城镇排水主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_907bf1a50a3d_86 := inBand 20000000 200000000
theorem rule_907bf1a50a3d_86 (fen : Nat) :
    check_907bf1a50a3d_86 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_907bf1a50a3d_86 19999999, check_907bf1a50a3d_86 20000000, check_907bf1a50a3d_86 200000000, check_907bf1a50a3d_86 200000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第八十七条　违反本条例规定，在白洋淀内违规修筑围堤围埝及其道路的，由县级以上人民政府水行政等有关部门责令停止违法行为，限期拆除有关设施；拒不停止违法行为的，处五万元以上十万元以下的罚款，并依法予以拆除。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_907bf1a50a3d_87 := inBand 5000000 10000000
theorem rule_907bf1a50a3d_87 (fen : Nat) :
    check_907bf1a50a3d_87 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_907bf1a50a3d_87 4999999, check_907bf1a50a3d_87 5000000, check_907bf1a50a3d_87 10000000, check_907bf1a50a3d_87 10000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第八十八条　违反本条例规定，将船舶残油、废油排入白洋淀及其周边水体的，由县级以上人民政府海事管理机构、渔业主管部门按照职责分工责令停止违法行为，并处五万元以上十万元以下的罚款；造成水污染的,责令限期采取治理措施，消除污染，并处十万元以上二十万元以下的罚款；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_907bf1a50a3d_88 := inBand 5000000 10000000
theorem rule_907bf1a50a3d_88 (fen : Nat) :
    check_907bf1a50a3d_88 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_907bf1a50a3d_88 4999999, check_907bf1a50a3d_88 5000000, check_907bf1a50a3d_88 10000000, check_907bf1a50a3d_88 10000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第八十九条　违反本条例规定，擅自建设旅游设施的，由县级以上人民政府自然资源和城乡规划等有关主管部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，并处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
违反本条例规定，在白洋淀旅游景区、景点随意弃置和堆放垃圾的，由县级以上人民政府有关部门责令改正，对单位处十万元以上五十万元以下的罚款；个人有该项行为的，责令改正，处二百元以上五百元以下的罚款。有违法所得的，予以没收。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_907bf1a50a3d_89 := inBand 10000000 50000000
theorem rule_907bf1a50a3d_89 (fen : Nat) :
    check_907bf1a50a3d_89 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_907bf1a50a3d_89 9999999, check_907bf1a50a3d_89 10000000, check_907bf1a50a3d_89 50000000, check_907bf1a50a3d_89 50000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第九十一条　违反本条例规定，未对穿、跨、临河湖以及穿堤的桥梁、码头、道路、渡口、管道、缆线、取水、排水、监测等工程设施进行日常检查和维护的，由县级以上人民政府水行政主管部门责令限期改正，逾期不改正的，处五千元以上一万元以下的罚款。发现危害堤坝安全、影响河势稳定、妨碍行洪畅通等情况，未及时进行整改、消除隐患的，由县级以上人民政府水行政主管部门责令限期改正，逾期不改正的，由水行政主管部门代为消除隐患，所需费用由违法者承担，并处二万元以上五万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_907bf1a50a3d_91 := inBand 500000 1000000
theorem rule_907bf1a50a3d_91 (fen : Nat) :
    check_907bf1a50a3d_91 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_907bf1a50a3d_91 499999, check_907bf1a50a3d_91 500000, check_907bf1a50a3d_91 1000000, check_907bf1a50a3d_91 1000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第九十二条　违反本条例规定，在蓄滞洪区内建设非防洪排涝建设项目，未编制洪水影响评价报告或者洪水影响评价报告未经审查批准开工建设的，由县级以上人民政府水行政主管部门责令限期改正；逾期不改正的，处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_907bf1a50a3d_92 := inBand 2000000 5000000
theorem rule_907bf1a50a3d_92 (fen : Nat) :
    check_907bf1a50a3d_92 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_907bf1a50a3d_92 1999999, check_907bf1a50a3d_92 2000000, check_907bf1a50a3d_92 5000000, check_907bf1a50a3d_92 5000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第九十四条　违反本条例规定，在河道管理范围内建设妨碍行洪的建筑物、构筑物，或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动的，由县级以上人民政府水行政主管部门依法责令停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法者负担，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_907bf1a50a3d_94 := inBand 5000000 10000000
theorem rule_907bf1a50a3d_94 (fen : Nat) :
    check_907bf1a50a3d_94 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_907bf1a50a3d_94 4999999, check_907bf1a50a3d_94 5000000, check_907bf1a50a3d_94 10000000, check_907bf1a50a3d_94 10000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第九十六条　违反本条例规定，未经批准，擅自引进外来物种或者其他非本地物种种质资源的，由县级以上人民政府有关部门根据职责分工，予以没收，并处十万元以上二十五万元以下的罚款。
未经批准，擅自释放或者丢弃外来物种、其他非本地物种种质资源的，由县级以上人民政府有关部门根据职责分工，责令限期捕回、找回，处二万元以上五万元以下的罚款。
罚款区间 · 「十万元以上二十五万元以下的罚款」
-/
def check_907bf1a50a3d_96 := inBand 10000000 25000000
theorem rule_907bf1a50a3d_96 (fen : Nat) :
    check_907bf1a50a3d_96 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 15000000 :=
  offset_iff 10000000 25000000 fen (by decide)
example : (check_907bf1a50a3d_96 9999999, check_907bf1a50a3d_96 10000000, check_907bf1a50a3d_96 25000000, check_907bf1a50a3d_96 25000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第九十七条　违反本条例规定，以拖延、围堵、滞留执法人员等方式拒绝、阻挠、妨碍生态环境主管部门或者其他行使监督管理权的部门的监督检查，或者在接受监督检查时弄虚作假的，由生态环境主管部门或者其他行使监督管理权的部门责令改正，并处五万元以上十万元以下的罚款；情节严重的，并处十万元以上二十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，处二万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_907bf1a50a3d_97 := inBand 5000000 10000000
theorem rule_907bf1a50a3d_97 (fen : Nat) :
    check_907bf1a50a3d_97 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_907bf1a50a3d_97 4999999, check_907bf1a50a3d_97 5000000, check_907bf1a50a3d_97 10000000, check_907bf1a50a3d_97 10000001) =
    (false, true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第一百条　本条例自2021年4月1日起施行。
施行日 · 「本条例自2021年4月1日起施行。」
-/
def check_907bf1a50a3d_100 := reached 20210401
theorem rule_907bf1a50a3d_100 (d : Nat) (h : check_907bf1a50a3d_100 d) (later : Nat) (le : d ≤ later) :
    check_907bf1a50a3d_100 later := reached_later h le
example : ¬ check_907bf1a50a3d_100 20210331 ∧ check_907bf1a50a3d_100 20210401 := by
  unfold check_907bf1a50a3d_100 reached
  decide

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文
第六十条　违反本条例规定，实施可能对鸟类生活习性和栖息环境造成危害的噪音侵害、光侵害、食物污染、违规投喂等行为，危及鸟类栖息繁衍的，由县级以上人民政府有关部门责令改正，并处五千元以上一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
违反本条例规定，捡拾鸟蛋（卵）、破坏鸟巢的由县级以上人民政府有关部门责令限期改正，并处五百元以上一千元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_98953e5f8e97_60 := inBand 500000 1000000
theorem rule_98953e5f8e97_60 (fen : Nat) :
    check_98953e5f8e97_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_98953e5f8e97_60 499999, check_98953e5f8e97_60 500000, check_98953e5f8e97_60 1000000, check_98953e5f8e97_60 1000001) =
    (false, true, true, false) := by decide

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文
第六十一条　违反本条例规定，开（围）垦、填埋自然湿地的，由县级以上人民政府有关部门责令停止违法行为，限期进行湿地修复或者采取其他补救措施，没收违法所得，并按照破坏湿地面积，处每平方米五百元以上五千元以下的罚款；破坏国家重要湿地的，并按照破坏湿地面积，处每平方米一千元以上一万元以下的罚款。
违反本条例规定，排干自然湿地或者永久性截断自然湿地水源的，由县级以上人民政府有关部门责令停止违法行为，限期进行湿地修复或者采取其他补救措施，没收违法所得，并处五万元以上五十万元以下的罚款；造成严重后果的，并处五十万元以上一百万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_98953e5f8e97_61 := inBand 50000 500000
theorem rule_98953e5f8e97_61 (fen : Nat) :
    check_98953e5f8e97_61 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_98953e5f8e97_61 49999, check_98953e5f8e97_61 50000, check_98953e5f8e97_61 500000, check_98953e5f8e97_61 500001) =
    (false, true, true, false) := by decide

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文
第六十二条　违反本条例规定，在自然保护区内从事水产、畜禽等规模性养殖活动的，由县级以上人民政府有关部门责令停止违法行为，限期采取治理措施、消除污染，拒不采取措施的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_98953e5f8e97_62 := inBand 1000000 5000000
theorem rule_98953e5f8e97_62 (fen : Nat) :
    check_98953e5f8e97_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_98953e5f8e97_62 999999, check_98953e5f8e97_62 1000000, check_98953e5f8e97_62 5000000, check_98953e5f8e97_62 5000001) =
    (false, true, true, false) := by decide

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文
第六十四条　违反本条例规定，擅自引进外来物种的，由县级以上人民政府有关部门没收引进的外来物种，并处五万元以上二十五万元以下的罚款；擅自释放或者丢弃外来物种的，由县级以上人民政府有关部门责令限期捕回、找回释放或者丢弃的外来物种，并处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上二十五万元以下的罚款」
-/
def check_98953e5f8e97_64 := inBand 5000000 25000000
theorem rule_98953e5f8e97_64 (fen : Nat) :
    check_98953e5f8e97_64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 20000000 :=
  offset_iff 5000000 25000000 fen (by decide)
example : (check_98953e5f8e97_64 4999999, check_98953e5f8e97_64 5000000, check_98953e5f8e97_64 25000000, check_98953e5f8e97_64 25000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
