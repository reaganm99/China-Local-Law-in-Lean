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

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第四十七条　违反本条例第三十二条规定，招标人以发出中标通知书为条件，向中标人提出背离招标和投标文件内容要求的，责令改正，可并处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_14484e8f536d_47 := inBand 1000000 5000000
theorem rule_14484e8f536d_47 (fen : Nat) :
    check_14484e8f536d_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_14484e8f536d_47 999999, check_14484e8f536d_47 1000000, check_14484e8f536d_47 5000000, check_14484e8f536d_47 5000001) =
    (false, true, true, false) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文
第七条　根据公共利益需要，有下列情形之一，确需征收房屋的，由市、县级人民政府作出房屋征收决定：
（一）国防和外交的需要；
（二）由政府组织实施的能源、交通、水利等基础设施建设的需要；
（三）由政府组织实施的科技、教育、文化、卫生、体育、环境和资源保护、防灾减灾、文物保护、社会福利、市政公用等公共事业的需要；
（四）由政府组织实施的保障性安居工程建设的需要；
（五）由政府依照城乡规划法有关规定组织实施的对危房集中、基础设施落后等地段进行旧城区改建的需要；
（六）法律、行政法规规定的其他公共利益的需要。
任一情形 · 「根据公共利益需要，有下列情形之一，确需征收房屋的，由市、县级人民政府作出房屋征收决定：」
-/
def check_22082081f069_7 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_22082081f069_7 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_22082081f069_7 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_22082081f069_7, and_assoc]
example : (check_22082081f069_7 false false false false false false, check_22082081f069_7 false false false false false true, check_22082081f069_7 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文
第十一条　房屋征收范围确定并公布后，不得在房屋征收范围内实施新建、扩建、改建房屋及其附属物和改变房屋、土地用途等行为；违反规定实施的部分，不予补偿。
房屋征收部门应当将前款所列事项书面通知有关部门暂停办理相关手续。暂停办理相关手续的书面通知应当载明暂停期限。暂停期限最长不得超过一年。
房屋征收范围确定并公布后，有下列行为之一的，不增加补偿：
（一）房屋转让、分割、赠与；
（二）新增、变更工商营业登记；
（三）迁入户口或者分户；
（四）其他为增加补偿费用实施的不当行为。
任一情形 · 「房屋征收范围确定并公布后，有下列行为之一的，不增加补偿：」
-/
def check_22082081f069_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_22082081f069_11 (x1 x2 x3 x4 : Bool) :
    check_22082081f069_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_22082081f069_11, and_assoc]
example : (check_22082081f069_11 false false false false, check_22082081f069_11 false false false true, check_22082081f069_11 true false false false) =
    (false, true, true) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文
第十二条　房屋征收部门应当对房屋征收范围内的房屋权属、区位、用途、建筑面积等进行调查登记。被征收人应当予以配合。
被征收人对调查登记工作不予配合的，房屋征收部门按照房屋权属登记档案进行登记。
调查登记工作结束后，调查结果应当在房屋征收范围内公示，公示期不得少于七日。对调查结果有异议的，应当在公示期内向房屋征收部门提出书面核实申请，房屋征收部门应当在受理申请后十五日内予以核实并告知申请人。
征收范围内的房屋设定有抵押权的，房屋征收部门应当告知抵押权人。
日数余量 · 「十五日内」
-/
def check_22082081f069_12 := remaining .day 15
theorem rule_22082081f069_12 (used : Nat) :
    (∃ r : Int, check_22082081f069_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_22082081f069_12 .day 14, check_22082081f069_12 .day 15, check_22082081f069_12 .day 16, check_22082081f069_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文
第二十条　市、县级人民政府应当根据确定的征收补偿方案、社会稳定风险评估报告和征收补偿费用到位情况等作出房屋征收决定。房屋征收决定涉及被征收人数量较多的，应当经市、县级人民政府常务会议讨论决定。
房屋征收决定作出后，应当于三日内在政府及部门网站等媒体和房屋征收范围内显著位置予以公告。
房屋征收决定公告应当载明征收目的、征收范围、征收实施单位、征收补偿方案、签约期限，行政复议和行政诉讼权利以及禁止在征收范围内实施的行为等事项。
日数余量 · 「三日内」
-/
def check_22082081f069_20 := remaining .day 3
theorem rule_22082081f069_20 (used : Nat) :
    (∃ r : Int, check_22082081f069_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_22082081f069_20 .day 2, check_22082081f069_20 .day 3, check_22082081f069_20 .day 4, check_22082081f069_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文
第二十六条　房地产价格评估机构由被征收人协商选定。房屋征收决定公告后十五日内仍不能协商选定的，由房屋征收部门组织被征收人投票决定或者通过摇号、抽签等随机选定方式确定。
投票确定房地产价格评估机构的，应当有三分之二以上的被征收人参加，并获得参加投票的被征收人的半数以上选票。投票不能确定的，可以采取摇号、抽签等随机选定方式确定。投票确定或者随机确定房地产价格评估机构应当由公证机构现场公证。
日数余量 · 「十五日内」
-/
def check_22082081f069_26 := remaining .day 15
theorem rule_22082081f069_26 (used : Nat) :
    (∃ r : Int, check_22082081f069_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_22082081f069_26 .day 14, check_22082081f069_26 .day 15, check_22082081f069_26 .day 16, check_22082081f069_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文
第四十一条　实施房屋征收应当先补偿、后搬迁。有下列情形之一的，被征收人应当依法履行搬迁义务：
（一）实行货币补偿的，补偿款已经足额存储、被征收人可以自主支取的；
（二）实行现房产权调换，市、县级人民政府已经确定了产权调换房源，被征收人搬迁完毕后可实际办理房屋交付的；
（三）实行期房产权调换，市、县级人民政府已经确定了产权调换房源，在被征收人搬迁完毕、产权调换房屋竣工验收合格后可按约定交付房屋，且已支付临时安置费或者提供临时周转用房的。
任一情形 · 「有下列情形之一的，被征收人应当依法履行搬迁义务：」
-/
def check_22082081f069_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_22082081f069_41 (x1 x2 x3 : Bool) :
    check_22082081f069_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_22082081f069_41, and_assoc]
example : (check_22082081f069_41 false false false, check_22082081f069_41 false false true, check_22082081f069_41 true false false) =
    (false, true, true) := by decide

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文
第十三条　土地违法案件的立案，应当符合下列条件：
（一）有违反土地管理法律、法规、规章的事实；
（二）依照土地管理法律、法规、规章的规定应当追究法律责任；
（三）属于本部门管辖或上级指定、交办的。
全部条件 · 「土地违法案件的立案，应当符合下列条件：」
-/
def check_adafe324f6f5_13 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_adafe324f6f5_13 (x1 x2 x3 : Bool) :
    check_adafe324f6f5_13 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_adafe324f6f5_13, and_assoc]
example : (check_adafe324f6f5_13 true true true, check_adafe324f6f5_13 true true false, check_adafe324f6f5_13 false true true) =
    (true, false, false) := by decide

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文
第三十三条　省人民政府地方金融主管部门和市（州）、县（市、区）人民政府确定的负责地方金融工作的机构发现地方金融组织存在可能引发金融风险的隐患的，应当对其重点监控，进行风险提示；对已经形成金融风险，严重影响金融秩序和金融稳定的，应当按照规定程序及时报告。省人民政府地方金融主管部门可以责令地方金融组织暂停相关业务，采取查封、扣押地方金融组织经营活动相关的电子信息设备及存储介质、财务账簿、会计凭证、档案资料等措施。
地方金融组织应当及时采取措施，消除风险隐患，妥善处理金融风险，并逐级向省人民政府地方金融主管部门报告有关情况。经省人民政府地方金融主管部门验收通过之日起三日内解除前款规定的有关措施。
日数余量 · 「三日内」
-/
def check_11fdf6b33132_33 := remaining .day 3
theorem rule_11fdf6b33132_33 (used : Nat) :
    (∃ r : Int, check_11fdf6b33132_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_11fdf6b33132_33 .day 2, check_11fdf6b33132_33 .day 3, check_11fdf6b33132_33 .day 4, check_11fdf6b33132_33 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文
第三十九条　违反本条例第十条规定，地方金融组织未以显著方式和通俗易懂的语言文字如实向消费者和投资者披露可能影响其决策的信息和充分提示风险的，由省人民政府地方金融主管部门责令限期改正；逾期拒不改正的，责令停业，并处十万元以上四十万元以下的罚款。
罚款区间 · 「十万元以上四十万元以下的罚款」
-/
def check_11fdf6b33132_39 := inBand 10000000 40000000
theorem rule_11fdf6b33132_39 (fen : Nat) :
    check_11fdf6b33132_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 30000000 :=
  offset_iff 10000000 40000000 fen (by decide)
example : (check_11fdf6b33132_39 9999999, check_11fdf6b33132_39 10000000, check_11fdf6b33132_39 40000000, check_11fdf6b33132_39 40000001) =
    (false, true, true, false) := by decide

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文
第四十条　违反本条例第十一条规定，地方金融组织未按照要求建立业务规则和管理制度的，由省人民政府地方金融主管部门责令限期改正；逾期拒不改正的，处五万元以上二十万元以下的罚款；情节严重的，责令停业。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_11fdf6b33132_40 := inBand 5000000 20000000
theorem rule_11fdf6b33132_40 (fen : Nat) :
    check_11fdf6b33132_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_11fdf6b33132_40 4999999, check_11fdf6b33132_40 5000000, check_11fdf6b33132_40 20000000, check_11fdf6b33132_40 20000001) =
    (false, true, true, false) := by decide

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文
第四十一条　违反本条例第十二条规定，地方金融组织未按照要求报送业务情况、财务会计报告、风险事件情况等重大事项的，由省人民政府地方金融主管部门责令限期改正，处五万元以上二十万元以下的罚款；逾期拒不改正的，责令停业。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_11fdf6b33132_41 := inBand 5000000 20000000
theorem rule_11fdf6b33132_41 (fen : Nat) :
    check_11fdf6b33132_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_11fdf6b33132_41 4999999, check_11fdf6b33132_41 5000000, check_11fdf6b33132_41 20000000, check_11fdf6b33132_41 20000001) =
    (false, true, true, false) := by decide

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文
第四十四条　依照本条例规定对地方金融组织给予行政处罚的，根据具体情形，省人民政府地方金融主管部门可以同时对负有直接责任的股东、董事、监事、高级管理人员和其他直接责任人员给予警告，并处五万元以上二十万元以下的罚款；情节严重的，并处二十万元以上五十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_11fdf6b33132_44 := inBand 5000000 20000000
theorem rule_11fdf6b33132_44 (fen : Nat) :
    check_11fdf6b33132_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_11fdf6b33132_44 4999999, check_11fdf6b33132_44 5000000, check_11fdf6b33132_44 20000000, check_11fdf6b33132_44 20000001) =
    (false, true, true, false) := by decide

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文
第四十五条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_11fdf6b33132_45 := reached 20190701
theorem rule_11fdf6b33132_45 (d : Nat) (h : check_11fdf6b33132_45 d) (later : Nat) (le : d ≤ later) :
    check_11fdf6b33132_45 later := reached_later h le
example : ¬ check_11fdf6b33132_45 20190630 ∧ check_11fdf6b33132_45 20190701 := by
  unfold check_11fdf6b33132_45 reached
  decide

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文
第六十五条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_8e7ec063d542_65 := reached 20250501
theorem rule_8e7ec063d542_65 (d : Nat) (h : check_8e7ec063d542_65 d) (later : Nat) (le : d ≤ later) :
    check_8e7ec063d542_65 later := reached_later h le
example : ¬ check_8e7ec063d542_65 20250430 ∧ check_8e7ec063d542_65 20250501 := by
  unfold check_8e7ec063d542_65 reached
  decide

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文
第三十二条　违反本条例规定，侵占、损毁地质环境保护工程设施、设备的，由县级以上地质矿产行政主管部门责令限期改正，赔偿损失；逾期不改正的，处以1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_875e9e82cd67_32 := inBand 100000 500000
theorem rule_875e9e82cd67_32 (fen : Nat) :
    check_875e9e82cd67_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_875e9e82cd67_32 99999, check_875e9e82cd67_32 100000, check_875e9e82cd67_32 500000, check_875e9e82cd67_32 500001) =
    (false, true, true, false) := by decide

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文
第三十三条　违反本条例规定，未经批准利用地质遗迹，对地质遗迹造成危害或破坏的，由县级以上地质矿产行政主管部门责令停止违法行为，没收非法所得；可并处1万元以上10万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_875e9e82cd67_33 := inBand 1000000 10000000
theorem rule_875e9e82cd67_33 (fen : Nat) :
    check_875e9e82cd67_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_875e9e82cd67_33 999999, check_875e9e82cd67_33 1000000, check_875e9e82cd67_33 10000000, check_875e9e82cd67_33 10000001) =
    (false, true, true, false) := by decide

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文
第三十四条　违反本条例规定，勘查、开采矿产资源和从事工程建设等人为活动造成地质环境破坏或地质灾害的，由县级以上地质矿产行政主管部门责令限期恢复、治理；逾期拒不恢复、治理或者治理不符合要求的，由责令限期治理的地质矿产行政主管部门组织治理，治理费用由责任人承担；并处10万元以上50万元以下的罚款。
罚款区间 · 「10万元以上50万元以下的罚款」
-/
def check_875e9e82cd67_34 := inBand 10000000 50000000
theorem rule_875e9e82cd67_34 (fen : Nat) :
    check_875e9e82cd67_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_875e9e82cd67_34 9999999, check_875e9e82cd67_34 10000000, check_875e9e82cd67_34 50000000, check_875e9e82cd67_34 50000001) =
    (false, true, true, false) := by decide

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文
第四十五条　禁止影响城镇环境卫生的下列行为：
（一）随地吐痰、吐口香糖，乱扔烟蒂、纸屑、果皮及食品包装等废弃物，随地便溺；
（二）从车辆内或者建（构）筑物上向外抛掷杂物、废弃物；
（三）在非指定地点倾倒垃圾、污水、粪便等废弃物或者将废弃物扫入、排入城市排水沟、地下管道；
（四）在非指定区域、指定时间燃放烟花爆竹；
（五）在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
（六）在住宅区内从事产生废气、废水、废渣的经营活动，影响居民正常生活；
（七）占用道路、桥梁、人行天桥、地下通道、广场等公共场地摆摊设点、堆放物料及从事经营性活动。
禁止行为 · 「禁止影响城镇环境卫生的下列行为：」
-/
def check_3b3cf57934b0_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3b3cf57934b0_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3b3cf57934b0_45 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3b3cf57934b0_45, and_assoc]
example : (check_3b3cf57934b0_45 false false false false false false false, check_3b3cf57934b0_45 false false false false false false true, check_3b3cf57934b0_45 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文
第六十一条　城乡环境综合治理行政执法人员应当依法履行监督管理职责，文明、规范执法，不得有下列行为：
（一）不依照法定程序执法；
（二）收缴罚款未出具专用收据；
（三）故意损坏、擅自处理或者侵占当事人物品；
（四）辱骂、殴打当事人；
（五）玩忽职守、滥用职权、徇私舞弊、贪污受贿等其他违法行为。
禁止行为 · 「城乡环境综合治理行政执法人员应当依法履行监督管理职责，文明、规范执法，不得有下列行为：」
-/
def check_3b3cf57934b0_61 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3b3cf57934b0_61 (x1 x2 x3 x4 x5 : Bool) :
    check_3b3cf57934b0_61 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3b3cf57934b0_61, and_assoc]
