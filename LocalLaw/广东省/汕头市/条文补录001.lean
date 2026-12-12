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

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文
第十条　专利侵权纠纷行政案件被请求人请求管理专利工作的部门中止案件处理的，应当在答辩期内提出并提交有关证据副本。因请求宣告专利权无效而请求中止的，应当在收到国务院专利行政部门受理请求宣告专利权无效的文件之日起三日内将该文件一并提交管理专利工作的部门；不符合上述规定的，管理专利工作的部门可以不受理。
日数余量 · 「三日内」
-/
def check_6ee21cddb671_10 := remaining .day 3
theorem rule_6ee21cddb671_10 (used : Nat) :
    (∃ r : Int, check_6ee21cddb671_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6ee21cddb671_10 .day 2, check_6ee21cddb671_10 .day 3, check_6ee21cddb671_10 .day 4, check_6ee21cddb671_10 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文
第三十一条　违反本条例第八条第一款规定存在假冒专利的行为，或者违反第十六条规定的，由管理专利工作的部门依照有关法律法规处理。
违反本条例第八条第二款规定的，由管理专利工作的部门依照下列规定处理：
（一）为侵犯他人专利权的行为提供便利条件的，责令限期改正；
（二）明知他人实施假冒专利的行为，而为其提供便利条件的，责令立即停止该行为，没收违法所得，并可处违法所得三倍以下的罚款；没有违法所得的，可以处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_6ee21cddb671_31 := inBand 500000 3000000
theorem rule_6ee21cddb671_31 (fen : Nat) :
    check_6ee21cddb671_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6ee21cddb671_31 499999, check_6ee21cddb671_31 500000, check_6ee21cddb671_31 3000000, check_6ee21cddb671_31 3000001) =
    (false, true, true, false) := by decide

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文
第三十二条　认定专利侵权的行政裁决或者判决生效之后，侵权人再次侵犯同一专利权的，由管理专利工作的部门没收并销毁侵权物品，没收违法所得，并可处违法所得三倍以上五倍以下的罚款；没有违法所得的，可以处三万元以上五万元以下的罚款；情节严重的，可以处五万元以上十万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_6ee21cddb671_32 := inBand 3000000 5000000
theorem rule_6ee21cddb671_32 (fen : Nat) :
    check_6ee21cddb671_32 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_6ee21cddb671_32 2999999, check_6ee21cddb671_32 3000000, check_6ee21cddb671_32 5000000, check_6ee21cddb671_32 5000001) =
    (false, true, true, false) := by decide

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文
第三十三条　违反本条例第三十条第二款规定，不具有相应的执业资质或资格，以不正当手段招揽业务，出具虚假文件，与当事人串通牟取不正当利益，误导欺骗、胁迫当事人订立与专利有关的合同的，由管理专利工作的部门责令限期改正，没收违法所得，并可处违法所得三倍以上五倍以下的罚款；没有违法所得的，可以处三万元以上五万元以下的罚款；情节严重的，可以处五万元以上十万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_6ee21cddb671_33 := inBand 3000000 5000000
theorem rule_6ee21cddb671_33 (fen : Nat) :
    check_6ee21cddb671_33 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_6ee21cddb671_33 2999999, check_6ee21cddb671_33 3000000, check_6ee21cddb671_33 5000000, check_6ee21cddb671_33 5000001) =
    (false, true, true, false) := by decide

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文
第三十六条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_6ee21cddb671_36 := reached 20211101
theorem rule_6ee21cddb671_36 (d : Nat) (h : check_6ee21cddb671_36 d) (later : Nat) (le : d ≤ later) :
    check_6ee21cddb671_36 later := reached_later h le
example : ¬ check_6ee21cddb671_36 20211031 ∧ check_6ee21cddb671_36 20211101 := by
  unfold check_6ee21cddb671_36 reached
  decide

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文
第四条　常委会、专门委员会、工作委员会在立法工作中有下列情形之一的，可以举行听证会：
（一）对制定、修改或者废止汕头经济特区法规和汕头市地方性法规的必要性有较大争议的事项；
（二）法规案对公民、法人或者其他组织的权利和义务或对公共利益有较大影响，需要听取各方面意见的事项；
（三）法规案涉及的不同利益群体之间有明显利益冲突的事项；
（四）对法规案审议意见分歧较大，需要进一步收集信息、了解民意的事项；
（五）其他需要举行听证的事项。
任一情形 · 「常委会、专门委员会、工作委员会在立法工作中有下列情形之一的，可以举行听证会：」
-/
def check_273e78f1c4f8_4 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_273e78f1c4f8_4 (x1 x2 x3 x4 x5 : Bool) :
    check_273e78f1c4f8_4 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_273e78f1c4f8_4, and_assoc]
example : (check_273e78f1c4f8_4 false false false false false, check_273e78f1c4f8_4 false false false false true, check_273e78f1c4f8_4 true false false false false) =
    (false, true, true) := by decide

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文
第二十三条　有下列情形之一的，可以延期举行听证会：
（一）主要的陈述人没有出席听证会的；
（二）需要增加新的陈述人的；
（三）其他需要延期的情况。
任一情形 · 「有下列情形之一的，可以延期举行听证会：」
-/
def check_273e78f1c4f8_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_273e78f1c4f8_23 (x1 x2 x3 : Bool) :
    check_273e78f1c4f8_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_273e78f1c4f8_23, and_assoc]
example : (check_273e78f1c4f8_23 false false false, check_273e78f1c4f8_23 false false true, check_273e78f1c4f8_23 true false false) =
    (false, true, true) := by decide

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文
第三十五条　本条例自2004年1月1日起施行。
施行日 · 「本条例自2004年1月1日起施行。」
-/
def check_273e78f1c4f8_35 := reached 20040101
theorem rule_273e78f1c4f8_35 (d : Nat) (h : check_273e78f1c4f8_35 d) (later : Nat) (le : d ≤ later) :
    check_273e78f1c4f8_35 later := reached_later h le
example : ¬ check_273e78f1c4f8_35 20031231 ∧ check_273e78f1c4f8_35 20040101 := by
  unfold check_273e78f1c4f8_35 reached
  decide

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文
第五十五条　本规则自2023年10月1日起施行。
施行日 · 「本规则自2023年10月1日起施行。」
-/
def check_bc010170df86_55 := reached 20231001
theorem rule_bc010170df86_55 (d : Nat) (h : check_bc010170df86_55 d) (later : Nat) (le : d ≤ later) :
    check_bc010170df86_55 later := reached_later h le
