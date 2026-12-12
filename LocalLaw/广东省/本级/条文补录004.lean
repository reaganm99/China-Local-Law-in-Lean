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

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文
第六十条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_f0bfc5e30677_60 := reached 20211001
theorem rule_f0bfc5e30677_60 (d : Nat) (h : check_f0bfc5e30677_60 d) (later : Nat) (le : d ≤ later) :
    check_f0bfc5e30677_60 later := reached_later h le
example : ¬ check_f0bfc5e30677_60 20210930 ∧ check_f0bfc5e30677_60 20211001 := by
  unfold check_f0bfc5e30677_60 reached
  decide

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文
第八十三条　科技服务机构及其从业人员，应当遵守相关法律法规，按照公平竞争、平等互利和诚实信用的原则开展业务活动。
科技服务机构及其从业人员不得有下列行为：
（一）提供虚假的评估、检测结果或者鉴定结论；
（二）泄露当事人的商业秘密；
（三）欺骗委托人或者与一方当事人串通欺骗另一方当事人；
（四）损害国家利益或者社会公共利益的其他行为。
禁止行为 · 「科技服务机构及其从业人员不得有下列行为：」
-/
def check_85cd4dd0c58e_83 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_85cd4dd0c58e_83 (x1 x2 x3 x4 : Bool) :
    check_85cd4dd0c58e_83 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_85cd4dd0c58e_83, and_assoc]
example : (check_85cd4dd0c58e_83 false false false false, check_85cd4dd0c58e_83 false false false true, check_85cd4dd0c58e_83 true false false false) =
    (false, true, true) := by decide

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文
第二十三条　房地产经纪机构未按照规定报送租赁房屋治安信息的，由公安机关处五百元以上一千元以下罚款；情节较轻的，处警告或者五百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d6857baa7519_23 := inBand 50000 100000
theorem rule_d6857baa7519_23 (fen : Nat) :
    check_d6857baa7519_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d6857baa7519_23 49999, check_d6857baa7519_23 50000, check_d6857baa7519_23 100000, check_d6857baa7519_23 100001) =
    (false, true, true, false) := by decide

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文
第二十四条　未落实本规定第十六条规定的治安防范措施的，由公安机关责令限期改正，可以给予警告；逾期未改正的，处一千元以上二千元以下罚款。
未落实本规定第十七条规定的治安防范措施的，由公安机关责令限期改正，可以给予警告；逾期未改正的，按照下列规定处罚：
（一）未落实二十四小时专职人员管理或者来访人员登记制度的，处一千元以上二千元以下罚款；
（二）未落实未成年人保护措施的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_d6857baa7519_24 := inBand 200000 500000
theorem rule_d6857baa7519_24 (fen : Nat) :
    check_d6857baa7519_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_d6857baa7519_24 199999, check_d6857baa7519_24 200000, check_d6857baa7519_24 500000, check_d6857baa7519_24 500001) =
    (false, true, true, false) := by decide

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文
第六十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_200647ffa78f_63 := reached 20260101
theorem rule_200647ffa78f_63 (d : Nat) (h : check_200647ffa78f_63 d) (later : Nat) (le : d ≤ later) :
    check_200647ffa78f_63 later := reached_later h le
example : ¬ check_200647ffa78f_63 20251231 ∧ check_200647ffa78f_63 20260101 := by
  unfold check_200647ffa78f_63 reached
  decide

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文
第二十七条　有下列情形之一，由省人民政府药品监督管理部门、卫生健康主管部门按照职责分工采取告诫、约谈、责令改正等措施：
（一）指定医疗机构不再具备本条例第六条规定条件的；
（二）药械经营企业不再具备本条例第十一条规定条件的；
（三）指定医疗机构违反本条例第十五条、第十六条规定的；
（四）指定医疗机构无正当理由，连续两年未提出急需港澳药械进口申请的；
（五）药械经营企业、指定医疗机构未建立并实施急需港澳药械进货查验和追溯制度的。
任一情形 · 「有下列情形之一，由省人民政府药品监督管理部门、卫生健康主管部门按照职责分工采取告诫、约谈、责令改正等措施：」
-/
def check_8311c39bb2bf_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8311c39bb2bf_27 (x1 x2 x3 x4 x5 : Bool) :
    check_8311c39bb2bf_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8311c39bb2bf_27, and_assoc]
example : (check_8311c39bb2bf_27 false false false false false, check_8311c39bb2bf_27 false false false false true, check_8311c39bb2bf_27 true false false false false) =
    (false, true, true) := by decide

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文
第三十条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_8311c39bb2bf_30 := reached 20241201
theorem rule_8311c39bb2bf_30 (d : Nat) (h : check_8311c39bb2bf_30 d) (later : Nat) (le : d ≤ later) :
    check_8311c39bb2bf_30 later := reached_later h le
example : ¬ check_8311c39bb2bf_30 20241130 ∧ check_8311c39bb2bf_30 20241201 := by
  unfold check_8311c39bb2bf_30 reached
  decide

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文
第二十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_d237fbc480b7_29 := reached 20230101
theorem rule_d237fbc480b7_29 (d : Nat) (h : check_d237fbc480b7_29 d) (later : Nat) (le : d ≤ later) :
    check_d237fbc480b7_29 later := reached_later h le
example : ¬ check_d237fbc480b7_29 20221231 ∧ check_d237fbc480b7_29 20230101 := by
  unfold check_d237fbc480b7_29 reached
  decide

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文
第二十一条　政府粮食储备由负责本级政府粮食储备的企业或者其他组织承储；需要委托其他具备条件的企业或者其他组织承储的，应当通过招标的方式确定。
承储政府粮食储备的企业或者其他组织，应当具备下列条件：
（一）仓库容量和布局达到规定标准和要求；
（二）具有粮食保管、通风、进出仓、虫害防治等仓储设施，并符合国家和省规定的技术规范；
（三）具备符合国家和省规定的粮食质量检测能力和对粮食储存温度、水分、虫害状况等进行监测的条件；
（四）具有经过专业培训的粮食保管、质量检验等管理技术人员；
（五）经营管理和信誉良好，且无严重违法经营记录；
（六）国家和省规定的其他条件。
全部条件 · 「承储政府粮食储备的企业或者其他组织，应当具备下列条件：」
-/
def check_456221371312_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_456221371312_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_456221371312_21 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_456221371312_21, and_assoc]
example : (check_456221371312_21 true true true true true true, check_456221371312_21 true true true true true false, check_456221371312_21 false true true true true true) =
    (true, false, false) := by decide

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文
第二十三条　有下列情形之一的，可以动用政府粮食储备：
（一）本行政区域市场粮食供给明显紧张，或者市场粮食价格出现异常波动；
（二）发生自然灾害或者其他突发事件，需要动用政府粮食储备应急；
（三）县级以上人民政府认为需要动用政府粮食储备的其他情形。
任一情形 · 「有下列情形之一的，可以动用政府粮食储备：」
-/
def check_456221371312_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_456221371312_23 (x1 x2 x3 : Bool) :
    check_456221371312_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_456221371312_23, and_assoc]
example : (check_456221371312_23 false false false, check_456221371312_23 false false true, check_456221371312_23 true false false) =
    (false, true, true) := by decide

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文
第四十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_456221371312_45 := reached 20260101
theorem rule_456221371312_45 (d : Nat) (h : check_456221371312_45 d) (later : Nat) (le : d ≤ later) :
    check_456221371312_45 later := reached_later h le
example : ¬ check_456221371312_45 20251231 ∧ check_456221371312_45 20260101 := by
  unfold check_456221371312_45 reached
  decide

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文
第二十五条　任何组织和个人不得有下列行为：
（一）阻碍红十字会工作人员依法履行职责；
（二）制造、发布、传播涉及红十字会的虚假信息；
（三）冒用、滥用、篡改红十字标志和名称；
（四）利用红十字标志和名称或者容易导致混淆的标志和名称牟利。
禁止行为 · 「任何组织和个人不得有下列行为：」
-/
def check_fc2036c8f60a_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fc2036c8f60a_25 (x1 x2 x3 x4 : Bool) :
    check_fc2036c8f60a_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fc2036c8f60a_25, and_assoc]
example : (check_fc2036c8f60a_25 false false false false, check_fc2036c8f60a_25 false false false true, check_fc2036c8f60a_25 true false false false) =
    (false, true, true) := by decide

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文
第四十条　本条例自2019年5月8日起施行。
施行日 · 「本条例自2019年5月8日起施行。」
-/
def check_fc2036c8f60a_40 := reached 20190508
theorem rule_fc2036c8f60a_40 (d : Nat) (h : check_fc2036c8f60a_40 d) (later : Nat) (le : d ≤ later) :
    check_fc2036c8f60a_40 later := reached_later h le
example : ¬ check_fc2036c8f60a_40 20190507 ∧ check_fc2036c8f60a_40 20190508 := by
  unfold check_fc2036c8f60a_40 reached
  decide

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文
第五十八条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_dcad5e46f835_58 := reached 20180901
theorem rule_dcad5e46f835_58 (d : Nat) (h : check_dcad5e46f835_58 d) (later : Nat) (le : d ≤ later) :
    check_dcad5e46f835_58 later := reached_later h le