example : (check_3b3cf57934b0_61 false false false false false, check_3b3cf57934b0_61 false false false false true, check_3b3cf57934b0_61 true false false false false) =
    (false, true, true) := by decide

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文
第六十四条　城乡环境综合治理责任人不履行义务，责任区的容貌秩序、环境卫生未达到有关标准的，予以警告，责令改正；拒不改正的，可以对个人处一百元以上二百元以下罚款，对单位处五百元以上二千元以下罚款，或者建议其上级主管部门对直接责任人及其主管人员给予处分。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_3b3cf57934b0_64 := inBand 10000 20000
theorem rule_3b3cf57934b0_64 (fen : Nat) :
    check_3b3cf57934b0_64 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_3b3cf57934b0_64 9999, check_3b3cf57934b0_64 10000, check_3b3cf57934b0_64 20000, check_3b3cf57934b0_64 20001) =
    (false, true, true, false) := by decide

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文
第六十五条　单位或者个人有下列情形之一的，责令改正或者限期清除；拒不改正或者清除的，依法代为清除，其费用由违法行为人承担。可以并处五十元以上二百元以下罚款：
（一）违反本条例第二十条第一款规定，堆放、吊挂影响市容市貌物品的；
（二）违反本条例第二十八条第三款规定，擅自涂写、刻画和张贴广告、墙报、标语和海报等宣传品的；
（三）违反本条例第三十六条第二款规定，在城镇住宅区内饲养家禽家畜的，饲养宠物和信鸽影响环境卫生和周围居民正常生活的；
（四）违反本条例第三十七条第二款、第三十八条摊点卫生管理规定的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_3b3cf57934b0_65 := inBand 5000 20000
theorem rule_3b3cf57934b0_65 (fen : Nat) :
    check_3b3cf57934b0_65 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_3b3cf57934b0_65 4999, check_3b3cf57934b0_65 5000, check_3b3cf57934b0_65 20000, check_3b3cf57934b0_65 20001) =
    (false, true, true, false) := by decide

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文
第六十六条　违反本条例第二十五条第一款规定，侵占、毁损、围挡园林绿地的，或者违反本条例第五十五条规定损毁、盗窃、占用相关设施设备，擅自关闭、拆除、迁移或者改变用途的，责令限期改正，并处二千元以上一万元以下罚款，依法承担相应民事赔偿责任；违反《中华人民共和国治安管理处罚法》的，由公安机关予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_3b3cf57934b0_66 := inBand 200000 1000000
theorem rule_3b3cf57934b0_66 (fen : Nat) :
    check_3b3cf57934b0_66 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3b3cf57934b0_66 199999, check_3b3cf57934b0_66 200000, check_3b3cf57934b0_66 1000000, check_3b3cf57934b0_66 1000001) =
    (false, true, true, false) := by decide

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文
第六十七条　违反本条例第二十六条第二款规定，车辆未采取密闭或者其他措施，或者未按照规定路线行驶，造成泄漏遗撒的或者违规倾倒的，责令清除改正，处二千元以上二万元以下罚款；拒不采取清除措施的，指定有清除能力的单位代为清除，其费用由违法行为人承担；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3b3cf57934b0_67 := inBand 200000 2000000
theorem rule_3b3cf57934b0_67 (fen : Nat) :
    check_3b3cf57934b0_67 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3b3cf57934b0_67 199999, check_3b3cf57934b0_67 200000, check_3b3cf57934b0_67 2000000, check_3b3cf57934b0_67 2000001) =
    (false, true, true, false) := by decide

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文
第六十九条　违反本条例第四十二条第三款规定，将从餐厨垃圾中回收的物质用于生产可能危害人体健康的产品的，责令停止生产，没收产品及违法所得，并处十万元以上一百万元以下罚款。造成人身伤害的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_3b3cf57934b0_69 := inBand 10000000 100000000
theorem rule_3b3cf57934b0_69 (fen : Nat) :
    check_3b3cf57934b0_69 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_3b3cf57934b0_69 9999999, check_3b3cf57934b0_69 10000000, check_3b3cf57934b0_69 100000000, check_3b3cf57934b0_69 100000001) =
    (false, true, true, false) := by decide

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文
第七十条　单位或者个人有本条例第四十五条第一项、第二项、第六项、第七项规定影响城镇环境卫生行为之一的，责令改正或者清除；拒不改正或者清除的，指定有清除能力的单位代为清除，其费用由违法行为人承担；情节严重或者造成严重后果的，并处个人五十元以上二百元以下罚款，单位五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_3b3cf57934b0_70 := inBand 5000 20000
theorem rule_3b3cf57934b0_70 (fen : Nat) :
    check_3b3cf57934b0_70 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_3b3cf57934b0_70 4999, check_3b3cf57934b0_70 5000, check_3b3cf57934b0_70 20000, check_3b3cf57934b0_70 20001) =
    (false, true, true, false) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文
第五十八条　建设工程竣工后，建设单位或者个人应当向城市、县人民政府城乡规划主管部门提交竣工图和竣工测绘报告等资料，申请规划核实。
城市、县人民政府城乡规划主管部门受理申请后，应当通过图件核验、现场勘查等方式对建设工程是否符合规划条件和规划许可内容进行核实。经审核，符合规划条件和规划许可内容的，应当自受理申请之日起二十日内，出具建设工程规划核实合格证；不符合规划条件和规划许可内容的，不予通过核实并书面告知理由和整改意见。
城市、县人民政府城乡规划主管部门可以委托镇、乡人民政府依照前款规定办理乡村规划区建设项目规划核实。村民自建住宅除外。
建设单位应当在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_8797dac80494_58 := remaining .day 20
theorem rule_8797dac80494_58 (used : Nat) :
    (∃ r : Int, check_8797dac80494_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8797dac80494_58 .day 19, check_8797dac80494_58 .day 20, check_8797dac80494_58 .day 21, check_8797dac80494_58 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文
第六十条　在城市、镇和乡、村规划区内因公益事业、基础设施以及实施城乡规划的需要进行临时建设的，建设单位或者个人应当持土地使用权人同意临时用地的书面意见以及临时工程建设方案，向城市、县人民政府城乡规划主管部门或者城市、县人民政府确定的镇、乡人民政府提出申请，经审查同意后核发临时建设工程规划批准文件。需办理临时用地的，依法申请临时用地审批。
建设单位或者个人自取得临时建设工程规划批准文件之日起三十日内未进行建设的，临时建设工程规划批准文件自行失效。
日数余量 · 「自取得临时建设工程规划批准文件之日起三十日内」
-/
def check_8797dac80494_60 := remaining .day 30
theorem rule_8797dac80494_60 (used : Nat) :
    (∃ r : Int, check_8797dac80494_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8797dac80494_60 .day 29, check_8797dac80494_60 .day 30, check_8797dac80494_60 .day 31, check_8797dac80494_60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文
第八十五条　建设单位或者个人未经验线擅自开工建设的，由所在地城市、县人民政府城乡规划主管部门责令停止建设，限期改正，可以并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8797dac80494_85 := inBand 5000000 10000000
theorem rule_8797dac80494_85 (fen : Nat) :
    check_8797dac80494_85 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8797dac80494_85 4999999, check_8797dac80494_85 5000000, check_8797dac80494_85 10000000, check_8797dac80494_85 10000001) =
    (false, true, true, false) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文
第八十六条　建设工程未经规划核实或者经核实不符合规划条件和规划许可内容，建设单位擅自组织竣工验收的，由所在地城市、县人民政府城乡规划主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8797dac80494_86 := inBand 5000000 10000000
theorem rule_8797dac80494_86 (fen : Nat) :
    check_8797dac80494_86 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8797dac80494_86 4999999, check_8797dac80494_86 5000000, check_8797dac80494_86 10000000, check_8797dac80494_86 10000001) =
    (false, true, true, false) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文
第八十七条　建设单位未在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料的，由所在地城市、县人民政府城乡规划主管部门责令限期补报；逾期不补报的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8797dac80494_87 := inBand 1000000 5000000
theorem rule_8797dac80494_87 (fen : Nat) :
    check_8797dac80494_87 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8797dac80494_87 999999, check_8797dac80494_87 1000000, check_8797dac80494_87 5000000, check_8797dac80494_87 5000001) =
    (false, true, true, false) := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文
第四十三条　城市供水企业应当依据供、用水双方签订的供用水合同约定，收取水费和基本水费，并使用统一的收费凭证。
不同用水性质的用水应当单独安装结算水表。
结算水费时，用户对结算水表计量准确度有异议的，可以向当地市场监管部门申请仲裁检定。法定计量检定机构应当自接到用户申请之日起十五个工作日内予以检定，并书面答复用户。
工作日数余量 · 「自接到用户申请之日起十五个工作日内」
-/
def check_c9d1e62c7bd2_43 := remaining .workday 15
theorem rule_c9d1e62c7bd2_43 (used : Nat) :
    (∃ r : Int, check_c9d1e62c7bd2_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_c9d1e62c7bd2_43 .workday 14, check_c9d1e62c7bd2_43 .workday 15, check_c9d1e62c7bd2_43 .workday 16, check_c9d1e62c7bd2_43 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文
第五十三条　建设单位有下列行为之一的，由城市供水行政主管部门按照下列规定予以处罚：
（一）违反本条例第十六条规定，新建、改建、扩建的城市供水管道在投入使用或者与城市供水管网系统连接通水前未进行清洗消毒的，责令限期改正；拒不改正的，处以十万元以上三十万元以下的罚款，城市供水企业不得供水；
（二）违反本条例第二十一条规定，擅自新建公共供水工程或者自建设施供水的，责令限期改正，处以建设工程造价百分之五以上百分之十以下的罚款；拒不改正的，依法按照违法建设查处；
（三）违反本条例第二十四条规定，设计、建设单位不按照水表出户的要求进行设计和建设的，责令全部返工，并处以设计、建设单位各五万元以上十五万元以下的罚款；拒不改正的，依法按照违法建设查处，城市供水企业不得供水；
（四）违反本条例第二十五条规定，未配套建设二次供水设施建设或者将二次供水设施与消防等设施混用的，责令限期改正；拒不改正的，处以十万元以上三十万元以下的罚款，城市供水企业不得供水；
（五）违反本条例第三十条第一款规定，未按照国家和省的有关技术标准和规范埋设其他地下管线的，责令改正；拒不改正的，责令停工，并处以十万元以上三十万元以下的罚款。违反本条例第三十条第二款规定，将不符合饮用水标准的供水管网与城市供水管网连接的，责令改正，恢复原状，并处以五十万元以上一百万元以下的罚款；
（六）违反本条例第三十一条第一款规定，擅自改装、迁移或者拆除原水供水、公共供水设施的，责令恢复原状，处以五十万元以上一百万元以下的罚款，并依法追究相关人员责任。违反本条例第三十一条第三款规定，建设单位未及时通知供水企业修复损坏的城市供水设施的，责令恢复原状，处以三十万元以上一百万元以下的罚款。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_c9d1e62c7bd2_53 := inBand 5000000 15000000
theorem rule_c9d1e62c7bd2_53 (fen : Nat) :
    check_c9d1e62c7bd2_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_c9d1e62c7bd2_53 4999999, check_c9d1e62c7bd2_53 5000000, check_c9d1e62c7bd2_53 15000000, check_c9d1e62c7bd2_53 15000001) =
    (false, true, true, false) := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文
第五十四条　城市供水企业有下列行为之一的，由城市供水行政主管部门责令限期改正，处以城市供水企业四十万元以上五十万元以下罚款，可并处法定代表人一万元以上五万元以下罚款；情节严重的，吊销特许经营许可证，并依法追究其违约责任：
（一）违反本条例第十六条规定，新建、改建、扩建的城市供水管道在投入使用或者与城市供水管网系统连接通水前未进行清洗消毒的；
（二）违反本条例第十七条规定，使用不符合标准的供水设施、设备、器具、管材和化学净水剂、消毒剂的；
（三）违反本条例第三十四条第一款、第二款规定，未按照计划更换、检修供水设施或者在供水设施发生故障或者管道爆裂后未及时组织抢修以及未履行停水通知义务的；
（四）违反本条例第三十七条第三款规定，考核不合格，拒不整改，非法运营的；
（五）违反本条例第三十八条城市供水企业管理规定的；
（六）违反本条例第三十九条规定，使用不具备规定条件的人员上岗作业的；
（七）违反本条例第四十一条规定，拒绝向符合条件的单位和个人提供城市供水的，或者向不符合供水条件的单位和个人提供城市供水的。
罚款区间 · 「四十万元以上五十万元以下罚款」
-/
def check_c9d1e62c7bd2_54 := inBand 40000000 50000000
theorem rule_c9d1e62c7bd2_54 (fen : Nat) :
    check_c9d1e62c7bd2_54 fen = true ↔ 40000000 ≤ fen ∧ fen - 40000000 ≤ 10000000 :=
  offset_iff 40000000 50000000 fen (by decide)
example : (check_c9d1e62c7bd2_54 39999999, check_c9d1e62c7bd2_54 40000000, check_c9d1e62c7bd2_54 50000000, check_c9d1e62c7bd2_54 50000001) =
    (false, true, true, false) := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文
第五十五条　任何单位和个人违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令改正，按照以下规定予以处罚；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任：
（一）违反本条例第十三条第二款规定，在城市供水安全保护区内从事禁止性活动的，处以十万元以上三十万元以下罚款；
（二）违反本条例第二十九条第二款规定，在城市供水管道安全保护范围内从事禁止性活动的，责令改正，恢复原状，并对个人处以一千元以上三千元以下罚款，对单位处以一万元以上三万元以下罚款；
（三）违反本条例第三十五条第七款规定，阻挠或者干扰供水设施抢修工作的，处以五百元以上一千元以下罚款；
（四）违反本条例第四十一条第二款规定，用户未依法办理分户、移表、增容、变更结算水表手续的，责令改正；拒不改正的，对个人处以一千元以上三千元以下罚款，对单位处以一万元以上三万元以下罚款；
（五）违反本条例第四十四条第三款规定，擅自开启公共消火栓的，处以一千元以上三千元以下罚款；
（六）违反本条例第四十七条第一款第一项规定，对结算水表磁卡非法充值，处以一千元以上三千元以下罚款；
（七）违反本条例第四十七条第一款第二项规定，擅自操作城市供水公用供水阀门或者违反规定使用公共消防设施和市政设施取水的，处以一百元以上三百元以下罚款；
（八）违反本条例第四十七条第一款第三项规定，擅自安装、改装、拆除、损坏结算水表或者干扰结算水表正常计量的，责令改正，并对个人处以一千元以上三千元以下罚款，对单位处以一万元以上三万元以下罚款；
（九）违反本条例第四十七条第一款第四项规定，盗用或者转供城市供水的，对单位处以五万元以上十五万元以下罚款，对个人处以一千元以上三千元以下罚款；
（十）违反本条例第四十七条第一款第五项规定，擅自改变用水性质和范围的，没收其违法所得，并对个人处以一千元以上三千元以下罚款，对单位处以五万元以上十五万元以下罚款；
（十一）违反本条例第四十七条第一款第六项规定，擅自在公共供水管道上装泵抽水的，责令其改正，恢复原状，并处以五万元以上十五万元以下罚款；在结算水表后装泵的，责令其改正，并处以一百元以上三百元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_c9d1e62c7bd2_55 := inBand 10000000 30000000
theorem rule_c9d1e62c7bd2_55 (fen : Nat) :
    check_c9d1e62c7bd2_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_c9d1e62c7bd2_55 9999999, check_c9d1e62c7bd2_55 10000000, check_c9d1e62c7bd2_55 30000000, check_c9d1e62c7bd2_55 30000001) =
    (false, true, true, false) := by decide

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文
第四十条　擅自砍伐、损坏城市树竹花草或者损毁城市园林绿地的，由城市园林绿化行政主管部门或者其授权单位责令改正、赔偿损失，可以并处赔偿金额二倍以下的罚款。
损坏城市园林绿化设施的，由城市园林绿化行政主管部门或者其授权单位责令停止侵害，赔偿损失，可以并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_69c6da57150c_40 := inBand 200000 1000000
theorem rule_69c6da57150c_40 (fen : Nat) :
    check_69c6da57150c_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_69c6da57150c_40 199999, check_69c6da57150c_40 200000, check_69c6da57150c_40 1000000, check_69c6da57150c_40 1000001) =
    (false, true, true, false) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文