example : ¬ check_bc010170df86_55 20230930 ∧ check_bc010170df86_55 20231001 := by
  unfold check_bc010170df86_55 reached
  decide

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文
第二十五条　有下列情形之一的，由生态环境保护综合执法部门责令改正，处一万元以上十万元以下罚款；拒不改正的，可以责令暂停施工：
（一）违反本条例第十一条第一款规定，在噪声敏感建筑物集中区域内进行产生噪声污染的建筑施工作业的；
（二）违反本条例第十二条第二款规定，中等学校招生考试、高等学校招生统一考试等特殊活动期间在生态环境主管部门划定的时间和区域内进行产生噪声污染的建筑施工作业的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5c10fbd45c80_25 := inBand 1000000 10000000
theorem rule_5c10fbd45c80_25 (fen : Nat) :
    check_5c10fbd45c80_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5c10fbd45c80_25 999999, check_5c10fbd45c80_25 1000000, check_5c10fbd45c80_25 10000000, check_5c10fbd45c80_25 10000001) =
    (false, true, true, false) := by decide

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文
第二十七条　违反本条例第十七条规定，造成噪声污染的，由生态环境保护综合执法部门责令改正，处五千元以上五万元以下罚款；拒不改正的，处五万元以上二十万元以下罚款，并可以报经有批准权的人民政府批准，责令停业。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_5c10fbd45c80_27 := inBand 500000 5000000
theorem rule_5c10fbd45c80_27 (fen : Nat) :
    check_5c10fbd45c80_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5c10fbd45c80_27 499999, check_5c10fbd45c80_27 500000, check_5c10fbd45c80_27 5000000, check_5c10fbd45c80_27 5000001) =
    (false, true, true, false) := by decide

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文
第二十八条　有下列情形之一的，由公安机关责令改正，拒不改正的，处以警告，并按照以下规定罚款：
（一）违反本条例第十四条第二款规定，擅自安装、使用警报器的，依法强制拆除，予以收缴，处二千元罚款；
（二）违反本条例第十八条第一、二款和第二十条、第二十一条规定，造成噪声污染的，对个人可处二百元以上一千元以下罚款，对单位可处二千元以上二万元以下罚款；
（三）违反本条例第十九条规定，法定休息日、节假日的全天和禁止时段内，在住宅区、文教区和疗养区从事产生噪声污染的室内装修、家具加工、装卸货物等活动，或者禁止时段内在住宅区进行产生噪声的机动车维修作业的，对个人可处二百元以上一千元以下罚款，对单位可处二千元以上二万元以下罚款；
（四）违反本条例第二十二条规定，住宅区停车场的经营管理单位未采取措施防止机动车噪声对周围居民的正常生活造成影响的，可处二千元以上二万元以下罚款。
任一情形 · 「有下列情形之一的，由公安机关责令改正，拒不改正的，处以警告，并按照以下规定罚款：」
-/
def check_5c10fbd45c80_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5c10fbd45c80_28 (x1 x2 x3 x4 : Bool) :
    check_5c10fbd45c80_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5c10fbd45c80_28, and_assoc]
example : (check_5c10fbd45c80_28 false false false false, check_5c10fbd45c80_28 false false false true, check_5c10fbd45c80_28 true false false false) =
    (false, true, true) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第二十二条　禁止下列危害公共供水设施的行为：
（一）损毁或者擅自启闭公共供水设施、消火栓；
（二）占压、掩埋、覆盖公共供水设施；
（三）将避雷装置和电器地线连接在公共供水设施上；
（四）将非城市供水管网与公共供水设施连接；
（五）在公共供水设施的安全保护范围内，从事挖坑取土、堆放物品或者修建建（构）筑物等活动；
（六）法律、法规禁止的其他危害公共供水设施的行为。
禁止行为 · 「禁止下列危害公共供水设施的行为：」
-/
def check_1483ca679844_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1483ca679844_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1483ca679844_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1483ca679844_22, and_assoc]
example : (check_1483ca679844_22 false false false false false false, check_1483ca679844_22 false false false false false true, check_1483ca679844_22 true false false false false false) =
    (false, true, true) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第四十一条　用户发现结算水表损坏的，应当及时告知供水企业，供水企业应当在四十八小时内派员到现场处理并重新安装结算水表；因用户的责任造成结算水表损坏的，重新安装结算水表的费用由用户承担。
用户对结算水表准确度有异议的，可以向供水企业提出校表要求，供水企业应当在五日内与用户共同委托有资质的计量检定机构校验。校验合格的，用户应当承担校验费并按照结算水表计量的用水量交纳水费；校验不合格的，供水企业应当承担校验费和超出规定误差标准的用水水费。
日数余量 · 「五日内」
-/
def check_1483ca679844_41 := remaining .day 5
theorem rule_1483ca679844_41 (used : Nat) :
    (∃ r : Int, check_1483ca679844_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_1483ca679844_41 .day 4, check_1483ca679844_41 .day 5, check_1483ca679844_41 .day 6, check_1483ca679844_41 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第四十三条　用户应当按照供用水合同的约定向供水企业交纳水费；无正当理由不交纳的，供水企业可以向用户发出催交水费通知书，并按照合同约定收取违约金；发出水费催交通知书后超过三十日仍不交纳的，供水企业可以依法对居民用户采取停止供水或者限时供水措施，对非居民用户采取停水措施。限时供水或者停止供水的，供水企业应当提前四十八小时通知用户并报告城市供水行政主管部门。用户足额补交欠费及违约金后，供水企业应当及时恢复供水，最长不超过二十四小时。
用户对限时供水或者停水措施有异议的，可以向城市供水行政主管部门投诉，城市供水行政主管部门应当在一日内给予答复。
日数余量 · 「一日内」
-/
def check_1483ca679844_43 := remaining .day 1
theorem rule_1483ca679844_43 (used : Nat) :
    (∃ r : Int, check_1483ca679844_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (check_1483ca679844_43 .day 0, check_1483ca679844_43 .day 1, check_1483ca679844_43 .day 2, check_1483ca679844_43 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第五十六条　市、区（县）人民政府应当建立节约用水奖励制度，对有下列情形之一的单位和个人，予以表彰或者奖励：
（一）重点单位用户实际用水量长期低于用水计划的；
（二）供水企业供水损耗明显低于国家标准的；
（三）在污水、再生水、海水和雨水利用工作中做出显著成绩的；
（四）研究推广节约用水技术、工艺、设备、器具等有突出贡献的；
（五）在节约用水宣传、管理工作中表现突出的；
（六）对严重浪费用水和擅自取水行为予以举报和制止，经查证属实的。
任一情形 · 「市、区（县）人民政府应当建立节约用水奖励制度，对有下列情形之一的单位和个人，予以表彰或者奖励：」
-/
def check_1483ca679844_56 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1483ca679844_56 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1483ca679844_56 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1483ca679844_56, and_assoc]
example : (check_1483ca679844_56 false false false false false false, check_1483ca679844_56 false false false false false true, check_1483ca679844_56 true false false false false false) =
    (false, true, true) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第六十三条　供水企业违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令改正；拒不改正的，处五千元以上三万元以下罚款；情节严重的，报经县级以上人民政府批准，可以责令停业整顿：
（一）违反本条例第十四条，未按期检查、维修和更新改造其管理维护的供水设施，造成供水设施不能安全运行的；
（二）违反本条例第二十六条，未做好供水水质检测；供水水质不符合标准或者存在安全隐患，未采取相应措施的；
（三）违反本条例第二十八条，未做好水压监测，供水管网压力不符合标准的；
（四）违反本条例第三十条、第三十一条，暂停供水或者降低水压，未采取临时供水措施，未通知受影响用户的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_1483ca679844_63 := inBand 500000 3000000
theorem rule_1483ca679844_63 (fen : Nat) :
    check_1483ca679844_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_1483ca679844_63 499999, check_1483ca679844_63 500000, check_1483ca679844_63 3000000, check_1483ca679844_63 3000001) =
    (false, true, true, false) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第六十四条　供水企业违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令改正；拒不改正的，处五千元以上三万元以下罚款：
（一）违反本条例第二十五条，原水水质不符合标准或者存在安全隐患，未及时采取相应措施的；
（二）违反本条例第二十九条，未经批准擅自停业、歇业，对用户的用水需求未采取妥善处理措施的；
（三）违反本条例第三十三条，未履行普遍提供供水服务义务，未向社会公布办理服务手续有关事项的；
（四）违反本条例第四十条第一款，未对安装的结算水表进行管理维护、检查和更换的；
（五）违反本条例第五十九条，发生城市供水重大突发事件，不配合供水管制措施的；
（六）违反本条例第六十一条第二款，未制定应急预案，落实应急保障措施的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_1483ca679844_64 := inBand 500000 3000000
theorem rule_1483ca679844_64 (fen : Nat) :
    check_1483ca679844_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_1483ca679844_64 499999, check_1483ca679844_64 500000, check_1483ca679844_64 3000000, check_1483ca679844_64 3000001) =
    (false, true, true, false) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第六十五条　供水企业违反本条例规定，有下列行为之一的，由卫生、质量技术监督、价格和安全生产监督等行政管理部门依照有关法律法规处理：
