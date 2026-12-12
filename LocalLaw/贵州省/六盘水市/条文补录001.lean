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

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文
第二十三条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_68ce973a0821_23 := reached 20241201
theorem rule_68ce973a0821_23 (d : Nat) (h : check_68ce973a0821_23 d) (later : Nat) (le : d ≤ later) :
    check_68ce973a0821_23 later := reached_later h le
example : ¬ check_68ce973a0821_23 20241130 ∧ check_68ce973a0821_23 20241201 := by
  unfold check_68ce973a0821_23 reached
  decide

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文
第二十一条　违反本条例第十五条规定，未按照国家有关规定将污水排入城镇排水设施的，由县级以上人民政府城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下的罚款，对个人处二万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_e150380bf383_21 := inBand 10000000 20000000
theorem rule_e150380bf383_21 (fen : Nat) :
    check_e150380bf383_21 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_e150380bf383_21 9999999, check_e150380bf383_21 10000000, check_e150380bf383_21 20000000, check_e150380bf383_21 20000001) =
    (false, true, true, false) := by decide

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文
第二十三条　违反本条例第二十条规定的，按照下列规定予以处罚：
（一）违反第三项规定的，由县级以上人民政府生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治；
（二）违反第五项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，排除障碍或者采取其他补救措施，可处五千元以上五万元以下的罚款；
（三）违反第十二项规定的，由县级以上人民政府环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；对个人处一百元以上一千元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_e150380bf383_23 := inBand 2000000 10000000
theorem rule_e150380bf383_23 (fen : Nat) :
    check_e150380bf383_23 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e150380bf383_23 1999999, check_e150380bf383_23 2000000, check_e150380bf383_23 10000000, check_e150380bf383_23 10000001) =
    (false, true, true, false) := by decide

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文
第六十条　市人民政府制定的规章，应当自公布之日起三十日内报送市人民代表大会常务委员会备案。报送备案的规章包括备案报告、规章文本和说明。
日数余量 · 「自公布之日起三十日内」
-/
def check_d653614b330a_60 := remaining .day 30
theorem rule_d653614b330a_60 (used : Nat) :
    (∃ r : Int, check_d653614b330a_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d653614b330a_60 .day 29, check_d653614b330a_60 .day 30, check_d653614b330a_60 .day 31, check_d653614b330a_60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文
第二十一条　除法律、法规另有规定外，管廊建设单位应当自管廊工程竣工验收合格后30日内，将管廊移交给管廊运营维护单位统一管理维护，并在竣工验收后90日内，向城建档案管理机构报送工程档案。
管廊建设单位应当与管廊运营维护单位办理管廊交接手续，交接过程中发现管廊工程不符合质量要求的，应当书面报告有关行政主管部门依法处理。
日数余量 · 「30日内」
-/
def check_370a73ff2613_21 := remaining .day 30
theorem rule_370a73ff2613_21 (used : Nat) :
    (∃ r : Int, check_370a73ff2613_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_370a73ff2613_21 .day 29, check_370a73ff2613_21 .day 30, check_370a73ff2613_21 .day 31, check_370a73ff2613_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文
第三十二条　工程建设单位违反本条例第二十八条第二款规定，未经批准从事可能危害管廊安全活动的，由建设行政主管部门责令停止违法行为，对实施违法行为的个人可以处以警告或者200元以上2000元以下罚款，对单位可以处以警告或者1万元以上5万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_370a73ff2613_32 := inBand 20000 200000
theorem rule_370a73ff2613_32 (fen : Nat) :
    check_370a73ff2613_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_370a73ff2613_32 19999, check_370a73ff2613_32 20000, check_370a73ff2613_32 200000, check_370a73ff2613_32 200001) =
    (false, true, true, false) := by decide

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文
第三十三条　有本条例第二十九条第一项、第二项行为的，由建设行政主管部门或者城市管理综合执法行政主管部门责令停止违法行为，恢复原状，可以处以100元以上1000元以下罚款。
有本条例第二十九条第三项至第六项行为的，由建设行政主管部门或者城市管理综合执法行政主管部门责令停止违法行为，恢复原状，对个人并处以1000元以上1万元以下罚款，对单位并处以2万元以上20万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_370a73ff2613_33 := inBand 10000 100000
theorem rule_370a73ff2613_33 (fen : Nat) :
    check_370a73ff2613_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_370a73ff2613_33 9999, check_370a73ff2613_33 10000, check_370a73ff2613_33 100000, check_370a73ff2613_33 100001) =
    (false, true, true, false) := by decide

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文
第三十四条　有关行政主管部门及其工作人员有下列情形之一的，依法给予处分：
（一）违法审批建设管廊、管线的；
（二）未履行监督职责，导致管廊建设不符合建设工程质量要求的；
（三）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「有关行政主管部门及其工作人员有下列情形之一的，依法给予处分：」
-/
def check_370a73ff2613_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_370a73ff2613_34 (x1 x2 x3 : Bool) :
    check_370a73ff2613_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_370a73ff2613_34, and_assoc]
