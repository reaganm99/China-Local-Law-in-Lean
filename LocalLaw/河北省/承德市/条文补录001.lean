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

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文
第四十条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_3a90b009dca9_40 := reached 20250501
theorem rule_3a90b009dca9_40 (d : Nat) (h : check_3a90b009dca9_40 d) (later : Nat) (le : d ≤ later) :
    check_3a90b009dca9_40 later := reached_later h le
example : ¬ check_3a90b009dca9_40 20250430 ∧ check_3a90b009dca9_40 20250501 := by
  unfold check_3a90b009dca9_40 reached
  decide

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文
第四十六条　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估，评估情况应当向常务委员会报告。
地方性法规规定的有关主管部门应当于制定、修改的地方性法规施行满两年之日起九十日内，向常务委员会书面报告地方性法规的施行情况。
市人民代表大会专门委员会和常务委员会有关工作机构在组织实施法律法规实施情况的执法检查中，发现地方性法规需要修改和完善的，应当提出意见和建议。
日数余量 · 「九十日内」
-/
def check_76f97ed2bf2d_46 := remaining .day 90
theorem rule_76f97ed2bf2d_46 (used : Nat) :
    (∃ r : Int, check_76f97ed2bf2d_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_76f97ed2bf2d_46 .day 89, check_76f97ed2bf2d_46 .day 90, check_76f97ed2bf2d_46 .day 91, check_76f97ed2bf2d_46 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文
第五十条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_76f97ed2bf2d_50 := reached 20260701
theorem rule_76f97ed2bf2d_50 (d : Nat) (h : check_76f97ed2bf2d_50 d) (later : Nat) (le : d ≤ later) :
    check_76f97ed2bf2d_50 later := reached_later h le
example : ¬ check_76f97ed2bf2d_50 20260630 ∧ check_76f97ed2bf2d_50 20260701 := by
  unfold check_76f97ed2bf2d_50 reached
  decide

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文
第三十一条　违反本条例第十四条规定，有下列行为之一的, 由供热行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施。拒不改正的，对个人处一万元以上二万元以下罚款，对单位处五万元以上十万元以下罚款；造成严重后果的，对个人处五万元以上十万元以下罚款，对单位处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
(一)压占供热管线或者附属设施进行建设的;
(二)损毁、占用或者擅自移动供热管线,采砂、掘土、打桩或爆破作业的;
(三)堆放、排放、倾倒有毒有害、易燃易爆等物质，利用供热管道和支架悬挂物体的;
(四)擅自接驳供热管线的;
(五)其他可能危及供热设施安全，妨碍供热设施正常使用的行为。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_8bd86154a2e1_31 := inBand 1000000 2000000
theorem rule_8bd86154a2e1_31 (fen : Nat) :
    check_8bd86154a2e1_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_8bd86154a2e1_31 999999, check_8bd86154a2e1_31 1000000, check_8bd86154a2e1_31 2000000, check_8bd86154a2e1_31 2000001) =
    (false, true, true, false) := by decide

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文
第三十二条　违反本条例规定，实施本条例第十四条第三项规定禁止性行为的，由供热行政主管部门责令限期改正,恢复原状。拒不改正的，处五千元以上一万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_8bd86154a2e1_32 := inBand 500000 1000000
theorem rule_8bd86154a2e1_32 (fen : Nat) :
    check_8bd86154a2e1_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8bd86154a2e1_32 499999, check_8bd86154a2e1_32 500000, check_8bd86154a2e1_32 1000000, check_8bd86154a2e1_32 1000001) =
    (false, true, true, false) := by decide

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文
第三十四条　违反本条例规定，供热单位有下列行为之一的，由供热主管部门责令限期改正；逾期不改正的，按下列规定予以罚款；造成损失的，依法予以赔偿：
（一）未取得供热经营许可证从事供热经营活动的，由供热主管部门责令停止违法行为，没收违法所得，并处十万元以上五十万元以下的罚款；
（二）在供热期内未经批准擅自停业停止供热的，处十万元以上五十万元以下的罚款；
（三）未设置供热设施安全警示标志的，处五百元以上一千元以下罚款;
（四）实行热费与物业费、水电费等其他费用捆绑收取，因不缴物业费、水电费等费用而拒收热费和限制用热的，对有关单位处三千元以上五千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_8bd86154a2e1_34 := inBand 50000 100000
theorem rule_8bd86154a2e1_34 (fen : Nat) :
    check_8bd86154a2e1_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_8bd86154a2e1_34 49999, check_8bd86154a2e1_34 50000, check_8bd86154a2e1_34 100000, check_8bd86154a2e1_34 100001) =
    (false, true, true, false) := by decide

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文
第三十六条　违反本条例规定，供热单位有下列行为之一的，由供热行政主管部门责令限期改正；逾期未改正或者拒不改正的，处一万元以上三万元以下罚款；给热用户造成损失的，依法承担赔偿责任：
(一)未按规定进行测温的;
(二)未按照规定及时处理用户举报和投诉的;
(三)未按照规定对供热设施实施维护、维修、改造、管理和更换的;
(四)供热期内发生突发性故障停止供热，未按规定告知热用户的;
(五)未按照本条例第二十二条、第二十三条规定退还热用户热费的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8bd86154a2e1_36 := inBand 1000000 3000000
theorem rule_8bd86154a2e1_36 (fen : Nat) :
    check_8bd86154a2e1_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8bd86154a2e1_36 999999, check_8bd86154a2e1_36 1000000, check_8bd86154a2e1_36 3000000, check_8bd86154a2e1_36 3000001) =
    (false, true, true, false) := by decide

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文
第二十七条　违反本条例第九条第二款规定，责令限期改正，逾期不改正的，对单位处二千元以上五千元以下的罚款，对个人处五百元以上一千元以下的罚款；违反第三款规定，责令其改正，并处二百元的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_08bf0beaa2b4_27 := inBand 200000 500000
theorem rule_08bf0beaa2b4_27 (fen : Nat) :
    check_08bf0beaa2b4_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_08bf0beaa2b4_27 199999, check_08bf0beaa2b4_27 200000, check_08bf0beaa2b4_27 500000, check_08bf0beaa2b4_27 500001) =
    (false, true, true, false) := by decide

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文
第二十八条　违反本条例第十条第一款规定，责令限期采取措施，逾期未采取措施的，处一千元以上三千元以下的罚款；违反第二款规定，责令限期改正，逾期不改正的，处三千元以上五千元以下的罚款，并限期改正。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_08bf0beaa2b4_28 := inBand 100000 300000
theorem rule_08bf0beaa2b4_28 (fen : Nat) :
    check_08bf0beaa2b4_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_08bf0beaa2b4_28 99999, check_08bf0beaa2b4_28 100000, check_08bf0beaa2b4_28 300000, check_08bf0beaa2b4_28 300001) =
    (false, true, true, false) := by decide

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文
第二十九条　违反本条例第十一条第一款规定，责令限期改正，逾期不改正的，处一千元以上三千元以下的罚款；违反第二款规定，处二千元以上五千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_08bf0beaa2b4_29 := inBand 100000 300000
theorem rule_08bf0beaa2b4_29 (fen : Nat) :
    check_08bf0beaa2b4_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_08bf0beaa2b4_29 99999, check_08bf0beaa2b4_29 100000, check_08bf0beaa2b4_29 300000, check_08bf0beaa2b4_29 300001) =
    (false, true, true, false) := by decide

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文
第三十条　违反本条例第十二条规定，未按规定敷设地下管线的，责令限期改正，处一万元以上三万元以下罚款；擅自新建架空管线设施的，责令拆除，并处一千元以上三千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_08bf0beaa2b4_30 := inBand 1000000 3000000
theorem rule_08bf0beaa2b4_30 (fen : Nat) :
    check_08bf0beaa2b4_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_08bf0beaa2b4_30 999999, check_08bf0beaa2b4_30 1000000, check_08bf0beaa2b4_30 3000000, check_08bf0beaa2b4_30 3000001) =
    (false, true, true, false) := by decide

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文
第三十四条　违反本条例第十九条第一款规定，责令限期改正，并处三万元以上五万元以下的罚款；违反第二款规定，责令限期修复或者更新，逾期未修复或者更新的，处二千元以上五千元以下的罚款；占用、损毁各类环境卫生设施的，责令恢复原状或者赔偿损失，并处一千元以上二千元以下的罚款；停用、改建、迁移、拆除各类环境卫生设施或者改变其用途的，责令恢复原状或者赔偿损失，并处五千元以上一万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_08bf0beaa2b4_34 := inBand 3000000 5000000
theorem rule_08bf0beaa2b4_34 (fen : Nat) :
    check_08bf0beaa2b4_34 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_08bf0beaa2b4_34 2999999, check_08bf0beaa2b4_34 3000000, check_08bf0beaa2b4_34 5000000, check_08bf0beaa2b4_34 5000001) =
    (false, true, true, false) := by decide

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文
第三十七条　违反本条例第二十二条第一款规定，未及时清运的，予以警告，责令改正，不足一吨处二百元罚款;超过一吨处每吨二百元以上五百元以下的罚款；违反第二款规定造成化粪池、储粪池外溢的，责令立即清理，处二千元以上五千元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_08bf0beaa2b4_37 := inBand 20000 50000
theorem rule_08bf0beaa2b4_37 (fen : Nat) :
    check_08bf0beaa2b4_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_08bf0beaa2b4_37 19999, check_08bf0beaa2b4_37 20000, check_08bf0beaa2b4_37 50000, check_08bf0beaa2b4_37 50001) =
    (false, true, true, false) := by decide

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文
第三十八条　违反本条例第二十三条规定，责令限期整改，并处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_08bf0beaa2b4_38 := inBand 200000 500000
theorem rule_08bf0beaa2b4_38 (fen : Nat) :
    check_08bf0beaa2b4_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_08bf0beaa2b4_38 199999, check_08bf0beaa2b4_38 200000, check_08bf0beaa2b4_38 500000, check_08bf0beaa2b4_38 500001) =
    (false, true, true, false) := by decide

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文
第三十九条　违反本条例第二十四条第一款规定，未经批准擅自养犬，由其行政主管部门进行处置，对个人处五百元以上一千元以下的罚款，对单位处二千元以上五千元以下的罚款；违规饲养大型犬、烈性犬和其他具有攻击性犬只的，没收其犬只，并对个人处一千元以上三千元以下的罚款，对单位处五千元以上一万元以下的罚款。违反第二款规定，责令改正，并处二百元的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_08bf0beaa2b4_39 := inBand 50000 100000
theorem rule_08bf0beaa2b4_39 (fen : Nat) :
    check_08bf0beaa2b4_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_08bf0beaa2b4_39 49999, check_08bf0beaa2b4_39 50000, check_08bf0beaa2b4_39 100000, check_08bf0beaa2b4_39 100001) =
    (false, true, true, false) := by decide

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文
第四十二条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_08bf0beaa2b4_42 := reached 20190701
theorem rule_08bf0beaa2b4_42 (d : Nat) (h : check_08bf0beaa2b4_42 d) (later : Nat) (le : d ≤ later) :
    check_08bf0beaa2b4_42 later := reached_later h le