（一）违反本条例第二十七条，未为直接从事供水工作的人员建立健康档案并定期组织体检的；
（二）违反本条例第三十九条，结算水表未经法定或者授权的计量检定机构检定合格并加封的；
（三）违反本条例第四十二条第一款，未按政府依法制定的供水价格收取水费的；
（四）违反本条例第六十二条，未落实安全生产责任制，影响供水安全的。
任一情形 · 「供水企业违反本条例规定，有下列行为之一的，由卫生、质量技术监督、价格和安全生产监督等行政管理部门依照有关法律法规处理：」
-/
def check_1483ca679844_65 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1483ca679844_65 (x1 x2 x3 x4 : Bool) :
    check_1483ca679844_65 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1483ca679844_65, and_assoc]
example : (check_1483ca679844_65 false false false false, check_1483ca679844_65 false false false true, check_1483ca679844_65 true false false false) =
    (false, true, true) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第六十六条　建设单位违反本条例第十一条第二款规定，城市供水设施未经验收投入使用的，由建设行政管理部门责令补办验收手续；拒不补办验收手续或者经验收不合格的，责令限期整改，并可处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_1483ca679844_66 := inBand 1000000 3000000
theorem rule_1483ca679844_66 (fen : Nat) :
    check_1483ca679844_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1483ca679844_66 999999, check_1483ca679844_66 1000000, check_1483ca679844_66 3000000, check_1483ca679844_66 3000001) =
    (false, true, true, false) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第六十七条　二次供水设施管理单位违反本条例第十七条规定，有下列行为之一的，由城市供水行政主管部门责令改正，并可处三千元以上二万元以下罚款：
（一）二次供水水质、水压不符合标准的；
（二）二次供水设施发生故障不及时维修的；
（三）未按照规定对二次供水设施进行清洗消毒的；
（四）二次供水设施未采取防污染措施的。
任一情形 · 「二次供水设施管理单位违反本条例第十七条规定，有下列行为之一的，由城市供水行政主管部门责令改正，并可处三千元以上二万元以下罚款：」
-/
def check_1483ca679844_67 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1483ca679844_67 (x1 x2 x3 x4 : Bool) :
    check_1483ca679844_67 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1483ca679844_67, and_assoc]
example : (check_1483ca679844_67 false false false false, check_1483ca679844_67 false false false true, check_1483ca679844_67 true false false false) =
    (false, true, true) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第六十八条　单位和个人违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令限期恢复原状或者采取其他补救措施，并可处一千元以上一万元以下罚款，造成损失的，依法承担赔偿责任；逾期未恢复原状或者未采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法行为人承担：
（一）违反本条例第二十条，擅自改装、拆除或者迁移公共供水设施的；
（二）违反本条例第二十一条，擅自将自建供水管网系统与城市公共供水管网系统连接，或者擅自在公共供水管道上直接安装加压设备加压抽水的；
（三）违反本条例第二十二条，危害公共供水设施的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1483ca679844_68 := inBand 100000 1000000
theorem rule_1483ca679844_68 (fen : Nat) :
    check_1483ca679844_68 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1483ca679844_68 99999, check_1483ca679844_68 100000, check_1483ca679844_68 1000000, check_1483ca679844_68 1000001) =
    (false, true, true, false) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第六十九条　单位和个人违反本条例第四十六条规定，实施盗水或者违法供水行为的，由城市供水行政主管部门责令改正，并按其用水类别和用水量补交水费。
实施盗水或者违法供水行为，有违法所得且可以计算的，没收违法所得，并处违法所得三倍的罚款，但最高不得超过三万元；违法所得无法计算或者没有违法所得的，对居民用户处五百元以上一千元以下罚款，对非居民用户处应补交水费百分之三的罚款，但最高不得超过三万元；造成损失的，依法承担赔偿责任。
违反治安管理法律规定的，由公安行政管理部门依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_1483ca679844_69 := inBand 50000 100000
theorem rule_1483ca679844_69 (fen : Nat) :
    check_1483ca679844_69 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1483ca679844_69 49999, check_1483ca679844_69 50000, check_1483ca679844_69 100000, check_1483ca679844_69 100001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第十条　城市重点道路和重点区域临路的建筑物、构筑物需要与道路设分界的，应当按照规划要求采用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界，并保持整洁、美观；但军事、国家安全等具有保密要求的特殊单位，或者分界设施本身具有文物价值的除外。
禁止在城市重点道路和重点区域临路的建筑物、构筑物的门前、阳台外、窗户外、屋顶、遮阳物、外墙堆放、架设、搭建、吊挂影响城市容貌的物品。违反规定的，责令改正；拒不改正的，处二百元以上一千元以下罚款。
城市重点道路和重点区域的具体范围，由市容环境卫生行政主管部门会同自然资源、住房和城乡建设等部门划定，经本级人民政府同意后公布实施。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_e05c9160648f_10 := inBand 20000 100000
theorem rule_e05c9160648f_10 (fen : Nat) :
    check_e05c9160648f_10 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e05c9160648f_10 19999, check_e05c9160648f_10 20000, check_e05c9160648f_10 100000, check_e05c9160648f_10 100001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第十一条　除社会公共需要外，禁止在城市道路及其他公共场所的护栏、路牌、电杆、路灯杆等设施上吊挂、设置、晾晒物品。违反规定的，责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_e05c9160648f_11 := inBand 10000 50000
theorem rule_e05c9160648f_11 (fen : Nat) :
    check_e05c9160648f_11 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e05c9160648f_11 9999, check_e05c9160648f_11 10000, check_e05c9160648f_11 50000, check_e05c9160648f_11 50001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第十三条　在流动摊贩临时疏导区或者门前临时经营区开展经营活动的，应当按照规定的地点、时段、范围经营，保持经营区域卫生整洁。违反规定的，责令改正；拒不改正的，处一百元以上一千元以下罚款。
除本条例第十二条另有规定外，任何单位和个人不得占用街道两侧及其他公共场所开展经营活动，商场、门店的经营者不得超出经营场所的门、窗、外墙开展店外摆卖、经营。违反规定的，责令改正；拒不改正的，对个人处二百元以上一千元以下罚款，对单位处一千元以上五千元以下罚款，并可依法暂扣违法摆卖、经营的物品和实施违法行为的工具。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_e05c9160648f_13 := inBand 10000 100000
theorem rule_e05c9160648f_13 (fen : Nat) :
    check_e05c9160648f_13 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_e05c9160648f_13 9999, check_e05c9160648f_13 10000, check_e05c9160648f_13 100000, check_e05c9160648f_13 100001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第十四条　任何单位和个人不得擅自在城市道路及其他公共场所堆放物料，搭建建筑物、构筑物或者其他设施。申请在商业综合体、开放式商业街区自有用地（红线）范围内的公共场所临时堆放物料、搭建临时设施的，可采用告知承诺制。采用告知承诺制的，申请单位应当提前七个工作日向区（县）市容环境卫生行政主管部门提出申请，承诺履行市容环境卫生责任等管理要求，市容环境卫生主管部门应当当日审核并作出许可决定。违反规定擅自在城市道路及其他公共场所堆放物料、搭建临时设施的，责令改正；拒不改正的，处五千元以上三万元以下罚款。
经批准临时堆放物料和搭建临时设施的，应当保持周边环境卫生整洁，物料堆放整齐，设施符合城市容貌标准，到期后及时清理堆放物料以及拆除设施。在城市道路及其他公共场所依法设置的交通、电力、通信、邮政、消防、环卫、生活服务、文体休闲等公共设施，应当保持完好整洁、牢固安全，出现破损或者丢失的，产权人或者管理人应当及时维修、更换、清洗或者补设。违反规定的，责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_e05c9160648f_14 := inBand 500000 3000000
theorem rule_e05c9160648f_14 (fen : Nat) :
    check_e05c9160648f_14 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e05c9160648f_14 499999, check_e05c9160648f_14 500000, check_e05c9160648f_14 3000000, check_e05c9160648f_14 3000001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第十六条　任何单位和个人不得擅自在建筑物、构筑物或者其他设施上涂写、刻画、喷涂、张贴、张挂、胶贴，随意散发商业性广告和宣传品。违反规定的，责令改正，对个人处一百元以上五百元以下罚款，对单位处一千元以上五千元以下罚款。