example : (check_370a73ff2613_34 false false false, check_370a73ff2613_34 false false true, check_370a73ff2613_34 true false false) =
    (false, true, true) := by decide

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文
第三十六条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_370a73ff2613_36 := reached 20200101
theorem rule_370a73ff2613_36 (d : Nat) (h : check_370a73ff2613_36 d) (later : Nat) (le : d ≤ later) :
    check_370a73ff2613_36 later := reached_later h le
example : ¬ check_370a73ff2613_36 20191231 ∧ check_370a73ff2613_36 20200101 := by
  unfold check_370a73ff2613_36 reached
  decide

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文
第十五条　在城市山体保护范围内禁止下列行为：
（一）擅自开山采石、挖砂取土、探矿采矿；
（二）擅自毁林开荒种植农作物和经济作物；
（三）倾倒、堆放、填埋建筑渣土等废弃物；
（四）擅自移动、损毁城市山体保护标识；
（五）改变城市山体用途性质或者超出批准范围占用城市山体；
（六）未经许可进行建设；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在城市山体保护范围内禁止下列行为：」
-/
def check_32e302150251_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_32e302150251_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_32e302150251_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_32e302150251_15, and_assoc]
example : (check_32e302150251_15 false false false false false false false, check_32e302150251_15 false false false false false false true, check_32e302150251_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文
第二十一条　国家机关及其工作人员有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他责任人员依法给予处分：
（一）违法审批城市山体保护范围内建设项目的；
（二）违反本条例规定未履行城市山体修复治理职责的；
（三）未依法查处破坏城市山体行为的；
（四）其他不履行城市山体保护职责的行为。
任一情形 · 「国家机关及其工作人员有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他责任人员依法给予处分：」
-/
def check_32e302150251_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_32e302150251_21 (x1 x2 x3 x4 : Bool) :
    check_32e302150251_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_32e302150251_21, and_assoc]
example : (check_32e302150251_21 false false false false, check_32e302150251_21 false false false true, check_32e302150251_21 true false false false) =
    (false, true, true) := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文
第三十九条　违反本条例第十三条第二款规定，生活垃圾收集、运输、处理服务企业未制定本企业生活垃圾分类管理突发事件应急预案的，由县级以上人民政府环境卫生主管部门责令限期改正；逾期不改正的，处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_df16c6745c49_39 := inBand 100000 300000
theorem rule_df16c6745c49_39 (fen : Nat) :
    check_df16c6745c49_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_df16c6745c49_39 99999, check_df16c6745c49_39 100000, check_df16c6745c49_39 300000, check_df16c6745c49_39 300001) =
    (false, true, true, false) := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文
第四十条　违反本条例第二十七条规定，未在指定的地点分类投放生活垃圾的，由县级以上人民政府环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处二百元以下的罚款。随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾的，由生态环境主管部门、城镇排水主管部门、环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，由环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
依据前款规定应当受到处罚的个人，自愿参加生活垃圾分类公益服务活动的，经县级以上人民政府环境卫生主管部门核实，依法从轻、减轻或者不予行政处罚。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_df16c6745c49_40 := inBand 5000000 50000000
theorem rule_df16c6745c49_40 (fen : Nat) :
    check_df16c6745c49_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_df16c6745c49_40 4999999, check_df16c6745c49_40 5000000, check_df16c6745c49_40 50000000, check_df16c6745c49_40 50000001) =
    (false, true, true, false) := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文