example : ¬ check_08bf0beaa2b4_42 20190630 ∧ check_08bf0beaa2b4_42 20190701 := by
  unfold check_08bf0beaa2b4_42 reached
  decide

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文
第十一条　业主委员会是业主大会的执行机构,执行业主大会的决定事项。业主委员会应当监督、支持、协调、配合物业服务人做好物业管理工作,尊重和维护全体业主的利益,接受业主大会以及业主的监督。
业主委员会任期内拒不履行或者无法正常履行职责,或者逾期未完成换届选举的,由物业所在地的街道办事处、乡镇人民政府指导业主大会召开临时会议,重新选举业主委员会。不具备条件成立业主委员会的,在新一届业主委员会产生之前,可在街道办事处、乡镇人民政府的指导监督下,依托社区居民委员会实行自治管理。
业主委员会自选举产生之日起三十日内,应当向物业所在地的街道办事处、乡镇人民政府备案。
业主委员会任期内,备案内容发生变更的,业主委员会应当自变更之日起三十日内将变更内容书面报告备案部门。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_cde8c0d8a177_11 := remaining .day 30
theorem rule_cde8c0d8a177_11 (used : Nat) :
    (∃ r : Int, check_cde8c0d8a177_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cde8c0d8a177_11 .day 29, check_cde8c0d8a177_11 .day 30, check_cde8c0d8a177_11 .day 31, check_cde8c0d8a177_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文
第四十四条　违反本条例规定，物业服务人未按照规定公示有关信息的，由物业所在地的县（市、区）人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_cde8c0d8a177_44 := inBand 100000 500000
theorem rule_cde8c0d8a177_44 (fen : Nat) :
    check_cde8c0d8a177_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cde8c0d8a177_44 99999, check_cde8c0d8a177_44 100000, check_cde8c0d8a177_44 500000, check_cde8c0d8a177_44 500001) =
    (false, true, true, false) := by decide

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文
第四十六条　违反本条例第十九条规定，物业服务人未按规定将物业服务合同报物业所在地的县（市、区）人民政府住房和城乡建设主管部门备案的，由物业所在地的县（市、区）人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，将违法行为记入信用档案，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_cde8c0d8a177_46 := inBand 500000 1000000
theorem rule_cde8c0d8a177_46 (fen : Nat) :
    check_cde8c0d8a177_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_cde8c0d8a177_46 499999, check_cde8c0d8a177_46 500000, check_cde8c0d8a177_46 1000000, check_cde8c0d8a177_46 1000001) =
    (false, true, true, false) := by decide

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文
第四十七条　违反本条例第二十条规定，未履行承接查验义务、拒不移交相关资料的，由物业所在地的县（市、区）人民政府住房和城乡建设主管部门责令限期改正；逾期仍不移交有关资料的，对建设单位、物业服务企业予以通报，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_cde8c0d8a177_47 := inBand 1000000 10000000
theorem rule_cde8c0d8a177_47 (fen : Nat) :
    check_cde8c0d8a177_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cde8c0d8a177_47 999999, check_cde8c0d8a177_47 1000000, check_cde8c0d8a177_47 10000000, check_cde8c0d8a177_47 10000001) =
    (false, true, true, false) := by decide

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文
第四十八条　违反本条例第三十一条规定，建设单位、物业服务人有下列行为之一的，由物业所在地的县（市、区）人民政府住房和城乡建设主管部门责令限期改正，给予警告，个人有下列行为之一的，处一千元以上一万元以下的罚款；单位有下列行为之一的，处五万元以上二十万元以下罚款，所得收益用于物业管理区域内的公益事项使用：
（一）擅自改变规划建设的公共建筑和共用设施用途；
（二）擅自占用、挖掘物业管理区域内的道路、场地等共有部位，损害业主共同利益的；
（三）擅自利用物业共用部位、共用设施设备进行经营的。
任一情形 · 「单位有下列行为之一的，处五万元以上二十万元以下罚款，所得收益用于物业管理区域内的公益事项使用：」
-/
def check_cde8c0d8a177_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cde8c0d8a177_48 (x1 x2 x3 : Bool) :
    check_cde8c0d8a177_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cde8c0d8a177_48, and_assoc]
