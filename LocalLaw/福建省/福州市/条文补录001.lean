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

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文
第十二条　有下列情形之一的，当事人可以申请市管理专利工作的部门免费提供专利是否有效的信息：
（一）以专利权作价出资的；
（二）进行专利资产评估的；
（三）技术或者产品进口涉及专利权的；
（四）技术或者产品出口涉及进口国家或者地区专利权的；
（五）设立企业、申报科技计划项目中涉及专利权的；
（六）举办各类技术与产品展览会、展示会、推广会、交易会涉及专利权的；
（七）其他需要提供专利是否有效信息的情形。
任一情形 · 「有下列情形之一的，当事人可以申请市管理专利工作的部门免费提供专利是否有效的信息：」
-/
def check_d30c9db2523d_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d30c9db2523d_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d30c9db2523d_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d30c9db2523d_12, and_assoc]
example : (check_d30c9db2523d_12 false false false false false false false, check_d30c9db2523d_12 false false false false false false true, check_d30c9db2523d_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文
第十九条　在学生伤害事故处理过程中，禁止下列行为：
（一）侮辱、殴打、扣留教职工或者学生及监护人；
（二）侵占、破坏学校房屋、设施、设备；
（三）妨碍学校正常教育教学秩序。
禁止行为 · 「在学生伤害事故处理过程中，禁止下列行为：」
-/
def check_0db562e02bfe_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0db562e02bfe_19 (x1 x2 x3 : Bool) :
    check_0db562e02bfe_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0db562e02bfe_19, and_assoc]
example : (check_0db562e02bfe_19 false false false, check_0db562e02bfe_19 false false true, check_0db562e02bfe_19 true false false) =
    (false, true, true) := by decide

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文
第二十二条　有下列情形之一，造成学生伤害事故的，学校应当依法承担相应的责任：
（一）学校的校舍、场地、其他公共设施，以及学校提供给学生使用的教育教学用具、生活设施、有关设备、食品、药品等不符合国家安全质量标准或者使用标准的；
（二）学校的安全保卫、消防、设备管理等安全制度有疏漏，或者管理混乱，存在安全隐患的；
（三）学校组织教育教学活动，未对学生进行相应的安全防范教育或者未采取必要的安全防范措施的；
（四）学校知道或者应当知道学生有不适应某种场合或者某种活动的特异体质、特定疾病，未予以必要照顾的；
（五）教职工以侮辱、殴打、体罚或者变相体罚等方式伤害学生的；
（六）教职工擅离工作岗位，或者虽然在工作岗位但未履行职责，或者违反工作要求、操作规程的；
（七）对学生非正常缺席、擅自离校，学校知道或者应当知道，但未及时发现或者未及时告知学生父母或者其他监护人，导致学生脱离监护人的保护而发生伤害的；
（八）学生在校期间突发疾病未给予及时救助的；
（九）学校知道或者应当知道教职工患有不适宜担任教育教学工作的疾病，但未采取必要措施，发生教职工伤害学生事故的；
（十）对于可以预见的自然灾害防范不力而造成学生伤害的；
（十一）法律、法规规定的其他应当由学校承担责任的情形。
任一情形 · 「有下列情形之一，造成学生伤害事故的，学校应当依法承担相应的责任：」
-/
def check_0db562e02bfe_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_0db562e02bfe_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_0db562e02bfe_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_0db562e02bfe_22, and_assoc]
example : (check_0db562e02bfe_22 false false false false false false false false false false false, check_0db562e02bfe_22 false false false false false false false false false false true, check_0db562e02bfe_22 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文
第二十三条　 
学生或者其监护人由于过错，有下列情形之一，造成学生伤害事故，应当依法承担相应的责任：
（一）学生实施按其年龄和认知能力应当知道具有危险或者可能危及他人行为的；
（二）学生或者其监护人知道学生有特异体质、特定疾病或者异常心理状况而未告知学校，学校不知道或者难于知道的；
（三）学校知道学生有特异体质、特定疾病或者异常心理状况告知了学生父母或者其他监护人，监护人没有采取相应措施的；
（四）其他有证据证明事故发生是由于学生或者其监护人的过错行为造成的。
任一情形 · 「学生或者其监护人由于过错，有下列情形之一，造成学生伤害事故，应当依法承担相应的责任：」
-/
def check_0db562e02bfe_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0db562e02bfe_23 (x1 x2 x3 x4 : Bool) :
    check_0db562e02bfe_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0db562e02bfe_23, and_assoc]
example : (check_0db562e02bfe_23 false false false false, check_0db562e02bfe_23 false false false true, check_0db562e02bfe_23 true false false false) =
    (false, true, true) := by decide

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文
第二十五条　有下列情形之一，造成学生伤害事故的，学校已履行了相应的职责，学校和学生无过错的，按照有关法律法规处理：
（一）超过现有防御能力的地震、雷击、台风、洪水等自然灾害；
（二）来自学校外部的突发性、偶发性侵害；
（三）其他意外因素。
任一情形 · 「有下列情形之一，造成学生伤害事故的，学校已履行了相应的职责，学校和学生无过错的，按照有关法律法规处理：」
-/
def check_0db562e02bfe_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0db562e02bfe_25 (x1 x2 x3 : Bool) :
    check_0db562e02bfe_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0db562e02bfe_25, and_assoc]
example : (check_0db562e02bfe_25 false false false, check_0db562e02bfe_25 false false true, check_0db562e02bfe_25 true false false) =
    (false, true, true) := by decide

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文
第十二条　 
代表建议、批评和意见，在市人民代表大会会议期间收到的，应当在大会闭会之日起十个工作日内交办；在市人民代表大会闭会期间收到的，应当在收到之日起五个工作日内交办。
工作日数余量 · 「十个工作日内」
-/
def check_a35e949f4005_12 := remaining .workday 10
theorem rule_a35e949f4005_12 (used : Nat) :
    (∃ r : Int, check_a35e949f4005_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a35e949f4005_12 .workday 9, check_a35e949f4005_12 .workday 10, check_a35e949f4005_12 .workday 11, check_a35e949f4005_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文
第十五条　 
承办单位认为交办的代表建议、批评和意见不属于本单位职责范围内的，应当在收到代表建议、批评和意见办理通知后的七个工作日内，以书面形式向市人大常委会代表工作机构或者市人民政府办公厅说明情况，同意退回的，承办单位应当在三个工作日内将该代表建议、批评和意见退回，不得滞留、延误和自行转办。
市人大常委会代表工作机构或者市人民政府办公厅应当在收到退回的代表建议、批评和意见后五个工作日内重新确定承办单位。
工作日数余量 · 「七个工作日内」
-/
def check_a35e949f4005_15 := remaining .workday 7
theorem rule_a35e949f4005_15 (used : Nat) :
    (∃ r : Int, check_a35e949f4005_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_a35e949f4005_15 .workday 6, check_a35e949f4005_15 .workday 7, check_a35e949f4005_15 .workday 8, check_a35e949f4005_15 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文
第二十五条　 
承办单位答复代表时，应当附寄办理意见征询表。属于代表联名提出的建议、批评和意见，只给领衔代表附寄办理意见征询表。
代表应当在收到承办单位答复件后十五个工作日内填写办理意见征询表并寄送市人大常委会代表工作机构和承办单位，属于市人民政府系统的承办单位办理的，同时寄送市人民政府办公厅。属于代表联名提出的建议、批评和意见，领衔代表应当综合联名代表的意见后，在办理意见征询表上提出意见。
承办单位在寄出办理意见征询表的十五个工作日后没有收到代表或者领衔代表寄回的办理意见征询表的，应当及时向代表或者领衔代表了解情况。
工作日数余量 · 「十五个工作日内」
-/
def check_a35e949f4005_25 := remaining .workday 15
theorem rule_a35e949f4005_25 (used : Nat) :
    (∃ r : Int, check_a35e949f4005_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_a35e949f4005_25 .workday 14, check_a35e949f4005_25 .workday 15, check_a35e949f4005_25 .workday 16, check_a35e949f4005_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文
第十四条　法规草案的起草实行立法责任制。起草单位应当在收到年度立法计划之日起三十日内确定起草班子、制定起草进度计划、安排必要的经费，并报告常务委员会法制工作委员会和有关专门委员会、常务委员会有关工作机构。
日数余量 · 「三十日内」
-/
def check_9a18f0e06cd7_14 := remaining .day 30
theorem rule_9a18f0e06cd7_14 (used : Nat) :
    (∃ r : Int, check_9a18f0e06cd7_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9a18f0e06cd7_14 .day 29, check_9a18f0e06cd7_14 .day 30, check_9a18f0e06cd7_14 .day 31, check_9a18f0e06cd7_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文
第五十八条　市人民政府制定的规章，应当自公布之日起三十日内，报送市人民代表大会常务委员会备案。
报送备案的规章包括备案报告、规章文本、说明、公布情况和立法依据表。
日数余量 · 「自公布之日起三十日内」
-/
def check_9a18f0e06cd7_58 := remaining .day 30
theorem rule_9a18f0e06cd7_58 (used : Nat) :
    (∃ r : Int, check_9a18f0e06cd7_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9a18f0e06cd7_58 .day 29, check_9a18f0e06cd7_58 .day 30, check_9a18f0e06cd7_58 .day 31, check_9a18f0e06cd7_58 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文
第五条　  有下列情形之一的，可以举行听证会：
(一)对立法必要性有较大争议的；
(二)法规案的内容对公民、法人或者其他组织切身利益有重大影响的；
(三)常委会组成人员之间对法规案的内容有较大意见分歧的；
(四)其他需要举行听证会的。
任一情形 · 「有下列情形之一的，可以举行听证会：」
-/
def check_71a1000ee845_5 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_71a1000ee845_5 (x1 x2 x3 x4 : Bool) :
    check_71a1000ee845_5 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_71a1000ee845_5, and_assoc]
example : (check_71a1000ee845_5 false false false false, check_71a1000ee845_5 false false false true, check_71a1000ee845_5 true false false false) =
    (false, true, true) := by decide

/- 《福州市人民防空警报设施管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356
原文
第十四条　禁止下列危及警报设施安全及损害其使用效能的行为：
（一）擅自移动、占用或者损坏警报设施；
（二）堵塞警报台通道；
（三）在警报设施专用供电设备或者线路上搭线；
（四）在警报设施及其周围30米范围内存放剧毒、易燃易爆、放射性和腐蚀性物品；
（五）在设置警报设施的建筑物屋顶安装广告牌等有碍警报音响传播的遮挡物；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列危及警报设施安全及损害其使用效能的行为：」
-/
def check_1e290012bfb2_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1e290012bfb2_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1e290012bfb2_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1e290012bfb2_14, and_assoc]
example : (check_1e290012bfb2_14 false false false false false false, check_1e290012bfb2_14 false false false false false true, check_1e290012bfb2_14 true false false false false false) =
    (false, true, true) := by decide

/- 《福州市人民防空警报设施管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356
原文
第十五条　违反本办法第六条第二款的,由人民防空主管部门对当事人给予警告，责令限期改正，拒不改正的，可以对个人处以五百元以上五千元以下的罚款，对单位处以一万元以上五万元以下罚款；造成损失的，责令赔偿损失；构成犯罪的，依法追究刑事责任。
违反本办法第十四条第一项规定的，由人民防空主管部门对当事人给予警告，责令限期改正，可以对个人处以五百元以上二千元以下罚款，对单位处以一万元以上二万元以下罚款；拒不改正的，对个人处以二千元以上五千元以下罚款，对单位处以二万元以上五万元以下罚款。造成损失的，责令赔偿损失；构成犯罪的，依法追究刑事责任。
违反本办法第十四条第二项至第五项规定的,由人民防空主管部门责令改正，并对个人处以二千元以下的罚款，对单位处以一万元以下的罚款；造成损失的，责令赔偿损失。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_1e290012bfb2_15 := inBand 50000 500000
theorem rule_1e290012bfb2_15 (fen : Nat) :
    check_1e290012bfb2_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1e290012bfb2_15 49999, check_1e290012bfb2_15 50000, check_1e290012bfb2_15 500000, check_1e290012bfb2_15 500001) =
    (false, true, true, false) := by decide

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文
第十三条　业主分户账账面住宅专项维修资金余额不足首期住宅专项维修资金金额百分之三十的，业主应当及时续交。
已成立业主大会的，续交方案由业主大会决定。业主大会通过的续交方案应当在小区醒目位置公示十五日以上。业主应当在公示结束后三十日内，将续交资金存入住宅专项维修资金专户。
未成立业主大会的，续交的具体办法由市、县（市）住房和城乡建设主管部门制定。业主应当按照该办法将续交资金存入住宅专项维修资金专户。
日数余量 · 「三十日内」
-/
def check_a7b399073dfb_13 := remaining .day 30
theorem rule_a7b399073dfb_13 (used : Nat) :
    (∃ r : Int, check_a7b399073dfb_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a7b399073dfb_13 .day 29, check_a7b399073dfb_13 .day 30, check_a7b399073dfb_13 .day 31, check_a7b399073dfb_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文
第十六条　业主大会决定自行管理住宅专项维修资金的，业主委员会应当通知市、县（市、区）住房和城乡建设主管部门。
市、县（市、区）住房和城乡建设主管部门应当在收到通知之日起三十日内，通知专户管理银行将住宅专项维修资金划转至业主大会开立的住宅专项维修资金专户，并将有关账目等材料移交业主委员会。
日数余量 · 「三十日内」
-/
def check_a7b399073dfb_16 := remaining .day 30
theorem rule_a7b399073dfb_16 (used : Nat) :
    (∃ r : Int, check_a7b399073dfb_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a7b399073dfb_16 .day 29, check_a7b399073dfb_16 .day 30, check_a7b399073dfb_16 .day 31, check_a7b399073dfb_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文
第三十九条　物业服务企业违反本办法第三十一条第二款规定，虚列工程项目或者工程量的，由住房和城乡建设主管部门追回虚列或者虚增款项，并处虚列或者虚增金额一倍以上二倍以下罚款；构成犯罪的，依法追究刑事责任。
业主委员会或者相关业主违反本办法第三十一条第二款规定，虚列工程项目或者工程量的，由住房和城乡建设主管部门追回虚列或者虚增款项，并对直接负责的主管人员和其他直接责任人员或者相关业主处一万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a7b399073dfb_39 := inBand 1000000 3000000
theorem rule_a7b399073dfb_39 (fen : Nat) :
    check_a7b399073dfb_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a7b399073dfb_39 999999, check_a7b399073dfb_39 1000000, check_a7b399073dfb_39 3000000, check_a7b399073dfb_39 3000001) =
    (false, true, true, false) := by decide

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文
第四十五条　本办法自2025年11月1日起施行。
施行日 · 「本办法自2025年11月1日起施行。」
-/
def check_a7b399073dfb_45 := reached 20251101
theorem rule_a7b399073dfb_45 (d : Nat) (h : check_a7b399073dfb_45 d) (later : Nat) (le : d ≤ later) :
    check_a7b399073dfb_45 later := reached_later h le
example : ¬ check_a7b399073dfb_45 20251031 ∧ check_a7b399073dfb_45 20251101 := by
  unfold check_a7b399073dfb_45 reached
  decide

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文
第二十六条　市、县（市、区）人民政府应当消除本行政区域建成区内的黑臭水体，并建立防止返黑返臭的长效机制，采取引水补水、卫生保洁、排水口管理、河道安全检查、日常巡查监督等措施，保障各类水体质量达到相关标准。
禁止对本市建成区内的水体实施下列行为：
（一）直接排放未经处理的污水；
（二）随意倾倒、填埋、贮存、堆放固体废弃物；
（三）法律法规规定的其他破坏水体质量的行为。
禁止行为 · 「禁止对本市建成区内的水体实施下列行为：」
-/
def check_7b43cc60864e_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7b43cc60864e_26 (x1 x2 x3 : Bool) :
    check_7b43cc60864e_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7b43cc60864e_26, and_assoc]
example : (check_7b43cc60864e_26 false false false, check_7b43cc60864e_26 false false true, check_7b43cc60864e_26 true false false) =
    (false, true, true) := by decide

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文
第六十四条　违反本条例第三十一条第二款规定，在饮用水水源保护区和河道内丢弃农药的，由农业农村主管部门责令改正，对单位处五万元以上十万元以下罚款，对个人处二千元以上一万元以下罚款；在饮用水水源保护区和河道内丢弃农药包装物或者清洗施药器械的，由农业农村主管部门责令改正，对单位处五万元以上十万元以下罚款，对个人处一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_7b43cc60864e_64 := inBand 200000 1000000
theorem rule_7b43cc60864e_64 (fen : Nat) :
    check_7b43cc60864e_64 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7b43cc60864e_64 199999, check_7b43cc60864e_64 200000, check_7b43cc60864e_64 1000000, check_7b43cc60864e_64 1000001) =
    (false, true, true, false) := by decide

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文
第六十六条　违反本条例第五十四条第三款规定，在地下水禁止开采区内新建、改建或者扩建地下水取水工程的，由水行政主管部门责令停止违法行为，限期拆除或者封闭其取水工程；逾期不拆除或者封闭的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_7b43cc60864e_66 := inBand 5000000 10000000
theorem rule_7b43cc60864e_66 (fen : Nat) :
    check_7b43cc60864e_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7b43cc60864e_66 4999999, check_7b43cc60864e_66 5000000, check_7b43cc60864e_66 10000000, check_7b43cc60864e_66 10000001) =
    (false, true, true, false) := by decide

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文
第六十九条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_7b43cc60864e_69 := reached 20240701
theorem rule_7b43cc60864e_69 (d : Nat) (h : check_7b43cc60864e_69 d) (later : Nat) (le : d ≤ later) :
    check_7b43cc60864e_69 later := reached_later h le
