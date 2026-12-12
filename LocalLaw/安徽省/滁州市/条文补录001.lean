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

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文
第十二条　在明中都城和明皇陵遗址保护范围和建设控制地带内禁止下列行为：
（一）非法采集文物；
（二）在文物或者保护设施上刻划、涂污、张贴、攀爬；
（三）擅自移动、拆除、损毁保护标志和界桩等文物保护设施；
（四）盗掘、哄抢、私分、非法侵占文物；
（五）发现文物后藏匿不报或者拒不上交；
（六）违规采砂、采石、取土、打井、挖建沟渠池塘、深翻土地、修建坟墓以及其他可能影响遗址安全及其环境的行为；
（七）燃放烟花爆竹，违规倾倒、堆放或者焚烧垃圾、废弃物，违规排放污染物；
（八）破坏植被或者违规砍伐林木，种植危害文物本体的植物等；
法律、法规规定的其他损害遗址安全及其环境的行为。
禁止行为 · 「在明中都城和明皇陵遗址保护范围和建设控制地带内禁止下列行为：」
-/
def check_71b5291fa827_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_71b5291fa827_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_71b5291fa827_12 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_71b5291fa827_12, and_assoc]
example : (check_71b5291fa827_12 false false false false false false false false, check_71b5291fa827_12 false false false false false false false true, check_71b5291fa827_12 true false false false false false false false) =
    (false, true, true) := by decide

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文
第二十五条　违反本条例第十二条第五项规定的，在明中都城和明皇陵遗址保护范围和建设控制地带内发现文物后藏匿不报或者拒不上交的，由县级以上人民政府文物行政部门会同公安机关依法予以追缴；情节严重的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_71b5291fa827_25 := inBand 500000 5000000
theorem rule_71b5291fa827_25 (fen : Nat) :
    check_71b5291fa827_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_71b5291fa827_25 499999, check_71b5291fa827_25 500000, check_71b5291fa827_25 5000000, check_71b5291fa827_25 5000001) =
    (false, true, true, false) := by decide

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文
第三十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_6aea984817b4_30 := reached 20230101
theorem rule_6aea984817b4_30 (d : Nat) (h : check_6aea984817b4_30 d) (later : Nat) (le : d ≤ later) :
    check_6aea984817b4_30 later := reached_later h le
