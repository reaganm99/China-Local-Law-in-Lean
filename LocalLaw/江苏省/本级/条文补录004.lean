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

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文
第四十一条　用人单位的主要负责人或者职业健康管理人员未按照国家规定接受培训的，由卫生健康部门责令用人单位限期改正，给予警告，可以并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c8722aaca1a0_41 := inBand 500000 2000000
theorem rule_c8722aaca1a0_41 (fen : Nat) :
    check_c8722aaca1a0_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c8722aaca1a0_41 499999, check_c8722aaca1a0_41 500000, check_c8722aaca1a0_41 2000000, check_c8722aaca1a0_41 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文
第四十三条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_c8722aaca1a0_43 := reached 20240501
theorem rule_c8722aaca1a0_43 (d : Nat) (h : check_c8722aaca1a0_43 d) (later : Nat) (le : d ≤ later) :
    check_c8722aaca1a0_43 later := reached_later h le
example : ¬ check_c8722aaca1a0_43 20240430 ∧ check_c8722aaca1a0_43 20240501 := by
  unfold check_c8722aaca1a0_43 reached
  decide

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文
第三十五条　违反本条例第十六条、第十七条规定，未对有关医疗、卫生器材及用品进行消毒和处理的，由县级以上卫生行政部门责令限期改正，可以处五千元以上二万元以下的罚款，对主管人员和直接责任人员由其所在单位或者上级机关给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_bad29c58b597_35 := inBand 500000 2000000
theorem rule_bad29c58b597_35 (fen : Nat) :
    check_bad29c58b597_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_bad29c58b597_35 499999, check_bad29c58b597_35 500000, check_bad29c58b597_35 2000000, check_bad29c58b597_35 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文
第十条　县级以上地方人民政府水行政主管部门对直接取用地下水、地表水和使用城市公共供水水量较大的单位，实行计划用水管理。对直接取用地下水、地表水的用水单位，用水计划由县级以上地方人民政府水行政主管部门或者相应流域管理机构制定；对使用城市公共供水的用水单位，用水计划由县级以上地方人民政府水行政主管部门会同城市供水主管部门制定。用水计划应当根据本行政区域年度用水计划、行业用水定额和单位用水需求确定。
计划用水户因建设、生产、经营等需要调整用水计划的，应当向县级以上地方人民政府水行政主管部门提出书面申请，水行政主管部门应当在收到申请之日起十个工作日内予以书面答复。
县级以上地方人民政府水行政主管部门以及有关部门应当以用水计划为依据，对计划用水户用水进行考核。
工作日数余量 · 「十个工作日内」
-/
def check_9398348b5efe_10 := remaining .workday 10
theorem rule_9398348b5efe_10 (used : Nat) :
    (∃ r : Int, check_9398348b5efe_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9398348b5efe_10 .workday 9, check_9398348b5efe_10 .workday 10, check_9398348b5efe_10 .workday 11, check_9398348b5efe_10 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文
第三十八条　县级以上地方人民政府水行政主管部门应当建立节约用水奖励制度，对有下列情形之一的单位和个人，予以表彰或者奖励：
（一）计划用水户在节约用水、减少水资源消耗方面取得显著成效的；
（二）公共供水企业供水损耗明显低于国家标准的；
（三）在非常规水源利用工作中做出显著成绩的；
（四）研究推广节约用水技术、工艺、设备、产品等有突出贡献的；
（五）在节约用水宣传教育工作中表现突出的；
（六）对严重浪费水的行为予以举报，经查证属实的。
任一情形 · 「县级以上地方人民政府水行政主管部门应当建立节约用水奖励制度，对有下列情形之一的单位和个人，予以表彰或者奖励：」
-/
def check_9398348b5efe_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9398348b5efe_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9398348b5efe_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9398348b5efe_38, and_assoc]
example : (check_9398348b5efe_38 false false false false false false, check_9398348b5efe_38 false false false false false true, check_9398348b5efe_38 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文
第三十九条　违反本条例第十三条第二款、第三款规定，计划用水户未按照规定开展水平衡测试、接受用水审计或者未对存在问题进行整改的，由水行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_9398348b5efe_39 := inBand 1000000 3000000
theorem rule_9398348b5efe_39 (fen : Nat) :
    check_9398348b5efe_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9398348b5efe_39 999999, check_9398348b5efe_39 1000000, check_9398348b5efe_39 3000000, check_9398348b5efe_39 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文
第四十条　违反本条例第十四条第二款规定，计划用水户的用水计量设施不符合水资源远程监控要求或者未与水行政主管部门的水资源管理信息系统联网运行的，由水行政主管部门责令限期改正，处五千元以上一万元以下罚款；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_9398348b5efe_40 := inBand 500000 1000000
theorem rule_9398348b5efe_40 (fen : Nat) :
    check_9398348b5efe_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_9398348b5efe_40 499999, check_9398348b5efe_40 500000, check_9398348b5efe_40 1000000, check_9398348b5efe_40 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文
第四十一条　违反本条例第二十一条、第二十二条规定，企业未循环利用或者回收利用间接冷却水、冷凝水，或者未重复利用尾水的，由水行政主管部门责令限期改正，可以处五万元以下的罚款；拒不改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_9398348b5efe_41 := inBand 5000000 10000000
theorem rule_9398348b5efe_41 (fen : Nat) :
    check_9398348b5efe_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9398348b5efe_41 4999999, check_9398348b5efe_41 5000000, check_9398348b5efe_41 10000000, check_9398348b5efe_41 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文
第四十三条　违反本条例第二十六条第一款规定，特种用水行业经营者未采用低耗水、循环用水等节水技术、设备或者设施的，由水行政主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_9398348b5efe_43 := inBand 500000 2000000
theorem rule_9398348b5efe_43 (fen : Nat) :
    check_9398348b5efe_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_9398348b5efe_43 499999, check_9398348b5efe_43 500000, check_9398348b5efe_43 2000000, check_9398348b5efe_43 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文
第三十九条　用能单位和个人应当依法履行节能义务，不得有下列行为：
（一）生产、进口、销售或者转让国家明令淘汰或者不符合强制性能源效率标准的用能产品、设备；
（二）使用国家明令淘汰的用能设备、生产工艺；
（三）超过单位产品能耗限额用能；
（四）无偿提供和使用企业生产的电、煤气、天然气、煤、热力等能源或者实行包费制。
禁止行为 · 「用能单位和个人应当依法履行节能义务，不得有下列行为：」
-/
def check_aab5993d91c1_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_aab5993d91c1_39 (x1 x2 x3 x4 : Bool) :
    check_aab5993d91c1_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_aab5993d91c1_39, and_assoc]
example : (check_aab5993d91c1_39 false false false false, check_aab5993d91c1_39 false false false true, check_aab5993d91c1_39 true false false false) =
    (false, true, true) := by decide

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文
第五十二条　违反本条例第四十三条第三款规定，节能服务机构提供虚假的数据和分析报告的，由节能主管部门责令改正，没收违法所得，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_aab5993d91c1_52 := inBand 5000000 10000000
theorem rule_aab5993d91c1_52 (fen : Nat) :
    check_aab5993d91c1_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_aab5993d91c1_52 4999999, check_aab5993d91c1_52 5000000, check_aab5993d91c1_52 10000000, check_aab5993d91c1_52 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文
第十八条　行业协会不得有下列行为：
（一）通过制定行业规则或者其他方式垄断市场，妨碍公平竞争，损害非协会会员的合法权益或者社会公共利益；
（二）限制会员开展正当的经营活动或者参与其他社会活动；
（三）在会员之间实施歧视性待遇；
（四）强制或者变相强制他人入会；
（五）从事营利性经营活动；
（六）违反法律、法规和章程的规定向会员收费或者摊派；
（七）法律、法规禁止的其他行为。
禁止行为 · 「行业协会不得有下列行为：」
-/
def check_13a0435d95ff_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_13a0435d95ff_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_13a0435d95ff_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_13a0435d95ff_18, and_assoc]
example : (check_13a0435d95ff_18 false false false false false false false, check_13a0435d95ff_18 false false false false false false true, check_13a0435d95ff_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第三十条　行政机关工作人员在执行职务时，有下列情形之一的，应当自行回避：
（一）是行政行为的当事人或者当事人近亲属的；
（二）本人或者其近亲属与行政行为有利害关系的；
（三）与行政行为当事人有其他关系，可能影响行政机关公正处理的。
任一情形 · 「行政机关工作人员在执行职务时，有下列情形之一的，应当自行回避：」
-/
def check_9058c6e11002_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9058c6e11002_30 (x1 x2 x3 : Bool) :
    check_9058c6e11002_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9058c6e11002_30, and_assoc]
example : (check_9058c6e11002_30 false false false, check_9058c6e11002_30 false false true, check_9058c6e11002_30 true false false) =
    (false, true, true) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第三十八条　有下列情形之一，行政机关在作出行政决定前，应当举行听证：
（一）法律、法规、规章规定应当举行听证的；
（二）行政机关依法告知听证权利后，当事人、利害关系人申请听证的；
（三）行政机关认为有必要举行听证的其他情形。
任一情形 · 「有下列情形之一，行政机关在作出行政决定前，应当举行听证：」
-/
def check_9058c6e11002_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9058c6e11002_38 (x1 x2 x3 : Bool) :
    check_9058c6e11002_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9058c6e11002_38, and_assoc]
example : (check_9058c6e11002_38 false false false, check_9058c6e11002_38 false false true, check_9058c6e11002_38 true false false) =
    (false, true, true) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第五十三条　当事人因不可抗拒的事由或者其他正当理由耽误期限的，在障碍消除后的十日内，可以申请顺延期限，行政机关应当准许。