镇人民政府（街道办事处）按照统一、规范、便民等原则，结合本地实际，在繁华路段、人口密集区域等适当地点设置公共信息栏，供单位和个人免费发布信息，并负责日常管理和保洁。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_e05c9160648f_16 := inBand 10000 50000
theorem rule_e05c9160648f_16 (fen : Nat) :
    check_e05c9160648f_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e05c9160648f_16 9999, check_e05c9160648f_16 10000, check_e05c9160648f_16 50000, check_e05c9160648f_16 50001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第十七条　户外广告设施和招牌的设置，应当符合有关法律、法规的规定。
不属于户外广告设施或者招牌的牌匾、标识、标语、电子显示屏（牌）、灯箱、画廊、橱窗、告示栏、宣传栏（牌）、实物造型等户外设施，应当按照规范设置，保持牢固安全、整洁美观，照明和显亮设施功能完好，不残损；出现画面污损、字体残缺、灯光显示不完整等影响市容情形的，产权人或者管理人应当及时修复。
在建筑物、构筑物或者其他设施上利用条幅、彩旗、气球、充气式装置、实物造型等载体形式设置标语、宣传品的，应当经区（县）市容环境卫生行政主管部门批准并遵守以下规定：
（一）按照批准的范围、地点、数量、规格、内容和期限设置；
（二）保持整洁美观、字迹清晰，无破损、无残缺，到期及时拆除。
违反本条第二款或者第三款规定的，责令改正；拒不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_e05c9160648f_17 := inBand 50000 300000
theorem rule_e05c9160648f_17 (fen : Nat) :
    check_e05c9160648f_17 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_e05c9160648f_17 49999, check_e05c9160648f_17 50000, check_e05c9160648f_17 300000, check_e05c9160648f_17 300001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第十八条　本市对租赁自行车实行总量调控和分区管理，并通过公开、公平方式确定租赁自行车经营者的车辆投放数额，具体办法由市人民政府另行制定。
因重要活动、重要节假日、重大险情及自然灾害期间等特殊情况，出现大量堆积的租赁自行车未及时有效处置，对人民群众生产生活和生命健康安全造成影响的，市容环境卫生行政主管部门可以依法进行应急处置。
租赁自行车经营者未取得投放数额或者超额投放租赁人力自行车的，市人民政府确定的租赁自行车行政主管部门可以约谈经营者，责令其限期改正；逾期未改正的，处一万元以上十万元以下罚款，并可没收违规投放的车辆。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e05c9160648f_18 := inBand 1000000 10000000
theorem rule_e05c9160648f_18 (fen : Nat) :
    check_e05c9160648f_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e05c9160648f_18 999999, check_e05c9160648f_18 1000000, check_e05c9160648f_18 10000000, check_e05c9160648f_18 10000001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第十九条　施工单位经批准进行城市道路改建、扩建以及开挖道路等施工作业的，应当及时清理污物以保持周围环境整洁，修复路面以保持与周围容貌相协调，作业完毕后应当及时拆除、清理临时设施。违反规定的，责令改正，并可处一千元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e05c9160648f_19 := inBand 100000 500000
theorem rule_e05c9160648f_19 (fen : Nat) :
    check_e05c9160648f_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e05c9160648f_19 99999, check_e05c9160648f_19 100000, check_e05c9160648f_19 500000, check_e05c9160648f_19 500001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第二十条　停车设施的产权人或者管理人应当保持场内环境卫生整洁，采取地面硬化或者设置车辆冲洗装置等措施，防止车辆车身、底盘以及车轮带泥上路。违反规定的，责令改正，并处五百元以上三千元以下罚款；情节严重的，处三千元以上一万元以下罚款。
运输散装物料或者流体物料的车辆，应当保持车身、底盘以及车轮整洁，采用密闭方式运送或者采取其他措施防止物料遗撒。违反规定的，责令改正，并处二千元以上二万元以下罚款；拒不改正的，市容环境卫生行政主管部门可以将车辆信息抄送公安机关交通管理部门依法处理。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_e05c9160648f_20 := inBand 50000 300000
theorem rule_e05c9160648f_20 (fen : Nat) :
    check_e05c9160648f_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_e05c9160648f_20 49999, check_e05c9160648f_20 50000, check_e05c9160648f_20 300000, check_e05c9160648f_20 300001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第二十二条　环境卫生责任区的责任人应当履行下列环境卫生责任：
（一）保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无杂草，无蚊蝇孳生地；
（二）按照规定设置环境卫生设施，并保持整洁、完好；
（三）保持水域水体清洁，水面无漂浮物聚集；
（四）按照本市“门前三包”区域责任制的规定履行环境卫生责任。
责任人应当制止、劝阻责任区内违反环境卫生管理规定的行为；制止、劝阻无效的，有权要求市容环境卫生行政主管部门查处。
责任人不履行责任的或者履行责任未达到要求的，责令改正；拒不改正的，对个人处二百元以上五百元以下罚款，对单位处五百元以上二千元以下罚款；情节严重的，对个人处五百元以上一千元以下罚款，对单位处二千元以上五千元以下罚款。
国家机关、社会团体、事业单位不履行环境卫生责任或者履行责任未达到要求的，市容环境卫生行政主管部门可以向其上级主管部门通报，并建议对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_e05c9160648f_22 := inBand 20000 50000
theorem rule_e05c9160648f_22 (fen : Nat) :
    check_e05c9160648f_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_e05c9160648f_22 19999, check_e05c9160648f_22 20000, check_e05c9160648f_22 50000, check_e05c9160648f_22 50001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第二十三条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔瓜果皮核、纸屑、烟蒂、饮料罐、口香糖以及各种食品包装物等废弃物；
（三）乱倒垃圾、污水、污油、粪便，乱扔动物尸体等；
（四）在露天场地或者垃圾收集容器内焚烧树叶或其他产生烟尘污染的废弃物；
（五）向排水检查井、雨水口、排水明渠或者水体等清扫垃圾、污水；
（六）法律、法规规定的其他影响环境卫生的行为。
违反前款第一、二项规定的，责令改正，并可处一百元以上一千元以下罚款；违反前款第三、四、五项规定的，依照相关法律、法规的规定处理。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_e05c9160648f_23 := inBand 10000 100000
theorem rule_e05c9160648f_23 (fen : Nat) :
    check_e05c9160648f_23 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_e05c9160648f_23 9999, check_e05c9160648f_23 10000, check_e05c9160648f_23 100000, check_e05c9160648f_23 100001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第二十四条　空调器的冷却水应当接入排水系统，不得凌空排放。违反规定的，责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_e05c9160648f_24 := inBand 10000 50000
theorem rule_e05c9160648f_24 (fen : Nat) :
    check_e05c9160648f_24 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e05c9160648f_24 9999, check_e05c9160648f_24 10000, check_e05c9160648f_24 50000, check_e05c9160648f_24 50001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第二十五条　从事废旧物品收购、存储等易对环境卫生产生影响的经营活动的经营者，应当保持经营场所周围环境卫生整洁，采取措施防止废旧物品向外散落。违反规定的，责令改正；拒不改正的，处五百元以上二千元以下罚款。
集贸市场和其他商品交易市场的经营者应当配备适当的保洁人员，保持经营场所的环境卫生整洁，垃圾日产日清，无满冒外溢，并要求场所内的经营者保持摊位、经营场地周围的整洁，自备生活垃圾容器。违反规定的，责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e05c9160648f_25 := inBand 50000 200000
theorem rule_e05c9160648f_25 (fen : Nat) :
    check_e05c9160648f_25 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e05c9160648f_25 49999, check_e05c9160648f_25 50000, check_e05c9160648f_25 200000, check_e05c9160648f_25 200001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第二十七条　建筑工程施工单位应当遵守环境保护和环境卫生等法律、法规的规定，防止污染环境。
