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

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文
第三十七条　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，由分组会议进行初步审议。
常务委员会会议第一次审议法规案时提出的意见，由有关专门委员会或者常务委员会工作机构进行审议或者研究，并提出修改意见。修改意见应当于常务委员会会议第一次审议后十日内送法制工作委员会。
日数余量 · 「十日内」
-/
def check_ed9f88aacf0d_37 := remaining .day 10
theorem rule_ed9f88aacf0d_37 (used : Nat) :
    (∃ r : Int, check_ed9f88aacf0d_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ed9f88aacf0d_37 .day 9, check_ed9f88aacf0d_37 .day 10, check_ed9f88aacf0d_37 .day 11, check_ed9f88aacf0d_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文
第六十条　市人民政府制定的规章，应当自公布之日起三十日内，报送市人民代表大会常务委员会备案。
报送备案的规章应当包括备案报告、规章文本和说明。
日数余量 · 「自公布之日起三十日内」
-/
def check_ed9f88aacf0d_60 := remaining .day 30
theorem rule_ed9f88aacf0d_60 (used : Nat) :
    (∃ r : Int, check_ed9f88aacf0d_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ed9f88aacf0d_60 .day 29, check_ed9f88aacf0d_60 .day 30, check_ed9f88aacf0d_60 .day 31, check_ed9f88aacf0d_60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文
第六十三条　市人民代表大会有关专门委员会、常务委员会工作机构在审查、研究中认为市人民政府制定的规章同法律、行政法规和本省、市地方性法规相抵触，或者不适当的，可以向市人民政府提出书面意见。市人民政府接到书面意见后，应当在六十日内依照法定程序自行修改或者废止，并向有关专门委员会或者常务委员会工作机构反馈；市人民政府不予修改或者废止的，由主任会议提请常务委员会会议予以撤销。
市人民代表大会常务委员会对市人民政府规章进行审查，发现可能存在不符合宪法规定、宪法原则或者宪法精神情形的，及时向全国人民代表大会常务委员会书面提出合宪性审查请求。
日数余量 · 「六十日内」
-/
def check_ed9f88aacf0d_63 := remaining .day 60
theorem rule_ed9f88aacf0d_63 (used : Nat) :
    (∃ r : Int, check_ed9f88aacf0d_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_ed9f88aacf0d_63 .day 59, check_ed9f88aacf0d_63 .day 60, check_ed9f88aacf0d_63 .day 61, check_ed9f88aacf0d_63 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文
第七十一条　市人民代表大会或者常务委员会通过的法规，应当报请省人民代表大会常务委员会批准。
常务委员会办公室应当在法规通过之日起十五日内将报请批准的书面报告、法规文本及其说明报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_ed9f88aacf0d_71 := remaining .day 15
theorem rule_ed9f88aacf0d_71 (used : Nat) :
    (∃ r : Int, check_ed9f88aacf0d_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ed9f88aacf0d_71 .day 14, check_ed9f88aacf0d_71 .day 15, check_ed9f88aacf0d_71 .day 16, check_ed9f88aacf0d_71 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文
第二十二条　公安、司法行政机关应当组织对看守所、戒毒所、监狱等场所的被监管和羁押人员进行艾滋病、性病检测。发现艾滋病病毒抗体初筛阳性的，应当在2日内将阳性标本送市疾病预防控制机构进行复核。
日数余量 · 「2日内」
-/
def check_dad72953b103_22 := remaining .day 2
theorem rule_dad72953b103_22 (used : Nat) :
    (∃ r : Int, check_dad72953b103_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_dad72953b103_22 .day 1, check_dad72953b103_22 .day 2, check_dad72953b103_22 .day 3, check_dad72953b103_22 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文
第二十五条　医疗卫生机构增设性病诊疗科目的，应当符合下列条件：
（一）具有相应的诊疗场所，包括诊室、治疗室和检验科等；
（二）具备性病诊断治疗、消毒灭菌所必需的设备、设施及药品等；
（三）具有依法取得执业资格，并经性病诊疗培训考核合格的人员；
（四）法律、法规规定的其他条件。
全部条件 · 「医疗卫生机构增设性病诊疗科目的，应当符合下列条件：」
-/
def check_dad72953b103_25 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_dad72953b103_25 (x1 x2 x3 x4 : Bool) :
    check_dad72953b103_25 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_dad72953b103_25, and_assoc]
example : (check_dad72953b103_25 true true true true, check_dad72953b103_25 true true true false, check_dad72953b103_25 false true true true) =
    (true, false, false) := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文
第三十二条　出入境检验检疫部门发现出入境人员中的艾滋病病毒感染者、性病病人，应当立即报告当地疾病预防控制机构。疾病预防控制机构应当在接到报告后2日内完成对艾滋病病毒感染者的流行病学调查工作，并提出医学处理建议。
日数余量 · 「2日内」
-/
def check_dad72953b103_32 := remaining .day 2
theorem rule_dad72953b103_32 (used : Nat) :
    (∃ r : Int, check_dad72953b103_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_dad72953b103_32 .day 1, check_dad72953b103_32 .day 2, check_dad72953b103_32 .day 3, check_dad72953b103_32 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文
第四十三条　违反本条例第十四条第二款规定，经营者未在其场所内放置安全套或者设置安全套发售设施的，由卫生计生行政部门责令限期改正，给予警告，可以并处500元以上5000元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，由原发证机关依法吊销执业许可证件。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_dad72953b103_43 := inBand 50000 500000
theorem rule_dad72953b103_43 (fen : Nat) :
    check_dad72953b103_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_dad72953b103_43 49999, check_dad72953b103_43 50000, check_dad72953b103_43 500000, check_dad72953b103_43 500001) =
    (false, true, true, false) := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文
第四十四条　违反本条例第十五条规定，经营者未查验服务人员的健康合格证明或者允许未取得健康证明的人员从事服务工作的，由卫生计生行政部门责令改正，给予警告，可以并处2000元以上5000元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，由原发证机关依法吊销执业许可证件。
罚款区间 · 「2000元以上5000元以下的罚款」
-/
def check_dad72953b103_44 := inBand 200000 500000
theorem rule_dad72953b103_44 (fen : Nat) :
    check_dad72953b103_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_dad72953b103_44 199999, check_dad72953b103_44 200000, check_dad72953b103_44 500000, check_dad72953b103_44 500001) =
    (false, true, true, false) := by decide

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文
第十一条　评审机构应当遵守下列规定：
（一）制定评审方案，下达评审通知书；
（二）自收到完整的评审资料之日起三个月内，作出评审初步结论，并听取项目主管部门、项目建设单位的意见；
（三）对招投标项目的评审，自收到相关材料后七个工作日内完成；
（四）自收到反馈意见之日起十个工作日内向财政部门提交评审报告，经财政部门批复后向项目主管部门、项目建设单位送达评审结论；
（五）按照档案管理规定，对评审资料整理归档；
（六）实行内部复审复查制度；
（七）未经财政部门批准，评审机构及其有关人员，不得以任何形式对外提供、泄露或者公开评审项目的有关情况。
工作日数余量 · 「七个工作日内」
-/
def check_e3a1147da111_11 := remaining .workday 7
theorem rule_e3a1147da111_11 (used : Nat) :
    (∃ r : Int, check_e3a1147da111_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_e3a1147da111_11 .workday 6, check_e3a1147da111_11 .workday 7, check_e3a1147da111_11 .workday 8, check_e3a1147da111_11 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文
第十九条　机动车所有人、管理人和驾驶人应当及时处理交通违法记录；登记的通讯地址、电话等联系方式发生变更的，应当在变更之日起三十日内向公安机关交通管理部门备案。
日数余量 · 「三十日内」
-/
def check_58a46af76686_19 := remaining .day 30
theorem rule_58a46af76686_19 (used : Nat) :
    (∃ r : Int, check_58a46af76686_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_58a46af76686_19 .day 29, check_58a46af76686_19 .day 30, check_58a46af76686_19 .day 31, check_58a46af76686_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文
第六十二条　有下列情形之一的，公安机关交通管理部门应当向社会提供查询服务：
（一）交通技术监控设备记录的违法行为；
（二）逾期未办理驾驶证审验、换发手续的；
（三）逾期未办理车辆安全技术检验手续的；
（四）机动车临近报废期的；
（五）其他需要告知的事项。
任一情形 · 「有下列情形之一的，公安机关交通管理部门应当向社会提供查询服务：」
-/
def check_58a46af76686_62 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_58a46af76686_62 (x1 x2 x3 x4 x5 : Bool) :
    check_58a46af76686_62 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_58a46af76686_62, and_assoc]
example : (check_58a46af76686_62 false false false false false, check_58a46af76686_62 false false false false true, check_58a46af76686_62 true false false false false) =
    (false, true, true) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文
第六十七条　非机动车驾驶人有下列行为之一的，由公安机关交通管理部门处二十元以上五十元以下罚款：
（一）进入环形路口时，未按照交通信号指示方向行驶或者未让已在环形路内的车辆先行的；
（二）驾驶残疾人机动轮椅车未随身携带本人残疾人证或者违反规定载人、载物的；
（三）推拉式人力车在城市主干路上行驶的；
（四）在夜间或者遇有雾、雨、雪、冰雹、沙尘等低能见度情况下，驾驶电动自行车、残疾人机动轮椅车未开启照明灯光的；\
（五）驾驶未注册登记的残疾人机动轮椅车上道路行驶的；
（六）超过国家规定的行驶速度的；
（七）擅自拆除非机动车限速装置的；\
（八）进入城市快速路、高架桥或者上跨式立交桥的；
（九）驾驶中以手持方式接打电话、牵引动物的。
违反前款规定，非机动车驾驶人拒绝接受罚款处罚的，公安机关交通管理部门可以扣留其非机动车。
驾驶残疾人机动轮椅车从事营运活动的，由交通运输管理部门依法处罚。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_58a46af76686_67 := inBand 2000 5000
theorem rule_58a46af76686_67 (fen : Nat) :
    check_58a46af76686_67 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_58a46af76686_67 1999, check_58a46af76686_67 2000, check_58a46af76686_67 5000, check_58a46af76686_67 5001) =
    (false, true, true, false) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文
第七十一条　违反本条例规定，替代他人记分处理道路交通违法行为并从中牟取利益的，没收违法所得，处暂扣六个月机动车驾驶证，并处一千元以上二千元以下罚款。
组织、介绍替代他人记分处理道路交通违法行为并从中牟取利益的，没收违法所得，并处二千元以上五千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_58a46af76686_71 := inBand 100000 200000
theorem rule_58a46af76686_71 (fen : Nat) :
    check_58a46af76686_71 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_58a46af76686_71 99999, check_58a46af76686_71 100000, check_58a46af76686_71 200000, check_58a46af76686_71 200001) =
    (false, true, true, false) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文
第七十七条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_58a46af76686_77 := reached 20190501
theorem rule_58a46af76686_77 (d : Nat) (h : check_58a46af76686_77 d) (later : Nat) (le : d ≤ later) :
    check_58a46af76686_77 later := reached_later h le
example : ¬ check_58a46af76686_77 20190430 ∧ check_58a46af76686_77 20190501 := by
  unfold check_58a46af76686_77 reached
  decide

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文
第二十五条　违反本条例规定，有下列行为之一的，由市、县（市、区）气象主管机构或者其他有关部门按照权限责令停止违法行为，处五万元以上十万元以下的罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任：
（一）不具备防雷装置检测资质，擅自从事相关活动的；
（二）超出防雷装置检测资质等级，从事相关活动的；
（三）防雷装置未按国家有关规定设计审核或者设计审核不合格施工的，未经竣工验收或者竣工验收不合格交付使用的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_16545f4b3045_25 := inBand 5000000 10000000
theorem rule_16545f4b3045_25 (fen : Nat) :
    check_16545f4b3045_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_16545f4b3045_25 4999999, check_16545f4b3045_25 5000000, check_16545f4b3045_25 10000000, check_16545f4b3045_25 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