example : (check_cde8c0d8a177_48 false false false, check_cde8c0d8a177_48 false false true, check_cde8c0d8a177_48 true false false) =
    (false, true, true) := by decide

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文
第四十九条　违反本条例第三十二条第一款第一项规定，擅自变动房屋建筑主体和承重结构的，由物业所在地的县（市、区）人民政府住房和城乡建设主管部门责令限期改正，并处五万元以上十万元以下罚款。
违反本条例第三十二条第一款第二项规定，擅自搭建建筑物、构筑物，由县级以上地方人民政府城乡规划主管部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
违反本条例第三十二条第一款第三项规定，擅自改变建筑物及其附属设施用途的，由物业所在地的县（市、区）人民政府城市管理部门责令限期改正；逾期不改正的，对个人处二千元以上一万元以下罚款，对单位处一万元以上十万元以下罚款。
违反本条例第三十二条第一款第四、五、六、七、八、九、十、十一项内容的依据有关法律法规进行处罚，业主、物业使用人对造成其财产损失、人身伤害的，可以向人民法院提起诉讼。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_cde8c0d8a177_49 := inBand 5000000 10000000
theorem rule_cde8c0d8a177_49 (fen : Nat) :
    check_cde8c0d8a177_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_cde8c0d8a177_49 4999999, check_cde8c0d8a177_49 5000000, check_cde8c0d8a177_49 10000000, check_cde8c0d8a177_49 10000001) =
    (false, true, true, false) := by decide

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文
第五十条　违反本条例第三十四条第一款规定，未首先满足业主的使用将物业管理区域内的车位、车库出售给业主以外其他人的，由县（市、区）人民政府住房和城乡建设主管部门责令限期改正，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_cde8c0d8a177_50 := inBand 5000000 10000000
theorem rule_cde8c0d8a177_50 (fen : Nat) :
    check_cde8c0d8a177_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_cde8c0d8a177_50 4999999, check_cde8c0d8a177_50 5000000, check_cde8c0d8a177_50 10000000, check_cde8c0d8a177_50 10000001) =
    (false, true, true, false) := by decide

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文
第五十三条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_cde8c0d8a177_53 := reached 20220901
theorem rule_cde8c0d8a177_53 (d : Nat) (h : check_cde8c0d8a177_53 d) (later : Nat) (le : d ≤ later) :
    check_cde8c0d8a177_53 later := reached_later h le
example : ¬ check_cde8c0d8a177_53 20220831 ∧ check_cde8c0d8a177_53 20220901 := by
  unfold check_cde8c0d8a177_53 reached
  decide

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文
第四十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_c6a337a87b6d_41 := reached 20250101
theorem rule_c6a337a87b6d_41 (d : Nat) (h : check_c6a337a87b6d_41 d) (later : Nat) (le : d ≤ later) :
    check_c6a337a87b6d_41 later := reached_later h le
