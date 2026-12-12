import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文
第十一条　传统村落所在地乡（镇）人民政府、街道办事处应当自传统村落名录公布之日起二年内，组织编制完成传统村落保护发展规划，报县（市、区）人民政府批准。国家或者省对传统村落保护发展规划有规定的，从其规定。传统村落保护发展规划应当与村庄规划相衔接。
保护发展规划报送审批前，应当经村民会议或者村民代表会议讨论同意，报县（市、区）住房和城乡建设主管部门组织专家评审委员会进行技术审查，并由乡（镇）人民政府、街道办事处将保护发展规划草案进行公示，公示期不得少于三十日。
保护发展规划批准后，乡（镇）人民政府、街道办事处应当自保护发展规划批准之日起二十日内向社会公布。
保护发展规划批准前，应当妥善处理影响村落传统风貌的建设活动。
传统村落已经编制历史文化名村、历史文化村落等保护规划的，可以不再编制传统村落保护发展规划。
期限余量 · 「自保护发展规划批准之日起二十日内」
-/
def left_2c90e5b96c128b4c016e01eeb07553c4 := remaining .day 20
theorem rule_2c90e5b96c128b4c016e01eeb07553c4 (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016e01eeb07553c4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5b96c128b4c016e01eeb07553c4 .day 19, left_2c90e5b96c128b4c016e01eeb07553c4 .day 20, left_2c90e5b96c128b4c016e01eeb07553c4 .day 21, left_2c90e5b96c128b4c016e01eeb07553c4 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文
第四十八条　市人民代表大会常务委员会应当在地方性法规公布之日起十五日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「十五日内」
-/
def left_ff808181927f127601944a98d2460c97 := remaining .day 15
theorem rule_ff808181927f127601944a98d2460c97 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601944a98d2460c97 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f127601944a98d2460c97 .day 14, left_ff808181927f127601944a98d2460c97 .day 15, left_ff808181927f127601944a98d2460c97 .day 16, left_ff808181927f127601944a98d2460c97 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文
第二十五条　违反本条例第二十条第六项规定，破坏植被或者绿化设施的，由综合行政执法部门责令限期改正、恢复原状；造成损失的，依法承担赔偿责任，可以处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff808181a1cf04ce01a215bbd815260b := inBand 10000 100000
theorem rule_ff808181a1cf04ce01a215bbd815260b (fen : Nat) :
    fine_ff808181a1cf04ce01a215bbd815260b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181a1cf04ce01a215bbd815260b 9999, fine_ff808181a1cf04ce01a215bbd815260b 10000, fine_ff808181a1cf04ce01a215bbd815260b 100000, fine_ff808181a1cf04ce01a215bbd815260b 100001) =
    (false, true, true, false) := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第十二条　养犬人应当自取得犬只狂犬病免疫证明之日起十五日内向综合行政执法部门申请办理养犬登记。