日数余量 · 「十日内」
-/
def check_9058c6e11002_53 := remaining .day 10
theorem rule_9058c6e11002_53 (used : Nat) :
    (∃ r : Int, check_9058c6e11002_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9058c6e11002_53 .day 9, check_9058c6e11002_53 .day 10, check_9058c6e11002_53 .day 11, check_9058c6e11002_53 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第一百四十三条　被申请人应当自收到申请书副本或者申请笔录复印件之日起十日内，向行政机关提交书面答复以及相关证据材料。
行政机关应当在收到被申请人提交的书面答复之日起五日内，将书面答复副本发送申请人。
申请人、被申请人可以到行政机关查阅、复制、摘抄案卷材料。
日数余量 · 「自收到申请书副本或者申请笔录复印件之日起十日内」
-/
def check_9058c6e11002_143 := remaining .day 10
theorem rule_9058c6e11002_143 (used : Nat) :
    (∃ r : Int, check_9058c6e11002_143 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9058c6e11002_143 .day 9, check_9058c6e11002_143 .day 10, check_9058c6e11002_143 .day 11, check_9058c6e11002_143 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第一百五十一条　行政机关接到公民、法人或者其他组织的投诉举报，属于本行政机关职责范围的，应当予以受理并及时协调解决，不得推诿、搪塞。能够当场协调解决的，应当当场协调解决。不能当场协调解决的，应当自受理之日起六十日内办结；情况复杂的，经本行政机关负责人批准，可以适当延长办理期限，但延长期限不得超过三十日，并告知投诉举报人延期理由。法律、法规对办理期限另有规定的，从其规定。
投诉举报属于信访事项、涉嫌违纪违法等情形的，按照有关规定予以处理。
日数余量 · 「自受理之日起六十日内」
-/
def check_9058c6e11002_151 := remaining .day 60
theorem rule_9058c6e11002_151 (used : Nat) :
    (∃ r : Int, check_9058c6e11002_151 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_9058c6e11002_151 .day 59, check_9058c6e11002_151 .day 60, check_9058c6e11002_151 .day 61, check_9058c6e11002_151 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第一百五十九条　公民、法人或者其他组织的意见和建议有下列情形之一的，不予处理：
（一）无具体内容的；
（二）同一事由已经予以适当处理并明确答复，再次提出的；
（三）内容与受理机关无关的；
（四）其他不予处理的情形。
任一情形 · 「公民、法人或者其他组织的意见和建议有下列情形之一的，不予处理：」
-/
def check_9058c6e11002_159 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9058c6e11002_159 (x1 x2 x3 x4 : Bool) :
    check_9058c6e11002_159 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9058c6e11002_159, and_assoc]
example : (check_9058c6e11002_159 false false false false, check_9058c6e11002_159 false false false true, check_9058c6e11002_159 true false false false) =
    (false, true, true) := by decide

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文
第二十条　财政部门、有关部门履行财会监督职责时，可以依法采取下列措施：
（一）调取、查阅、复制与监督事项有关的预算编制、执行、调整和决算资料，会计凭证、会计账簿、财务会计报告、审计报告、鉴证报告、账户信息、电子信息管理系统数据和其他有关资料；
（二）核实与监督事项有关的现金、有价证券、实物等资产，核查与监督事项有关的生产经营、业务活动和会计核算情况；
（三）向有关单位和个人就监督事项进行检查调查，并获取有关资料；
（四）在证据可能灭失或者以后难以取得的情况下，经部门负责人批准，先行登记保存证据，并在七日内及时作出处理决定；
（五）法律、法规规定的其他措施。
监督对象应当配合财会监督工作，如实提供与财会监督事项有关的资料及信息，不得隐匿、销毁与财会监督事项有关的资料或者资产。
日数余量 · 「七日内」
-/
def check_4f7a9ca15ba2_20 := remaining .day 7
theorem rule_4f7a9ca15ba2_20 (used : Nat) :
    (∃ r : Int, check_4f7a9ca15ba2_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4f7a9ca15ba2_20 .day 6, check_4f7a9ca15ba2_20 .day 7, check_4f7a9ca15ba2_20 .day 8, check_4f7a9ca15ba2_20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文
第二十三条　财政部门应当及时向检查对象反馈检查的基本情况、发现的问题等事项，并书面征求检查对象意见。检查对象可以在收到书面征求意见之日起五个工作日内提出书面意见或者说明；未在规定期限内提出书面意见或者说明的，视为无异议。
工作日数余量 · 「五个工作日内」
-/
def check_4f7a9ca15ba2_23 := remaining .workday 5
theorem rule_4f7a9ca15ba2_23 (used : Nat) :
    (∃ r : Int, check_4f7a9ca15ba2_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4f7a9ca15ba2_23 .workday 4, check_4f7a9ca15ba2_23 .workday 5, check_4f7a9ca15ba2_23 .workday 6, check_4f7a9ca15ba2_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文
第三十三条　财政部门、有关部门的财会监督人员应当依法接受监督，不得有下列行为：
（一）超越财会监督范围实施监督，或者滥用财会监督职权；
（二）违反规定程序实施财会监督；
（三）不如实反映财会监督中发现的违法行为；
（四）泄露或者向他人非法提供执行职务中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息；
（五）利用财会监督工作之便索取、收受他人财物，谋取私利；
（六）法律、法规禁止的其他行为。
禁止行为 · 「财政部门、有关部门的财会监督人员应当依法接受监督，不得有下列行为：」
-/
def check_4f7a9ca15ba2_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4f7a9ca15ba2_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4f7a9ca15ba2_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4f7a9ca15ba2_33, and_assoc]
example : (check_4f7a9ca15ba2_33 false false false false false false, check_4f7a9ca15ba2_33 false false false false false true, check_4f7a9ca15ba2_33 true false false false false false) =
    (false, true, true) := by decide

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文
第四十一条　财政部门、有关部门实施财会监督，监督对象违反本条例规定，有下列行为之一的，由财政部门、有关部门责令限期改正，给予警告、通报批评；逾期不改正的，对国家机关、事业单位直接负责的主管人员和其他直接责任人员依法给予处分，对企业、其他组织处五千元以上五万元以下罚款，对个人处二千元以上二万元以下罚款：
（一）拒绝依法实施的监督；
（二）不如实提供与财会监督事项有关的资料及信息；
（三）隐匿、销毁与财会监督事项有关的资料或者资产。
财政部门实施会计监督，监督对象有前款规定行为的，依照《中华人民共和国会计法》的规定予以处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4f7a9ca15ba2_41 := inBand 500000 5000000
theorem rule_4f7a9ca15ba2_41 (fen : Nat) :
    check_4f7a9ca15ba2_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4f7a9ca15ba2_41 499999, check_4f7a9ca15ba2_41 500000, check_4f7a9ca15ba2_41 5000000, check_4f7a9ca15ba2_41 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文
第四十五条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_4f7a9ca15ba2_45 := reached 20260301
theorem rule_4f7a9ca15ba2_45 (d : Nat) (h : check_4f7a9ca15ba2_45 d) (later : Nat) (le : d ≤ later) :
    check_4f7a9ca15ba2_45 later := reached_later h le
example : ¬ check_4f7a9ca15ba2_45 20260228 ∧ check_4f7a9ca15ba2_45 20260301 := by
  unfold check_4f7a9ca15ba2_45 reached
  decide

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文
第五十二条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_07f71b14e6f5_52 := reached 20250501
theorem rule_07f71b14e6f5_52 (d : Nat) (h : check_07f71b14e6f5_52 d) (later : Nat) (le : d ≤ later) :
    check_07f71b14e6f5_52 later := reached_later h le
example : ¬ check_07f71b14e6f5_52 20250430 ∧ check_07f71b14e6f5_52 20250501 := by
  unfold check_07f71b14e6f5_52 reached
  decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文
第十二条　生产、销售、使用放射性同位素和射线装置的单位和其他生产经营者，应当对直接从事生产、销售、使用活动的工作人员组织职业健康体检以及辐射安全和防护知识培训，建立职业健康监护和培训考核档案，经体检、考核合格后方可上岗。
生产、销售、使用放射性同位素和射线装置的单位和其他生产经营者，应当对直接从事生产、销售、使用活动的工作人员定期组织个人剂量监测，建立个人剂量档案；发现个人剂量异常的，应当对有关人员采取保护措施，并在接到监测报告之日起五日内报告发证的生态环境主管部门、卫生健康主管部门调查处理。个人剂量监测由具有法定资质的单位承担，生态环境主管部门、卫生健康主管部门不得指定监测单位。
日数余量 · 「五日内」
-/
def check_b2882868ba6d_12 := remaining .day 5
theorem rule_b2882868ba6d_12 (used : Nat) :
    (∃ r : Int, check_b2882868ba6d_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_b2882868ba6d_12 .day 4, check_b2882868ba6d_12 .day 5, check_b2882868ba6d_12 .day 6, check_b2882868ba6d_12 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文
第十四条　严格控制转移使用放射性同位素。确需转移使用的，应当按照本条规定办理相关手续，并接受使用地生态环境主管部门的监督管理。
使用放射性同位素的单位需要将放射性同位素在本省行政区域内跨设区的市转移使用的，应当于活动实施前十日内，持辐射安全许可证复印件，向使用地、移出地设区的市生态环境主管部门备案；活动结束后二十日内，向原备案的生态环境主管部门办理备案注销手续。跨省转移使用放射性同位素的，按照国家有关规定执行。
转移使用放射性同位素，应当按照国家规定划定作业控制区和监督区，设置明显的放射性标志，采取防护措施。使用地生态环境主管部门应当加强现场监督管理。
日数余量 · 「二十日内」
-/
def check_b2882868ba6d_14 := remaining .day 20
theorem rule_b2882868ba6d_14 (used : Nat) :
    (∃ r : Int, check_b2882868ba6d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b2882868ba6d_14 .day 19, check_b2882868ba6d_14 .day 20, check_b2882868ba6d_14 .day 21, check_b2882868ba6d_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文
第三十七条　违反本条例第十二条第二款、第二十三条规定，发现个人剂量异常不报告，或者发现设备异常可能造成超剂量照射不停止使用、不报告的，由生态环境主管部门或者卫生健康主管部门处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b2882868ba6d_37 := inBand 500000 2000000
theorem rule_b2882868ba6d_37 (fen : Nat) :
    check_b2882868ba6d_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b2882868ba6d_37 499999, check_b2882868ba6d_37 500000, check_b2882868ba6d_37 2000000, check_b2882868ba6d_37 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文
第三十八条　违反本条例第十三条规定，转入单位和其他生产经营者未提供放射性同位素转让批准文件，而转出单位和其他生产经营者转让的，由原发证的生态环境主管部门责令转出单位和其他生产经营者限期改正违法行为，处以二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_b2882868ba6d_38 := inBand 2000000 10000000
theorem rule_b2882868ba6d_38 (fen : Nat) :
    check_b2882868ba6d_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b2882868ba6d_38 1999999, check_b2882868ba6d_38 2000000, check_b2882868ba6d_38 10000000, check_b2882868ba6d_38 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文
第四十条　违反本条例第十九条第一款规定，产生低放射性废渣的单位有下列情形之一的，由生态环境主管部门责令限期改正，并按照下列规定予以处罚：
（一）未建造废渣暂存库或者暂存库不符合规定要求的，处以一万元以上五万元以下罚款；
（二）随意堆放、掩埋、倾倒、转让低放射性废渣的，处以二万元以上十万元以下罚款。
任一情形 · 「违反本条例第十九条第一款规定，产生低放射性废渣的单位有下列情形之一的，由生态环境主管部门责令限期改正，并按照下列规定予以处罚：」
-/
def check_b2882868ba6d_40 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b2882868ba6d_40 (x1 x2 : Bool) :
    check_b2882868ba6d_40 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b2882868ba6d_40]
example : (check_b2882868ba6d_40 false false, check_b2882868ba6d_40 false true, check_b2882868ba6d_40 true false) =
    (false, true, true) := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文
第四十一条　违反本条例第二十二条第二款规定，未配备放射性检测设备，提供检测服务的，由市场监督管理部门责令限期改正；逾期不改正的，处以一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_b2882868ba6d_41 := inBand 1000000 2000000
theorem rule_b2882868ba6d_41 (fen : Nat) :
    check_b2882868ba6d_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_b2882868ba6d_41 999999, check_b2882868ba6d_41 1000000, check_b2882868ba6d_41 2000000, check_b2882868ba6d_41 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文
第四十四条　违反本条例第三十二条第一款规定，运输剧毒化学品的船舶进入通榆河以及主要供水河道的，由交通运输主管部门、海事管理机构责令限期改正，处二十万元以上三十万元以下的罚款，有违法所得的，没收违法所得；逾期不改正的，责令停产停业整顿，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下的罚款。
前款规定的船舶进入的水域属于长江流域的，依照《中华人民共和国长江保护法》的规定处罚。
罚款区间 · 「二十万元以上三十万元以下的罚款」
-/
def check_0da37261e464_44 := inBand 20000000 30000000
theorem rule_0da37261e464_44 (fen : Nat) :
    check_0da37261e464_44 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 10000000 :=
  offset_iff 20000000 30000000 fen (by decide)
example : (check_0da37261e464_44 19999999, check_0da37261e464_44 20000000, check_0da37261e464_44 30000000, check_0da37261e464_44 30000001) =
    (false, true, true, false) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文
第八十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_ea992f929534_89 := reached 20240101
theorem rule_ea992f929534_89 (d : Nat) (h : check_ea992f929534_89 d) (later : Nat) (le : d ≤ later) :
    check_ea992f929534_89 later := reached_later h le
example : ¬ check_ea992f929534_89 20231231 ∧ check_ea992f929534_89 20240101 := by
  unfold check_ea992f929534_89 reached
  decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文
第十五条　道路运输经营者应当加强对道路运输车辆和从业人员的管理，不得有下列行为：
（一）使用拼装、非法改装的车辆或者达到报废标准的车辆从事道路运输；
（二）使用未经检验检测、检验检测不合格或者其他不符合国家规定的车辆从事道路运输；
（三）聘用不符合国家规定条件的人员从事道路运输经营活动；
（四）违反法律、法规关于道路运输车辆和从业人员规定的其他行为。
禁止行为 · 「道路运输经营者应当加强对道路运输车辆和从业人员的管理，不得有下列行为：」
-/
def check_11c787d5efb1_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_11c787d5efb1_15 (x1 x2 x3 x4 : Bool) :
    check_11c787d5efb1_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_11c787d5efb1_15, and_assoc]
example : (check_11c787d5efb1_15 false false false false, check_11c787d5efb1_15 false false false true, check_11c787d5efb1_15 true false false false) =
    (false, true, true) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文
第七十条　违反本条例第二十条第一款规定，班车、包车客运车辆未按照规定放置营运标志牌、公布监督电话号码以及受理投诉部门，或者违反本条例第三十五条第三款第三项规定，公共汽车未按照规定放置服务监督卡、线路走向示意图、监督投诉电话号码的，由交通运输主管部门责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
违反本条例第二十七条第一款规定，公共汽车客运经营者未按照确定的线路、站点、班次、时间从事营运或者擅自停止运营的，由交通运输主管部门责令限期改正，处一千元以上二千元以下罚款；情节严重的，由原许可机关吊销道路运输经营许可证。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_11c787d5efb1_70 := inBand 20000 100000
theorem rule_11c787d5efb1_70 (fen : Nat) :
    check_11c787d5efb1_70 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_11c787d5efb1_70 19999, check_11c787d5efb1_70 20000, check_11c787d5efb1_70 100000, check_11c787d5efb1_70 100001) =
    (false, true, true, false) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文
第七十二条　违反本条例第四十八条第一款规定，机动车维修经营者未建立配件采购登记制度，或者未按照规定登记相关信息的，由交通运输主管部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_11c787d5efb1_72 := inBand 20000 200000
theorem rule_11c787d5efb1_72 (fen : Nat) :
    check_11c787d5efb1_72 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_11c787d5efb1_72 19999, check_11c787d5efb1_72 20000, check_11c787d5efb1_72 200000, check_11c787d5efb1_72 200001) =
    (false, true, true, false) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文
第七十四条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_11c787d5efb1_74 := reached 20240901
theorem rule_11c787d5efb1_74 (d : Nat) (h : check_11c787d5efb1_74 d) (later : Nat) (le : d ≤ later) :
    check_11c787d5efb1_74 later := reached_later h le
example : ¬ check_11c787d5efb1_74 20240831 ∧ check_11c787d5efb1_74 20240901 := by
  unfold check_11c787d5efb1_74 reached
  decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第二十条　邮政企业采取按址投递或者与用户协商的其他方式投递邮件的，物业服务企业应当为邮政企业投递邮件提供便利。物业服务企业与业主或者物业服务合同有代收、代转邮件约定的，物业服务企业应当为业主代收、代转邮件。
有下列情形之一的，物业服务企业应当为业主代收、代转邮件：
（一）尚未设置信报箱、智能信包箱的；
（二）设置的信报箱、智能信包箱因失修、破损等原因无法投递或者影响邮件安全的；
（三）信报箱、智能信包箱设置于门禁内，邮政企业从业人员无法投递邮件的；
（四）邮政企业从业人员无法按址当面投交邮件，收件人同意交由物业服务企业代收的。
任一情形 · 「有下列情形之一的，物业服务企业应当为业主代收、代转邮件：」
-/
def check_9bfbcb0f3f29_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9bfbcb0f3f29_20 (x1 x2 x3 x4 : Bool) :
    check_9bfbcb0f3f29_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9bfbcb0f3f29_20, and_assoc]
