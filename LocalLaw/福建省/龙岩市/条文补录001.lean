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

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文
第三十五条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_7629b2acbbe3_35 := reached 20200101
theorem rule_7629b2acbbe3_35 (d : Nat) (h : check_7629b2acbbe3_35 d) (later : Nat) (le : d ≤ later) :
    check_7629b2acbbe3_35 later := reached_later h le
example : ¬ check_7629b2acbbe3_35 20191231 ∧ check_7629b2acbbe3_35 20200101 := by
  unfold check_7629b2acbbe3_35 reached
  decide

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文
第四十六条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起十五日内报请省人民代表大会常务委员会批准。
日数余量 · 「自通过之日起十五日内」
-/
def check_b974e8d83f89_46 := remaining .day 15
theorem rule_b974e8d83f89_46 (used : Nat) :
    (∃ r : Int, check_b974e8d83f89_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b974e8d83f89_46 .day 14, check_b974e8d83f89_46 .day 15, check_b974e8d83f89_46 .day 16, check_b974e8d83f89_46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文
第五十一条　法制工作委员会会同有关专门委员会、常务委员会有关工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，并在法规解释通过后的十五日内报送省人民代表大会常务委员会批准，批准后由常务委员会发布公告予以公布。
日数余量 · 「十五日内」
-/
def check_b974e8d83f89_51 := remaining .day 15
theorem rule_b974e8d83f89_51 (used : Nat) :
    (∃ r : Int, check_b974e8d83f89_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b974e8d83f89_51 .day 14, check_b974e8d83f89_51 .day 15, check_b974e8d83f89_51 .day 16, check_b974e8d83f89_51 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文
第五十六条　市人民政府制定的规章，应当自公布之日起三十日内，报送市人民代表大会常务委员会备案。
报送备案应当包括规章文本、公布情况、立法依据表、说明和备案报告，并同时附送电子文本。
日数余量 · 「自公布之日起三十日内」
-/
def check_b974e8d83f89_56 := remaining .day 30
theorem rule_b974e8d83f89_56 (used : Nat) :
    (∃ r : Int, check_b974e8d83f89_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b974e8d83f89_56 .day 29, check_b974e8d83f89_56 .day 30, check_b974e8d83f89_56 .day 31, check_b974e8d83f89_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文
第二十七条　禁止下列影响厕所改造以及粪污处置的行为：
（一）违规新建旱厕和露天粪坑；
（二）随意倾倒和直排厕所粪污；
（三）其他影响厕所改造和粪污处置的行为。
禁止行为 · 「禁止下列影响厕所改造以及粪污处置的行为：」
-/
def check_3599a8bb4526_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3599a8bb4526_27 (x1 x2 x3 : Bool) :
    check_3599a8bb4526_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3599a8bb4526_27, and_assoc]
example : (check_3599a8bb4526_27 false false false, check_3599a8bb4526_27 false false true, check_3599a8bb4526_27 true false false) =
    (false, true, true) := by decide

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文
第三十九条　禁止下列影响农业废弃物治理的行为：
（一）直接排放未经处理的畜禽养殖粪污；
（二）擅自丢弃、掩埋、焚烧病死或者死因不明的动物尸体；
（三）违反规定焚烧树叶或者其他农业废弃物；
（四）将秸秆倾倒或者弃留在公路、河道、水库、沟渠中；
（五）将无法降解的农膜粉碎还田；
（六）其他影响农业废弃物治理的行为。
禁止行为 · 「禁止下列影响农业废弃物治理的行为：」
-/
def check_3599a8bb4526_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3599a8bb4526_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3599a8bb4526_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3599a8bb4526_39, and_assoc]
example : (check_3599a8bb4526_39 false false false false false false, check_3599a8bb4526_39 false false false false false true, check_3599a8bb4526_39 true false false false false false) =
    (false, true, true) := by decide

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文
第五十五条　违反本条例规定，损毁污水管网或者处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物的，由农村生活污水处理设施运行维护主管部门或者其他依法行使监督管理权的部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_3599a8bb4526_55 := inBand 10000000 30000000
theorem rule_3599a8bb4526_55 (fen : Nat) :
    check_3599a8bb4526_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_3599a8bb4526_55 9999999, check_3599a8bb4526_55 10000000, check_3599a8bb4526_55 30000000, check_3599a8bb4526_55 30000001) =
    (false, true, true, false) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文
第三十三条　古树名木树冠垂直投影线外五米范围内为古树名木的保护范围。在保护范围内禁止下列损害古树名木的行为：
（一）倾倒垃圾、污水以及其他损害树木根系的液体；
（二）打桩、挖坑、取土；
（三）铺设各种管线；
（四）建造建筑物、构筑物；
（五）堆放有毒有害物料；
（六）其他损害古树名木的行为。
禁止行为 · 「在保护范围内禁止下列损害古树名木的行为：」
-/
def check_27b322dc3cb1_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_27b322dc3cb1_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_27b322dc3cb1_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_27b322dc3cb1_33, and_assoc]
example : (check_27b322dc3cb1_33 false false false false false false, check_27b322dc3cb1_33 false false false false false true, check_27b322dc3cb1_33 true false false false false false) =
    (false, true, true) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文