example : ¬ check_6aea984817b4_30 20221231 ∧ check_6aea984817b4_30 20230101 := by
  unfold check_6aea984817b4_30 reached
  decide

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文
第二十五条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《滁州日报》上全文公布，并在《滁州市人民代表大会常务委员会公报》上全文刊登。
在《滁州市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_9138bc4f11fe_25 := remaining .day 20
theorem rule_9138bc4f11fe_25 (used : Nat) :
    (∃ r : Int, check_9138bc4f11fe_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_9138bc4f11fe_25 .day 19, check_9138bc4f11fe_25 .day 20, check_9138bc4f11fe_25 .day 21, check_9138bc4f11fe_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文
第三十二条　本规定自2016年5月1日起施行。
施行日 · 「本规定自2016年5月1日起施行。」
-/
def check_9138bc4f11fe_32 := reached 20160501
theorem rule_9138bc4f11fe_32 (d : Nat) (h : check_9138bc4f11fe_32 d) (later : Nat) (le : d ≤ later) :
    check_9138bc4f11fe_32 later := reached_later h le
example : ¬ check_9138bc4f11fe_32 20160430 ∧ check_9138bc4f11fe_32 20160501 := by
  unfold check_9138bc4f11fe_32 reached
  decide

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文
第二十七条　政务服务事项主管部门和实施单位应当及时公布并动态更新政务服务事项清单，编制并公开政务服务事项标准化工作流程和办事指南，细化量化政务服务标准，规范自由裁量权，推动同一政务服务事项全市无差别受理、同标准办理。
依法确需保留的证明事项清单应当在政务服务平台等渠道公布，列明设定依据、索要单位、开具单位、办理指南等。新证明事项实施或者原有证明事项取消之日起七个工作日内，应当及时完成清单更新。
工作日数余量 · 「七个工作日内」
-/
def check_3a4a2cfe2c46_27 := remaining .workday 7
theorem rule_3a4a2cfe2c46_27 (used : Nat) :
    (∃ r : Int, check_3a4a2cfe2c46_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_3a4a2cfe2c46_27 .workday 6, check_3a4a2cfe2c46_27 .workday 7, check_3a4a2cfe2c46_27 .workday 8, check_3a4a2cfe2c46_27 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文
第五十条　本条例自2022年 1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_3a4a2cfe2c46_50 := reached 20220101
theorem rule_3a4a2cfe2c46_50 (d : Nat) (h : check_3a4a2cfe2c46_50 d) (later : Nat) (le : d ≤ later) :
    check_3a4a2cfe2c46_50 later := reached_later h le
example : ¬ check_3a4a2cfe2c46_50 20211231 ∧ check_3a4a2cfe2c46_50 20220101 := by
  unfold check_3a4a2cfe2c46_50 reached
  decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文
第十条　首次业主大会会议的筹备经费由建设单位按照物业总建筑面积每平方米零点三元且总额不少于二万元、最高不超过十万元的标准承担。建设单位应当在住宅小区竣工验收备案前，将筹备经费存入街道办事处、乡镇人民政府指定的银行账户。
筹备经费应当专款专用。首次业主大会会议召开后十日内，业主大会筹备组应当将筹备经费的支出明细在物业管理区域内显著位置公示，接受全体业主的监督。
日数余量 · 「十日内」
-/
def check_a25b383dc692_10 := remaining .day 10
theorem rule_a25b383dc692_10 (used : Nat) :
    (∃ r : Int, check_a25b383dc692_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a25b383dc692_10 .day 9, check_a25b383dc692_10 .day 10, check_a25b383dc692_10 .day 11, check_a25b383dc692_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文
第十七条　物业管理区域有下列情形之一的，街道办事处、乡镇人民政府应当在充分征求业主意见的基础上，协调成立物业管理委员会：
（一）老旧住宅小区等不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经街道办事处、乡镇人民政府多次指导后仍不能成立的；
（三）业主大会成立后，未能选举产生业主委员会的。
物业管理委员会由业主代表以及街道办事处、乡镇人民政府、居（村）民委员会、公安派出所等相关单位派员组成。物业管理委员会成员人数为七人以上十三人以下的单数，其中业主代表不少于总人数的二分之一。物业管理委员会负责人由街道办事处、乡镇人民政府确定。物业管理委员会暂时代行业主委员会职责，组织业主决定物业管理事项，推动业主大会、业主委员会成立。物业管理委员会任期一般不超过二年。
业主委员会选举产生之日，物业管理委员会停止履行职责，并在七日内向业主委员会移交有关资料和财物，移交后自动解散。
日数余量 · 「七日内」
-/
def check_a25b383dc692_17 := remaining .day 7
theorem rule_a25b383dc692_17 (used : Nat) :
    (∃ r : Int, check_a25b383dc692_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a25b383dc692_17 .day 6, check_a25b383dc692_17 .day 7, check_a25b383dc692_17 .day 8, check_a25b383dc692_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文
第十八条　前期物业交付使用前，建设单位与前期物业服务企业应当在县（市、区）物业管理行政主管部门指导、监督下开展物业承接查验。建设单位与物业服务企业可以邀请第三方机构参加物业承接查验。街道办事处、乡镇人民政府以及业主代表可以参与，并对承接查验结果签字确认。承接查验不合格的，县（市、区）物业管理行政主管部门责令建设单位限期整改。
前期物业服务企业自签订物业承接协议起三日内，应当将承接查验情况和承接协议在住宅小区显著位置公示，公示期不少于三十日。前期物业服务企业应当自承接物业后三十日内将有关资料报送物业所在地县（市、区）物业管理行政主管部门备案。
物业服务企业应当将承接查验有关的文件、资料和记录建立档案，并妥善保管。
日数余量 · 「三十日内」
-/
def check_a25b383dc692_18 := remaining .day 30
theorem rule_a25b383dc692_18 (used : Nat) :
    (∃ r : Int, check_a25b383dc692_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a25b383dc692_18 .day 29, check_a25b383dc692_18 .day 30, check_a25b383dc692_18 .day 31, check_a25b383dc692_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文
第三十六条　物业服务人有下列行为之一的，由有关部门予以处罚：
（一）违反本条例第二十一条第一款第二项规定，未按照规定公开物业服务内容和标准、收费项目和标准的，由市场监管部门责令限期改正，可以处以一千元以上五千元以下的罚款；
（二）违反本条例第二十二条第一款第四项规定，采取改换门禁、设置道闸限制业主及其车辆进出小区等方式催交物业费的，由物业管理行政主管部门责令限期改正；逾期未改正的，处以五千元以上二万元以下的罚款。
任一情形 · 「物业服务人有下列行为之一的，由有关部门予以处罚：」
-/
def check_a25b383dc692_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a25b383dc692_36 (x1 x2 : Bool) :
    check_a25b383dc692_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a25b383dc692_36]
example : (check_a25b383dc692_36 false false, check_a25b383dc692_36 false true, check_a25b383dc692_36 true false) =
    (false, true, true) := by decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文
第三十七条　违反本条例第三十三条第一款第一项规定，擅自变动房屋建筑主体和构造柱、承重墙等承重结构的，由物业管理行政主管部门责令限期改正、恢复原状，处以五万元以上十万元以下罚款。给他人造成损失的，责任人应当依法予以赔偿。
违反本条例第三十三条第一款第三项规定，将没有防水要求的房间、阳台改为卫生间、厨房的，由物业管理行政主管部门责令限期改正、恢复原状，对装修人处以五百元以上一千元以下的罚款，对装修企业处以一千元以上一万元以下的罚款。
违反本条例第三十三条第一款第四项规定，擅自将住宅改变为经营性用房或者擅自改变建筑物、构筑物及其附属设施用途的，由业主委员会根据管理规约约定进行协调、处理；协调处理不成的，由有关部门责令限期改正、恢复原状；情节严重的可以处以五千元以上二万元以下的罚款。
违反本条例第三十三条第一款第九项规定，不按规定停放机动车、非机动车，或者占用公共区域长期停放车辆，影响道路通行安全的，由公安机关依法查处；影响消防安全的，由消防救援机构依法查处。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a25b383dc692_37 := inBand 5000000 10000000
theorem rule_a25b383dc692_37 (fen : Nat) :
    check_a25b383dc692_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a25b383dc692_37 4999999, check_a25b383dc692_37 5000000, check_a25b383dc692_37 10000000, check_a25b383dc692_37 10000001) =
    (false, true, true, false) := by decide

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文
第四十一条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_a25b383dc692_41 := reached 20241001
theorem rule_a25b383dc692_41 (d : Nat) (h : check_a25b383dc692_41 d) (later : Nat) (le : d ≤ later) :
    check_a25b383dc692_41 later := reached_later h le
example : ¬ check_a25b383dc692_41 20240930 ∧ check_a25b383dc692_41 20241001 := by
  unfold check_a25b383dc692_41 reached
  decide

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文
第三十四条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_b70f48f99b83_34 := reached 20250501
theorem rule_b70f48f99b83_34 (d : Nat) (h : check_b70f48f99b83_34 d) (later : Nat) (le : d ≤ later) :
    check_b70f48f99b83_34 later := reached_later h le
example : ¬ check_b70f48f99b83_34 20250430 ∧ check_b70f48f99b83_34 20250501 := by
  unfold check_b70f48f99b83_34 reached
  decide

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文
第三十条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_0b0baaf00115_30 := reached 20251001
theorem rule_0b0baaf00115_30 (d : Nat) (h : check_0b0baaf00115_30 d) (later : Nat) (le : d ≤ later) :
    check_0b0baaf00115_30 later := reached_later h le
example : ¬ check_0b0baaf00115_30 20250930 ∧ check_0b0baaf00115_30 20251001 := by
  unfold check_0b0baaf00115_30 reached
  decide

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文
第二十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_1ee4ce11d046_26 := reached 20240101
theorem rule_1ee4ce11d046_26 (d : Nat) (h : check_1ee4ce11d046_26 d) (later : Nat) (le : d ≤ later) :
    check_1ee4ce11d046_26 later := reached_later h le
example : ¬ check_1ee4ce11d046_26 20231231 ∧ check_1ee4ce11d046_26 20240101 := by
  unfold check_1ee4ce11d046_26 reached
  decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文
第二十一条　城市绿化行政主管部门应当按照国家、省、市有关规定对城市绿化工程和建设项目附属绿化工程质量实施监督。
城市绿化工程和建设项目附属绿化工程竣工后，建设单位应当依法组织验收，并在验收合格之日起十五日内，将绿化工程竣工验收资料报所在地城市绿化行政主管部门备案。
居住区附属绿化工程竣工验收合格后，建设单位应当在居住区显著位置公示绿地平面图。
施工单位在绿化工程养护期满并经过竣工验收合格后，应及时办理移交手续。
日数余量 · 「十五日内」
-/
def check_49cd2bc0ffd3_21 := remaining .day 15
theorem rule_49cd2bc0ffd3_21 (used : Nat) :
    (∃ r : Int, check_49cd2bc0ffd3_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_49cd2bc0ffd3_21 .day 14, check_49cd2bc0ffd3_21 .day 15, check_49cd2bc0ffd3_21 .day 16, check_49cd2bc0ffd3_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文
第二十九条　禁止下列损坏城市绿化及其设施的行为：
（一）攀折、钉栓、刻划树木，践踏绿地、毁坏草坪，擅自采摘花果、剥取树皮、掘取树根等；
（二）借用树木作为支撑物或者固定物，就树搭建或者在树木上悬挂物品；
（三）向树穴、树池、绿化带内倾倒热水、污染物、化学物品等妨害树木正常生长的物质，或者硬化树穴、树池；
（四）在城市绿地内饲养家畜家禽、捕猎动物、耕种农作物等；
（五）擅自在城市绿地内设置广告或者搭建建（构）筑物；
（六）在城市绿地内取土、填埋或者焚烧物品、堆放物料或者倾倒垃圾；
（七）擅自在城市绿地内停放车辆、露天烧烤；
（八）损坏护杆、花坛、园灯、雕塑小品、园路铺装、水电等绿化设施；
（九）其他损坏城市绿化及其设施的行为。
禁止行为 · 「禁止下列损坏城市绿化及其设施的行为：」
-/
def check_49cd2bc0ffd3_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_49cd2bc0ffd3_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_49cd2bc0ffd3_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_49cd2bc0ffd3_29, and_assoc]
example : (check_49cd2bc0ffd3_29 false false false false false false false false false, check_49cd2bc0ffd3_29 false false false false false false false false true, check_49cd2bc0ffd3_29 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文
第三十七条　违反本条例第二十六条规定，未经批准擅自占用城市绿化用地的，由城市绿化行政主管部门责令限期退还、恢复原状，可以并处所占绿化用地面积每平方米二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_49cd2bc0ffd3_37 := inBand 200000 1000000
theorem rule_49cd2bc0ffd3_37 (fen : Nat) :
    check_49cd2bc0ffd3_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_49cd2bc0ffd3_37 199999, check_49cd2bc0ffd3_37 200000, check_49cd2bc0ffd3_37 1000000, check_49cd2bc0ffd3_37 1000001) =
    (false, true, true, false) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文
第三十九条　违反本条例第二十八条规定，擅自在道路绿化带开设道路出入口破坏绿地的，由城市绿化行政主管部门责令停止侵害、恢复原状或者采取其他补救措施，可以并处每平方米绿地二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_49cd2bc0ffd3_39 := inBand 200000 1000000
theorem rule_49cd2bc0ffd3_39 (fen : Nat) :
    check_49cd2bc0ffd3_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_49cd2bc0ffd3_39 199999, check_49cd2bc0ffd3_39 200000, check_49cd2bc0ffd3_39 1000000, check_49cd2bc0ffd3_39 1000001) =
    (false, true, true, false) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文
第四十条　违反本条例第二十九条第一项规定，由城市绿化行政主管部门责令停止侵害、恢复原状，可以并处五十元以上二百元以下的罚款；情节严重的，可以并处二百元以上一千元以下的罚款。
违反本条例第二十九条第二项至第八项规定，由城市绿化行政主管部门责令停止侵害、恢复原状，可以并处二百元以上一千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_49cd2bc0ffd3_40 := inBand 5000 20000
theorem rule_49cd2bc0ffd3_40 (fen : Nat) :
    check_49cd2bc0ffd3_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_49cd2bc0ffd3_40 4999, check_49cd2bc0ffd3_40 5000, check_49cd2bc0ffd3_40 20000, check_49cd2bc0ffd3_40 20001) =
    (false, true, true, false) := by decide

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文
第三十条　本条例自2017 年1月1 日起施行。
施行日 · 「本条例自2017年1月1日起施行。」
-/
def check_ce9b5e1b2b82_30 := reached 20170101
theorem rule_ce9b5e1b2b82_30 (d : Nat) (h : check_ce9b5e1b2b82_30 d) (later : Nat) (le : d ≤ later) :
    check_ce9b5e1b2b82_30 later := reached_later h le
example : ¬ check_ce9b5e1b2b82_30 20161231 ∧ check_ce9b5e1b2b82_30 20170101 := by
  unfold check_ce9b5e1b2b82_30 reached
  decide

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文
第三十二条　违反本条例第十二条、第十三条、第十四条、第十五条、第十六条规定，未采取扬尘污染防治措施的，由县级以上人民政府城市管理部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ad7f44e6dc70_32 := inBand 2000000 10000000
theorem rule_ad7f44e6dc70_32 (fen : Nat) :
    check_ad7f44e6dc70_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ad7f44e6dc70_32 1999999, check_ad7f44e6dc70_32 2000000, check_ad7f44e6dc70_32 10000000, check_ad7f44e6dc70_32 10000001) =
    (false, true, true, false) := by decide

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文
第三十三条　违反本条例第十八条规定，未采取扬尘污染防治措施的，由县级以上人民政府环境保护主管部门或者城市管理部门按照职责责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ad7f44e6dc70_33 := inBand 2000000 10000000
theorem rule_ad7f44e6dc70_33 (fen : Nat) :
    check_ad7f44e6dc70_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ad7f44e6dc70_33 1999999, check_ad7f44e6dc70_33 2000000, check_ad7f44e6dc70_33 10000000, check_ad7f44e6dc70_33 10000001) =
    (false, true, true, false) := by decide

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文
第三十六条　违反本条例第二十二条规定，未采取扬尘污染防治措施的，由县级以上人民政府城市管理部门责令改正，处五千元以上二万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_ad7f44e6dc70_36 := inBand 500000 2000000
theorem rule_ad7f44e6dc70_36 (fen : Nat) :
    check_ad7f44e6dc70_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_ad7f44e6dc70_36 499999, check_ad7f44e6dc70_36 500000, check_ad7f44e6dc70_36 2000000, check_ad7f44e6dc70_36 2000001) =
    (false, true, true, false) := by decide

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文
第二十九条　违反本条例第十条第四项规定，携犬出户未束犬链（绳）牵引的，携犬乘坐公共交通工具、进入室内公共场所和设有禁入标志的室外公共场所的，由城市管理行政执法部门责令改正，拒不改正的，处五十元以上一百元以下罚款；未及时清理犬便、影响环境卫生的，由城市管理行政执法部门处五十元以上二百元以下罚款；饲养犬只干扰他人正常生活的，由公安机关予以警告，警告后不改正的，或者放任犬只恐吓他人的，处二百元以上五百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_1b32cbeff3d9_29 := inBand 5000 10000
theorem rule_1b32cbeff3d9_29 (fen : Nat) :
    check_1b32cbeff3d9_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_1b32cbeff3d9_29 4999, check_1b32cbeff3d9_29 5000, check_1b32cbeff3d9_29 10000, check_1b32cbeff3d9_29 10001) =
    (false, true, true, false) := by decide