example : (check_9bfbcb0f3f29_20 false false false false, check_9bfbcb0f3f29_20 false false false true, check_9bfbcb0f3f29_20 true false false false) =
    (false, true, true) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第二十五条　邮政企业应当建立和完善服务质量管理制度，公布监督方式，接受用户的监督和投诉。对用户的投诉，邮政企业应当在七日内予以答复。
用户对处理结果有异议的，可以向邮政管理部门申诉。邮政企业应当在收到邮政管理部门交办的申诉之日起十五日内将处理意见书面告知邮政管理部门。
邮政企业应当对投诉人、申诉人的相关信息予以保密，不得对投诉人、申诉人进行打击报复。
日数余量 · 「七日内」
-/
def check_9bfbcb0f3f29_25 := remaining .day 7
theorem rule_9bfbcb0f3f29_25 (used : Nat) :
    (∃ r : Int, check_9bfbcb0f3f29_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_9bfbcb0f3f29_25 .day 6, check_9bfbcb0f3f29_25 .day 7, check_9bfbcb0f3f29_25 .day 8, check_9bfbcb0f3f29_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第二十六条　邮政企业及其从业人员不得有下列行为：
（一）私拆、隐匿、毁弃、扣留、盗窃邮件，撕揭邮票，贪污、冒领用户款物；
（二）故意延误投递邮件；
（三）拒绝办理依法应当办理的邮政业务；
（四）擅自中止提供邮政服务；
（五）违法提供用户使用邮政业务的信息；
（六）擅自提高邮政业务收费标准或者增加收费项目；
（七）强迫或者误导用户使用高资费邮政业务；
（八）限制用户支付邮政普遍服务业务范围内信件、印刷品、包裹等邮件资费的方式；
（九）利用带有邮政专用标志的提供邮政普遍服务的车辆从事邮件运递以外的活动；
（十）转让、出借、出租带有邮政专用标志的专用车辆、邮政专用标志、邮政日戳、邮袋；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_9bfbcb0f3f29_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_9bfbcb0f3f29_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_9bfbcb0f3f29_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_9bfbcb0f3f29_26, and_assoc]
example : (check_9bfbcb0f3f29_26 false false false false false false false false false false false, check_9bfbcb0f3f29_26 false false false false false false false false false false true, check_9bfbcb0f3f29_26 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第三十条　任何单位或者个人不得有下列行为：
（一）擅自迁移、损毁邮筒（箱）、邮政报刊亭、信报箱、智能信包箱等邮政设施；
（二）擅自开启、封闭邮筒（箱），向邮筒（箱）内投放易燃、易爆、腐蚀性物品或者其他杂物；
（三）在邮政营业场所门前通道或者邮政设施周围摆摊设点、堆放物品、停放车辆，妨碍邮政企业正常营业；
（四）违反邮政法律、法规的其他行为。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_9bfbcb0f3f29_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9bfbcb0f3f29_30 (x1 x2 x3 x4 : Bool) :
    check_9bfbcb0f3f29_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9bfbcb0f3f29_30, and_assoc]