未经登记，任何单位和个人不得饲养犬只，但是养犬人饲养的犬只生育的幼犬未满三个月的除外。
综合行政执法部门应当会同农业农村部门采取措施，逐步实现养犬登记、犬只狂犬病免疫和电子标识植入同一地点办理。
期限余量 · 「自取得犬只狂犬病免疫证明之日起十五日内」
-/
def left_ff808181a1cf04ce01a215bbbccc260a := remaining .day 15
theorem rule_ff808181a1cf04ce01a215bbbccc260a (used : Nat) :
    (∃ r : Int, left_ff808181a1cf04ce01a215bbbccc260a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181a1cf04ce01a215bbbccc260a .day 14, left_ff808181a1cf04ce01a215bbbccc260a .day 15, left_ff808181a1cf04ce01a215bbbccc260a .day 16, left_ff808181a1cf04ce01a215bbbccc260a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第三十五条　市容环境卫生行政主管部门及相关职能部门、镇人民政府和街道办事处应当建立信息化管理制度、巡查制度、投诉举报受理制度等，加强市容和环境卫生管理。
市容环境卫生行政主管部门和行政执法机关应当自受理投诉之日起五个工作日内将处理意见答复投诉人或者举报人。
期限余量 · 「自受理投诉之日起五个工作日内」
-/
def left_ff808181a1cf04ce01a215bb942b2609 := remaining .workday 5
theorem rule_ff808181a1cf04ce01a215bb942b2609 (used : Nat) :
    (∃ r : Int, left_ff808181a1cf04ce01a215bb942b2609 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181a1cf04ce01a215bb942b2609 .workday 4, left_ff808181a1cf04ce01a215bb942b2609 .workday 5, left_ff808181a1cf04ce01a215bb942b2609 .workday 6, left_ff808181a1cf04ce01a215bb942b2609 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文
第二十九条　违反本条例第十三条第三项规定，在大窑龙泉窑遗址保护范围内，采石、采砂、挖建沟渠池塘、平整土丘和深翻土地等，造成遗址环境地形地貌现状改变的，由文物行政主管部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处一万元以上五万元以下罚款；造成严重后果的，处五万元以上二十万元以下罚款。
以上行为涉及本条例第十二条第二款规定的爆破、钻探、挖掘等作业的，依照《中华人民共和国文物保护法》第六十六条第一款第一项进行处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8080816fbc57c101709a965d552b3a := inBand 1000000 5000000
theorem rule_ff8080816fbc57c101709a965d552b3a (fen : Nat) :
    fine_ff8080816fbc57c101709a965d552b3a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816fbc57c101709a965d552b3a 999999, fine_ff8080816fbc57c101709a965d552b3a 1000000, fine_ff8080816fbc57c101709a965d552b3a 5000000, fine_ff8080816fbc57c101709a965d552b3a 5000001) =
    (false, true, true, false) := by decide

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文
第四十一条　违反本条例第十四条第一款规定，建设单位未按照规定将住宅小区配建的居家养老服务用房以及有关建设资料无偿移交所在乡（镇）人民政府、街道办事处的，由民政部门责令限期改正，逾期不改正的，可以按照未移交居家养老服务用房的面积处每平方米五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff808181844232f7018533baf47e7c73 := inBand 50000 300000
theorem rule_ff808181844232f7018533baf47e7c73 (fen : Nat) :
    fine_ff808181844232f7018533baf47e7c73 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff808181844232f7018533baf47e7c73 49999, fine_ff808181844232f7018533baf47e7c73 50000, fine_ff808181844232f7018533baf47e7c73 300000, fine_ff808181844232f7018533baf47e7c73 300001) =
    (false, true, true, false) := by decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文
第二十一条　违反本规定第十五条规定，未采取有效的扬尘污染防治措施的，由本规定第五条规定的负有扬尘污染防治监督管理职责的部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181a1cf000801a215bc218056a0 := inBand 1000000 10000000
theorem rule_ff808181a1cf000801a215bc218056a0 (fen : Nat) :
    fine_ff808181a1cf000801a215bc218056a0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181a1cf000801a215bc218056a0 999999, fine_ff808181a1cf000801a215bc218056a0 1000000, fine_ff808181a1cf000801a215bc218056a0 10000000, fine_ff808181a1cf000801a215bc218056a0 10000001) =
    (false, true, true, false) := by decide

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文
第三十条　违反本条例第十四条第（四）项规定，露天烧烤影响环境卫生的，由综合行政执法部门责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff80808174bf97d20174cd743c93087f := inBand 10000 50000
theorem rule_ff80808174bf97d20174cd743c93087f (fen : Nat) :
    fine_ff80808174bf97d20174cd743c93087f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff80808174bf97d20174cd743c93087f 9999, fine_ff80808174bf97d20174cd743c93087f 10000, fine_ff80808174bf97d20174cd743c93087f 50000, fine_ff80808174bf97d20174cd743c93087f 50001) =
    (false, true, true, false) := by decide