施工单位应当按照规定设置厕所、盥洗设施等临时设施，并做好卫生防疫工作；工程竣工后，应当及时平整建设工地，拆除临时设施。违反规定的，责令改正；拒不改正的，处二千元以上五千元以下罚款。
暂时不能开工的建设用地等空地，土地使用权人应当在地块四周设置实体围墙或者硬质围挡，其高度、形式和外墙色彩应当符合城市容貌标准。围蔽设施内不得积存垃圾等杂物，并对裸露地面进行覆盖；超过三个月的，应当进行绿化、铺装或者遮盖。违反规定的，责令改正，并处一万元以上十万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_e05c9160648f_27 := inBand 200000 500000
theorem rule_e05c9160648f_27 (fen : Nat) :
    check_e05c9160648f_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_e05c9160648f_27 199999, check_e05c9160648f_27 200000, check_e05c9160648f_27 500000, check_e05c9160648f_27 500001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第二十九条　机场、车站、码头、城市轨道交通设施和住宅小区、工业（产业）园区、公园、广场、影剧院、体育场（馆）、展览展销场馆、图书馆、学校、医院、宾馆、大型商场、旅游景点等场所，建设单位应当按照有关规定和标准配套建设、设置环境卫生设施。违反规定的，责令改正，并处一千元以上五千元以下罚款。其中，属于《中华人民共和国生态环境法典》规定的生态环境保护设施的，按照《中华人民共和国生态环境法典》规定进行处罚。
配套建设的环境卫生设施应当与主体工程同时设计、同时施工、同时验收、同时交付使用，所需费用纳入建设工程概算，设计方案应当征求市容环境卫生行政主管部门的意见。
配套建设的环境卫生设施，经验收合格后方可投入使用。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e05c9160648f_29 := inBand 100000 500000
theorem rule_e05c9160648f_29 (fen : Nat) :
    check_e05c9160648f_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e05c9160648f_29 99999, check_e05c9160648f_29 100000, check_e05c9160648f_29 500000, check_e05c9160648f_29 500001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第三十二条　任何单位和个人不得占用、损毁、迁移环境卫生设施或者改变其用途，不得擅自关闭、闲置或者拆除环境卫生设施。违反规定的，责令改正，并可处五百元以上三千元以下罚款；情节严重的，处一万元以上五万元以下罚款。
因建设等特殊原因确需关闭、闲置或者拆除环境卫生设施的，应当提交过渡或者拆迁、补建方案，经市容环境卫生行政主管部门核准后实施，并采取防止污染环境的措施；费用由产权人或者管理人承担。
涉及关闭、闲置或者拆除生活垃圾处理设施、场所的，按照《中华人民共和国生态环境法典》规定执行。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_e05c9160648f_32 := inBand 50000 300000
theorem rule_e05c9160648f_32 (fen : Nat) :
    check_e05c9160648f_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_e05c9160648f_32 49999, check_e05c9160648f_32 50000, check_e05c9160648f_32 300000, check_e05c9160648f_32 300001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第三十四条　鼓励兴办市容环境卫生作业服务企业，逐步实行市容环境卫生作业服务的专业化、社会化、市场化。
从事城市生活垃圾经营性清扫、收集、运输、处置等服务的，应当具备国家规定的条件并经市容环境卫生行政主管部门批准。违反规定的，责令改正，并对个人处五百元以上二千元以下罚款，对单位处三万元的罚款。
城市生活垃圾运输车辆由市容环境卫生行政主管部门核发准运证后，方可运输生活垃圾。违反规定的，对车主处以每车次二千元以上一万元以下罚款，但罚款总额不得超过三万元。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e05c9160648f_34 := inBand 50000 200000
theorem rule_e05c9160648f_34 (fen : Nat) :
    check_e05c9160648f_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e05c9160648f_34 49999, check_e05c9160648f_34 50000, check_e05c9160648f_34 200000, check_e05c9160648f_34 200001) =
    (false, true, true, false) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文
第三十五条　市容环境卫生作业服务项目可以根据实际需要和作业服务企业的资质条件，依法确定承包人。
承包人不得将承包的作业服务项目转包。违反规定的，发包单位可以终止作业服务项目的承包。
市容环境卫生作业服务企业应当按照国家和行业作业标准，改善环卫工人的工作条件，提供必要的劳动防护用品。
市容环境卫生作业服务企业应当实行用工实名制管理并设立环卫工人工资专用账户，保障环卫工人劳动报酬权益。违反规定的，责令改正；拒不改正的，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_e05c9160648f_35 := inBand 3000000 5000000
theorem rule_e05c9160648f_35 (fen : Nat) :
    check_e05c9160648f_35 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_e05c9160648f_35 2999999, check_e05c9160648f_35 3000000, check_e05c9160648f_35 5000000, check_e05c9160648f_35 5000001) =
    (false, true, true, false) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第十七条　在城市道路设施管理范围内，禁止下列行为：
（一）擅自在道路上建设建筑物、构筑物；
（二）擅自改变道路结构；
（三）利用桥梁、涵洞（箱涵）等设施进行牵引、吊装；
（四）撞击损坏桥梁、涵洞（箱涵）等设施；
（五）在桥梁上架设压力在4公斤／平方厘米（0.4兆帕）以上的燃气管道、10千伏以上的架空高压电力线和其他易燃易爆管线；
（六）在桥梁或者非指定的道路上试刹车，或者在人行天桥上驾驶摩托车；
（七）碾压道路边石；
（八）直接在道路上搅拌水泥沙浆、混凝土和其他拌合物；
（九）其他侵占、损害城市道路设施的行为。
禁止行为 · 「在城市道路设施管理范围内，禁止下列行为：」
-/
def check_cd6c3d1270a5_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_cd6c3d1270a5_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_cd6c3d1270a5_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_cd6c3d1270a5_17, and_assoc]
example : (check_cd6c3d1270a5_17 false false false false false false false false false, check_cd6c3d1270a5_17 false false false false false false false false true, check_cd6c3d1270a5_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第二十五条　在城市排水设施管理范围内，禁止下列行为：
（一）堵塞、破坏、填埋、盗窃城市排水设施；
（二）向城市排水设施排放腐蚀性物质、剧毒物质、易燃易爆物质、废气或者废弃物；
（三）将水泥沙浆、混凝土和其他拌合物排入雨水、污水管内；
（四）搭建各类妨碍排水设施正常使用和安全的建筑物、构筑物；
（五）在沟渠及其保护区范围内采掘沙石土、开荒种地或者堆放物料；
（六）擅自接驳、占压排水设施；
（七）擅自将雨水、污水管混接排水；
（八）其他侵占、损害城市排水设施的行为。
禁止行为 · 「在城市排水设施管理范围内，禁止下列行为：」
-/
def check_cd6c3d1270a5_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_cd6c3d1270a5_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_cd6c3d1270a5_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_cd6c3d1270a5_25, and_assoc]
example : (check_cd6c3d1270a5_25 false false false false false false false false, check_cd6c3d1270a5_25 false false false false false false false true, check_cd6c3d1270a5_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第二十九条　在城市道路照明设施管理范围内，禁止下列行为：
（一）擅自在城市道路照明设施周围堆放杂物、挖坑取土、搭建建筑物和构筑物，妨碍照明设施正常维护和安全运行；
（二）擅自接用城市道路照明设施电源；
（三）擅自占用城市道路照明设施；
（四）损坏城市道路照明设施；
（五）盗窃城市道路照明设施；
（六）其他侵占、损害城市道路照明设施的行为。
禁止行为 · 「在城市道路照明设施管理范围内，禁止下列行为：」
-/
def check_cd6c3d1270a5_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cd6c3d1270a5_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cd6c3d1270a5_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cd6c3d1270a5_29, and_assoc]
example : (check_cd6c3d1270a5_29 false false false false false false, check_cd6c3d1270a5_29 false false false false false true, check_cd6c3d1270a5_29 true false false false false false) =
    (false, true, true) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第三十三条　违反本条例第十三条规定，设置在市政设施上的检查井、沟井盖等各类附属设施出现破损、移位或者丢失，有关产权人或者使用管理人未及时修复、正位或者补缺的，责令限期改正；逾期未改正的，代为修复、正位或者补缺，所需费用由违法行为人承担，并可处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_cd6c3d1270a5_33 := inBand 50000 300000