example : ¬ check_7b43cc60864e_69 20240630 ∧ check_7b43cc60864e_69 20240701 := by
  unfold check_7b43cc60864e_69 reached
  decide

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文
第十八条　违反本条例第十五条第一项至第三项规定的，由相关主管部门责令管理者和经营者限期改正，逾期不改正的，处以二千元以上五千元以下罚款。
违反本条例第十五条第四项规定的，由相关主管部门责令管理者和经营者改正，并处以五千元以上一万元以下罚款。
法律、法规另有规定的，从其规定。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_c628b85c2c8b_18 := inBand 200000 500000
theorem rule_c628b85c2c8b_18 (fen : Nat) :
    check_c628b85c2c8b_18 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_c628b85c2c8b_18 199999, check_c628b85c2c8b_18 200000, check_c628b85c2c8b_18 500000, check_c628b85c2c8b_18 500001) =
    (false, true, true, false) := by decide

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文
第十三条　任何单位和个人在城市建设中发现可能具有保护价值的建筑物、构筑物，可以向所在地城乡建设主管部门报告。城乡建设主管部门应当会同市历史文化名城保护管理机构、文物等有关部门及时勘验，在五个工作日内提出处理意见，确认为先予保护对象的，应当采取保护现场、设置标志等先予保护措施，同时书面告知所有权人、使用人或者管理人。
已采取先予保护措施的建筑物、构筑物，市历史文化名城保护管理机构应当在七个工作日内组织专家进行评审论证。确认具有保护价值的，列入保护名录；不具有保护价值的，在二个工作日内书面通知所有权人、使用人或者管理人解除先予保护措施。
工作日数余量 · 「七个工作日内」
-/
def check_25f57fdafde8_13 := remaining .workday 7
theorem rule_25f57fdafde8_13 (used : Nat) :
    (∃ r : Int, check_25f57fdafde8_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_25f57fdafde8_13 .workday 6, check_25f57fdafde8_13 .workday 7, check_25f57fdafde8_13 .workday 8, check_25f57fdafde8_13 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文
第四十条　违反本条例第二十七条第二款规定，有下列情形之一的，由历史文化名城保护管理机构责令限期改正；逾期不改正的，按照下列规定进行处罚：
（一）擅自设置、移动、涂改或者损毁历史文化街区、名镇、名村，历史风貌区、传统村落和历史建筑群、历史建筑的保护标志的，对单位处以一万元以上五万元以下的罚款，对个人处以一千元以上一万元以下的罚款；
（二）擅自设置、移动、涂改或者损毁传统风貌建筑的保护标志的，对单位处一千元以上五千元以下的罚款，对个人处五百元以上一千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_25f57fdafde8_40 := inBand 1000000 5000000
theorem rule_25f57fdafde8_40 (fen : Nat) :
    check_25f57fdafde8_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_25f57fdafde8_40 999999, check_25f57fdafde8_40 1000000, check_25f57fdafde8_40 5000000, check_25f57fdafde8_40 5000001) =
    (false, true, true, false) := by decide

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文
第十六条　古树名木实行养护责任制。养护责任人应当按照下列规定确定：
（一）机关、团体、企事业单位和不可移动文物保护单位、宗教活动场所等用地范围内的古树名木，由所在单位负责养护；
（二）机场、铁路、公路、江河堤坝和水库湖渠等用地范围内的古树名木，由其管理单位负责养护；
（三）自然保护区、林场用地范围内的古树名木，由其管理单位负责养护；
（四）城市公园、广场、道路绿地等公共用地范围内的古树名木，由其管理单位负责养护；
（五）城市住宅小区、居民私人庭院内的古树名木，由所有权人或者其委托的单位负责养护；
（六）乡镇公共用地范围内的古树名木，由乡镇人民政府负责养护；
（七）农村承包土地上的古树名木，由承包方负责养护；农村宅基地上的古树名木，由宅基地使用权人负责养护；农村其他土地范围内的古树名木，由村民委员会负责养护。
前款规定范围以外的古树名木或者权属不清的古树名木，养护责任人由所在地县（市、区）古树名木主管部门确定。养护责任人无力承担养护责任的，由县（市、区）古树名木主管部门根据实际情况确定养护责任人。
古树名木养护责任人发生变更，原养护责任人应当在十日内向县（市、区）古树名木主管部门报告。
日数余量 · 「十日内」
-/
def check_b3096f3b2d62_16 := remaining .day 10
theorem rule_b3096f3b2d62_16 (used : Nat) :
    (∃ r : Int, check_b3096f3b2d62_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b3096f3b2d62_16 .day 9, check_b3096f3b2d62_16 .day 10, check_b3096f3b2d62_16 .day 11, check_b3096f3b2d62_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文
第二十四条　禁止下列损害古树名木及其生长环境的行为：
（一）砍伐古树名木；
（二）剥损树皮、挖根、向古树名木灌注有毒有害物质；
（三）刻划、钉钉子、悬挂重物或者以古树名木为支撑物；
（四）在保护范围内非通透性硬化地面，种植有碍树木生长的其他植物，挖坑取土，采石取砂，使用明火，排烟，堆放重物、易燃易爆物品，倾倒污水、垃圾以及有毒有害物品；
（五）擅自移动或者损坏保护牌、保护设施；
（六）法律、法规规定的其他损害行为。
禁止行为 · 「禁止下列损害古树名木及其生长环境的行为：」
-/
def check_b3096f3b2d62_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b3096f3b2d62_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b3096f3b2d62_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b3096f3b2d62_24, and_assoc]
example : (check_b3096f3b2d62_24 false false false false false false, check_b3096f3b2d62_24 false false false false false true, check_b3096f3b2d62_24 true false false false false false) =
    (false, true, true) := by decide

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文
第二十五条　禁止擅自移植古树名木。
有下列情形之一的，可以申请移植，实行异地保护：
（一）生长环境已不适宜古树名木继续生长，可能导致古树名木死亡的；
（二）古树名木的生长状况对人身、财产安全和重大公共利益可能造成危害，且采取防护措施无法消除安全隐患的；
（三）因省级以上重点基础设施、社会民生项目无法避让的。
任一情形 · 「有下列情形之一的，可以申请移植，实行异地保护：」
-/
def check_b3096f3b2d62_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b3096f3b2d62_25 (x1 x2 x3 : Bool) :
    check_b3096f3b2d62_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b3096f3b2d62_25, and_assoc]
example : (check_b3096f3b2d62_25 false false false, check_b3096f3b2d62_25 false false true, check_b3096f3b2d62_25 true false false) =
    (false, true, true) := by decide

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文
第三十三条　违反本办法第十六条第三款、第十八条规定，养护责任人未报告、劝阻的，由古树名木主管部门对个人予以通报批评，对单位处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b3096f3b2d62_33 := inBand 10000 100000
theorem rule_b3096f3b2d62_33 (fen : Nat) :
    check_b3096f3b2d62_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b3096f3b2d62_33 9999, check_b3096f3b2d62_33 10000, check_b3096f3b2d62_33 100000, check_b3096f3b2d62_33 100001) =
    (false, true, true, false) := by decide

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文
第三十四条　违反本办法第二十三条第一款规定，在保护范围内新建、改建、扩建建筑物、构筑物和有碍树木生长设施的，由古树名木主管部门责令改正，并处五千元以上五万元以下的罚款。
违反本办法第二十三条第二款、第三款规定，房屋征迁实施单位、建设单位未制定保护方案、保护方案未经批准开始施工或者未按照保护方案进行施工的，由古树名木主管部门责令限期改正，并处十万元以上三十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b3096f3b2d62_34 := inBand 500000 5000000
theorem rule_b3096f3b2d62_34 (fen : Nat) :
    check_b3096f3b2d62_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b3096f3b2d62_34 499999, check_b3096f3b2d62_34 500000, check_b3096f3b2d62_34 5000000, check_b3096f3b2d62_34 5000001) =
    (false, true, true, false) := by decide

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文
第三十五条　违反本办法第二十四条第一项规定，砍伐古树名木的，由古树名木主管部门责令按照古树名木评估值赔偿损失，并处与该评估值等额罚款；构成犯罪的，依法追究刑事责任。
违反本办法第二十四条其他规定，有下列行为之一的，由古树名木主管部门责令停止侵害行为，并按照下列规定处以罚款：
（一）剥损树皮、挖根、向古树名木灌注有毒有害物质，处二千元以上二万元以下的罚款；
（二）刻划、钉钉子、悬挂重物或者以古树名木为支撑物，处三百元以上三千元以下的罚款；
（三）在保护范围内非通透性硬化地面，种植有碍树木生长的其他植物，挖坑取土，采石取砂，处一千元以上一万元以下的罚款；
（四）在保护范围内使用明火，排烟，堆放重物、易燃易爆物品，倾倒污水、垃圾以及有毒有害物品，处五百元以上五千元以下的罚款；
（五）擅自移动或者损坏保护牌、保护设施，处五百元以上五千元以下的罚款。
任一情形 · 「违反本办法第二十四条其他规定，有下列行为之一的，由古树名木主管部门责令停止侵害行为，并按照下列规定处以罚款：」
-/
def check_b3096f3b2d62_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b3096f3b2d62_35 (x1 x2 x3 x4 x5 : Bool) :
    check_b3096f3b2d62_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b3096f3b2d62_35, and_assoc]
example : (check_b3096f3b2d62_35 false false false false false, check_b3096f3b2d62_35 false false false false true, check_b3096f3b2d62_35 true false false false false) =
    (false, true, true) := by decide

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文
第三十九条　本办法自2024年1月1日起施行。
施行日 · 「本办法自2024年1月1日起施行。」
-/
def check_b3096f3b2d62_39 := reached 20240101
theorem rule_b3096f3b2d62_39 (d : Nat) (h : check_b3096f3b2d62_39 d) (later : Nat) (le : d ≤ later) :
    check_b3096f3b2d62_39 later := reached_later h le
example : ¬ check_b3096f3b2d62_39 20231231 ∧ check_b3096f3b2d62_39 20240101 := by
  unfold check_b3096f3b2d62_39 reached
  decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文
第十七条　建设项目附属绿化工程应当与建设项目主体工程同时规划、同时设计、同时投资。
城乡规划主管部门对建设项目的建设工程规划总平面图进行审批后，应当在二个工作日内抄告园林绿化主管部门。
建设单位应当按照批准的建设工程规划总平面图进行园林绿化建设，完成绿化的时间不得迟于主体工程竣工后的下一个绿化季节。
园林绿化工程和建设项目附属绿化工程应当纳入建设工程竣工验收范围。
工作日数余量 · 「二个工作日内」
-/
def check_29311054c9b5_17 := remaining .workday 2
theorem rule_29311054c9b5_17 (used : Nat) :
    (∃ r : Int, check_29311054c9b5_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_29311054c9b5_17 .workday 1, check_29311054c9b5_17 .workday 2, check_29311054c9b5_17 .workday 3, check_29311054c9b5_17 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文
第二十五条　任何单位和个人不得擅自改变园林绿化规划用地性质或者占用园林绿化用地。
因公共利益确需改变园林绿化规划用地性质或者占用园林绿化用地的，应当经城乡规划主管部门会同园林绿化主管部门报同级人民政府批准。建设单位应当就近在同一等级范围内建设同等面积的园林绿地；不能就近建设的，建设单位应当按照规定缴纳绿化补偿费。
因公共设施建设需要临时占用园林绿地的，应当经园林绿化主管部门批准，并按照规定缴纳绿化补偿费。临时占用园林绿地的期限不得超过一年；确因技术工艺需要延长的，应当办理延期手续，延期最长不得超过一年；临时占用期满，应当在十个工作日内恢复。
工作日数余量 · 「十个工作日内」
-/
def check_29311054c9b5_25 := remaining .workday 10
theorem rule_29311054c9b5_25 (used : Nat) :
    (∃ r : Int, check_29311054c9b5_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_29311054c9b5_25 .workday 9, check_29311054c9b5_25 .workday 10, check_29311054c9b5_25 .workday 11, check_29311054c9b5_25 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文
第二十六条　禁止下列损害园林绿化的行为：
（一）在园林绿地上停放车辆；
（二）在园林绿地和道路两侧绿篱内设置营业摊点、饲养家畜家禽、放牧、私囤苗木、种植蔬菜及其他农作物；
（三）在园林绿地内堆放物料；
（四）在树木根部封砌、封固地面；
（五）向园林绿地和树木倾倒生活垃圾、污水等废弃物；
（六）偷盗、损坏树木花草；
（七）损坏园林绿化设施；
（八）在树冠下或者草坪、花坛上用火；
（九）利用树木搭棚、架设线路和拉直钢筋；
（十）在树木上刻字、打钉和栓系牲畜；
（十一）在距离树木二米以内挖土、挖坑和挖窑；
（十二）其他损害园林绿化的行为。
禁止行为 · 「禁止下列损害园林绿化的行为：」
-/
def check_29311054c9b5_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_29311054c9b5_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_29311054c9b5_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_29311054c9b5_26, and_assoc]
example : (check_29311054c9b5_26 false false false false false false false false false false false false, check_29311054c9b5_26 false false false false false false false false false false false true, check_29311054c9b5_26 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文
第二十八条　符合本条例第二十七条规定，需要砍伐、移植树木的，按照下列权限审批：
（一）市城市规划区范围内砍伐、移植树木的，报市园林绿化主管部门审批；一处一次砍伐、移植胸径二十公分以上且数量达十株以上的，还需上报市人民政府批准，并报市人大常委会备案；
（二）县（市）规划区范围内砍伐、移植树木的，报县（市）园林绿化主管部门审批；一处一次砍伐、移植胸径二十公分以上且数量达十株以上的，报县（市）人民政府批准，并报县（市）人大常委会备案。
有关单位为抢险救灾和处理事故等紧急情况，必须砍伐、移植树木的，在告知园林绿化主管部门后可先行处理，但事后三个工作日内须向园林绿化主管部门补办手续。
经批准移植的树木，园林绿化主管部门应当公布移植地点、数量、树种、规格等，接受公众监督。
工作日数余量 · 「三个工作日内」
-/
def check_29311054c9b5_28 := remaining .workday 3
theorem rule_29311054c9b5_28 (used : Nat) :
    (∃ r : Int, check_29311054c9b5_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_29311054c9b5_28 .workday 2, check_29311054c9b5_28 .workday 3, check_29311054c9b5_28 .workday 4, check_29311054c9b5_28 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文
第三十六条　违反本条例第二十五条第一款规定的，由园林绿化主管部门责令限期改正、恢复原状，并按照下列规定予以罚款：
（一）擅自改变园林绿化规划用地性质的，按照面积每平方米处以二百元以上五百元以下罚款；
（二）户外广告牌占用园林绿地的，按照牌面面积每平方米处以三千元罚款；
（三）立杆构筑物占用园林绿地的，按照高度每米处以三千元罚款；
（四）其他建（构）筑物或者设施占用园林绿地的，按照每平方米处以一千元以上三千元以下罚款。
违反本条例第二十五条第三款规定，临时占用园林绿地超过批准期限、面积，或者期满后未恢复原状的，由园林绿化主管部门责令限期退还、恢复原状，并按照所占园林绿地面积每平方米处以二百元以上五百元以下罚款；造成损失的，承担赔偿责任。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_29311054c9b5_36 := inBand 100000 300000
theorem rule_29311054c9b5_36 (fen : Nat) :
    check_29311054c9b5_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_29311054c9b5_36 99999, check_29311054c9b5_36 100000, check_29311054c9b5_36 300000, check_29311054c9b5_36 300001) =
    (false, true, true, false) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文
第三十七条　违反本条例第二十六条规定的，由园林绿化主管部门责令立即停止损害行为、采取补救措施、赔偿损失，并按照下列规定予以罚款：
（一）违反第一项规定的，处以五百元以上一千元以下罚款；
（二）违反第二项、第三项、第四项、第六项、第八项规定的，处以一百元以上五百元以下罚款；
（三）违反第七项、第九项、第十项、第十一项规定的，处以三百元以上五百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_29311054c9b5_37 := inBand 50000 100000
theorem rule_29311054c9b5_37 (fen : Nat) :
    check_29311054c9b5_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_29311054c9b5_37 49999, check_29311054c9b5_37 50000, check_29311054c9b5_37 100000, check_29311054c9b5_37 100001) =
    (false, true, true, false) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文
第三十八条　违反本条例第三十条规定的，由园林绿化主管部门责令限期改正；逾期未改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_29311054c9b5_38 := inBand 500000 1000000
theorem rule_29311054c9b5_38 (fen : Nat) :
    check_29311054c9b5_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_29311054c9b5_38 499999, check_29311054c9b5_38 500000, check_29311054c9b5_38 1000000, check_29311054c9b5_38 1000001) =
    (false, true, true, false) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文