第四十一条　违反本条例第二十九条第二项规定的，由县级以上人民政府环境卫生主管部门责令限期改正，逾期不改正的，处二百元以上二千元以下的罚款。
违反本条例第二十九条第四项规定的，由县级以上人民政府环境卫生主管部门责令限期改正，逾期不改正的，处三千元以上五千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_df16c6745c49_41 := inBand 20000 200000
theorem rule_df16c6745c49_41 (fen : Nat) :
    check_df16c6745c49_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_df16c6745c49_41 19999, check_df16c6745c49_41 20000, check_df16c6745c49_41 200000, check_df16c6745c49_41 200001) =
    (false, true, true, false) := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文
第四十三条　违反本条例第三十三条第一项、第三项、第四项规定的，由县级以上人民政府环境卫生主管部门责令限期改正，可处五千元以上三万元以下的罚款。
违反本条例第三十三条第五项规定的，由县级以上人民政府环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
违反本条例第三十三条第六项规定的，由县级以上人民政府环境卫生主管部门责令限期改正，处一万元以上二万元以下的罚款。
违反本条例第三十三条第七项规定的，由县级以上人民政府环境卫生主管部门责令限期改正，处一万元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_df16c6745c49_43 := inBand 500000 3000000
theorem rule_df16c6745c49_43 (fen : Nat) :
    check_df16c6745c49_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_df16c6745c49_43 499999, check_df16c6745c49_43 500000, check_df16c6745c49_43 3000000, check_df16c6745c49_43 3000001) =
    (false, true, true, false) := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文
