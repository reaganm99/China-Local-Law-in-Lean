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

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文
第三十四条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_02bd70752234_34 := reached 20250901
theorem rule_02bd70752234_34 (d : Nat) (h : check_02bd70752234_34 d) (later : Nat) (le : d ≤ later) :
    check_02bd70752234_34 later := reached_later h le
example : ¬ check_02bd70752234_34 20250831 ∧ check_02bd70752234_34 20250901 := by
  unfold check_02bd70752234_34 reached
  decide

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文
第二十六条　本规定自2025年7月1日起施行。
施行日 · 「本规定自2025年7月1日起施行。」
-/
def check_c9327c69fa52_26 := reached 20250701
theorem rule_c9327c69fa52_26 (d : Nat) (h : check_c9327c69fa52_26 d) (later : Nat) (le : d ≤ later) :
    check_c9327c69fa52_26 later := reached_later h le
example : ¬ check_c9327c69fa52_26 20250630 ∧ check_c9327c69fa52_26 20250701 := by
  unfold check_c9327c69fa52_26 reached
  decide

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文
第九条　市人大常委会办公室自收到备案的规范性文件及有关材料后，应当按照第八条规定进行形式审查。不符合规定的，采取退回、要求补充或者更正后重新报送等方式，通知制定机关在十日内补充报送备案或者重新报送备案。符合规定的，予以登记，并在两个工作日内按照职责分工，分送法工委和有关委员会（以下统称备案审查机构）进行审查；涉及两个以上专门委员会或者常委会工作委员会的，应当同时分送。有关委员会收到规范性文件后，应当在一个月内提出审查意见，并将审查意见书面反馈法工委。
工作日数余量 · 「两个工作日内」
-/
def check_3d27038124b3_9 := remaining .workday 2
theorem rule_3d27038124b3_9 (used : Nat) :
    (∃ r : Int, check_3d27038124b3_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_3d27038124b3_9 .workday 1, check_3d27038124b3_9 .workday 2, check_3d27038124b3_9 .workday 3, check_3d27038124b3_9 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文
第十四条　经初步研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的规范性文件的相关规定已经修改或者废止；
（二）此前已就建议审查的规范性文件的相关规定与制定机关作过沟通，制定机关明确表示同意修改或者废止；
（三）此前对建议审查的规范性文件的同一规定进行过审查，已有审查结论；
（四）建议审查的理由不明确或者明显不成立；
（五）其他不宜启动审查程序的情形。
任一情形 · 「经初步研究，审查建议有下列情形之一的，可以不启动审查程序：」
-/
def check_3d27038124b3_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3d27038124b3_14 (x1 x2 x3 x4 x5 : Bool) :
    check_3d27038124b3_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3d27038124b3_14, and_assoc]
example : (check_3d27038124b3_14 false false false false false, check_3d27038124b3_14 false false false false true, check_3d27038124b3_14 true false false false false) =
    (false, true, true) := by decide

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文
第十五条　有下列情形之一的，市人大常委会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整；
（二）涉及重要法律法规实施；
（三）涉及人民群众切身利益和社会普遍关注的重大问题；
（四）上级人民代表大会常务委员会要求开展专项审查；
（五）发现特定领域或者相关类别的规范性文件存在共性问题；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，市人大常委会可以对相关规范性文件进行专项审查：」
-/
def check_3d27038124b3_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3d27038124b3_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3d27038124b3_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3d27038124b3_15, and_assoc]
example : (check_3d27038124b3_15 false false false false false false, check_3d27038124b3_15 false false false false false true, check_3d27038124b3_15 true false false false false false) =
    (false, true, true) := by decide

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文
第五十八条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_5ba6611f49a4_58 := reached 20250901
theorem rule_5ba6611f49a4_58 (d : Nat) (h : check_5ba6611f49a4_58 d) (later : Nat) (le : d ≤ later) :
    check_5ba6611f49a4_58 later := reached_later h le
example : ¬ check_5ba6611f49a4_58 20250831 ∧ check_5ba6611f49a4_58 20250901 := by
  unfold check_5ba6611f49a4_58 reached
  decide

/- 《咸阳市促进中医药发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12
原文
第二十五条　本规定自2025年7月1日起施行。
施行日 · 「本规定自2025年7月1日起施行。」
-/
def check_40391aadfa6d_25 := reached 20250701
theorem rule_40391aadfa6d_25 (d : Nat) (h : check_40391aadfa6d_25 d) (later : Nat) (le : d ≤ later) :
    check_40391aadfa6d_25 later := reached_later h le