第三十五条　居民委员会当选人数不足应选名额的，不足的名额应当在没有当选的人中另行选举。另行选举时，根据第一次选举得票多少的顺序，按照此前确定的差额数，确定另行选举候选人名单。另行选举候选人以得票多的当选，但得票数不得少于投票数的三分之一。
另行选举不重新进行登记。另行选举可以在选举日当日举行，也可以在选举日后十日内进行，具体时间由居民选举委员会确定。
日数余量 · 「十日内」
-/
def check_460ad363fe79_35 := remaining .day 10
theorem rule_460ad363fe79_35 (used : Nat) :
    (∃ r : Int, check_460ad363fe79_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_460ad363fe79_35 .day 9, check_460ad363fe79_35 .day 10, check_460ad363fe79_35 .day 11, check_460ad363fe79_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文
第三十八条　新一届居民委员会产生后，上一届居民委员会的职责自行终止。
上一届居民委员会应当在十日内完成印章、办公场所、办公设施设备、固定资产和流动资金、财务账目、居务档案以及其他事务的移交。工作移交由居民选举委员会主持，由街道办事处监督。
新一届居民委员会应当在十五日内组织推选居民小组组长和居务监督委员会成员。换届前未推选新一届居民代表的，应一并推选。
居民选举委员会应当做好换届材料收集整理，建立选举工作档案，并在新一届居民委员会产生后十日内，移交新一届居民委员会。选举工作档案包括选举文件和选票等资料，应当真实、准确、完整和规范。
日数余量 · 「十五日内」
-/
def check_460ad363fe79_38 := remaining .day 15
theorem rule_460ad363fe79_38 (used : Nat) :
    (∃ r : Int, check_460ad363fe79_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_460ad363fe79_38 .day 14, check_460ad363fe79_38 .day 15, check_460ad363fe79_38 .day 16, check_460ad363fe79_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文
第四十二条　居民委员会成员在职期间有下列情形之一的，其职务自行终止：
（一）丧失行为能力的；
（二）被判处刑罚的；
（三）民主评议连续两次不称职的。
任一情形 · 「居民委员会成员在职期间有下列情形之一的，其职务自行终止：」
-/
def check_460ad363fe79_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_460ad363fe79_42 (x1 x2 x3 : Bool) :
    check_460ad363fe79_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_460ad363fe79_42, and_assoc]
example : (check_460ad363fe79_42 false false false, check_460ad363fe79_42 false false true, check_460ad363fe79_42 true false false) =
    (false, true, true) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文
第四十四条　罢免、补选居民委员会成员或者居民委员会成员辞职和职务自行终止，居民委员会应当及时向全体居民公告，并在五日内报街道办事处和县级有关部门备案。
日数余量 · 「五日内」
-/
def check_460ad363fe79_44 := remaining .day 5
theorem rule_460ad363fe79_44 (used : Nat) :
    (∃ r : Int, check_460ad363fe79_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_460ad363fe79_44 .day 4, check_460ad363fe79_44 .day 5, check_460ad363fe79_44 .day 6, check_460ad363fe79_44 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文
第四十九条　居民对选举程序、办法或者选举结果有异议的，可以向街道办事处或者县级人民政府有关部门提出书面申诉。街道办事处或者县级人民政府有关部门应当在接到申诉后三十日内，作出书面处理决定。当事人对处理决定不服的，可以在接到处理决定书后十五日内向上一级人民政府有关部门提出书面申诉。
日数余量 · 「三十日内」
-/
def check_460ad363fe79_49 := remaining .day 30
theorem rule_460ad363fe79_49 (used : Nat) :
    (∃ r : Int, check_460ad363fe79_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_460ad363fe79_49 .day 29, check_460ad363fe79_49 .day 30, check_460ad363fe79_49 .day 31, check_460ad363fe79_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文
第五十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_460ad363fe79_51 := reached 20260101
theorem rule_460ad363fe79_51 (d : Nat) (h : check_460ad363fe79_51 d) (later : Nat) (le : d ≤ later) :
    check_460ad363fe79_51 later := reached_later h le
example : ¬ check_460ad363fe79_51 20251231 ∧ check_460ad363fe79_51 20260101 := by
  unfold check_460ad363fe79_51 reached
  decide

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文
第二十条　执法人员有下列情形之一的，应当回避：
（一）是当事人的近亲属；
（二）与案件有利害关系；
（三）与当事人有其他关系，可能影响案件公正处理的。
任一情形 · 「执法人员有下列情形之一的，应当回避：」
-/
def check_4e3d0b87b23a_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4e3d0b87b23a_20 (x1 x2 x3 : Bool) :
    check_4e3d0b87b23a_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4e3d0b87b23a_20, and_assoc]
example : (check_4e3d0b87b23a_20 false false false, check_4e3d0b87b23a_20 false false true, check_4e3d0b87b23a_20 true false false) =
    (false, true, true) := by decide

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文
第二十二条　污水处理企业不得有下列行为：
（一）擅自停运污水处理运行设施、设备；
（二）排放未经处理的污水；
（三）擅自停用污泥处理设施或将污泥随意弃置造成二次污染；
（四）虚报、瞒报、拒报、迟报、漏报各项资料。
禁止行为 · 「污水处理企业不得有下列行为：」
-/
def check_54a1352e089c_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_54a1352e089c_22 (x1 x2 x3 x4 : Bool) :
    check_54a1352e089c_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_54a1352e089c_22, and_assoc]
example : (check_54a1352e089c_22 false false false false, check_54a1352e089c_22 false false false true, check_54a1352e089c_22 true false false false) =
    (false, true, true) := by decide

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文
第四十二条　城镇污水处理企业有下列行为之一的，由县级以上地方人民政府城镇排水主管部门责令限期改正，拒不整改的，按照下列规定予以处罚：
（一）违反本条例第十一条第二款规定，未经评估合格投入正式运营的，由县级以上地方人民政府城镇排水主管部门处以一万元以上五万元以下的罚款；情节严重的，依照国家相关规定可以终止特许经营协议。
（二）违反本条例第二十二条第四项规定的，取消考核成绩，并予以通报批评，对有关单位和人员依法依规追究责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_54a1352e089c_42 := inBand 1000000 5000000
theorem rule_54a1352e089c_42 (fen : Nat) :
    check_54a1352e089c_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_54a1352e089c_42 999999, check_54a1352e089c_42 1000000, check_54a1352e089c_42 5000000, check_54a1352e089c_42 5000001) =
    (false, true, true, false) := by decide

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文
第十六条　基层法律服务所在执业活动中不得有下列行为：
（一）超越业务范围和诉讼代理执业区域；
（二）违反规定不以基层法律服务所名义统一接受委托、统一收取服务费用，不向委托人出具有效收费凭证；
（三）冒用律师事务所名义执业；
（四）以贬损他人、抬高自己、虚假承诺或者支付介绍费等不正当手段争揽业务；
（五）伪造、涂改、抵押、出租、出借本所执业证；
（六）违反规定变更本所名称、法定代表人或者负责人、合伙人、住所和章程；
（七）不按规定接受年度考核，或者在年度考核中弄虚作假；
（八）违反财务管理规定，私分、挪用或者以其他方式非法处置本所资产；
（九）聘用未获准基层法律服务工作者执业的人员以基层法律服务工作者名义承办业务；
（十）放纵、包庇本所基层法律服务工作者的违法违纪行为；
（十一）内部管理混乱，无法正常开展业务；
（十二）违反法律、法规、规章规定的其他行为。
禁止行为 · 「基层法律服务所在执业活动中不得有下列行为：」
-/
def check_fa60f12b1b44_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_fa60f12b1b44_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_fa60f12b1b44_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_fa60f12b1b44_16, and_assoc]
example : (check_fa60f12b1b44_16 false false false false false false false false false false false false, check_fa60f12b1b44_16 false false false false false false false false false false false true, check_fa60f12b1b44_16 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文
第二十二条　申请人有下列情形之一的，不予颁发基层法律服务工作者执业证：
（一）因故意犯罪受到刑事处罚的；
（二）被开除公职的；
（三）被吊销有关法律服务执业证书的；
（四）法律、法规、规章规定不得从事基层法律服务的其他情形。
任一情形 · 「申请人有下列情形之一的，不予颁发基层法律服务工作者执业证：」
-/
def check_fa60f12b1b44_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fa60f12b1b44_22 (x1 x2 x3 x4 : Bool) :
    check_fa60f12b1b44_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fa60f12b1b44_22, and_assoc]
example : (check_fa60f12b1b44_22 false false false false, check_fa60f12b1b44_22 false false false true, check_fa60f12b1b44_22 true false false false) =
    (false, true, true) := by decide

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文
第二十七条　基层法律服务工作者在执业活动中不得有下列行为：
（一）超越业务范围和诉讼代理执业区域；
（二）同时在基层法律服务所和律师事务所或者公证机构执业，或者同时在两个以上基层法律服务所执业；
（三）冒用律师名义执业；
（四）以贬损他人、抬高自己、虚假承诺或者支付介绍费等不正当手段争揽业务；
（五）私自接受委托承办法律事务，私自收取费用或者接受当事人财物；
（六）违反有关法律规定或者约定，损害委托人、被代理人及其他当事人合法权益；
（七）妨害民事诉讼、行政诉讼；
（八）违反司法、仲裁、行政执法工作有关规定，干扰或者阻碍司法、仲裁、行政执法工作正常进行；
（九）泄露在执业活动中知悉的国家秘密、商业秘密或者个人隐私；
（十）不按规定接受年度考核，或者在年度考核中弄虚作假；
（十一）违反法律、法规、规章规定的其他行为。
禁止行为 · 「基层法律服务工作者在执业活动中不得有下列行为：」
-/
def check_fa60f12b1b44_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_fa60f12b1b44_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_fa60f12b1b44_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_fa60f12b1b44_27, and_assoc]
example : (check_fa60f12b1b44_27 false false false false false false false false false false false, check_fa60f12b1b44_27 false false false false false false false false false false true, check_fa60f12b1b44_27 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文
第三十八条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_fa60f12b1b44_38 := reached 20210901
theorem rule_fa60f12b1b44_38 (d : Nat) (h : check_fa60f12b1b44_38 d) (later : Nat) (le : d ≤ later) :
    check_fa60f12b1b44_38 later := reached_later h le
example : ¬ check_fa60f12b1b44_38 20210831 ∧ check_fa60f12b1b44_38 20210901 := by
  unfold check_fa60f12b1b44_38 reached
  decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文
第五十九条　违反本条例规定，在编制移民安置规划大纲、移民安置规划、移民后期扶持规划，或者进行实物调查、移民安置监督评估、后期扶持监测评估中弄虚作假的，由省人民政府或者省人民政府移民管理机构责令改正；情节轻微的，处十万元以上二十万元以下罚款；情节严重的，处二十万元以上三十万元以下罚款；情节特别严重的，处三十万元以上五十万元以下罚款；对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_eec87d4dc73c_59 := inBand 10000000 20000000
theorem rule_eec87d4dc73c_59 (fen : Nat) :
    check_eec87d4dc73c_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_eec87d4dc73c_59 9999999, check_eec87d4dc73c_59 10000000, check_eec87d4dc73c_59 20000000, check_eec87d4dc73c_59 20000001) =
    (false, true, true, false) := by decide

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文
第七十二条　违反本条例第十四条第二款规定，未采取必要措施减轻或者消除危害，或者未按照规定如实报告的，由地方人民政府生态环境主管部门责令改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f8489137bad8_72 := inBand 1000000 5000000
theorem rule_f8489137bad8_72 (fen : Nat) :
    check_f8489137bad8_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f8489137bad8_72 999999, check_f8489137bad8_72 1000000, check_f8489137bad8_72 5000000, check_f8489137bad8_72 5000001) =
    (false, true, true, false) := by decide

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文
第七十三条　违反本条例第十五条第一款规定，未按照规定设置监测点位或者采样监测平台的，由地方人民政府生态环境主管部门责令限期改正；逾期不改正的，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_f8489137bad8_73 := inBand 2000000 20000000
theorem rule_f8489137bad8_73 (fen : Nat) :
    check_f8489137bad8_73 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_f8489137bad8_73 1999999, check_f8489137bad8_73 2000000, check_f8489137bad8_73 20000000, check_f8489137bad8_73 20000001) =
    (false, true, true, false) := by decide

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文
第七十五条　违反本条例第四十七条、第四十八条规定，拒绝进行信息登记或者提供虚假登记信息的、使用信息登记与实际信息不符的非道路移动机械或者未对作业现场的非道路移动机械进行台账管理的，由生态环境主管部门责令限期改正；拒不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_f8489137bad8_75 := inBand 50000 300000
theorem rule_f8489137bad8_75 (fen : Nat) :
    check_f8489137bad8_75 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_f8489137bad8_75 49999, check_f8489137bad8_75 50000, check_f8489137bad8_75 300000, check_f8489137bad8_75 300001) =
    (false, true, true, false) := by decide

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文
第七十六条　违反本条例第五十一条第二款规定，建设项目监理单位未将扬尘污染防治纳入工程监理细则；对发现的扬尘污染行为，未及时要求施工单位改正，并报告有关主管部门的，由负有生态环境监督管理职责的部门按照职责分工，责令限期改正；情节严重的，可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f8489137bad8_76 := inBand 1000000 5000000
theorem rule_f8489137bad8_76 (fen : Nat) :
    check_f8489137bad8_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f8489137bad8_76 999999, check_f8489137bad8_76 1000000, check_f8489137bad8_76 5000000, check_f8489137bad8_76 5000001) =
    (false, true, true, false) := by decide

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文
第七十七条　违反本条例第五十二条第一款第二项、第三项、第四项、第五项、第六项、第七项规定的，由县级以上地方人民政府住房城乡建设等主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_f8489137bad8_77 := inBand 1000000 10000000
theorem rule_f8489137bad8_77 (fen : Nat) :
    check_f8489137bad8_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f8489137bad8_77 999999, check_f8489137bad8_77 1000000, check_f8489137bad8_77 10000000, check_f8489137bad8_77 10000001) =
    (false, true, true, false) := by decide

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文
第六十六条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_a918762fe453_66 := reached 20231001
theorem rule_a918762fe453_66 (d : Nat) (h : check_a918762fe453_66 d) (later : Nat) (le : d ≤ later) :
    check_a918762fe453_66 later := reached_later h le