第四十四条　违反本条例第三十七条第一项至第六项规定的，由县级以上人民政府环境卫生主管部门责令限期改正，可处三万元以上十万元以下的罚款。
违反本条例第三十七条第七项规定的，由县级以上人民政府环境卫生主管部门责令改正，没收违法所得，处十万元以上一百万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_df16c6745c49_44 := inBand 3000000 10000000
theorem rule_df16c6745c49_44 (fen : Nat) :
    check_df16c6745c49_44 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_df16c6745c49_44 2999999, check_df16c6745c49_44 3000000, check_df16c6745c49_44 10000000, check_df16c6745c49_44 10000001) =
    (false, true, true, false) := by decide

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文
第二十条　在本市使用的非道路移动机械，应当按照国家有关规定向所在地生态环境主管部门进行编码登记。新购置或者转入的非道路移动机械，应当在购置或者转入之日起三十日内完成编码登记。
生态环境主管部门按照统一编码规则对完成信息登记的非道路移动机械发放号牌。在本市使用的非道路移动机械应当按照规定悬挂号牌。
日数余量 · 「三十日内」
-/
def check_1967c8443af3_20 := remaining .day 30
theorem rule_1967c8443af3_20 (used : Nat) :
    (∃ r : Int, check_1967c8443af3_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1967c8443af3_20 .day 29, check_1967c8443af3_20 .day 30, check_1967c8443af3_20 .day 31, check_1967c8443af3_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文
第十二条　经批准的村寨规划应当在30日内由乡、镇人民政府向社会公布。
任何单位或者个人不得擅自对经批准的村寨规划进行调整或者变更。需要修改或者重新编制村寨规划的，应当按照相关法律、法规的规定进行，并向社会公布。
日数余量 · 「30日内」
-/
def check_772b33a82ed0_12 := remaining .day 30
theorem rule_772b33a82ed0_12 (used : Nat) :
    (∃ r : Int, check_772b33a82ed0_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_772b33a82ed0_12 .day 29, check_772b33a82ed0_12 .day 30, check_772b33a82ed0_12 .day 31, check_772b33a82ed0_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文
第四十六条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_772b33a82ed0_46 := reached 20190301
theorem rule_772b33a82ed0_46 (d : Nat) (h : check_772b33a82ed0_46 d) (later : Nat) (le : d ≤ later) :
    check_772b33a82ed0_46 later := reached_later h le
example : ¬ check_772b33a82ed0_46 20190228 ∧ check_772b33a82ed0_46 20190301 := by
  unfold check_772b33a82ed0_46 reached
  decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文
第十八条　在水城河河道管理范围内，禁止下列行为：
（一）违法修建建筑物、构筑物；
（二）擅自新建、改建或者扩大排污口；
（三）毒鱼、炸鱼、电鱼；
（四）弃置煤灰、渣土、垃圾、动物尸体等；
（五）种植阻水高杆植物；
（六）擅自采砂、采石、取土、爆破、打井、垦荒；
（七）其他危害河道安全、侵占河道的行为。
禁止行为 · 「在水城河河道管理范围内，禁止下列行为：」
-/
def check_39885dfe01e3_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_39885dfe01e3_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_39885dfe01e3_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_39885dfe01e3_18, and_assoc]
example : (check_39885dfe01e3_18 false false false false false false false, check_39885dfe01e3_18 false false false false false false true, check_39885dfe01e3_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文
第三十条　为防治水污染，水城河流域禁止下列行为：
（一）向水体排放油类、酸液、碱液；
（二）向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（三）在水体清洗装贮过油类、有毒有害污染物的车辆或者容器；
（四）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者在水城河最高水位线以下的滩地、岸坡堆放、贮存固体废弃物或者其他污染物；
（五）向水体排放、倾倒放射性固体废物或者含有高放射性、中放射性物质的废水；
（六）违反国家有关规定或者标准，向水体排放含热废水或者含病原体的污水；
（七）利用渗井、渗坑、裂隙或者溶洞排放、倾倒含有毒污染物的废水、含病原体的污水或者其他废弃物；
（八）利用无防渗漏措施的沟渠、坑塘等输送或者贮存含有毒有害污染物的废水、含病原体的污水或者其他废弃物；
（九）其他污染水体的行为。
禁止行为 · 「为防治水污染，水城河流域禁止下列行为：」
-/
def check_39885dfe01e3_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_39885dfe01e3_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_39885dfe01e3_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_39885dfe01e3_30, and_assoc]
example : (check_39885dfe01e3_30 false false false false false false false false false, check_39885dfe01e3_30 false false false false false false false false true, check_39885dfe01e3_30 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文
第三十七条　在滨河绿地保护与管理范围内，禁止下列行为：
（一）损坏草坪、路灯、堡坎、亭阁、雕塑、护栏、慢行步道、木栈道、垃圾桶等市政园林和环卫设施；
（二）悬挂、张贴、刻划、喷涂经营性招贴物和有碍市容的字、画；
（三）随地吐痰、便溺，乱扔果皮、烟头、纸屑等各类废弃物；
（四）采摘花果、攀折树枝、砌灶野炊、占地葬坟、烧香烧纸、摆摊设点；
（五）违规设置户外广告；
（六）机动车驶入；
（七）其他破坏滨河绿地的行为。
禁止行为 · 「在滨河绿地保护与管理范围内，禁止下列行为：」
-/
def check_39885dfe01e3_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_39885dfe01e3_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_39885dfe01e3_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_39885dfe01e3_37, and_assoc]
example : (check_39885dfe01e3_37 false false false false false false false, check_39885dfe01e3_37 false false false false false false true, check_39885dfe01e3_37 true false false false false false false) =
    (false, true, true) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文
第三十八条　违反本条例第十八条规定的，由县级以上人民政府有关行政主管部门按照下列规定予以处罚：
（一）违反第一项规定的，由水行政主管部门责令停止违法行为，限期拆除，恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法单位或者个人承担，并处一万元以上十万元以下的罚款；
（二）违反第二项规定的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治；
（三）违反第三项规定的，由渔业行政主管部门没收渔获物和违法所得，处五万元以下的罚款；
（四）违反第四项、第五项规定的，水行政主管部门除责令其停止违法行为、采取补救措施外，可视情节给予警告，处三万元以下的罚款；
（五）违反第六项规定的，由水行政主管部门或者其他有关部门，责令停止违法行为，没收违法所得，并可处五千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_39885dfe01e3_38 := inBand 1000000 10000000
theorem rule_39885dfe01e3_38 (fen : Nat) :
    check_39885dfe01e3_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_39885dfe01e3_38 999999, check_39885dfe01e3_38 1000000, check_39885dfe01e3_38 10000000, check_39885dfe01e3_38 10000001) =
    (false, true, true, false) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文