example : (check_9bfbcb0f3f29_30 false false false false, check_9bfbcb0f3f29_30 false false false true, check_9bfbcb0f3f29_30 true false false false) =
    (false, true, true) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第三十一条　经营快递业务，应当按照《中华人民共和国邮政法》的规定，向邮政管理部门提出申请，取得快递业务经营许可；未经许可，任何单位和个人不得经营快递业务。
经营快递业务的企业（含邮政快递企业和快递企业，下同）应当在经营许可范围内依法从事快递业务经营活动，不得有下列行为：
（一）超越经营许可的业务范围和地域范围经营；
（二）超越经营许可的业务范围和地域范围委托经营；
（三）将快递业务委托给未取得快递业务经营许可的企业经营；
（四）出租、出借快递业务经营许可证。
禁止行为 · 「经营快递业务的企业（含邮政快递企业和快递企业，下同）应当在经营许可范围内依法从事快递业务经营活动，不得有下列行为：」
-/
def check_9bfbcb0f3f29_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9bfbcb0f3f29_31 (x1 x2 x3 x4 : Bool) :
    check_9bfbcb0f3f29_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9bfbcb0f3f29_31, and_assoc]
example : (check_9bfbcb0f3f29_31 false false false false, check_9bfbcb0f3f29_31 false false false true, check_9bfbcb0f3f29_31 true false false false) =
    (false, true, true) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第五十四条　违反本条例第十八条规定，邮政企业未按照国家和省有关规定为用户提供邮政普遍服务的，由邮政管理部门责令改正，可以处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_9bfbcb0f3f29_54 := inBand 200000 1000000
theorem rule_9bfbcb0f3f29_54 (fen : Nat) :
    check_9bfbcb0f3f29_54 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9bfbcb0f3f29_54 199999, check_9bfbcb0f3f29_54 200000, check_9bfbcb0f3f29_54 1000000, check_9bfbcb0f3f29_54 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第五十五条　违反本条例第二十五条、第四十一条规定，邮政企业、快递企业未在规定时限内处理投诉或者邮政管理部门交办的申诉的，由邮政管理部门责令限期改正；逾期未改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9bfbcb0f3f29_55 := inBand 300000 1000000
theorem rule_9bfbcb0f3f29_55 (fen : Nat) :
    check_9bfbcb0f3f29_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9bfbcb0f3f29_55 299999, check_9bfbcb0f3f29_55 300000, check_9bfbcb0f3f29_55 1000000, check_9bfbcb0f3f29_55 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第五十六条　违反本条例第二十六条第六项、第七项规定，邮政企业擅自提高邮政业务收费标准或者增加收费项目，强迫或者误导用户使用高资费邮政业务的，由市场监管部门依法给予处罚；对直接负责的主管人员和其他直接责任人员依法给予处分。
违反本条例第二十六条第八项规定，限制用户支付邮政普遍服务业务范围内信件、印刷品、包裹等邮件资费的方式的，由邮政管理部门责令限期改正，给予警告，处二千元以上一万元以下罚款；对直接负责的主管人员和其他直接责任人员依法给予处分。
违反本条例第二十六条规定的其他违法行为，按照《中华人民共和国邮政法》的规定予以处罚。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_9bfbcb0f3f29_56 := inBand 200000 1000000
theorem rule_9bfbcb0f3f29_56 (fen : Nat) :
    check_9bfbcb0f3f29_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9bfbcb0f3f29_56 199999, check_9bfbcb0f3f29_56 200000, check_9bfbcb0f3f29_56 1000000, check_9bfbcb0f3f29_56 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第五十七条　违反本条例第二十九条第二款规定，邮政企业擅自将补贴资金或者专项资金挪作他用的，由财政部门责令改正，调整有关会计账目，追回违反规定使用的有关资金，给予警告，没收违法所得，处被违规使用的有关资金百分之十以上百分之三十以下罚款；对直接负责的主管人员和其他直接责任人员，处三千元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五万元以下罚款」
-/
def check_9bfbcb0f3f29_57 := inBand 300000 5000000
theorem rule_9bfbcb0f3f29_57 (fen : Nat) :
    check_9bfbcb0f3f29_57 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_9bfbcb0f3f29_57 299999, check_9bfbcb0f3f29_57 300000, check_9bfbcb0f3f29_57 5000000, check_9bfbcb0f3f29_57 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第五十九条　违反本条例第三十一条第二款规定，经营快递业务的企业超越经营许可的业务范围和地域范围经营，超越经营许可的业务范围和地域范围委托经营，将快递业务委托给未取得快递业务经营许可的企业经营，或者出租、出借快递业务经营许可证的，由邮政管理部门责令改正，没收违法所得，处五千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款，并可以责令停业整顿直至吊销其快递业务经营许可证。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_9bfbcb0f3f29_59 := inBand 500000 3000000
theorem rule_9bfbcb0f3f29_59 (fen : Nat) :
    check_9bfbcb0f3f29_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9bfbcb0f3f29_59 499999, check_9bfbcb0f3f29_59 500000, check_9bfbcb0f3f29_59 3000000, check_9bfbcb0f3f29_59 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第六十条　违反本条例第三十七条第一款规定，经营快递业务的企业在露天场地堆放分拣快件或者野蛮分拣快件的，由邮政管理部门责令改正，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_9bfbcb0f3f29_60 := inBand 500000 3000000
theorem rule_9bfbcb0f3f29_60 (fen : Nat) :
    check_9bfbcb0f3f29_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9bfbcb0f3f29_60 499999, check_9bfbcb0f3f29_60 500000, check_9bfbcb0f3f29_60 3000000, check_9bfbcb0f3f29_60 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第六十二条　违反本条例第四十四条第一款规定，经营快递业务的企业未建立快递运单实物及电子数据档案管理制度，未采取技术措施确保用户信息安全，快递运单实物保存或者电子档案保存未达到规定的档案保管期限，或者未按照规定集中销毁快递运单、删除电子档案的，由邮政管理部门责令改正，处三千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9bfbcb0f3f29_62 := inBand 300000 1000000
theorem rule_9bfbcb0f3f29_62 (fen : Nat) :
    check_9bfbcb0f3f29_62 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9bfbcb0f3f29_62 299999, check_9bfbcb0f3f29_62 300000, check_9bfbcb0f3f29_62 1000000, check_9bfbcb0f3f29_62 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第六十三条　违反本条例第五十二条规定，邮政企业、快递企业、集邮票品集中交易市场开办者以及邮政行业的其他相关企业和组织，未按照规定向邮政管理部门报送服务质量自查情况的，由邮政管理部门责令改正，可以处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9bfbcb0f3f29_63 := inBand 300000 1000000
theorem rule_9bfbcb0f3f29_63 (fen : Nat) :
    check_9bfbcb0f3f29_63 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9bfbcb0f3f29_63 299999, check_9bfbcb0f3f29_63 300000, check_9bfbcb0f3f29_63 1000000, check_9bfbcb0f3f29_63 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文
第三十六条　违反本条例第二十七条第二款、第二十八条第二款规定，人工繁育省重点和三有保护野生动物未备案，或者出售、利用省重点和三有保护野生动物及其制品未备案的，由县级人民政府野生动物保护主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_cb938474e9d3_36 := inBand 50000 200000
theorem rule_cb938474e9d3_36 (fen : Nat) :
    check_cb938474e9d3_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_cb938474e9d3_36 49999, check_cb938474e9d3_36 50000, check_cb938474e9d3_36 200000, check_cb938474e9d3_36 200001) =
    (false, true, true, false) := by decide

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文
第四十七条　除法律、行政法规禁止实施的危害铁路安全行为外，还禁止实施下列行为：
（一）擅自进入铁路线路封闭区域外的其他禁止、限制进入的区域；
（二）攀爬或者翻越围墙、栅栏、站台、闸机等；
（三）在铁路列车禁烟区域使用诱发列车烟雾报警的物品；
（四）采取阻碍列车车门关闭等方式影响列车运行。
禁止行为 · 「除法律、行政法规禁止实施的危害铁路安全行为外，还禁止实施下列行为：」
-/
def check_3dd2126df802_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3dd2126df802_47 (x1 x2 x3 x4 : Bool) :
    check_3dd2126df802_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3dd2126df802_47, and_assoc]
example : (check_3dd2126df802_47 false false false false, check_3dd2126df802_47 false false false true, check_3dd2126df802_47 true false false false) =
    (false, true, true) := by decide

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文
第五十八条　违反本条例第二十三条、第四十七条规定，实施危害铁路安全行为的，由公安机关责令改正，对单位处以一万元以上五万元以下罚款，对个人处以五百元以上二千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3dd2126df802_58 := inBand 1000000 5000000
theorem rule_3dd2126df802_58 (fen : Nat) :
    check_3dd2126df802_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3dd2126df802_58 999999, check_3dd2126df802_58 1000000, check_3dd2126df802_58 5000000, check_3dd2126df802_58 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文
第五十九条　违反本条例第三十条规定，在电气化铁路接触网及其支柱附挂通信、有线电视电缆等设施设备，不符合铁路安全相关技术规范要求或者未按规定报经批准的，由公安机关责令改正，对单位处以一万元以上五万元以下罚款，对个人处以五百元以上二千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3dd2126df802_59 := inBand 1000000 5000000
theorem rule_3dd2126df802_59 (fen : Nat) :
    check_3dd2126df802_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3dd2126df802_59 999999, check_3dd2126df802_59 1000000, check_3dd2126df802_59 5000000, check_3dd2126df802_59 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文
第六十条　违反本条例第三十三条规定，擅自在铁路线路上铺设平交道口或者人行过道的，由公安机关责令限期拆除，对单位处以二万元以上十万元以下罚款，对个人处以五百元以上二千元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_3dd2126df802_60 := inBand 2000000 10000000
theorem rule_3dd2126df802_60 (fen : Nat) :
    check_3dd2126df802_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3dd2126df802_60 1999999, check_3dd2126df802_60 2000000, check_3dd2126df802_60 10000000, check_3dd2126df802_60 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文