theorem rule_cd6c3d1270a5_33 (fen : Nat) :
    check_cd6c3d1270a5_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_cd6c3d1270a5_33 49999, check_cd6c3d1270a5_33 50000, check_cd6c3d1270a5_33 300000, check_cd6c3d1270a5_33 300001) =
    (false, true, true, false) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第三十四条　违反本条例第十五条规定，擅自利用市政设施建设各类管线、杆线或者设置广告架、灯箱等设施的，责令限期改正；逾期未改正的，强制停止建设或者强制拆除，所需费用由违法行为人承担，并可处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_cd6c3d1270a5_34 := inBand 50000 500000
theorem rule_cd6c3d1270a5_34 (fen : Nat) :
    check_cd6c3d1270a5_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_cd6c3d1270a5_34 49999, check_cd6c3d1270a5_34 50000, check_cd6c3d1270a5_34 500000, check_cd6c3d1270a5_34 500001) =
    (false, true, true, false) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第三十五条　违反本条例第十六条规定，建设施工单位在毗邻市政设施的建设工程施工时没有采取必要的安全防范措施的，责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_cd6c3d1270a5_35 := inBand 50000 200000
theorem rule_cd6c3d1270a5_35 (fen : Nat) :
    check_cd6c3d1270a5_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_cd6c3d1270a5_35 49999, check_cd6c3d1270a5_35 50000, check_cd6c3d1270a5_35 200000, check_cd6c3d1270a5_35 200001) =
    (false, true, true, false) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第三十六条　违反本条例第十七条规定，有下列情形之一的，责令限期改正；逾期未改正的，按照以下规定处理：
（一）违反第（一）项规定，擅自在道路上建设建筑物、构筑物的，强制停止建设或者强制拆除，所需费用由违法行为人承担，并可处三百元以上三千元以下罚款；
（二）违反第（二）项至第（五）项规定，擅自改变道路结构，或者利用桥梁、涵洞（箱涵）等设施进行牵引、吊装，撞击损坏桥梁、涵洞（箱涵）等设施，或者在桥梁上架设压力在4公斤／平方厘米（0.4兆帕）以上的燃气管道、10千伏以上的架空高压电力线和其他易燃易爆管线的，处五百元以上二千元以下罚款；
（三）违反第（六）项至第（九）项规定，在桥梁或者非指定的道路上试刹车，或者在人行天桥上驾驶摩托车，或者碾压道路边石，或者直接在道路上搅拌水泥沙浆、混凝土和其他拌合物，或者从事其他侵占、损害城市道路设施行为的，处二百元以上五百元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_cd6c3d1270a5_36 := inBand 30000 300000
theorem rule_cd6c3d1270a5_36 (fen : Nat) :
    check_cd6c3d1270a5_36 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_cd6c3d1270a5_36 29999, check_cd6c3d1270a5_36 30000, check_cd6c3d1270a5_36 300000, check_cd6c3d1270a5_36 300001) =
    (false, true, true, false) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第三十七条　违反本条例第十八条规定，履带车、铁轮车或者超重、超高、超长、超宽车辆擅自在城市道路行驶的，责令停止行驶，并可处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_cd6c3d1270a5_37 := inBand 50000 200000
theorem rule_cd6c3d1270a5_37 (fen : Nat) :
    check_cd6c3d1270a5_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_cd6c3d1270a5_37 49999, check_cd6c3d1270a5_37 50000, check_cd6c3d1270a5_37 200000, check_cd6c3d1270a5_37 200001) =
    (false, true, true, false) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第三十八条　违反本条例第十九条第二（项）规定，擅自在桥梁施工控制范围内从事河道疏浚、挖掘、打桩、地下管道顶进、爆破等作业的，责令限期改正，并可处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_cd6c3d1270a5_38 := inBand 1000000 2000000
theorem rule_cd6c3d1270a5_38 (fen : Nat) :
    check_cd6c3d1270a5_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_cd6c3d1270a5_38 999999, check_cd6c3d1270a5_38 1000000, check_cd6c3d1270a5_38 2000000, check_cd6c3d1270a5_38 2000001) =
    (false, true, true, false) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第三十九条　违反本条例第二十条第一款、第二十一条第二款规定，擅自占用或者挖掘道路，或者挖掘道路不办理批准手续的，责令限期改正，并可处一千元以上五千元以下罚款。违反第二十二条第（一）项的，责令限期改正，并可处五百元以上三千元以下罚款；违反第二十二条第（二）至第（十）项规定之一的，责令限期改正，并可处一千元以上五千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_cd6c3d1270a5_39 := inBand 50000 300000
theorem rule_cd6c3d1270a5_39 (fen : Nat) :
    check_cd6c3d1270a5_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_cd6c3d1270a5_39 49999, check_cd6c3d1270a5_39 50000, check_cd6c3d1270a5_39 300000, check_cd6c3d1270a5_39 300001) =
    (false, true, true, false) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第四十二条　违反本条例第二十九条规定，实施侵占、损害城市道路照明设施的行为的，责令限期改正，并可处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_cd6c3d1270a5_42 := inBand 20000 100000
theorem rule_cd6c3d1270a5_42 (fen : Nat) :
    check_cd6c3d1270a5_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cd6c3d1270a5_42 19999, check_cd6c3d1270a5_42 20000, check_cd6c3d1270a5_42 100000, check_cd6c3d1270a5_42 100001) =
    (false, true, true, false) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文
第四十三条　违反本条例第二十六条、第三十条规定，未经市政设施管理行政主管部门批准，擅自拆除、迁移、改动城市排水设施或者城市道路照明设施的，责令限期恢复原状或者采取其他补救措施，并可处五百元以上三千元以下罚款；逾期未恢复原状或者未采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法行为人承担。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_cd6c3d1270a5_43 := inBand 50000 300000
theorem rule_cd6c3d1270a5_43 (fen : Nat) :
    check_cd6c3d1270a5_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_cd6c3d1270a5_43 49999, check_cd6c3d1270a5_43 50000, check_cd6c3d1270a5_43 300000, check_cd6c3d1270a5_43 300001) =
    (false, true, true, false) := by decide

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文
第三十一条　违反本条例第八条、第十条、第十二条规定，不按规定火化遗体，或者擅自将遗体运往市外或者从医疗卫生机构、殡仪馆运出，或者故意拖延时间超过停尸时限的，由民政部门责令限期火化；逾期不火化的，由民政部门对丧事承办人或直接责任人员处以五百元以上二千元以下罚款，并强制将遗体火化，所需费用由被执行人承担。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_f739e30f605d_31 := inBand 50000 200000
theorem rule_f739e30f605d_31 (fen : Nat) :
    check_f739e30f605d_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_f739e30f605d_31 49999, check_f739e30f605d_31 50000, check_f739e30f605d_31 200000, check_f739e30f605d_31 200001) =
    (false, true, true, false) := by decide

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文
第三十二条　违反本条例第十三条、第十四条规定，伪造、变卖火化证明或实施其他欺骗行为，或者违法焚化遗体的，由民政部门责令改正，没收违法所得，可以并处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_f739e30f605d_32 := inBand 100000 300000
theorem rule_f739e30f605d_32 (fen : Nat) :
    check_f739e30f605d_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_f739e30f605d_32 99999, check_f739e30f605d_32 100000, check_f739e30f605d_32 300000, check_f739e30f605d_32 300001) =
    (false, true, true, false) := by decide

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文
第三十四条　违反本条例第二十三条、第二十五条规定，擅自将公益性公墓改为经营性公墓，或者非法买卖、出租、转让墓穴或骨灰存放格位的，由民政部门会同工商部门责令限期改正，没收违法所得，可以并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f739e30f605d_34 := inBand 1000000 3000000
theorem rule_f739e30f605d_34 (fen : Nat) :
    check_f739e30f605d_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f739e30f605d_34 999999, check_f739e30f605d_34 1000000, check_f739e30f605d_34 3000000, check_f739e30f605d_34 3000001) =
    (false, true, true, false) := by decide

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文
第三十六条　违反本条例第二十九条规定，为应当火化的遗体进行土葬提供运输工具的，由交通部门没收违法所得，暂扣营运证一个月，并对直接责任人员处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_f739e30f605d_36 := inBand 50000 100000
theorem rule_f739e30f605d_36 (fen : Nat) :
    check_f739e30f605d_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f739e30f605d_36 49999, check_f739e30f605d_36 50000, check_f739e30f605d_36 100000, check_f739e30f605d_36 100001) =
    (false, true, true, false) := by decide

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文
第二十六条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_9eb90714e863_26 := reached 20220101
theorem rule_9eb90714e863_26 (d : Nat) (h : check_9eb90714e863_26 d) (later : Nat) (le : d ≤ later) :
    check_9eb90714e863_26 later := reached_later h le