第三十九条　违反本条例第三十条第一项、第二项、第三项、第四项、第六项、第八项规定行为之一的，由县级以上人民政府生态环境主管部门责令停止违法行为，采取治理措施消除污染，处以罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）有第一项、第四项、第八项行为之一的，处十万元以上一百万元以下的罚款；
（二）有第二项行为的，处二十万元以上二百万元以下的罚款；
（三）有第三项、第六项行为之一的，处二万元以上二十万元以下的罚款。
有第五项行为的，由生态环境主管部门责令停止违法行为，限期采取治理措施消除污染，处二十万元以上二百万元以下的罚款；逾期不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_39885dfe01e3_39 := inBand 10000000 100000000
theorem rule_39885dfe01e3_39 (fen : Nat) :
    check_39885dfe01e3_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_39885dfe01e3_39 9999999, check_39885dfe01e3_39 10000000, check_39885dfe01e3_39 100000000, check_39885dfe01e3_39 100000001) =
    (false, true, true, false) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文
第四十一条　违反本条例第三十七条规定的，由县级以上人民政府城市管理行政主管部门按照下列规定予以处罚：
（一）违反第一项规定的，责令立即停止侵害，采取补救措施，并可处十元以上一千元以下的罚款；造成损失的，应当承担赔偿责任；
（二）违反第二项规定的，责令限期清除，可处一百元以上一千元以下的罚款；
（三）违反第三项规定的，责令立即清除，可处十元以上一百元以下的罚款；
（四）违反第四项规定的，责令停止违法行为，采取补救措施，并可处十元以上一千元以下的罚款；造成损失的，应当承担赔偿责任；
（五）违反第五项规定的，责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_39885dfe01e3_41 := inBand 10000 100000
theorem rule_39885dfe01e3_41 (fen : Nat) :
    check_39885dfe01e3_41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_39885dfe01e3_41 9999, check_39885dfe01e3_41 10000, check_39885dfe01e3_41 100000, check_39885dfe01e3_41 100001) =
    (false, true, true, false) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文
第四十二条　企业事业单位和其他生产经营者超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物的，县级以上人民政府生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_39885dfe01e3_42 := inBand 10000000 100000000
theorem rule_39885dfe01e3_42 (fen : Nat) :
    check_39885dfe01e3_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_39885dfe01e3_42 9999999, check_39885dfe01e3_42 10000000, check_39885dfe01e3_42 100000000, check_39885dfe01e3_42 100000001) =
    (false, true, true, false) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文
第四十三条　国家机关及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，有下列行为之一的，由本级人民政府责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）不严格执行水城河开发、利用、保护规划，擅自调整规划的；
（二）不符合行政许可条件准予行政许可的；
（三）不履行监测职责或者发布虚假监测信息的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「国家机关及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，有下列行为之一的，由本级人民政府责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_39885dfe01e3_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_39885dfe01e3_43 (x1 x2 x3 x4 : Bool) :
    check_39885dfe01e3_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_39885dfe01e3_43, and_assoc]
example : (check_39885dfe01e3_43 false false false false, check_39885dfe01e3_43 false false false true, check_39885dfe01e3_43 true false false false) =
    (false, true, true) := by decide

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文
第二十八条　违反本条例第二十二条第一款规定的，由住房和城乡建设、水务、城市管理等部门按照职责分工责令限期改正。
违反本条例第二十二条第二款规定的，由住房和城乡建设、水务、城市管理等部门按照职责分工责令停止违法行为，恢复原状，处一百元以上一千元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_e478f5c14a75_28 := inBand 10000 100000
theorem rule_e478f5c14a75_28 (fen : Nat) :
    check_e478f5c14a75_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_e478f5c14a75_28 9999, check_e478f5c14a75_28 10000, check_e478f5c14a75_28 100000, check_e478f5c14a75_28 100001) =
    (false, true, true, false) := by decide

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文
第二十九条　违反本条例第二十五条第一款规定的，由住房和城乡建设、水务、城市管理等部门按照职责分工责令改正，恢复原状或者采取其他补救措施，处五万元以上十万元以下罚款；造成严重后果的，处十万元以上三十万元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_e478f5c14a75_29 := inBand 5000000 10000000
theorem rule_e478f5c14a75_29 (fen : Nat) :
    check_e478f5c14a75_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e478f5c14a75_29 4999999, check_e478f5c14a75_29 5000000, check_e478f5c14a75_29 10000000, check_e478f5c14a75_29 10000001) =
    (false, true, true, false) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第十五条　集中式饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建增加排污量的建设项目；