第二十三条　市城乡规划主管部门负责市辖区及市人民政府指定区域范围内的建设项目规划管理工作，核发建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证。
县（市）城乡规划主管部门负责本行政区域的建设项目规划管理工作，核发所辖区域内的建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证。
市城市总体规划中心城区范围内涉及的县（市）区域及市人民政府确定的重点区域建设项目，实行建设项目选址意见书、建设用地规划许可证、建设工程规划许可证规划审批备案制度，原审批部门应当在十个工作日内将已审批通过的项目报市城乡规划主管部门备案审查。
法律、法规对于分级审批另有规定的，从其规定。
工作日数余量 · 「十个工作日内」
-/
def check_563a7d952d40_23 := remaining .workday 10
theorem rule_563a7d952d40_23 (used : Nat) :
    (∃ r : Int, check_563a7d952d40_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_563a7d952d40_23 .workday 9, check_563a7d952d40_23 .workday 10, check_563a7d952d40_23 .workday 11, check_563a7d952d40_23 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文
第二十六条　以划拨方式取得国有建设用地使用权的，建设单位在报送有关部门审批或者核准前，应当向城乡规划主管部门申请核发选址意见书。经审查符合条件的，城乡规划主管部门应当自受理申请之日起三十日内核发选址意见书。
以出让方式取得国有建设用地使用权的项目不需要申请选址意见书。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_563a7d952d40_26 := remaining .day 30
theorem rule_563a7d952d40_26 (used : Nat) :
    (∃ r : Int, check_563a7d952d40_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_563a7d952d40_26 .day 29, check_563a7d952d40_26 .day 30, check_563a7d952d40_26 .day 31, check_563a7d952d40_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文
第二十八条　以出让方式取得国有建设用地使用权的建设项目，在签订国有建设用地使用权出让合同后，建设单位应当持建设项目的批准、核准或者备案文件和国有建设用地使用权出让合同等，向项目所在地城乡规划主管部门领取建设用地规划许可证。城乡规划主管部门应当自受理申请之日起十日内核发建设用地规划许可证。
日数余量 · 「自受理申请之日起十日内」
-/
def check_563a7d952d40_28 := remaining .day 10
theorem rule_563a7d952d40_28 (used : Nat) :
    (∃ r : Int, check_563a7d952d40_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_563a7d952d40_28 .day 9, check_563a7d952d40_28 .day 10, check_563a7d952d40_28 .day 11, check_563a7d952d40_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文
第三十条　在规划区范围内新建、改建或者扩建建筑物、构筑物、道路、管线或者其他工程设施，建设单位或者个人应当向城乡规划主管部门申请办理建设工程规划许可证。经审查符合条件的，城乡规划主管部门应当自受理申请之日起三十日内核发建设工程规划许可证。
申请核发建设工程规划许可证，建设单位应当提交使用土地的有关证明文件和建设工程设计方案等材料；需要编制修建性详细规划的建设项目，还应当提供修建性详细规划。
建设单位或者个人应当在建设工程规划许可证有效期内，向建设主管部门申请办理施工许可手续。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_563a7d952d40_30 := remaining .day 30
theorem rule_563a7d952d40_30 (used : Nat) :
    (∃ r : Int, check_563a7d952d40_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_563a7d952d40_30 .day 29, check_563a7d952d40_30 .day 30, check_563a7d952d40_30 .day 31, check_563a7d952d40_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文
第三十六条　未经城市供水行政主管部门批准建设城市供水工程，或者不具备相应的资质从事城市供水工程设计、施工及监理的，由城市供水行政主管部门责令停止违法行为，并可处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_d57f67a8d2c5_36 := inBand 5000000 10000000
theorem rule_d57f67a8d2c5_36 (fen : Nat) :
    check_d57f67a8d2c5_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d57f67a8d2c5_36 4999999, check_d57f67a8d2c5_36 5000000, check_d57f67a8d2c5_36 10000000, check_d57f67a8d2c5_36 10000001) =
    (false, true, true, false) := by decide

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文
第三十七条　供水企业有下列行为之一的，由城市供水行政主管部门责令改正并可处以罚款：
（一）自建设施未经许可擅自对外供水的，处以五万元以上十万元以下的罚款；
（二）使用未验收或者验收不合格的供水工程的，处以一万元以上五万元以下的罚款；
（三）因供水企业的责任造成供水水质、服务水压不符合国家标准的，处以一万元以上五万元以下的罚款；
（四）擅自停止供水或者未履行停水通知义务的，处以一万元以上三万元以下的罚款；
（五）未按本办法规定履行供水设施管理和维护职责的，处以三千元以上一万元以下的罚款；
（六）未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的，处以三千元以上一万元以下的罚款。
前款违法行为，情节严重的，报经县级以上人民政府批准，可以责令停业整顿；造成他人损失的，应当承担相应的赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_d57f67a8d2c5_37 := inBand 5000000 10000000
theorem rule_d57f67a8d2c5_37 (fen : Nat) :
    check_d57f67a8d2c5_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d57f67a8d2c5_37 4999999, check_d57f67a8d2c5_37 5000000, check_d57f67a8d2c5_37 10000000, check_d57f67a8d2c5_37 10000001) =
    (false, true, true, false) := by decide

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文
第三十八条　违反本办法规定，有下列行为之一的，由城市供水行政主管部门责令改正：
（一）窃水或者转供城市公共供水的；
（二）在城市公共供水管道及其附属设施的安全保护范围内进行危害供水设施安全活动的；
（三）擅自将自建设施供水管网系统与城市公共供水管网系统连接的；
（四）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接的；
（五）在城市公共供水管道上直接装泵抽水的；
（六）擅自拆除、改装、迁移城市公共供水设施的；
（七）擅自开启消火栓或者破封消防旁通管用于与消防无关活动的；
（八）擅自改变用水性质的；
（九）利用城市公共供水管道作避雷装置或者电器接零、接地的；
（十）施工时未对供水管道采取保护措施或者保护措施不当影响正常供水的。
有前款第一项、第五项、第八项所列行为之一的，应当补缴水费并处以应缴交水费的二倍以上五倍以下的罚款。有前款其他项所列行为之一，属单位用户的，可处以一万元以上五万元以下的罚款；属个人用户的，可处以一千元以上一万元以下的罚款。造成损失的，依法承担赔偿责任。
有本条第一款第一项、第三项、第四项、第五项、第六项所列行为之一，情节严重的，经县级以上人民政府批准，还可以在一定时间内停止供水。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_d57f67a8d2c5_38 := inBand 1000000 5000000
theorem rule_d57f67a8d2c5_38 (fen : Nat) :
    check_d57f67a8d2c5_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d57f67a8d2c5_38 999999, check_d57f67a8d2c5_38 1000000, check_d57f67a8d2c5_38 5000000, check_d57f67a8d2c5_38 5000001) =
    (false, true, true, false) := by decide

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文
第四十条　违反本办法规定，未定期清洗、消毒二次供水储水设施的，或者清洗、消毒的结果未按国家规定报检并向用户公布，以及二次供水水质不符合国家标准的，由卫生行政主管部门责令改正，并处以五百元以上三千元以下罚款；造成损害的，应当承担相应的法律责任。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_d57f67a8d2c5_40 := inBand 50000 300000
theorem rule_d57f67a8d2c5_40 (fen : Nat) :
    check_d57f67a8d2c5_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_d57f67a8d2c5_40 49999, check_d57f67a8d2c5_40 50000, check_d57f67a8d2c5_40 300000, check_d57f67a8d2c5_40 300001) =
    (false, true, true, false) := by decide

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文
第二十四条　游客应当文明游园，爱护公园绿化和公园设施，遵守公园秩序和社会公德。禁止下列行为：
（一）妨害公共场所治安；
（二）损害公园环境卫生；
（三）损毁树木花草和公园设施、伤害动物；
（四）开展妨碍游客游园安全的体育活动或者擅自驾（骑）车进入公园；
（五）携带宠物进入公园；
（六）在非指定区域游泳；
（七）擅自张贴、设置、散发广告或者其他宣传物品；
（八）从事算命、占卜、看相等迷信活动；
（九）擅自营火、烧烤或者宿营；
（十）妨碍游客观瞻的；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列行为：」
-/
def check_db2744900f6b_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_db2744900f6b_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_db2744900f6b_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_db2744900f6b_24, and_assoc]
example : (check_db2744900f6b_24 false false false false false false false false false false false, check_db2744900f6b_24 false false false false false false false false false false true, check_db2744900f6b_24 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文
第二十七条　 
违反本办法第九条、第十三条、第十八条有关规定的，由市园林绿化主管部门按照城市园林绿化管理法规予以处罚。
公园管理单位违反本办法第二十一条规定，损害公园绿化和景观环境的，由市园林绿化主管部门责令其限期迁出或者拆除，可以并处5000元以上10000元以下罚款；造成损失的，应当负赔偿责任。
罚款区间 · 「5000元以上10000元以下罚款」
-/
def check_db2744900f6b_27 := inBand 500000 1000000
theorem rule_db2744900f6b_27 (fen : Nat) :
    check_db2744900f6b_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_db2744900f6b_27 499999, check_db2744900f6b_27 500000, check_db2744900f6b_27 1000000, check_db2744900f6b_27 1000001) =
    (false, true, true, false) := by decide

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文
第二十九条　 
违反本办法第十九条第二款规定，未经批准，在公园内组织开展大型群众性文体活动的，由公园管理单位劝阻制止，劝阻制止无效的，应当报告公安机关，由公安机关依法予以处罚。
违反本办法第二十四条第（二）项至第（十）项规定的，由公园管理单位予以警告，可以并处50元以下罚款；情节严重的，应当报告园林绿化主管部门，由园林绿化主管部门处以50元以上500元以下罚款。
前款的公园管理单位指依法设立，具有管理公共事务职能的组织。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_db2744900f6b_29 := inBand 5000 50000
theorem rule_db2744900f6b_29 (fen : Nat) :
    check_db2744900f6b_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_db2744900f6b_29 4999, check_db2744900f6b_29 5000, check_db2744900f6b_29 50000, check_db2744900f6b_29 50001) =
    (false, true, true, false) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第十条　本市实行养犬登记制度。养犬人应当到农业农村部门认定的动物诊疗机构为犬只采集身份识别信息、接种狂犬病疫苗，自犬只取得狂犬病免疫证明之日起十日内，向所在地的区城市管理部门申请办理养犬登记。
养犬人可以通过“e福州”等政务服务平台申请办理养犬登记。
市农业农村部门应当制定、适时更新并向社会公布其认定的动物诊疗机构名录。
日数余量 · 「自犬只取得狂犬病免疫证明之日起十日内」
-/
def check_a9d12d9a9870_10 := remaining .day 10
theorem rule_a9d12d9a9870_10 (used : Nat) :
    (∃ r : Int, check_a9d12d9a9870_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a9d12d9a9870_10 .day 9, check_a9d12d9a9870_10 .day 10, check_a9d12d9a9870_10 .day 11, check_a9d12d9a9870_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第十六条　养犬人的姓名或者名称、联系方式、犬只饲养地等信息变更的，养犬人应当自信息变更之日起十日内向所在地的区城市管理部门申请办理变更登记手续。
日数余量 · 「自信息变更之日起十日内」
-/
def check_a9d12d9a9870_16 := remaining .day 10
theorem rule_a9d12d9a9870_16 (used : Nat) :
    (∃ r : Int, check_a9d12d9a9870_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a9d12d9a9870_16 .day 9, check_a9d12d9a9870_16 .day 10, check_a9d12d9a9870_16 .day 11, check_a9d12d9a9870_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第十七条　有下列情形之一的，养犬人应当在十日内向原登记机关办理注销登记，城市管理部门发现超过时限未办理注销登记的，应当注销其养犬登记证：
（一）转让、迁出犬只的；
（二）将犬只送交犬只收容留检所不再饲养的；
（三）犬只死亡或者失踪的。
犬只被依法没收的，城市管理部门应当注销其养犬登记证。
日数余量 · 「十日内」
-/
def check_a9d12d9a9870_17 := remaining .day 10
theorem rule_a9d12d9a9870_17 (used : Nat) :
    (∃ r : Int, check_a9d12d9a9870_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a9d12d9a9870_17 .day 9, check_a9d12d9a9870_17 .day 10, check_a9d12d9a9870_17 .day 11, check_a9d12d9a9870_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第十九条　饲养犬只的，应当自犬只出生满三个月之日起十五日内或者犬只狂犬病免疫有效期届满前到农业农村部门认定的动物诊疗机构为犬只接种狂犬病疫苗，并取得犬只狂犬病免疫证明。
日数余量 · 「自犬只出生满三个月之日起十五日内」
-/
def check_a9d12d9a9870_19 := remaining .day 15
theorem rule_a9d12d9a9870_19 (used : Nat) :
    (∃ r : Int, check_a9d12d9a9870_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a9d12d9a9870_19 .day 14, check_a9d12d9a9870_19 .day 15, check_a9d12d9a9870_19 .day 16, check_a9d12d9a9870_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第二十五条　禁止下列养犬行为：
（一）放任、驱使犬只恐吓、伤害他人；
（二）由无民事行为能力人或者限制民事行为能力人单独牵领犬只；
（三）使用伸缩犬绳携犬出户；
（四）携犬乘坐除出租汽车以外的公共交通工具；
（五）占用建筑物共有部分等公共区域饲养犬只；
（六）遗弃犬只；
（七）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列养犬行为：」
-/
def check_a9d12d9a9870_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a9d12d9a9870_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a9d12d9a9870_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a9d12d9a9870_25, and_assoc]
example : (check_a9d12d9a9870_25 false false false false false false false, check_a9d12d9a9870_25 false false false false false false true, check_a9d12d9a9870_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第三十九条　违反本条例规定，有下列行为之一的，由城市管理部门予以处罚：
（一）违反第十条第一款规定，未办理养犬登记的，责令限期改正，对单位处一千元以上五千元以下罚款，对个人处五百元以上一千元以下罚款；逾期不改正的，没收犬只并送交犬只收容留检所；
（二）违反第十一条第二款规定，饲养禁养犬的，责令限期改正，每只处二千元罚款；逾期不改正的，没收犬只并送交犬只收容留检所；
（三）违反第十六条、第十七条规定，未按照规定申请办理变更登记、注销登记手续的，责令限期改正；逾期不改正的，对单位处一千元罚款，对个人处五百元罚款；
（四）违反第二十四条第一项规定，携犬出户未为犬只佩戴犬牌的，责令改正；拒不改正的，处一百元罚款；
（五）违反第二十四条第二项规定，携犬出户未避让他人的，处警告；警告后不改正的，处二百元罚款，情节严重的，处二百元以上五百元以下罚款；
（六）违反第二十四条第三项规定，携犬乘坐电梯或者上下楼梯时，未采取为犬只佩戴嘴（脖）套、怀抱犬只或者将犬只装入犬笼、犬袋等安全措施的，处警告；警告后不改正的，处二百元罚款，情节严重的，处二百元以上五百元以下罚款；
（七）违反第二十四条第四项规定，携犬出户未即时清除犬粪的，责令改正；拒不改正的，处五十元以上二百元以下罚款；
（八）违反第二十五条第五项规定，占用建筑物共有部分等公共区域养犬的，责令限期改正；逾期不改正的，处一千元以上五千元以下罚款；造成损失的，依法予以赔偿；
（九）违反第二十五条第六项规定，遗弃犬只的，责令限期领回；逾期未领回的，处一千元罚款，没收犬只；
（十）违反第三十条规定，未将伤人犬只送至农业农村部门公布的机构进行狂犬病抗体检测的，责令改正；拒不改正的，处一千元以上二千元以下罚款，没收犬只；
（十一）违反第三十五条第一款规定，犬只收容留检所不履行规定义务的，责令限期改正，处五千元以上二万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理部门予以处罚：」
-/
def check_a9d12d9a9870_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_a9d12d9a9870_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_a9d12d9a9870_39 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_a9d12d9a9870_39, and_assoc]
example : (check_a9d12d9a9870_39 false false false false false false false false false false false, check_a9d12d9a9870_39 false false false false false false false false false false true, check_a9d12d9a9870_39 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第四十条　违反本条例规定，有下列情形之一，扰乱公共秩序、妨害社会管理等违反治安管理行为的，由公安机关予以处罚：
（一）违反第二十四条第一项、第二十五条第二项、第三项规定，携犬出户未使用符合要求的束犬绳（链）牵领，或者将犬只交由无民事行为能力人、限制民事行为能力人单独牵领的，处警告；警告后不改正的，处二百元罚款，情节严重的，处二百元以上五百元以下罚款；
（二）违反第二十四条第六项规定，犬吠影响他人未采取有效措施予以制止的，处警告；警告后不改正的，处二百元以上五百元以下罚款；
（三）违反第二十五条第四项规定，携犬乘坐除出租汽车以外的公共交通工具的，处警告；警告后不改正的，处二百元罚款；情节严重的，处二百元以上五百元以下罚款；
（四）违反第二十八条规定，不听从管理者或者经营者劝阻，携犬进入犬只禁入场所的，处警告；警告后不改正的，处二百元罚款；情节严重的，处二百元以上五百元以下罚款。
任一情形 · 「违反本条例规定，有下列情形之一，扰乱公共秩序、妨害社会管理等违反治安管理行为的，由公安机关予以处罚：」
-/
def check_a9d12d9a9870_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a9d12d9a9870_40 (x1 x2 x3 x4 : Bool) :
    check_a9d12d9a9870_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a9d12d9a9870_40, and_assoc]
example : (check_a9d12d9a9870_40 false false false false, check_a9d12d9a9870_40 false false false true, check_a9d12d9a9870_40 true false false false) =
    (false, true, true) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第四十一条　违反本条例规定，有下列行为之一的，由农业农村部门予以处罚：
（一）违反第十九条、第三十二条第五项规定，未按照规定时限为犬只接种狂犬病疫苗的，责令限期改正，处五百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构代为接种，所需费用由违法行为人承担；
（二）违反第二十条规定，农业农村部门认定的动物诊疗机构未将犬只免疫档案实时录入养犬管理信息系统的，责令限期改正，处五千元以上一万元以下罚款；
（三）违反第二十一条第一款规定，未按照规定对死亡犬只进行无害化处理的，责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款；
（四）违反第二十三条规定，瞒报、谎报、迟报、漏报涉犬疫情或者擅自转移、出售涉疫犬只的，责令改正，处五千元以上一万元以下罚款；拒不改正的，或者造成严重后果的，处一万元以上五万元以下罚款，并可以责令停业整顿。
任一情形 · 「违反本条例规定，有下列行为之一的，由农业农村部门予以处罚：」
-/
def check_a9d12d9a9870_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a9d12d9a9870_41 (x1 x2 x3 x4 : Bool) :
    check_a9d12d9a9870_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a9d12d9a9870_41, and_assoc]
example : (check_a9d12d9a9870_41 false false false false, check_a9d12d9a9870_41 false false false true, check_a9d12d9a9870_41 true false false false) =
    (false, true, true) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文
第四十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_a9d12d9a9870_46 := reached 20240101
theorem rule_a9d12d9a9870_46 (d : Nat) (h : check_a9d12d9a9870_46 d) (later : Nat) (le : d ≤ later) :
    check_a9d12d9a9870_46 later := reached_later h le
example : ¬ check_a9d12d9a9870_46 20231231 ∧ check_a9d12d9a9870_46 20240101 := by
  unfold check_a9d12d9a9870_46 reached
  decide

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文
第十二条　任何单位和个人不得擅自占用城市内河管理范围内的水面、陆地等。因城市内河治理等特殊需要临时占用的，应当依法经有关主管部门批准。
临时占用城市内河的建设工程开工前，建设单位应当编制相应的防汛防台风应急预案，经科学论证后，依法报有关主管部门备案，并承担施工范围内城市内河的防汛防台风安全责任。
临时占用期限不得超过两年。建设单位应当在临时占用期限届满之日起十五日内恢复原状。
日数余量 · 「十五日内」
-/
def check_4b6be2c98b9b_12 := remaining .day 15
theorem rule_4b6be2c98b9b_12 (used : Nat) :
    (∃ r : Int, check_4b6be2c98b9b_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4b6be2c98b9b_12 .day 14, check_4b6be2c98b9b_12 .day 15, check_4b6be2c98b9b_12 .day 16, check_4b6be2c98b9b_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文
第二十六条　未经批准在城市内河管理范围内新设、改设或者扩大排污口的，由生态环境行政主管部门责令限期拆除，逾期不拆除的，依法强制拆除，所需费用由违法者承担，处五万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_4b6be2c98b9b_26 := inBand 5000000 10000000
theorem rule_4b6be2c98b9b_26 (fen : Nat) :
    check_4b6be2c98b9b_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4b6be2c98b9b_26 4999999, check_4b6be2c98b9b_26 5000000, check_4b6be2c98b9b_26 10000000, check_4b6be2c98b9b_26 10000001) =
    (false, true, true, false) := by decide

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文
第二十七条　在城市内河管理范围内有下列行为之一的，由城市管理行政主管部门责令改正，并按照以下规定处以罚款：
（一）擅自放养动物、捞取鱼虫，情节严重的，处五百元以上一千元以下的罚款；
（二）擅自张网捕鱼，情节严重的，处五千元以上二万元以下的罚款；
（三）抛弃、掩埋动物尸体，情节严重的，处五百元以上二千元以下的罚款；
（四）炸鱼、毒鱼、电鱼的，处五千元以上二万元以下的罚款；
（五）擅自占用城市内河水域从事餐饮、娱乐等经营活动的，处一万元以上五万元以下的罚款；
（六）侵占城市内河规划岸线的，处一万元以上五万元以下的罚款。
任一情形 · 「在城市内河管理范围内有下列行为之一的，由城市管理行政主管部门责令改正，并按照以下规定处以罚款：」
-/
def check_4b6be2c98b9b_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4b6be2c98b9b_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4b6be2c98b9b_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4b6be2c98b9b_27, and_assoc]
example : (check_4b6be2c98b9b_27 false false false false false false, check_4b6be2c98b9b_27 false false false false false true, check_4b6be2c98b9b_27 true false false false false false) =
    (false, true, true) := by decide

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文
第二十八条　违反本条例规定，在城市内河管理范围内倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾、建筑垃圾等固体废物的，由城市管理行政主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处二十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，处二百元以上一千元以下的罚款。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_4b6be2c98b9b_28 := inBand 20000000 100000000
theorem rule_4b6be2c98b9b_28 (fen : Nat) :
    check_4b6be2c98b9b_28 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_4b6be2c98b9b_28 19999999, check_4b6be2c98b9b_28 20000000, check_4b6be2c98b9b_28 100000000, check_4b6be2c98b9b_28 100000001) =
    (false, true, true, false) := by decide

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文
第二十九条　在城市内河管理范围内有下列行为之一的，由城市管理行政主管部门责令停止违法行为，限期清除障碍或者采取其他补救措施，逾期未清除障碍或者采取其他补救措施的，处五万元以上十万元以下的罚款：
（一）擅自占用城市内河管理范围内的水面、陆地或者占用期限届满后未及时恢复原状；
（二）擅自填河断水、拦河筑堰、设置阻水抽水设施等阻水障碍物；
（三）擅自建设与防洪、水文、交通、园林景观、取水、排水、排污管网无关的设施；
（四）损毁坝闸、护坡、码头、驳岸、护栏等城市内河设施。
任一情形 · 「在城市内河管理范围内有下列行为之一的，由城市管理行政主管部门责令停止违法行为，限期清除障碍或者采取其他补救措施，逾期未清除障碍或者采取其他补救措施的，处五万元以上十万元以下的罚款：」
-/
def check_4b6be2c98b9b_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4b6be2c98b9b_29 (x1 x2 x3 x4 : Bool) :
    check_4b6be2c98b9b_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4b6be2c98b9b_29, and_assoc]