example : ¬ check_a918762fe453_66 20230930 ∧ check_a918762fe453_66 20231001 := by
  unfold check_a918762fe453_66 reached
  decide

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文
第十五条　职工失业后，单位应当及时为失业人员出具终止或者解除劳动关系的证明，告知其应当享受失业保险待遇的权利，并在自终止或解除劳动关系之日起的7个工作日内将失业人员名单报失业保险经办机构备案，将失业人员档案提交失业保险经办机构审核。
工作日数余量 · 「7个工作日内」
-/
def check_de1a15ab58c6_15 := remaining .workday 7
theorem rule_de1a15ab58c6_15 (used : Nat) :
    (∃ r : Int, check_de1a15ab58c6_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_de1a15ab58c6_15 .workday 6, check_de1a15ab58c6_15 .workday 7, check_de1a15ab58c6_15 .workday 8, check_de1a15ab58c6_15 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文
第十六条　失业人员应持本单位出具的终止或者解除劳动关系证明等有关材料，在60日内到失业保险经办机构办理失业登记,领取有关证件。
失业保险经办机构应在15日内审核确认失业人员享受失业保险待遇的资格和期限，并予以公布。
日数余量 · 「15日内」
-/
def check_de1a15ab58c6_16 := remaining .day 15
theorem rule_de1a15ab58c6_16 (used : Nat) :
    (∃ r : Int, check_de1a15ab58c6_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_de1a15ab58c6_16 .day 14, check_de1a15ab58c6_16 .day 15, check_de1a15ab58c6_16 .day 16, check_de1a15ab58c6_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文
第十九条　享受失业保险待遇的失业人员有下列情形之一的，停止享受失业保险待遇：
（一）重新就业的；
（二）应征服兵役的；
（三）移居境外的；
（四）享受基本养老保险待遇的；
（五）被判刑监禁或者劳动教养执行期间的；
（六）无正当理由，拒不接受当地人民政府指定的部门或者机构为其介绍的工作的；
（七）法律、法规规定的其他情形。
任一情形 · 「享受失业保险待遇的失业人员有下列情形之一的，停止享受失业保险待遇：」
-/
def check_de1a15ab58c6_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_de1a15ab58c6_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_de1a15ab58c6_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_de1a15ab58c6_19, and_assoc]
example : (check_de1a15ab58c6_19 false false false false false false false, check_de1a15ab58c6_19 false false false false false false true, check_de1a15ab58c6_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文
第二十九条　单位成建制跨统筹地区迁移，应办理参保关系转移手续，从迁移后的次月起按规定向迁入地缴纳失业保险费。迁出地失业保险经办机构应在30日内将迁出单位以前缴纳的失业保险费结余的50%划转给迁入地失业保险经办机构。
单位成建制和职工个人跨省迁移的，按国家有关规定办理。
已参加失业保险的职工，因工作变动跨统筹地区迁移的，原所在单位应为职工办理参保关系转移手续。
日数余量 · 「30日内」
-/
def check_de1a15ab58c6_29 := remaining .day 30
theorem rule_de1a15ab58c6_29 (used : Nat) :
    (∃ r : Int, check_de1a15ab58c6_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_de1a15ab58c6_29 .day 29, check_de1a15ab58c6_29 .day 30, check_de1a15ab58c6_29 .day 31, check_de1a15ab58c6_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文
第三十四条　单位没有全额缴纳和代扣代缴失业保险费或者拖延缴纳的，由县级以上劳动保障行政部门责令其限期缴纳；逾期不缴的，除补缴欠缴数额外，从欠缴之日起，按日加收2‰的滞纳金，并入失业保险基金。
单位逾期拒不缴纳失业保险费、滞纳金的，由劳动保障行政部门申请人民法院依法强制征缴，并可对单位负责人和直接责任人员处2000元以上20000元以下的罚款。
罚款区间 · 「2000元以上20000元以下的罚款」
-/
def check_de1a15ab58c6_34 := inBand 200000 2000000
theorem rule_de1a15ab58c6_34 (fen : Nat) :
    check_de1a15ab58c6_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_de1a15ab58c6_34 199999, check_de1a15ab58c6_34 200000, check_de1a15ab58c6_34 2000000, check_de1a15ab58c6_34 2000001) =
    (false, true, true, false) := by decide

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文
第三十五条　单位未按规定告知失业人员应当享受的失业保险待遇、为失业人员出具终止或解除劳动关系证明、或者不在规定期限内提交失业人员名单、档案的，由县级以上劳动保障行政部门给予警告，责令限期改正；对单位负责人和直接责任人员可处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_de1a15ab58c6_35 := inBand 50000 200000
theorem rule_de1a15ab58c6_35 (fen : Nat) :
    check_de1a15ab58c6_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_de1a15ab58c6_35 49999, check_de1a15ab58c6_35 50000, check_de1a15ab58c6_35 200000, check_de1a15ab58c6_35 200001) =
    (false, true, true, false) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第五十六条　县级以上地方人民政府有关部门应当依照有关法律、法规规定加强安全生产监督管理，及时查处安全生产违法行为。安全生产监督管理部门发现其他有关部门和乡（镇）人民政府、街道办事处在安全生产监督管理过程中有违法行为或者有不适当的行政行为的，可以建议政府行政执法监督部门或者有关部门予以纠正或者撤销，政府行政执法监督部门或者有关部门应当受理并按照有关规定作出处理决定。
安全生产监督管理部门和其他有关部门及其行政执法人员不得有下列行为：
（一）越权行使安全生产监督管理权或者隐瞒其他部门有关越权行政行为；
（二）徇私舞弊、滥用职权；
（三）隐瞒事故、违法确定或者更改事故性质；
（四）对群众举报置之不理造成严重后果；
（五）泄露安全生产监督检查重要信息；
（六）对发现的事故隐患和安全生产违法行为不予查处；
（七）违反规定行使安全生产行政许可权；
（八）违反罚没收入管理规定。
禁止行为 · 「安全生产监督管理部门和其他有关部门及其行政执法人员不得有下列行为：」
-/
def check_57de30009e03_56 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_57de30009e03_56 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_57de30009e03_56 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_57de30009e03_56, and_assoc]
example : (check_57de30009e03_56 false false false false false false false false, check_57de30009e03_56 false false false false false false false true, check_57de30009e03_56 true false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第六十七条　生产经营单位违反本条例第十七条、第二十五条第一款、第二十八条、第三十六条、第三十七条、第三十八条、第三十九条规定的，责令限期改正，可并处1万元以上5万元以下的罚款；逾期未改正的，责令停产停业整顿。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_57de30009e03_67 := inBand 1000000 5000000
theorem rule_57de30009e03_67 (fen : Nat) :
    check_57de30009e03_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_57de30009e03_67 999999, check_57de30009e03_67 1000000, check_57de30009e03_67 5000000, check_57de30009e03_67 5000001) =
    (false, true, true, false) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第六十八条　生产经营单位负责人或者其他管理人员违反本条例第二十一条第二、三、四款和第五十八条第二款、第六十五条规定的，责令改正，可并处1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_57de30009e03_68 := inBand 100000 500000
theorem rule_57de30009e03_68 (fen : Nat) :
    check_57de30009e03_68 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_57de30009e03_68 99999, check_57de30009e03_68 100000, check_57de30009e03_68 500000, check_57de30009e03_68 500001) =
    (false, true, true, false) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第六十九条　生产经营单位违反本条例第十六条、第二十一条第一款、第二十三条、第二十四条第一款、第三十二条、第三十四条第一款规定的，责令限期改正，可并处5000元以上2万元以下的罚款；逾期未改正的，责令停产停业整顿。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_57de30009e03_69 := inBand 500000 2000000
theorem rule_57de30009e03_69 (fen : Nat) :
    check_57de30009e03_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_57de30009e03_69 499999, check_57de30009e03_69 500000, check_57de30009e03_69 2000000, check_57de30009e03_69 2000001) =
    (false, true, true, false) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第七十条　生产经营单位违反本条例第二十七条、第二十九条第一款、第三十五条规定的，责令限期改正，可并处2万元以上10万元以下的罚款；逾期未改正的，责令停产停业整顿。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_57de30009e03_70 := inBand 2000000 10000000
theorem rule_57de30009e03_70 (fen : Nat) :
    check_57de30009e03_70 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_57de30009e03_70 1999999, check_57de30009e03_70 2000000, check_57de30009e03_70 10000000, check_57de30009e03_70 10000001) =
    (false, true, true, false) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第七十二条　安全生产中介机构违反本条例第五十七条规定的，责令停止中介服务活动，没收违法所得，并处违法所得2倍以上5倍以下的罚款；违法所得不足5000元的，单处或者并处5000元以上2万元以下罚款；情节严重的，吊销资质证书；造成人员伤害或者财产损失的，负连带赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_57de30009e03_72 := inBand 500000 2000000
theorem rule_57de30009e03_72 (fen : Nat) :
    check_57de30009e03_72 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_57de30009e03_72 499999, check_57de30009e03_72 500000, check_57de30009e03_72 2000000, check_57de30009e03_72 2000001) =
    (false, true, true, false) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第七十四条　违反本条例第十八条规定擅自新建建（构）筑物或者其他设施的，由业主负责拆除，其损失由业主承担，可并处2000元以上1万元以下罚款；违规批准新建的，由批准新建的部门负责拆除，并承担因拆除而造成的损失，对相关责任人员予以行政处分。逾期不拆除的，由所在地的市、县（区）人民政府组织强制拆除。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_57de30009e03_74 := inBand 200000 1000000
theorem rule_57de30009e03_74 (fen : Nat) :
    check_57de30009e03_74 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_57de30009e03_74 199999, check_57de30009e03_74 200000, check_57de30009e03_74 1000000, check_57de30009e03_74 1000001) =
    (false, true, true, false) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第七十五条　违反本条例第五十条规定的，没收违法所得，可并处2万元以上10万元以下的罚款，对主要负责人和直接责任人员给予记过以上行政处分。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_57de30009e03_75 := inBand 2000000 10000000
theorem rule_57de30009e03_75 (fen : Nat) :
    check_57de30009e03_75 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_57de30009e03_75 1999999, check_57de30009e03_75 2000000, check_57de30009e03_75 10000000, check_57de30009e03_75 10000001) =
    (false, true, true, false) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第七十七条　违反本条例，未采取安全措施，造成事故隐患但未发生伤亡事故的，由安全生产监督管理部门在分级实施监察的职责内给予警告、责令限期整改，对有现实危险的应责令有关岗位的人员停止作业，消除隐患；对责任单位可并处5000元以上2万元以下罚款，对责任人员可并处500元以上2000元以下罚款。应负行政责任的，由有关部门给予行政处分。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_57de30009e03_77 := inBand 500000 2000000
theorem rule_57de30009e03_77 (fen : Nat) :
    check_57de30009e03_77 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_57de30009e03_77 499999, check_57de30009e03_77 500000, check_57de30009e03_77 2000000, check_57de30009e03_77 2000001) =
    (false, true, true, false) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第七十八条　违反本条例造成伤亡事故的，对事故责任单位和责任人员按照下列规定给予处罚，应负行政责任的，由有关部门给予行政处分：
（一）发生重伤事故或一次事故造成直接经济损失20万元以下的，由安全生产监督管理部门对责任单位处以1万元以上5万元以下罚款，对责任人员处以1000元以上5000元以下罚款；
（二）发生一次死亡1-2人事故或一次事故造成直接经济损失20万元以上100万元以下的。由安全生产监督管理部门对责任单位处以2万元以上10万元以下罚款，对责任人员处以5000元以上2万元以下罚款；
（三）发生一次死亡3-9人事故或一次事故造成直接经济损失100万元以上300万元以下的，由安全生产监督管理部门对责任单位处以10万元以上50万元以下罚款，对责任人员处以2万元以上10万元以下罚款；
（四）发生一次死亡10-29人事故或一次事故造成直接经济损失300万元以上1000万元以下的，由安全生产监督管理部门对责任单位处以50万元以上200万元以下罚款，对责任人员处以5万元以上20万元以下罚款；
发生生产安全事故被停产停业整顿的生产经营单位，未经验收或者验收不合格擅自从事生产经营活动的，责令立即停止，并处5万元以上10万元以下罚款。
发生国务院认定的特别重大事故后，按照国家有关规定处罚。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_57de30009e03_78 := inBand 1000000 5000000
theorem rule_57de30009e03_78 (fen : Nat) :
    check_57de30009e03_78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_57de30009e03_78 999999, check_57de30009e03_78 1000000, check_57de30009e03_78 5000000, check_57de30009e03_78 5000001) =
    (false, true, true, false) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文
第七十九条　生产经营单位隐瞒不报、谎报或者拖延不报或者故意破坏、伪造事故现场的，除按照第七十八条相关规定处罚外，另行加处责任单位10万元以上20万元以下罚款，加处责任人员1万元以上5万元以下罚款。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def check_57de30009e03_79 := inBand 10000000 20000000
theorem rule_57de30009e03_79 (fen : Nat) :
    check_57de30009e03_79 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_57de30009e03_79 9999999, check_57de30009e03_79 10000000, check_57de30009e03_79 20000000, check_57de30009e03_79 20000001) =
    (false, true, true, false) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第十一条　宗教团体的成立、变更和注销，由申请人向所在地的县级以上地方人民政府宗教事务部门提出申请。县级以上地方人民政府宗教事务部门应当自受理申请之日起二十日内提出审查意见。审查同意的，申请人按照国家社会团体管理的有关规定，到同级人民政府民政部门办理登记。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_41b71eea06fb_11 := remaining .day 20