example : ¬ check_dcad5e46f835_58 20180831 ∧ check_dcad5e46f835_58 20180901 := by
  unfold check_dcad5e46f835_58 reached
  decide

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文
第五十一条　违反本条例第十一条第二款规定，阻碍或者拒绝接受节能监督检查的，由县级以上节能行政主管部门或者节能监察机构予以警告，责令改正，逾期不改的，处五千元以上一万元以下的罚款；违反《中华人民共和国治安管理处罚法》的，由公安部门依法处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_50409fafc431_51 := inBand 500000 1000000
theorem rule_50409fafc431_51 (fen : Nat) :
    check_50409fafc431_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_50409fafc431_51 499999, check_50409fafc431_51 500000, check_50409fafc431_51 1000000, check_50409fafc431_51 1000001) =
    (false, true, true, false) := by decide

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文
第五十二条　违反本条例第十八条第三款规定，单位产品能耗超过规定能耗限额标准或者能耗限额的，责令限期治理；逾期不治理，或者在限期内经治理仍达不到要求的，由县级以上节能行政主管部门或者节能监察机构处三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_50409fafc431_52 := inBand 3000000 5000000
theorem rule_50409fafc431_52 (fen : Nat) :
    check_50409fafc431_52 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_50409fafc431_52 2999999, check_50409fafc431_52 3000000, check_50409fafc431_52 5000000, check_50409fafc431_52 5000001) =
    (false, true, true, false) := by decide

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文
第五十四条　违反本条例第三十五条、第三十六条第二款规定，重点用能单位不按规定编制节能规划、节能计划，开展能源审计的，由节能行政主管部门或者节能监察机构责令限期改正；逾期不改的，处一万元以上五万元以下的罚款，并对不开展能源审计的实施强制审计。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_50409fafc431_54 := inBand 1000000 5000000
theorem rule_50409fafc431_54 (fen : Nat) :
    check_50409fafc431_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_50409fafc431_54 999999, check_50409fafc431_54 1000000, check_50409fafc431_54 5000000, check_50409fafc431_54 5000001) =
    (false, true, true, false) := by decide

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文
第五十五条　违反本条例第三十六条第一款规定，重点用能单位节能管理制度不健全、节能措施不落实、能源利用效率低的，由节能行政主管部门或者节能监察机构责令限期整改；不按规定整改或者整改没有达到要求的，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_50409fafc431_55 := inBand 10000000 30000000
theorem rule_50409fafc431_55 (fen : Nat) :
    check_50409fafc431_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_50409fafc431_55 9999999, check_50409fafc431_55 10000000, check_50409fafc431_55 30000000, check_50409fafc431_55 30000001) =
    (false, true, true, false) := by decide

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文
第三十三条　违反本条例规定，不按照投入品的国家和地方标准以及安全使用规定使用投入品的，由县级以上人民政府农业（果业）行政主管部门责令改正，给予警告，并处三千元以上三万元以下罚款。法律、行政法规对违法使用投入品的法律责任另有规定的，从其规定。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_d7155a6f3d66_33 := inBand 300000 3000000
theorem rule_d7155a6f3d66_33 (fen : Nat) :
    check_d7155a6f3d66_33 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_d7155a6f3d66_33 299999, check_d7155a6f3d66_33 300000, check_d7155a6f3d66_33 3000000, check_d7155a6f3d66_33 3000001) =
    (false, true, true, false) := by decide

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文
第三十四条　违反本条例规定，使用保鲜剂、防腐剂、着色剂等添加剂、添加物或者使用危害荔枝果品质量安全的方法和手段贮藏、运输、加工果品的，由农业、市场监督管理部门依据各自职责，责令停止违法行为，对被污染的果品进行无害化处理，对不能进行无害化处理的监督销毁；没收违法所得，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d7155a6f3d66_34 := inBand 500000 2000000
theorem rule_d7155a6f3d66_34 (fen : Nat) :
    check_d7155a6f3d66_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d7155a6f3d66_34 499999, check_d7155a6f3d66_34 500000, check_d7155a6f3d66_34 2000000, check_d7155a6f3d66_34 2000001) =
    (false, true, true, false) := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第十一条　申请成立行业协会，发起人应当先向登记管理机关提出筹备申请。
申请筹备成立行业协会必须有八个以上的发起人。发起人必须是持有营业执照、有连续两年以上良好经营记录的经济组织。
申请筹备行业协会，发起人应当向登记管理机关提交以下文件材料：
（一）申请书；
（二）发起人的基本情况、营业执照和经营情况证明；
（三）章程草案。
登记管理机关自收到发起人的申请之日起三十日内依法作出准予或者不准予筹备的决定；决定不准予筹备的，应当向发起人书面说明理由。
日数余量 · 「自收到发起人的申请之日起三十日内」
-/
def check_1ed78d4841c5_11 := remaining .day 30
theorem rule_1ed78d4841c5_11 (used : Nat) :
    (∃ r : Int, check_1ed78d4841c5_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1ed78d4841c5_11 .day 29, check_1ed78d4841c5_11 .day 30, check_1ed78d4841c5_11 .day 31, check_1ed78d4841c5_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第十四条　成立行业协会，发起人应当向登记管理机关申请注册登记，并在筹备大会结束后十五日内向登记管理机关提交下列材料：
（一）申请书；
（二）协会章程；
（三）验资报告、住所的有关证明；
（四）筹备大会的会议纪要；
（五）会员、会长、副会长、理事、监事、秘书长名册；
（六）其他相关材料。
登记管理机关应当自收到前款所列全部有效文件之日起三十日内，作出准予或者不准予登记的决定。准予登记的，发给《社会团体法人登记证书》；不准予登记的，应当书面说明理由。
行业协会根据章程规定设立分支机构、代表机构的，应当向登记管理机关申请注册登记。
日数余量 · 「十五日内」
-/
def check_1ed78d4841c5_14 := remaining .day 15
theorem rule_1ed78d4841c5_14 (used : Nat) :
    (∃ r : Int, check_1ed78d4841c5_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1ed78d4841c5_14 .day 14, check_1ed78d4841c5_14 .day 15, check_1ed78d4841c5_14 .day 16, check_1ed78d4841c5_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第十五条　行业协会的登记事项需要变更或者章程需要修改的，按章程的规定进行变更或者修改后，行业协会应当在三十日内向登记管理机关申请变更登记。
日数余量 · 「三十日内」
-/
def check_1ed78d4841c5_15 := remaining .day 30
theorem rule_1ed78d4841c5_15 (used : Nat) :
    (∃ r : Int, check_1ed78d4841c5_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1ed78d4841c5_15 .day 29, check_1ed78d4841c5_15 .day 30, check_1ed78d4841c5_15 .day 31, check_1ed78d4841c5_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第二十八条　行业协会不得有下列行为：
（一）利用制定行业规则或者其他方式垄断市场，妨碍公平竞争，损害消费者、非会员的合法权益或者社会公共利益；
（二）采取维持价格、市场分割等方式限制会员开展正当的经营活动或者参与其他社会活动；
（三）在会员之间实施歧视性待遇；
（四）违反法律、法规和章程的规定向会员收费或者摊派；
（五）未经法律、法规授权或者委托而行使公共行政管理职能；
（六）法律、法规禁止的其他行为。
禁止行为 · 「行业协会不得有下列行为：」
-/
def check_1ed78d4841c5_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1ed78d4841c5_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1ed78d4841c5_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1ed78d4841c5_28, and_assoc]
example : (check_1ed78d4841c5_28 false false false false false false, check_1ed78d4841c5_28 false false false false false true, check_1ed78d4841c5_28 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第三十四条　行业协会有下列情形之一的，登记管理机关应当撤销登记：
（一）弄虚作假骗取登记的；
（二）内部组织机构不健全、管理混乱的；
（三）超过十二个月未开展活动的；
（四）符合注销条件，不按照本条例的规定办理注销登记仍继续开展活动的。
任一情形 · 「行业协会有下列情形之一的，登记管理机关应当撤销登记：」
-/
def check_1ed78d4841c5_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1ed78d4841c5_34 (x1 x2 x3 x4 : Bool) :
    check_1ed78d4841c5_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1ed78d4841c5_34, and_assoc]
example : (check_1ed78d4841c5_34 false false false false, check_1ed78d4841c5_34 false false false true, check_1ed78d4841c5_34 true false false false) =
    (false, true, true) := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第三十五条　行业协会有下列情形之一的，由登记管理机关给予警告并责令其限期改正，逾期不改正的，由登记管理机关撤销登记：
（一）不依法办理变更登记的；
（二）未经登记设立分支机构、代表机构的；
（三）拒不接受或者不按照规定接受监督检查的；
（四）违反本条例其他行为的。
任一情形 · 「行业协会有下列情形之一的，由登记管理机关给予警告并责令其限期改正，逾期不改正的，由登记管理机关撤销登记：」
-/
def check_1ed78d4841c5_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1ed78d4841c5_35 (x1 x2 x3 x4 : Bool) :
    check_1ed78d4841c5_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1ed78d4841c5_35, and_assoc]
example : (check_1ed78d4841c5_35 false false false false, check_1ed78d4841c5_35 false false false true, check_1ed78d4841c5_35 true false false false) =
    (false, true, true) := by decide

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文
第二十二条　本条例自2020年4月1日起施行。
施行日 · 「本条例自2020年4月1日起施行。」
-/
def check_89d8cbfbea7f_22 := reached 20200401
theorem rule_89d8cbfbea7f_22 (d : Nat) (h : check_89d8cbfbea7f_22 d) (later : Nat) (le : d ≤ later) :
    check_89d8cbfbea7f_22 later := reached_later h le
example : ¬ check_89d8cbfbea7f_22 20200331 ∧ check_89d8cbfbea7f_22 20200401 := by
  unfold check_89d8cbfbea7f_22 reached
  decide

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文
第三十四条　行政执法主体应当自收到《行政执法督察决定书》之日起立即执行，并在三十日内向发出决定的政府法制机构报送执行情况。
日数余量 · 「三十日内」
-/
def check_c63a87e21e80_34 := remaining .day 30
theorem rule_c63a87e21e80_34 (used : Nat) :
    (∃ r : Int, check_c63a87e21e80_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c63a87e21e80_34 .day 29, check_c63a87e21e80_34 .day 30, check_c63a87e21e80_34 .day 31, check_c63a87e21e80_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文
第三十六条　行政执法监督过程中，发现地方性法规、政府规章和规范性文件有下列情形之一的，应当及时向地方性法规、政府规章和规范性文件的制定机关提出修改或者废止建议：
（一）与上位法相抵触的；
（二）国家政策重大调整，与之不相适应的；
（三）没有达到预期效果或者不适应经济社会发展要求的；
（四）其他原因需要修改或者废止的。
任一情形 · 「行政执法监督过程中，发现地方性法规、政府规章和规范性文件有下列情形之一的，应当及时向地方性法规、政府规章和规范性文件的制定机关提出修改或者废止建议：」
-/
def check_c63a87e21e80_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c63a87e21e80_36 (x1 x2 x3 x4 : Bool) :
    check_c63a87e21e80_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c63a87e21e80_36, and_assoc]
example : (check_c63a87e21e80_36 false false false false, check_c63a87e21e80_36 false false false true, check_c63a87e21e80_36 true false false false) =
    (false, true, true) := by decide

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文
第十条　行政执法人员应当具备下列条件：
（一）属于本单位在编在职人员；
（二）熟悉相关法律、法规、规章和行政执法业务；
（三）具有良好的品行；
（四）具有正常履行职责的身体条件；
（五）具有符合职位要求的文化程度。
全部条件 · 「行政执法人员应当具备下列条件：」
-/
def check_42a641fe546f_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_42a641fe546f_10 (x1 x2 x3 x4 x5 : Bool) :
    check_42a641fe546f_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_42a641fe546f_10, and_assoc]