example : (check_4b6be2c98b9b_29 false false false false, check_4b6be2c98b9b_29 false false false true, check_4b6be2c98b9b_29 true false false false) =
    (false, true, true) := by decide

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文
第二十六条　禁止下列损害城市排水设施的行为：
（一）占压、堵塞、掩埋城市排水设施；
（二）擅自拆除、改建、移动城市公共排水设施；
（三）向城市排水设施倾倒垃圾、粪便、渣土等废弃物或排放易燃、易爆、有毒、有害等物质；
（四）擅自将自建排水管网接入城市公共排水管网、沟渠；
（五）在城市排水管网覆盖面上植树、打桩、埋设线杆及其他标志物、挖坑取土、修建建筑物、构筑物；
（六）其他损害城市排水设施的行为。
禁止行为 · 「禁止下列损害城市排水设施的行为：」
-/
def check_148c18c0bd02_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_148c18c0bd02_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_148c18c0bd02_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_148c18c0bd02_26, and_assoc]
example : (check_148c18c0bd02_26 false false false false false false, check_148c18c0bd02_26 false false false false false true, check_148c18c0bd02_26 true false false false false false) =
    (false, true, true) := by decide

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文
第三十五条　违反本办法第十七条第二款规定，未及时向市生态环境主管部门或其派出机构书面报告的，由市生态环境主管部门或其派出机构责令改正；不停止生产的，由市生态环境主管部门或其派出机构责令改正，并处二万元以上二十万元以下罚款，拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_d6b2df6b6a33_35 := inBand 2000000 20000000
theorem rule_d6b2df6b6a33_35 (fen : Nat) :
    check_d6b2df6b6a33_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_d6b2df6b6a33_35 1999999, check_d6b2df6b6a33_35 2000000, check_d6b2df6b6a33_35 20000000, check_d6b2df6b6a33_35 20000001) =
    (false, true, true, false) := by decide

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文
第三十八条　违反本办法第二十八条第一款规定，排放油烟的餐饮服务经营者封堵、改变专用烟道直接向大气排放油烟的，由市生态环境主管部门或其派出机构责令改正，处一万元以上五万元以下罚款；拒不改正的，责令停业整治。其他单位和个人封堵、改变专用烟道直接向大气排放油烟的，由市生态环境主管部门或其派出机构责令改正；拒不改正的，处一万元以上五万元以下罚款。
违反本办法第二十八条第二款规定，向城镇排水设施排放油烟的，由城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，并给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_d6b2df6b6a33_38 := inBand 10000000 30000000
theorem rule_d6b2df6b6a33_38 (fen : Nat) :
    check_d6b2df6b6a33_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_d6b2df6b6a33_38 9999999, check_d6b2df6b6a33_38 10000000, check_d6b2df6b6a33_38 30000000, check_d6b2df6b6a33_38 30000001) =
    (false, true, true, false) := by decide

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文
第三十九条　违反本办法第三十二条第二款的规定，拒不执行停止工地土石方作业或者建筑物拆除施工应急响应措施的，由有关主管部门按照职责责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_d6b2df6b6a33_39 := inBand 2000000 10000000
theorem rule_d6b2df6b6a33_39 (fen : Nat) :
    check_d6b2df6b6a33_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d6b2df6b6a33_39 1999999, check_d6b2df6b6a33_39 2000000, check_d6b2df6b6a33_39 10000000, check_d6b2df6b6a33_39 10000001) =
    (false, true, true, false) := by decide

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文
第二十七条　本规定自2022年3月1日起施行。
施行日 · 「本规定自2022年3月1日起施行。」
-/
def check_23bec4089733_27 := reached 20220301
theorem rule_23bec4089733_27 (d : Nat) (h : check_23bec4089733_27 d) (later : Nat) (le : d ≤ later) :
    check_23bec4089733_27 later := reached_later h le
example : ¬ check_23bec4089733_27 20220228 ∧ check_23bec4089733_27 20220301 := by
  unfold check_23bec4089733_27 reached
  decide

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文
第十七条　任何单位和个人都应当爱护公共环境卫生，在城市道路、公共场所应当遵守下列规定：
（一）不得随地吐痰、便溺，乱扔果皮核、烟蒂、纸屑等废弃物；
（二）不得乱倒垃圾、污水、粪便，不得任意抛弃动物尸体；
（三）不得将路面清扫的尘土、砂粒等倒入花池、绿化带和下水道；
（四）不得在道路冲洗各种机动车；
（五）不得在出殡途中丢撒冥纸；
（六）清掏的下水道淤泥置于路面的，应当于当天清理完毕，河道淤泥置于路面的，应当在三日内清理完毕。
日数余量 · 「三日内」
-/
def check_37220ab34002_17 := remaining .day 3
theorem rule_37220ab34002_17 (used : Nat) :
    (∃ r : Int, check_37220ab34002_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_37220ab34002_17 .day 2, check_37220ab34002_17 .day 3, check_37220ab34002_17 .day 4, check_37220ab34002_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文
第三十二条　违反本办法规定，有下列行为之一的，由市容和环境卫生行政主管部门或者其依法委托的单位责令改正，并可处以十元以上五十元以下罚款；拒不改正的，加倍罚款：
（一）乱倒粪便，随地便溺；
（二）将路面清扫的尘土、砂粒等倒入花池、绿化带或者下水道的；
（三）悬挂标语条幅等宣传品未按时拆除的；
（四）机动车辆车体破损、车容不整洁的；
（五）设置鸽舍不符合环境卫生要求的。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_37220ab34002_32 := inBand 1000 5000
theorem rule_37220ab34002_32 (fen : Nat) :
    check_37220ab34002_32 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_37220ab34002_32 999, check_37220ab34002_32 1000, check_37220ab34002_32 5000, check_37220ab34002_32 5001) =
    (false, true, true, false) := by decide

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文
第三十三条　违反本办法规定，有下列行为之一的，由市容和环境卫生行政主管部门或者其依法委托的单位责令改正，并可处以二百元以上一千元以下罚款；拒不改正的，加倍罚款：
（一）在城市建筑物、设施以及树木上乱涂写，乱刻画的；
（二）在城市主要道路两侧临街建筑物悬挂、堆放、晾晒物品的；
（三）占用道路、地下通道、人行天桥摆摊设点、堆放物料或者擅自在商场（店）门前场地进行经营活动的；
（四）清掏的下水道和河道淤泥未按时清理的；
（五）在道路冲洗各种机动车的；
（六）出殡沿途丢撒冥纸的；
（七）建筑物、构筑物、市政公用设施、广告牌、标语及其他设施未按规定及时清理、清洗、整修（更新），有碍市容的；
（八）园林绿化作业，未按时清理场地和枝叶的；
（九）责任单位或者受委托单位未按规定组织清扫、保洁的；
（十）擅自悬挂标语条幅等宣传品，或者在公共广告栏外张贴标语、启事、招贴广告的；
（十一）炉口、烟囱等排污口朝向街面设置的；
（十二）在城市市区饲养家禽家畜、擅自饲养信鸽，或者在阳台外、窗外搭建鸽舍的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_37220ab34002_33 := inBand 20000 100000
theorem rule_37220ab34002_33 (fen : Nat) :
    check_37220ab34002_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_37220ab34002_33 19999, check_37220ab34002_33 20000, check_37220ab34002_33 100000, check_37220ab34002_33 100001) =
    (false, true, true, false) := by decide

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文
第三十四条　违反本办法规定，有下列行为之一的，由市容和环境卫生行政主管部门或者其依法委托的单位责令改正，并可处以五百元以上二千元以下罚款：
（一）工地出口内侧路面未硬化，未设置冲洗车辆设备或者车辆未经冲洗上路的；
（二）无准运证件从事散装砂、石子、渣土运输的；
（三）擅自拆除环境卫生设施，或者未按批准的拆迁方案进行拆迁的。
污损、占用或者擅自移动、拆除环境卫生设施以及擅自改变用途的，责令其清洗、退还，限期恢复原状，赔偿损失，并处以前款规定的罚款。
违反第一款第（一）项、第（二）项规定的，市容和环境卫生行政主管部门可以暂扣其运输工具，并登记保存。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_37220ab34002_34 := inBand 50000 200000
theorem rule_37220ab34002_34 (fen : Nat) :
    check_37220ab34002_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_37220ab34002_34 49999, check_37220ab34002_34 50000, check_37220ab34002_34 200000, check_37220ab34002_34 200001) =
    (false, true, true, false) := by decide

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文
第三十五条　违反本办法规定，有下列行为之一的，责令限期改正，并处以一千元以上五千元以下罚款：
（一）配套建设的环境卫生设施未经验收或者验收不合格主体工程投入使用的；
（二）设立机动车辆清洗站（场）不符合城市容貌标准或者环境卫生要求的。
任一情形 · 「违反本办法规定，有下列行为之一的，责令限期改正，并处以一千元以上五千元以下罚款：」
-/
def check_37220ab34002_35 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_37220ab34002_35 (x1 x2 : Bool) :
    check_37220ab34002_35 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_37220ab34002_35]
example : (check_37220ab34002_35 false false, check_37220ab34002_35 false true, check_37220ab34002_35 true false) =
    (false, true, true) := by decide

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文
第三十六条　凡不符合城市容貌标准的建筑物或者设施，由市、县（市）市容和环境卫生行政主管部门会同规划行政主管部门，责令有关单位和个人限期改建、修建或者拆除；逾期未改建、修建或者未拆除的，经同级人民政府批准，由市容和环境卫生行政主管部门组织强制拆除，并处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_37220ab34002_36 := inBand 20000 200000
theorem rule_37220ab34002_36 (fen : Nat) :
    check_37220ab34002_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_37220ab34002_36 19999, check_37220ab34002_36 20000, check_37220ab34002_36 200000, check_37220ab34002_36 200001) =
    (false, true, true, false) := by decide

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文
第十二条　  禁止下列危及广播电视设施安全及损害其使用效能的行为：
（一）破坏、盗窃、损毁广播电视设施；
（二）擅自移动广播电视设施或者损坏、遮盖、涂改设施保护标志；
（三）擅自在广播电视传输线路上接挂收听、收视设备，传送或者截取广播电视信号；
（四）在广播电视设施上插播非法节目及信号；
（五）在广播电视设施保护范围内擅自进行烧荒、爆破作业、挖坑、取土、倾倒垃圾矿渣和腐蚀性物品等；
（六）其他危及广播电视设施安全或者损害其使用效能的违法行为。
禁止行为 · 「禁止下列危及广播电视设施安全及损害其使用效能的行为：」
-/
def check_30e244866e2f_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_30e244866e2f_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_30e244866e2f_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_30e244866e2f_12, and_assoc]
example : (check_30e244866e2f_12 false false false false false false, check_30e244866e2f_12 false false false false false true, check_30e244866e2f_12 true false false false false false) =
    (false, true, true) := by decide

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文
第十四条　 
在广播电视网络信号有效覆盖范围内，用户办理申请安装手续并缴纳维护收视费后，广播电视设施管理单位应当在十日内接通信号。
因广播电视设施管理单位责任造成未按期限接通信号的，逾期一至五日的，退还用户一个月的维护收视费；逾期五日以上的，每五日内再退还一个月的维护收视费。
日数余量 · 「十日内」
-/
def check_30e244866e2f_14 := remaining .day 10
theorem rule_30e244866e2f_14 (used : Nat) :
    (∃ r : Int, check_30e244866e2f_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_30e244866e2f_14 .day 9, check_30e244866e2f_14 .day 10, check_30e244866e2f_14 .day 11, check_30e244866e2f_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文
第十八条　 
违反本规定，擅自移动、拆除有线广播电视发射、接收、传输等设施的，由广播电视主管部门责令改正，拒不改正的，处以五千元以上二万元以下的罚款；造成损失的，责令赔偿损失。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_30e244866e2f_18 := inBand 500000 2000000
theorem rule_30e244866e2f_18 (fen : Nat) :
    check_30e244866e2f_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_30e244866e2f_18 499999, check_30e244866e2f_18 500000, check_30e244866e2f_18 2000000, check_30e244866e2f_18 2000001) =
    (false, true, true, false) := by decide

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文
第二十一条　 
违反本规定，在广播电视设施上插播非法节目及信号的，由广播电视主管部门责令其停止违法行为，收缴其节目载体，没收从事违法活动的专用工具、设备，并处以一万元以上二万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_30e244866e2f_21 := inBand 1000000 2000000
theorem rule_30e244866e2f_21 (fen : Nat) :
    check_30e244866e2f_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_30e244866e2f_21 999999, check_30e244866e2f_21 1000000, check_30e244866e2f_21 2000000, check_30e244866e2f_21 2000001) =
    (false, true, true, false) := by decide

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文
第十条　有下列情形之一的车辆，禁止运输建筑垃圾：
（一）不符合建筑垃圾运输车辆技术规范要求的；
（二）违反市容环境卫生、道路交通安全等法律法规行为未及时接受处理的；
（三）因运输过程中的违法行为被记入本市公共信用信息平台失信记录的。
任一情形 · 「有下列情形之一的车辆，禁止运输建筑垃圾：」
-/
def check_f4ed72f05a64_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f4ed72f05a64_10 (x1 x2 x3 : Bool) :
    check_f4ed72f05a64_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f4ed72f05a64_10, and_assoc]