/- 《滁州市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473
原文
第十条　在禁止燃放烟花爆竹的区域外，倡导下列行为：
（一）少放或者不放烟花爆竹；
（二）选用低污染的环保烟花爆竹；
（三）燃放烟花爆竹后及时清理现场残留物。
禁止行为 · 「在禁止燃放烟花爆竹的区域外，倡导下列行为：」
-/
def check_6d8230d008d2_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6d8230d008d2_10 (x1 x2 x3 : Bool) :
    check_6d8230d008d2_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6d8230d008d2_10, and_assoc]
example : (check_6d8230d008d2_10 false false false, check_6d8230d008d2_10 false false true, check_6d8230d008d2_10 true false false) =
    (false, true, true) := by decide

/- 《滁州市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473
原文
第十七条　违反本条例第四条、第五条、第六条、第七条规定燃放烟花爆竹，或者违反本条例第九条规定以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_6d8230d008d2_17 := inBand 10000 50000
theorem rule_6d8230d008d2_17 (fen : Nat) :
    check_6d8230d008d2_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_6d8230d008d2_17 9999, check_6d8230d008d2_17 10000, check_6d8230d008d2_17 50000, check_6d8230d008d2_17 50001) =
    (false, true, true, false) := by decide

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文
第二十八条　风景名胜区内禁止下列行为：
（一）攀折、钉栓树木，损坏绿地、草坪，擅自采挖花草、竹笋、树根（桩）、药材等；
（二）在景物或者设施上刻划、涂污、张贴；
（三）乱扔瓜果皮核、食品包装物和其他杂物，随地便溺；
（四）损毁、擅自移动界桩、标牌、座椅等公共设施；
（五）倾倒、抛撒建筑垃圾；
（六）猎捕野生动物；
（七）燃放烟花爆竹；
（八）向水体排放污染物；
（九）开山、采石、开矿、开荒等破坏景观、植被和地形地貌的活动；
（十）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（十一）其他破坏风景名胜资源和公共设施的行为。
禁止行为 · 「风景名胜区内禁止下列行为：」
-/
def check_a247c38206bb_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_a247c38206bb_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_a247c38206bb_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_a247c38206bb_28, and_assoc]
example : (check_a247c38206bb_28 false false false false false false false false false false false, check_a247c38206bb_28 false false false false false false false false false false true, check_a247c38206bb_28 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文
第二十九条　风景名胜区核心景区内除本条例第二十八条规定的禁止行为外，还禁止下列行为：
（一）游泳、垂钓或者破坏水生植物；
（二）携带犬类等可能威胁他人人身安全的动物；
（三）攀爬摩崖石刻，践踏或者擅自拓印碑刻；
（四）在非指定区域吸烟、焚烧香蜡纸烛；
（五）放牧牲畜；
（六）闭园后滞留。
禁止行为 · 「风景名胜区核心景区内除本条例第二十八条规定的禁止行为外，还禁止下列行为：」
-/
def check_a247c38206bb_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a247c38206bb_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a247c38206bb_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a247c38206bb_29, and_assoc]
example : (check_a247c38206bb_29 false false false false false false, check_a247c38206bb_29 false false false false false true, check_a247c38206bb_29 true false false false false false) =
    (false, true, true) := by decide

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文
第三十六条　违反本条例第二十八条规定，由风景名胜区管理机构责令改正、恢复原状或者采取其他补救措施，并按照以下规定处罚：
（一）违反第一项规定，处五十元以上二百元以下罚款；情节严重的，处二百元以上一千元以下罚款；
（二）违反第四项规定，处一百元以上五百元以下罚款；情节严重的，处五百元以上二千元以下罚款；
（三）违反第五项规定，对单位处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款；对个人处二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_a247c38206bb_36 := inBand 5000 20000
theorem rule_a247c38206bb_36 (fen : Nat) :
    check_a247c38206bb_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_a247c38206bb_36 4999, check_a247c38206bb_36 5000, check_a247c38206bb_36 20000, check_a247c38206bb_36 20001) =
    (false, true, true, false) := by decide

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文
第三十七条　违反本条例第二十九条规定，由风景名胜区管理机构责令改正，给予警告，可以并处罚款：
（一）违反第一项规定，处五十元以上二百元以下罚款；
（二）违反第四项规定，处五十元以上二百元以下罚款；
（三）违反第五项规定，处二百元以上一千元以下罚款；
（四）违反第六项规定，处一百元罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_a247c38206bb_37 := inBand 20000 100000
theorem rule_a247c38206bb_37 (fen : Nat) :
    check_a247c38206bb_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_a247c38206bb_37 19999, check_a247c38206bb_37 20000, check_a247c38206bb_37 100000, check_a247c38206bb_37 100001) =
    (false, true, true, false) := by decide

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文
第二十条　违反本条例第十六条规定，随意倾倒、抛撒、堆放或者焚烧餐厨垃圾的，由市、县（市、区）人民政府城市管理部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治。
个人擅自倾倒、抛撒、堆放或者焚烧餐厨垃圾的，由市、县（市、区）人民政府城市管理部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_c34574dd3030_20 := inBand 10000000 100000000
theorem rule_c34574dd3030_20 (fen : Nat) :
    check_c34574dd3030_20 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_c34574dd3030_20 9999999, check_c34574dd3030_20 10000000, check_c34574dd3030_20 100000000, check_c34574dd3030_20 100000001) =
    (false, true, true, false) := by decide

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文
第十九条　高标准农田主要用于粮食和油料、棉花、蔬菜等重要农产品生产，高标准农田区域内禁止下列行为：
（一）闲置、荒芜耕地；
（二）挖塘养鱼；
（三）建窑、建房、建坟；
（四）擅自挖砂、采石、采矿、取土；
（五）排放污染性废水、废气，堆放固体废弃物；
（六）侵占、损毁道路、水利、电力、监测等设施设备；
（七）擅自砍伐农田防护林和水土保持林；
（八）法律、法规禁止的其他行为。
禁止行为 · 「高标准农田主要用于粮食和油料、棉花、蔬菜等重要农产品生产，高标准农田区域内禁止下列行为：」
-/
def check_3e5cfa2a25a7_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3e5cfa2a25a7_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3e5cfa2a25a7_19 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3e5cfa2a25a7_19, and_assoc]
example : (check_3e5cfa2a25a7_19 false false false false false false false false, check_3e5cfa2a25a7_19 false false false false false false false true, check_3e5cfa2a25a7_19 true false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