theorem rule_41b71eea06fb_11 (used : Nat) :
    (∃ r : Int, check_41b71eea06fb_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_41b71eea06fb_11 .day 19, check_41b71eea06fb_11 .day 20, check_41b71eea06fb_11 .day 21, check_41b71eea06fb_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第十九条　宗教团体和寺观教堂开展三个月以上的宗教教职人员教育培训，应当报市（州）人民政府宗教事务部门审批。市（州）人民政府宗教事务部门应当自收到申请之日起二十日内，作出批准或者不予批准的决定。
不超过三个月的宗教教职人员的教育培训，宗教团体和寺观教堂应当在培训前将培训内容、人数、地点等情况报告县级人民政府宗教事务部门。
宗教团体和寺观教堂开展宗教教育培训，应当依法接受县级以上地方人民政府宗教事务部门和有关部门的监督、检查和指导，不得以宗教院校的名义私自招收学员开展教育培训。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_41b71eea06fb_19 := remaining .day 20
theorem rule_41b71eea06fb_19 (used : Nat) :
    (∃ r : Int, check_41b71eea06fb_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_41b71eea06fb_19 .day 19, check_41b71eea06fb_19 .day 20, check_41b71eea06fb_19 .day 21, check_41b71eea06fb_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第二十六条　在宗教活动场所内改建或者新建建筑物，应当经所在地县级以上地方人民政府宗教事务部门批准后，依法办理规划、建设等手续。
拟改建或者新建的建筑不影响宗教活动场所现有布局和功能的，由宗教活动场所报县级人民政府宗教事务部门，县级人民政府宗教事务部门自受理之日起二十日内，作出批准或者不予批准的决定。
拟改建或者新建的建筑物改变宗教活动场所现有布局、风貌和功能的，由县级人民政府宗教事务部门提出意见，属于寺观教堂的，经市（州）人民政府宗教事务部门审核后报省人民政府宗教事务部门，省人民政府宗教事务部门应当自收到材料之日起二十日内，作出批准或者不予批准的决定；属于其他固定宗教活动处所的，报市（州）人民政府宗教事务部门，市（州）人民政府宗教事务部门应当自收到材料之日起二十日内，作出批准或者不予批准的决定。
日数余量 · 「自受理之日起二十日内」
-/
def check_41b71eea06fb_26 := remaining .day 20
theorem rule_41b71eea06fb_26 (used : Nat) :
    (∃ r : Int, check_41b71eea06fb_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_41b71eea06fb_26 .day 19, check_41b71eea06fb_26 .day 20, check_41b71eea06fb_26 .day 21, check_41b71eea06fb_26 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第二十七条　在宗教活动场所内改建或者新建建筑物，应当具备下列条件：
（一）确有改建或者新建建筑物的需要，并经该场所管理组织集体研究同意；
（二）拟改建或者新建建筑物符合该宗教的建筑规制，与该场所的内外环境相协调；
（三）符合国土空间规划和生态环境保护、自然保护区、建设、消防、文物保护、非物质文化遗产保护等方面的规定；
（四）有必要的建设资金，资金来源渠道合法，且不带商业投资性质；
（五）法律、法规规定的其他条件。
全部条件 · 「在宗教活动场所内改建或者新建建筑物，应当具备下列条件：」
-/
def check_41b71eea06fb_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_41b71eea06fb_27 (x1 x2 x3 x4 x5 : Bool) :
    check_41b71eea06fb_27 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_41b71eea06fb_27, and_assoc]
example : (check_41b71eea06fb_27 true true true true true, check_41b71eea06fb_27 true true true true false, check_41b71eea06fb_27 false true true true true) =
    (true, false, false) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第四十条　宗教教职人员有下列情形之一的，认定该宗教教职人员的宗教团体应当到备案部门办理注销备案手续，收回宗教教职人员证书并公告：
（一）违反国家法律、法规、规章及有关规定，被宗教团体取消、解除宗教教职人员身份的；
（二）违反本宗教的教义教规及有关制度，被宗教团体取消、解除宗教教职人员身份的；
（三）自动放弃宗教教职人员身份的；
（四）因其他原因丧失宗教教职人员身份的。
任一情形 · 「宗教教职人员有下列情形之一的，认定该宗教教职人员的宗教团体应当到备案部门办理注销备案手续，收回宗教教职人员证书并公告：」
-/
def check_41b71eea06fb_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_41b71eea06fb_40 (x1 x2 x3 x4 : Bool) :
    check_41b71eea06fb_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_41b71eea06fb_40, and_assoc]
example : (check_41b71eea06fb_40 false false false false, check_41b71eea06fb_40 false false false true, check_41b71eea06fb_40 true false false false) =
    (false, true, true) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第四十四条　跨省举行超过宗教活动场所容纳规模，或者在宗教活动场所之外举行，参加人数超过一定规模、对社会影响较大的大型宗教活动，由市（州）人民政府宗教事务部门按照国家有关规定办理审批。作出批准决定的，市（州）人民政府宗教事务部门应当在批准之日起五日内报省人民政府宗教事务部门备案。
日数余量 · 「五日内」
-/
def check_41b71eea06fb_44 := remaining .day 5
theorem rule_41b71eea06fb_44 (used : Nat) :
    (∃ r : Int, check_41b71eea06fb_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_41b71eea06fb_44 .day 4, check_41b71eea06fb_44 .day 5, check_41b71eea06fb_44 .day 6, check_41b71eea06fb_44 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第四十五条　跨市（州）、县（市、区）举行，并且超过宗教活动场所容纳规模的宗教活动，由主办的宗教团体、寺观教堂在拟举行日的三十日前，向举办地市（州）人民政府宗教事务部门提出申请，市（州）人民政府宗教事务部门自受理之日起十日内在征求同级人民政府公安机关意见后，作出批准或者不予批准的决定。作出批准决定的，应当在批准之日起五日内报省人民政府宗教事务部门备案。
日数余量 · 「自受理之日起十日内」
-/
def check_41b71eea06fb_45 := remaining .day 10
theorem rule_41b71eea06fb_45 (used : Nat) :
    (∃ r : Int, check_41b71eea06fb_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_41b71eea06fb_45 .day 9, check_41b71eea06fb_45 .day 10, check_41b71eea06fb_45 .day 11, check_41b71eea06fb_45 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第五十九条　宗教团体、宗教院校、宗教活动场所接受境外组织和个人捐赠金额超过人民币十万元的，宗教团体报同级人民政府宗教事务部门批准；宗教院校报省人民政府宗教事务部门审批；宗教活动场所报县级人民政府宗教事务部门审批。县级以上地方人民政府宗教事务部门应当自受理申请之日起二十日内，作出批准或者不予批准的决定。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_41b71eea06fb_59 := remaining .day 20
theorem rule_41b71eea06fb_59 (used : Nat) :
    (∃ r : Int, check_41b71eea06fb_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_41b71eea06fb_59 .day 19, check_41b71eea06fb_59 .day 20, check_41b71eea06fb_59 .day 21, check_41b71eea06fb_59 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第六十七条　外国人在本省境内进行宗教活动，应当遵守中国的法律法规，不得有下列行为：
（一）成立宗教组织、设立宗教办事机构、设立宗教活动场所或者开办宗教院校、举办宗教培训班；
（二）在中国公民中发展教徒、委任宗教教职人员、散发宗教宣传品以及进行其他传教活动；
（三）干涉宗教团体、宗教院校、宗教活动场所、宗教临时活动地点的内部事务；
（四）擅自在宗教团体、宗教院校、宗教活动场所、宗教临时活动地点讲经、讲道；
（五）法律、法规禁止的其他宗教活动。
禁止行为 · 「外国人在本省境内进行宗教活动，应当遵守中国的法律法规，不得有下列行为：」
-/
def check_41b71eea06fb_67 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_41b71eea06fb_67 (x1 x2 x3 x4 x5 : Bool) :
    check_41b71eea06fb_67 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_41b71eea06fb_67, and_assoc]
example : (check_41b71eea06fb_67 false false false false false, check_41b71eea06fb_67 false false false false true, check_41b71eea06fb_67 true false false false false) =
    (false, true, true) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文
第七十九条　本条例自2020年2月1日起施行。
施行日 · 「本条例自2020年2月1日起施行。」
-/
def check_41b71eea06fb_79 := reached 20200201
theorem rule_41b71eea06fb_79 (d : Nat) (h : check_41b71eea06fb_79 d) (later : Nat) (le : d ≤ later) :
    check_41b71eea06fb_79 later := reached_later h le
example : ¬ check_41b71eea06fb_79 20200131 ∧ check_41b71eea06fb_79 20200201 := by
  unfold check_41b71eea06fb_79 reached
  decide

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文
第二十八条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_bbe9936eb733_28 := reached 20260301
theorem rule_bbe9936eb733_28 (d : Nat) (h : check_bbe9936eb733_28 d) (later : Nat) (le : d ≤ later) :
    check_bbe9936eb733_28 later := reached_later h le
example : ¬ check_bbe9936eb733_28 20260228 ∧ check_bbe9936eb733_28 20260301 := by
  unfold check_bbe9936eb733_28 reached
  decide

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文
第三十条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_d190300b76ac_30 := reached 20260901
theorem rule_d190300b76ac_30 (d : Nat) (h : check_d190300b76ac_30 d) (later : Nat) (le : d ≤ later) :
    check_d190300b76ac_30 later := reached_later h le
example : ¬ check_d190300b76ac_30 20260831 ∧ check_d190300b76ac_30 20260901 := by
  unfold check_d190300b76ac_30 reached
  decide

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文
第十九条　违反本条例规定，射钉器材生产、销售单位未按照规定登记上传射钉器材有关流向信息的，或者射钉器材使用单位未按照规定建立台账管理制度的，由县级以上地方人民政府公安机关责令限期改正，并予以警告；逾期未改正或者拒不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_2ec83db58aa3_19 := inBand 100000 300000
theorem rule_2ec83db58aa3_19 (fen : Nat) :
    check_2ec83db58aa3_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_2ec83db58aa3_19 99999, check_2ec83db58aa3_19 100000, check_2ec83db58aa3_19 300000, check_2ec83db58aa3_19 300001) =
    (false, true, true, false) := by decide

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文
第二十二条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_2ec83db58aa3_22 := reached 20250701
theorem rule_2ec83db58aa3_22 (d : Nat) (h : check_2ec83db58aa3_22 d) (later : Nat) (le : d ≤ later) :
    check_2ec83db58aa3_22 later := reached_later h le
example : ¬ check_2ec83db58aa3_22 20250630 ∧ check_2ec83db58aa3_22 20250701 := by
  unfold check_2ec83db58aa3_22 reached
  decide

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文
第六十条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_d6911ad3f3a7_60 := reached 20180101
theorem rule_d6911ad3f3a7_60 (d : Nat) (h : check_d6911ad3f3a7_60 d) (later : Nat) (le : d ≤ later) :
    check_d6911ad3f3a7_60 later := reached_later h le
example : ¬ check_d6911ad3f3a7_60 20171231 ∧ check_d6911ad3f3a7_60 20180101 := by
  unfold check_d6911ad3f3a7_60 reached
  decide

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文
第三十四条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_4f733ee067d6_34 := reached 20240901
theorem rule_4f733ee067d6_34 (d : Nat) (h : check_4f733ee067d6_34 d) (later : Nat) (le : d ≤ later) :
    check_4f733ee067d6_34 later := reached_later h le
example : ¬ check_4f733ee067d6_34 20240831 ∧ check_4f733ee067d6_34 20240901 := by
  unfold check_4f733ee067d6_34 reached
  decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文
第十五条　职工发生事故伤害或者按照职业病防治法规定被诊断、鉴定为职业病的，用人单位应当自事故伤害发生之日或者被初次诊断、鉴定为职业病之日起三十日内，按本条例规定向社会保险行政部门提出工伤认定申请。遇有特殊情况，经书面报社会保险行政部门同意，申请时限可以适当延长。
用人单位未按前款规定提出工伤认定申请的，受伤职工或者其近亲属、工会组织在事故伤害发生之日或者被初次诊断、鉴定为职业病之日起一年内，可以直接向社会保险行政部门提出工伤认定申请。
用人单位未在本条第一款规定的时限内提交工伤认定申请，自事故伤害发生之日或者被初次诊断、鉴定为职业病之日起至社会保险行政部门收到工伤认定申请之日止，发生符合国家和本条例规定的工伤保险待遇等有关费用，由该用人单位负担。
日数余量 · 「自事故伤害发生之日或者被初次诊断、鉴定为职业病之日起三十日内」
-/
def check_0b3ea3538ae3_15 := remaining .day 30
theorem rule_0b3ea3538ae3_15 (used : Nat) :
    (∃ r : Int, check_0b3ea3538ae3_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0b3ea3538ae3_15 .day 29, check_0b3ea3538ae3_15 .day 30, check_0b3ea3538ae3_15 .day 31, check_0b3ea3538ae3_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文
第十六条　有下列情形之一的，被延误的时间不计算在工伤认定申请时限内：
（一）受不可抗力影响的；
（二）职工由于被国家机关依法采取强制措施等人身自由受到限制不能申请工伤认定的；
（三）当事人就确认劳动关系申请劳动争议仲裁或者提起民事诉讼的；
（四）其他符合法律法规规定的情形。
任一情形 · 「有下列情形之一的，被延误的时间不计算在工伤认定申请时限内：」
-/
def check_0b3ea3538ae3_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0b3ea3538ae3_16 (x1 x2 x3 x4 : Bool) :
    check_0b3ea3538ae3_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0b3ea3538ae3_16, and_assoc]
example : (check_0b3ea3538ae3_16 false false false false, check_0b3ea3538ae3_16 false false false true, check_0b3ea3538ae3_16 true false false false) =
    (false, true, true) := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文
第十七条　有下列情形之一的，社会保险行政部门不予受理工伤认定申请：
（一）超出工伤认定管辖权范围的；
（二）超过规定申请时限的；
（三）已经作出工伤认定决定，申请人基于同一事实和理由，就同一次伤害情形再次提出申请的；
（四）法律法规规定的不予受理的其他情形。
任一情形 · 「有下列情形之一的，社会保险行政部门不予受理工伤认定申请：」
-/
def check_0b3ea3538ae3_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0b3ea3538ae3_17 (x1 x2 x3 x4 : Bool) :
    check_0b3ea3538ae3_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0b3ea3538ae3_17, and_assoc]
example : (check_0b3ea3538ae3_17 false false false false, check_0b3ea3538ae3_17 false false false true, check_0b3ea3538ae3_17 true false false false) =
    (false, true, true) := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文
第四十三条　用人单位、工伤职工或者近亲属在工伤认定中提供虚假材料的，由社会保险行政部门处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_0b3ea3538ae3_43 := inBand 200000 1000000
theorem rule_0b3ea3538ae3_43 (fen : Nat) :
    check_0b3ea3538ae3_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0b3ea3538ae3_43 199999, check_0b3ea3538ae3_43 200000, check_0b3ea3538ae3_43 1000000, check_0b3ea3538ae3_43 1000001) =
    (false, true, true, false) := by decide

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文
第十八条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_ea068b789041_18 := reached 20221001
theorem rule_ea068b789041_18 (d : Nat) (h : check_ea068b789041_18 d) (later : Nat) (le : d ≤ later) :
    check_ea068b789041_18 later := reached_later h le
example : ¬ check_ea068b789041_18 20220930 ∧ check_ea068b789041_18 20221001 := by
  unfold check_ea068b789041_18 reached
  decide

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文
第三十八条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_0173abf23bc5_38 := reached 20260301
theorem rule_0173abf23bc5_38 (d : Nat) (h : check_0173abf23bc5_38 d) (later : Nat) (le : d ≤ later) :
    check_0173abf23bc5_38 later := reached_later h le
example : ¬ check_0173abf23bc5_38 20260228 ∧ check_0173abf23bc5_38 20260301 := by
  unfold check_0173abf23bc5_38 reached
  decide

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文
第四十八条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_5a1f24bec953_48 := reached 20260801
theorem rule_5a1f24bec953_48 (d : Nat) (h : check_5a1f24bec953_48 d) (later : Nat) (le : d ≤ later) :
    check_5a1f24bec953_48 later := reached_later h le
example : ¬ check_5a1f24bec953_48 20260731 ∧ check_5a1f24bec953_48 20260801 := by
  unfold check_5a1f24bec953_48 reached
  decide

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文
第三十五条　机关、团体、企业事业组织拒绝完成征兵任务的，阻挠公民履行兵役义务的，或者有其他妨害征兵工作行为的，由县级以上地方人民政府责令改正，可以并处二万元以上十万元以下罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，处以警告或者通报批评，可以并处二千元以上一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_426e0aff018a_35 := inBand 2000000 10000000
theorem rule_426e0aff018a_35 (fen : Nat) :
    check_426e0aff018a_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_426e0aff018a_35 1999999, check_426e0aff018a_35 2000000, check_426e0aff018a_35 10000000, check_426e0aff018a_35 10000001) =
    (false, true, true, false) := by decide

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文
第三十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_426e0aff018a_37 := reached 20260101
theorem rule_426e0aff018a_37 (d : Nat) (h : check_426e0aff018a_37 d) (later : Nat) (le : d ≤ later) :
    check_426e0aff018a_37 later := reached_later h le
example : ¬ check_426e0aff018a_37 20251231 ∧ check_426e0aff018a_37 20260101 := by
  unfold check_426e0aff018a_37 reached
  decide

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文
第九条　在技术交易活动中禁止下列行为：
（一）侵犯他人知识产权、技术权益；
（二）提供虚假技术信息、检测结果和评估报告；
（三）串通招标、投标；
（四）以欺诈、胁迫等手段签订技术合同；
（五）损害国家利益、社会公共利益；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中禁止下列行为：」
-/
def check_fa9f1e9728de_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fa9f1e9728de_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fa9f1e9728de_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fa9f1e9728de_9, and_assoc]
example : (check_fa9f1e9728de_9 false false false false false false, check_fa9f1e9728de_9 false false false false false true, check_fa9f1e9728de_9 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文
第三十六条　本条例自2013年6月1日起施行。
施行日 · 「本条例自2013年6月1日起施行。」
-/
def check_30b9508c6962_36 := reached 20130601
theorem rule_30b9508c6962_36 (d : Nat) (h : check_30b9508c6962_36 d) (later : Nat) (le : d ≤ later) :
    check_30b9508c6962_36 later := reached_later h le
example : ¬ check_30b9508c6962_36 20130531 ∧ check_30b9508c6962_36 20130601 := by
  unfold check_30b9508c6962_36 reached
  decide

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文
第十四条　审计机关委托的社会中介机构应当具备下列条件：
（一）具有与委托审计事项所需的资质；
（二）近三年内未受过行业处理和相关行政处罚；
（三）与委托参与审计的政府投资建设项目无利害关系。
全部条件 · 「审计机关委托的社会中介机构应当具备下列条件：」
-/
def check_cf9894ad5548_14 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_cf9894ad5548_14 (x1 x2 x3 : Bool) :
    check_cf9894ad5548_14 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_cf9894ad5548_14, and_assoc]
example : (check_cf9894ad5548_14 true true true, check_cf9894ad5548_14 true true false, check_cf9894ad5548_14 false true true) =
    (true, false, false) := by decide

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文
第十五条　审计机关聘请的专业技术人员应当具备下列条件：
（一）具有相应的专业技术资格证书，且执业满三年以上；
（二）近三年内未受过行业处理和相关行政处罚；
（三）与受聘参与审计的政府投资建设项目无利害关系。
全部条件 · 「审计机关聘请的专业技术人员应当具备下列条件：」
-/
def check_cf9894ad5548_15 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_cf9894ad5548_15 (x1 x2 x3 : Bool) :
    check_cf9894ad5548_15 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_cf9894ad5548_15, and_assoc]
example : (check_cf9894ad5548_15 true true true, check_cf9894ad5548_15 true true false, check_cf9894ad5548_15 false true true) =
    (true, false, false) := by decide

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文
第二十四条　纳入年度审计项目计划的政府投资建设项目，其主管部门和建设单位应当按照审计机关的要求，定期报送项目建设情况；在建设项目交工验收或者试运行期满后三个月内，向审计机关提请竣工决算或者工程结算审计。对具备审计条件的项目，审计机关应当在接收资料后三十日内确定审计组织方式，并书面告知建设单位或者主管部门。
日数余量 · 「三十日内」
-/
def check_cf9894ad5548_24 := remaining .day 30
theorem rule_cf9894ad5548_24 (used : Nat) :
    (∃ r : Int, check_cf9894ad5548_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cf9894ad5548_24 .day 29, check_cf9894ad5548_24 .day 30, check_cf9894ad5548_24 .day 31, check_cf9894ad5548_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文
第十一条　督学的任职应当符合下列条件：
（一）坚持党的基本路线，热爱社会主义教育事业；
（二）熟悉教育法律、法规、规章和国家教育方针、政策，具有相应的理论素养和专业知识；
（三）遵纪守法，坚持原则，公道正派，品行端正，廉洁自律；
（四）热爱教育督导工作，熟悉教育督导业务；
（五）具有大学本科以上学历，从事教育管理、教学或者教育研究工作十年以上，工作实绩突出；
（六）具有较强的组织协调能力、综合分析能力和沟通表达能力；
（七）身体健康，能胜任教育督导工作。
全部条件 · 「督学的任职应当符合下列条件：」
-/
def check_caffaa55116a_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_caffaa55116a_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_caffaa55116a_11 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_caffaa55116a_11, and_assoc]
example : (check_caffaa55116a_11 true true true true true true true, check_caffaa55116a_11 true true true true true true false, check_caffaa55116a_11 false true true true true true true) =
    (true, false, false) := by decide

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文
第三十八条　本条例自2018年11月 1日起施行。
施行日 · 「本条例自2018年11月1日起施行。」
-/
def check_caffaa55116a_38 := reached 20181101
theorem rule_caffaa55116a_38 (d : Nat) (h : check_caffaa55116a_38 d) (later : Nat) (le : d ≤ later) :
    check_caffaa55116a_38 later := reached_later h le