example : (check_f4ed72f05a64_10 false false false, check_f4ed72f05a64_10 false false true, check_f4ed72f05a64_10 true false false) =
    (false, true, true) := by decide

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文
第二十二条　违反本规定，将建筑垃圾交给无准运证运输企业或者个人运输的，由城市管理执法部门责令改正，对施工单位处以三万元以上十万元以下罚款；对其他单位或者个人处以一万元以上三万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_f4ed72f05a64_22 := inBand 3000000 10000000
theorem rule_f4ed72f05a64_22 (fen : Nat) :
    check_f4ed72f05a64_22 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_f4ed72f05a64_22 2999999, check_f4ed72f05a64_22 3000000, check_f4ed72f05a64_22 10000000, check_f4ed72f05a64_22 10000001) =
    (false, true, true, false) := by decide

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文
第二十四条　违反本规定，有下列行为之一的，由城市管理执法部门处以罚款：
（一）未经批准运输建筑垃圾的，处以三万元罚款；
（二）建筑垃圾运输企业未取得运输单进行运输的，处以一千元以上五千元以下罚款。
任一情形 · 「违反本规定，有下列行为之一的，由城市管理执法部门处以罚款：」
-/
def check_f4ed72f05a64_24 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f4ed72f05a64_24 (x1 x2 : Bool) :
    check_f4ed72f05a64_24 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f4ed72f05a64_24]
example : (check_f4ed72f05a64_24 false false, check_f4ed72f05a64_24 false true, check_f4ed72f05a64_24 true false) =
    (false, true, true) := by decide

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文
第二十六条　有下列情形之一的，志愿者、志愿服务组织和志愿服务对象之间应当签订书面协议，明确志愿服务内容、要求以及三方权利义务：
（一）可能危及志愿者人身安全和身心健康的志愿服务；
（二）为大型社会活动提供的志愿服务；
（三）服务时间长达三个月以上的志愿服务。
任一情形 · 「有下列情形之一的，志愿者、志愿服务组织和志愿服务对象之间应当签订书面协议，明确志愿服务内容、要求以及三方权利义务：」
-/
def check_7493a0f21be0_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7493a0f21be0_26 (x1 x2 x3 : Bool) :
    check_7493a0f21be0_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7493a0f21be0_26, and_assoc]
example : (check_7493a0f21be0_26 false false false, check_7493a0f21be0_26 false false true, check_7493a0f21be0_26 true false false) =
    (false, true, true) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第十五条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志及其支架的；
（二）利用行道树、古树名木、透景围墙及园林绿地的；
（三）利用危房及其他可能危及安全的建（构）筑物和设施的；
（四）影响市政公用设施、交通安全设施、交通标志使用的；
（五）影响消防安全设施使用，妨碍消防车通行及影响逃生、灭火救援和消防登高扑救的；
（六）影响无障碍设施使用的；
（七）其他妨碍生产生活、危及公共安全、损害城市容貌等情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_b3f0046e0a4e_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b3f0046e0a4e_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b3f0046e0a4e_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b3f0046e0a4e_15, and_assoc]
example : (check_b3f0046e0a4e_15 false false false false false false false, check_b3f0046e0a4e_15 false false false false false false true, check_b3f0046e0a4e_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第十七条　设置大型户外广告的，应当取得设置许可。未经许可，任何单位和个人不得擅自设置。
设置其他户外广告的，应当依照户外广告设置专项规划、技术规范和有关法律、法规进行设置，并自设置完成之日起十日内报建设行政主管部门备案。
日数余量 · 「自设置完成之日起十日内」
-/
def check_b3f0046e0a4e_17 := remaining .day 10
theorem rule_b3f0046e0a4e_17 (used : Nat) :
    (∃ r : Int, check_b3f0046e0a4e_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b3f0046e0a4e_17 .day 9, check_b3f0046e0a4e_17 .day 10, check_b3f0046e0a4e_17 .day 11, check_b3f0046e0a4e_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第二十二条　建设行政主管部门应当依据户外广告设置相关规划以及技术规范对设置申请进行审查，对符合条件的自受理之日起十日内准予许可，颁发户外广告设置许可证；对不予许可的，应当书面说明理由。
日数余量 · 「自受理之日起十日内」
-/
def check_b3f0046e0a4e_22 := remaining .day 10
theorem rule_b3f0046e0a4e_22 (used : Nat) :
    (∃ r : Int, check_b3f0046e0a4e_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b3f0046e0a4e_22 .day 9, check_b3f0046e0a4e_22 .day 10, check_b3f0046e0a4e_22 .day 11, check_b3f0046e0a4e_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第二十三条　大型户外商业广告的设置许可有效期不超过三年，采用电子显示屏播放的大型户外商业广告设置许可有效期不超过五年，其他大型户外广告设置许可有效期不超过二年。公共资源或者场地、场所有使用期限的，户外广告设置许可的有效期应当与其相一致。
大型户外广告设置许可有效期届满，需要继续设置的，设置人应当于期限届满前三十日内向原批准部门提出申请。大型户外广告设置有效期届满后不再申请设置或者延续申请未获得批准的，设置人应当自有效期届满之日起二十日内自行拆除，恢复原状。
日数余量 · 「自有效期届满之日起二十日内」
-/
def check_b3f0046e0a4e_23 := remaining .day 20
theorem rule_b3f0046e0a4e_23 (used : Nat) :
    (∃ r : Int, check_b3f0046e0a4e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b3f0046e0a4e_23 .day 19, check_b3f0046e0a4e_23 .day 20, check_b3f0046e0a4e_23 .day 21, check_b3f0046e0a4e_23 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第二十五条　大型户外广告应当按照批准的数量、位置、形式、用途、规格、制作材质、立面彩色效果图进行设置，不得擅自变更；确需变更的，应当按照原审批程序办理。
经批准设置的大型户外广告，应当自批准之日起六十日内完成设置，并在设置完成后六十日内取得专业检测单位的安全检测报告，报市户外广告管理机构备案。
日数余量 · 「自批准之日起六十日内」
-/
def check_b3f0046e0a4e_25 := remaining .day 60
theorem rule_b3f0046e0a4e_25 (used : Nat) :
    (∃ r : Int, check_b3f0046e0a4e_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_b3f0046e0a4e_25 .day 59, check_b3f0046e0a4e_25 .day 60, check_b3f0046e0a4e_25 .day 61, check_b3f0046e0a4e_25 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第三十六条　违反本办法第十七条、第二十三条第二款规定，未经许可擅自设置大型户外广告或者设置期限届满不自行拆除的，由城市管理执法部门责令限期拆除；逾期未拆除的，依法强制拆除，并对商业广告、公益广告设置人处以五万元以上十万元以下罚款，对招牌广告设置人处以一千元以上五千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b3f0046e0a4e_36 := inBand 5000000 10000000
theorem rule_b3f0046e0a4e_36 (fen : Nat) :
    check_b3f0046e0a4e_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b3f0046e0a4e_36 4999999, check_b3f0046e0a4e_36 5000000, check_b3f0046e0a4e_36 10000000, check_b3f0046e0a4e_36 10000001) =
    (false, true, true, false) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第三十七条　违反本办法第二十五条第一款规定，不按照批准的要求设置大型户外广告的，由城市管理执法部门责令限期改正；逾期未改正的，依法强制拆除，并对商业广告、公益广告设置人处以一万元以上五万元以下罚款，对招牌广告设置人处以一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b3f0046e0a4e_37 := inBand 1000000 5000000
theorem rule_b3f0046e0a4e_37 (fen : Nat) :
    check_b3f0046e0a4e_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b3f0046e0a4e_37 999999, check_b3f0046e0a4e_37 1000000, check_b3f0046e0a4e_37 5000000, check_b3f0046e0a4e_37 5000001) =
    (false, true, true, false) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第三十八条　违反本办法第二十七条、第三十二条规定的，由城市管理执法部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b3f0046e0a4e_38 := inBand 1000000 5000000
theorem rule_b3f0046e0a4e_38 (fen : Nat) :
    check_b3f0046e0a4e_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b3f0046e0a4e_38 999999, check_b3f0046e0a4e_38 1000000, check_b3f0046e0a4e_38 5000000, check_b3f0046e0a4e_38 5000001) =
    (false, true, true, false) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第三十九条　违反本办法第三十条第一款、第三款和第三十一条规定的，由城市管理执法部门责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款。
违反本办法第三十条第二款规定的，由城市管理执法部门责令限期改正；逾期未改正的，依法强制拆除，并对商业广告、公益广告设置人处以一万元以上五万元以下罚款，对招牌广告设置人处以一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b3f0046e0a4e_39 := inBand 1000000 5000000
theorem rule_b3f0046e0a4e_39 (fen : Nat) :
    check_b3f0046e0a4e_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b3f0046e0a4e_39 999999, check_b3f0046e0a4e_39 1000000, check_b3f0046e0a4e_39 5000000, check_b3f0046e0a4e_39 5000001) =
    (false, true, true, false) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第四十条　违反本办法第三十三条规定的，由城市管理执法部门责令限期改正；逾期未改正的，依法强制拆除，并处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b3f0046e0a4e_40 := inBand 100000 500000
theorem rule_b3f0046e0a4e_40 (fen : Nat) :
    check_b3f0046e0a4e_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b3f0046e0a4e_40 99999, check_b3f0046e0a4e_40 100000, check_b3f0046e0a4e_40 500000, check_b3f0046e0a4e_40 500001) =
    (false, true, true, false) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第四十五条　本办法自2021年9月1日起施行。
施行日 · 「本办法自2021年9月1日起施行。」
-/
def check_b3f0046e0a4e_45 := reached 20210901
theorem rule_b3f0046e0a4e_45 (d : Nat) (h : check_b3f0046e0a4e_45 d) (later : Nat) (le : d ≤ later) :
    check_b3f0046e0a4e_45 later := reached_later h le
example : ¬ check_b3f0046e0a4e_45 20210831 ∧ check_b3f0046e0a4e_45 20210901 := by
  unfold check_b3f0046e0a4e_45 reached
  decide

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文
第三十条　违反本规定第二十二条规定，有下列行为之一的，按照下列规定处罚：
（一）攀爬、踩踏摩崖石刻的，由文物行政主管部门给予警告；
（二）刻划、涂污、打砸核定公布为文物的摩崖石刻的，由公安机关给予警告，并可以处一百元以上二百元以下罚款；
（三）刻划、涂污、打砸尚未核定公布为文物的摩崖石刻的，由文物行政主管部门给予警告，并可以处五十元以上一百元以下罚款。
上述行为构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_f727615c6232_30 := inBand 10000 20000
theorem rule_f727615c6232_30 (fen : Nat) :
    check_f727615c6232_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_f727615c6232_30 9999, check_f727615c6232_30 10000, check_f727615c6232_30 20000, check_f727615c6232_30 20001) =
    (false, true, true, false) := by decide

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文
第三十三条　本规定自2025年3月1日起施行。
施行日 · 「本规定自2025年3月1日起施行。」
-/
def check_f727615c6232_33 := reached 20250301
theorem rule_f727615c6232_33 (d : Nat) (h : check_f727615c6232_33 d) (later : Nat) (le : d ≤ later) :
    check_f727615c6232_33 later := reached_later h le
example : ¬ check_f727615c6232_33 20250228 ∧ check_f727615c6232_33 20250301 := by
  unfold check_f727615c6232_33 reached
  decide

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文
第四十三条　占用、堵塞、封闭疏散通道、安全出口或者消防车通道的，由消防救援机构责令改正，违法行为轻微的，处以警告或者五十元以下罚款；不能当场改正，造成人员或者消防车无法通行的，处以三百元以上五百元以下罚款；拒不改正的，强制执行，所需费用由违法行为人承担。
在楼道等公共空间堆放、吊挂危害安全物品的，由物业管理人予以劝阻，拒不改正的，由住房保障和房产管理行政主管部门处以二百元以上五百元以下罚款；在屋顶、平台、外走廊等空间堆放、吊挂危害安全物品的，由物业管理人予以劝阻，拒不改正的，由市容环境卫生行政主管部门处以二百元以上五百元以下罚款。
从建筑物内向外抛掷物品的，由物业管理人予以劝阻，拒不改正，影响市容环境卫生的，由市容环境卫生行政主管部门处以五十元以上二百元以下罚款；违反治安管理的，由公安机关予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def check_f90cb62a7e56_43 := inBand 30000 50000
theorem rule_f90cb62a7e56_43 (fen : Nat) :
    check_f90cb62a7e56_43 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_f90cb62a7e56_43 29999, check_f90cb62a7e56_43 30000, check_f90cb62a7e56_43 50000, check_f90cb62a7e56_43 50001) =
    (false, true, true, false) := by decide

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文
第四十四条　携带犬只外出时，未由成年人束犬链牵领，携带除导盲犬、助残犬以外的犬只搭乘公共交通工具或者进入办公、生产、经营等公共场所，干扰他人正常生活的，由公安机关处警告，警告后不改正的，处以二百元罚款，情节严重的，处以二百元以上五百元以下罚款。
未及时清理犬只在公共区域排泄粪便的，由市容环境卫生行政主管部门责令改正，拒不改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_f90cb62a7e56_44 := inBand 20000 50000
theorem rule_f90cb62a7e56_44 (fen : Nat) :
    check_f90cb62a7e56_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_f90cb62a7e56_44 19999, check_f90cb62a7e56_44 20000, check_f90cb62a7e56_44 50000, check_f90cb62a7e56_44 50001) =
    (false, true, true, false) := by decide

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文
第四十七条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_f90cb62a7e56_47 := reached 20201001
theorem rule_f90cb62a7e56_47 (d : Nat) (h : check_f90cb62a7e56_47 d) (later : Nat) (le : d ≤ later) :
    check_f90cb62a7e56_47 later := reached_later h le
example : ¬ check_f90cb62a7e56_47 20200930 ∧ check_f90cb62a7e56_47 20201001 := by
  unfold check_f90cb62a7e56_47 reached
  decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文
第十九条　在水工程管理范围内禁止下列行为：
（一）兴建影响水工程正常运行的建筑物与其他设施；
（二）围垦造地；
（三）爆破、打井、采石、取土、挖沙、挖矿、建坟以及在输水渠道或者管道上开渠、阻水、挖洞等危害水工程安全的活动；
（四）损毁、破坏、盗窃水工程设施及其附属设备；
（五）在江河、湖泊、水库、渠道水域内炸鱼、毒鱼、电鱼、排放污染物；
（六）倾倒土、石、矿渣、垃圾等废弃物；
（七）在坝顶、堤顶、闸坝交通桥上行驶履带式机动车、硬质轮胎车或超重车辆，以及雨后在泥结坝顶、堤顶行驶机动车辆；
（八）在堤坡、渠道边坡上垦植或者砍伐防护林木；
（九）其他有碍水工程运行安全的活动。
禁止行为 · 「在水工程管理范围内禁止下列行为：」
-/
def check_2a1923a44b40_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_2a1923a44b40_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_2a1923a44b40_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_2a1923a44b40_19, and_assoc]
example : (check_2a1923a44b40_19 false false false false false false false false false, check_2a1923a44b40_19 false false false false false false false false true, check_2a1923a44b40_19 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文
第二十七条　违反本条例第七条规定，未经批准擅自兴建水工程的，由水行政主管部门责令停止建设，严重影响防洪、防潮的，责令限期拆除，可以处以三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_2a1923a44b40_27 := inBand 3000000 10000000
theorem rule_2a1923a44b40_27 (fen : Nat) :
    check_2a1923a44b40_27 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2a1923a44b40_27 2999999, check_2a1923a44b40_27 3000000, check_2a1923a44b40_27 10000000, check_2a1923a44b40_27 10000001) =
    (false, true, true, false) := by decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文
第二十九条　违反本条例第十条规定，将未经验收或者验收不合格的水工程投入使用的，由水行政主管部门责令停止使用，限期验收，可以对责任单位处以二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_2a1923a44b40_29 := inBand 2000000 5000000
theorem rule_2a1923a44b40_29 (fen : Nat) :
    check_2a1923a44b40_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_2a1923a44b40_29 1999999, check_2a1923a44b40_29 2000000, check_2a1923a44b40_29 5000000, check_2a1923a44b40_29 5000001) =
    (false, true, true, false) := by decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文