example : ¬ check_9eb90714e863_26 20211231 ∧ check_9eb90714e863_26 20220101 := by
  unfold check_9eb90714e863_26 reached
  decide

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文
第二十三条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_ec445cf7a004_23 := reached 20230501
theorem rule_ec445cf7a004_23 (d : Nat) (h : check_ec445cf7a004_23 d) (later : Nat) (le : d ≤ later) :
    check_ec445cf7a004_23 later := reached_later h le
example : ¬ check_ec445cf7a004_23 20230430 ∧ check_ec445cf7a004_23 20230501 := by
  unfold check_ec445cf7a004_23 reached
  decide

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文
第二十四条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_35bcfddca7e8_24 := reached 20250901
theorem rule_35bcfddca7e8_24 (d : Nat) (h : check_35bcfddca7e8_24 d) (later : Nat) (le : d ≤ later) :
    check_35bcfddca7e8_24 later := reached_later h le
example : ¬ check_35bcfddca7e8_24 20250831 ∧ check_35bcfddca7e8_24 20250901 := by
  unfold check_35bcfddca7e8_24 reached
  decide

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文
第二十五条　经批准铺设海底电缆管道的，电力设施建设单位应当遵守通航安全管理的有关规定，并在铺设竣工后90日内将海底电缆管道的路线图、位置表等注册登记资料报送海洋行政管理部门备案，同时抄送海事管理机构。
日数余量 · 「90日内」
-/
def check_efe8b96558f0_25 := remaining .day 90
theorem rule_efe8b96558f0_25 (used : Nat) :
    (∃ r : Int, check_efe8b96558f0_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_efe8b96558f0_25 .day 89, check_efe8b96558f0_25 .day 90, check_efe8b96558f0_25 .day 91, check_efe8b96558f0_25 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文
第五十一条　违反本条例第四十条、第四十一条、第四十二条、第四十三条、第四十四条规定的，由电力行政主管部门责令其限期改正；情节严重的，对个人处以一千元以上一万元以下罚款，对单位处以一万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_efe8b96558f0_51 := inBand 100000 1000000
theorem rule_efe8b96558f0_51 (fen : Nat) :
    check_efe8b96558f0_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_efe8b96558f0_51 99999, check_efe8b96558f0_51 100000, check_efe8b96558f0_51 1000000, check_efe8b96558f0_51 1000001) =
    (false, true, true, false) := by decide

/- 《汕头市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4e57e3335c5
原文
第八条　本规定自2022年8月1日起施行。
施行日 · 「本规定自2022年8月1日起施行。」
-/
def check_e5b85123e41a_8 := reached 20220801
theorem rule_e5b85123e41a_8 (d : Nat) (h : check_e5b85123e41a_8 d) (later : Nat) (le : d ≤ later) :
    check_e5b85123e41a_8 later := reached_later h le
example : ¬ check_e5b85123e41a_8 20220731 ∧ check_e5b85123e41a_8 20220801 := by
  unfold check_e5b85123e41a_8 reached
  decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文