/- 《丽水市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
原文
第十八条　违反本规定第十三条规定存放烟花爆竹的，由公安机关没收违法存放的烟花爆竹，可以并处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff808181a1cf04ce01a215bc00a9260e := inBand 10000 50000
theorem rule_ff808181a1cf04ce01a215bc00a9260e (fen : Nat) :
    fine_ff808181a1cf04ce01a215bc00a9260e fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181a1cf04ce01a215bc00a9260e 9999, fine_ff808181a1cf04ce01a215bc00a9260e 10000, fine_ff808181a1cf04ce01a215bc00a9260e 50000, fine_ff808181a1cf04ce01a215bc00a9260e 50001) =
    (false, true, true, false) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第二十七条　业主委员会任期届满或者因缺额等原因在任期内终止的，应当自任期届满或者终止之日起十日内，将其保管的财务资料、业主名册、会议记录等档案资料、印章以及其他属于全体业主共有的财物，移交给新一届业主委员会。尚未选举产生新一届业主委员会的，应当移交给所在地街道办事处、乡（镇）人民政府。
期限余量 · 「自任期届满或者终止之日起十日内」
-/
def left_ff8081819b697220019bdabead5a4c85 := remaining .day 10
theorem rule_ff8081819b697220019bdabead5a4c85 (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019bdabead5a4c85 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819b697220019bdabead5a4c85 .day 9, left_ff8081819b697220019bdabead5a4c85 .day 10, left_ff8081819b697220019bdabead5a4c85 .day 11, left_ff8081819b697220019bdabead5a4c85 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文
第三十二条　违反本条例第十三条第五项规定，擅自移动、涂改、损毁标志、界桩的，由青田县农业农村主管部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff808181927f0e7b0194924bed9e24fb := inBand 50000 500000
theorem rule_ff808181927f0e7b0194924bed9e24fb (fen : Nat) :
    fine_ff808181927f0e7b0194924bed9e24fb fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181927f0e7b0194924bed9e24fb 49999, fine_ff808181927f0e7b0194924bed9e24fb 50000, fine_ff808181927f0e7b0194924bed9e24fb 500000, fine_ff808181927f0e7b0194924bed9e24fb 500001) =
    (false, true, true, false) := by decide

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文
第三十七条　违反本条例第二十六条规定，以歪曲、贬损、丑化等方式利用革命遗址的，由文化（文物）行政主管部门责令改正；拒不改正或者造成严重后果的，对单位处二万元以上十万元以下的罚款，对个人处五千元以上二万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081817b9fa115017bbe14b4e37f2f := inBand 2000000 10000000
theorem rule_ff8081817b9fa115017bbe14b4e37f2f (fen : Nat) :
    fine_ff8081817b9fa115017bbe14b4e37f2f fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081817b9fa115017bbe14b4e37f2f 1999999, fine_ff8081817b9fa115017bbe14b4e37f2f 2000000, fine_ff8081817b9fa115017bbe14b4e37f2f 10000000, fine_ff8081817b9fa115017bbe14b4e37f2f 10000001) =
    (false, true, true, false) := by decide

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文
第二十九条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，限期改正，并按照下列规定予以处罚：
（一）损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志、隔离防护设施的，处一千元以上一万元以下的罚款；损毁、涂改或者擅自移动农村饮用水水源保护范围地理界标、警示标志、隔离防护设施的，处五千元以下的罚款；
（二）在饮用水水源一级保护区内组织进行旅游、垂钓或者其他可能污染饮用水水体的活动，从事住宿或者餐饮经营活动的，处二万元以上十万元以下的罚款；个人在饮用水水源一级保护区内游泳、垂钓、野炊，在饮用水水体洗涤或者实施其他可能污染饮用水水体的活动的，处五百元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181a1cf065401a215bc43292090 := inBand 100000 1000000
theorem rule_ff808181a1cf065401a215bc43292090 (fen : Nat) :
    fine_ff808181a1cf065401a215bc43292090 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181a1cf065401a215bc43292090 99999, fine_ff808181a1cf065401a215bc43292090 100000, fine_ff808181a1cf065401a215bc43292090 1000000, fine_ff808181a1cf065401a215bc43292090 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