example : (check_42a641fe546f_10 true true true true true, check_42a641fe546f_10 true true true true false, check_42a641fe546f_10 false true true true true) =
    (true, false, false) := by decide

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文
第十六条　行政执法人员实施行政执法有下列情形之一的，应当自行回避，当事人亦有权以口头或者书面方式申请其回避：
（一）是行政执法事项当事人或者其近亲属的；
（二）与行政执法事项有利害关系的；
（三）与行政执法事项当事人有其他关系，可能影响公正执法的。
行政执法主体对当事人提出的回避申请，应当在申请提出之日起三个工作日内作出决定。
在回避决定作出之前，被申请回避的行政执法人员应当暂停参加与申请回避事项有关的行政执法工作，但需要采取紧急措施的除外。
工作日数余量 · 「三个工作日内」
-/
def check_42a641fe546f_16 := remaining .workday 3
theorem rule_42a641fe546f_16 (used : Nat) :
    (∃ r : Int, check_42a641fe546f_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_42a641fe546f_16 .workday 2, check_42a641fe546f_16 .workday 3, check_42a641fe546f_16 .workday 4, check_42a641fe546f_16 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文
第二十一条　行政执法主体之间应当相互协助；对不属于本单位管辖的执法事项，应当在七个工作日内移送有管辖权的机关或者组织。法律、法规另有规定的，从其规定。
行政执法主体之间对行政执法管辖有争议的，应当报请共同的上一级行政机关协调决定。
各级人民政府所属部门在实施法律、法规、规章过程中产生争议的，由同级人民政府法制工作机构负责协调，报本级人民政府或者上一级人民政府法制工作机构处理。
工作日数余量 · 「七个工作日内」
-/
def check_42a641fe546f_21 := remaining .workday 7
theorem rule_42a641fe546f_21 (used : Nat) :
    (∃ r : Int, check_42a641fe546f_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_42a641fe546f_21 .workday 6, check_42a641fe546f_21 .workday 7, check_42a641fe546f_21 .workday 8, check_42a641fe546f_21 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文
第三十条　被评议考核单位或者行政执法人员对评议考核结果有异议的，可以自收到评议考核结果之日起十五日内向负责评议考核的行政机关提出书面申诉，负责评议考核的行政机关应当组织复查，并自收到申诉之日起三十日内将复查结果书面通知申诉单位或者个人。
日数余量 · 「自收到评议考核结果之日起十五日内」
-/
def check_42a641fe546f_30 := remaining .day 15
theorem rule_42a641fe546f_30 (used : Nat) :
    (∃ r : Int, check_42a641fe546f_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_42a641fe546f_30 .day 14, check_42a641fe546f_30 .day 15, check_42a641fe546f_30 .day 16, check_42a641fe546f_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文
第四十一条　行政执法人员有下列行为之一的，应当追究行政执法责任：
（一）不按照规定持证上岗执法的；
（二）不依法履行岗位职责，玩忽职守、滥用行政执法权的；
（三）违反法定程序实施行政执法的；
（四）粗暴、野蛮执法的；
（五）对控告、检举的公民、法人或者其他组织打击报复的；
（六）在行政执法过程中，存在侵害国家利益、公共利益或者当事人合法权益的其他行为的。
任一情形 · 「行政执法人员有下列行为之一的，应当追究行政执法责任：」
-/
def check_42a641fe546f_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_42a641fe546f_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_42a641fe546f_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_42a641fe546f_41, and_assoc]
example : (check_42a641fe546f_41 false false false false false false, check_42a641fe546f_41 false false false false false true, check_42a641fe546f_41 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文
第四十七条　行政执法主体或者行政执法人员对行政执法责任处理决定不服的，可以自收到处理决定之日起三十日内向决定机关申请复核；对复核结果不服的，可以自接到复核决定之日起十五日内向复核机关的上一级行政机关提出申诉；也可以不经复核，自知道之日起三十日内直接向决定机关的上一级机关提出申诉。法律、法规另有规定的，从其规定。
复核、申诉期间不停止处理决定的执行。
日数余量 · 「自收到处理决定之日起三十日内」
-/
def check_42a641fe546f_47 := remaining .day 30
theorem rule_42a641fe546f_47 (used : Nat) :
    (∃ r : Int, check_42a641fe546f_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_42a641fe546f_47 .day 29, check_42a641fe546f_47 .day 30, check_42a641fe546f_47 .day 31, check_42a641fe546f_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文
第九条　行政许可事项有下列情形之一的，应当予以调整：
（一）设定依据已经被废止的，该行政许可事项予以废止；
（二）设定依据已经修改，或者上级人民政府及其有关部门、本级人民政府已经调整行政许可事项的，该行政许可事项应作相应调整；
（三）涉及多部门、多环节审批且相同或者相近的职能可以由一个部门承担，或者同一部门内行政许可事项的条件和要求相近可以整合的，该行政许可事项予以合并；
（四）上级行政机关实施的行政许可事项，由下级行政机关实施更方便有效的，该行政许可事项应当调整由下级行政机关实施；
（五）其他应当予以调整的情形。
任一情形 · 「行政许可事项有下列情形之一的，应当予以调整：」
-/
def check_dcb392ab084b_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dcb392ab084b_9 (x1 x2 x3 x4 x5 : Bool) :
    check_dcb392ab084b_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dcb392ab084b_9, and_assoc]
example : (check_dcb392ab084b_9 false false false false false, check_dcb392ab084b_9 false false false false true, check_dcb392ab084b_9 true false false false false) =
    (false, true, true) := by decide

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文
第十五条　见义勇为评定委员会应当自受理确认申请或者举荐之日起三十日内作出是否确认为见义勇为的书面决定；情况复杂的，经见义勇为评定委员会负责人批准，可以延长十五日，并告知申请人或者举荐人。公示时间、鉴定时间不计入确认时限。
见义勇为评定委员会确认为见义勇为的，由本级人民政府向见义勇为人员颁发见义勇为证书。见义勇为人员牺牲的，见义勇为证书由其继承人代为领取；无人领取的，由见义勇为评定委员会存档管理。见义勇为评定委员会未确认为见义勇为的，应当书面告知申请人或者举荐人，并说明理由。
见义勇为申请人或者举荐人对确认结果有异议的，可以自收到书面决定之日起三十日内向上一级人民政府见义勇为评定委员会申请复核，上一级人民政府见义勇为评定委员会应当自收到复核申请之日起六十日内作出复核结论，并书面告知申请人或者举荐人。
日数余量 · 「自受理确认申请或者举荐之日起三十日内」
-/
def check_7bee37c14c0c_15 := remaining .day 30
theorem rule_7bee37c14c0c_15 (used : Nat) :
    (∃ r : Int, check_7bee37c14c0c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7bee37c14c0c_15 .day 29, check_7bee37c14c0c_15 .day 30, check_7bee37c14c0c_15 .day 31, check_7bee37c14c0c_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文
第三十九条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_7bee37c14c0c_39 := reached 20250301
theorem rule_7bee37c14c0c_39 (d : Nat) (h : check_7bee37c14c0c_39 d) (later : Nat) (le : d ≤ later) :
    check_7bee37c14c0c_39 later := reached_later h le
example : ¬ check_7bee37c14c0c_39 20250228 ∧ check_7bee37c14c0c_39 20250301 := by
  unfold check_7bee37c14c0c_39 reached
  decide

/- 《广东省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e5addd50ec
原文
第四条　本规定自2020年10月1日起施行。
施行日 · 「本规定自2020年10月1日起施行。」
-/
def check_f6c9033a54ef_4 := reached 20201001
theorem rule_f6c9033a54ef_4 (d : Nat) (h : check_f6c9033a54ef_4 d) (later : Nat) (le : d ≤ later) :
    check_f6c9033a54ef_4 later := reached_later h le
example : ¬ check_f6c9033a54ef_4 20200930 ∧ check_f6c9033a54ef_4 20201001 := by
  unfold check_f6c9033a54ef_4 reached
  decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第十二条　申请非机动车登记的，应当提交非机动车所有人身份证明、车辆来历证明、合格证明或者进口凭证。申请残疾人机动轮椅车登记的，还应当提交县级以上残疾人联合会出具的残疾人下肢残疾证明。
已注册登记的非机动车所有权发生转移的，当事人应当携带本人身份证明和车辆、号牌、行驶证，到登记该非机动车的公安机关交通管理部门及时办理变更登记。
申请登记的电动自行车等安装有动力装置的非机动车，应当符合国家安全技术标准，并经检验合格。
公安机关交通管理部门应当自受理申请之日起三个工作日内完成非机动车登记审查工作，对符合条件的，应当发放非机动车登记证书、号牌和行驶证；对不符合条件的，应当向申请人说明不予登记的理由。登记只收取工本费用。
非机动车号牌、行驶证的式样由省人民政府公安机关交通管理部门规定并监制。
工作日数余量 · 「自受理申请之日起三个工作日内」
-/
def check_9798e26ad56c_12 := remaining .workday 3
theorem rule_9798e26ad56c_12 (used : Nat) :
    (∃ r : Int, check_9798e26ad56c_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_9798e26ad56c_12 .workday 2, check_9798e26ad56c_12 .workday 3, check_9798e26ad56c_12 .workday 4, check_9798e26ad56c_12 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第四十八条　有下列情形之一，当事人直接向保险公司报告的，保险公司应当依法理赔：
（一）当事人依法自行协商处理的交通事故；
（二）仅造成投保车辆损失的单方交通事故；
（三）车辆在道路以外通行时发生的事故。
任一情形 · 「有下列情形之一，当事人直接向保险公司报告的，保险公司应当依法理赔：」
-/
def check_9798e26ad56c_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9798e26ad56c_48 (x1 x2 x3 : Bool) :
    check_9798e26ad56c_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9798e26ad56c_48, and_assoc]
example : (check_9798e26ad56c_48 false false false, check_9798e26ad56c_48 false false true, check_9798e26ad56c_48 true false false) =
    (false, true, true) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第五十四条　交通警察在道路上执勤执法时，不得有下列行为：
（一）违法扣留车辆、机动车行驶证、驾驶证和机动车号牌；
（二）违反规定当场收缴罚款，依法当场收缴罚款但不开具罚款收据、不开具简易程序处罚决定或者不如实填写罚款金额；
（三） 利用职务便利索取、收受他人财物或者谋取其他利益；
（四）违法使用警报器、标志灯具；
（五）非执行紧急公务时拦截搭乘机动车；
（六）故意刁难违法行为人；
（七）因自身的过错与违法行为人或者群众发生纠纷或者冲突；
（八）从事非职责范围内的活动。
禁止行为 · 「交通警察在道路上执勤执法时，不得有下列行为：」
-/
def check_9798e26ad56c_54 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9798e26ad56c_54 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9798e26ad56c_54 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9798e26ad56c_54, and_assoc]
example : (check_9798e26ad56c_54 false false false false false false false false, check_9798e26ad56c_54 false false false false false false false true, check_9798e26ad56c_54 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第五十五条　行人、乘车人违反道路交通安全法律、行政法规和本条例关于道路通行规定的，处警告或者十元罚款。
非机动车驾驶人违反道路交通安全法律、行政法规和本条例关于道路通行规定的，处警告或者二十元罚款；但有下列行为之一的，责令改正，处警告或者五十元罚款：
（一）逆向行驶的；
（二）醉酒驾驶或者驾驭的；
（三）违反规定载人，或者行驶时速超过十五公里的；
（四）进入高速公路的；
（五）驾驶自行车、电动自行车、三轮车横过机动车道时未下车推行的；
（六）非下肢残疾人驾驶残疾人机动轮椅车的；
（七）自行车、三轮车加装动力装置的；
（八）
电动自行车等安装有动力装置的非机动车未依法登记，或者未按照规定悬挂号牌，或者未携带行驶证的；
（九）在划分机动车道、非机动车道和人行道的道路上未按照规定车道行驶的。
任一情形 · 「但有下列行为之一的，责令改正，处警告或者五十元罚款：」
-/
def check_9798e26ad56c_55 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_9798e26ad56c_55 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_9798e26ad56c_55 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_9798e26ad56c_55, and_assoc]
example : (check_9798e26ad56c_55 false false false false false false false false false, check_9798e26ad56c_55 false false false false false false false false true, check_9798e26ad56c_55 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第五十六条　驾驶机动车有下列行为之一的，责令改正，处警告或者五十元罚款：
（一）行经铁路道口或者渡口，未按照规定通行的；
（二）未避让正在作业的道路养护车、工程作业车的；
（三）未按照规定鸣喇叭示意的；
（四）在驾驶室的前后窗范围内悬挂、放置妨碍驾驶人视线物品的；
（五）行经漫水路或者漫水桥时未低速通过的；
（六）没有关好车门、车厢的；
（七）在没有划分机动车道、非机动车道和人行道的道路上行驶，未在道路中间通行的；
（八）违反警告标志、标线指示的。
任一情形 · 「驾驶机动车有下列行为之一的，责令改正，处警告或者五十元罚款：」
-/
def check_9798e26ad56c_56 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9798e26ad56c_56 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9798e26ad56c_56 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9798e26ad56c_56, and_assoc]
example : (check_9798e26ad56c_56 false false false false false false false false, check_9798e26ad56c_56 false false false false false false false true, check_9798e26ad56c_56 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文
第十三条　客运经营者应当保障运输安全和服务质量，在运输车辆显著位置挂放客运标志牌，不得有下列行为：
（一）不给予购票者票据；
（二）强迫旅客乘车；
（三）运行途中擅自将旅客交给他人运输、更换运输车辆；
（四）运行途中强迫、诱骗旅客下车；
（五）运行途中非法揽客；
（六）阻碍其他经营者的正常经营活动。
禁止行为 · 「客运经营者应当保障运输安全和服务质量，在运输车辆显著位置挂放客运标志牌，不得有下列行为：」
-/
def check_853061e5b1f4_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_853061e5b1f4_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_853061e5b1f4_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_853061e5b1f4_13, and_assoc]
example : (check_853061e5b1f4_13 false false false false false false, check_853061e5b1f4_13 false false false false false true, check_853061e5b1f4_13 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文
第二十七条　道路旅客运输站场经营者应当加强安全检查，防止旅客随身携带或者在行李中夹带易燃、易爆、有毒、有腐蚀性、有放射性以及可能危及运输工具上人身和财产安全的危险物品或者违禁物品。
道路旅客运输站场经营者不得有下列行为：
（一）超过车辆核定载客限额售票；
（二）无正当理由拒绝合法客运车辆进站经营；
（三）允许无证经营车辆进站经营；
（四）允许超载车辆出站；
（五）允许未经安全检查或者安全检查不合格的车辆载客出站。
禁止行为 · 「道路旅客运输站场经营者不得有下列行为：」
-/
def check_853061e5b1f4_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_853061e5b1f4_27 (x1 x2 x3 x4 x5 : Bool) :
    check_853061e5b1f4_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_853061e5b1f4_27, and_assoc]
example : (check_853061e5b1f4_27 false false false false false, check_853061e5b1f4_27 false false false false true, check_853061e5b1f4_27 true false false false false) =
    (false, true, true) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文
第三十一条　机动车维修经营者不得有下列行为：
（一）编造维修理由误导消费；
（二）虚列维修项目；
（三）使用假冒伪劣配件；
（四）擅自改装机动车；
（五）承修已报废、已列入国家强制报废范围的机动车；
（六）利用配件拼装机动车。
禁止行为 · 「机动车维修经营者不得有下列行为：」
-/
def check_853061e5b1f4_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_853061e5b1f4_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_853061e5b1f4_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_853061e5b1f4_31, and_assoc]
example : (check_853061e5b1f4_31 false false false false false false, check_853061e5b1f4_31 false false false false false true, check_853061e5b1f4_31 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文
第四十条　客（货）运相关服务包括客（货）运信息服务、客票代理、货运配载（代理）、搬运装卸、货运仓储等。
客（货）运相关服务经营者不得有下列行为：
（一）超限超载配客（货）；
（二）为无证照或者证照不全者提供配载、代理服务；
（三）普通货物配载时混装危险货物或者国家禁运物品。
禁止行为 · 「客（货）运相关服务经营者不得有下列行为：」
-/
def check_853061e5b1f4_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_853061e5b1f4_40 (x1 x2 x3 : Bool) :
    check_853061e5b1f4_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_853061e5b1f4_40, and_assoc]
example : (check_853061e5b1f4_40 false false false, check_853061e5b1f4_40 false false true, check_853061e5b1f4_40 true false false) =
    (false, true, true) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文
第六十一条　违反本条例规定，有下列情形之一的，由县级以上人民政府交通运输主管部门责令改正，并处二百元的罚款：
（一）班车客运、包车客运的运输车辆未在显著位置挂放标志牌的；
（二）危险货物运输专用车辆未悬挂、喷涂危险货物运输标志的；
（三）机动车维修经营者未在经营场所显著位置悬挂机动车维修标志牌，公示维修工时单价、维修工时定额、收费标准及服务承诺的；
（四）机动车驾驶员培训机构未在其办公场所显著位置公示其培训范围、收费项目、学时收费标准、教练员、教学车辆、教练场地和招生站（点）等情况的；
（五）汽车租赁经营者未在其经营场所公布租赁车辆的车牌号码、厂牌型号、首次注册登记日期信息的。
任一情形 · 「违反本条例规定，有下列情形之一的，由县级以上人民政府交通运输主管部门责令改正，并处二百元的罚款：」
-/
def check_853061e5b1f4_61 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_853061e5b1f4_61 (x1 x2 x3 x4 x5 : Bool) :
    check_853061e5b1f4_61 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_853061e5b1f4_61, and_assoc]
example : (check_853061e5b1f4_61 false false false false false, check_853061e5b1f4_61 false false false false true, check_853061e5b1f4_61 true false false false false) =
    (false, true, true) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文
第六十二条　违反本条例规定，有下列情形之一的，由县级以上人民政府交通运输主管部门责令改正，并处一千元以上二千元以下的罚款；情节严重的，由原许可机关吊销道路运输经营许可证或者相应的经营许可：
（一）客运经营者未按照规定为运输车辆配备驾驶员的或者在运行途中强迫、诱骗旅客下车的；
（二）班车客运经营者、直通港澳班车客运经营者未按照规定的线路、口岸、日发班次下限或者停靠站点经营的；
（三）包车客运经营者、直通港澳包车客运经营者未核实包车的真实性或者招揽包车合同外的旅客乘车的；
（四）客运包车线路两端均不在车籍所在地的；
（五）直通港澳运输车辆从事境内区间的道路运输经营的；
（六）机动车维修经营者编造维修理由误导消费或者虚列维修项目的。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def check_853061e5b1f4_62 := inBand 100000 200000
theorem rule_853061e5b1f4_62 (fen : Nat) :
    check_853061e5b1f4_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_853061e5b1f4_62 99999, check_853061e5b1f4_62 100000, check_853061e5b1f4_62 200000, check_853061e5b1f4_62 200001) =
    (false, true, true, false) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文