example : ¬ check_40391aadfa6d_25 20250630 ∧ check_40391aadfa6d_25 20250701 := by
  unfold check_40391aadfa6d_25 reached
  decide

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文
第五十四条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_736701d5a470_54 := reached 20240901
theorem rule_736701d5a470_54 (d : Nat) (h : check_736701d5a470_54 d) (later : Nat) (le : d ≤ later) :
    check_736701d5a470_54 later := reached_later h le
example : ¬ check_736701d5a470_54 20240831 ∧ check_736701d5a470_54 20240901 := by
  unfold check_736701d5a470_54 reached
  decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文
第七十六条　市人民政府规章有下列情形之一的，市人民代表大会及其常务委员会予以撤销：
（一）超越权限的；
（二）违反宪法、法律、行政法规、省或者市地方性法规规定的；
（三）违反省人民政府规章规定的；
（四）规章的规定被认为不适当，应当予以撤销的；
（五）违背法定程序的。
任一情形 · 「市人民政府规章有下列情形之一的，市人民代表大会及其常务委员会予以撤销：」
-/
def check_6cb0dcf265d9_76 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6cb0dcf265d9_76 (x1 x2 x3 x4 x5 : Bool) :
    check_6cb0dcf265d9_76 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6cb0dcf265d9_76, and_assoc]
example : (check_6cb0dcf265d9_76 false false false false false, check_6cb0dcf265d9_76 false false false false true, check_6cb0dcf265d9_76 true false false false false) =
    (false, true, true) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文
第七十七条　市人民代表大会常务委员会应当在市地方性法规公布后的五日内，将公布的市地方性法规的公告、市地方性法规文本和有关资料报省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「五日内」
-/
def check_6cb0dcf265d9_77 := remaining .day 5
theorem rule_6cb0dcf265d9_77 (used : Nat) :
    (∃ r : Int, check_6cb0dcf265d9_77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6cb0dcf265d9_77 .day 4, check_6cb0dcf265d9_77 .day 5, check_6cb0dcf265d9_77 .day 6, check_6cb0dcf265d9_77 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文
第七十八条　市人民政府制定的规章应当在公布后的三十日内报国务院备案，同时报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_6cb0dcf265d9_78 := remaining .day 30
theorem rule_6cb0dcf265d9_78 (used : Nat) :
    (∃ r : Int, check_6cb0dcf265d9_78 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6cb0dcf265d9_78 .day 29, check_6cb0dcf265d9_78 .day 30, check_6cb0dcf265d9_78 .day 31, check_6cb0dcf265d9_78 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第十四条　个人饲养犬只的，每户限养一只，超过限养数量的犬只不予办理登记。
禁止饲养烈性犬。烈性犬的标准及名录，由公安机关会同农业农村主管部门、相关行业协会，根据国家有关规定和本市实际确定、调整，并自本条例实施之日起六十个工作日内向社会公布。
饲养的犬只繁殖幼犬的，养犬人应当自幼犬出生后三个月内，将超过限养数量的犬只送交符合本条例第十五条、第十六条规定的养犬人或者犬只收容所。鼓励养犬人对饲养犬只实施绝育措施。
在本条例施行前超过限养数量的非烈性犬，在本条例施行之日起六十日内接受犬狂犬病免疫接种，取得免疫证明，并依法补办养犬登记证后，可以继续饲养。
工作日数余量 · 「自本条例实施之日起六十个工作日内」
-/
def check_8c3326efec32_14 := remaining .workday 60
theorem rule_8c3326efec32_14 (used : Nat) :
    (∃ r : Int, check_8c3326efec32_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (check_8c3326efec32_14 .workday 59, check_8c3326efec32_14 .workday 60, check_8c3326efec32_14 .workday 61, check_8c3326efec32_14 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第十八条　养犬人将犬只转让、赠与的，受让人应当自受让之日起十五日内，持原养犬证到养犬登记机构办理变更手续。
养犬人居住地或者单位住所地变更的，应当自变更之日起十五日内，到养犬登记机构办理变更手续。
犬只死亡或者下落不明的，养犬人应当自犬只死亡或者下落不明之日起十五日内，到养犬登记机构办理注销手续。
养犬人将犬只送交犬只收容所的，应当自送交之日起十五日内，到养犬登记机构办理注销手续。
日数余量 · 「自受让之日起十五日内」
-/
def check_8c3326efec32_18 := remaining .day 15
theorem rule_8c3326efec32_18 (used : Nat) :
    (∃ r : Int, check_8c3326efec32_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8c3326efec32_18 .day 14, check_8c3326efec32_18 .day 15, check_8c3326efec32_18 .day 16, check_8c3326efec32_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第四十二条　违反本条例第十二条规定，未定期对犬只进行狂犬病免疫的，由农业农村主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8c3326efec32_42 := inBand 100000 500000
theorem rule_8c3326efec32_42 (fen : Nat) :
    check_8c3326efec32_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8c3326efec32_42 99999, check_8c3326efec32_42 100000, check_8c3326efec32_42 500000, check_8c3326efec32_42 500001) =
    (false, true, true, false) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第四十三条　违反本条例第十三条规定，未经登记的，由公安机关责令限期办理登记，每只犬处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_8c3326efec32_43 := inBand 20000 50000
theorem rule_8c3326efec32_43 (fen : Nat) :
    check_8c3326efec32_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_8c3326efec32_43 19999, check_8c3326efec32_43 20000, check_8c3326efec32_43 50000, check_8c3326efec32_43 50001) =
    (false, true, true, false) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第四十四条　违反本条例第十四条第一款规定，超过限养数量的，由公安机关责令限期改正；逾期不改正的，没收其超过限养数量的犬只，每超养一只可并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8c3326efec32_44 := inBand 5000 20000
theorem rule_8c3326efec32_44 (fen : Nat) :
    check_8c3326efec32_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8c3326efec32_44 4999, check_8c3326efec32_44 5000, check_8c3326efec32_44 20000, check_8c3326efec32_44 20001) =
    (false, true, true, false) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第四十五条　违反本条例第十四条第二款的规定，饲养烈性犬的，由公安机关责令限期处理，每只犬处二百元以上五百元以下罚款。逾期不处理的，没收犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_8c3326efec32_45 := inBand 20000 50000
theorem rule_8c3326efec32_45 (fen : Nat) :
    check_8c3326efec32_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_8c3326efec32_45 19999, check_8c3326efec32_45 20000, check_8c3326efec32_45 50000, check_8c3326efec32_45 50001) =
    (false, true, true, false) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第四十六条　违反本条例第十八条、第十九条规定，逾期不办理变更、注销手续或者养犬登记证、智能犬牌损毁或遗失不补办的，由公安机关责令限期改正；逾期未改正的，每只犬可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8c3326efec32_46 := inBand 5000 20000
theorem rule_8c3326efec32_46 (fen : Nat) :
    check_8c3326efec32_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8c3326efec32_46 4999, check_8c3326efec32_46 5000, check_8c3326efec32_46 20000, check_8c3326efec32_46 20001) =
    (false, true, true, false) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第四十七条　违反本条例第二十三条规定，虐待、遗弃犬只的，由公安机关处二百元以上五百元以下罚款，并收容犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_8c3326efec32_47 := inBand 20000 50000