example : ¬ check_c6a337a87b6d_41 20241231 ∧ check_c6a337a87b6d_41 20250101 := by
  unfold check_c6a337a87b6d_41 reached
  decide

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文
第二十五条　违反本条例第六条规定，未按要求执行生产调控管理措施的排污单位，由生态环境主管部门责令限期改正，并处五万元以上二十万元以下罚款；情节较重的，并处二十万元以上五十万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_6aecc2db863b_25 := inBand 5000000 20000000
theorem rule_6aecc2db863b_25 (fen : Nat) :
    check_6aecc2db863b_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6aecc2db863b_25 4999999, check_6aecc2db863b_25 5000000, check_6aecc2db863b_25 20000000, check_6aecc2db863b_25 20000001) =
    (false, true, true, false) := by decide

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文
第二十六条　违反本条例第九条规定，未按照规定设置监测点位或者采样监测平台的，由生态环境主管部门或者其他监督管理部门责令限期改正；逾期不改正的，处一万元以上二万元以下罚款；情节较重的，处二万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_6aecc2db863b_26 := inBand 1000000 2000000
theorem rule_6aecc2db863b_26 (fen : Nat) :
    check_6aecc2db863b_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_6aecc2db863b_26 999999, check_6aecc2db863b_26 1000000, check_6aecc2db863b_26 2000000, check_6aecc2db863b_26 2000001) =
    (false, true, true, false) := by decide

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文
第二十八条　违反本条例第十五条规定，在当地人民政府划定的禁止区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理综合行政执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上一千五百元以下罚款；情节较重的，并处一千五百元以上五千元以下罚款；情节严重的，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_6aecc2db863b_28 := inBand 500000 2000000
theorem rule_6aecc2db863b_28 (fen : Nat) :
    check_6aecc2db863b_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6aecc2db863b_28 499999, check_6aecc2db863b_28 500000, check_6aecc2db863b_28 2000000, check_6aecc2db863b_28 2000001) =
    (false, true, true, false) := by decide

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文
第二十九条　违反本条例第十六条规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施，超过排放标准排放油烟的，由城市管理综合行政执法部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_6aecc2db863b_29 := inBand 500000 5000000
theorem rule_6aecc2db863b_29 (fen : Nat) :
    check_6aecc2db863b_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6aecc2db863b_29 499999, check_6aecc2db863b_29 500000, check_6aecc2db863b_29 5000000, check_6aecc2db863b_29 5000001) =
    (false, true, true, false) := by decide

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文
第三十条　违反本条例第十七条第一款规定，由城市管理综合行政执法部门或者乡（镇）人民政府、街道办事处责令改正，对单位处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款；对个人处五百元以上二千元以下罚款。
违反本条例第十七条第二款规定，露天焚烧秸秆、落叶、枯草等产生烟尘污染物质的，由乡（镇）人民政府、街道办事处责令改正，并可以处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_6aecc2db863b_30 := inBand 1000000 3000000
theorem rule_6aecc2db863b_30 (fen : Nat) :
    check_6aecc2db863b_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6aecc2db863b_30 999999, check_6aecc2db863b_30 1000000, check_6aecc2db863b_30 3000000, check_6aecc2db863b_30 3000001) =
    (false, true, true, false) := by decide

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文
第三十一条　违反本条例第二十二条第一款规定，使用排放不合格的非道路移动机械的，由生态环境等主管部门按照职责责令改正，处五千元罚款。
违反本条例第二十二条第二款规定，非道路移动机械所有人在编码登记中弄虚作假、未按照规定悬挂、粘贴或者喷涂环保登记号码的，由生态环境主管部门责令改正，处二千元以上五千元以下罚款。
违反本条例第二十二条第三款规定，使用未进行编码登记非道路移动机械的，由生态环境主管部门对非道路移动机械所有人责令改正，处二千元罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_6aecc2db863b_31 := inBand 200000 500000
theorem rule_6aecc2db863b_31 (fen : Nat) :
    check_6aecc2db863b_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_6aecc2db863b_31 199999, check_6aecc2db863b_31 200000, check_6aecc2db863b_31 500000, check_6aecc2db863b_31 500001) =
    (false, true, true, false) := by decide

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文
第三十二条　违反本条例第二十三条规定，运输渣土、砂石、垃圾等易产生扬尘污染、洒落物料的车辆，未采取密闭或者其他措施防止物料遗撒的，在城市道路上，由城市管理综合行政执法部门责令改正，处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款；拒不改正的，不得上道路行驶。在公路上，由交通运输主管部门按照上述规定予以处罚。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_6aecc2db863b_32 := inBand 200000 500000
theorem rule_6aecc2db863b_32 (fen : Nat) :
    check_6aecc2db863b_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_6aecc2db863b_32 199999, check_6aecc2db863b_32 200000, check_6aecc2db863b_32 500000, check_6aecc2db863b_32 500001) =
    (false, true, true, false) := by decide

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文
第三十四条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_6aecc2db863b_34 := reached 20240701
theorem rule_6aecc2db863b_34 (d : Nat) (h : check_6aecc2db863b_34 d) (later : Nat) (le : d ≤ later) :
    check_6aecc2db863b_34 later := reached_later h le
example : ¬ check_6aecc2db863b_34 20240630 ∧ check_6aecc2db863b_34 20240701 := by
  unfold check_6aecc2db863b_34 reached
  decide

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文
第二十四条　违反本条例第十一条规定，未按照标准配套建设养老服务设施的，由住房和城乡建设或者负有相关职责的部门责令限期修建，并处应建面积所需费用总额的罚款。
擅自改变政府投资或者资助建设、配置的养老服务设施用途的，由民政部门责令限期改正；逾期不改正的，责令退回补贴资金和有关费用，并处五万元以上十五万元以下的罚款，情节严重的处十五万元以上三十万元以下的罚款；造成损失的，依法承担民事责任。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_20d0fb88607a_24 := inBand 5000000 15000000
theorem rule_20d0fb88607a_24 (fen : Nat) :
    check_20d0fb88607a_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_20d0fb88607a_24 4999999, check_20d0fb88607a_24 5000000, check_20d0fb88607a_24 15000000, check_20d0fb88607a_24 15000001) =
    (false, true, true, false) := by decide

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文
第二十六条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_20d0fb88607a_26 := reached 20240701
theorem rule_20d0fb88607a_26 (d : Nat) (h : check_20d0fb88607a_26 d) (later : Nat) (le : d ≤ later) :
    check_20d0fb88607a_26 later := reached_later h le
example : ¬ check_20d0fb88607a_26 20240630 ∧ check_20d0fb88607a_26 20240701 := by
  unfold check_20d0fb88607a_26 reached
  decide

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文
第二十一条　在工业遗产保护范围内，禁止下列行为：
（一）擅自移动、拆除、损坏保护标识、界桩和其他工业遗产保护设施；
（二）在工业遗产或者保护设施上涂污、刻划、张贴、攀爬；
（三）在禁止拍摄的区域或者对禁止拍照的工业遗产进行拍摄、拍照；
（四）违规采矿、采砂、采石、取土、打井、挖建沟渠池塘改变地形地貌的行为；
（五）其他有损于工业遗产保护的行为。
禁止行为 · 「在工业遗产保护范围内，禁止下列行为：」
-/
def check_0e2179c0ff4c_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0e2179c0ff4c_21 (x1 x2 x3 x4 x5 : Bool) :
    check_0e2179c0ff4c_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0e2179c0ff4c_21, and_assoc]
example : (check_0e2179c0ff4c_21 false false false false false, check_0e2179c0ff4c_21 false false false false true, check_0e2179c0ff4c_21 true false false false false) =
    (false, true, true) := by decide

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文
第三十条　违反本条例第二十一条规定，有下列情形之一的，由文物主管部门责令限期改正；逾期不改正的，由文物主管部门处二百元以上五百元以下罚款；情节严重的，处一千元以上两千元以下罚款；造成损失的，依法承担赔偿责任：
（一）擅自移动、拆除、损坏保护标识、界桩和其他工业遗产保护设施；
（二）在工业遗产或者保护设施上涂污、刻划、张贴、攀爬；
（三）在禁止拍摄的区域或者对禁止拍照的工业遗产进行拍摄、拍照；
（四）其他有损于工业遗产保护的行为。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_0e2179c0ff4c_30 := inBand 20000 50000
theorem rule_0e2179c0ff4c_30 (fen : Nat) :
    check_0e2179c0ff4c_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_0e2179c0ff4c_30 19999, check_0e2179c0ff4c_30 20000, check_0e2179c0ff4c_30 50000, check_0e2179c0ff4c_30 50001) =
    (false, true, true, false) := by decide

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文
第三十一条　违反本条例第二十一条规定，违规采矿、采砂、采石、取土、打井、挖建沟渠池塘改变地形地貌的行为的，由文物主管部门责令限期改正；情节较轻的，对单位处二万元以上五万元以下的罚款，对个人处二千元以上五千元以下的罚款；情节严重的，对单位处五万元以上十万元以下的罚款，对个人处五千元以上一万元以下的罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_0e2179c0ff4c_31 := inBand 2000000 5000000
theorem rule_0e2179c0ff4c_31 (fen : Nat) :
    check_0e2179c0ff4c_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_0e2179c0ff4c_31 1999999, check_0e2179c0ff4c_31 2000000, check_0e2179c0ff4c_31 5000000, check_0e2179c0ff4c_31 5000001) =
    (false, true, true, false) := by decide

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文
第三十五条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_0e2179c0ff4c_35 := reached 20201201
theorem rule_0e2179c0ff4c_35 (d : Nat) (h : check_0e2179c0ff4c_35 d) (later : Nat) (le : d ≤ later) :
    check_0e2179c0ff4c_35 later := reached_later h le