第三十四条　禁止下列损坏城市绿地植物和绿化设施的行为：
（一）在公共绿地上停放机动车辆；
（二）在树干上倚靠重物，利用树木搭盖、牵绳挂物等；
（三）在树上刻划、打钉，剥、削树皮；
（四）向树木根部倾倒热水以及其他损害树木根系的液体；
（五）随意攀树折技、采摘花果、剪采枝条等，造成花草树木损害；
（六）在公共绿地内采石、取土、焚烧、堆放物品；
（七）损毁园林绿化设施；
（八）在绿地养殖禽畜、放牧、开垦种植；
（九）进入或者踩踏设有明示禁止标志的绿地；
（十）在树冠下或者草坪、花坛上用火；
（十一）在绿地内燃放烟花爆竹，倾倒垃圾、污水，或者擅自摆摊设点；
（十二）其他损坏城市绿化和绿化设施的行为。
禁止行为 · 「禁止下列损坏城市绿地植物和绿化设施的行为：」
-/
def check_27b322dc3cb1_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_27b322dc3cb1_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_27b322dc3cb1_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_27b322dc3cb1_34, and_assoc]
example : (check_27b322dc3cb1_34 false false false false false false false false false false false false, check_27b322dc3cb1_34 false false false false false false false false false false false true, check_27b322dc3cb1_34 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文
第三十八条　违反本条例第十六条规定，建设单位或者管理养护责任人未经批准擅自减少绿地率的，由城市绿化主管部门责令限期改正；逾期未改正的，按照减少绿化面积处以每平方米一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_27b322dc3cb1_38 := inBand 1000000 5000000
theorem rule_27b322dc3cb1_38 (fen : Nat) :
    check_27b322dc3cb1_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_27b322dc3cb1_38 999999, check_27b322dc3cb1_38 1000000, check_27b322dc3cb1_38 5000000, check_27b322dc3cb1_38 5000001) =
    (false, true, true, false) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文
第四十条　违反本条例第二十三条规定，土地使用权人和建设单位未临时绿化或者临时绿化不符合要求的，由城市绿化主管部门责令限期改正；逾期未改正的，按照未临时绿化面积处以每平方米五十元以上一百元以下罚款，由城市绿化主管部门组织临时绿化，所需费用由土地使用权人和建设单位承担。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_27b322dc3cb1_40 := inBand 5000 10000
theorem rule_27b322dc3cb1_40 (fen : Nat) :
    check_27b322dc3cb1_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_27b322dc3cb1_40 4999, check_27b322dc3cb1_40 5000, check_27b322dc3cb1_40 10000, check_27b322dc3cb1_40 10001) =
    (false, true, true, false) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文
第四十一条　违反本条例规定，管理养护责任人未履行管理养护责任的，由城市绿化主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
责任人为城市绿化主管部门或者市、县（市、区）人民政府确定的街道办事处、镇人民政府的，由所在单位或者上级主管部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员，依法依规实施问责。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_27b322dc3cb1_41 := inBand 200000 1000000
theorem rule_27b322dc3cb1_41 (fen : Nat) :
    check_27b322dc3cb1_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_27b322dc3cb1_41 199999, check_27b322dc3cb1_41 200000, check_27b322dc3cb1_41 1000000, check_27b322dc3cb1_41 1000001) =
    (false, true, true, false) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文
第四十三条　违反本条例第三十二条规定，擅自移植、砍伐古树名木或者因养护不善致使古树名木受到损伤或者死亡的，依法承担赔偿责任，由城市绿化主管部门按照古树名木评估价等额处以罚款。
违反本条例第三十三条规定，在古树名木保护范围内损害古树名木的，由城市绿化主管部门责令限期改正，处以一千元以上五千元以下罚款；逾期未改正的，处以五千元以上二万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_27b322dc3cb1_43 := inBand 100000 500000
theorem rule_27b322dc3cb1_43 (fen : Nat) :
    check_27b322dc3cb1_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_27b322dc3cb1_43 99999, check_27b322dc3cb1_43 100000, check_27b322dc3cb1_43 500000, check_27b322dc3cb1_43 500001) =
    (false, true, true, false) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文
第四十四条　违反本条例第三十四条规定，损害城市绿化的，由城市绿化主管部门责令立即停止损害行为、采取补救措施、赔偿损失，并按下列规定罚款：
（一）违反第一项规定的，处以五百元以上一千元以下罚款；
（二）违反第二项至第十项规定的，处以五十元以上五百元以下罚款，涉及行道树的，处以三百元以上五百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_27b322dc3cb1_44 := inBand 50000 100000
theorem rule_27b322dc3cb1_44 (fen : Nat) :
    check_27b322dc3cb1_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_27b322dc3cb1_44 49999, check_27b322dc3cb1_44 50000, check_27b322dc3cb1_44 100000, check_27b322dc3cb1_44 100001) =
    (false, true, true, false) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文
第四十九条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_27b322dc3cb1_49 := reached 20200101
theorem rule_27b322dc3cb1_49 (d : Nat) (h : check_27b322dc3cb1_49 d) (later : Nat) (le : d ≤ later) :
    check_27b322dc3cb1_49 later := reached_later h le