第三十三条　违反本条例第二十三条、第二十五条第二款规定，由水行政主管部门责令停止违法行为，补办审查同意手续；工程严重影响防洪、防潮的，责令限期拆除，可以处以三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_2a1923a44b40_33 := inBand 3000000 10000000
theorem rule_2a1923a44b40_33 (fen : Nat) :
    check_2a1923a44b40_33 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2a1923a44b40_33 2999999, check_2a1923a44b40_33 3000000, check_2a1923a44b40_33 10000000, check_2a1923a44b40_33 10000001) =
    (false, true, true, false) := by decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文
第三十四条　违反本条例第二十四条规定，未制定保护方案或者未按照保护方案进行施工影响水工程正常运行的，由水行政主管部门责令限期制定保护方案，并采取补救措施；严重影响水工程安全运行的，责令限期拆除，可以处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_2a1923a44b40_34 := inBand 1000000 5000000
theorem rule_2a1923a44b40_34 (fen : Nat) :
    check_2a1923a44b40_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2a1923a44b40_34 999999, check_2a1923a44b40_34 1000000, check_2a1923a44b40_34 5000000, check_2a1923a44b40_34 5000001) =
    (false, true, true, false) := by decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文
第三十五条　违反本条例第二十五条第一款规定，侵占水工程保护范围内的土地和水域的，由水行政主管部门责令停止违法行为，限期恢复原状，可以处以三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_2a1923a44b40_35 := inBand 3000000 10000000
theorem rule_2a1923a44b40_35 (fen : Nat) :
    check_2a1923a44b40_35 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2a1923a44b40_35 2999999, check_2a1923a44b40_35 3000000, check_2a1923a44b40_35 10000000, check_2a1923a44b40_35 10000001) =
    (false, true, true, false) := by decide

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文
第十四条　 
任何单位和个人不得侵占、毁坏堤防、护岸等防洪设施。在防洪岸线管理和保护范围内禁止下列行为：
(一)爆破、打井、挖砂采石、取土、修坟；
(二)倾倒垃圾、渣土；
(三)其他影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动。
禁止行为 · 「在防洪岸线管理和保护范围内禁止下列行为：」
-/
def check_934be0f954a0_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_934be0f954a0_14 (x1 x2 x3 : Bool) :
    check_934be0f954a0_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_934be0f954a0_14, and_assoc]
example : (check_934be0f954a0_14 false false false, check_934be0f954a0_14 false false true, check_934be0f954a0_14 true false false) =
    (false, true, true) := by decide

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文
第十九条　在海丝史迹遗产区和保护范围内禁止从事下列行为：
（一）在海丝史迹保护设施、保护标志上张贴、涂污、刻划；
（二）擅自移动保护设施和标志说明；
（三）采石、采砂、采矿、造坟、毁林、排污、倾倒垃圾；
（四）存放易燃、易爆、腐蚀性等危险物品；
（五）法律、法规规定的其他危害海丝史迹及其历史风貌和环境的行为。
禁止行为 · 「在海丝史迹遗产区和保护范围内禁止从事下列行为：」
-/
def check_04200050cec4_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_04200050cec4_19 (x1 x2 x3 x4 x5 : Bool) :
    check_04200050cec4_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_04200050cec4_19, and_assoc]
example : (check_04200050cec4_19 false false false false false, check_04200050cec4_19 false false false false true, check_04200050cec4_19 true false false false false) =
    (false, true, true) := by decide

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文
第二十条　市、县（市、区）文物行政主管部门可以在本行政区域范围内勘查、划定海丝史迹的地下、水下埋藏区，报同级人民政府核定后公布。
在地下、水下埋藏区内进行工程建设的，建设单位应当在施工前依法报请文物行政主管部门进行考古调查、勘探或者发掘。
在地下、水下埋藏区外工程建设中发现海丝史迹的，建设单位应当停止施工并保护现场，立即报告所在地文物行政主管部门。文物行政主管部门应当在二十四小时内派员到达现场处置，并在七日内提出处理意见。
日数余量 · 「七日内」
-/
def check_04200050cec4_20 := remaining .day 7
theorem rule_04200050cec4_20 (used : Nat) :
    (∃ r : Int, check_04200050cec4_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_04200050cec4_20 .day 6, check_04200050cec4_20 .day 7, check_04200050cec4_20 .day 8, check_04200050cec4_20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文
第二十七条　违反本条例第十七条、第二十一条第二款规定，有下列行为之一的，由市、县（市、区）文物行政主管部门责令改正，造成严重后果，属于文物保护单位的，处以五万元以上五十万元以下的罚款；属于不可移动文物登记点、传统风貌建筑的，处以五万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）未经依法批准，在保护区域内进行建设的；
（二）未经依法批准，修缮海丝史迹的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_04200050cec4_27 := inBand 5000000 50000000
theorem rule_04200050cec4_27 (fen : Nat) :
    check_04200050cec4_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_04200050cec4_27 4999999, check_04200050cec4_27 5000000, check_04200050cec4_27 50000000, check_04200050cec4_27 50000001) =
    (false, true, true, false) := by decide

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文
第二十八条　违反本条例第十九条第一项、第二项规定，在海丝史迹保护设施、保护标志上张贴、涂污、刻划，或者擅自移动保护设施和标志说明，尚未造成严重后果的，由海丝史迹所在单位予以劝阻、制止，对不服从劝阻的，由公安机关给予警告，责令停止违法行为、限期恢复原状，可以并处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_04200050cec4_28 := inBand 10000 20000
theorem rule_04200050cec4_28 (fen : Nat) :
    check_04200050cec4_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_04200050cec4_28 9999, check_04200050cec4_28 10000, check_04200050cec4_28 20000, check_04200050cec4_28 20001) =
    (false, true, true, false) := by decide

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文
第三十二条　本条例自2018年10月1日起施行。
施行日 · 「本条例自2018年10月1日起施行。」
-/
def check_04200050cec4_32 := reached 20181001
theorem rule_04200050cec4_32 (d : Nat) (h : check_04200050cec4_32 d) (later : Nat) (le : d ≤ later) :
    check_04200050cec4_32 later := reached_later h le
example : ¬ check_04200050cec4_32 20180930 ∧ check_04200050cec4_32 20181001 := by
  unfold check_04200050cec4_32 reached
  decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文
第四十八条　违反本条例规定，有下列行为之一的，由海事管理机构责令改正，对船舶所有人、经营人或者管理人处二万元以上十万元以下的罚款，对船长、责任船员处二千元以上五千元以下的罚款，暂扣船长、责任船员适任证书三个月至十二个月：
（一）违反本条例第十条第二款规定，在港口水域航行的高速客船未主动让清所有非高速船舶，或者在闽江口内港区水域航行的高速客船，最高静水航速超过十五节的；
（二）违反本条例第十八条第一款规定，并靠宽度超过该码头的前沿停泊水域宽度的；
（三）违反本条例第十八条第三款规定，在闽江口内港区锚地并靠总宽度超过三十米的。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_229fb5a4feb6_48 := inBand 2000000 10000000
theorem rule_229fb5a4feb6_48 (fen : Nat) :
    check_229fb5a4feb6_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_229fb5a4feb6_48 1999999, check_229fb5a4feb6_48 2000000, check_229fb5a4feb6_48 10000000, check_229fb5a4feb6_48 10000001) =
    (false, true, true, false) := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文
第四十九条　违反本条例第十四条的规定，内河船舶未配备船舶自动识别系统的，由海事管理机构责令改正，拒不改正的，对船舶所有人、经营人或者管理人处二万元以上十万元以下的罚款；未按照规定进行显示和记录的，对船长、责任船员给予警告，处二千元以上五千元以下的罚款，对船舶所有人、经营人或者管理人处一万元以上五万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_229fb5a4feb6_49 := inBand 2000000 10000000
theorem rule_229fb5a4feb6_49 (fen : Nat) :
    check_229fb5a4feb6_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_229fb5a4feb6_49 1999999, check_229fb5a4feb6_49 2000000, check_229fb5a4feb6_49 10000000, check_229fb5a4feb6_49 10000001) =
    (false, true, true, false) := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文
第五十四条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_229fb5a4feb6_54 := reached 20241001
theorem rule_229fb5a4feb6_54 (d : Nat) (h : check_229fb5a4feb6_54 d) (later : Nat) (le : d ≤ later) :
    check_229fb5a4feb6_54 later := reached_later h le
example : ¬ check_229fb5a4feb6_54 20240930 ∧ check_229fb5a4feb6_54 20241001 := by
  unfold check_229fb5a4feb6_54 reached
  decide

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文
第四十一条　未报警、自行处理且现场尚未清理的火灾事故，当事人请求调查火灾原因的，应当在火灾发生后十日内向所在地县（市、区）消防救援机构或者有关主管部门提出申请，消防救援机构或者有关主管部门应当依法组织调查。
日数余量 · 「十日内」
-/
def check_31bbeea1599a_41 := remaining .day 10
theorem rule_31bbeea1599a_41 (used : Nat) :
    (∃ r : Int, check_31bbeea1599a_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_31bbeea1599a_41 .day 9, check_31bbeea1599a_41 .day 10, check_31bbeea1599a_41 .day 11, check_31bbeea1599a_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文
第四十六条　违反本条例规定，有下列情形之一的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上一万元以下罚款：
（一）违反本条例第十五条第二款规定，未采取防火隔离措施，或者未设置独立疏散设施的；
（二）违反本条例第十七条规定，未安装可联网的独立式火灾探测报警器的；
（三）违反本条例第二十条第一款规定，未按要求设置自动灭火装置、自动切断装置的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_31bbeea1599a_46 := inBand 100000 1000000
theorem rule_31bbeea1599a_46 (fen : Nat) :
    check_31bbeea1599a_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_31bbeea1599a_46 99999, check_31bbeea1599a_46 100000, check_31bbeea1599a_46 1000000, check_31bbeea1599a_46 1000001) =
    (false, true, true, false) := by decide

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文
第四十七条　违反本条例规定，有下列情形之一的，由消防救援机构处警告或者五百元以下罚款：
（一）违反本条例第二十条第二款规定，未按期对集排油烟设施和燃气管道进行检查、清洗和保养的；
（二）违反本条例第二十二条、第二十三条第一款规定，未设置标识的；
（三）违反本条例第三十一条第二款规定，未在维修后的产品上张贴维修标识、标明规定内容的。
任一情形 · 「违反本条例规定，有下列情形之一的，由消防救援机构处警告或者五百元以下罚款：」
-/
def check_31bbeea1599a_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_31bbeea1599a_47 (x1 x2 x3 : Bool) :
    check_31bbeea1599a_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_31bbeea1599a_47, and_assoc]
example : (check_31bbeea1599a_47 false false false, check_31bbeea1599a_47 false false true, check_31bbeea1599a_47 true false false) =
    (false, true, true) := by decide

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文
第四十八条　违反本条例第二十三条第二款规定，占用、堵塞、封闭建筑避难层（间）和避难走道，或者擅自改变避难层（间）使用功能的，由消防救援机构责令改正；拒不改正的，对单位处五千元以上二万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_31bbeea1599a_48 := inBand 500000 2000000
theorem rule_31bbeea1599a_48 (fen : Nat) :
    check_31bbeea1599a_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_31bbeea1599a_48 499999, check_31bbeea1599a_48 500000, check_31bbeea1599a_48 2000000, check_31bbeea1599a_48 2000001) =
    (false, true, true, false) := by decide

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文
第五十一条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_31bbeea1599a_51 := reached 20250301
theorem rule_31bbeea1599a_51 (d : Nat) (h : check_31bbeea1599a_51 d) (later : Nat) (le : d ≤ later) :
    check_31bbeea1599a_51 later := reached_later h le
example : ¬ check_31bbeea1599a_51 20250228 ∧ check_31bbeea1599a_51 20250301 := by
  unfold check_31bbeea1599a_51 reached
  decide

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文
第四十三条　违反本办法第二十条第二款、第三十条第二款规定，有下列行为之一的，由市、县（市、区）人民政府有关部门根据职责分工责令改正，并按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）毁坏湿地监测设施的，处二万元以上二十万元以下罚款；
（二）擅自移动或者破坏湿地保护标志的，处五百元以上二千元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_39f63e2f1184_43 := inBand 2000000 20000000
theorem rule_39f63e2f1184_43 (fen : Nat) :
    check_39f63e2f1184_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_39f63e2f1184_43 1999999, check_39f63e2f1184_43 2000000, check_39f63e2f1184_43 20000000, check_39f63e2f1184_43 20000001) =
    (false, true, true, false) := by decide

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文
第四十五条　违反本办法规定，市、县（市、区）人民政府及其有关部门在湿地保护工作中有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反湿地保护规划批准建设项目或者进行其他开发建设活动的；
（二）擅自改变湿地保护规划的；
（三）发现湿地异常情况未采取有效措施保护、修复的；
（四）发现破坏湿地的违法行为后未依法查处的；
（五）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「违反本办法规定，市、县（市、区）人民政府及其有关部门在湿地保护工作中有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_39f63e2f1184_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_39f63e2f1184_45 (x1 x2 x3 x4 x5 : Bool) :
    check_39f63e2f1184_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_39f63e2f1184_45, and_assoc]
example : (check_39f63e2f1184_45 false false false false false, check_39f63e2f1184_45 false false false false true, check_39f63e2f1184_45 true false false false false) =
    (false, true, true) := by decide

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文
第十二条　烟花爆竹零售经营者经营许可期限届满后，应当停止销售，并立即通知原批发企业进行回收，不得自行存放。烟花爆竹批发企业对未售完的烟花爆竹应当在三日内完成回收。
日数余量 · 「三日内」
-/
def check_4e10b88741b1_12 := remaining .day 3
theorem rule_4e10b88741b1_12 (used : Nat) :
    (∃ r : Int, check_4e10b88741b1_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_4e10b88741b1_12 .day 2, check_4e10b88741b1_12 .day 3, check_4e10b88741b1_12 .day 4, check_4e10b88741b1_12 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文
第十四条　燃放烟花爆竹应当遵守安全要求，不得有下列行为：
（一）从屋顶、楼道、阳台、窗户向外抛掷烟花爆竹；
（二）向烟花爆竹零售经营点、行人、车辆、建（构）筑物、在建工地、树木、河道、公共绿地、窨井等投掷烟花爆竹；
（三）影响道路交通安全；
（四）采用其他危害公共安全和人身、财产安全的方式燃放。
禁止行为 · 「燃放烟花爆竹应当遵守安全要求，不得有下列行为：」
-/
def check_4e10b88741b1_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4e10b88741b1_14 (x1 x2 x3 x4 : Bool) :
    check_4e10b88741b1_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4e10b88741b1_14, and_assoc]
example : (check_4e10b88741b1_14 false false false false, check_4e10b88741b1_14 false false false true, check_4e10b88741b1_14 true false false false) =
    (false, true, true) := by decide

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文
第十七条　违反本办法规定，有下列行为之一的，由公安机关责令改正，并处一百元以上三百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚：
（一）违反第七条、第八条规定，在限制燃放的区域和时间燃放烟花爆竹的；
（二）违反第十五条规定，未陪同看护的。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_4e10b88741b1_17 := inBand 10000 30000
theorem rule_4e10b88741b1_17 (fen : Nat) :
    check_4e10b88741b1_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_4e10b88741b1_17 9999, check_4e10b88741b1_17 10000, check_4e10b88741b1_17 30000, check_4e10b88741b1_17 30001) =
    (false, true, true, false) := by decide

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文
第十八条　违反本办法规定，有下列行为之一的，由公安机关责令改正，并处三百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚：
（一）违反第九条规定，在禁止燃放的地点燃放烟花爆竹的；
（二）违反第十条第二款规定，燃放规定品种和规格以外的烟花爆竹的；
（三）违反第十四条规定，不遵守安全燃放要求的。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def check_4e10b88741b1_18 := inBand 30000 50000
theorem rule_4e10b88741b1_18 (fen : Nat) :
    check_4e10b88741b1_18 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_4e10b88741b1_18 29999, check_4e10b88741b1_18 30000, check_4e10b88741b1_18 50000, check_4e10b88741b1_18 50001) =
    (false, true, true, false) := by decide

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文
第二十条　违反本办法第十二条规定，烟花爆竹零售经营者在销售期限届满后未及时通知原批发企业进行回收或者自行存放烟花爆竹的，由应急管理部门责令改正，并处三千元以上五千元以下罚款；烟花爆竹批发企业未按时限完成回收的，由应急管理部门责令改正，并处一万元以上三万元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_4e10b88741b1_20 := inBand 300000 500000
theorem rule_4e10b88741b1_20 (fen : Nat) :
    check_4e10b88741b1_20 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_4e10b88741b1_20 299999, check_4e10b88741b1_20 300000, check_4e10b88741b1_20 500000, check_4e10b88741b1_20 500001) =
    (false, true, true, false) := by decide

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文
第二十二条　本办法自2019年12月1日起施行。
施行日 · 「本办法自2019年12月1日起施行。」
-/
def check_4e10b88741b1_22 := reached 20191201
theorem rule_4e10b88741b1_22 (d : Nat) (h : check_4e10b88741b1_22 d) (later : Nat) (le : d ≤ later) :
    check_4e10b88741b1_22 later := reached_later h le