example : ¬ check_0e2179c0ff4c_35 20201130 ∧ check_0e2179c0ff4c_35 20201201 := by
  unfold check_0e2179c0ff4c_35 reached
  decide

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文
第十八条　冒领、私自开拆、隐匿、毁弃、倒卖或者非法检查他人快件，尚不构成犯罪的，依法给予治安管理处罚。
经营快递业务的企业有前款规定行为，或者非法扣留快件的，由邮政管理机构责令改正，没收违法所得，并处五万元以上十万元以下的罚款；情节严重的，并处十万元以上二十万元以下的罚款，并可以责令停业整顿直至吊销其快递业务经营许可证。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_ac6330a8d3fd_18 := inBand 5000000 10000000
theorem rule_ac6330a8d3fd_18 (fen : Nat) :
    check_ac6330a8d3fd_18 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ac6330a8d3fd_18 4999999, check_ac6330a8d3fd_18 5000000, check_ac6330a8d3fd_18 10000000, check_ac6330a8d3fd_18 10000001) =
    (false, true, true, false) := by decide

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文
第二十条　未取得经营许可证经营快递业务的，或者经营由邮政企业专营的信件寄递业务或者寄递国家机关公文的，由邮政管理机构责令改正，没收违法所得，并处五万元以上十万元以下的罚款；情节严重的，并处十万元以上二十万元以下的罚款；对经营快递业务的企业，还可以责令停业整顿直至吊销其快递业务经营许可证。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_ac6330a8d3fd_20 := inBand 5000000 10000000
theorem rule_ac6330a8d3fd_20 (fen : Nat) :
    check_ac6330a8d3fd_20 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ac6330a8d3fd_20 4999999, check_ac6330a8d3fd_20 5000000, check_ac6330a8d3fd_20 10000000, check_ac6330a8d3fd_20 10000001) =
    (false, true, true, false) := by decide

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文
第二十一条　经营快递业务的企业有下列行为之一的，由邮政管理机构责令改正，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，并处五万元以上十万元以下的罚款，并可以责令停业整顿直至吊销其快递业务经营许可证。
（一）未建立快递运单及电子数据管理制度；
（二）未定期销毁快递运单；
（三）出售、泄露或者非法提供快递服务过程中知悉的用户信息；
（四）发生或者可能发生用户信息泄露的情况，未立即采取补救措施，或者未向所在地邮政管理机构报告。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ac6330a8d3fd_21 := inBand 1000000 5000000
theorem rule_ac6330a8d3fd_21 (fen : Nat) :
    check_ac6330a8d3fd_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ac6330a8d3fd_21 999999, check_ac6330a8d3fd_21 1000000, check_ac6330a8d3fd_21 5000000, check_ac6330a8d3fd_21 5000001) =
    (false, true, true, false) := by decide

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文
第二十二条　经营快递业务的企业有下列情形之一的，由邮政管理机构责令改正，处一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款；涉嫌进行非法活动的，将线索移送有关部门。
（一）隐瞒、虚构寄递流程信息的；
（二）虚构快递物品的名称、数量、重量信息的；
（三）虚构快递服务费金额信息的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_ac6330a8d3fd_22 := inBand 1000000 3000000
theorem rule_ac6330a8d3fd_22 (fen : Nat) :
    check_ac6330a8d3fd_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ac6330a8d3fd_22 999999, check_ac6330a8d3fd_22 1000000, check_ac6330a8d3fd_22 3000000, check_ac6330a8d3fd_22 3000001) =
    (false, true, true, false) := by decide

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文
第二十五条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_ac6330a8d3fd_25 := reached 20250901
theorem rule_ac6330a8d3fd_25 (d : Nat) (h : check_ac6330a8d3fd_25 d) (later : Nat) (le : d ≤ later) :
    check_ac6330a8d3fd_25 later := reached_later h le
example : ¬ check_ac6330a8d3fd_25 20250831 ∧ check_ac6330a8d3fd_25 20250901 := by
  unfold check_ac6330a8d3fd_25 reached
  decide

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文
第三十三条　违反本条例第七条第（五）项规定，占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为的；占用、堵塞、封闭消防车通道，妨碍消防车通行的，对单位责令改正，处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款，经责令改正拒不改正的，强制执行，所需费用由违法行为人承担；
违反本条例第七条第（六）项规定，在绿地内搭建建筑物、构筑物、堆放杂物的，由城市管理部门责令停止违法建设，限期改正，并依据有关法律法规予以处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f63ef00251ed_33 := inBand 500000 5000000
theorem rule_f63ef00251ed_33 (fen : Nat) :
    check_f63ef00251ed_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f63ef00251ed_33 499999, check_f63ef00251ed_33 500000, check_f63ef00251ed_33 5000000, check_f63ef00251ed_33 5000001) =
    (false, true, true, false) := by decide

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文
第三十四条　违反本条例第八条第（一）项规定，随地吐痰、便溺，乱扔口香糖、果皮、纸屑、烟头等废弃物，责令改正，并处二十元以上五十元以下罚款；单位随意倾倒、抛洒、堆放或者焚烧生活垃圾的，责令改正，没收违法所得，处五万元以上五十万元以下罚款，个人随意倾倒、抛洒、堆放或者焚烧生活垃圾的，责令改正，处一百元以上五百元以下罚款；
违反本条例第八条第（二）项规定，乱发广告、传单的，责令改正；拒不改正的，处二百元以上五百元以下罚款，情节严重的，处五百元以上一千元以下罚款；
违反本条例第八条第（七）项规定，随意在城区道路抛撒、焚烧丧葬祭奠物品的，责令改正，并处警告或者六十元以上二百元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_f63ef00251ed_34 := inBand 2000 5000
theorem rule_f63ef00251ed_34 (fen : Nat) :
    check_f63ef00251ed_34 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_f63ef00251ed_34 1999, check_f63ef00251ed_34 2000, check_f63ef00251ed_34 5000, check_f63ef00251ed_34 5001) =
    (false, true, true, false) := by decide

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文
第四十条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_f63ef00251ed_40 := reached 20220101
theorem rule_f63ef00251ed_40 (d : Nat) (h : check_f63ef00251ed_40 d) (later : Nat) (le : d ≤ later) :
    check_f63ef00251ed_40 later := reached_later h le