第六十五条　违反本条例第四十七条规定，未按照规定使用卫星定位汽车行驶记录仪实时传送相关数据的，由县级以上人民政府交通运输主管部门责令改正；拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_853061e5b1f4_65 := inBand 100000 300000
theorem rule_853061e5b1f4_65 (fen : Nat) :
    check_853061e5b1f4_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_853061e5b1f4_65 99999, check_853061e5b1f4_65 100000, check_853061e5b1f4_65 300000, check_853061e5b1f4_65 300001) =
    (false, true, true, false) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文
第六十六条　违反本条例第四十八条规定，未采取措施消除事故隐患，为道路货运车辆超限超载配货并放行违法超限超载货车的，由县级以上人民政府交通运输主管部门和其他负有安全生产监督管理职责的部门按照《中华人民共和国安全生产法》的规定，责令立即消除或者限期消除事故隐患，处五万元以下的罚款；生产经营单位拒不执行的，责令停产停业整顿，对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；构成犯罪的，依照刑法有关规定追究刑事责任。
对违反本条例第四十八条规定的行为，其他有关法律有处罚规定的，从其规定。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_853061e5b1f4_66 := inBand 5000000 10000000
theorem rule_853061e5b1f4_66 (fen : Nat) :
    check_853061e5b1f4_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_853061e5b1f4_66 4999999, check_853061e5b1f4_66 5000000, check_853061e5b1f4_66 10000000, check_853061e5b1f4_66 10000001) =
    (false, true, true, false) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文