example : ¬ check_4e10b88741b1_22 20191130 ∧ check_4e10b88741b1_22 20191201 := by
  unfold check_4e10b88741b1_22 reached
  decide

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文
第十条　  燃气经营企业必须具备下列条件：
(一)有符合安全、环境保护要求的固定的经营场所；
(二)有保障经营的必备资金；
(三)有符合规定的供气设施、设备和储运能力；
(四)有健全的管理制度；
(五)有相应的管理人员、专业技术人员；
(六)法律、法规规定的其他条件。
全部条件 · 「燃气经营企业必须具备下列条件：」
-/
def check_101afdfa5aa6_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_101afdfa5aa6_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_101afdfa5aa6_10 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_101afdfa5aa6_10, and_assoc]
example : (check_101afdfa5aa6_10 true true true true true true, check_101afdfa5aa6_10 true true true true true false, check_101afdfa5aa6_10 false true true true true true) =
    (true, false, false) := by decide

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文
第三十六条　 
任何单位或个人有下列行为之一的，由燃气行政主管部门责令其停止违法行为，拆除违法供气设施，并可处以5000---30000元罚款：
(一)未经资质审查或不具备资质条件从事燃气经营的；
(二)未经市燃气行政主管部门审查同意建设燃气工程或由不具有相应资质的单位或个人承担燃气工程设计、施工，以及设计方案未经审查擅自开工建设的；
(三)燃气工程未经市燃气行政主管部门验收或验收不合格而投入使用的；
(四)未经批准设置瓶装液化气供应站和代办点，从事燃气经营的；
(五)经营企业向未经批准的瓶装液化气供应站或代办点供气的；
(六)使用简易充装设施，或从槽车直接向钢瓶充装液化气的。
任一情形 · 「任何单位或个人有下列行为之一的，由燃气行政主管部门责令其停止违法行为，拆除违法供气设施，并可处以5000---30000元罚款：」
-/
def check_101afdfa5aa6_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_101afdfa5aa6_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_101afdfa5aa6_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_101afdfa5aa6_36, and_assoc]
example : (check_101afdfa5aa6_36 false false false false false false, check_101afdfa5aa6_36 false false false false false true, check_101afdfa5aa6_36 true false false false false false) =
    (false, true, true) := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文
第十二条　在一个物业服务区域中，物业出售并交付使用的建筑面积达到该区域总建筑面积的百分之五十以上，或者首套物业出售并交付已满两年的，建设单位应当向所在地的乡（镇）人民政府或者街道办事处申请筹备召开业主大会首次会议。十个以上业主或者实施前期物业服务的物业服务企业，也可以向所在地的乡（镇）人民政府或者街道办事处提出书面申请筹备召开业主大会首次会议。乡（镇）人民政府或者街道办事处应当自收到筹备业主大会首次会议申请之日起三十日内，会同所在地村（居）民委员会组织成立业主大会首次会议筹备组。
业主大会筹备组成员名单应当自成立之日起七日内在物业服务区域的显著位置公告。
召开业主大会首次会议所需文件资料由建设单位提供，建设单位未能提供的，由业主大会筹备组书面申请，经乡（镇）人民政府或者街道办事处确认，可以向不动产登记机构等单位查阅、复制物业服务区域内各业主独立产权建筑面积等资料，各有关单位应当予以配合。
日数余量 · 「自收到筹备业主大会首次会议申请之日起三十日内」
-/
def check_e2cc5eec283e_12 := remaining .day 30
theorem rule_e2cc5eec283e_12 (used : Nat) :
    (∃ r : Int, check_e2cc5eec283e_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2cc5eec283e_12 .day 29, check_e2cc5eec283e_12 .day 30, check_e2cc5eec283e_12 .day 31, check_e2cc5eec283e_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文
第二十一条　物业服务企业的基本义务：
（一）履行物业服务合同，按照合同约定提供物业服务，建立重大事项汇报制度，接受业主咨询和监督；
（二）在物业服务区域内的显著位置公布物业服务内容、服务标准、收费项目、计费方式、收费依据和标准等有关事项；
（三）每月在物业服务区域内的显著位置公布共用设施设备费用分摊等物业服务代收代支费用情况；
（四）按照规定公示、告知共有部分公共收益收支情况；
（五）物业服务合同终止之日起三十日内，应当与业主或者有关单位清理债权债务，并移交物业服务用房及有关资料、设施、设备；
（六）法律、法规规定的其他义务。
日数余量 · 「三十日内」
-/
def check_e2cc5eec283e_21 := remaining .day 30
theorem rule_e2cc5eec283e_21 (used : Nat) :
    (∃ r : Int, check_e2cc5eec283e_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2cc5eec283e_21 .day 29, check_e2cc5eec283e_21 .day 30, check_e2cc5eec283e_21 .day 31, check_e2cc5eec283e_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文
第四十二条　违反本规定，建设单位未按要求提供业主大会首次会议成立所需的文件资料，由物业管理主管部门责令限期改正；逾期仍不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e2cc5eec283e_42 := inBand 1000000 3000000
theorem rule_e2cc5eec283e_42 (fen : Nat) :
    check_e2cc5eec283e_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e2cc5eec283e_42 999999, check_e2cc5eec283e_42 1000000, check_e2cc5eec283e_42 3000000, check_e2cc5eec283e_42 3000001) =
    (false, true, true, false) := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文
第四十三条　违反本规定，物业服务企业未依法备案物业服务合同，由物业管理主管部门责令限期报送备案；逾期不报送备案的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e2cc5eec283e_43 := inBand 1000000 5000000
theorem rule_e2cc5eec283e_43 (fen : Nat) :
    check_e2cc5eec283e_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e2cc5eec283e_43 999999, check_e2cc5eec283e_43 1000000, check_e2cc5eec283e_43 5000000, check_e2cc5eec283e_43 5000001) =
    (false, true, true, false) := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文
第四十四条　违反本规定，物业服务企业未清理债权债务、未移交物业服务用房及有关资料、设施设备的，由物业管理主管部门责令限期改正；逾期仍不改正的，对物业服务企业予以通报，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e2cc5eec283e_44 := inBand 1000000 3000000
theorem rule_e2cc5eec283e_44 (fen : Nat) :
    check_e2cc5eec283e_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e2cc5eec283e_44 999999, check_e2cc5eec283e_44 1000000, check_e2cc5eec283e_44 3000000, check_e2cc5eec283e_44 3000001) =
    (false, true, true, false) := by decide

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文
第五十条　生活垃圾分类投放管理责任人未履行本条例规定工作责任的，由市容环境卫生行政主管部门责令限期改正，逾期不改正的，对单位处一千元以上五千元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_f7489d76a3d3_50 := inBand 100000 500000
theorem rule_f7489d76a3d3_50 (fen : Nat) :
    check_f7489d76a3d3_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f7489d76a3d3_50 99999, check_f7489d76a3d3_50 100000, check_f7489d76a3d3_50 500000, check_f7489d76a3d3_50 500001) =
    (false, true, true, false) := by decide

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文
第五十一条　生活垃圾分类收集、运输企业违反本条例规定，有下列情形之一的，由市容环境卫生行政主管部门责令改正，并按照下列规定进行处罚：
（一）混合收集、运输已分类的生活垃圾的，处一万元以上三万元以下的罚款；
（二）运输车辆未标明相应类别的生活垃圾标志或者未安装车辆行驶以及收集、运输过程记录仪的，处一万元以上三万元以下的罚款；
（三）未按照规定配备符合要求的专用车辆，或者生活垃圾转运设备不整洁的，处五千元以上三万元以下的罚款；
（四）未按照规定配备相应的作业人员，或者未对分类运输车辆和生活垃圾转运站设备进行养护的，处五千元以上二万元以下的罚款；
（五）未按照规定的时间、频次、地点分类收集、运输的，处一万元以上三万元以下的罚款；
（六）进行敞开式分拣、压缩的，处二万元以上五万元以下的罚款；
（七）未按照规定建立管理台账，记录生活垃圾的来源、种类、数量和去向的，处一万元的罚款。
任一情形 · 「生活垃圾分类收集、运输企业违反本条例规定，有下列情形之一的，由市容环境卫生行政主管部门责令改正，并按照下列规定进行处罚：」
-/
def check_f7489d76a3d3_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f7489d76a3d3_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f7489d76a3d3_51 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f7489d76a3d3_51, and_assoc]
example : (check_f7489d76a3d3_51 false false false false false false false, check_f7489d76a3d3_51 false false false false false false true, check_f7489d76a3d3_51 true false false false false false false) =
    (false, true, true) := by decide

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文
第五十二条　生活垃圾分类处置企业违反本条例规定，有下列情形之一的，由市容环境卫生行政主管部门责令改正，并按照下列规定进行处罚：
（一）未按照规定配备生活垃圾分类处置设施、设备以及合格的管理、操作人员，并保证设施、设备运行良好的，处三万元以上十万元以下的罚款；
（二）未按照规定的时间或者要求接收、分类处置生活垃圾的，处三万元以上十万元以下的罚款；
（三）未按照规定建立管理台账的，处一万元的罚款；
（四）未建立安全生产应急预案的，处一万元以上三万元以下的罚款。
任一情形 · 「生活垃圾分类处置企业违反本条例规定，有下列情形之一的，由市容环境卫生行政主管部门责令改正，并按照下列规定进行处罚：」
-/
def check_f7489d76a3d3_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f7489d76a3d3_52 (x1 x2 x3 x4 : Bool) :
    check_f7489d76a3d3_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f7489d76a3d3_52, and_assoc]
example : (check_f7489d76a3d3_52 false false false false, check_f7489d76a3d3_52 false false false true, check_f7489d76a3d3_52 true false false false) =
    (false, true, true) := by decide

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文
第二十条　 
违反本条例规定，有下列行为之一的，由卫生行政主管部门责令有关单位、个人限期改正；逾期拒不改正的，对责任单位处以五千元以上一万元以下的罚款，对责任人处以五百元以上一千元以下的罚款；
(一)发现肺结核病人或者疑似肺结核病人未转至结核病防治机构或者指定的医疗保健机构治疗而擅自收治的；
(二)对住院和非住院治疗的肺结核病人未按规定进行规范化治疗和管理的；
(三)结核病防治机构、医疗保健机构对结核菌污染的场所等未按要求进行必要的卫生处理的。
前款违法行为情节严重，造成肺结核病暴发、流行、病菌扩散的，对责任单位处以一万元以上二万元以下的罚款，对责任人处以一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_e0c2c02e092c_20 := inBand 500000 1000000
theorem rule_e0c2c02e092c_20 (fen : Nat) :
    check_e0c2c02e092c_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e0c2c02e092c_20 499999, check_e0c2c02e092c_20 500000, check_e0c2c02e092c_20 1000000, check_e0c2c02e092c_20 1000001) =
    (false, true, true, false) := by decide

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文
第三条　 
本市行政区域内的国家机关、社会团体、企业事业组织、个体工商户和基层群众性自治组织成立、变更或者撤销时，必须在决定或者批准之日起三十日内，到当地县级以上人民政府统计机构办理登记手续。
日数余量 · 「三十日内」
-/
def check_92a800910462_3 := remaining .day 30
theorem rule_92a800910462_3 (used : Nat) :
    (∃ r : Int, check_92a800910462_3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_92a800910462_3 .day 29, check_92a800910462_3 .day 30, check_92a800910462_3 .day 31, check_92a800910462_3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文
第十七条　 违反本条例规定，有下列行为之一的，由县级以上人民政府统计机构责令限期改正并可给予警告、通报；情节严重的，对单位处以一千元以上二万元以下的罚款，并对有关领导和直接责任人处以一百元以上二千元以下的罚款：
(一)毁灭原始记录、统计台账等统计记录的；
(二)干涉、妨碍统计人员依法行使职权的；
(三)未经批准擅自开展统计调查、制发统计报表的；
(四)未经核定或者批准擅自公布统计资料的；
(五)未办理统计登记的；
(六)违反统计人员持证上岗规定的。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def check_92a800910462_17 := inBand 100000 2000000
theorem rule_92a800910462_17 (fen : Nat) :
    check_92a800910462_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_92a800910462_17 99999, check_92a800910462_17 100000, check_92a800910462_17 2000000, check_92a800910462_17 2000001) =
    (false, true, true, false) := by decide

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文
第二十二条　 受处罚单位接到统计机构《行政处罚决定书》后，应当在十五日内到指定银行缴付罚款。个人罚款由单位财务部门负责代扣。所罚款项由各级统计机构及时全额上缴同级财政部门。
对行政、事业单位罚款应当从预算外资金或者包干经费中支付，对企业的罚款应当从企业自有资金中支付，对个人罚款不得由单位支付。
日数余量 · 「十五日内」
-/
def check_92a800910462_22 := remaining .day 15
theorem rule_92a800910462_22 (used : Nat) :
    (∃ r : Int, check_92a800910462_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_92a800910462_22 .day 14, check_92a800910462_22 .day 15, check_92a800910462_22 .day 16, check_92a800910462_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文
第十三条　  在绿化保护带内禁止下列行为：
（一）毁林开垦、采石、采砂、采土、采脂、挖笋；
（二）乱倒建筑渣土、生活垃圾、工业废弃物及其他破坏地表植被和森林景观的；
（三）筑坟；
（四）狩猎；
（五）野外用火；
（六）砍柴、放牧；
（七）擅自移动或者损坏为林业服务的标志。
禁止行为 · 「在绿化保护带内禁止下列行为：」
-/
def check_f7de1b83eb1d_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f7de1b83eb1d_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f7de1b83eb1d_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f7de1b83eb1d_13, and_assoc]
example : (check_f7de1b83eb1d_13 false false false false false false false, check_f7de1b83eb1d_13 false false false false false false true, check_f7de1b83eb1d_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文
第二十八条　本规定自2026年7月1日起施行。
施行日 · 「本规定自2026年7月1日起施行。」
-/
def check_d7bf4fdee09a_28 := reached 20260701
theorem rule_d7bf4fdee09a_28 (d : Nat) (h : check_d7bf4fdee09a_28 d) (later : Nat) (le : d ≤ later) :
    check_d7bf4fdee09a_28 later := reached_later h le
example : ¬ check_d7bf4fdee09a_28 20260630 ∧ check_d7bf4fdee09a_28 20260701 := by
  unfold check_d7bf4fdee09a_28 reached
  decide

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文
第二十五条　本规定自2022年1月1日起施行。
施行日 · 「本规定自2022年1月1日起施行。」
-/
def check_2ad1c08051fc_25 := reached 20220101
theorem rule_2ad1c08051fc_25 (d : Nat) (h : check_2ad1c08051fc_25 d) (later : Nat) (le : d ≤ later) :
    check_2ad1c08051fc_25 later := reached_later h le
example : ¬ check_2ad1c08051fc_25 20211231 ∧ check_2ad1c08051fc_25 20220101 := by
  unfold check_2ad1c08051fc_25 reached
  decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文
第二十四条　轨道交通运营单位应当按照运营服务规范以及相关规定提供下列安全、便捷、优质的运营服务：
（一）合理编制运营计划，保障客流运送畅通与安全；
（二）组织日常消防安全及其他安全检查，及时发现和消除安全隐患；
（三）按照国家有关标准以及统一规范，设置轨道交通指引导向和安全警示标志；
（四）保持轨道交通出入口、通道畅通；
（五）建立公共卫生管理制度，保持运营环境卫生整洁；
（六）提供问讯、查询、失物招领服务；
（七）建立投诉受理制度，接受乘客对违反运营规定和服务规范行为的投诉并在五个工作日内作出答复；
（八）法律法规规定的其他职责。
工作日数余量 · 「五个工作日内」
-/
def check_c1c8ed7b74ac_24 := remaining .workday 5
theorem rule_c1c8ed7b74ac_24 (used : Nat) :
    (∃ r : Int, check_c1c8ed7b74ac_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c1c8ed7b74ac_24 .workday 4, check_c1c8ed7b74ac_24 .workday 5, check_c1c8ed7b74ac_24 .workday 6, check_c1c8ed7b74ac_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文
第三十九条　禁止下列危害轨道交通设施安全的行为：
（一）损坏轨道、路基、车站、隧道、桥梁、高架、车辆、排水沟、护栏护网等设施；
（二）损坏、盗用、侵入或者干扰机电设备、电缆、通信系统、信号系统、自动售检票系统、视频监控设施设备等；
（三）擅自移动、遮盖、损坏安全消防警示标志、疏散导向标志、测量设施以及安全防护等设施；
（四）擅自移动、拆除、改造或者搬迁轨道交通设施；
（五）其他危害轨道交通设施安全的行为。
禁止行为 · 「禁止下列危害轨道交通设施安全的行为：」
-/
def check_c1c8ed7b74ac_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c1c8ed7b74ac_39 (x1 x2 x3 x4 x5 : Bool) :
    check_c1c8ed7b74ac_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c1c8ed7b74ac_39, and_assoc]
example : (check_c1c8ed7b74ac_39 false false false false false, check_c1c8ed7b74ac_39 false false false false true, check_c1c8ed7b74ac_39 true false false false false) =
    (false, true, true) := by decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文
第四十条　禁止下列危害轨道交通运营安全的行为：
（一）强行上下车、非法拦截列车或者阻碍列车正常运行；
（二）强行推拉、敲打安全门、屏蔽门、列车车门或者阻碍其正常开关；
（三）攀爬、翻越或者推挤围墙、栏杆、护网、闸机、车辆、安全门、屏蔽门等设施；
（四）擅自操作有警示标志的按钮、开关装置，非紧急状态下动用应急或者安全装置；
（五）擅自进入驾驶室、轨道、隧道、通风亭（井）或者其他有警示、禁止标志的区域；
（六）在轨道上放置、丢弃障碍物，向列车、工程车、轨道、通风亭（井）、接触网等轨道交通设施投掷物品；
（七）在车站出入口、通风亭（井）、变电站、冷却塔外侧五米范围内，占用通道堆放物料、停放车辆、晾晒物品、摆摊设点，或者未经批准搭建设施和施工作业以及其他妨碍乘客通行和救援疏散的行为；
（八）在轨道交通地面线路和高架线路弯道内侧修建妨碍行车瞭望的屏障物、影响行车信号的广告牌或者霓虹灯等障碍物，以及种植妨碍行车瞭望的树木；
（九）在轨道交通设施范围内放飞风筝、气球、飞行模型、孔明灯等；
（十）其他危害轨道交通运营安全的行为。
禁止行为 · 「禁止下列危害轨道交通运营安全的行为：」
-/
def check_c1c8ed7b74ac_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c1c8ed7b74ac_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c1c8ed7b74ac_40 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c1c8ed7b74ac_40, and_assoc]
example : (check_c1c8ed7b74ac_40 false false false false false false false false false false, check_c1c8ed7b74ac_40 false false false false false false false false false true, check_c1c8ed7b74ac_40 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文
第四十六条　违反本条例规定，轨道交通运营单位有下列行为之一的，由市交通运输主管部门责令限期改正；逾期未改正的，处以一万元以上三万元以下罚款：
（一）违反第二十二条规定，未做好除配套消防设施外的其他轨道交通设施的维护、保养和检查工作的；
（二）违反第二十三条第一款规定，未向社会公布运营服务承诺或者未将运营服务目标实施方案按规定报送备案的；
（三）违反第二十四条规定，未按照运营服务规范以及相关规定提供服务的；
（四）违反第二十六条第二款规定，调整首末班列车行车时间、临时调整停靠站点或者列车因故延误，未及时公布的；
（五）违反第四十一条第二款规定，未制定专项应急预案，建立应急救援队伍，开展应急救援培训，定期组织应急演练的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_c1c8ed7b74ac_46 := inBand 1000000 3000000
theorem rule_c1c8ed7b74ac_46 (fen : Nat) :
    check_c1c8ed7b74ac_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c1c8ed7b74ac_46 999999, check_c1c8ed7b74ac_46 1000000, check_c1c8ed7b74ac_46 3000000, check_c1c8ed7b74ac_46 3000001) =
    (false, true, true, false) := by decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文