example : ¬ check_27b322dc3cb1_49 20191231 ∧ check_27b322dc3cb1_49 20200101 := by
  unfold check_27b322dc3cb1_49 reached
  decide

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文
第九条　在奇和洞遗址保护范围内禁止实施下列行为：
（一）刻划、涂污或者以其他方式故意损坏文物；
（二）涂污、损坏以及擅自移动、拆除保护标志和界桩等遗址保护设施；
（三）存放易燃、易爆、易腐蚀物品；
（四）燃放烟花爆竹；
（五）采矿、毁林；
（六）开窑、挖山、打井、挖塘、建坟；
（七）畜禽养殖；
（八）野炊，焚烧祭祀品、树叶、荒草等；
（九）随意倾倒、抛撒、堆放或者焚烧垃圾；
（十）其他有损遗址保护的行为。
禁止行为 · 「在奇和洞遗址保护范围内禁止实施下列行为：」
-/
def check_dc40a8f26159_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_dc40a8f26159_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_dc40a8f26159_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_dc40a8f26159_9, and_assoc]
example : (check_dc40a8f26159_9 false false false false false false false false false false, check_dc40a8f26159_9 false false false false false false false false false true, check_dc40a8f26159_9 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文
第二十四条　在奇和洞遗址保护范围内实施禁止行为的，按照下列规定予以处罚：
（一）违反本条例第九条第六项规定的，由文化和旅游（文物）主管部门责令改正，处二千元以上一万元以下罚款；
（二）违反本条例第九条第七项规定的，由文化和旅游（文物）主管部门责令改正，处一千元以上五千元以下罚款；
（三）违反本条例第九条第八项规定的，由文化和旅游（文物）主管部门责令停止违法行为，处一百元以上五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_dc40a8f26159_24 := inBand 200000 1000000
theorem rule_dc40a8f26159_24 (fen : Nat) :
    check_dc40a8f26159_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_dc40a8f26159_24 199999, check_dc40a8f26159_24 200000, check_dc40a8f26159_24 1000000, check_dc40a8f26159_24 1000001) =
    (false, true, true, false) := by decide

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文
第二十六条　奇和洞遗址保护管理有关部门、机构及其工作人员在遗址保护管理中违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依照奇和洞遗址保护规划实施遗址保护；
（二）将遗址保护经费挪作他用；
（三）未采取保护措施导致遗址及其环境风貌遭受破坏；
（四）未履行保护职责造成文物被盗或者损坏；
（五）未制止与遗址保护、利用无关的建设活动；
（六）其他玩忽职守、滥用职权或者徇私舞弊行为。
任一情形 · 「奇和洞遗址保护管理有关部门、机构及其工作人员在遗址保护管理中违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_dc40a8f26159_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_dc40a8f26159_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_dc40a8f26159_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_dc40a8f26159_26, and_assoc]
example : (check_dc40a8f26159_26 false false false false false false, check_dc40a8f26159_26 false false false false false true, check_dc40a8f26159_26 true false false false false false) =
    (false, true, true) := by decide

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文
第二十八条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_dc40a8f26159_28 := reached 20211201
theorem rule_dc40a8f26159_28 (d : Nat) (h : check_dc40a8f26159_28 d) (later : Nat) (le : d ≤ later) :
    check_dc40a8f26159_28 later := reached_later h le
example : ¬ check_dc40a8f26159_28 20211130 ∧ check_dc40a8f26159_28 20211201 := by
  unfold check_dc40a8f26159_28 reached
  decide

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文
第二十六条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_76674ea6bbe2_26 := reached 20251201
theorem rule_76674ea6bbe2_26 (d : Nat) (h : check_76674ea6bbe2_26 d) (later : Nat) (le : d ≤ later) :
    check_76674ea6bbe2_26 later := reached_later h le
example : ¬ check_76674ea6bbe2_26 20251130 ∧ check_76674ea6bbe2_26 20251201 := by
  unfold check_76674ea6bbe2_26 reached
  decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文
第二十九条　各级河道警长违反本条例规定，有下列行为之一的，依照有关规定予以问责或者依法给予相应处分：
（一）对涉水治安案件和涉嫌犯罪案件未履行查处职责的；
（二）未按照规定要求进行治安巡查的；
（三）对发现的问题、接到的投诉举报，未按照规定及时处理的；
（四）其他怠于履行河道警长职责的行为。
任一情形 · 「各级河道警长违反本条例规定，有下列行为之一的，依照有关规定予以问责或者依法给予相应处分：」
-/
def check_7a4ff55686e5_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7a4ff55686e5_29 (x1 x2 x3 x4 : Bool) :
    check_7a4ff55686e5_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7a4ff55686e5_29, and_assoc]
example : (check_7a4ff55686e5_29 false false false false, check_7a4ff55686e5_29 false false false true, check_7a4ff55686e5_29 true false false false) =
    (false, true, true) := by decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文
第三十条　市、县两级人民政府及其相关主管部门、河长制工作机构以及乡（镇）人民政府、街道办事处违反本条例规定，有下列行为之一的，对其直接负责的主管人员和其他直接责任人员给予通报批评，造成严重后果的，根据情节轻重，依法给予相应处分：
（一）未按照河长的督查要求履行日常监督检查职责的；
（二）接到属于河长制职责范围的报告或者投诉举报，未依法履行处理或者查处职责的；
（三）未落实约谈提出的整改措施和整改要求的；
（四）其他违反河长制相关规定的行为。
任一情形 · 「市、县两级人民政府及其相关主管部门、河长制工作机构以及乡（镇）人民政府、街道办事处违反本条例规定，有下列行为之一的，对其直接负责的主管人员和其他直接责任人员给予通报批评，造成严重后果的，根据情节轻重，依法给予相应处分：」
-/
def check_7a4ff55686e5_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7a4ff55686e5_30 (x1 x2 x3 x4 : Bool) :
    check_7a4ff55686e5_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7a4ff55686e5_30, and_assoc]
example : (check_7a4ff55686e5_30 false false false false, check_7a4ff55686e5_30 false false false true, check_7a4ff55686e5_30 true false false false) =
    (false, true, true) := by decide

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文
第三十七条　违反本条例规定，侵占、破坏已经列入保护名录的客家文化相关资料、实物和场所的，由县级以上文化主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c731c0733e39_37 := inBand 1000000 5000000
theorem rule_c731c0733e39_37 (fen : Nat) :
    check_c731c0733e39_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c731c0733e39_37 999999, check_c731c0733e39_37 1000000, check_c731c0733e39_37 5000000, check_c731c0733e39_37 5000001) =
    (false, true, true, false) := by decide

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文
第四十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_c731c0733e39_42 := reached 20230101
theorem rule_c731c0733e39_42 (d : Nat) (h : check_c731c0733e39_42 d) (later : Nat) (le : d ≤ later) :
    check_c731c0733e39_42 later := reached_later h le
example : ¬ check_c731c0733e39_42 20221231 ∧ check_c731c0733e39_42 20230101 := by
  unfold check_c731c0733e39_42 reached
  decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第十条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志、无障碍设施使用；