theorem rule_8c3326efec32_47 (fen : Nat) :
    check_8c3326efec32_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_8c3326efec32_47 19999, check_8c3326efec32_47 20000, check_8c3326efec32_47 50000, check_8c3326efec32_47 50001) =
    (false, true, true, false) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第四十八条　违反本条例第二十六条第一、二、三、四项规定之一的，由公安机关责令改正，可并处二百元以上五百元以下罚款。
违反本条例第二十六条第五项规定的，由城市管理综合执法主管部门责令改正、采取补救措施、予以清理排泄物，根据情节轻重给予警告，可并处二十元以上一百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_8c3326efec32_48 := inBand 20000 50000
theorem rule_8c3326efec32_48 (fen : Nat) :
    check_8c3326efec32_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_8c3326efec32_48 19999, check_8c3326efec32_48 20000, check_8c3326efec32_48 50000, check_8c3326efec32_48 50001) =
    (false, true, true, false) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第四十九条　违反本条例第三十条第一款规定，发现犬只染疫、疑似染疫未报告，或者未采取隔离等控制措施的，由农业农村主管部门责令改正，可以处一万元以下罚款；拒不改正的，处一万元以上五万元以下罚款，并可以责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8c3326efec32_49 := inBand 1000000 5000000
theorem rule_8c3326efec32_49 (fen : Nat) :
    check_8c3326efec32_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8c3326efec32_49 999999, check_8c3326efec32_49 1000000, check_8c3326efec32_49 5000000, check_8c3326efec32_49 5000001) =
    (false, true, true, false) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第五十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_8c3326efec32_55 := reached 20220101