第六十七条　违反本条例规定，有下列情形之一的，由县级以上人民政府交通运输主管部门责令机动车驾驶员培训机构改正，并处一千元的罚款：
（一）到备案地以外开展培训业务的；
（二）未在指定的路线、时间开展培训业务的；
（三）培训记录弄虚作假的；
（四）使用未取得教练车牌证或者不具有统一标识的教学车辆从事机动车驾驶培训教学活动的。
任一情形 · 「违反本条例规定，有下列情形之一的，由县级以上人民政府交通运输主管部门责令机动车驾驶员培训机构改正，并处一千元的罚款：」
-/
def check_853061e5b1f4_67 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_853061e5b1f4_67 (x1 x2 x3 x4 : Bool) :
    check_853061e5b1f4_67 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_853061e5b1f4_67, and_assoc]
example : (check_853061e5b1f4_67 false false false false, check_853061e5b1f4_67 false false false true, check_853061e5b1f4_67 true false false false) =
    (false, true, true) := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文
第四十二条　违反本条例第十九条、第二十条、第二十二条规定，猎捕、杀害野生动物的，由县级以上野生动物保护主管部门或者有关自然保护地管理机构按照职责分工没收猎获物、猎捕工具和违法所得，吊销猎捕许可，并按照以下规定处以罚款；构成犯罪的，依法追究刑事责任：
（一）属于国家重点保护野生动物的，并处猎获物价值二倍以上二十倍以下的罚款；没有猎获物的，并处一万元以上十万元以下的罚款；
（二）属于非国家重点保护野生动物的，并处猎获物价值二倍以上十倍以下的罚款；没有猎获物的，并处一万元以上五万元以下的罚款；
（三）以食用为目的猎捕、杀害其他陆生野生动物的，并处猎获物价值一倍以上五倍以下的罚款；没有猎获物的，并处二千元以上一万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_325032f06bc0_42 := inBand 1000000 10000000
theorem rule_325032f06bc0_42 (fen : Nat) :
    check_325032f06bc0_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_325032f06bc0_42 999999, check_325032f06bc0_42 1000000, check_325032f06bc0_42 10000000, check_325032f06bc0_42 10000001) =
    (false, true, true, false) := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文
第四十六条　违反本条例第二十九条第二款、第三十一条规定，生产、经营、购买、储存、加工、出售禁止食用的野生动物及其制品、食品的，由县级以上林业、农业农村、市场监督管理等部门按照职责分工责令停止违法行为，没收违法所得和野生动物及其制品、食品；野生动物及其制品、食品价值或者货值金额不足一万元的，并处十万元以上十五万元以下的罚款；价值或者货值金额一万元以上的，并处价值或者货值金额十五倍以上三十倍以下的罚款；情节严重的，依法吊销许可证。
违反本条例第三十一条规定，用禁止食用的野生动物及其制品名称、别称、图案制作招牌或者菜谱的，由县级市场监督管理、城市管理综合执法等部门按照职责分工责令限期改正；逾期不改正的，依法强制拆除，并处一万元以上三万元以下的罚款。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_325032f06bc0_46 := inBand 10000000 15000000
theorem rule_325032f06bc0_46 (fen : Nat) :
    check_325032f06bc0_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_325032f06bc0_46 9999999, check_325032f06bc0_46 10000000, check_325032f06bc0_46 15000000, check_325032f06bc0_46 15000001) =
    (false, true, true, false) := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文
第四十八条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_325032f06bc0_48 := reached 20200501
theorem rule_325032f06bc0_48 (d : Nat) (h : check_325032f06bc0_48 d) (later : Nat) (le : d ≤ later) :
    check_325032f06bc0_48 later := reached_later h le
example : ¬ check_325032f06bc0_48 20200430 ∧ check_325032f06bc0_48 20200501 := by
  unfold check_325032f06bc0_48 reached
  decide

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文
第四十五条　违反本条例第二十四条、第二十八条、第四十条规定的，由公安机关责令改正，对单位处一万元以上五万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_e0da50bc38ba_45 := inBand 1000000 5000000
theorem rule_e0da50bc38ba_45 (fen : Nat) :
    check_e0da50bc38ba_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e0da50bc38ba_45 999999, check_e0da50bc38ba_45 1000000, check_e0da50bc38ba_45 5000000, check_e0da50bc38ba_45 5000001) =
    (false, true, true, false) := by decide

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文
第五十四条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_e0da50bc38ba_54 := reached 20181201
theorem rule_e0da50bc38ba_54 (d : Nat) (h : check_e0da50bc38ba_54 d) (later : Nat) (le : d ≤ later) :
    check_e0da50bc38ba_54 later := reached_later h le
example : ¬ check_e0da50bc38ba_54 20181130 ∧ check_e0da50bc38ba_54 20181201 := by
  unfold check_e0da50bc38ba_54 reached
  decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文