example : ¬ check_f63ef00251ed_40 20211231 ∧ check_f63ef00251ed_40 20220101 := by
  unfold check_f63ef00251ed_40 reached
  decide

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文
第十一条　任何单位和个人不得破坏旅游资源、污染环境和破坏生态平衡，禁止在旅游景区（点）进行下列行为：
（一）采石、开矿（不含地热、矿泉水）、挖砂、建坟、取土、伐木、烧荒、捕猎、倾倒固体废弃物、排放污水和有害气体；
（二）建设污染（含噪声、辐射）、损害环境的生产设施或者建设毁坏景区景观的经营设施；
（三）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得破坏旅游资源、污染环境和破坏生态平衡，禁止在旅游景区（点）进行下列行为：」
-/
def check_6c421be4ed2c_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6c421be4ed2c_11 (x1 x2 x3 : Bool) :
    check_6c421be4ed2c_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6c421be4ed2c_11, and_assoc]
example : (check_6c421be4ed2c_11 false false false, check_6c421be4ed2c_11 false false true, check_6c421be4ed2c_11 true false false) =
    (false, true, true) := by decide

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文
第十三条　旅行社不得以不合理的低价组织旅游活动，诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣等不正当利益。
旅行社组织、接待旅游者，不得指定具体购物场所，不得安排另行付费旅游项目。经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的除外。
发生违反前两款规定情形的，旅游者有权在旅游行程结束后三十日内，要求旅行社为其办理退货并先行垫付退货货款，或者退还另行付费旅游项目的费用。
日数余量 · 「三十日内」
-/
def check_6c421be4ed2c_13 := remaining .day 30
theorem rule_6c421be4ed2c_13 (used : Nat) :
    (∃ r : Int, check_6c421be4ed2c_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6c421be4ed2c_13 .day 29, check_6c421be4ed2c_13 .day 30, check_6c421be4ed2c_13 .day 31, check_6c421be4ed2c_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文
第二十二条　旅游客运经营者应当具备法律、法规规定的资质，按照旅游运输合同提供运输服务，不得有下列行为：
（一）擅自变更运输路线、更换运输车辆；
（二）超载运行；
（三）中途甩客；
（四）搭载与旅游团队无关的人员；
（五）中途将乘客交给他人运输；
（六）法律、法规规定的其他违法行为。
禁止行为 · 「旅游客运经营者应当具备法律、法规规定的资质，按照旅游运输合同提供运输服务，不得有下列行为：」
-/
def check_6c421be4ed2c_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6c421be4ed2c_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6c421be4ed2c_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6c421be4ed2c_22, and_assoc]
example : (check_6c421be4ed2c_22 false false false false false false, check_6c421be4ed2c_22 false false false false false true, check_6c421be4ed2c_22 true false false false false false) =
    (false, true, true) := by decide

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文
第二十九条　市、县（市、区）人民政府应当健全旅游投诉举报制度，由市、县（市、区）人民政府文化和旅游主管部门建立或指定统一的旅游投诉举报受理机构，向社会公开投诉举报电话、电子邮箱。
文化和旅游主管部门接到投诉申请后，应当在5个工作日内进行审查，对不符合受理条件的旅游投诉申请，决定不予受理，并书面通知投诉人;决定受理的，以旅游投诉受理通知书的形式通知投诉人与被投诉人。
文化和旅游主管部门收到投诉申请后，对符合受理条件的，应当在30日内处理完毕并告知投诉者。特殊情况确需延期的，应当告知投诉者理由，但延长期限不得超过30日。对向有关部门转办的旅游举报投诉案件处理情况，履行跟踪、协调、督办职责。
工作日数余量 · 「5个工作日内」
-/
def check_6c421be4ed2c_29 := remaining .workday 5
theorem rule_6c421be4ed2c_29 (used : Nat) :
    (∃ r : Int, check_6c421be4ed2c_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6c421be4ed2c_29 .workday 4, check_6c421be4ed2c_29 .workday 5, check_6c421be4ed2c_29 .workday 6, check_6c421be4ed2c_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文
第三十二条　违反本条例第十三条规定,由旅游主管部门责令改正，没收违法所得，责令停业整顿，并处三万元以上三十万元以下罚款；违法所得三十万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，没收违法所得，处二千元以上二万元以下罚款，并暂扣或者吊销导游证。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_6c421be4ed2c_32 := inBand 3000000 30000000
theorem rule_6c421be4ed2c_32 (fen : Nat) :
    check_6c421be4ed2c_32 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_6c421be4ed2c_32 2999999, check_6c421be4ed2c_32 3000000, check_6c421be4ed2c_32 30000000, check_6c421be4ed2c_32 30000001) =
    (false, true, true, false) := by decide

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文
第三十三条　违反本条例第十五条规定，未经许可经营旅行社业务的，由旅游主管部门或者市场监督管理部门责令改正，没收违法所得，并处四万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得二倍以上五倍以下罚款；对有关责任人员，处一万元以上二万元以下罚款。
罚款区间 · 「四万元以上十万元以下罚款」
-/
def check_6c421be4ed2c_33 := inBand 4000000 10000000
theorem rule_6c421be4ed2c_33 (fen : Nat) :
    check_6c421be4ed2c_33 fen = true ↔ 4000000 ≤ fen ∧ fen - 4000000 ≤ 6000000 :=
  offset_iff 4000000 10000000 fen (by decide)