theorem rule_8c3326efec32_55 (d : Nat) (h : check_8c3326efec32_55 d) (later : Nat) (le : d ≤ later) :
    check_8c3326efec32_55 later := reached_later h le
example : ¬ check_8c3326efec32_55 20211231 ∧ check_8c3326efec32_55 20220101 := by
  unfold check_8c3326efec32_55 reached
  decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文
第五十条　违反本条例第四十条第三项规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工建设用地的裸露地面进行绿化、铺装或者遮盖的，由住房和城乡建设部门责令改正，并由城市管理执法部门处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_56768805f4ca_50 := inBand 1000000 10000000
theorem rule_56768805f4ca_50 (fen : Nat) :
    check_56768805f4ca_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_56768805f4ca_50 999999, check_56768805f4ca_50 1000000, check_56768805f4ca_50 10000000, check_56768805f4ca_50 10000001) =
    (false, true, true, false) := by decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文
第五十一条　违反本条例第四十一条规定，施工单位有下列行为之一的，由住房和城乡建设部门责令改正，并由城市管理执法部门处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）施工工地未设置硬质密闭围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施的；
（二）建筑土方、工程渣土、建筑垃圾未及时清运，或者未采用密闭式防尘网遮盖的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_56768805f4ca_51 := inBand 1000000 10000000
theorem rule_56768805f4ca_51 (fen : Nat) :
    check_56768805f4ca_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_56768805f4ca_51 999999, check_56768805f4ca_51 1000000, check_56768805f4ca_51 10000000, check_56768805f4ca_51 10000001) =
    (false, true, true, false) := by decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文
第五十二条　违反本条例规定，有下列行为之一的，由生态环境主管部门或者其他负有监督管理职责的部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治：
（一）未密闭煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料的；
（二）对不能密闭的易产生扬尘的物料，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染的；
（三）装卸物料未采取密闭或者喷淋等方式控制扬尘排放的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_56768805f4ca_52 := inBand 1000000 10000000
theorem rule_56768805f4ca_52 (fen : Nat) :
    check_56768805f4ca_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_56768805f4ca_52 999999, check_56768805f4ca_52 1000000, check_56768805f4ca_52 10000000, check_56768805f4ca_52 10000001) =
    (false, true, true, false) := by decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文
第五十四条　违反本条例第四十八条第一款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理执法部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款。
违反本条例第四十八条第二款规定的，由生态环境主管部门会同城市管理执法部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例第四十八条第三款规定的，由城市管理执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_56768805f4ca_54 := inBand 1000000 10000000
theorem rule_56768805f4ca_54 (fen : Nat) :
    check_56768805f4ca_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_56768805f4ca_54 999999, check_56768805f4ca_54 1000000, check_56768805f4ca_54 10000000, check_56768805f4ca_54 10000001) =
    (false, true, true, false) := by decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文
第五十五条　违反本条例第四十九条第一款规定的，由公安部门责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》予以处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_56768805f4ca_55 := inBand 10000 50000
theorem rule_56768805f4ca_55 (fen : Nat) :
    check_56768805f4ca_55 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_56768805f4ca_55 9999, check_56768805f4ca_55 10000, check_56768805f4ca_55 50000, check_56768805f4ca_55 50001) =
    (false, true, true, false) := by decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文
第五十八条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_56768805f4ca_58 := reached 20200301
theorem rule_56768805f4ca_58 (d : Nat) (h : check_56768805f4ca_58 d) (later : Nat) (le : d ≤ later) :
    check_56768805f4ca_58 later := reached_later h le
example : ¬ check_56768805f4ca_58 20200229 ∧ check_56768805f4ca_58 20200301 := by
  unfold check_56768805f4ca_58 reached
  decide

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文
第二十四条　在大佛寺石窟保护范围和建设控制地带内进行影视拍摄或者举办大型活动的，应当征得大佛寺石窟保护管理机构同意，并签署协议，明确文物保护措施和责任。文物主管部门应当对拍摄单位和举办者的活动进行监督。
大佛寺石窟保护管理机构应当自拍摄工作完成后十个工作日内，将拍摄情况向文物主管部门报告。
工作日数余量 · 「十个工作日内」
-/
def check_09534db470f8_24 := remaining .workday 10
theorem rule_09534db470f8_24 (used : Nat) :
    (∃ r : Int, check_09534db470f8_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_09534db470f8_24 .workday 9, check_09534db470f8_24 .workday 10, check_09534db470f8_24 .workday 11, check_09534db470f8_24 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第五十八条　违反本条例第三十条第一款规定，生产经营者未遵守限制商品过度包装的强制性标准的，由市场监督管理部门责令改正；拒不改正的，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_ae5fe15a34b6_58 := inBand 200000 2000000
theorem rule_ae5fe15a34b6_58 (fen : Nat) :
    check_ae5fe15a34b6_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ae5fe15a34b6_58 199999, check_ae5fe15a34b6_58 200000, check_ae5fe15a34b6_58 2000000, check_ae5fe15a34b6_58 2000001) =
    (false, true, true, false) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第五十九条　违反本条例第三十一条第一款规定，服务性经营者主动提供一次性用品的，由相关行政部门责令改正；拒不改正的，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_ae5fe15a34b6_59 := inBand 200000 2000000