（三）妨碍生产或者人民生活，损害市容市貌或者建筑物形象；
（四）影响他人对建（构）筑物合法使用权益；
（五）利用违法建（构）筑物、危险建（构）筑物以及其他危险设施或者危及建（构）筑物使用安全；
（六）利用建筑物屋顶；
（七）利用行道树、擅自占用绿化隔离带或者损毁绿地；
（八）利用道路隔离栏、人行天桥护栏、隧道、高架轨道隔声墙、道路以及桥梁防撞墙与隔声墙；
（九）在河道、湖泊、水库等水域及其防洪堤、大坝、水闸的安全防护范围；
（十）在国家机关、文物保护单位、风景名胜区等的建筑控制地带，或者县级以上地方人民政府禁止设置户外广告的区域；
（十一）影响建（构）筑物的通风、采光、逃生和消防救援等正常功能；
（十二）法律、法规禁止的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_3da722b0da77_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_3da722b0da77_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_3da722b0da77_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_3da722b0da77_10, and_assoc]
example : (check_3da722b0da77_10 false false false false false false false false false false false false, check_3da722b0da77_10 false false false false false false false false false false false true, check_3da722b0da77_10 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第十七条　大型户外广告设置许可期限不得超过五年，并且不得超过设置人使用户外广告载体的期限以及户外广告的设计使用年限。大型户外广告设置许可有效期届满，需要继续设置的，设置人应当于期限届满前三十日内向原批准部门提出申请。大型户外广告设置人申请延期的，设置人应当提供安全检测报告。未提供安全检测报告或者经安全检测不符合安全技术标准和规范的，城市管理主管部门不予延期。
许可期满，设置人不再申请延期或者延期申请未获得许可的，设置人应当自有效期届满之日起三十日内自行拆除，恢复原状。
日数余量 · 「自有效期届满之日起三十日内」
-/
def check_3da722b0da77_17 := remaining .day 30
theorem rule_3da722b0da77_17 (used : Nat) :
    (∃ r : Int, check_3da722b0da77_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3da722b0da77_17 .day 29, check_3da722b0da77_17 .day 30, check_3da722b0da77_17 .day 31, check_3da722b0da77_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第二十条　因公益活动或者商业活动需要临时设置大型户外广告的，应当持申请表、安全承诺书以及其他有关材料，向城市管理主管部门申请办理户外广告临时设置许可证。
城市管理主管部门应当自受理申请之日起五个工作日内进行审查，对符合设置要求的，作出行政许可决定并核发户外广告临时设置许可证；对不符合设置要求的，不予许可，并书面说明理由。
临时大型户外广告设置的期限与临时性活动期限一致，最长不得超过六十日。设置人应当在设置期满后七个工作日内将临时大型户外广告自行拆除，恢复原状。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_3da722b0da77_20 := remaining .workday 5
theorem rule_3da722b0da77_20 (used : Nat) :
    (∃ r : Int, check_3da722b0da77_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3da722b0da77_20 .workday 4, check_3da722b0da77_20 .workday 5, check_3da722b0da77_20 .workday 6, check_3da722b0da77_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第二十一条　设置非大型户外广告和招牌的，设置人可以在设置前向城市管理主管部门咨询有关规定、接受业务指导，并应当在设置竣工之日起十个工作日内，持备案表、安全承诺书以及其他有关材料向城市管理主管部门备案。
城市管理主管部门应当对备案材料进行核实，必要时可以组织现场勘验。
工作日数余量 · 「十个工作日内」
-/
def check_3da722b0da77_21 := remaining .workday 10
theorem rule_3da722b0da77_21 (used : Nat) :
    (∃ r : Int, check_3da722b0da77_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3da722b0da77_21 .workday 9, check_3da722b0da77_21 .workday 10, check_3da722b0da77_21 .workday 11, check_3da722b0da77_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第二十八条　违反本条例第十条、第十一条第一款规定，未按照要求设置户外广告和招牌的，由城市管理主管部门责令限期改正；逾期未改正的，属于大型户外广告的处五千元以上二万元以下罚款，属于非大型户外广告和招牌的处五百元以上二千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_3da722b0da77_28 := inBand 500000 2000000
theorem rule_3da722b0da77_28 (fen : Nat) :
    check_3da722b0da77_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3da722b0da77_28 499999, check_3da722b0da77_28 500000, check_3da722b0da77_28 2000000, check_3da722b0da77_28 2000001) =
    (false, true, true, false) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第三十一条　违反本条例第十八条第一款规定，大型户外广告版面连续空置时间超过三十日的，由城市管理主管部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3da722b0da77_31 := inBand 100000 500000
theorem rule_3da722b0da77_31 (fen : Nat) :
    check_3da722b0da77_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3da722b0da77_31 99999, check_3da722b0da77_31 100000, check_3da722b0da77_31 500000, check_3da722b0da77_31 500001) =
    (false, true, true, false) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第三十二条　违反本条例第二十一条规定，非大型户外广告和招牌设置竣工后未及时备案的，由城市管理主管部门责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3da722b0da77_32 := inBand 50000 200000
theorem rule_3da722b0da77_32 (fen : Nat) :
    check_3da722b0da77_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3da722b0da77_32 49999, check_3da722b0da77_32 50000, check_3da722b0da77_32 200000, check_3da722b0da77_32 200001) =
    (false, true, true, false) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第三十三条　违反本条例第二十二条第一款规定，未履行户外广告和招牌日常维护以及安全检查责任的，由城市管理主管部门责令限期改正；逾期未改正的，属于大型户外广告的处二千元以上一万元以下罚款，属于非大型户外广告和招牌的处五百元以上五千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_3da722b0da77_33 := inBand 200000 1000000
theorem rule_3da722b0da77_33 (fen : Nat) :
    check_3da722b0da77_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3da722b0da77_33 199999, check_3da722b0da77_33 200000, check_3da722b0da77_33 1000000, check_3da722b0da77_33 1000001) =
    (false, true, true, false) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第三十四条　违反本条例第二十三条规定，未按照要求对大型户外广告进行安全检测的，或者对经安全检测不合格的大型户外广告未及时整修或者拆除的，由城市管理主管部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_3da722b0da77_34 := inBand 200000 1000000