example : ¬ check_caffaa55116a_38 20181031 ∧ check_caffaa55116a_38 20181101 := by
  unfold check_caffaa55116a_38 reached
  decide

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文
第十八条　属于本条例第十五条第一款规定区域内的建设工程项目，或者第十六条第二款规定的建设工程项目，有下列情形之一的，可以使用袋装水泥：
（一）散装水泥无法供应、运输到达施工现场的；
（二）使用特种水泥或者施工工艺有特殊要求的；
（三）水泥使用总量三十吨以下的。
任一情形 · 「属于本条例第十五条第一款规定区域内的建设工程项目，或者第十六条第二款规定的建设工程项目，有下列情形之一的，可以使用袋装水泥：」
-/
def check_94f90ffcbcdb_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_94f90ffcbcdb_18 (x1 x2 x3 : Bool) :
    check_94f90ffcbcdb_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_94f90ffcbcdb_18, and_assoc]
example : (check_94f90ffcbcdb_18 false false false, check_94f90ffcbcdb_18 false false true, check_94f90ffcbcdb_18 true false false) =
    (false, true, true) := by decide

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文
第十九条　属于本条例第十五条第一款规定区域内的建设工程项目，有下列情形之一的，可以现场搅拌混凝土和现场搅拌砂浆：
（一）混凝土使用总量二百立方米以下的；
（二）砂浆使用总量一百吨以下的；
（三）平原地区施工现场八十公里、其他地区施工现场四十公里运输距离内无预拌混凝土、预拌砂浆供应的。
任一情形 · 「属于本条例第十五条第一款规定区域内的建设工程项目，有下列情形之一的，可以现场搅拌混凝土和现场搅拌砂浆：」
-/
def check_94f90ffcbcdb_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_94f90ffcbcdb_19 (x1 x2 x3 : Bool) :
    check_94f90ffcbcdb_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_94f90ffcbcdb_19, and_assoc]
example : (check_94f90ffcbcdb_19 false false false, check_94f90ffcbcdb_19 false false true, check_94f90ffcbcdb_19 true false false) =
    (false, true, true) := by decide

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文
第二十七条　违反本条例第十五条第一款、第十六条规定，违法使用袋装水泥的，由市（州）、县（市、区）人民政府住房城乡建设行政主管部门或者城市管理行政执法部门责令停止违法行为、限期改正，处一万元以上五万元以下的罚款；拒不改正的，责令停止施工。
违反本条例第十五条第一款规定，违法现场搅拌混凝土、砂浆的，由市（州）、县（市、区）人民政府住房城乡建设行政主管部门或者城市管理行政执法部门责令停止违法行为、限期改正，处五万元以上十万元以下的罚款；拒不改正的，责令停止施工。
违反本条例第十五条第一款规定，违法设置移动式搅拌站的，由市（州）、县（市、区）人民政府住房城乡建设行政主管部门或者城市管理行政执法部门责令停止违法行为，处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_94f90ffcbcdb_27 := inBand 1000000 5000000
theorem rule_94f90ffcbcdb_27 (fen : Nat) :
    check_94f90ffcbcdb_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_94f90ffcbcdb_27 999999, check_94f90ffcbcdb_27 1000000, check_94f90ffcbcdb_27 5000000, check_94f90ffcbcdb_27 5000001) =
    (false, true, true, false) := by decide

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文
第二十九条　有关行政机关和散装水泥管理机构及其工作人员违反本条例规定，有下列行为之一的，由有关部门按照管理权限对直接负责的主管人员和其他直接责任人依法追究责任：
（一）对符合国家和省相关技术标准、规程的预拌砂浆企业不依法备案的；
（二）违反法律、法规规定限制市场竞争的；
（三）其他玩忽职守、徇私舞弊、滥用职权的。
任一情形 · 「有关行政机关和散装水泥管理机构及其工作人员违反本条例规定，有下列行为之一的，由有关部门按照管理权限对直接负责的主管人员和其他直接责任人依法追究责任：」
-/
def check_94f90ffcbcdb_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_94f90ffcbcdb_29 (x1 x2 x3 : Bool) :
    check_94f90ffcbcdb_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_94f90ffcbcdb_29, and_assoc]
example : (check_94f90ffcbcdb_29 false false false, check_94f90ffcbcdb_29 false false true, check_94f90ffcbcdb_29 true false false) =
    (false, true, true) := by decide

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文
第三十一条　本条例自2017年6月1日起施行。
施行日 · 「本条例自2017年6月1日起施行。」
-/
def check_94f90ffcbcdb_31 := reached 20170601
theorem rule_94f90ffcbcdb_31 (d : Nat) (h : check_94f90ffcbcdb_31 d) (later : Nat) (le : d ≤ later) :
    check_94f90ffcbcdb_31 later := reached_later h le
example : ¬ check_94f90ffcbcdb_31 20170531 ∧ check_94f90ffcbcdb_31 20170601 := by
  unfold check_94f90ffcbcdb_31 reached
  decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文
第二十八条　自然人、法人和非法人组织需要获取无条件开放公共数据的，可以通过开放平台直接获取；需要获取有条件开放公共数据的，应当依据目录通过开放平台向数据管理机构提出开放申请，并列明理由、依据、用途等。
数据管理机构应当自收到开放申请之日起五个工作日内依据开放目录予以答复，可开放的，应当予以开放；不同意开放的，应当说明理由，并提供依据；数据管理机构依据开放目录不能确定能否开放的，答复期限可以延长五个工作日，并应当通过平台向数据提供单位征求是否开放。
数据提供单位应当在三个工作日内答复数据管理机构，同意开放的，数据管理机构应当在两个工作日内予以开放；不予开放的，应当说明理由，数据管理机构应当在两个工作日内完成审核，并告知数据申请者。
工作日数余量 · 「自收到开放申请之日起五个工作日内」
-/
def check_183c35c39f87_28 := remaining .workday 5
theorem rule_183c35c39f87_28 (used : Nat) :
    (∃ r : Int, check_183c35c39f87_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_183c35c39f87_28 .workday 4, check_183c35c39f87_28 .workday 5, check_183c35c39f87_28 .workday 6, check_183c35c39f87_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文
第三十五条　数据交易应当遵循自愿、平等、公平和诚实守信原则，遵守法律法规和商业道德，履行数据安全保护、个人信息保护、知识产权保护等方面的义务。
有下列情形之一的，不得交易：
（一）危害国家安全、公共利益，侵害个人隐私的；
（二）未经合法权利人授权同意的；
（三）法律、法规规定禁止交易的其他情形。
任一情形 · 「有下列情形之一的，不得交易：」
-/
def check_183c35c39f87_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_183c35c39f87_35 (x1 x2 x3 : Bool) :
    check_183c35c39f87_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_183c35c39f87_35, and_assoc]
example : (check_183c35c39f87_35 false false false, check_183c35c39f87_35 false false true, check_183c35c39f87_35 true false false) =
    (false, true, true) := by decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文
第七十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_183c35c39f87_70 := reached 20230101
theorem rule_183c35c39f87_70 (d : Nat) (h : check_183c35c39f87_70 d) (later : Nat) (le : d ≤ later) :
    check_183c35c39f87_70 later := reached_later h le
example : ¬ check_183c35c39f87_70 20221231 ∧ check_183c35c39f87_70 20230101 := by
  unfold check_183c35c39f87_70 reached
  decide

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文
第八十五条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_c49cfdfca5ba_85 := reached 20231101
theorem rule_c49cfdfca5ba_85 (d : Nat) (h : check_c49cfdfca5ba_85 d) (later : Nat) (le : d ≤ later) :
    check_c49cfdfca5ba_85 later := reached_later h le
example : ¬ check_c49cfdfca5ba_85 20231031 ∧ check_c49cfdfca5ba_85 20231101 := by
  unfold check_c49cfdfca5ba_85 reached
  decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第四十二条　学校和教师发现未成年学生有不良行为的，应当及时制止和纠正，并通知有关未成年学生父母或者其他监护人，进行疏导、处理、教育，或者配合相关部门依法处理。
学校应当依法依规对未成年学生实施纪律处分，保障未成年学生的陈述权、申辩权、举证质证权、申诉权等权利。
未成年学生及其监护人对处分决定不服的，可以向学校或者当地教育行政部门提出申诉。教育行政部门应当进行核查，并在十日内给予书面答复并说明理由。
日数余量 · 「十日内」
-/
def check_fc14fff78fca_42 := remaining .day 10
theorem rule_fc14fff78fca_42 (used : Nat) :
    (∃ r : Int, check_fc14fff78fca_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fc14fff78fca_42 .day 9, check_fc14fff78fca_42 .day 10, check_fc14fff78fca_42 .day 11, check_fc14fff78fca_42 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文
第一百零七条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_fc14fff78fca_107 := reached 20241001
theorem rule_fc14fff78fca_107 (d : Nat) (h : check_fc14fff78fca_107 d) (later : Nat) (le : d ≤ later) :
    check_fc14fff78fca_107 later := reached_later h le
example : ¬ check_fc14fff78fca_107 20240930 ∧ check_fc14fff78fca_107 20241001 := by
  unfold check_fc14fff78fca_107 reached
  decide

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文
第二十六条　本条例自2009年11月1日起施行。
施行日 · 「本条例自2009年11月1日起施行。」
-/
def check_818dbe345820_26 := reached 20091101
theorem rule_818dbe345820_26 (d : Nat) (h : check_818dbe345820_26 d) (later : Nat) (le : d ≤ later) :
    check_818dbe345820_26 later := reached_later h le
example : ¬ check_818dbe345820_26 20091031 ∧ check_818dbe345820_26 20091101 := by
  unfold check_818dbe345820_26 reached
  decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第三十七条　村民委员会当选人数不足应选名额的，不足的名额应当在没有当选的人中另行选举。另行选举时，根据第一次选举得票多少的顺序，按照此前确定的差额数，确定另行选举候选人名单。另行选举候选人以得票多的当选，但得票数不得少于投票数的三分之一。
另行选举不重新进行登记。另行选举可以在选举日当日举行，也可以在选举日后十日内进行，具体时间由村民选举委员会确定。
日数余量 · 「十日内」
-/
def check_68b2532774be_37 := remaining .day 10
theorem rule_68b2532774be_37 (used : Nat) :
    (∃ r : Int, check_68b2532774be_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_68b2532774be_37 .day 9, check_68b2532774be_37 .day 10, check_68b2532774be_37 .day 11, check_68b2532774be_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第四十条　新一届村民委员会产生后，上一届村民委员会的职责自行终止。
上一届村民委员会应当在十日内完成印章、办公场所、办公设施设备、固定资产和流动资金、财务账目、村务档案、债权债务以及其他事务的移交。工作移交由村民选举委员会主持，由乡、民族乡、镇人民政府监督。
新一届村民委员会应当在十五日内组织推选村民小组组长、村民代表和村务监督机构成员。
村民选举委员会应当做好换届材料收集整理，建立选举工作档案，并在新一届村民委员会产生后十日内，移交新一届村民委员会。选举工作档案包括选举文件和选票等资料，应当真实、准确、完整和规范。
日数余量 · 「十五日内」
-/
def check_68b2532774be_40 := remaining .day 15
theorem rule_68b2532774be_40 (used : Nat) :
    (∃ r : Int, check_68b2532774be_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_68b2532774be_40 .day 14, check_68b2532774be_40 .day 15, check_68b2532774be_40 .day 16, check_68b2532774be_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第四十四条　村民委员会成员在职期间有下列情形之一的，其职务自行终止：
（一）丧失行为能力的；
（二）被判处刑罚的；
（三）民主评议连续两次不称职的。
任一情形 · 「村民委员会成员在职期间有下列情形之一的，其职务自行终止：」
-/
def check_68b2532774be_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_68b2532774be_44 (x1 x2 x3 : Bool) :
    check_68b2532774be_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_68b2532774be_44, and_assoc]
example : (check_68b2532774be_44 false false false, check_68b2532774be_44 false false true, check_68b2532774be_44 true false false) =
    (false, true, true) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第四十六条　罢免、补选村民委员会成员或者村民委员会成员辞职和职务自行终止，村民委员会应当及时向全体村民公告，并在五日内报乡、民族乡、镇人民政府和县级有关部门备案。
日数余量 · 「五日内」
-/
def check_68b2532774be_46 := remaining .day 5
theorem rule_68b2532774be_46 (used : Nat) :
    (∃ r : Int, check_68b2532774be_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_68b2532774be_46 .day 4, check_68b2532774be_46 .day 5, check_68b2532774be_46 .day 6, check_68b2532774be_46 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第五十一条　村民对选举程序、办法或者选举结果有异议的，可以向乡、民族乡、镇人民政府或者县级人民政府有关部门提出书面申诉。乡、民族乡、镇人民政府或者县级人民政府有关部门应当在接到申诉后三十日内，作出书面处理决定。当事人对处理决定不服的，可以在接到处理决定书后十五日内向上一级人民政府有关部门提出书面申诉。
日数余量 · 「三十日内」
-/
def check_68b2532774be_51 := remaining .day 30
theorem rule_68b2532774be_51 (used : Nat) :
    (∃ r : Int, check_68b2532774be_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_68b2532774be_51 .day 29, check_68b2532774be_51 .day 30, check_68b2532774be_51 .day 31, check_68b2532774be_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文
第五十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_68b2532774be_53 := reached 20260101
theorem rule_68b2532774be_53 (d : Nat) (h : check_68b2532774be_53 d) (later : Nat) (le : d ≤ later) :
    check_68b2532774be_53 later := reached_later h le
example : ¬ check_68b2532774be_53 20251231 ∧ check_68b2532774be_53 20260101 := by
  unfold check_68b2532774be_53 reached
  decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文
第三十一条　从事村镇供水的单位应当具备下列条件：
（一）符合标准的饮用水源；
（二）符合设计要求的供水设施；
（三）供水水质达到国家生活饮用水卫生标准；
（四）取得卫生行政主管部门核发的卫生许可证；
（五）合格的从业人员；
（六）保证安全、稳定供水的规章制度和设施；
（七）法律、法规规定的其他条件。
全部条件 · 「从事村镇供水的单位应当具备下列条件：」
-/
def check_1bf635de57c3_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_1bf635de57c3_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1bf635de57c3_31 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_1bf635de57c3_31, and_assoc]
example : (check_1bf635de57c3_31 true true true true true true true, check_1bf635de57c3_31 true true true true true true false, check_1bf635de57c3_31 false true true true true true true) =
    (true, false, false) := by decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文
第四十九条　违反本条例第十九条规定，对原水、出厂水、管网末梢水未定期进行水质检测的，由县级以上地方人民政府水行政主管部门责令限期整改；供水水质未达到国家生活饮用水卫
生标准的，由县级以上地方人民政府水行政主管部门责令限期整改，逾期不改或整改不合格的，对供水单位处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1bf635de57c3_49 := inBand 500000 2000000
theorem rule_1bf635de57c3_49 (fen : Nat) :
    check_1bf635de57c3_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1bf635de57c3_49 499999, check_1bf635de57c3_49 500000, check_1bf635de57c3_49 2000000, check_1bf635de57c3_49 2000001) =
    (false, true, true, false) := by decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文
第五十条　违反本条例第二十六条第二款、第三款规定，在村镇供水工程保护控制范围内从事禁止性活动的，由县级以上地方人民政府水行政主管部门责令改正；拒不改正的，处以二千元以上二万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1bf635de57c3_50 := inBand 200000 2000000
theorem rule_1bf635de57c3_50 (fen : Nat) :
    check_1bf635de57c3_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1bf635de57c3_50 199999, check_1bf635de57c3_50 200000, check_1bf635de57c3_50 2000000, check_1bf635de57c3_50 2000001) =
    (false, true, true, false) := by decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文
第五十一条　违反本条例第二十八条规定，擅自改装、迁移、拆除公共供水设施，拆卸、启封、损坏结算水表或者干扰水表正常计量的，由县级以上地方人民政府水行政主管部门责令改正，恢复原状，并处以二千元以上一万元以下罚款；情节严重的，处以一万元以上五万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_1bf635de57c3_51 := inBand 200000 1000000
theorem rule_1bf635de57c3_51 (fen : Nat) :
    check_1bf635de57c3_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_1bf635de57c3_51 199999, check_1bf635de57c3_51 200000, check_1bf635de57c3_51 1000000, check_1bf635de57c3_51 1000001) =
    (false, true, true, false) := by decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文