第五十三条　市人民代表大会及其常务委员会制定的汕头市法规经表决通过后，常务委员会应当在三十日内报请广东省人民代表大会常务委员会批准，报请批准的报告应当附法规文本及其说明。
汕头市法规报经广东省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布，并在公布后的十五日内将公告、法规文本及说明送省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_93fd6904b1ab_53 := remaining .day 30
theorem rule_93fd6904b1ab_53 (used : Nat) :
    (∃ r : Int, check_93fd6904b1ab_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_93fd6904b1ab_53 .day 29, check_93fd6904b1ab_53 .day 30, check_93fd6904b1ab_53 .day 31, check_93fd6904b1ab_53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文
第五十四条　市人民代表大会及其常务委员会制定的汕头经济特区法规经表决通过后，分别由大会主席团和常务委员会发布公告予以公布。常务委员会应当在汕头经济特区法规公布后的三十日内，将公告、法规文本和有关材料报全国人民代表大会常务委员会、国务院和广东省人民代表大会常务委员会备案。报送备案时，应当说明对法律、行政法规、广东省地方性法规作出变通的情况。
日数余量 · 「三十日内」
-/
def check_93fd6904b1ab_54 := remaining .day 30
theorem rule_93fd6904b1ab_54 (used : Nat) :
    (∃ r : Int, check_93fd6904b1ab_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_93fd6904b1ab_54 .day 29, check_93fd6904b1ab_54 .day 30, check_93fd6904b1ab_54 .day 31, check_93fd6904b1ab_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文
第六十条　汕头市法规解释，应当在解释作出后的十五日内报广东省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_93fd6904b1ab_60 := remaining .day 15
theorem rule_93fd6904b1ab_60 (used : Nat) :
    (∃ r : Int, check_93fd6904b1ab_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_93fd6904b1ab_60 .day 14, check_93fd6904b1ab_60 .day 15, check_93fd6904b1ab_60 .day 16, check_93fd6904b1ab_60 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文
第六十二条　法规明确要求有关单位对专门事项作出配套规定的，有关单位应当自法规施行之日起一年内作出规定，自颁布之日起三十日内报常务委员会备案。法规对配套的具体规定制定期限另有规定的，从其规定。
有关单位未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
日数余量 · 「自颁布之日起三十日内」
-/
def check_93fd6904b1ab_62 := remaining .day 30
theorem rule_93fd6904b1ab_62 (used : Nat) :
    (∃ r : Int, check_93fd6904b1ab_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_93fd6904b1ab_62 .day 29, check_93fd6904b1ab_62 .day 30, check_93fd6904b1ab_62 .day 31, check_93fd6904b1ab_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文
第八条　练江流域内的区人民政府及其部门有下列情形之一的，由市人民政府约谈区人民政府主要负责人，约谈情况向社会公开：
（一）贯彻执行练江流域水污染防治政策措施不力的；
（二）未完成水污染治理目标任务的；
（三）辖区内发生严重水污染事故或者对生态破坏事件处置不力的；
（四）其他依法应当约谈的情形。
任一情形 · 「练江流域内的区人民政府及其部门有下列情形之一的，由市人民政府约谈区人民政府主要负责人，约谈情况向社会公开：」
-/
def check_1a86ba00de2b_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1a86ba00de2b_8 (x1 x2 x3 x4 : Bool) :
    check_1a86ba00de2b_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1a86ba00de2b_8, and_assoc]
example : (check_1a86ba00de2b_8 false false false false, check_1a86ba00de2b_8 false false false true, check_1a86ba00de2b_8 true false false false) =
    (false, true, true) := by decide

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文
第十三条　行政执法机关应当严格执行重大行政处罚、重大行政强制、重大行政许可、普遍性行政检查以及委托执法等重大行政执法行为和行政执法事项的备案制度。
行政执法机关实施下列重大行政执法行为和重大行政执法事项的，应当自作出实施决定之日起十五个工作日内，将法律文书副本和相关材料复印件报送本级人民政府所属行政执法监督机构备案：
（一）责令停产停业；
（二）吊销许可证或者执照；
（三）较大数额罚款；
（四）责令拆除对公民、法人和其他组织的生活、生产有重大影响的建筑物、构筑物；
（五）决定劳动教养和处以十五日以上行政拘留；
（六）依法可以要求听证或者在本行政区域影响较大需要举行听证的行政执法行为；
（七）委托执法等重大行政执法事项；
（八）法律、法规、规章规定应当报送备案的其他重大行政执法行为和重大行政执法事项。
上级行政执法机关已对重大行政处罚、重大行政强制、重大行政许可、普遍性行政检查以及委托执法等重大行政执法行为和行政执法事项的标准作出规定的，行政执法机关应当将上述标准报送本级人民政府所属行政执法监督机构备案。
行政执法机关决定实施普遍性的现场行政检查的，应当在实施前将实施方案报送本级人民政府所属行政执法监督机构备案。
工作日数余量 · 「自作出实施决定之日起十五个工作日内」
-/
def check_b08768e9fe3f_13 := remaining .workday 15
theorem rule_b08768e9fe3f_13 (used : Nat) :
    (∃ r : Int, check_b08768e9fe3f_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_b08768e9fe3f_13 .workday 14, check_b08768e9fe3f_13 .workday 15, check_b08768e9fe3f_13 .workday 16, check_b08768e9fe3f_13 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文
第十四条　市、区（县）人民政府对报送备案的处罚决定，应当于收到备案报告之日起六十日内审查完毕。经审查发现有违反法律、法规、规章的，按《广东省各级人民政府行政执法监督条例》的规定处理。
日数余量 · 「六十日内」
-/
def check_b08768e9fe3f_14 := remaining .day 60
theorem rule_b08768e9fe3f_14 (used : Nat) :
    (∃ r : Int, check_b08768e9fe3f_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_b08768e9fe3f_14 .day 59, check_b08768e9fe3f_14 .day 60, check_b08768e9fe3f_14 .day 61, check_b08768e9fe3f_14 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文
第三十四条　行政执法监督机构在实施行政执法监督过程中，发现行政执法人员有下列行为之一的，可以暂扣其行政执法证件，并应当根据不同情况建议其所在行政执法机关给予批评教育、离岗培训、调离执法岗位的处理；依法应当给予行政处分的，建议有行政处分权的行政机关给予行政处分；构成犯罪的，移送司法机关依法追究刑事责任：
（一）不履行法定职责或者滥用职权、滥施处罚的；
（二）在行政执法工作中徇私枉法、索贿受贿，或者采取其他手段侵犯公民、法人和其他组织的合法权益的；
（三）对申诉、控告、检举者打击报复的；
（四）妨碍行政执法监督的；
（五）法律、法规规定的其他行为。
行政执法监督机构应当自暂扣行政执法证件之日起三个工作日内书面通知行政执法人员所在单位，并报市人民政府所属行政执法监督机构备案。市人民政府所属行政执法监督机构可以根据情况报请颁发行政执法证件的行政机关收缴行政执法证件。
暂扣行政执法证件的期限为十五日以上六个月以下。行政执法人员在被暂扣行政执法证件期间，不得从事行政执法活动。在被收缴行政执法证件之后，应当调离行政执法岗位。
工作日数余量 · 「自暂扣行政执法证件之日起三个工作日内」
-/
def check_b08768e9fe3f_34 := remaining .workday 3
theorem rule_b08768e9fe3f_34 (used : Nat) :
    (∃ r : Int, check_b08768e9fe3f_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_b08768e9fe3f_34 .workday 2, check_b08768e9fe3f_34 .workday 3, check_b08768e9fe3f_34 .workday 4, check_b08768e9fe3f_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文
第二十七条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_07793d49dbc8_27 := reached 20210301
theorem rule_07793d49dbc8_27 (d : Nat) (h : check_07793d49dbc8_27 d) (later : Nat) (le : d ≤ later) :
    check_07793d49dbc8_27 later := reached_later h le
example : ¬ check_07793d49dbc8_27 20210228 ∧ check_07793d49dbc8_27 20210301 := by
  unfold check_07793d49dbc8_27 reached
  decide

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文
第二十一条　青年志愿服务组织与青年志愿者之间、青年志愿服务组织与服务对象之间应当就志愿服务的主要内容协商一致。任何一方要求签订书面协议的，应当签订书面协议。
青年志愿服务组织安排青年志愿者从事青年志愿服务活动，有下列情形之一的，应当签订书面志愿服务协议：
（一）在人身安全、身心健康方面有较高风险的；
（二）连续三个月以上专职服务的；
（三）为大型社会公益活动提供志愿服务的；
（四）在本市行政区域以外开展青年志愿服务活动的；
（五）组织境外人员开展青年志愿服务活动的。
任一情形 · 「青年志愿服务组织安排青年志愿者从事青年志愿服务活动，有下列情形之一的，应当签订书面志愿服务协议：」
-/
def check_5c67d4ab7ea2_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5c67d4ab7ea2_21 (x1 x2 x3 x4 x5 : Bool) :
    check_5c67d4ab7ea2_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5c67d4ab7ea2_21, and_assoc]
example : (check_5c67d4ab7ea2_21 false false false false false, check_5c67d4ab7ea2_21 false false false false true, check_5c67d4ab7ea2_21 true false false false false) =
    (false, true, true) := by decide

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文
第十七条　用户对供电企业用电检查结果或者窃电量认定结果有异议的，可以在《用电检查结果通知书》发出之日起十日内向供电企业提出书面异议，或者向电力行政主管部门投诉，也可以向质量技术监督部门提出用电计量装置仲裁检定申请。逾期不提出异议的，视为认可供电企业用电检查结果或者窃电量认定结果。
日数余量 · 「十日内」
-/
def check_a2babab9d3f5_17 := remaining .day 10
theorem rule_a2babab9d3f5_17 (used : Nat) :
    (∃ r : Int, check_a2babab9d3f5_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a2babab9d3f5_17 .day 9, check_a2babab9d3f5_17 .day 10, check_a2babab9d3f5_17 .day 11, check_a2babab9d3f5_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文
第十八条　在不影响社会公共利益、不危害社会公共安全、不影响其他用户正常用电的前提下，用户有下列情形之一的，供电企业在通知用户后，可以中断供电：
（一）经用电检查人员制止仍不停止窃电行为的；
（二）窃电事实清楚，证据确凿，但拒绝确认的；
（三）拒绝或者逾期不补缴窃电电费及违约使用电费的；
（四）法律、法规、规章规定其他可以中断供电的。
用户对供电企业以窃电为由中断供电有异议的，可以向电力行政主管部门投诉。受理投诉的电力行政主管部门应当在三日内依法进行协调、处理。
日数余量 · 「三日内」
-/
def check_a2babab9d3f5_18 := remaining .day 3
theorem rule_a2babab9d3f5_18 (used : Nat) :
    (∃ r : Int, check_a2babab9d3f5_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a2babab9d3f5_18 .day 2, check_a2babab9d3f5_18 .day 3, check_a2babab9d3f5_18 .day 4, check_a2babab9d3f5_18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