theorem rule_3da722b0da77_34 (fen : Nat) :
    check_3da722b0da77_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3da722b0da77_34 199999, check_3da722b0da77_34 200000, check_3da722b0da77_34 1000000, check_3da722b0da77_34 1000001) =
    (false, true, true, false) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第三十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_3da722b0da77_37 := reached 20250101
theorem rule_3da722b0da77_37 (d : Nat) (h : check_3da722b0da77_37 d) (later : Nat) (le : d ≤ later) :
    check_3da722b0da77_37 later := reached_later h le
example : ¬ check_3da722b0da77_37 20241231 ∧ check_3da722b0da77_37 20250101 := by
  unfold check_3da722b0da77_37 reached
  decide

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文
第四十条　驾驶机动车未按规定避让行人，有下列行为之一的，由公安机关交通管理部门处以警告或者一百元罚款：
（一）行经人行横道未减速行驶的；
（二）行经没有交通信号的道路时，遇行人横过道路未避让的；
（三）通过没有交通信号灯、交通标志、交通标线或者交通警察指挥的交叉路口时，未减速慢行，并让行人先行的；
（四）行经无交通信号灯控制的人行横道，遇行人正在通过时未停车让行的。
任一情形 · 「驾驶机动车未按规定避让行人，有下列行为之一的，由公安机关交通管理部门处以警告或者一百元罚款：」
-/
def check_6e514d429798_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6e514d429798_40 (x1 x2 x3 x4 : Bool) :
    check_6e514d429798_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6e514d429798_40, and_assoc]
example : (check_6e514d429798_40 false false false false, check_6e514d429798_40 false false false true, check_6e514d429798_40 true false false false) =
    (false, true, true) := by decide

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文
第四十二条　行人通过路口或者横过道路未按规定通行，有下列行为之一的，由公安机关交通管理部门处以警告或者十元罚款：
（一）在车行道内坐卧、停留、嬉闹，妨碍车辆合法通行的；
（二）在有设置人行横道或者过街设施的路段，不从上述设施通行的；
（三）通过没有人行横道和过街设施的路口，在车辆临近时突然加速横穿或者中途倒退折返的；
（四）通过有交通信号灯或者交通警察指挥的人行横道，违反交通信号指示通行的；
（五）跨越道路隔离设施的。
任一情形 · 「行人通过路口或者横过道路未按规定通行，有下列行为之一的，由公安机关交通管理部门处以警告或者十元罚款：」
-/
def check_6e514d429798_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6e514d429798_42 (x1 x2 x3 x4 x5 : Bool) :
    check_6e514d429798_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6e514d429798_42, and_assoc]
example : (check_6e514d429798_42 false false false false false, check_6e514d429798_42 false false false false true, check_6e514d429798_42 true false false false false) =
    (false, true, true) := by decide

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文
第四十六条　排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施、未保持正常使用油烟净化等污染防治设施或者未采取其他油烟净化措施，致使超过排放标准排放油烟，或者将油烟直接排入下水管道的，由县级以上地方人民政府确定的监督管理部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理行政执法部门责令改正，依法没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_6e514d429798_46 := inBand 500000 5000000
theorem rule_6e514d429798_46 (fen : Nat) :
    check_6e514d429798_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6e514d429798_46 499999, check_6e514d429798_46 500000, check_6e514d429798_46 5000000, check_6e514d429798_46 5000001) =
    (false, true, true, false) := by decide

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文
第四十三条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构或者其他有关主管部门按照权限责令改正，给予警告，可以并处五千元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）广播、电视、报刊以及网络服务提供者、电信运营商未按照要求向公众传播暴雨灾害预警信息；
（二）传播虚假的或者通过非法渠道获取的暴雨灾害预警信息和灾情。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_26d719a891ec_43 := inBand 500000 5000000
theorem rule_26d719a891ec_43 (fen : Nat) :
    check_26d719a891ec_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_26d719a891ec_43 499999, check_26d719a891ec_43 500000, check_26d719a891ec_43 5000000, check_26d719a891ec_43 5000001) =
    (false, true, true, false) := by decide

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文
第三十三条　河道管理范围内禁止从事下列行为：
（一）非法侵占河道岸线；
（二）围河造地、围垦河道；
（三）建设妨碍行洪的建筑物、构筑物；
（四）擅自截弯取直或者填堵、缩减、硬化河道；
（五）在禁采区、禁采期或者无采砂许可证进入河道采砂；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「河道管理范围内禁止从事下列行为：」
-/
def check_e2176cbef33e_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e2176cbef33e_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e2176cbef33e_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e2176cbef33e_33, and_assoc]
example : (check_e2176cbef33e_33 false false false false false false, check_e2176cbef33e_33 false false false false false true, check_e2176cbef33e_33 true false false false false false) =
    (false, true, true) := by decide

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文
第四十八条　违反本条例第二十条第一款规定，有下列行为之一的，按照下列规定处罚：
（一）非法侵占河道水域从事餐饮、娱乐等经营活动的，由水行政主管部门责令停止违法行为，限期改正，处一万元以上五万元以下的罚款；
（二）在饮用水水源保护区、河道内丢弃农药、农药包装物或者清洗施药器械的，由生态环境、农业农村主管部门责令改正，对单位处五万元以上十万元以下的罚款，对个人处一万元以下的罚款。
任一情形 · 「违反本条例第二十条第一款规定，有下列行为之一的，按照下列规定处罚：」
-/
def check_e2176cbef33e_48 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e2176cbef33e_48 (x1 x2 : Bool) :
    check_e2176cbef33e_48 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e2176cbef33e_48]