第五十二条　违反本条例第二十九条规定，擅自在村镇公共供水管道上连接取水设施的，由县级以上地方人民政府水行政主管部门责令改正，恢复原状，并处以一千元以上五千元以下罚款;
擅自将生产、使用有毒有害物质的设施与村镇公共供水管道连接的，由县级水行政主管部门责令纠正，排除危害，并处以二万元以上十万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_1bf635de57c3_52 := inBand 100000 500000
theorem rule_1bf635de57c3_52 (fen : Nat) :
    check_1bf635de57c3_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1bf635de57c3_52 99999, check_1bf635de57c3_52 100000, check_1bf635de57c3_52 500000, check_1bf635de57c3_52 500001) =
    (false, true, true, false) := by decide

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文
第十二条　企业制定的企业产品标准，应当在该企业产品标准发布后30日内按规定向标准化行政主管部门申报备案。
标准化行政主管部门收到企业产品标准备案材料后应当进行审核，对违反国家法律法规、强制性的国家标准、行业标准、地方标准和危及人身、财产安全的企业标准，责令申报备案的企业停止实施，限期改正并重新备案。
日数余量 · 「30日内」
-/
def check_69bcf05b0150_12 := remaining .day 30
theorem rule_69bcf05b0150_12 (used : Nat) :
    (∃ r : Int, check_69bcf05b0150_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_69bcf05b0150_12 .day 29, check_69bcf05b0150_12 .day 30, check_69bcf05b0150_12 .day 31, check_69bcf05b0150_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文
第十六条　任何单位和个人禁止从事下列行为：
（一）执行己废止的国家标准、行业标准、地方标准和企业产品标准；
（二）执行未备案或者到期未复审的企业产品标准；
（三）无标准生产或未按企业产品执行标准生产；
（四）伪造或者冒用企业产品执行标准编号。
禁止行为 · 「任何单位和个人禁止从事下列行为：」
-/
def check_69bcf05b0150_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_69bcf05b0150_16 (x1 x2 x3 x4 : Bool) :
    check_69bcf05b0150_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_69bcf05b0150_16, and_assoc]
example : (check_69bcf05b0150_16 false false false false, check_69bcf05b0150_16 false false false true, check_69bcf05b0150_16 true false false false) =
    (false, true, true) := by decide

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文
第二十五条　对违反本条例第十四条规定生产、销售不符合强制性标准要求的产品的，由县级以上标准化行政主管部门或者有关行政主管部门责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以上3倍以下的罚款；有违法所得的，没收违法所得；对有关责任人处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_69bcf05b0150_25 := inBand 1000000 3000000
theorem rule_69bcf05b0150_25 (fen : Nat) :
    check_69bcf05b0150_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_69bcf05b0150_25 999999, check_69bcf05b0150_25 1000000, check_69bcf05b0150_25 3000000, check_69bcf05b0150_25 3000001) =
    (false, true, true, false) := by decide

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文
第二十八条　对违反本条例第十六条第（一）、（二）项规定的，由县级以上标准化行政主管部门或者有关行政主管部门没收违法生产、销售的产品，责令限期改正；逾期未改正的，责令停止生产、销售并处以1万元以上5万元以下的罚款；对有关责任人处以5000元以上1万元以下罚款。
对违反本条例第十六条第（三）、（四）项规定的，由县级以上标准化行政主管部门或者有关行政主管部门责令停止生产、销售，没收违法生产、销售的产品及违法所得并处以5万元以上10万元以下的罚款；对有关责任人处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_69bcf05b0150_28 := inBand 1000000 5000000
theorem rule_69bcf05b0150_28 (fen : Nat) :
    check_69bcf05b0150_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_69bcf05b0150_28 999999, check_69bcf05b0150_28 1000000, check_69bcf05b0150_28 5000000, check_69bcf05b0150_28 5000001) =
    (false, true, true, false) := by decide

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文
第二十一条　违反本条例规定，有下列行为之一的，由县级以上人民政府林业草原主管部门或其委托具备条件的森林公园管理机构责令纠正，赔偿损失，可并处二百元以下罚款：
（一）损坏园内林木的；
（二）在禁火区吸烟或用火的；
（三）乱刻乱画、污损园内设施的；
（四）在森林公园内不按指定地点经营的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府林业草原主管部门或其委托具备条件的森林公园管理机构责令纠正，赔偿损失，可并处二百元以下罚款：」
-/
def check_ff6dbec764d2_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ff6dbec764d2_21 (x1 x2 x3 x4 : Bool) :
    check_ff6dbec764d2_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ff6dbec764d2_21, and_assoc]
example : (check_ff6dbec764d2_21 false false false false, check_ff6dbec764d2_21 false false false true, check_ff6dbec764d2_21 true false false false) =
    (false, true, true) := by decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文
第四十三条　违反本条例规定，森林防火期内，在森林防火区有下列行为之一，未引起森林火灾的，由县级以上地方人民政府林业行政主管部门责令停止违法行为，给予警告，对个人处二百元以上二千元以下罚款，对单位处二千元以上一万元以下罚款；引起森林火灾的，对个人处二千元以上五千元以下罚款，对单位处一万元以上五万元以下罚款：
（一）经批准野外生产性用火，未按本条例规定采取必要防火措施的；
（二）携带火种和易燃易爆物品进入森林防火区的；
（三）其他野外违规用火行为。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_b96fa3783d71_43 := inBand 20000 200000
theorem rule_b96fa3783d71_43 (fen : Nat) :
    check_b96fa3783d71_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_b96fa3783d71_43 19999, check_b96fa3783d71_43 20000, check_b96fa3783d71_43 200000, check_b96fa3783d71_43 200001) =
    (false, true, true, false) := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文
第三十五条　有下列行为之一的，由植物检疫机构依照国务院《植物检疫条例》第十八条的规定进行处罚；处以罚款的按以下标准执行：
（一）未依照本条例办理植物检疫证书或者在报检过程中弄虚作假的，可处二百元以上一千元以下的罚款；
（二）伪造、涂改、买卖、转让植物检疫单证、印章、标志、封识的，植物检疫机构应当予以没收、销毁，可以并处六百元以上六千元以下的罚款；
（三）未依照本条例规定调运或者生产应施检疫的植物、植物产品的，可处一千元以上八千元以下的罚款；
（四）违反本条例规定，擅自开拆植物、植物产品包装，调换植物、植物产品，或者擅自改变植物、植物产品的规定用途的，可处五百元以上四千元以下的罚款；
（五）引起疫情扩散的，处以二千元以上二万元以下的罚款；情节较重的，处二万元以上五万元以下的罚款。
违反本条例规定调运应施检疫的植物、植物产品，植物检疫机构有权予以封存、没收、销毁或者责令改变用途。销毁所需费用由责任人承担。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_e3255757ff90_35 := inBand 20000 100000
theorem rule_e3255757ff90_35 (fen : Nat) :
    check_e3255757ff90_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e3255757ff90_35 19999, check_e3255757ff90_35 20000, check_e3255757ff90_35 100000, check_e3255757ff90_35 100001) =
    (false, true, true, false) := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文
第三十七条　违反本条例规定，试验、生产、推广带有植物检疫对象的种子、苗木及其他繁殖材料或者违反规定在非疫区进行检疫对象活体试验研究的，由植物检疫机构责令停止违法活动，没收违法所得，可以并处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_e3255757ff90_37 := inBand 200000 1000000
theorem rule_e3255757ff90_37 (fen : Nat) :
    check_e3255757ff90_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e3255757ff90_37 199999, check_e3255757ff90_37 200000, check_e3255757ff90_37 1000000, check_e3255757ff90_37 1000001) =
    (false, true, true, false) := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文
第三十八条　违反本条例规定，不在指定地点种植或者不按要求隔离试种，或者隔离试种期间擅自分散种子、苗木和其他繁殖材料的，对当事人处以一千元以上八千元以下罚款，并责令纠正。
罚款区间 · 「一千元以上八千元以下罚款」
-/
def check_e3255757ff90_38 := inBand 100000 800000
theorem rule_e3255757ff90_38 (fen : Nat) :
    check_e3255757ff90_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 700000 :=
  offset_iff 100000 800000 fen (by decide)
example : (check_e3255757ff90_38 99999, check_e3255757ff90_38 100000, check_e3255757ff90_38 800000, check_e3255757ff90_38 800001) =
    (false, true, true, false) := by decide

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文
第二十条　禁止下列行为：
（一）占用耕地作墓地的；
（二）买卖、出租社会公共墓地以外的土地作墓地、墓穴的；
（三）恢复或建立宗族墓地的；
（四）对国家建设或农田基本建设中已迁移、平毁的坟墓进行返迁或重建的。
禁止行为 · 「禁止下列行为：」
-/
def check_9ebfc8ee6000_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9ebfc8ee6000_20 (x1 x2 x3 x4 : Bool) :
    check_9ebfc8ee6000_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9ebfc8ee6000_20, and_assoc]
example : (check_9ebfc8ee6000_20 false false false false, check_9ebfc8ee6000_20 false false false true, check_9ebfc8ee6000_20 true false false false) =
    (false, true, true) := by decide

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文
第三十一条　任何组织和个人不得有下列行为：
（一）在图书、报刊、音像制品、影视作品、音视频资料、网络等载体以及地域名称、企业名称、品牌商标、广告信息等方面载有否定中华民族共同体、损害民族尊严、伤害民族感情、煽动民族仇恨的内容；
（二）妨害国家通用语言文字的推广普及和规范使用；
（三）歪曲或者恶意炒作各民族的传统文化、历史传说；
（四）制作和传播丑化民族形象、贬低民族身份的文字、图片和音视频等；
（五）参与、支助暴力恐怖活动、民族分裂活动、宗教极端活动；
（六）参与、支助渗透颠覆破坏活动；
（七）其他损害民族团结、伤害民族感情的行为。
禁止行为 · 「任何组织和个人不得有下列行为：」
-/
def check_3442ad3a94db_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3442ad3a94db_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3442ad3a94db_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3442ad3a94db_31, and_assoc]
example : (check_3442ad3a94db_31 false false false false false false false, check_3442ad3a94db_31 false false false false false false true, check_3442ad3a94db_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文
第三十九条　任何组织和个人不得有下列行为：
（一）以地域、民族、风俗习惯和宗教信仰等为由，拒绝或者变相拒绝提供公共服务，在市场准入、招投标等方面设置或者变相设置限制条件；
（二）因民族成份而拒绝或者变相拒绝提供金融、消费、租赁、中介等商业服务；
（三）在考录、招收、招聘职工、员工时，对特定地域、特定民族公民采取拒录、拒收、拒聘等行为；
（四）恶意炒作、散布不同民族公民间发生的矛盾纠纷；
（五）通过故意炒作民族身份，以胁迫或者其他不正当方式谋取利益；
（六）其他损害民族团结、伤害民族感情的行为。
禁止行为 · 「任何组织和个人不得有下列行为：」
-/
def check_3442ad3a94db_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3442ad3a94db_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3442ad3a94db_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3442ad3a94db_39, and_assoc]
example : (check_3442ad3a94db_39 false false false false false false, check_3442ad3a94db_39 false false false false false true, check_3442ad3a94db_39 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文
第七十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_3442ad3a94db_75 := reached 20230101
theorem rule_3442ad3a94db_75 (d : Nat) (h : check_3442ad3a94db_75 d) (later : Nat) (le : d ≤ later) :
    check_3442ad3a94db_75 later := reached_later h le
example : ¬ check_3442ad3a94db_75 20221231 ∧ check_3442ad3a94db_75 20230101 := by
  unfold check_3442ad3a94db_75 reached
  decide

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文
第十二条　因重大庆典等活动确需在民用机场净空保护区域内施放系留气球或者风筝的，应当在7日前向当地机场管理机构提出书面申请。机场管理机构在收到申请之日起3日内做出是否批准的书面答复。
日数余量 · 「3日内」
-/
def check_1547c0c6a78f_12 := remaining .day 3
theorem rule_1547c0c6a78f_12 (used : Nat) :
    (∃ r : Int, check_1547c0c6a78f_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1547c0c6a78f_12 .day 2, check_1547c0c6a78f_12 .day 3, check_1547c0c6a78f_12 .day 4, check_1547c0c6a78f_12 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文
第二十三条　违反本条例第八条第（四）、（八）、（九）项和第十一、十二、十三、十五条规定的，由民航西南管理局会同县级以上人民政府主管部门责令停止违法行为，逾期未改者，对单位、团体给予警告或者处以10000元以上30000元以下的罚款，对个人给予警告或者处以1000元以上5000元以下的罚款。
罚款区间 · 「10000元以上30000元以下的罚款」
-/
def check_1547c0c6a78f_23 := inBand 1000000 3000000
theorem rule_1547c0c6a78f_23 (fen : Nat) :
    check_1547c0c6a78f_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1547c0c6a78f_23 999999, check_1547c0c6a78f_23 1000000, check_1547c0c6a78f_23 3000000, check_1547c0c6a78f_23 3000001) =
    (false, true, true, false) := by decide

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文
第五十条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_4be96bf117c6_50 := reached 20260701
theorem rule_4be96bf117c6_50 (d : Nat) (h : check_4be96bf117c6_50 d) (later : Nat) (le : d ≤ later) :
    check_4be96bf117c6_50 later := reached_later h le
example : ¬ check_4be96bf117c6_50 20260630 ∧ check_4be96bf117c6_50 20260701 := by
  unfold check_4be96bf117c6_50 reached
  decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第十八条　船员有下列行为之一的，航务海事管理机构、渔政管理机构应当依法对其实施处罚并可责令其参加强制性安全培训：
（一）船舶存在安全隐患，未在限定的期限内纠正或者消除的；
（二）以不安全的方式操纵船舶，发生重大险情或者一般及其以上等级事故的；
（三）屡次违反船舶航行规则的；
（四）向船舶外违法排放污染物的；
（五）疲劳驾驶、超时驾驶、酒后驾驶的；
（六）其他危及人身、财产安全的行为。
任一情形 · 「船员有下列行为之一的，航务海事管理机构、渔政管理机构应当依法对其实施处罚并可责令其参加强制性安全培训：」
-/
def check_034771c40f9d_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_034771c40f9d_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_034771c40f9d_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_034771c40f9d_18, and_assoc]
example : (check_034771c40f9d_18 false false false false false false, check_034771c40f9d_18 false false false false false true, check_034771c40f9d_18 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第五十四条　各级人民政府及其有关部门，有下列行为之一的，由有权机关依据管理权限对水上交通安全目标管理责任人给予行政处分：
（一）未按照本条例的规定履行安全管理职责或者落实安全目标管理制度、安全责任制度和安全责任追究制度的；
（二）未按照本条例的规定组织开展水上交通安全监督检查，对容易发生安全事故的单位、设施和场所未采取安全防范措施、明确安全防范责任的；
（三）未按照本条例的规定制定水上交通安全应急救援预案或者启动应急救援预案后不履行职责的。
任一情形 · 「各级人民政府及其有关部门，有下列行为之一的，由有权机关依据管理权限对水上交通安全目标管理责任人给予行政处分：」
-/
def check_034771c40f9d_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_034771c40f9d_54 (x1 x2 x3 : Bool) :
    check_034771c40f9d_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_034771c40f9d_54, and_assoc]
example : (check_034771c40f9d_54 false false false, check_034771c40f9d_54 false false true, check_034771c40f9d_54 true false false) =
    (false, true, true) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第五十五条　县级以上人民政府有关部门、机构直接负责的主管人员和其他直接责任人员有下列行为之一的，由有权机关依法给予行政处分：