第五十六条　违反本条例第二十条第一款规定，船舶向水体直接排放未经处理或者经处理仍不符合排放标准的生活污水、含油污水的，由海事管理机构责令改正，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，指定有治理能力的单位代为治理，所需费用由船舶承担。
违反本条例第二十条第二款规定，内河船舶直接通往舷外的生活污水排放管路、阀门未铅封或者盲断的，由海事管理机构责令改正，处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_f7c43b52ef60_56 := inBand 1000000 10000000
theorem rule_f7c43b52ef60_56 (fen : Nat) :
    check_f7c43b52ef60_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f7c43b52ef60_56 999999, check_f7c43b52ef60_56 1000000, check_f7c43b52ef60_56 10000000, check_f7c43b52ef60_56 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文
第五十七条　违反本条例第二十二条规定，船舶含油类污染物、生活污水未分别收集储存在经船舶检验机构认可的专用集污舱（柜），或者船舶洗舱水、液货舱货物残余物未经固定管线收集储存在经船舶检验机构认可的专用集污舱（柜）或者指定货舱的，由海事管理机构责令改正，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_f7c43b52ef60_57 := inBand 1000000 3000000
theorem rule_f7c43b52ef60_57 (fen : Nat) :
    check_f7c43b52ef60_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f7c43b52ef60_57 999999, check_f7c43b52ef60_57 1000000, check_f7c43b52ef60_57 3000000, check_f7c43b52ef60_57 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文
第五十八条　违反本条例第二十四条规定，码头、装卸站对未按照规定送交船舶污染物的船舶安排装卸作业，或者拒绝接收船舶污染物的，由交通运输部门责令改正，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_f7c43b52ef60_58 := inBand 2000000 10000000
theorem rule_f7c43b52ef60_58 (fen : Nat) :
    check_f7c43b52ef60_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f7c43b52ef60_58 1999999, check_f7c43b52ef60_58 2000000, check_f7c43b52ef60_58 10000000, check_f7c43b52ef60_58 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文
第六十条　违反本条例第三十三条规定，具备岸电供应能力的港口经营人、岸电供电企业未按照国家规定为具备岸电使用条件的船舶提供岸电的，由交通运输部门责令改正，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_f7c43b52ef60_60 := inBand 2000000 10000000
theorem rule_f7c43b52ef60_60 (fen : Nat) :
    check_f7c43b52ef60_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f7c43b52ef60_60 1999999, check_f7c43b52ef60_60 2000000, check_f7c43b52ef60_60 10000000, check_f7c43b52ef60_60 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文
第六十一条　违反本条例第三十五条规定，有下列行为之一的，由海事管理机构责令改正，处一万元以上三万元以下的罚款：
（一）船舶载运易散发有毒有害气体的货物，未按照规定采取封闭或者其他防护措施；
（二）从事易散发有毒有害气体的货物装卸或者过驳作业，作业双方未在作业过程中采取措施回收有毒有害气体；
（三）载运易散发有毒有害气体的货物的船舶使用开舱通风的方式替代船舶洗舱。
任一情形 · 「违反本条例第三十五条规定，有下列行为之一的，由海事管理机构责令改正，处一万元以上三万元以下的罚款：」
-/
def check_f7c43b52ef60_61 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f7c43b52ef60_61 (x1 x2 x3 : Bool) :
    check_f7c43b52ef60_61 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f7c43b52ef60_61, and_assoc]
example : (check_f7c43b52ef60_61 false false false, check_f7c43b52ef60_61 false false true, check_f7c43b52ef60_61 true false false) =
    (false, true, true) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文
第六十二条　违反本条例第三十六条第一款规定，船舶向大气排放明显可见黑烟的，由海事管理机构责令改正，情节严重的，处一千元以上一万元以下的罚款。
违反本条例第三十六条第三款规定，船舶将产生的洗涤水及残渣排放入水的，由海事管理机构责令改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_f7c43b52ef60_62 := inBand 100000 1000000
theorem rule_f7c43b52ef60_62 (fen : Nat) :
    check_f7c43b52ef60_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f7c43b52ef60_62 99999, check_f7c43b52ef60_62 100000, check_f7c43b52ef60_62 1000000, check_f7c43b52ef60_62 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文
第六十三条　违反本条例第三十九条规定，油料供应单位未向船舶提供燃油供受单证、燃油样品，或者油料供应单位、船舶未按照规定保存燃油供受单证的，由海事管理机构责令改正，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_f7c43b52ef60_63 := inBand 200000 1000000
theorem rule_f7c43b52ef60_63 (fen : Nat) :
    check_f7c43b52ef60_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f7c43b52ef60_63 199999, check_f7c43b52ef60_63 200000, check_f7c43b52ef60_63 1000000, check_f7c43b52ef60_63 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文
第六十四条　违反本条例第四十条第一款规定，载运散装液体危险货物的内河船舶卸货完毕后，未在具备洗舱能力的洗舱站对货物处所进行清洗的，由海事管理机构责令改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f7c43b52ef60_64 := inBand 1000000 5000000
theorem rule_f7c43b52ef60_64 (fen : Nat) :
    check_f7c43b52ef60_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f7c43b52ef60_64 999999, check_f7c43b52ef60_64 1000000, check_f7c43b52ef60_64 5000000, check_f7c43b52ef60_64 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文
第六十五条　违反本条例第四十四条规定，在水上以通过抬升船舶尾部等方式开展更换或者检修螺旋桨、尾轴等部件的作业，未采取污染防治措施或者未收集并依法处置作业产生的污染物的，由海事管理机构责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_f7c43b52ef60_65 := inBand 1000000 10000000
theorem rule_f7c43b52ef60_65 (fen : Nat) :
    check_f7c43b52ef60_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f7c43b52ef60_65 999999, check_f7c43b52ef60_65 1000000, check_f7c43b52ef60_65 10000000, check_f7c43b52ef60_65 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文
第五十一条　县级以上地方人民政府负责管理地震工作的部门以及其他依照本条例规定行使监督管理职权的部门，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）对不符合抗震设防要求和建设工程强制性标准的建设工程予以批准的；
（二）超出建设工程抗震设防要求确定权限，降低抗震设防要求的；
（三）发现违法行为或者接到对违法行为的举报不予查处的；
（四）其他违反本条例的行为。
任一情形 · 「县级以上地方人民政府负责管理地震工作的部门以及其他依照本条例规定行使监督管理职权的部门，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_63d1cbdae674_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_63d1cbdae674_51 (x1 x2 x3 x4 : Bool) :
    check_63d1cbdae674_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_63d1cbdae674_51, and_assoc]
example : (check_63d1cbdae674_51 false false false false, check_63d1cbdae674_51 false false false true, check_63d1cbdae674_51 true false false false) =
    (false, true, true) := by decide

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文
第五十二条　违反本条例规定，有关建设单位未按照要求建设专用地震监测台网或者强震动监测设施的，由县级以上地方人民政府负责管理地震工作的部门责令限期改正；逾期不改正的，处二万元以上二十万元以下罚款。
违反本条例规定，专用地震监测台网和强震动监测设施的营运单位或者养护单位，未将地震监测信息及时报送省人民政府负责管理地震工作的部门的，由省人民政府负责管理地震工作的部门责令改正。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_63d1cbdae674_52 := inBand 2000000 20000000
theorem rule_63d1cbdae674_52 (fen : Nat) :
    check_63d1cbdae674_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_63d1cbdae674_52 1999999, check_63d1cbdae674_52 2000000, check_63d1cbdae674_52 20000000, check_63d1cbdae674_52 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第十三条　用人单位与职工方开展集体协商，可以采用普通程序或者简易程序。协商事项需要签订集体合同或者涉及减损职工权益的，应当采用普通程序。
有下列情形之一，需要开展集体协商的，采用应急程序：
（一）劳动纠纷导致群体性停工、怠工的；
（二）生产经营过程中发现存在重大事故隐患的；
（三）发生突发事件，影响企业正常生产经营或者劳动关系稳定的；
（四）需要立即开展协商的其他事项。
任一情形 · 「有下列情形之一，需要开展集体协商的，采用应急程序：」
-/
def check_7456336c1af2_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7456336c1af2_13 (x1 x2 x3 x4 : Bool) :
    check_7456336c1af2_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7456336c1af2_13, and_assoc]
example : (check_7456336c1af2_13 false false false false, check_7456336c1af2_13 false false false true, check_7456336c1af2_13 true false false false) =
    (false, true, true) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第十五条　普通程序协商要求应当以书面形式提出。收到协商要求的一方，应当在收到之日起二十日内书面答复。