第四十九条　违反本条例第三十三条第一项至第四项规定，影响轨道交通运营秩序的，由轨道交通运营单位予以劝阻、制止；对不服从劝阻、制止的，由市交通运输主管部门处以二十元以上五十元以下罚款。
违反本条例第三十三条第五项、第六项规定，影响轨道交通设施容貌和环境卫生的，由轨道交通运营单位予以劝阻、制止；对不服从劝阻、制止的，由市城市管理主管部门处以一百元以上五百元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_c1c8ed7b74ac_49 := inBand 2000 5000
theorem rule_c1c8ed7b74ac_49 (fen : Nat) :
    check_c1c8ed7b74ac_49 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_c1c8ed7b74ac_49 1999, check_c1c8ed7b74ac_49 2000, check_c1c8ed7b74ac_49 5000, check_c1c8ed7b74ac_49 5001) =
    (false, true, true, false) := by decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文
第五十二条　违反本条例第三十九条、第四十条规定的，由轨道交通建设、运营单位予以劝阻、制止；对不服从劝阻、制止的，轨道交通建设、运营单位应当及时按照下列规定报告相关主管部门：
（一）在轨道交通建设期间，危害轨道交通设施安全的，报告市城乡建设主管部门；
（二）在轨道交通运营期间，危害轨道交通运营安全的，报告市交通运输主管部门。
有前款规定违法行为的，由相关主管部门对个人处以一百元以上五百元以下罚款，对单位处以一万元以上五万元以下罚款；违反治安管理规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_c1c8ed7b74ac_52 := inBand 10000 50000
theorem rule_c1c8ed7b74ac_52 (fen : Nat) :
    check_c1c8ed7b74ac_52 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_c1c8ed7b74ac_52 9999, check_c1c8ed7b74ac_52 10000, check_c1c8ed7b74ac_52 50000, check_c1c8ed7b74ac_52 50001) =
    (false, true, true, false) := by decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文
第五十三条　违反本条例第四十三条第一款规定，轨道交通运营单位暂停运营未按规定报告并向社会公告的，由市交通运输主管部门责令限期改正；逾期未改正的，处以一万元以上三万元以下罚款。
违反第四十三条第二款规定，轨道交通运营单位擅自暂停运营的，由市交通运输主管部门责令限期改正，并处以三万元以上五万元以下罚款；逾期未改正，且严重损害公众利益的，依法收回经营权。法律法规另有规定的，从其规定。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_c1c8ed7b74ac_53 := inBand 1000000 3000000
theorem rule_c1c8ed7b74ac_53 (fen : Nat) :
    check_c1c8ed7b74ac_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c1c8ed7b74ac_53 999999, check_c1c8ed7b74ac_53 1000000, check_c1c8ed7b74ac_53 3000000, check_c1c8ed7b74ac_53 3000001) =
    (false, true, true, false) := by decide

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文
第二十五条　本规定自2021年11月1日起施行。
施行日 · 「本规定自2021年11月1日起施行。」
-/
def check_458bcebead27_25 := reached 20211101
theorem rule_458bcebead27_25 (d : Nat) (h : check_458bcebead27_25 d) (later : Nat) (le : d ≤ later) :
    check_458bcebead27_25 later := reached_later h le
example : ¬ check_458bcebead27_25 20211031 ∧ check_458bcebead27_25 20211101 := by
  unfold check_458bcebead27_25 reached
  decide

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文
第二十三条　本规定自2021年11月1日起施行。
施行日 · 「本规定自2021年11月1日起施行。」
-/
def check_1087593c9d7e_23 := reached 20211101
theorem rule_1087593c9d7e_23 (d : Nat) (h : check_1087593c9d7e_23 d) (later : Nat) (le : d ≤ later) :
    check_1087593c9d7e_23 later := reached_later h le
example : ¬ check_1087593c9d7e_23 20211031 ∧ check_1087593c9d7e_23 20211101 := by
  unfold check_1087593c9d7e_23 reached
  decide

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文
第二十条　闽菜技艺项目代表性传承人工作室有下列情形之一的，由市商务行政主管部门报市人民政府批准撤销工作室：
（一）提供虚假材料申报工作室的；
（二）代表性传承人被取消资格的；
（三）考核不合格的。
任一情形 · 「闽菜技艺项目代表性传承人工作室有下列情形之一的，由市商务行政主管部门报市人民政府批准撤销工作室：」
-/
def check_00618cc66b09_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_00618cc66b09_20 (x1 x2 x3 : Bool) :
    check_00618cc66b09_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_00618cc66b09_20, and_assoc]
example : (check_00618cc66b09_20 false false false, check_00618cc66b09_20 false false true, check_00618cc66b09_20 true false false) =
    (false, true, true) := by decide

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文
第二十二条　本规定自2018年2月1日起施行。
施行日 · 「本规定自2018年2月1日起施行。」
-/
def check_00618cc66b09_22 := reached 20180201
theorem rule_00618cc66b09_22 (d : Nat) (h : check_00618cc66b09_22 d) (later : Nat) (le : d ≤ later) :
    check_00618cc66b09_22 later := reached_later h le
example : ¬ check_00618cc66b09_22 20180131 ∧ check_00618cc66b09_22 20180201 := by
  unfold check_00618cc66b09_22 reached
  decide

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文
第十九条　  经营杀鼠剂的单位，应当依法取得杀鼠剂经营资格。
申请经营杀鼠剂的，应当按照国家有关规定向当地爱国卫生主管部门或者农业行政主管部门提出申请。爱国卫生主管部门、农业行政主管部门应当在二十日内作出核准意见，报送上级部批准。
日数余量 · 「二十日内」
-/
def check_d4bce5fd1a53_19 := remaining .day 20
theorem rule_d4bce5fd1a53_19 (used : Nat) :
    (∃ r : Int, check_d4bce5fd1a53_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d4bce5fd1a53_19 .day 19, check_d4bce5fd1a53_19 .day 20, check_d4bce5fd1a53_19 .day 21, check_d4bce5fd1a53_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文
第二十一条　 
除四害专业服务组织应当有经业务培训的专业技术人员和操作人员，有除四害药品、器械专用储存场所。
除四害专业服务组织应当在取得营业执照后二十日内向爱国卫生主管部门备案。
日数余量 · 「二十日内」
-/
def check_d4bce5fd1a53_21 := remaining .day 20
theorem rule_d4bce5fd1a53_21 (used : Nat) :
    (∃ r : Int, check_d4bce5fd1a53_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d4bce5fd1a53_21 .day 19, check_d4bce5fd1a53_21 .day 20, check_d4bce5fd1a53_21 .day 21, check_d4bce5fd1a53_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文
第二十七条　本规定自2021年1月1日起施行。
施行日 · 「本规定自2021年1月1日起施行。」
-/
def check_f3a21e21da68_27 := reached 20210101
theorem rule_f3a21e21da68_27 (d : Nat) (h : check_f3a21e21da68_27 d) (later : Nat) (le : d ≤ later) :
    check_f3a21e21da68_27 later := reached_later h le
example : ¬ check_f3a21e21da68_27 20201231 ∧ check_f3a21e21da68_27 20210101 := by
  unfold check_f3a21e21da68_27 reached
  decide

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文
第十条　 供电企业经现场检查有证据确认用户窃电，为制止窃电行为依法中断供电的，应当符合下列要求：
(一)予以事先通知；
(二)采取了防范设备重大损失、人身伤害的措施；
(三)不影响社会公共利益或者社会公共安全；
(四)不影响其他用户正常用电。
供电企业应当在中断供电后两个工作日内向电力行政管理部门备案。
用户对供电企业以窃电为由中断供电有异议的，可以向电力行政管理部门投诉。受理投诉的电力行政管理部门应当在三日内作出是否恢复供电的决定。
工作日数余量 · 「两个工作日内」
-/
def check_3bb53ac0bd19_10 := remaining .workday 2
theorem rule_3bb53ac0bd19_10 (used : Nat) :
    (∃ r : Int, check_3bb53ac0bd19_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_3bb53ac0bd19_10 .workday 1, check_3bb53ac0bd19_10 .workday 2, check_3bb53ac0bd19_10 .workday 3, check_3bb53ac0bd19_10 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文
第十一条　 有下列情形之一的，供电企业应当在二十四小时内恢复供电：
(一)被中断供电的用户停止窃电行为并承担了相应的经济责任；
(二)被中断供电的用户依法提供了相应的担保；
(三)电力行政管理部门作出恢复供电决定的。
任一情形 · 「有下列情形之一的，供电企业应当在二十四小时内恢复供电：」
-/
def check_3bb53ac0bd19_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3bb53ac0bd19_11 (x1 x2 x3 : Bool) :
    check_3bb53ac0bd19_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3bb53ac0bd19_11, and_assoc]
example : (check_3bb53ac0bd19_11 false false false, check_3bb53ac0bd19_11 false false true, check_3bb53ac0bd19_11 true false false) =
    (false, true, true) := by decide

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文
第十二条　 
电力行政管理部门对有下列情形之一的窃电案件，应当受理，并指派电力监督检查人员调查：
(一)用户报告的；
(二)单位和个人举报的；
(三)供电企业提请调查处理的；
(四)其他部门移送的。
电力行政管理部门应当自受理之日起三日内作出是否立案的决定。
日数余量 · 「自受理之日起三日内」
-/
def check_3bb53ac0bd19_12 := remaining .day 3
theorem rule_3bb53ac0bd19_12 (used : Nat) :
    (∃ r : Int, check_3bb53ac0bd19_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3bb53ac0bd19_12 .day 2, check_3bb53ac0bd19_12 .day 3, check_3bb53ac0bd19_12 .day 4, check_3bb53ac0bd19_12 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文
第十九条　 教唆、指使、胁迫或者协助他人窃电的，由电力行政管理部门没收违法所得，并处以二千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_3bb53ac0bd19_19 := inBand 200000 1000000
theorem rule_3bb53ac0bd19_19 (fen : Nat) :
    check_3bb53ac0bd19_19 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3bb53ac0bd19_19 199999, check_3bb53ac0bd19_19 200000, check_3bb53ac0bd19_19 1000000, check_3bb53ac0bd19_19 1000001) =
    (false, true, true, false) := by decide

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文
第三十一条　违反本条例第十八条规定的，由风景名胜区管理机构或者有关部门责令退出所占土地，拆除违章建筑，恢复原状，并处以所占土地每平方米三十元的罚款；不能恢复原状的，经上级主管部门批准，处以所占土地每平方米一百元以上二百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_f0449ff03fe0_31 := inBand 10000 20000
theorem rule_f0449ff03fe0_31 (fen : Nat) :
    check_f0449ff03fe0_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_f0449ff03fe0_31 9999, check_f0449ff03fe0_31 10000, check_f0449ff03fe0_31 20000, check_f0449ff03fe0_31 20001) =
    (false, true, true, false) := by decide

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文
第三十二条　违反本条例第二十三条规定，围占风景名胜区内的景物向游客收费的，由风景名胜区管理机构责令其停止违法行为，没收违法所得，并处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_f0449ff03fe0_32 := inBand 100000 500000
theorem rule_f0449ff03fe0_32 (fen : Nat) :
    check_f0449ff03fe0_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f0449ff03fe0_32 99999, check_f0449ff03fe0_32 100000, check_f0449ff03fe0_32 500000, check_f0449ff03fe0_32 500001) =
    (false, true, true, false) := by decide

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文
第三十四条　违反本条例第二十九条第（一）项、第（二）项和第（五）项规定的，由风景名胜区管理机构责令改正，拒不改正的，处以十元以上五十元以下的罚款。
违反第二十九条其他规定的，由风景名胜区管理机构或者有关部门责令改正，拒不改正的，处以一千元以上一万元以下的罚款，造成风景名胜资源损害的，依法予以赔偿。
罚款区间 · 「十元以上五十元以下的罚款」
-/
def check_f0449ff03fe0_34 := inBand 1000 5000
theorem rule_f0449ff03fe0_34 (fen : Nat) :
    check_f0449ff03fe0_34 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_f0449ff03fe0_34 999, check_f0449ff03fe0_34 1000, check_f0449ff03fe0_34 5000, check_f0449ff03fe0_34 5001) =
    (false, true, true, false) := by decide

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文
第二十二条　 
违反本办法第八条的规定，由农业、渔业、质量技术监督行政主管部门依据职责分工，责令食用农产品生产基地、大中型食用农产品加工企业限期改正；逾期不改正的，处以五千元以上一万元以下罚款，农业、渔业行政主管部门可以提请批准设立基地的行政主管部门取消其继续开办基地资格。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f6bc89bb9f93_22 := inBand 500000 1000000
theorem rule_f6bc89bb9f93_22 (fen : Nat) :
    check_f6bc89bb9f93_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f6bc89bb9f93_22 499999, check_f6bc89bb9f93_22 500000, check_f6bc89bb9f93_22 1000000, check_f6bc89bb9f93_22 1000001) =
    (false, true, true, false) := by decide

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文
第二十四条　 
违反本办法第十八条第二款的规定，农产品经营场所开办者未按要求承担农产品质量安全管理责任的，由工商行政管理部门责令限期改正，逾期不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_f6bc89bb9f93_24 := inBand 500000 1000000
theorem rule_f6bc89bb9f93_24 (fen : Nat) :
    check_f6bc89bb9f93_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_f6bc89bb9f93_24 499999, check_f6bc89bb9f93_24 500000, check_f6bc89bb9f93_24 1000000, check_f6bc89bb9f93_24 1000001) =
    (false, true, true, false) := by decide

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文
第五条　 
福州市城乡规划行政主管部门在审批规划用地区域内新建、扩建和改建工程项目时，应当书面征求机场管理机构的意见，机场管理机构应当在3日内作出书面答复。
日数余量 · 「3日内」
-/
def check_e74110da441e_5 := remaining .day 3
theorem rule_e74110da441e_5 (used : Nat) :
    (∃ r : Int, check_e74110da441e_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e74110da441e_5 .day 2, check_e74110da441e_5 .day 3, check_e74110da441e_5 .day 4, check_e74110da441e_5 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文
第二十七条　违反本条例第十三条规定，建设单位或者个人未按规定设置飞行障碍标志的，由长乐市城乡规划行政主管部门强制设置，所需费用由产权所有者承担，并处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_e74110da441e_27 := inBand 500000 1000000
theorem rule_e74110da441e_27 (fen : Nat) :
    check_e74110da441e_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e74110da441e_27 499999, check_e74110da441e_27 500000, check_e74110da441e_27 1000000, check_e74110da441e_27 1000001) =
    (false, true, true, false) := by decide

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文
第二十九条　违反本条例规定，有下列行为之一的，在空中交通管理部门配合下，由福州市安全生产监督管理部门责令停止违法行为，并处以三千元以上五千元以下的罚款：
(1) 在机场跑道两端各15公里、跑道中心线延长线两侧各2公里范围内施放升空物体的；
(二)未经批准，在净空保护区域内施放、系留距离地面高度超过100米升空物体的；
(三)系留升空物体飞失，未及时向空中交通管理部门报告的。
罚款区间 · 「三千元以上五千元以下的罚款」
-/
def check_e74110da441e_29 := inBand 300000 500000
theorem rule_e74110da441e_29 (fen : Nat) :
    check_e74110da441e_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_e74110da441e_29 299999, check_e74110da441e_29 300000, check_e74110da441e_29 500000, check_e74110da441e_29 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