theorem rule_ae5fe15a34b6_59 (fen : Nat) :
    check_ae5fe15a34b6_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ae5fe15a34b6_59 199999, check_ae5fe15a34b6_59 200000, check_ae5fe15a34b6_59 2000000, check_ae5fe15a34b6_59 2000001) =
    (false, true, true, false) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第六十条　违反本条例第三十二条规定，未遵守国家有关禁止、限制使用不可降解塑料袋等一次性塑料制品的规定，或者未按照国家有关规定报告塑料袋等一次性塑料制品的使用情况的，由商务、邮政管理等部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_ae5fe15a34b6_60 := inBand 1000000 10000000
theorem rule_ae5fe15a34b6_60 (fen : Nat) :
    check_ae5fe15a34b6_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ae5fe15a34b6_60 999999, check_ae5fe15a34b6_60 1000000, check_ae5fe15a34b6_60 10000000, check_ae5fe15a34b6_60 10000001) =
    (false, true, true, false) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第六十一条　违反本条例第三十六条第一款第一、二、三、四项规定之一的，由环境卫生主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下罚款，对个人处二十元以上二百元以下罚款。
依据前款规定应当受到处罚的个人，自愿参加生活垃圾分类等社区服务活动的，不予行政处罚。
违反本条例第三十六条第一款第五、六项规定之一的，由环境卫生主管部门责令改正；拒不改正的，对个人处五百元以上五千元以下罚款，对单位处五万元以上五十万元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_ae5fe15a34b6_61 := inBand 2000 20000
theorem rule_ae5fe15a34b6_61 (fen : Nat) :
    check_ae5fe15a34b6_61 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_ae5fe15a34b6_61 1999, check_ae5fe15a34b6_61 2000, check_ae5fe15a34b6_61 20000, check_ae5fe15a34b6_61 20001) =
    (false, true, true, false) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第六十二条　违反本条例第三十九条规定，生活垃圾分类投放管理责任人有以下行为之一的，由环境卫生主管部门责令改正；拒不改正的，处五百元以上三千元以下罚款；情节严重的，处三千元以上三万元以下罚款：
（一）未建立生活垃圾分类日常管理制度；
（二）未建立管理台账，记录责任区内产生的生活垃圾类别、数量、去向等情况的；
（三）未开展生活垃圾分类知识宣传；
（四）未按规范要求放置垃圾收集容器，保持收集容器完好和整洁，及时维修、更换、清洗或者补设；
（五）对不符合分类要求的投放行为未予以劝告、制止；对仍不按照规定分类投放的，未报告所在地环境卫生主管部门；
（六）未劝告翻拣或混合已分类投放行为。
违反本条例第三十九条第七项规定，生活垃圾分类投放管理责任人未将生活垃圾交由有资质的单位进行收集运输的，由环境卫生主管部门责令立即改正，并处一万元以上十万元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_ae5fe15a34b6_62 := inBand 50000 300000
theorem rule_ae5fe15a34b6_62 (fen : Nat) :
    check_ae5fe15a34b6_62 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_ae5fe15a34b6_62 49999, check_ae5fe15a34b6_62 50000, check_ae5fe15a34b6_62 300000, check_ae5fe15a34b6_62 300001) =
    (false, true, true, false) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第六十四条　违反本条例第四十五条规定，从事生活垃圾收集、运输单位有以下行为之一的，由环境卫生主管部门责令改正；拒不改正的，并处五千元以上五万元以下罚款；情节严重的，由环境卫生主管部门依法吊销生活垃圾收集、运输经营许可证：