example : (check_e2176cbef33e_48 false false, check_e2176cbef33e_48 false true, check_e2176cbef33e_48 true false) =
    (false, true, true) := by decide

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文
第五十条　违反本条例第二十一条第一款规定，未经有管理权的生态环境主管部门批准，新建、扩建排污口，或者改建增加水污染物排放量的排污口的，除本条第二款规定外，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者负担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
违反本条例规定，在饮用水水源保护区内设置排污口的，或者在自然保护地水体等具有特殊经济文化价值的水体、生态保护红线区域及其他需要特别保护的区域新设排污口的，由县级以上地方人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_e2176cbef33e_50 := inBand 2000000 10000000
theorem rule_e2176cbef33e_50 (fen : Nat) :
    check_e2176cbef33e_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e2176cbef33e_50 1999999, check_e2176cbef33e_50 2000000, check_e2176cbef33e_50 10000000, check_e2176cbef33e_50 10000001) =
    (false, true, true, false) := by decide

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文
第五十一条　违反本条例第三十三条规定，有下列行为之一的，由水行政主管部门按照下列规定处罚：
（一）非法侵占河道岸线的，责令停止违法行为，限期改正，处一万元以上五万元以下的罚款；
（二）围河造地、围垦河道的，责令停止违法行为，恢复原状或者采取其他补救措施，处一万元以上五万元以下的罚款；既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担；
（三）建设妨碍行洪的建筑物、构筑物的，责令停止违法行为，排除阻碍或者采取其他补救措施，处一万元以上五万元以下的罚款；
（四）擅自截弯取直或者填堵、缩减、硬化河道的，责令停止违法行为，限期改正，处三万元以上十万元以下的罚款。
任一情形 · 「违反本条例第三十三条规定，有下列行为之一的，由水行政主管部门按照下列规定处罚：」
-/
def check_e2176cbef33e_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e2176cbef33e_51 (x1 x2 x3 x4 : Bool) :
    check_e2176cbef33e_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e2176cbef33e_51, and_assoc]
example : (check_e2176cbef33e_51 false false false false, check_e2176cbef33e_51 false false false true, check_e2176cbef33e_51 true false false false) =
    (false, true, true) := by decide

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文
第三十四条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_3b8c7ecd69cf_34 := reached 20231201
theorem rule_3b8c7ecd69cf_34 (d : Nat) (h : check_3b8c7ecd69cf_34 d) (later : Nat) (le : d ≤ later) :
    check_3b8c7ecd69cf_34 later := reached_later h le
example : ¬ check_3b8c7ecd69cf_34 20231130 ∧ check_3b8c7ecd69cf_34 20231201 := by
  unfold check_3b8c7ecd69cf_34 reached
  decide

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文
第二十五条　从事烟花爆竹批发的经营者向从事烟花爆竹零售的经营者供应本区域禁止经营的烟花爆竹的，由应急管理主管部门责令停止违法行为，处二万元以上十万元以下的罚款，并没收非法经营的物品及违法所得；情节严重的，吊销烟花爆竹经营许可证。
从事烟花爆竹零售的经营者，销售本区域禁止经营的烟花爆竹的，由应急管理主管部门责令停止违法行为，处一千元以上五千元以下罚款，并没收非法经营的物品及违法所得；情节严重的，吊销烟花爆竹经营许可证。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_8d50c6508339_25 := inBand 2000000 10000000
theorem rule_8d50c6508339_25 (fen : Nat) :
    check_8d50c6508339_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8d50c6508339_25 1999999, check_8d50c6508339_25 2000000, check_8d50c6508339_25 10000000, check_8d50c6508339_25 10000001) =
    (false, true, true, false) := by decide

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文
第二十六条　在禁止燃放烟花爆竹的时间、地点和区域燃放烟花爆竹，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，并处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
因违法燃放烟花爆竹产生社会生活噪声，干扰他人正常生活、工作和学习，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_8d50c6508339_26 := inBand 10000 50000
theorem rule_8d50c6508339_26 (fen : Nat) :
    check_8d50c6508339_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_8d50c6508339_26 9999, check_8d50c6508339_26 10000, check_8d50c6508339_26 50000, check_8d50c6508339_26 50001) =
    (false, true, true, false) := by decide

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文
第二十八条　在禁止、限制燃放烟花爆竹区域从事婚庆、殡仪等服务的单位或者个人，为顾客提供违法燃放烟花爆竹服务的，由公安机关责令改正，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8d50c6508339_28 := inBand 100000 500000
theorem rule_8d50c6508339_28 (fen : Nat) :
    check_8d50c6508339_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8d50c6508339_28 99999, check_8d50c6508339_28 100000, check_8d50c6508339_28 500000, check_8d50c6508339_28 500001) =
    (false, true, true, false) := by decide

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文
第二十九条　在禁止、限制燃放烟花爆竹区域的物业服务企业对其物业管理区域内违法燃放烟花爆竹的行为未履行劝阻义务，或者未及时向公安机关举报的，由公安机关处以警告；情节严重的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8d50c6508339_29 := inBand 100000 500000
theorem rule_8d50c6508339_29 (fen : Nat) :
    check_8d50c6508339_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8d50c6508339_29 99999, check_8d50c6508339_29 100000, check_8d50c6508339_29 500000, check_8d50c6508339_29 500001) =
    (false, true, true, false) := by decide

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文
第三十条　在禁止、限制燃放烟花爆竹区域提供宴席服务的饭店、酒店、宾馆等经营者，对宴席活动中违法燃放烟花爆竹的行为未履行劝阻义务，或者未及时向公安机关举报的，由公安机关处以警告；情节严重的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8d50c6508339_30 := inBand 100000 500000
theorem rule_8d50c6508339_30 (fen : Nat) :
    check_8d50c6508339_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8d50c6508339_30 99999, check_8d50c6508339_30 100000, check_8d50c6508339_30 500000, check_8d50c6508339_30 500001) =
    (false, true, true, false) := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第三十条　违反本条例第九条规定，电动自行车销售者未建立进货台账和销售台账、未公示或者披露相关信息的，由市场监督管理部门责令改正；拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_0d4b833aeb67_30 := inBand 100000 300000