第六十一条　违反本条例第二十条规定，建设单位损坏、填堵原有的城镇排水设施或者擅自提高地面标高的，由县级以上人民政府城镇排水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_86217c80e785_61 := inBand 10000000 30000000
theorem rule_86217c80e785_61 (fen : Nat) :
    check_86217c80e785_61 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_86217c80e785_61 9999999, check_86217c80e785_61 10000000, check_86217c80e785_61 30000000, check_86217c80e785_61 30000001) =
    (false, true, true, false) := by decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文
第六十三条　违反本条例第三十二条规定，水库、水电站、拦河闸坝等工程管理单位在紧急情况下加大下泄流量，超出调度运用计划规定流量运行时，未按要求报告或者告知相关防汛防旱防风指挥机构的，由县级以上人民政府应急管理部门处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_86217c80e785_63 := inBand 1000000 5000000
theorem rule_86217c80e785_63 (fen : Nat) :
    check_86217c80e785_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_86217c80e785_63 999999, check_86217c80e785_63 1000000, check_86217c80e785_63 5000000, check_86217c80e785_63 5000001) =
    (false, true, true, false) := by decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文
第六十五条　违反本条例第三十六条规定，滨海浴场、景区、自然保护区、公园、游乐场等经营管理单位未按照规定发出警示信息或者采取相应安全措施的，由应急管理部门和其他负有应急监督管理职责的有关部门按照职责分工，责令限期改正；逾期未改正的，责令停产停业，并处十万元以上五十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_86217c80e785_65 := inBand 10000000 50000000
theorem rule_86217c80e785_65 (fen : Nat) :
    check_86217c80e785_65 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_86217c80e785_65 9999999, check_86217c80e785_65 10000000, check_86217c80e785_65 50000000, check_86217c80e785_65 50000001) =
    (false, true, true, false) := by decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文
第六十六条　违反本条例第三十七条第二款规定，建设单位、施工单位未按照规定采取安全措施的，由建设行政主管部门或者其他有关部门责令限期改正；逾期未改正的，责令停业，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_86217c80e785_66 := inBand 5000000 10000000
theorem rule_86217c80e785_66 (fen : Nat) :
    check_86217c80e785_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_86217c80e785_66 4999999, check_86217c80e785_66 5000000, check_86217c80e785_66 10000000, check_86217c80e785_66 10000001) =
    (false, true, true, false) := by decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文
第六十七条　有下列情形之一，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》给予处罚：
（一）违反本条例第三十五条、第三十八条规定，拒不执行人民政府发布的渔船回港、人员转移决定、命令或者不配合其依法采取的措施的；
（二）违反本条例第四十条规定，未按照规定停课、停工、停产、停运、停业的。
任一情形 · 「有下列情形之一，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》给予处罚：」
-/
def check_86217c80e785_67 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_86217c80e785_67 (x1 x2 : Bool) :
    check_86217c80e785_67 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_86217c80e785_67]
example : (check_86217c80e785_67 false false, check_86217c80e785_67 false true, check_86217c80e785_67 true false) =
    (false, true, true) := by decide

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文
第十八条　禁止实施下列行为：
（一）擅自迁移、拆除革命遗址的；
（二）擅自在原址重建已全部毁坏的革命遗址的；
（三）刻划、涂污、损坏革命遗址的；
（四）擅自移动或者涂改、损毁革命遗址保护标识的；
（五）损坏革命遗址保护性设施的；
（六）违法排放污水、废气和其他污染物，污染革命遗址环境的；
（七）违法存放易燃、易爆、放射性、毒害性、腐蚀性危险物品，危害革命遗址安全的；
（八）破坏革命遗址历史风貌、有损革命遗址氛围的；
（九）法律法规禁止的其他行为。
禁止行为 · 「禁止实施下列行为：」
-/
def check_7bb08f1a1c01_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7bb08f1a1c01_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7bb08f1a1c01_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7bb08f1a1c01_18, and_assoc]
example : (check_7bb08f1a1c01_18 false false false false false false false false false, check_7bb08f1a1c01_18 false false false false false false false false true, check_7bb08f1a1c01_18 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文
第三十九条　违反本条例第十八条第三项、第四项、第五项、第六项、第七项、第八项规定，实施相关违法行为，对革命遗址尚未造成严重损坏后果的，由所在地的县级人民政府革命遗址保护有关主管部门给予警告，责令恢复原状或者采取其他补救措施，可以并处二百元以上二千元以下罚款；对革命遗址造成严重损害后果的，并处五万元以上十万元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7bb08f1a1c01_39 := inBand 20000 200000
theorem rule_7bb08f1a1c01_39 (fen : Nat) :
    check_7bb08f1a1c01_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7bb08f1a1c01_39 19999, check_7bb08f1a1c01_39 20000, check_7bb08f1a1c01_39 200000, check_7bb08f1a1c01_39 200001) =
    (false, true, true, false) := by decide

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文
第四十二条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_7bb08f1a1c01_42 := reached 20220301
theorem rule_7bb08f1a1c01_42 (d : Nat) (h : check_7bb08f1a1c01_42 d) (later : Nat) (le : d ≤ later) :
    check_7bb08f1a1c01_42 later := reached_later h le
example : ¬ check_7bb08f1a1c01_42 20220228 ∧ check_7bb08f1a1c01_42 20220301 := by
  unfold check_7bb08f1a1c01_42 reached
  decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文