（三）建设易溶性、有毒有害废弃物暂存、处置和转运性质的场所；
（四）擅自设置排污口；
（五）排放、倾倒、堆放或者贮存工业废渣、城镇垃圾和其他有可能造成水体污染的废弃物；
（六）向水体排放油类、酸液、碱液、剧毒废液或者其他有毒、有害污染物；
（七）滥伐林木；
（八）炸鱼、电鱼、毒鱼，用非法渔具捕鱼；
（九）网箱养殖、围栏养殖、投饵养殖、施肥养殖；
（十）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「集中式饮用水水源准保护区内，禁止下列行为：」
-/
def check_057b76f6d51c_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_057b76f6d51c_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_057b76f6d51c_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_057b76f6d51c_15, and_assoc]
example : (check_057b76f6d51c_15 false false false false false false false false false false false, check_057b76f6d51c_15 false false false false false false false false false false true, check_057b76f6d51c_15 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第十六条　集中式饮用水水源二级保护区内，除禁止本条例第十五条规定的行为外，还禁止下列行为：
（一）设置排污口；
（二）从事采矿、采石等活动；
（三）设置从事危险化学品或者煤炭、矿砂、水泥等装卸作业的货运码头，水上加油站；
（四）建设畜禽养殖场，敞养、放养畜禽；
（五）修建墓地；
（六）丢弃及掩埋动物尸体；
（七）经营有污染物排放的餐饮、住宿和娱乐场所；
（八）法律、法规禁止的其他行为。
禁止行为 · 「集中式饮用水水源二级保护区内，除禁止本条例第十五条规定的行为外，还禁止下列行为：」
-/
def check_057b76f6d51c_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_057b76f6d51c_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_057b76f6d51c_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_057b76f6d51c_16, and_assoc]
example : (check_057b76f6d51c_16 false false false false false false false false, check_057b76f6d51c_16 false false false false false false false true, check_057b76f6d51c_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第十七条　集中式饮用水水源一级保护区内，除禁止本条例第十五条、第十六条规定的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）家庭分散畜禽养殖、野炊、露营、旅游、水上运动、游泳、垂钓、捕捞、清洗衣物等其他可能污染水源的活动；
（三）法律、法规禁止的其他行为。
禁止行为 · 「集中式饮用水水源一级保护区内，除禁止本条例第十五条、第十六条规定的行为外，还禁止下列行为：」
-/
def check_057b76f6d51c_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_057b76f6d51c_17 (x1 x2 x3 : Bool) :
    check_057b76f6d51c_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_057b76f6d51c_17, and_assoc]
example : (check_057b76f6d51c_17 false false false, check_057b76f6d51c_17 false false true, check_057b76f6d51c_17 true false false) =
    (false, true, true) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第二十九条　司法机关在办理集中式饮用水水源保护案件过程中向有关主管部门或者单位提出司法建议或者检察建议的，有关主管部门或者单位应当在三十日内书面回复。
日数余量 · 「三十日内」
-/
def check_057b76f6d51c_29 := remaining .day 30
theorem rule_057b76f6d51c_29 (used : Nat) :
    (∃ r : Int, check_057b76f6d51c_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_057b76f6d51c_29 .day 29, check_057b76f6d51c_29 .day 30, check_057b76f6d51c_29 .day 31, check_057b76f6d51c_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第三十条　违反本条例第十四条第三款规定的，由县级以上人民政府生态环境主管部门责令停止违法行为，恢复原状；情节严重的，对个人处二千元以上五千元以下的罚款，对单位处五千元以上一万元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_057b76f6d51c_30 := inBand 200000 500000
theorem rule_057b76f6d51c_30 (fen : Nat) :
    check_057b76f6d51c_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_057b76f6d51c_30 199999, check_057b76f6d51c_30 200000, check_057b76f6d51c_30 500000, check_057b76f6d51c_30 500001) =
    (false, true, true, false) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第三十一条　违反本条例第十五条第一项至第三项规定之一的，由县级以上人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第十五条第四项规定的，由县级以上人民政府生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