theorem rule_0d4b833aeb67_30 (fen : Nat) :
    check_0d4b833aeb67_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_0d4b833aeb67_30 99999, check_0d4b833aeb67_30 100000, check_0d4b833aeb67_30 300000, check_0d4b833aeb67_30 300001) =
    (false, true, true, false) := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第三十一条　违反本条例第十条第二款规定，从事拼装、加装、改装电动自行车经营性活动的，由市场监督管理部门处二千元以上一万元以下罚款；有违法所得的，没收违法所得。
从事前款活动，构成生产或者销售不符合强制性国家标准电动自行车行为的，由市场监督管理部门依照《中华人民共和国产品质量法》《中华人民共和国认证认可条例》等有关法律、法规予以处罚。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_0d4b833aeb67_31 := inBand 200000 1000000
theorem rule_0d4b833aeb67_31 (fen : Nat) :
    check_0d4b833aeb67_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0d4b833aeb67_31 199999, check_0d4b833aeb67_31 200000, check_0d4b833aeb67_31 1000000, check_0d4b833aeb67_31 1000001) =
    (false, true, true, false) := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第三十三条　违反本条例第二十三条第二款规定的，由消防救援机构或者乡镇人民政府、街道办事处责令改正；拒不改正的，对经营性单位和个人处一千元以上五千元以下罚款，对非经营性单位和个人处一百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0d4b833aeb67_33 := inBand 100000 500000
theorem rule_0d4b833aeb67_33 (fen : Nat) :
    check_0d4b833aeb67_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0d4b833aeb67_33 99999, check_0d4b833aeb67_33 100000, check_0d4b833aeb67_33 500000, check_0d4b833aeb67_33 500001) =
    (false, true, true, false) := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第三十四条　违反本条例第二十七条第三项规定的，由城市管理主管部门约谈其相关负责人，责令改正；拒不改正的，可以限制车辆投放。
违反本条例第二十七条第七项、第八项规定的，由城市管理主管部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_0d4b833aeb67_34 := inBand 500000 1000000
theorem rule_0d4b833aeb67_34 (fen : Nat) :
    check_0d4b833aeb67_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0d4b833aeb67_34 499999, check_0d4b833aeb67_34 500000, check_0d4b833aeb67_34 1000000, check_0d4b833aeb67_34 1000001) =
    (false, true, true, false) := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第三十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_0d4b833aeb67_37 := reached 20250101
theorem rule_0d4b833aeb67_37 (d : Nat) (h : check_0d4b833aeb67_37 d) (later : Nat) (le : d ≤ later) :
    check_0d4b833aeb67_37 later := reached_later h le
example : ¬ check_0d4b833aeb67_37 20241231 ∧ check_0d4b833aeb67_37 20250101 := by
  unfold check_0d4b833aeb67_37 reached
  decide

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文
第十五条　县级文化（文物）主管部门应当在红色文化遗存保护名录公布之日起九十日内，完成对已公布的不可移动红色文化遗存保护标志的设置。保护标志的样式由市文化（文物）主管部门统一制定。
任何单位和个人不得擅自设置、移动或者涂改、损毁保护标志。
日数余量 · 「九十日内」
-/
def check_099bab24fe28_15 := remaining .day 90
theorem rule_099bab24fe28_15 (used : Nat) :
    (∃ r : Int, check_099bab24fe28_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_099bab24fe28_15 .day 89, check_099bab24fe28_15 .day 90, check_099bab24fe28_15 .day 91, check_099bab24fe28_15 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文
第三十六条　违反本条例规定，有下列行为之一的，由所在地公安机关和县级文化、城乡规划（建设）、环境保护等主管部门依法处理：
（一）擅自在红色文化遗存的保护范围和建设控制地带内进行项目建设和工程施工的；
（二）在红色文化遗存的保护范围和建设控制地带内进行项目建设和工程施工，其工程建设方案未经城乡规划（建设）主管部门批准，或者未按照批准的工程建设方案进行施工的；
（三）擅自修缮不可移动红色文化遗存，明显改变遗存原状的；
（四）擅自迁移或者拆除不可移动红色文化遗存的；
（五）擅自在原址上重建已经全部毁坏的不可移动红色文化遗存，造成遗存破坏的；
（六）对红色文化遗存及其环境造成污染，或者对红色文化遗存生态环境和历史风貌造成破坏的；
（七）擅自在红色文化遗存的保护范围和建设控制地带内存放易燃、易爆、易腐蚀物品的；
（八）在红色文化遗存的保护范围和建设控制地带内违规用水、用电、用气、用火，造成红色文化遗存损毁的；
（九）擅自在红色文化遗存的保护范围内设置广告设施，对红色文化遗存本体或者其历史风貌造成破坏的。
任一情形 · 「违反本条例规定，有下列行为之一的，由所在地公安机关和县级文化、城乡规划（建设）、环境保护等主管部门依法处理：」
-/
def check_099bab24fe28_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_099bab24fe28_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_099bab24fe28_36 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_099bab24fe28_36, and_assoc]
example : (check_099bab24fe28_36 false false false false false false false false false, check_099bab24fe28_36 false false false false false false false false true, check_099bab24fe28_36 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文
第三十八条　违反本条例规定，以歪曲、贬损等方式使用红色文化遗存的，由所在地县级文化（文物）主管部门给予警告，责令停止违法行为、限期消除影响；拒不改正或者造成严重后果的，对单位处二万元以上十万元以下的罚款，对个人处五千元以上二万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_099bab24fe28_38 := inBand 2000000 10000000
theorem rule_099bab24fe28_38 (fen : Nat) :
    check_099bab24fe28_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_099bab24fe28_38 1999999, check_099bab24fe28_38 2000000, check_099bab24fe28_38 10000000, check_099bab24fe28_38 10000001) =
    (false, true, true, false) := by decide

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文
第四十一条　本条例自2018年3月1日起施行。
施行日 · 「本条例自2018年3月1日起施行。」
-/
def check_099bab24fe28_41 := reached 20180301
theorem rule_099bab24fe28_41 (d : Nat) (h : check_099bab24fe28_41 d) (later : Nat) (le : d ≤ later) :
    check_099bab24fe28_41 later := reached_later h le