第十九条　人民代表大会批准预算后，人民政府财政部门应当自批准之日起二十日内批复本级各部门预算，并将批复的部门预算抄报本级人民代表大会有关专门委员会和人民代表大会常务委员会有关工作机构。各部门应当自接到本级人民政府财政部门批复的本部门预算后十五日内向所属各单位批复预算。
各级预算安排对下级政府的一般性转移支付和专项转移支付，应当分别在本级人民代表大会批准预算后的三十日和六十日内正式下达。对自然灾害等突发事件处理的转移支付，应当及时下达预算；对据实结算等特殊项目的转移支付，可以分期下达预算，或者先预付后结算。批复下级的转移支付预算，抄送本级人民代表大会有关专门委员会和人民代表大会常务委员会有关工作机构。
日数余量 · 「自批准之日起二十日内」
-/
def check_591612901918_19 := remaining .day 20
theorem rule_591612901918_19 (used : Nat) :
    (∃ r : Int, check_591612901918_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_591612901918_19 .day 19, check_591612901918_19 .day 20, check_591612901918_19 .day 21, check_591612901918_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文
第二十条　各级人民政府应当在本级人民代表大会闭会后三十日内将本级人民代表大会批准的预算报上一级人民政府备案。
各级人民政府应当将下一级人民政府上报备案的预算汇总，报本级人民代表大会常务委员会备案。
各级人民政府对下一级人民政府报送备案的预算，认为有同法律、法规相抵触或者有其他不适当之处，需要撤销批准预算的决议的，应当提请本级人民代表大会常务委员会审议决定。
日数余量 · 「三十日内」
-/
def check_591612901918_20 := remaining .day 30
theorem rule_591612901918_20 (used : Nat) :
    (∃ r : Int, check_591612901918_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_591612901918_20 .day 29, check_591612901918_20 .day 30, check_591612901918_20 .day 31, check_591612901918_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文
第十三条　审计机关的预算执行审计决定自送达被审计单位之日起生效，被审计单位应当执行。
被审计单位对审计决定不服的，可以在审计决定送达之日起六十日内提请作出审计决定的审计机关的同级人民政府裁决，该裁决为最终决定。
日数余量 · 「六十日内」
-/
def check_25e18ebc5137_13 := remaining .day 60
theorem rule_25e18ebc5137_13 (used : Nat) :
    (∃ r : Int, check_25e18ebc5137_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_25e18ebc5137_13 .day 59, check_25e18ebc5137_13 .day 60, check_25e18ebc5137_13 .day 61, check_25e18ebc5137_13 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文
第四十七条　未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：
（一）实施严重危害社会的行为，情节恶劣或者造成严重后果；
（二）多次实施严重危害社会的行为；
（三）拒不接受或者配合本条例第四十三条规定的矫治教育措施；
（四）法律、行政法规规定的其他情形。
任一情形 · 「未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：」
-/
def check_f20e1015ece9_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f20e1015ece9_47 (x1 x2 x3 x4 : Bool) :
    check_f20e1015ece9_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f20e1015ece9_47, and_assoc]
example : (check_f20e1015ece9_47 false false false false, check_f20e1015ece9_47 false false false true, check_f20e1015ece9_47 true false false false) =
    (false, true, true) := by decide

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文
第六十五条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_f20e1015ece9_65 := reached 20231101
theorem rule_f20e1015ece9_65 (d : Nat) (h : check_f20e1015ece9_65 d) (later : Nat) (le : d ≤ later) :
    check_f20e1015ece9_65 later := reached_later h le
example : ¬ check_f20e1015ece9_65 20231031 ∧ check_f20e1015ece9_65 20231101 := by
  unfold check_f20e1015ece9_65 reached
  decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第十九条　食品生产者取得食品生产许可后，食品生产工艺设备布局和工艺流程、主要生产设备设施、食品类别等事项发生重大变化的，应当在变化之日起十个工作日内向原发证食品安全监督管理部门报告，需要变更食品生产许可证载明的许可事项的，应当同时提出相应的变更申请。
工作日数余量 · 「十个工作日内」
-/
def check_963e732d8d37_19 := remaining .workday 10
theorem rule_963e732d8d37_19 (used : Nat) :
    (∃ r : Int, check_963e732d8d37_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_963e732d8d37_19 .workday 9, check_963e732d8d37_19 .workday 10, check_963e732d8d37_19 .workday 11, check_963e732d8d37_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第五十八条　违反本条例规定，未按照许可范围从事食品、食品添加剂生产、经营的，或者食品生产许可证载明事项需要变更但未按时提出变更申请，而继续从事生产活动的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产的食品、食品添加剂货值金额不足一万元的，并处五万元以上十万元以下罚款，货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；违法经营的食品、食品添加剂货值金额不足一万元的，并处五千元以上五万元以下罚款，货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_963e732d8d37_58 := inBand 5000000 10000000
theorem rule_963e732d8d37_58 (fen : Nat) :
    check_963e732d8d37_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_963e732d8d37_58 4999999, check_963e732d8d37_58 5000000, check_963e732d8d37_58 10000000, check_963e732d8d37_58 10000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第五十九条　违反本条例规定，设有网站的食品生产经营企业、网络食品经营者未在网站首页显著位置公开相关信息的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_963e732d8d37_59 := inBand 500000 5000000
theorem rule_963e732d8d37_59 (fen : Nat) :
    check_963e732d8d37_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_963e732d8d37_59 499999, check_963e732d8d37_59 500000, check_963e732d8d37_59 5000000, check_963e732d8d37_59 5000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第六十条　违反本条例规定，食品生产经营企业未建立健全食品安全管理制度的，或者未建立并遵守进货查验制度的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处一万元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_963e732d8d37_60 := inBand 1000000 5000000
theorem rule_963e732d8d37_60 (fen : Nat) :
    check_963e732d8d37_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_963e732d8d37_60 999999, check_963e732d8d37_60 1000000, check_963e732d8d37_60 5000000, check_963e732d8d37_60 5000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第六十一条　违反本条例规定，食品生产经营者未按照卫生要求运输、配送食品，或者未配备与销售食品相适应的保温设施的，由县级以上人民政府食品安全监督管理等部门按照各自职责分工责令改正，给予警告；拒不改正的，责令停产停业，并处一万元以上五万元以下罚款；情节严重的，吊销许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_963e732d8d37_61 := inBand 1000000 5000000
theorem rule_963e732d8d37_61 (fen : Nat) :
    check_963e732d8d37_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_963e732d8d37_61 999999, check_963e732d8d37_61 1000000, check_963e732d8d37_61 5000000, check_963e732d8d37_61 5000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第六十二条　违反本条例规定，食品经营者销售未取得食品生产许可证的食品的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销许可证。
生产经营的食品的标签、标识存在瑕疵但不影响食品安全且不会对消费者造成误导的，由县级以上人民政府食品安全监督管理部门责令改正；拒不改正的，处二千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_963e732d8d37_62 := inBand 5000000 10000000
theorem rule_963e732d8d37_62 (fen : Nat) :
    check_963e732d8d37_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_963e732d8d37_62 4999999, check_963e732d8d37_62 5000000, check_963e732d8d37_62 10000000, check_963e732d8d37_62 10000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第六十三条　违反本条例第二十一条第一款、第二款规定，生产企业未按规定建立生产质量管理体系并有效运行，或者未定期提交自查报告的，相关经营者未履行查验义务的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处一万元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_963e732d8d37_63 := inBand 1000000 5000000
theorem rule_963e732d8d37_63 (fen : Nat) :
    check_963e732d8d37_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_963e732d8d37_63 999999, check_963e732d8d37_63 1000000, check_963e732d8d37_63 5000000, check_963e732d8d37_63 5000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第六十四条　违反本条例第二十一条第三款规定，经营者未按规定设立专柜或者专区并用提示牌标明的，或者未按规定存放相关食品的，由县级以上人民政府食品安全监督管理部门责令限期改正，给予警告；拒不改正的，责令停业，并处一万元以上五万元以下罚款；情节严重的，吊销许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_963e732d8d37_64 := inBand 1000000 5000000
theorem rule_963e732d8d37_64 (fen : Nat) :
    check_963e732d8d37_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_963e732d8d37_64 999999, check_963e732d8d37_64 1000000, check_963e732d8d37_64 5000000, check_963e732d8d37_64 5000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第六十五条　违反本条例规定，进口食品、食品添加剂、食品相关产品的经营者未履行查验义务的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停业，直至吊销许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_963e732d8d37_65 := inBand 500000 5000000
theorem rule_963e732d8d37_65 (fen : Nat) :
    check_963e732d8d37_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_963e732d8d37_65 499999, check_963e732d8d37_65 500000, check_963e732d8d37_65 5000000, check_963e732d8d37_65 5000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第六十六条　违反本条例规定，网络食品经营者未建立电子进货查验记录台账和销售记录的，或者网络餐饮服务提供者未按照规定标注产品信息的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停业，直至吊销许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_963e732d8d37_66 := inBand 500000 5000000
theorem rule_963e732d8d37_66 (fen : Nat) :
    check_963e732d8d37_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_963e732d8d37_66 499999, check_963e732d8d37_66 500000, check_963e732d8d37_66 5000000, check_963e732d8d37_66 5000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第六十七条　违反本条例规定，网络食品交易平台未履行管理义务的，由县级以上人民政府食品安全监督管理部门责令改正，没收违法所得，并处五万元以上二十万元以下罚款；造成严重后果的，责令停业，直至由原发证部门吊销许可证；使消费者的合法权益受到损害的，应当与食品经营者承担连带责任。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_963e732d8d37_67 := inBand 5000000 20000000
theorem rule_963e732d8d37_67 (fen : Nat) :
    check_963e732d8d37_67 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_963e732d8d37_67 4999999, check_963e732d8d37_67 5000000, check_963e732d8d37_67 20000000, check_963e732d8d37_67 20000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第六十八条　违反本条例规定，餐饮服务提供者未按规定索证索票的，纳入省重点监管食品电子追溯系统的食品生产经营企业未按规定传送数据或者上传虚假电子凭证的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_963e732d8d37_68 := inBand 500000 5000000
theorem rule_963e732d8d37_68 (fen : Nat) :
    check_963e732d8d37_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_963e732d8d37_68 499999, check_963e732d8d37_68 500000, check_963e732d8d37_68 5000000, check_963e732d8d37_68 5000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第七十条　违反本条例规定，餐饮服务提供者超范围、超限量使用食品添加剂，尚未构成犯罪的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法经营的食品、食品添加剂，并可以没收用于违法经营的工具、设备、原料等物品；违法经营的食品、食品添加剂货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_963e732d8d37_70 := inBand 5000000 10000000
theorem rule_963e732d8d37_70 (fen : Nat) :
    check_963e732d8d37_70 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_963e732d8d37_70 4999999, check_963e732d8d37_70 5000000, check_963e732d8d37_70 10000000, check_963e732d8d37_70 10000001) =
    (false, true, true, false) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第七十一条　食品生产经营者有下列情形之一的，依照法律、法规的规定从重处罚：
（一）一年内所生产经营食品出现两次以上食品安全监督抽检不合格且危害人体健康、生命安全的；
（二）一年内因违反本条例规定累计受到三次处罚的；
（三）隐匿、伪造或者毁灭有关证据材料的；
（四）法律、法规规定的其他从重处罚的情形。
任一情形 · 「食品生产经营者有下列情形之一的，依照法律、法规的规定从重处罚：」
-/
def check_963e732d8d37_71 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_963e732d8d37_71 (x1 x2 x3 x4 : Bool) :
    check_963e732d8d37_71 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_963e732d8d37_71, and_assoc]
example : (check_963e732d8d37_71 false false false false, check_963e732d8d37_71 false false false true, check_963e732d8d37_71 true false false false) =
    (false, true, true) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第四十八条　违反本条例第八条和第十二条第一款规定，未取得食品小作坊登记证或者生产食品小作坊登记证载明的品种范围外食品的，由食品药品监督管理部门没收违法所得和违法生产经营的食品以及用于违法生产的工具、设备、原料等物品；违法生产的食品货值不足一万元的，并处五千元以上三万元以下罚款，货值超过一万元的，并处货值金额五倍以上十倍以下罚款。
明知从事前款规定的违法行为，仍为其提供生产场所或者其他条件的，由食品药品监督管理部门责令停止违法行为，没收违法所得，并处一千元以上五千元以下罚款；使消费者的合法权益受到损害的，应当与食品小作坊承担连带责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_3a2b557dc59b_48 := inBand 500000 3000000
theorem rule_3a2b557dc59b_48 (fen : Nat) :
    check_3a2b557dc59b_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_3a2b557dc59b_48 499999, check_3a2b557dc59b_48 500000, check_3a2b557dc59b_48 3000000, check_3a2b557dc59b_48 3000001) =
    (false, true, true, false) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第四十九条　违反本条例第十三条规定，食品小作坊生产活动不符合生产规范要求的，由食品药品监督管理部门责令改正，给予警告；拒不改正的，处二千元以上二万元以下罚款；情节严重的，责令停产停业或者吊销食品小作坊登记证。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3a2b557dc59b_49 := inBand 200000 2000000