（一）未按要求配备收集、运输设备，未保持运输工具功能完好、标识明显、外观整洁；
（二）未按规定的时间、路线和要求分类收集、分类运输生活垃圾；
（三）未按规定建立管理台账，如实记录生活垃圾来源、种类、数量、去向等。
违反本条例第四十五条第四项规定，运输过程中遗撒滴漏、随意倾倒、丢弃、堆放生活垃圾的，由环境卫生主管部门责令改正，没收违法所得，对单位并处五万元以上五十万以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_ae5fe15a34b6_64 := inBand 500000 5000000
theorem rule_ae5fe15a34b6_64 (fen : Nat) :
    check_ae5fe15a34b6_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_ae5fe15a34b6_64 499999, check_ae5fe15a34b6_64 500000, check_ae5fe15a34b6_64 5000000, check_ae5fe15a34b6_64 5000001) =
    (false, true, true, false) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第六十五条　违反本条例第四十七条规定，生活垃圾处理单位有以下情形之一的，由环境卫生主管部门责令改正，并处三万元以上十万元以下罚款：
（一）未按规定配置处理设施以及管理操作人员，或者未保持设施设备正常运行的；
（二）未按规定建立管理台账定期报送接收、处理生活垃圾的来源、数量、类别等信息的；
（三）未按照相关规定和技术标准处理生活垃圾的。
违反本条例第四十七条第四项规定，处理单位未按规定采取污染防治措施，并造成环境污染的，由生态环境部门依法给予行政处罚。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_ae5fe15a34b6_65 := inBand 3000000 10000000
theorem rule_ae5fe15a34b6_65 (fen : Nat) :
    check_ae5fe15a34b6_65 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_ae5fe15a34b6_65 2999999, check_ae5fe15a34b6_65 3000000, check_ae5fe15a34b6_65 10000000, check_ae5fe15a34b6_65 10000001) =
    (false, true, true, false) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第六十六条　违反本条例第四十九条规定，从事生活垃圾经营性收集、运输的单位，擅自停业、歇业的，由环境卫生主管部门责令限期改正，并处一万元以上三万元以下罚款；从事生活垃圾处理的单位擅自停业、歇业的，由环境卫生主管部门责令限期改正，处五万元以上十万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ae5fe15a34b6_66 := inBand 1000000 3000000
theorem rule_ae5fe15a34b6_66 (fen : Nat) :
    check_ae5fe15a34b6_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ae5fe15a34b6_66 999999, check_ae5fe15a34b6_66 1000000, check_ae5fe15a34b6_66 3000000, check_ae5fe15a34b6_66 3000001) =
    (false, true, true, false) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第七十二条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_ae5fe15a34b6_72 := reached 20230701
theorem rule_ae5fe15a34b6_72 (d : Nat) (h : check_ae5fe15a34b6_72 d) (later : Nat) (le : d ≤ later) :
    check_ae5fe15a34b6_72 later := reached_later h le
example : ¬ check_ae5fe15a34b6_72 20230630 ∧ check_ae5fe15a34b6_72 20230701 := by
  unfold check_ae5fe15a34b6_72 reached
  decide

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文
第二十一条　违反本条例规定，有关主管部门及其工作人员在非物质文化遗产保护、保存工作中有下列情形之一的，由有权机关对直接负责的主管人员和其他责任人员依法给予处分：
（一）不依照规定履行非物质文化遗产保护管理职责，造成后果的；
（二）违反法定条件和程序认定代表性项目及其项目保护单位和代表性传承人的；
（三）截留、挪用、挤占非物质文化遗产保护经费的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「违反本条例规定，有关主管部门及其工作人员在非物质文化遗产保护、保存工作中有下列情形之一的，由有权机关对直接负责的主管人员和其他责任人员依法给予处分：」
-/
def check_f014826b5d4c_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f014826b5d4c_21 (x1 x2 x3 x4 : Bool) :
    check_f014826b5d4c_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f014826b5d4c_21, and_assoc]
example : (check_f014826b5d4c_21 false false false false, check_f014826b5d4c_21 false false false true, check_f014826b5d4c_21 true false false false) =
    (false, true, true) := by decide

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文
第二十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_f014826b5d4c_23 := reached 20240101
theorem rule_f014826b5d4c_23 (d : Nat) (h : check_f014826b5d4c_23 d) (later : Nat) (le : d ≤ later) :
    check_f014826b5d4c_23 later := reached_later h le
example : ¬ check_f014826b5d4c_23 20231231 ∧ check_f014826b5d4c_23 20240101 := by
  unfold check_f014826b5d4c_23 reached
  decide

end LocalLaw.Supplement