普通程序协商由用人单位协商代表与职工方协商代表开展协商。
普通程序协商主要采用协商会议的形式。协商会议由双方首席协商代表轮流主持或者共同主持，首次会议由提出协商要求的一方首席协商代表主持。
协商会议内容应当书面记录，并由双方首席协商代表签字确认。
日数余量 · 「二十日内」
-/
def check_7456336c1af2_15 := remaining .day 20
theorem rule_7456336c1af2_15 (used : Nat) :
    (∃ r : Int, check_7456336c1af2_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_7456336c1af2_15 .day 19, check_7456336c1af2_15 .day 20, check_7456336c1af2_15 .day 21, check_7456336c1af2_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第十八条　简易程序协商要求可以采用书面、口头或者其他形式提出。收到协商要求的一方，应当在收到之日起十日内答复。
简易程序协商由用人单位工会代表职工方与用人单位开展协商。职工方已选举产生协商代表的，协商代表参加协商。
简易程序协商可以采用协商会议、电话沟通、网络协商等形式。协商期限为三十日，自接受协商要求的一方答复同意协商之日起计算。
日数余量 · 「十日内」
-/
def check_7456336c1af2_18 := remaining .day 10
theorem rule_7456336c1af2_18 (used : Nat) :
    (∃ r : Int, check_7456336c1af2_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7456336c1af2_18 .day 9, check_7456336c1af2_18 .day 10, check_7456336c1af2_18 .day 11, check_7456336c1af2_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第十九条　简易程序协商达成一致意见的，应当形成会议纪要或者备忘录等书面文件，双方协商代表签字、盖章后对双方具有法律约束力。用人单位应当在五日内向全体职工公示。
日数余量 · 「五日内」
-/
def check_7456336c1af2_19 := remaining .day 5
theorem rule_7456336c1af2_19 (used : Nat) :
    (∃ r : Int, check_7456336c1af2_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7456336c1af2_19 .day 4, check_7456336c1af2_19 .day 5, check_7456336c1af2_19 .day 6, check_7456336c1af2_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第二十四条　用人单位与职工方应当按照规定程序确定本方协商代表，各自明确一名首席协商代表，并在五日内向全体职工公布。
集体协商的双方代表人数应当对等，每方三至十人。双方协商代表不得相互兼任。
协商代表的任期由被代表方确定。
日数余量 · 「五日内」
-/
def check_7456336c1af2_24 := remaining .day 5
theorem rule_7456336c1af2_24 (used : Nat) :
    (∃ r : Int, check_7456336c1af2_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7456336c1af2_24 .day 4, check_7456336c1af2_24 .day 5, check_7456336c1af2_24 .day 6, check_7456336c1af2_24 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第三十五条　集体合同签订后，用人单位应当在十日内将集体合同文本以及有关资料报送当地人力资源社会保障部门。人力资源社会保障部门自收到集体合同文本之日起十五日内未提出异议的，集体合同即行生效。
人力资源社会保障部门应当对集体协商主体资格、协商程序和集体合同内容的合法性进行审查。发现存在合法性问题的，应当提出审查意见，并将《集体合同审查意见书》送达集体协商双方。用人单位和职工方应当根据审查意见对集体合同进行协商修改后，重新报送。
日数余量 · 「十日内」
-/
def check_7456336c1af2_35 := remaining .day 10
theorem rule_7456336c1af2_35 (used : Nat) :
    (∃ r : Int, check_7456336c1af2_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7456336c1af2_35 .day 9, check_7456336c1af2_35 .day 10, check_7456336c1af2_35 .day 11, check_7456336c1af2_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第三十七条　用人单位和职工方均有权提出变更集体合同的要求，经双方协商一致，变更集体合同。
有下列情形之一，用人单位和职工方应当协商变更集体合同：
（一）订立集体合同所依据的法律、法规以及当地人民政府规定的劳动标准和条件发生变化，致使集体合同部分无法履行或者全部无法履行的；
（二）因不可抗力致使集体合同部分无法履行或者全部无法履行的；
（三）集体合同约定的变更条件出现，一方提出变更要求的；
（四）法律、法规规定的其他应当变更集体合同的情形。
变更集体合同的程序，集体合同有约定的，从其约定；没有约定的，适用本条例签订集体合同的程序。
用人单位应当在十日内将变更后的集体合同文本以及有关资料报送当地人力资源社会保障部门。
日数余量 · 「十日内」
-/
def check_7456336c1af2_37 := remaining .day 10
theorem rule_7456336c1af2_37 (used : Nat) :
    (∃ r : Int, check_7456336c1af2_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7456336c1af2_37 .day 9, check_7456336c1af2_37 .day 10, check_7456336c1af2_37 .day 11, check_7456336c1af2_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第四十四条　区域性、行业性集体合同签订后，企业代表组织应当在十日内将集体合同文本以及有关资料报送当地人力资源社会保障部门。人力资源社会保障部门自收到集体合同文本之日起十五日内未提出异议的，集体合同即行生效。协商双方应当分别向本区域、本行业内用人单位和职工公布。
依法订立的区域性、行业性集体合同对该区域、行业内的用人单位和职工具有法律约束力。
日数余量 · 「十日内」
-/
def check_7456336c1af2_44 := remaining .day 10
theorem rule_7456336c1af2_44 (used : Nat) :
    (∃ r : Int, check_7456336c1af2_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7456336c1af2_44 .day 9, check_7456336c1af2_44 .day 10, check_7456336c1af2_44 .day 11, check_7456336c1af2_44 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第五十一条　人力资源社会保障部门处理集体协商中发生的争议，应当自受理之日起三十日内处理结束。有特殊情况需要延长的，经人力资源社会保障部门负责人批准可以延长十五日。协调处理达成一致意见的，人力资源社会保障部门应当制作《协调处理协议书》，由争议双方首席协商代表签字后生效。双方均应当遵守生效后的《协调处理协议书》。
人力资源社会保障部门协调处理集体协商争议，可以会同同级工会、用人单位方面代表共同进行。
日数余量 · 「自受理之日起三十日内」
-/
def check_7456336c1af2_51 := remaining .day 30
theorem rule_7456336c1af2_51 (used : Nat) :
    (∃ r : Int, check_7456336c1af2_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7456336c1af2_51 .day 29, check_7456336c1af2_51 .day 30, check_7456336c1af2_51 .day 31, check_7456336c1af2_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第五十五条　违反本条例规定，用人单位有下列行为之一，由人力资源社会保障部门责令其在十五日内改正：
（一）拒绝或者拖延答复另一方集体协商要求的；
（二）拒绝提供或者不按时、不如实提供有关集体协商所需情况和资料的；
（三）经双方协商达成一致意见后应当签订集体合同，拒绝签订的；
（四）妨碍、阻挠协商代表履行职责的；
（五）妨碍、阻挠工会帮助、指导职工开展集体协商的；
（六）不按照规定报送集体合同审查的。
有本条第一款第一项、第三项情形且逾期不改正的，由人力资源社会保障部门处以五千元以上五万元以下罚款，并可以对其法定代表人或者主要负责人以及其他直接责任人员处以二千元以上五千元以下罚款；情节严重，造成职工怠工、停工等群体性事件，产生恶劣社会影响的，对用人单位处以十万元以上十五万元以下罚款，同时对其法定代表人或者主要负责人处以一万元以上二万元以下罚款，用人单位三年内不得享受各级政府的奖励和扶持政策。
有本条第一款第二项、第四项、第五项、第六项情形且逾期不改正的，由人力资源社会保障部门处以二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7456336c1af2_55 := inBand 500000 5000000
theorem rule_7456336c1af2_55 (fen : Nat) :
    check_7456336c1af2_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7456336c1af2_55 499999, check_7456336c1af2_55 500000, check_7456336c1af2_55 5000000, check_7456336c1af2_55 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文
第二十条　文化主管部门应当将拟列入本级非物质文化遗产代表性项目名录的项目予以公示，征求公众意见。公示时间不得少于二十日。
公示期间，公民、法人和其他组织有异议的，应当书面提出。文化主管部门经过调查，认为异议不成立的，应当在收到异议之日起三十日内书面告知异议人并说明理由；认为异议成立的，应当重新组织专家按照本条例规定的程序进行评审。
日数余量 · 「三十日内」
-/
def check_3790a84de09f_20 := remaining .day 30
theorem rule_3790a84de09f_20 (used : Nat) :
    (∃ r : Int, check_3790a84de09f_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3790a84de09f_20 .day 29, check_3790a84de09f_20 .day 30, check_3790a84de09f_20 .day 31, check_3790a84de09f_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文
第二十六条　非物质文化遗产代表性项目的保护单位应当具备下列条件：
（一）具有该项目的代表性传承人；
（二）掌握相对完整的资料；
（三）具备实施项目保护计划的能力和开展传承、展示活动的场所及条件。
全部条件 · 「非物质文化遗产代表性项目的保护单位应当具备下列条件：」
-/
def check_3790a84de09f_26 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_3790a84de09f_26 (x1 x2 x3 : Bool) :
    check_3790a84de09f_26 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_3790a84de09f_26, and_assoc]
example : (check_3790a84de09f_26 true true true, check_3790a84de09f_26 true true false, check_3790a84de09f_26 false true true) =
    (true, false, false) := by decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文
第五十五条　违反本条例规定，境外组织或者个人擅自进行非物质文化遗产调查的，由文化主管部门责令改正，给予警告，没收违法所得及调查中取得的资料、实物；情节严重的，对境外组织并处十万元以上五十万元以下的罚款，对境外个人并处一万元以上五万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_3790a84de09f_55 := inBand 10000000 50000000
theorem rule_3790a84de09f_55 (fen : Nat) :
    check_3790a84de09f_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_3790a84de09f_55 9999999, check_3790a84de09f_55 10000000, check_3790a84de09f_55 50000000, check_3790a84de09f_55 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文
第五十七条　违反本条例规定，公民、法人和其他组织侵占、破坏已列入名录的非物质文化遗产代表性项目相关资料、实物、建（构）筑物、场所的，由文化主管部门责令改正、恢复原状或者赔偿损失，可以并处二千元以上二万元以下的罚款；情节严重的，并处二万元以上十万元以下的罚款；有违法所得的，没收违法所得；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_3790a84de09f_57 := inBand 200000 2000000
theorem rule_3790a84de09f_57 (fen : Nat) :
    check_3790a84de09f_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3790a84de09f_57 199999, check_3790a84de09f_57 200000, check_3790a84de09f_57 2000000, check_3790a84de09f_57 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文
第三十七条　县级以上地方人民政府及其财政部门违反本条例规定，有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）向执收单位下达非税收入执收指标的；
（二）未及时将非税收入财政专户内应缴国库的资金解缴国库的；
（三）隐瞒、虚增非税收入，改变非税收入资金类别性质，或者将非税收入转作税收收入的；
（四）将有规定用途的非税收入挪作他用的。
任一情形 · 「县级以上地方人民政府及其财政部门违反本条例规定，有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_77baf3d05e85_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_77baf3d05e85_37 (x1 x2 x3 x4 : Bool) :
    check_77baf3d05e85_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_77baf3d05e85_37, and_assoc]
example : (check_77baf3d05e85_37 false false false false, check_77baf3d05e85_37 false false false true, check_77baf3d05e85_37 true false false false) =
    (false, true, true) := by decide

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文
第五十条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_bfddedf5b047_50 := reached 20250701
theorem rule_bfddedf5b047_50 (d : Nat) (h : check_bfddedf5b047_50 d) (later : Nat) (le : d ≤ later) :
    check_bfddedf5b047_50 later := reached_later h le
example : ¬ check_bfddedf5b047_50 20250630 ∧ check_bfddedf5b047_50 20250701 := by
  unfold check_bfddedf5b047_50 reached
  decide

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文
第二十八条　未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育部门会同公安机关可以决定将其送入专门学校接受专门教育：
（一）实施严重危害社会的行为，情节恶劣或者造成严重后果；
（二）多次实施严重危害社会的行为；
（三）拒不接受或者配合公安机关依法采取的矫治教育措施；
（四）法律、行政法规规定的其他情形。
任一情形 · 「未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育部门会同公安机关可以决定将其送入专门学校接受专门教育：」
-/
def check_e484e80ff537_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e484e80ff537_28 (x1 x2 x3 x4 : Bool) :
    check_e484e80ff537_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e484e80ff537_28, and_assoc]
example : (check_e484e80ff537_28 false false false false, check_e484e80ff537_28 false false false true, check_e484e80ff537_28 true false false false) =
    (false, true, true) := by decide

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文
第五十三条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_e484e80ff537_53 := reached 20240901
theorem rule_e484e80ff537_53 (d : Nat) (h : check_e484e80ff537_53 d) (later : Nat) (le : d ≤ later) :
    check_e484e80ff537_53 later := reached_later h le
example : ¬ check_e484e80ff537_53 20240831 ∧ check_e484e80ff537_53 20240901 := by
  unfold check_e484e80ff537_53 reached
  decide

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文
第三十条　违反本条例第十四条规定，在风景名胜区内从事禁止范围以外的建设活动，未经风景名胜区管理机构审核的，由风景名胜区管理机构责令停止建设、限期拆除，对个人处以二万元以上五万元以下的罚款，对单位处以二十万元以上五十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_2f536304f663_30 := inBand 2000000 5000000
theorem rule_2f536304f663_30 (fen : Nat) :
    check_2f536304f663_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_2f536304f663_30 1999999, check_2f536304f663_30 2000000, check_2f536304f663_30 5000000, check_2f536304f663_30 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文
第三十二条　违反本条例第二十一条规定，有下列行为之一的，由风景名胜区管理机构给予处罚：
（一）在风景名胜区内进行开山、采石、开矿等破坏景观、植被、地形地貌的活动，或者修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的，责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处以五十万元以上一百万元以下的罚款；
（二）个人在风景名胜区内进行开荒、修坟立碑等破坏景观、植被、地形地貌的活动的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处以一千元以上一万元以下的罚款；
（三）在景物、设施上刻划、涂污或者在风景名胜区内乱扔垃圾的，责令恢复原状或者采取其他补救措施，处以五十元的罚款。
任一情形 · 「违反本条例第二十一条规定，有下列行为之一的，由风景名胜区管理机构给予处罚：」
-/
def check_2f536304f663_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2f536304f663_32 (x1 x2 x3 : Bool) :
    check_2f536304f663_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2f536304f663_32, and_assoc]
example : (check_2f536304f663_32 false false false, check_2f536304f663_32 false false true, check_2f536304f663_32 true false false) =
    (false, true, true) := by decide

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文
第三十三条　违反本条例第二十二条规定，在风景名胜区内设置、张贴商业广告，举办大型游乐等活动，进行改变水资源、水环境自然状态的活动，或者进行其他影响生态和景观的活动，未经风景名胜区管理机构审核的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处以五万元以上十万元以下的罚款；情节严重的，并处以十万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_2f536304f663_33 := inBand 5000000 10000000
theorem rule_2f536304f663_33 (fen : Nat) :
    check_2f536304f663_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2f536304f663_33 4999999, check_2f536304f663_33 5000000, check_2f536304f663_33 10000000, check_2f536304f663_33 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第七十条　食品小作坊违反本条例第十四条规定的，由食品安全监督管理部门没收违法所得和违法生产加工的食品，并可以没收用于违法生产加工的工具、设备、原料等物品；违法生产加工的食品货值金额不足一万元的，并处一万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销登记证。
小餐饮、小食杂店违反本条例第十四条规定的，由食品安全监督管理部门没收违法所得和违法经营的食品、食品添加剂、食品相关产品，并处二千元以上一万元以下罚款；情节严重的，责令停业，并处一万元以上五万元以下罚款。
食品摊贩违反本条例第十四条规定的，由食品安全监督管理部门没收违法所得和违法经营的食品、食品添加剂、食品相关产品及其原料，并处二百元以上一千元以下罚款；情节严重的，责令停业。
其他食品生产经营者违反本条例第十四条第一款规定的，由食品安全监督管理部门没收违法所得和违法生产经营的食品、食品添加剂、食品相关产品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂、食品相关产品货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；情节严重的，吊销许可证。
其他食品生产经营者违反本条例第十四条第二款规定的，由食品安全监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂货值金额不足一万元的，并处五千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销许可证。
明知其他食品生产经营者从事本条例第十四条第一款规定的违法行为，仍为其提供生产经营场所或者其他条件的，由食品安全监督管理部门责令停止违法行为，没收违法所得，并处十万元以上二十万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_62d68ff1a1b0_70 := inBand 200000 1000000
theorem rule_62d68ff1a1b0_70 (fen : Nat) :
    check_62d68ff1a1b0_70 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_62d68ff1a1b0_70 199999, check_62d68ff1a1b0_70 200000, check_62d68ff1a1b0_70 1000000, check_62d68ff1a1b0_70 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第七十一条　违反本条例第十八条第一款、第十八条第四款、第二十七条第一款、第四十八条第二款规定，有下列情形之一的，由食品安全监督管理等部门按照各自职责分工责令改正；拒不改正的，处五千元以上三万元以下罚款；情节严重的，责令停产停业，直至吊销许可证：
（一）食用农产品集中交易市场开办者未查验入场食用农产品的承诺达标合格证等产品质量合格证明和进货凭证，允许没有进货凭证的食用农产品进入市场销售，或者允许没有承诺达标合格证等产品质量合格证明的食用农产品未经抽样检验或者快速检测结果合格进入市场销售；
（二）提供食品和食用农产品贮存、运输服务的经营者未如实记录委托方和收货方的名称、地址、联系方式等内容，或者未做好进出库记录、运输记录；
（三）从事网络食品交易设置的前置仓不符合环境和设备设施有关要求。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_62d68ff1a1b0_71 := inBand 500000 3000000
theorem rule_62d68ff1a1b0_71 (fen : Nat) :
    check_62d68ff1a1b0_71 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_62d68ff1a1b0_71 499999, check_62d68ff1a1b0_71 500000, check_62d68ff1a1b0_71 3000000, check_62d68ff1a1b0_71 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第七十二条　小食杂店违反本条例第二十三条第一款规定的，由食品安全监督管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款；情节严重的，责令停业。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_62d68ff1a1b0_72 := inBand 100000 500000
theorem rule_62d68ff1a1b0_72 (fen : Nat) :
    check_62d68ff1a1b0_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_62d68ff1a1b0_72 99999, check_62d68ff1a1b0_72 100000, check_62d68ff1a1b0_72 500000, check_62d68ff1a1b0_72 500001) =
    (false, true, true, false) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第七十三条　小食杂店、小餐饮、食品摊贩未按照本条例第三十五条规定销售散装食品的，由食品安全监督管理部门责令改正，给予警告；拒不改正的，处二百元以上一千元以下罚款；情节严重的，责令停业。
其他食品经营者未按照本条例第三十五条规定销售散装食品的，由食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_62d68ff1a1b0_73 := inBand 20000 100000
theorem rule_62d68ff1a1b0_73 (fen : Nat) :
    check_62d68ff1a1b0_73 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_62d68ff1a1b0_73 19999, check_62d68ff1a1b0_73 20000, check_62d68ff1a1b0_73 100000, check_62d68ff1a1b0_73 100001) =
    (false, true, true, false) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第七十四条　入网食品生产经营者未按照本条例第四十二条第二款规定公示营业执照、许可证或者备案信息的，由食品安全监督管理部门责令限期改正，可以处一万元以下罚款。
入网销售食用农产品未按照本条例第四十五条第二款规定公示食用农产品的名称、产地、生产者或者销售者名称的，由食品安全监督管理、农业农村部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_62d68ff1a1b0_74 := inBand 200000 1000000
theorem rule_62d68ff1a1b0_74 (fen : Nat) :
    check_62d68ff1a1b0_74 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_62d68ff1a1b0_74 199999, check_62d68ff1a1b0_74 200000, check_62d68ff1a1b0_74 1000000, check_62d68ff1a1b0_74 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第七十五条　违反本条例第四十四条第二款规定，网络食品交易第三方平台提供者向未取得食品生产经营许可或者备案的食品生产经营者提供服务的，由食品安全监督管理部门责令改正，没收违法所得，并处五万元以上二十万元以下罚款；造成严重后果的，责令停业，直至由原发证部门吊销许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_62d68ff1a1b0_75 := inBand 5000000 20000000
theorem rule_62d68ff1a1b0_75 (fen : Nat) :
    check_62d68ff1a1b0_75 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_62d68ff1a1b0_75 4999999, check_62d68ff1a1b0_75 5000000, check_62d68ff1a1b0_75 20000000, check_62d68ff1a1b0_75 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第七十六条　违反本条例第四十七条第二款规定，对配送的直接入口食品，入网食品经营者未使用封签或者具备封签功能的食品包装物予以封口的，由食品安全监督管理部门责令改正，给予警告；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_62d68ff1a1b0_76 := inBand 20000 50000
theorem rule_62d68ff1a1b0_76 (fen : Nat) :
    check_62d68ff1a1b0_76 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_62d68ff1a1b0_76 19999, check_62d68ff1a1b0_76 20000, check_62d68ff1a1b0_76 50000, check_62d68ff1a1b0_76 50001) =
    (false, true, true, false) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第七十七条　违反本条例第五十二条第一款规定，食品生产经营者生产经营的食品符合食品安全标准但不符合食品所标注的食品企业标准或者推荐性国家标准规定的食品安全指标的，由食品安全监督管理部门给予警告，并责令食品经营者停止经营该食品，责令食品生产者改正；拒不停止经营或者改正的，没收不符合所标注的食品企业标准或者推荐性国家标准规定的食品安全指标的食品，货值金额不足一万元的，并处一万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_62d68ff1a1b0_77 := inBand 1000000 5000000
theorem rule_62d68ff1a1b0_77 (fen : Nat) :
    check_62d68ff1a1b0_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_62d68ff1a1b0_77 999999, check_62d68ff1a1b0_77 1000000, check_62d68ff1a1b0_77 5000000, check_62d68ff1a1b0_77 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第八十条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_62d68ff1a1b0_80 := reached 20240601
theorem rule_62d68ff1a1b0_80 (d : Nat) (h : check_62d68ff1a1b0_80 d) (later : Nat) (le : d ≤ later) :
    check_62d68ff1a1b0_80 later := reached_later h le
example : ¬ check_62d68ff1a1b0_80 20240531 ∧ check_62d68ff1a1b0_80 20240601 := by
  unfold check_62d68ff1a1b0_80 reached
  decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第十九条　食品小作坊不得有下列行为：
（一）使用非食品原料生产食品或者在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，或者使用回收食品生产加工食品；
（二）生产经营致病性微生物，农药残留、兽药残留、生物毒素、重金属等污染物质以及其他危害人体健康的物质含量超过食品安全标准限量的食品；
（三）生产经营腐败变质、油脂酸败、霉变生虫、污秽不洁、混有异物、掺假掺杂或者感官性状异常的食品；
（四）使用未经检疫或者检疫不合格的肉类，或者使用未经检验或者检验不合格的肉类制品；
（五）使用病死、毒死或者死因不明的禽、畜、兽、水产动物肉类及其制品；
（六）以餐厨废弃物、废弃油脂为原料加工制作食用油或者以此类油脂为原料生产加工食品；
（七）使用超过保质期的食品原料、食品添加剂生产加工食品，或者销售超过保质期的食品；
（八）使用不符合食品安全标准的原料、食品添加剂和食品相关产品或者超范围、超限量使用食品添加剂；
（九）超出登记的食品品种范围和包装形式生产加工食品；
（十）伪造、变造、冒用食品小作坊登记证、产品包装、标签标识或者其他证明材料生产加工食品；
（十一）接受食品生产企业和其他食品小作坊的委托生产加工或者分装食品；
（十二）违反食品安全法律、法规的其他行为。
禁止行为 · 「食品小作坊不得有下列行为：」
-/
def check_2a254412145f_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_2a254412145f_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_2a254412145f_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_2a254412145f_19, and_assoc]
example : (check_2a254412145f_19 false false false false false false false false false false false false, check_2a254412145f_19 false false false false false false false false false false false true, check_2a254412145f_19 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第二十八条　食品摊贩不得有下列行为：
（一）本条例第十九条第一项至第八项规定的行为；
（二）经营生食水产品等生食类食品，裱花蛋糕，非固态法白酒以及添加食用酒精或者非自身发酵产生的呈色呈香呈味物质的酒类；
（三）经营不符合食品安全标准的其他食品。
禁止行为 · 「食品摊贩不得有下列行为：」
-/
def check_2a254412145f_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2a254412145f_28 (x1 x2 x3 : Bool) :
    check_2a254412145f_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2a254412145f_28, and_assoc]
example : (check_2a254412145f_28 false false false, check_2a254412145f_28 false false true, check_2a254412145f_28 true false false) =
    (false, true, true) := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第四十一条　食品小作坊违反本条例第十条第一款规定，未经市场监督管理部门登记从事食品生产加工活动的，由市场监督管理部门没收违法所得和违法生产加工的食品，并可以没收用于违法生产加工的工具、设备、原料等物品；违法生产加工的食品货值金额不足一万元的，并处二千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_2a254412145f_41 := inBand 200000 5000000
theorem rule_2a254412145f_41 (fen : Nat) :
    check_2a254412145f_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_2a254412145f_41 199999, check_2a254412145f_41 200000, check_2a254412145f_41 5000000, check_2a254412145f_41 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第四十二条　食品小作坊违反本条例第十三条第二款、第十九条规定的，由市场监督管理部门没收违法所得和违法生产加工的食品，并可以没收用于违法生产加工的工具、设备、原料等物品；违法生产加工的食品货值金额不足一万元的，并处一万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销食品小作坊登记证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2a254412145f_42 := inBand 1000000 5000000
theorem rule_2a254412145f_42 (fen : Nat) :
    check_2a254412145f_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2a254412145f_42 999999, check_2a254412145f_42 1000000, check_2a254412145f_42 5000000, check_2a254412145f_42 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第四十三条　食品小作坊违反本条例第十四条、第十五条第一项至第七项、第十六条、第十七条、第十八条规定的，由市场监督管理部门责令改正，给予警告；拒不改正的，处以五百元以上五千元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_2a254412145f_43 := inBand 50000 500000
theorem rule_2a254412145f_43 (fen : Nat) :
    check_2a254412145f_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_2a254412145f_43 49999, check_2a254412145f_43 50000, check_2a254412145f_43 500000, check_2a254412145f_43 500001) =
    (false, true, true, false) := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第四十四条　食品摊贩违反本条例第二十六条规定，未张挂食品摊贩信息公示卡和从业人员健康证明的，由市场监督管理部门责令改正；拒不改正的，处以五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_2a254412145f_44 := inBand 5000 50000