theorem rule_3a2b557dc59b_49 (fen : Nat) :
    check_3a2b557dc59b_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3a2b557dc59b_49 199999, check_3a2b557dc59b_49 200000, check_3a2b557dc59b_49 2000000, check_3a2b557dc59b_49 2000001) =
    (false, true, true, false) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第五十一条　违反本条例第十二条第二款、第十六条、第十七条规定，
食品小作坊未建立生产台账记录，或者违反包装要求，或者违反有关义务性规定的，由食品药品监督管理部门责令限期改正，给予警告；逾期不改正的，处二千元以上二万元以下罚款；情节严重的，责令停产停业或者吊销食品小作坊登记证。
食品小作坊生产的食品的包装、标识存在瑕疵但不影响食品安全且不会对消费者产生误导的，由食品药品监督管理部门责令改正；拒不改正的，处二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3a2b557dc59b_51 := inBand 200000 2000000
theorem rule_3a2b557dc59b_51 (fen : Nat) :
    check_3a2b557dc59b_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3a2b557dc59b_51 199999, check_3a2b557dc59b_51 200000, check_3a2b557dc59b_51 2000000, check_3a2b557dc59b_51 2000001) =
    (false, true, true, false) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第五十三条　违反本条例第二十五条规定，食品摊贩经营禁止经营的食品的，由食品药品监督管理部门没收违法所得和违法经营的食品以及用于违法经营的工具、设备、原料等物品，并处二百元以上二千元以下罚款；情节严重的，由登记部门吊销食品摊贩登记卡。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3a2b557dc59b_53 := inBand 20000 200000
theorem rule_3a2b557dc59b_53 (fen : Nat) :
    check_3a2b557dc59b_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3a2b557dc59b_53 19999, check_3a2b557dc59b_53 20000, check_3a2b557dc59b_53 200000, check_3a2b557dc59b_53 200001) =
    (false, true, true, false) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第五十四条　违反本条例第二十六条规定，食品摊贩不履行食品安全责任的，由食品药品监督管理部门责令改正，给予警告；拒不改正的，没收用于违法经营的食品、工具、设备、原料等物品，并处五百元以上五千元以下罚款；情节严重的，由登记部门吊销食品摊贩登记卡。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_3a2b557dc59b_54 := inBand 50000 500000
theorem rule_3a2b557dc59b_54 (fen : Nat) :
    check_3a2b557dc59b_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3a2b557dc59b_54 49999, check_3a2b557dc59b_54 50000, check_3a2b557dc59b_54 500000, check_3a2b557dc59b_54 500001) =
    (false, true, true, false) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第五十五条　违反本条例第三十九条规定，食品小作坊和食品摊贩未按照规定停止经营不符合食品安全标准的食品的，由食品药品监督管理部门责令其停止经营；拒不停止经营的，没收违法所得和违法生产经营的食品以及用于违法生产经营的工具、设备、原料等物品；对违法生产的食品小作坊处五千元以上五万元以下罚款，对违法经营的食品摊贩处一千元以上一万元以下罚款；情节严重的，由登记部门吊销食品小作坊登记证或者食品摊贩登记卡。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3a2b557dc59b_55 := inBand 500000 5000000
theorem rule_3a2b557dc59b_55 (fen : Nat) :
    check_3a2b557dc59b_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3a2b557dc59b_55 499999, check_3a2b557dc59b_55 500000, check_3a2b557dc59b_55 5000000, check_3a2b557dc59b_55 5000001) =
    (false, true, true, false) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第五十八条　违反本条例规定，食品小作坊或者食品摊贩拒绝、阻挠、干涉食品药品监督管理部门及其工作人员依法开展食品安全监督检查、事故调查处理的，由有关主管部门按照各自职责分工责令停产停业，并处二千元以上二万元以下罚款；情节严重的，由登记部门吊销食品小作坊登记证或者食品摊贩登记卡；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3a2b557dc59b_58 := inBand 200000 2000000
theorem rule_3a2b557dc59b_58 (fen : Nat) :
    check_3a2b557dc59b_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3a2b557dc59b_58 199999, check_3a2b557dc59b_58 200000, check_3a2b557dc59b_58 2000000, check_3a2b557dc59b_58 2000001) =
    (false, true, true, false) := by decide

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文
第四条　企业、个体工商户经营高危险性体育项目，应当符合下列条件，并向县级以上人民政府体育主管部门提出申请：\
（一）相关体育设施符合国家标准；\
（二）具有达到规定数量的取得国家职业资格证书的社会体育指导人员和救助人员；
（三）具有相应的安全保障制度和措施。
县级以上人民政府体育主管部门应当自收到申请之日起二十日内进行实地核查，作出批准或者不予批准的决定。批准的，应当发给许可证；不予批准的，应当书面通知申请人并说明理由。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_85a933f48918_4 := remaining .day 20
theorem rule_85a933f48918_4 (used : Nat) :
    (∃ r : Int, check_85a933f48918_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_85a933f48918_4 .day 19, check_85a933f48918_4 .day 20, check_85a933f48918_4 .day 21, check_85a933f48918_4 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文
第八条　高危险性体育项目经营许可证的有效期不超过五年。有效期届满需继续从事高危险性体育项目经营的，经营者应当在有效期届满三十日前向县级以上人民政府体育主管部门提出续期申请；逾期未申请的，原经营许可证自有效期届满之日起自动失效。
县级以上人民政府体育主管部门应当根据经营者的申请，在该经营许可证有效期届满前进行现场核查，并自收到申请之日起十五日内作出是否准予延续的决定；逾期未作决定的，视为准予延续。
日数余量 · 「自收到申请之日起十五日内」
-/
def check_85a933f48918_8 := remaining .day 15
theorem rule_85a933f48918_8 (used : Nat) :
    (∃ r : Int, check_85a933f48918_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_85a933f48918_8 .day 14, check_85a933f48918_8 .day 15, check_85a933f48918_8 .day 16, check_85a933f48918_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文
第二十四条　本规定自2021年1月1日起施行。
施行日 · 「本规定自2021年1月1日起施行。」
-/
def check_85a933f48918_24 := reached 20210101
theorem rule_85a933f48918_24 (d : Nat) (h : check_85a933f48918_24 d) (later : Nat) (le : d ≤ later) :
    check_85a933f48918_24 later := reached_later h le
example : ¬ check_85a933f48918_24 20201231 ∧ check_85a933f48918_24 20210101 := by
  unfold check_85a933f48918_24 reached
  decide

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文
第三十七条　见习单位不得有下列行为：
（一）安排见习人员从事高毒、易燃易爆、国家规定的第四级体力劳动强度以及其他具有安全隐患的劳动；
（二）未经见习人员同意安排见习人员周工作时间超过四十小时；
（三）其他影响见习人员人身安全、身心健康的行为。
禁止行为 · 「见习单位不得有下列行为：」
-/
def check_ba9d2c273243_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ba9d2c273243_37 (x1 x2 x3 : Bool) :
    check_ba9d2c273243_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ba9d2c273243_37, and_assoc]
example : (check_ba9d2c273243_37 false false false, check_ba9d2c273243_37 false false true, check_ba9d2c273243_37 true false false) =
    (false, true, true) := by decide

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文
第五十五条　实习、见习单位有下列行为之一的，由人力资源和社会保障部门处以警告、责令改正，并依法追究相关人员的责任：
（一）未为实习学生、见习人员提供必要的实习、见习条件和安全健康的实习、见习环境的；
（二）违法安排实习学生、见习人员超时实习、见习的；
（三）克扣、拖欠实习学生、见习人员的报酬、补助或者补贴的；
（四）未按照约定或者规定为实习学生、见习人员购买意外伤害保险的；
（五）其他侵害实习学生、见习人员合法权益的行为的。
任一情形 · 「实习、见习单位有下列行为之一的，由人力资源和社会保障部门处以警告、责令改正，并依法追究相关人员的责任：」
-/
def check_ba9d2c273243_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ba9d2c273243_55 (x1 x2 x3 x4 x5 : Bool) :
    check_ba9d2c273243_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ba9d2c273243_55, and_assoc]
example : (check_ba9d2c273243_55 false false false false false, check_ba9d2c273243_55 false false false false true, check_ba9d2c273243_55 true false false false false) =
    (false, true, true) := by decide

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文
第五十六条　实习、见习单位有下列行为之一的，由人力资源和社会保障部门责令改正，并按照实习学生、见习人员人数处以每人一千元的罚款：
（一）接纳未满十六周岁学生顶岗实习的；
（二）安排学生到夜总会、歌厅、洗浴中心等场所实习的；
（三）违法安排实习学生、见习人员从事高毒、易燃易爆、国家规定的第四级体力劳动强度以及其他具有安全隐患的劳动的；
（四）当期接收顶岗实习学生、见习人员人数超过本单位在职职工总人数的百分之三十的。
任一情形 · 「实习、见习单位有下列行为之一的，由人力资源和社会保障部门责令改正，并按照实习学生、见习人员人数处以每人一千元的罚款：」
-/
def check_ba9d2c273243_56 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ba9d2c273243_56 (x1 x2 x3 x4 : Bool) :
    check_ba9d2c273243_56 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ba9d2c273243_56, and_assoc]
example : (check_ba9d2c273243_56 false false false false, check_ba9d2c273243_56 false false false true, check_ba9d2c273243_56 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