example : (check_6c421be4ed2c_33 3999999, check_6c421be4ed2c_33 4000000, check_6c421be4ed2c_33 10000000, check_6c421be4ed2c_33 10000001) =
    (false, true, true, false) := by decide

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文
第二十五条　任何单位和个人不得有下列行为：
（一）擅自占用公共场所和道路设置停车场；
（二）擅自损害、拆除、迁移、改动停车设施；
（三）在停车设施上涂抹、刻划、加装构筑物；
（四）未经审批在停车场内粘贴或者悬挂广告、招牌、标语等物品；
（五）擅自在停车场内、占用道路停车泊位从事影响车辆行驶和停放的经营活动；
（六）私自设置地桩、地锁等障碍物；
（七）其他危害停车设施的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_7715a93d7ca0_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7715a93d7ca0_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7715a93d7ca0_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7715a93d7ca0_25, and_assoc]
example : (check_7715a93d7ca0_25 false false false false false false false, check_7715a93d7ca0_25 false false false false false false true, check_7715a93d7ca0_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文
第二十七条　公共停车场、计时收费停车泊位的经营者应当向停车场主管部门备案，并提交下列材料：
（一）经营者基本信息及其营业执照、身份证明及其复印件；
（二）有效的场地证明；
（三）停车泊位平面示意图和数量；
（四）符合规定的停车设施、设备清单及验收合格凭证；
（五）停车计费和信息系统设置说明书、检定（检测）合格证明；
（六）停车场内部管理制度；
（七）法律法规规定的其他材料。
前款规定备案事项发生变动或者停业的，应当在变更、注销手续之日起十五日内向停车场主管部门办理相关手续，并依法向社会公告。
日数余量 · 「十五日内」
-/
def check_7715a93d7ca0_27 := remaining .day 15
theorem rule_7715a93d7ca0_27 (used : Nat) :
    (∃ r : Int, check_7715a93d7ca0_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7715a93d7ca0_27 .day 14, check_7715a93d7ca0_27 .day 15, check_7715a93d7ca0_27 .day 16, check_7715a93d7ca0_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文
第三十五条　违反本条例第十八条规定，对已经建成或者投入使用的公共停车场擅自改变用途或者停止使用的、改作他用或者缩小使用范围的，由城市管理主管部门予以警告，责令限期改正；逾期不改正的，对有违法所得的，处以违法所得一倍以上三倍以下最高不超过三万元罚款，对没有违法所得或者违法所得不能计算的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_7715a93d7ca0_35 := inBand 500000 1000000
theorem rule_7715a93d7ca0_35 (fen : Nat) :
    check_7715a93d7ca0_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_7715a93d7ca0_35 499999, check_7715a93d7ca0_35 500000, check_7715a93d7ca0_35 1000000, check_7715a93d7ca0_35 1000001) =
    (false, true, true, false) := by decide

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文
第三十六条　违反本条例第二十五条第一项、第二项规定的，由城市管理主管部门责令立即停止违法行为，限期改正，并处以五百元以上二千元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第二十五条第三项、第四项、第五项规定的，由城市管理主管部门责令限期改正，并处以三百元以上五百元以下罚款。
违反本条例第二十五条第六项规定的，由城市管理主管部门责令限期改正，并处二百元的罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7715a93d7ca0_36 := inBand 50000 200000
theorem rule_7715a93d7ca0_36 (fen : Nat) :
    check_7715a93d7ca0_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7715a93d7ca0_36 49999, check_7715a93d7ca0_36 50000, check_7715a93d7ca0_36 200000, check_7715a93d7ca0_36 200001) =
    (false, true, true, false) := by decide

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文
第四十一条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_7715a93d7ca0_41 := reached 20221101
theorem rule_7715a93d7ca0_41 (d : Nat) (h : check_7715a93d7ca0_41 d) (later : Nat) (le : d ≤ later) :
    check_7715a93d7ca0_41 later := reached_later h le
example : ¬ check_7715a93d7ca0_41 20221031 ∧ check_7715a93d7ca0_41 20221101 := by
  unfold check_7715a93d7ca0_41 reached
  decide

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文
第三十六条　违反本条例第十四条第（一）项规定,向水体排放、倾倒生活垃圾或者其他废弃物的,按照《中华人民共和国水污染防治法》有关规定处罚。
违反本条例第十四条第（二）项、第（四）项规定,随意倾倒、抛撒、堆放或者焚烧生活垃圾和擅自关闭、闲置、拆除生活垃圾处理设施、场所的,按照《中华人民共和国固体废物污染环境防治法》有关规定处罚。
违反第十四条第（三）项规定,露天焚烧秸秆、落叶等产生烟尘污染的物质的,由生态环境主管部门或者由县级以上地方人民政府确定的监督管理部门责令停止违法行为,并处五百元以上二千元以下的罚款。
违反第十四条第（五）项规定,在耕地、林地和乡村公益性墓地以外的其他地方建造坟墓的,由县级以上人民政府民政部门或有关部门责令限期改正。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_463ffca66613_36 := inBand 50000 200000
theorem rule_463ffca66613_36 (fen : Nat) :
    check_463ffca66613_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_463ffca66613_36 49999, check_463ffca66613_36 50000, check_463ffca66613_36 200000, check_463ffca66613_36 200001) =
    (false, true, true, false) := by decide

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文
第三十八条　违反本条例第二十六条规定,擅自在禁养区域建设畜禽规模养殖场的,由县级以上人民政府生态环境主管部门责令停止违法行为;拒不停止违法行为的,处三万元以上十万元以下罚款,并报县级以上人民政府责令拆除或关闭;在饮用水水源保护区建设畜禽养殖场、养殖小区的，由县级以上地方人民政府环境保护主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。排放废弃物不符合国家或者地方污染物排放标准或者总量控制指标,或者畜禽养殖废弃物未经无害化处理的,由县级以上人民政府生态环境主管部门责令限期治理,处五万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_463ffca66613_38 := inBand 3000000 10000000
theorem rule_463ffca66613_38 (fen : Nat) :
    check_463ffca66613_38 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_463ffca66613_38 2999999, check_463ffca66613_38 3000000, check_463ffca66613_38 10000000, check_463ffca66613_38 10000001) =
    (false, true, true, false) := by decide

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文
第三十九条　违反本条例第二十七条第二款规定,擅自侵占、损毁乡村农业废弃物的收集、处置等环境保护基础设施和随意丢弃农药、化肥包装物和农用薄膜等生产废弃物的,由乡镇人民政府给予警告,并责令限期改正;逾期未改正的,对单位处以二百元以上五百元以下的罚款,对个人处以二十元以上五十元以下的罚款;造成损失的,依法予以赔偿。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_463ffca66613_39 := inBand 20000 50000
theorem rule_463ffca66613_39 (fen : Nat) :
    check_463ffca66613_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_463ffca66613_39 19999, check_463ffca66613_39 20000, check_463ffca66613_39 50000, check_463ffca66613_39 50001) =
    (false, true, true, false) := by decide

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文
第四十条　违反本条例第二十八条规定,在建（构）筑物的外墙、街道和交通路口及公用设施、树木上涂写、刻划、张贴商业性宣传品的,由乡镇人民政府给予警告,并责令限期改正;逾期未改正的,对单位处二百元以上五百元以下的罚款,对个人处二十元以上五十元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_463ffca66613_40 := inBand 20000 50000
theorem rule_463ffca66613_40 (fen : Nat) :
    check_463ffca66613_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_463ffca66613_40 19999, check_463ffca66613_40 20000, check_463ffca66613_40 50000, check_463ffca66613_40 50001) =
    (false, true, true, false) := by decide

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文
第四十三条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_463ffca66613_43 := reached 20210301
theorem rule_463ffca66613_43 (d : Nat) (h : check_463ffca66613_43 d) (later : Nat) (le : d ≤ later) :
    check_463ffca66613_43 later := reached_later h le
example : ¬ check_463ffca66613_43 20210228 ∧ check_463ffca66613_43 20210301 := by
  unfold check_463ffca66613_43 reached
  decide

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文
第二十八条　有关单位有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未按规定履行监督检查职责；
（二）无正当理由，未落实整改要求和整改措施；
（三）违反本条例相关规定的其他行为。
任一情形 · 「有关单位有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_b1d9a93b99b6_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b1d9a93b99b6_28 (x1 x2 x3 : Bool) :
    check_b1d9a93b99b6_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b1d9a93b99b6_28, and_assoc]