theorem rule_2a254412145f_44 (fen : Nat) :
    check_2a254412145f_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_2a254412145f_44 4999, check_2a254412145f_44 5000, check_2a254412145f_44 50000, check_2a254412145f_44 50001) =
    (false, true, true, false) := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第四十六条　食品摊贩违反本条例第二十八条规定的，由市场监督管理部门没收违法所得和违法经营的食品及其原料，并处二百元以上一千元以下罚款；情节严重的，责令停业。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_2a254412145f_46 := inBand 20000 100000
theorem rule_2a254412145f_46 (fen : Nat) :
    check_2a254412145f_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2a254412145f_46 19999, check_2a254412145f_46 20000, check_2a254412145f_46 100000, check_2a254412145f_46 100001) =
    (false, true, true, false) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文
第五十五条　违反本条例第十七条第三款规定，未经批准或者未按照许可方案进行高速公路半幅封闭或者中断交通养护作业的，由省高速公路管理机构责令改正，并可以处以一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_c88e4faede7c_55 := inBand 1000000 2000000
theorem rule_c88e4faede7c_55 (fen : Nat) :
    check_c88e4faede7c_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_c88e4faede7c_55 999999, check_c88e4faede7c_55 1000000, check_c88e4faede7c_55 2000000, check_c88e4faede7c_55 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文