违反本条例第十五条第五项规定的，由县级以上人民政府生态环境主管部门责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第十五条第六项规定的，由县级以上人民政府生态环境主管部门责令停止违法行为，采取治理措施消除污染，处以罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。向水体排放油类、酸液、碱液的，处十万元以上一百万元以下的罚款；向水体排放剧毒废液或者其他有毒、有害污染物的，处二十万元以上二百万元以下的罚款。
违反本条例第十五条第七项规定的，由县级以上人民政府林业主管部门责令限期在原地或者异地补种滥伐株数一倍以上三倍以下的树木，可处滥伐林木价值三倍以上五倍以下的罚款。
违反本条例第十五条第八项规定的，由县级以上人民政府渔业主管部门没收渔获物和违法所得，处五万元以下的罚款；情节严重的，没收渔具；情节特别严重的，可以没收渔船。
违反本条例第十五条第九项规定的，由县级以上人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。
违反本条例第十五条第十项规定的，由县级人民政府农业主管部门责令改正，对个人处一万元以下的罚款，对单位处五万元以上十万元以下的罚款。使用禁用的农药的，县级人民政府农业农村主管部门还应当没收禁用的农药。使用国家明令禁止的农药，被责令改正，拒不改正的，由农业农村主管部门依照有关法律法规的规定予以处罚，并将案件移送公安机关，由公安机关依法处理。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_057b76f6d51c_31 := inBand 50000000 100000000
theorem rule_057b76f6d51c_31 (fen : Nat) :
    check_057b76f6d51c_31 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_057b76f6d51c_31 49999999, check_057b76f6d51c_31 50000000, check_057b76f6d51c_31 100000000, check_057b76f6d51c_31 100000001) =
    (false, true, true, false) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第三十二条　违反本条例第十六条第一项规定的，由县级以上人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
违反本条例第十六条第二项规定采石的，由县级以上人民政府自然资源主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款。
违反本条例第十六条第三项、第四项规定的，由县级以上人民政府责令拆除或者关闭，并由县级以上人民政府生态环境主管部门处十万元以上五十万元以下的罚款。
违反本条例第十六条第五项、第六项规定的，由县级以上人民政府生态环境主管部门或者其他负有监督管理职责的部门责令改正，拒不改正的，处一千元以上一万元以下的罚款；情节严重的，处一万元以上十万元以下的罚款。
违反本条例第十六条第七项规定的，由县级以上人民政府生态环境主管部门责令停业，处一万元以上五万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_057b76f6d51c_32 := inBand 50000000 100000000
theorem rule_057b76f6d51c_32 (fen : Nat) :
    check_057b76f6d51c_32 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_057b76f6d51c_32 49999999, check_057b76f6d51c_32 50000000, check_057b76f6d51c_32 100000000, check_057b76f6d51c_32 100000001) =
    (false, true, true, false) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第三十三条　违反本条例第十七条第一项规定的，由县级以上人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第十七条第二项规定的，由县级以上人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。对个人可处五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_057b76f6d51c_33 := inBand 10000000 50000000
theorem rule_057b76f6d51c_33 (fen : Nat) :
    check_057b76f6d51c_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_057b76f6d51c_33 9999999, check_057b76f6d51c_33 10000000, check_057b76f6d51c_33 50000000, check_057b76f6d51c_33 50000001) =
    (false, true, true, false) := by decide

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文
第十九条　在景区内禁止下列行为：
（一）擅自采挖、移植、运输及损毁多星韭；
（二）攀折、刻划树木和采摘花卉；
（三）擅自在景区内砍伐、移植树木，捕猎野生动物，采集标本、野生药材；
（四）采挖、销售、购买景区内的石峰、石芽、石笋、石钟乳、石柱等石景；
（五）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（六）毁坏或者擅自移动边界标识、导览图、路标、安全警示标牌等设施；
（七）擅自引进、释放、丢弃外来物种；
（八）在禁火区内吸烟、燃放烟花爆竹、违规用火；
（九）在景物或者设施上刻划、涂污；
（十）在重点保护区内放养牲畜；
（十一）法律、法规规定的其他行为。
禁止行为 · 「在景区内禁止下列行为：」
-/
def check_d6174c76a2a0_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_d6174c76a2a0_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_d6174c76a2a0_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_d6174c76a2a0_19, and_assoc]
example : (check_d6174c76a2a0_19 false false false false false false false false false false false, check_d6174c76a2a0_19 false false false false false false false false false false true, check_d6174c76a2a0_19 true false false false false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