（一）不按照法定的安全条件进行审批、许可的；
（二）对审批、许可的安全事项不依法实施监督检查的；
（三）发现船舶、浮动设施不再具备安全航行、停泊、作业条件，而不及时撤销批准或者许可并予以处理的；
（四）对未经审批、许可擅自从事旅客、危险货物运输的船舶不实施监督检查并依法予以处罚的；
（五）对发现的水上交通安全隐患、违反国家和省有关水上交通安全管理规定的行为不及时查处和纠正的。
任一情形 · 「县级以上人民政府有关部门、机构直接负责的主管人员和其他直接责任人员有下列行为之一的，由有权机关依法给予行政处分：」
-/
def check_034771c40f9d_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_034771c40f9d_55 (x1 x2 x3 x4 x5 : Bool) :
    check_034771c40f9d_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_034771c40f9d_55, and_assoc]
example : (check_034771c40f9d_55 false false false false false, check_034771c40f9d_55 false false false false true, check_034771c40f9d_55 true false false false false) =
    (false, true, true) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第五十六条　违反本条例规定，违法从事水上交通、水路运输及服务，港口生产经营，船舶设计、制造和维修，航道、港口建设和维护的生产经营单位，未建立健全安全管理制度，不具备经营、生产或者运行安全条件的，由县级以上航务海事管理机构责令其停业整顿、限期整改；逾期未达到安全条件或者在停业整顿、中止运行、限期整改期间擅自从事生产经营活动的，没收其违法所得，并处以5000元以上5万元以下罚款；情节严重的，
可依法吊销其生产、经营许可证。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_034771c40f9d_56 := inBand 500000 5000000
theorem rule_034771c40f9d_56 (fen : Nat) :
    check_034771c40f9d_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_034771c40f9d_56 499999, check_034771c40f9d_56 500000, check_034771c40f9d_56 5000000, check_034771c40f9d_56 5000001) =
    (false, true, true, false) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第五十七条　违反本条例第十七条规定，聘用无船员适任证书、适任证件的人员担任船员职务的，由县级以上航务海事管理机构责令其立即离岗，对直接责任人员处以2000元以上2万元以下罚款，对聘用单位处以1万元以上10万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_034771c40f9d_57 := inBand 200000 2000000
theorem rule_034771c40f9d_57 (fen : Nat) :
    check_034771c40f9d_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_034771c40f9d_57 199999, check_034771c40f9d_57 200000, check_034771c40f9d_57 2000000, check_034771c40f9d_57 2000001) =
    (false, true, true, false) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第五十八条　违反本条例第二十一条规定的，由县级以上航务海事管理机构责令停止航行或者作业，扣押船舶或者浮动设施，对船舶、浮动设施的所有人或者经营人没收其违法所得，并处以2000元以上2万元以下的罚款；情节严重的，可依法没收其船舶或者浮动设施。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_034771c40f9d_58 := inBand 200000 2000000
theorem rule_034771c40f9d_58 (fen : Nat) :
    check_034771c40f9d_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_034771c40f9d_58 199999, check_034771c40f9d_58 200000, check_034771c40f9d_58 2000000, check_034771c40f9d_58 2000001) =
    (false, true, true, false) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第五十九条　违反本条例第二十二条、第二十三条规定，船舶不具备安全技术条件从事货物、旅客运输，或者超限额载运货物、超定额载运旅客，由县级以上航务海事管理机构责令改正，并处以2万元以上10万元以下罚款；同时可依法对责任船员给予暂扣适任证书、证件6个月以上直至吊销适任证书、证件的处罚；对超载运输的船舶可责令卸载，拒不卸载的，由航务管理机构代为卸载。因卸载而发生的卸货费、存货费、旅客安置费和船舶监管费等费用由船舶所有人或者经营人承担。
自用船舶所有人拒不进行自用船舶登记或者自用船舶不按照限定区域航行；超载、非法载客和从事营业性运输的，由乡（镇）人民政府责令其改正，并处以100元以上500元以下的罚款；情节严重的，可依法没收其船舶。
渔业船舶非法载客和从事营业性运输的，由县级以上航务海事管理机构或者渔政管理机构责令其改正，并处以200元以上2000元以下罚款。情节严重的，可依法没收其船舶。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_034771c40f9d_59 := inBand 2000000 10000000
theorem rule_034771c40f9d_59 (fen : Nat) :
    check_034771c40f9d_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_034771c40f9d_59 1999999, check_034771c40f9d_59 2000000, check_034771c40f9d_59 10000000, check_034771c40f9d_59 10000001) =
    (false, true, true, false) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第六十条　违反本条例第二十六条、第二十七条规定，无危险货物运输经营资质的企业、船舶从事危险货物船舶运输，船舶装卸、运输、储存剧毒危险货物和国家规定禁止船舶运输的其他危险货物的，由县级以上航务海事管理机构责令其停止作业或者航行，对负有责任的船舶所有人或者经营人处以2万元以上10万元以下的罚款；对责任船员给予暂扣适任证书、证件6个月以上直至吊销适任证书、证件的处罚。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_034771c40f9d_60 := inBand 2000000 10000000
theorem rule_034771c40f9d_60 (fen : Nat) :
    check_034771c40f9d_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_034771c40f9d_60 1999999, check_034771c40f9d_60 2000000, check_034771c40f9d_60 10000000, check_034771c40f9d_60 10000001) =
    (false, true, true, false) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第六十一条　违反本条例第二十八条的规定，从事餐饮娱乐服务的水上设施擅自占用航道、港口岸线，不按照规定的停泊区域和停泊方式停泊的；未按规定配备防污设备，造成严重污染的；
从事水上娱乐或者游乐的其他水上设施擅自在通航水域内从事经营活动的，由县级以上航务海事管理机构责令其停止作业、限期整改；有违法所得的，没收其违法所得，并处以5000元以上5万元以下的罚款。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def check_034771c40f9d_61 := inBand 500000 5000000
theorem rule_034771c40f9d_61 (fen : Nat) :
    check_034771c40f9d_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_034771c40f9d_61 499999, check_034771c40f9d_61 500000, check_034771c40f9d_61 5000000, check_034771c40f9d_61 5000001) =
    (false, true, true, false) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第六十二条　违反本条例第三十二条、第三十三条规定，非法从事船舶设计、制造和维修的单位或者擅自超越资质等级承揽船舶设计、制造和维修的单位，由县级以上航务海事管理机构责令其停止作业、限期整改；有违法所得的，没收其违法所得，并处以1万元以上5万元以下罚款；情节严重的，可依法吊销其生产许可证、设计资质等级证书；对直接责任人可予以暂扣资格证书直至吊销资格证书的处罚。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_034771c40f9d_62 := inBand 1000000 5000000
theorem rule_034771c40f9d_62 (fen : Nat) :
    check_034771c40f9d_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_034771c40f9d_62 999999, check_034771c40f9d_62 1000000, check_034771c40f9d_62 5000000, check_034771c40f9d_62 5000001) =
    (false, true, true, false) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文
第六十四条　违反本条例第三十七条、第三十八条、第四十条规定的，由县级以上航务海事管理机构、航道管理机构责令其改正、限期恢复；未在规定的期限内予以恢复的，由县级以上航务海事管理机构、航道管理机构予以强制恢复，其发生的费用由建设或者施工单位承担，并处以1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_034771c40f9d_64 := inBand 1000000 10000000
theorem rule_034771c40f9d_64 (fen : Nat) :
    check_034771c40f9d_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_034771c40f9d_64 999999, check_034771c40f9d_64 1000000, check_034771c40f9d_64 10000000, check_034771c40f9d_64 10000001) =
    (false, true, true, false) := by decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文
第四十八条　违反本条例第二十一条规定，水利工程未经验收或者验收不合格投入使用的，由水行政主管部门责令改正，可处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1ef748246169_48 := inBand 1000000 10000000
theorem rule_1ef748246169_48 (fen : Nat) :
    check_1ef748246169_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1ef748246169_48 999999, check_1ef748246169_48 1000000, check_1ef748246169_48 10000000, check_1ef748246169_48 10000001) =
    (false, true, true, false) := by decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文
第四十九条　违反本条例第二十三条、第二十四条规定的，由水行政主管部门责令停止施工，处一万元以上十万元以下的罚款，造成损失的依法赔偿。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1ef748246169_49 := inBand 1000000 10000000
theorem rule_1ef748246169_49 (fen : Nat) :
    check_1ef748246169_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1ef748246169_49 999999, check_1ef748246169_49 1000000, check_1ef748246169_49 10000000, check_1ef748246169_49 10000001) =
    (false, true, true, false) := by decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文
第五十条　违反本条例第二十五条规定，擅自移动、损坏水利工程的界桩、公告牌的，由水行政主管部门责令改正，可处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_1ef748246169_50 := inBand 50000 200000
theorem rule_1ef748246169_50 (fen : Nat) :
    check_1ef748246169_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1ef748246169_50 49999, check_1ef748246169_50 50000, check_1ef748246169_50 200000, check_1ef748246169_50 200001) =
    (false, true, true, false) := by decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文
第五十一条　违反本条例第二十七条第一款规定，故意损毁水利工程建筑物及其附属设施的，由水行政主管部门责令停止违法行为，处一万元以上五万元以下的罚款，造成损失的依法赔偿。
违反本条例第二十七条第二款规定，擅自操作水利工程设备的，由水行政主管部门处二千元以上一万元以下的罚款，造成损失的依法赔偿。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1ef748246169_51 := inBand 1000000 5000000
theorem rule_1ef748246169_51 (fen : Nat) :
    check_1ef748246169_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1ef748246169_51 999999, check_1ef748246169_51 1000000, check_1ef748246169_51 5000000, check_1ef748246169_51 5000001) =
    (false, true, true, false) := by decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文
第五十四条　违反本条例第三十条规定，擅自在坝顶、堤顶、水闸工作桥上行驶机动车辆的，由水行政主管部门责令停止违法行为，可处五百元以上二千元以下的罚款，造成损失的依法赔偿。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_1ef748246169_54 := inBand 50000 200000
theorem rule_1ef748246169_54 (fen : Nat) :
    check_1ef748246169_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1ef748246169_54 49999, check_1ef748246169_54 50000, check_1ef748246169_54 200000, check_1ef748246169_54 200001) =
    (false, true, true, false) := by decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文
第五十五条　违反本条例第三十一条规定，擅自向水利工程渠道内排放弃水的，由水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款，造成损失的依法赔偿。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1ef748246169_55 := inBand 1000000 5000000
theorem rule_1ef748246169_55 (fen : Nat) :
    check_1ef748246169_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1ef748246169_55 999999, check_1ef748246169_55 1000000, check_1ef748246169_55 5000000, check_1ef748246169_55 5000001) =
    (false, true, true, false) := by decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文
第五十六条　违反本条例第三十三条规定，水利工程所有者、管理者、经营者未按照应急抢险预案及时处置、消除安全隐患的，或者不服从水行政主管部门或者防汛抗旱指挥机构的水量调度指挥的，由水行政主管部门责令限期改正；拒不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_1ef748246169_56 := inBand 1000000 10000000
theorem rule_1ef748246169_56 (fen : Nat) :
    check_1ef748246169_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1ef748246169_56 999999, check_1ef748246169_56 1000000, check_1ef748246169_56 10000000, check_1ef748246169_56 10000001) =
    (false, true, true, false) := by decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文
第五十七条　违反本条例第三十五条规定，侵占、损毁具有历史文化价值的水利工程的，由水行政主管部门责令停止违法行为，采取补救措施，处五万元以上五十万元以下的罚款；造成损失的依法赔偿。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_1ef748246169_57 := inBand 5000000 50000000
theorem rule_1ef748246169_57 (fen : Nat) :
    check_1ef748246169_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1ef748246169_57 4999999, check_1ef748246169_57 5000000, check_1ef748246169_57 50000000, check_1ef748246169_57 50000001) =
    (false, true, true, false) := by decide

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文
第四十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_4a58e0a5b1a2_40 := reached 20230101
theorem rule_4a58e0a5b1a2_40 (d : Nat) (h : check_4a58e0a5b1a2_40 d) (later : Nat) (le : d ≤ later) :
    check_4a58e0a5b1a2_40 later := reached_later h le
example : ¬ check_4a58e0a5b1a2_40 20221231 ∧ check_4a58e0a5b1a2_40 20230101 := by
  unfold check_4a58e0a5b1a2_40 reached
  decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文
第五十三条　未取得取水申请批准文件擅自建设取水工程或者设施的，由县级以上地方各级人民政府水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除或者封闭其取水工程或者设施；逾期不拆除或者不封闭其取水工程或者设施的，由县级以上地方各级人民政府水行政主管部门组织拆除或者封闭，所需费用由违法行为人承担，可以处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_f870708159c4_53 := inBand 2000000 5000000
theorem rule_f870708159c4_53 (fen : Nat) :
    check_f870708159c4_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f870708159c4_53 1999999, check_f870708159c4_53 2000000, check_f870708159c4_53 5000000, check_f870708159c4_53 5000001) =
    (false, true, true, false) := by decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文
第五十四条　违反本条例的规定，伪造、涂改、冒用、倒卖、出租、出借取水申请批准文件、取水许可证，或者以其他形式非法转让取水许可证的，由县级以上地方各级人民政府水行政主管部门没收其违法所得和非法财物，并处五万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f870708159c4_54 := inBand 5000000 10000000
theorem rule_f870708159c4_54 (fen : Nat) :
    check_f870708159c4_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f870708159c4_54 4999999, check_f870708159c4_54 5000000, check_f870708159c4_54 10000000, check_f870708159c4_54 10000001) =
    (false, true, true, false) := by decide

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文
第三十四条　船舶航行、停泊、作业必须遵守有关水路交通安全管理规定和桥区、港区、库区及水路交通管制区的特殊规定。船舶航行时必须保持安全的航行速度和船距，正确使用声、光信号和其他信号。
禁止船舶航行时有下列行为：
（一）超载、超拖或在能见度不良的状况下冒雾航行；
（二）在非夜航航段夜航；
（三）在控制航段追越或进行编队、解队作业。
禁止行为 · 「禁止船舶航行时有下列行为：」
-/
def check_5395ba9b949f_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5395ba9b949f_34 (x1 x2 x3 : Bool) :
    check_5395ba9b949f_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5395ba9b949f_34, and_assoc]
example : (check_5395ba9b949f_34 false false false, check_5395ba9b949f_34 false false true, check_5395ba9b949f_34 true false false) =
    (false, true, true) := by decide

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文
第五十七条　违反本条例第十六条第二款规定，超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的，由地方人民政府生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_faf4e3e98b56_57 := inBand 10000000 100000000
theorem rule_faf4e3e98b56_57 (fen : Nat) :
    check_faf4e3e98b56_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_faf4e3e98b56_57 9999999, check_faf4e3e98b56_57 10000000, check_faf4e3e98b56_57 100000000, check_faf4e3e98b56_57 100000001) =
    (false, true, true, false) := by decide

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文
第五十八条　违反本条例第二十八条第一项、第二项规定，新建、改建、扩建增加含磷污染物排放的建设项目，或者新建磷矿开采项目的，由县级以上地方人民政府依法责令关闭。
违反本条例第二十八条第三项规定，在工业循环冷却水除垢、杀菌过程中加入含磷药剂的，由地方人民政府生态环境主管部门责令停止违法行为，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_faf4e3e98b56_58 := inBand 2000000 20000000
theorem rule_faf4e3e98b56_58 (fen : Nat) :
    check_faf4e3e98b56_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_faf4e3e98b56_58 1999999, check_faf4e3e98b56_58 2000000, check_faf4e3e98b56_58 20000000, check_faf4e3e98b56_58 20000001) =
    (false, true, true, false) := by decide

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文
第六十条　违反本条例第四十七条第二款规定，饮用水供水单位供水水质不符合国家有关标准的，由所在地市、县级人民政府供水主管部门责令改正，处五万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处理。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_faf4e3e98b56_60 := inBand 5000000 20000000
theorem rule_faf4e3e98b56_60 (fen : Nat) :
    check_faf4e3e98b56_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_faf4e3e98b56_60 4999999, check_faf4e3e98b56_60 5000000, check_faf4e3e98b56_60 20000000, check_faf4e3e98b56_60 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