第五十六条　违反本条例第十八条第一款规定，未按照规定设置施工、安全标志的，由省高速公路管理机构责令改正，并可以处以三百元以上三千元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_c88e4faede7c_56 := inBand 30000 300000
theorem rule_c88e4faede7c_56 (fen : Nat) :
    check_c88e4faede7c_56 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_c88e4faede7c_56 29999, check_c88e4faede7c_56 30000, check_c88e4faede7c_56 300000, check_c88e4faede7c_56 300001) =
    (false, true, true, false) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文
第六十条　机动车驾驶人有下列行为之一的，由高速交警机构处以二百元罚款：
（一）违反本条例第三十二条第二款规定，从匝道驶离高速公路时，不提前开启右转向灯或者不经减速车道减速直接进入匝道的；
（二）违反本条例第三十三条第二款规定，低能见度气象条件下，不按规定使用灯光、控制车速的；
（三）违反本条例第三十六条第一款规定，在收费站区不按规定减速行驶或者变更车道的；
（四）违反本条例第三十六条第二款规定，在收费站区停车及上下人员的；
（五）违反本条例第三十六条第三款、第三十七条第一款规定，在服务区内未按照规定区域停车或者在高速公路上停车的；
（六）违反本条例第三十七条第二款规定，占用行车道修车的；
（七）违反本条例第三十七条第四款规定，在高速公路越江桥梁上和高速公路隧道内检修车辆的；
（八）违反本条例第三十八条第一款规定，车辆遇障碍或者发生故障停车后，不按照规定使用灯光和设置警告标志的；
（九）违反本条例第三十九条第一款规定，驾驶非清障救援车辆拖曳故障车、事故车的，或者驾驶清障救援车辆执行任务时不按照规定使用标志灯具和危险报警闪光灯的。
任一情形 · 「机动车驾驶人有下列行为之一的，由高速交警机构处以二百元罚款：」
-/
def check_c88e4faede7c_60 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c88e4faede7c_60 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c88e4faede7c_60 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c88e4faede7c_60, and_assoc]
example : (check_c88e4faede7c_60 false false false false false false false false false, check_c88e4faede7c_60 false false false false false false false false true, check_c88e4faede7c_60 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文
第六十三条　违反本条例第三十九条第二款规定，在高速公路上从事经营性修车活动的，由高速交警机构没收其违法所得，并处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_c88e4faede7c_63 := inBand 50000 200000
theorem rule_c88e4faede7c_63 (fen : Nat) :
    check_c88e4faede7c_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c88e4faede7c_63 49999, check_c88e4faede7c_63 50000, check_c88e4faede7c_63 200000, check_c88e4faede7c_63 200001) =
    (false, true, true, false) := by decide

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文
第十六条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_aef4f1b806b2_16 := reached 20230901
theorem rule_aef4f1b806b2_16 (d : Nat) (h : check_aef4f1b806b2_16 d) (later : Nat) (le : d ≤ later) :
    check_aef4f1b806b2_16 later := reached_later h le
example : ¬ check_aef4f1b806b2_16 20230831 ∧ check_aef4f1b806b2_16 20230901 := by
  unfold check_aef4f1b806b2_16 reached
  decide

end LocalLaw.Supplement