example : ¬ check_099bab24fe28_41 20180228 ∧ check_099bab24fe28_41 20180301 := by
  unfold check_099bab24fe28_41 reached
  decide

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文
第四十三条　违反本条例第二十九条规定，有下列情形之一的，由县人民政府城市管理部门或者县人民政府确定的其他监督管理部门责令停止违法行为、限期恢复原状或者采取其他补救措施；造成严重后果的，对单位处以五万元以上十万元以下罚款，对个人处以一万元以上五万元以下罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任：
（一）非国有传统风貌建筑的保护责任人未按照传统风貌建筑保护图则对传统风貌建筑进行保养维护、修缮，造成传统风貌建筑的格局、高度、体量、外观形象、色彩等传统风貌破坏的；
（二）故意损毁、破坏传统风貌建筑的；
（三）具备维护和修缮能力的非国有传统风貌建筑的保护责任人未履行保护责任造成传统风貌建筑损毁、坍塌的。
国有传统风貌建筑的保护责任人有前款规定情形的，由所在单位或者上级主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；逾期不改正造成严重后果的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_2a2e8e301f15_43 := inBand 5000000 10000000
theorem rule_2a2e8e301f15_43 (fen : Nat) :
    check_2a2e8e301f15_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2a2e8e301f15_43 4999999, check_2a2e8e301f15_43 5000000, check_2a2e8e301f15_43 10000000, check_2a2e8e301f15_43 10000001) =
    (false, true, true, false) := by decide

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文
第四十四条　违反本条例第三十一条第三项规定，擅自设置、移动或者涂改、损毁保护标志的，由县人民政府城市管理部门或者县人民政府确定的其他监督管理部门责令限期改正；逾期不改正的，对单位处以一万元以上五万元以下罚款，对个人处以一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2a2e8e301f15_44 := inBand 1000000 5000000
theorem rule_2a2e8e301f15_44 (fen : Nat) :
    check_2a2e8e301f15_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2a2e8e301f15_44 999999, check_2a2e8e301f15_44 1000000, check_2a2e8e301f15_44 5000000, check_2a2e8e301f15_44 5000001) =
    (false, true, true, false) := by decide

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文
第四十五条　违反本条例第三十一条第十三项规定，在历史城区开设的作坊实施产生粉尘污染的行为的，由县人民政府确定的监督管理部门责令改正；拒不改正的，责令停产停业，并处二万元以上十万元以下的罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_2a2e8e301f15_45 := inBand 2000000 10000000
theorem rule_2a2e8e301f15_45 (fen : Nat) :
    check_2a2e8e301f15_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_2a2e8e301f15_45 1999999, check_2a2e8e301f15_45 2000000, check_2a2e8e301f15_45 10000000, check_2a2e8e301f15_45 10000001) =
    (false, true, true, false) := by decide

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文
第四十八条　本条例自2020年11月28日起施行。
施行日 · 「本条例自2020年11月28日起施行。」
-/
def check_2a2e8e301f15_48 := reached 20201128
theorem rule_2a2e8e301f15_48 (d : Nat) (h : check_2a2e8e301f15_48 d) (later : Nat) (le : d ≤ later) :
    check_2a2e8e301f15_48 later := reached_later h le
example : ¬ check_2a2e8e301f15_48 20201127 ∧ check_2a2e8e301f15_48 20201128 := by
  unfold check_2a2e8e301f15_48 reached
  decide

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文
第四十六条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_02ca895d971c_46 := reached 20201001
theorem rule_02ca895d971c_46 (d : Nat) (h : check_02ca895d971c_46 d) (later : Nat) (le : d ≤ later) :
    check_02ca895d971c_46 later := reached_later h le
example : ¬ check_02ca895d971c_46 20200930 ∧ check_02ca895d971c_46 20201001 := by
  unfold check_02ca895d971c_46 reached
  decide

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文
第十五条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目，改建增加排污量或者改变排放污染物种类的建设项目；
（二）使用含磷洗涤剂，滥用化肥；
（三）破坏湿地、毁林开荒、损害植被等破坏水环境生态平衡的行为；
（四）种植会引起土壤退化、地表水污染的速生树种；
（五）从事可能严重影响饮用水水源水量或者水质的矿产勘查、开采活动；
（六）向水体排放持久性有机污染物、病原微生物、放射性废水等有毒有害物质；
（七）毒鱼、炸鱼、电鱼；
（八）使用剧毒、高毒、高残留农药；
（九）擅自排放、倾倒工业、生活污水和垃圾；
（十）其他严重污染饮用水水源的行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_c2062644816b_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c2062644816b_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c2062644816b_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c2062644816b_15, and_assoc]
example : (check_c2062644816b_15 false false false false false false false false false false, check_c2062644816b_15 false false false false false false false false false true, check_c2062644816b_15 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文
第三十七条　违反本条例规定，在饮用水水源准保护区内使用剧毒、高毒、高残留农药的，由县级人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下的罚款，农药使用者为个人的，处一千元以上一万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_c2062644816b_37 := inBand 5000000 10000000
theorem rule_c2062644816b_37 (fen : Nat) :
    check_c2062644816b_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c2062644816b_37 4999999, check_c2062644816b_37 5000000, check_c2062644816b_37 10000000, check_c2062644816b_37 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