example : (check_b1d9a93b99b6_28 false false false, check_b1d9a93b99b6_28 false false true, check_b1d9a93b99b6_28 true false false) =
    (false, true, true) := by decide

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文
第三十二条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_b1d9a93b99b6_32 := reached 20250501
theorem rule_b1d9a93b99b6_32 (d : Nat) (h : check_b1d9a93b99b6_32 d) (later : Nat) (le : d ≤ later) :
    check_b1d9a93b99b6_32 later := reached_later h le
example : ¬ check_b1d9a93b99b6_32 20250430 ∧ check_b1d9a93b99b6_32 20250501 := by
  unfold check_b1d9a93b99b6_32 reached
  decide

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文
第三十三条　违反本条例规定，有下列行为之一的，由县级以上人民政府生态环境主管部门责令改正或者责令限制生产、停产整治，并处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）工矿企业污水处理设施不完备，超标排放水污染物的；
（二）私设暗管或者采取其他规避监管的方式排放水污染物的。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_29d50d881d55_33 := inBand 20000000 100000000
theorem rule_29d50d881d55_33 (fen : Nat) :
    check_29d50d881d55_33 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_29d50d881d55_33 19999999, check_29d50d881d55_33 20000000, check_29d50d881d55_33 100000000, check_29d50d881d55_33 100000001) =
    (false, true, true, false) := by decide

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文
第三十五条　违反本条例第十二条规定，破坏草原生态的，由县级以上人民政府草原行政主管部门责令停止违法行为，限期恢复植被，并处一千元以上三千元以下的罚款；逾期未恢复植被的，由行政主管部门代履行，或者委托第三人代履行，所需费用由违法者承担。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_29d50d881d55_35 := inBand 100000 300000
theorem rule_29d50d881d55_35 (fen : Nat) :
    check_29d50d881d55_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_29d50d881d55_35 99999, check_29d50d881d55_35 100000, check_29d50d881d55_35 300000, check_29d50d881d55_35 300001) =
    (false, true, true, false) := by decide

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文
第三十八条　违反本条例第十九条第二款规定，未对禽畜粪便、废水和其他废弃物进行综合利用或者无害化处理，造成水环境污染的，由行政主管部门责令停止违法行为，采取补救措施，并对单位处一万元以上三万元以下的罚款，对个人处一千元以上三千元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_29d50d881d55_38 := inBand 1000000 3000000
theorem rule_29d50d881d55_38 (fen : Nat) :
    check_29d50d881d55_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_29d50d881d55_38 999999, check_29d50d881d55_38 1000000, check_29d50d881d55_38 3000000, check_29d50d881d55_38 3000001) =
    (false, true, true, false) := by decide

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文
第四十一条　本条例自2018年10月1日起施行。
施行日 · 「本条例自2018年10月1日起施行。」
-/
def check_29d50d881d55_41 := reached 20181001
theorem rule_29d50d881d55_41 (d : Nat) (h : check_29d50d881d55_41 d) (later : Nat) (le : d ≤ later) :
    check_29d50d881d55_41 later := reached_later h le
example : ¬ check_29d50d881d55_41 20180930 ∧ check_29d50d881d55_41 20181001 := by
  unfold check_29d50d881d55_41 reached
  decide

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文
第二十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_aab4eb1745e5_29 := reached 20240101
theorem rule_aab4eb1745e5_29 (d : Nat) (h : check_aab4eb1745e5_29 d) (later : Nat) (le : d ≤ later) :
    check_aab4eb1745e5_29 later := reached_later h le
example : ¬ check_aab4eb1745e5_29 20231231 ∧ check_aab4eb1745e5_29 20240101 := by
  unfold check_aab4eb1745e5_29 reached
  decide

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文
第三十七条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_c9bfc578c8ab_37 := reached 20240501
theorem rule_c9bfc578c8ab_37 (d : Nat) (h : check_c9bfc578c8ab_37 d) (later : Nat) (le : d ≤ later) :
    check_c9bfc578c8ab_37 later := reached_later h le
example : ¬ check_c9bfc578c8ab_37 20240430 ∧ check_c9bfc578c8ab_37 20240501 := by
  unfold check_c9bfc578c8ab_37 reached
  decide

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文
第二十七条　违反本条例第十九条第一款规定的，侵占、损毁、擅自移动用水计量设施，或者干扰用水计量的，由市、县级人民政府水行政、住房城乡建设主管部门或者流域管理机构责令停止违法行为，限期采取补救措施，处一万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_3a026e843f07_27 := inBand 1000000 10000000
theorem rule_3a026e843f07_27 (fen : Nat) :
    check_3a026e843f07_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3a026e843f07_27 999999, check_3a026e843f07_27 1000000, check_3a026e843f07_27 10000000, check_3a026e843f07_27 10000001) =
    (false, true, true, false) := by decide

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文
第二十八条　违反本条例规定，计划用水单位有下列情形之一的，由市、县级人民政府水行政主管部门责令停止违法行为，限期改正，可以处五千元以上二万元以下罚款；情节严重的，吊销取水许可证：
（一）未按规定申报年度计划用水量的；
（二）未取得用水计划擅自取用水的；
（三）虚报、瞒报、伪造、篡改用水原始记录和统计台账的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_3a026e843f07_28 := inBand 500000 2000000
theorem rule_3a026e843f07_28 (fen : Nat) :
    check_3a026e843f07_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3a026e843f07_28 499999, check_3a026e843f07_28 500000, check_3a026e843f07_28 2000000, check_3a026e843f07_28 2000001) =
    (false, true, true, false) := by decide

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文
第三十一条　本条例自2024年8月10日起施行。
施行日 · 「本条例自2024年8月10日起施行。」
-/
def check_3a026e843f07_31 := reached 20240810
theorem rule_3a026e843f07_31 (d : Nat) (h : check_3a026e843f07_31 d) (later : Nat) (le : d ≤ later) :
    check_3a026e843f07_31 later := reached_later h le
example : ¬ check_3a026e843f07_31 20240809 ∧ check_3a026e843f07_31 20240810 := by
  unfold check_3a026e843f07_31 reached
  decide

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文
第二十二条　本规定自2023年9月30日起施行。
施行日 · 「本规定自2023年9月30日起施行。」
-/
def check_ca3c3155b874_22 := reached 20230930
theorem rule_ca3c3155b874_22 (d : Nat) (h : check_ca3c3155b874_22 d) (later : Nat) (le : d ≤ later) :
    check_ca3c3155b874_22 later := reached_later h le
example : ¬ check_ca3c3155b874_22 20230929 ∧ check_ca3c3155b874_22 20230930 := by
  unfold check_ca3c3155b874_22 reached
  decide

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文
第二十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_e1996166b936_23 := reached 20260101
theorem rule_e1996166b936_23 (d : Nat) (h : check_e1996166b936_23 d) (later : Nat) (le : d ≤ later) :
    check_e1996166b936_23 later := reached_later h le
example : ¬ check_e1996166b936_23 20251231 ∧ check_e1996166b936_23 20260101 := by
  unfold check_e1996166b936_23 reached
  decide

end LocalLaw.Supplement
