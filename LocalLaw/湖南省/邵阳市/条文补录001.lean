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

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文
第十七条　本规定自2023年10月1日起施行。
施行日 · 「本规定自2023年10月1日起施行。」
-/
def check_193bcf9ccfb6_17 := reached 20231001
theorem rule_193bcf9ccfb6_17 (d : Nat) (h : check_193bcf9ccfb6_17 d) (later : Nat) (le : d ≤ later) :
    check_193bcf9ccfb6_17 later := reached_later h le
example : ¬ check_193bcf9ccfb6_17 20230930 ∧ check_193bcf9ccfb6_17 20231001 := by
  unfold check_193bcf9ccfb6_17 reached
  decide

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文
第十七条　任何单位和个人不得破坏乡村清洁，禁止下列行为：
（一）未及时回收农药、肥料等农业投入品的包装废弃物和农用薄膜，并将农药包装废弃物交由专门的机构或者组织进行无害化处理；
（二）擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾、建筑垃圾；
（三）向沟渠、河流、池塘、水库、湖泊等水体直排生活污水、粪便；
（四）丢弃动物尸体；
（五）在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
（六）其他破坏乡村清洁的行为。
禁止行为 · 「任何单位和个人不得破坏乡村清洁，禁止下列行为：」
-/
def check_c0b764f00d2f_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c0b764f00d2f_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c0b764f00d2f_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c0b764f00d2f_17, and_assoc]
example : (check_c0b764f00d2f_17 false false false false false false, check_c0b764f00d2f_17 false false false false false true, check_c0b764f00d2f_17 true false false false false false) =
    (false, true, true) := by decide

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文
第三十七条　报请批准的地方性法规在省人民代表大会常务委员会批准后三十日内，由市人民代表大会常务委员会发布公告予以公布，并在《邵阳日报》上刊登公告和地方性法规全文。公告中应当载明该地方性法规的制定机关、通过和施行日期，并注明批准机关和批准时间。
地方性法规公布后，应当在《邵阳市人民代表大会常务委员会公报》和邵阳人大网上全文刊登。在公报上刊登的地方性法规文本为标准文本。地方性法规被修改的，应当公布新的地方性法规文本。地方性法规被废止的，应当由市人民代表大会常务委员会发布公告予以公布。
地方性法规发布公告予以公布之日起十日内，市人民代表大会常务委员会应当将有关地方性法规标准文本和公告等书面报送省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_75fba41cc3e6_37 := remaining .day 30
theorem rule_75fba41cc3e6_37 (used : Nat) :
    (∃ r : Int, check_75fba41cc3e6_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_75fba41cc3e6_37 .day 29, check_75fba41cc3e6_37 .day 30, check_75fba41cc3e6_37 .day 31, check_75fba41cc3e6_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文
第四十条　法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。法规解释应当自公布之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_75fba41cc3e6_40 := remaining .day 30
theorem rule_75fba41cc3e6_40 (used : Nat) :
    (∃ r : Int, check_75fba41cc3e6_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_75fba41cc3e6_40 .day 29, check_75fba41cc3e6_40 .day 30, check_75fba41cc3e6_40 .day 31, check_75fba41cc3e6_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邵阳市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
原文
第十四条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_01c33a4a831a_14 := reached 20240201
theorem rule_01c33a4a831a_14 (d : Nat) (h : check_01c33a4a831a_14 d) (later : Nat) (le : d ≤ later) :
    check_01c33a4a831a_14 later := reached_later h le
example : ¬ check_01c33a4a831a_14 20240131 ∧ check_01c33a4a831a_14 20240201 := by
  unfold check_01c33a4a831a_14 reached
  decide

/- 《邵阳市农村集中式饮用水安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca
原文
第十条　本规定自2023年6月1日起施行。
施行日 · 「本规定自2023年6月1日起施行。」
-/
def check_8f59b241da07_10 := reached 20230601
theorem rule_8f59b241da07_10 (d : Nat) (h : check_8f59b241da07_10 d) (later : Nat) (le : d ≤ later) :
    check_8f59b241da07_10 later := reached_later h le
example : ¬ check_8f59b241da07_10 20230531 ∧ check_8f59b241da07_10 20230601 := by
  unfold check_8f59b241da07_10 reached
  decide

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文
第十七条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_94c339873187_17 := reached 20230601
theorem rule_94c339873187_17 (d : Nat) (h : check_94c339873187_17 d) (later : Nat) (le : d ≤ later) :
    check_94c339873187_17 later := reached_later h le
example : ¬ check_94c339873187_17 20230531 ∧ check_94c339873187_17 20230601 := by
  unfold check_94c339873187_17 reached
  decide

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文
第十八条　城市公园、广场内禁止下列行为：
（一）翻越栏杆、绿篱，随地吐痰、便溺，乱扔垃圾、杂物等行为；
（二）悬挂、张贴、涂写、刻画、散发广告品等行为；
（三）在非指定区域游泳、轮滑、垂钓、烧烤等行为；
（四）摆摊设点、乱搭棚架、圈（放）养家禽家畜、种植瓜果蔬菜以及其他圈占场地的行为；
（五）损坏建（构）筑物、景观、设施、设备等行为；
（六）损毁草坪、花卉、树木等，恐吓、捕捉和伤害动物的行为；
（七）燃放烟花爆竹、放孔明灯、焚烧冥纸冥币等行为；
（八）其他违反法律法规规定的行为。
禁止行为 · 「城市公园、广场内禁止下列行为：」
-/
def check_fce4dcc2ca80_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fce4dcc2ca80_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fce4dcc2ca80_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fce4dcc2ca80_18, and_assoc]
example : (check_fce4dcc2ca80_18 false false false false false false false false, check_fce4dcc2ca80_18 false false false false false false false true, check_fce4dcc2ca80_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文
第二十二条　违反本条例第十三条规定，擅自在城市公园、广场内举办盈利性促销活动的，由城市管理部门责令改正，并处二千元以上一万元以下罚款，造成损失的，依法承担赔偿责任；未与管理机构签订协议，在城市公园、广场举办公益性展览及宣传活动的，由城市管理部门责令改正，造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_fce4dcc2ca80_22 := inBand 200000 1000000
theorem rule_fce4dcc2ca80_22 (fen : Nat) :
    check_fce4dcc2ca80_22 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_fce4dcc2ca80_22 199999, check_fce4dcc2ca80_22 200000, check_fce4dcc2ca80_22 1000000, check_fce4dcc2ca80_22 1000001) =
    (false, true, true, false) := by decide

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文
第二十三条　违反本条例第十五条规定，在城市公园、广场内从事体育健身、文化娱乐活动，产生的噪声超过区域环境排放标准的；或者十二时至十五时、二十一时至次日七时，在城市公园、广场打陀螺、使用扩音设备，或者从事其他产生噪声干扰周围生活环境的活动的，由城市管理部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_fce4dcc2ca80_23 := inBand 20000 100000
theorem rule_fce4dcc2ca80_23 (fen : Nat) :
    check_fce4dcc2ca80_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_fce4dcc2ca80_23 19999, check_fce4dcc2ca80_23 20000, check_fce4dcc2ca80_23 100000, check_fce4dcc2ca80_23 100001) =
    (false, true, true, false) := by decide

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文
第二十五条　违反本条例第十七条规定，携带犬类或者其他具有攻击性的宠物进入城市综合公园和管理机构禁止进入的其他城市公园、广场的，或者携带宠物进入准入的城市公园、广场时，没有有效管护的，由城市管理部门给予警告，并责令改正；拒不改正的，处二百元以上五百元以下罚款。
违反本条例第十七条规定，携带宠物进入准入的城市公园、广场时，未及时清理宠物排泄物的，由城市管理部门给予警告，并责令改正；拒不改正的，处二十元以上一百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_fce4dcc2ca80_25 := inBand 20000 50000
theorem rule_fce4dcc2ca80_25 (fen : Nat) :
    check_fce4dcc2ca80_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_fce4dcc2ca80_25 19999, check_fce4dcc2ca80_25 20000, check_fce4dcc2ca80_25 50000, check_fce4dcc2ca80_25 50001) =
    (false, true, true, false) := by decide

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文
第二十六条　违反本条例第十八条规定，按下列办法处罚：
（一）翻越栏杆、绿篱，随地吐痰、便溺，乱扔垃圾、杂物，悬挂、张贴、涂写、刻画、散发广告品，在非指定区域游泳、轮滑、垂钓、烧烤的，由城市管理部门给予警告，并责令改正；拒不改正的，处二十元以上一百元以下罚款。
（二）摆摊设点、乱搭棚架、圈（放）养家禽家畜、种植瓜果蔬菜以及其他圈占场地的行为的，由城市管理部门给予警告，并责令改正；拒不改正的，处一百元以上五百元以下罚款。
（三）损坏建（构）筑物、景观、设施、设备，损毁草坪、花卉、树木等，恐吓、捕捉和伤害动物，燃放烟花爆竹、放孔明灯、焚烧冥纸冥币的，由城市管理部门给予警告，并责令改正；拒不改正的，处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_fce4dcc2ca80_26 := inBand 2000 10000
theorem rule_fce4dcc2ca80_26 (fen : Nat) :
    check_fce4dcc2ca80_26 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_fce4dcc2ca80_26 1999, check_fce4dcc2ca80_26 2000, check_fce4dcc2ca80_26 10000, check_fce4dcc2ca80_26 10001) =
    (false, true, true, false) := by decide

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文
第二十七条　管理机构未履行本条例规定的职责，有下列行为之一的，由城市管理部门责令改正，并对直接负责的主管人员和其他直接责任人员依法追究相关责任：
（一）违反规定在城市公园、广场范围内进行建设的，或者开设商业服务项目的；
（二）城市公园、广场管理达不到相关标准和要求的；
（三）擅自改变城市公园、广场的功能，擅自进行经营性开发的；
（四）将城市公园、广场管理用房用于经营的；
（五）其他违法、失职行为。
任一情形 · 「管理机构未履行本条例规定的职责，有下列行为之一的，由城市管理部门责令改正，并对直接负责的主管人员和其他直接责任人员依法追究相关责任：」
-/
def check_fce4dcc2ca80_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fce4dcc2ca80_27 (x1 x2 x3 x4 x5 : Bool) :
    check_fce4dcc2ca80_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fce4dcc2ca80_27, and_assoc]
example : (check_fce4dcc2ca80_27 false false false false false, check_fce4dcc2ca80_27 false false false false true, check_fce4dcc2ca80_27 true false false false false) =
    (false, true, true) := by decide

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文
第六条　本市城市、县城规划区内的单位和有劳动能力的公民，应当依照有关规定履行植树和其他绿化义务。
各机关、团体、部队和企业、事业单位以及本市城市、县城规划区内的居住小区应当创建园林式单位、园林式小区。
任何单位和个人都有权劝阻、制止、检举侵占绿地、损害树木花草和破坏绿化设施的行为。
城市管理部门应当向社会公布举报投诉电话和管理服务联系方式。城市管理部门接到举报投诉后，应当及时调查处理，并在受理之日起十个工作日内将处理情况答复举报投诉人。
工作日数余量 · 「十个工作日内」
-/
def check_20e99a3c1324_6 := remaining .workday 10
theorem rule_20e99a3c1324_6 (used : Nat) :
    (∃ r : Int, check_20e99a3c1324_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_20e99a3c1324_6 .workday 9, check_20e99a3c1324_6 .workday 10, check_20e99a3c1324_6 .workday 11, check_20e99a3c1324_6 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文
第二十六条　禁止下列损害城市绿化及其设施的行为：
（一）践踏花草、攀折树枝、采摘花果、剪取种条、采挖种苗；
（二）借用树木作为支撑物或者固定物悬挂物体；
（三）在城市绿地内焚烧物品，倾倒垃圾、堆放杂物，排放有毒有害物质，采石取土，开垦种植；
（四）挖根剥皮，浇灌损害性液体，用水泥、沥青等硬化树穴；
（五）破坏树木支架、绿化带栏杆、绿篱、花坛、建筑小品；
（六）擅自在城市绿地内设置广告牌，搭建建筑物、构筑物和其他设施；
（七）其他损坏绿化或者绿化设施的行为。
禁止行为 · 「禁止下列损害城市绿化及其设施的行为：」
-/
def check_20e99a3c1324_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_20e99a3c1324_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_20e99a3c1324_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_20e99a3c1324_26, and_assoc]
example : (check_20e99a3c1324_26 false false false false false false false, check_20e99a3c1324_26 false false false false false false true, check_20e99a3c1324_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文
第三十一条　 违反本条例第二十二条、第二十三条规定，擅自砍伐、毁损树木，或者未按照规定补植树木的，由城市管理部门责令停止违法行为，并处五百元以上五千元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_20e99a3c1324_31 := inBand 50000 500000
theorem rule_20e99a3c1324_31 (fen : Nat) :
    check_20e99a3c1324_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_20e99a3c1324_31 49999, check_20e99a3c1324_31 50000, check_20e99a3c1324_31 500000, check_20e99a3c1324_31 500001) =
    (false, true, true, false) := by decide

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文
第三十二条　 违反本条例第二十六条规定，损害城市绿化及其设施的，由城市管理部门责令停止违法行为，给予警告，限期改正；拒不改正的，可以并处以一百元以上一千元以下的罚款；造成损失的，依法赔偿损失。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_20e99a3c1324_32 := inBand 10000 100000
theorem rule_20e99a3c1324_32 (fen : Nat) :
    check_20e99a3c1324_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_20e99a3c1324_32 9999, check_20e99a3c1324_32 10000, check_20e99a3c1324_32 100000, check_20e99a3c1324_32 100001) =
    (false, true, true, false) := by decide

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文
第三十六条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_20e99a3c1324_36 := reached 20190101
theorem rule_20e99a3c1324_36 (d : Nat) (h : check_20e99a3c1324_36 d) (later : Nat) (le : d ≤ later) :
    check_20e99a3c1324_36 later := reached_later h le
example : ¬ check_20e99a3c1324_36 20181231 ∧ check_20e99a3c1324_36 20190101 := by
  unfold check_20e99a3c1324_36 reached
  decide

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文
第二十七条　违反本条例第九条第一款第二项至第七项、第十条、第十三条第二款第二项至第四项规定，造成大气颗粒物污染的，由住房和城乡建设主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a75f9036b285_27 := inBand 1000000 10000000
theorem rule_a75f9036b285_27 (fen : Nat) :
    check_a75f9036b285_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a75f9036b285_27 999999, check_a75f9036b285_27 1000000, check_a75f9036b285_27 10000000, check_a75f9036b285_27 10000001) =
    (false, true, true, false) := by decide

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文
第二十九条　违反本条例第十六条第二款、第三款规定，未落实矿山开采大气颗粒物污染防治要求的，由生态环境主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
违反本条例第十八条规定，未落实采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物的排放的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_a75f9036b285_29 := inBand 1000000 10000000
theorem rule_a75f9036b285_29 (fen : Nat) :
    check_a75f9036b285_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a75f9036b285_29 999999, check_a75f9036b285_29 1000000, check_a75f9036b285_29 10000000, check_a75f9036b285_29 10000001) =
    (false, true, true, false) := by decide

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文
第三十条　违反本条例第十九条规定，在市、县（市、区）人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由市、县（市、区）人民政府确定的监督管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_a75f9036b285_30 := inBand 50000 500000
theorem rule_a75f9036b285_30 (fen : Nat) :
    check_a75f9036b285_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a75f9036b285_30 49999, check_a75f9036b285_30 50000, check_a75f9036b285_30 500000, check_a75f9036b285_30 500001) =
    (false, true, true, false) := by decide

/- 《邵阳市小广告发布管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732
原文
第十一条　本规定自2023年10月1日起施行。
施行日 · 「本规定自2023年10月1日起施行。」
-/
def check_e0c8da5680cb_11 := reached 20231001
theorem rule_e0c8da5680cb_11 (d : Nat) (h : check_e0c8da5680cb_11 d) (later : Nat) (le : d ≤ later) :
    check_e0c8da5680cb_11 later := reached_later h le
example : ¬ check_e0c8da5680cb_11 20230930 ∧ check_e0c8da5680cb_11 20231001 := by
  unfold check_e0c8da5680cb_11 reached
  decide

/- 《邵阳市崀山脐橙产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193249a62c238fe
原文
第十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_225c2b875bbf_10 := reached 20250101
theorem rule_225c2b875bbf_10 (d : Nat) (h : check_225c2b875bbf_10 d) (later : Nat) (le : d ≤ later) :
    check_225c2b875bbf_10 later := reached_later h le
example : ¬ check_225c2b875bbf_10 20241231 ∧ check_225c2b875bbf_10 20250101 := by
  unfold check_225c2b875bbf_10 reached
  decide

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文
第二十八条　违反本条例第八条第六项规定，行人不按照交通标志、交通标线、交通信号灯通行，不走人行横道或者过街设施，随意横穿马路，跨越、倚坐、踩踏道路隔离设施的，由公安机关交通管理部门处警告或者五元以上二十元以下罚款。
罚款区间 · 「五元以上二十元以下罚款」
-/
def check_e495f8387536_28 := inBand 500 2000
theorem rule_e495f8387536_28 (fen : Nat) :
    check_e495f8387536_28 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 1500 :=
  offset_iff 500 2000 fen (by decide)
example : (check_e495f8387536_28 499, check_e495f8387536_28 500, check_e495f8387536_28 2000, check_e495f8387536_28 2001) =
    (false, true, true, false) := by decide

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文
第三十三条　本条例自2021年4月1日起施行。
施行日 · 「本条例自2021年4月1日起施行。」
-/
def check_e495f8387536_33 := reached 20210401
theorem rule_e495f8387536_33 (d : Nat) (h : check_e495f8387536_33 d) (later : Nat) (le : d ≤ later) :
    check_e495f8387536_33 later := reached_later h le
example : ¬ check_e495f8387536_33 20210331 ∧ check_e495f8387536_33 20210401 := by
  unfold check_e495f8387536_33 reached
  decide

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文
第二十条　村民申请建房，有下列情形之一的，不予批准：
（一）不是本集体经济组织成员的；
（二）不符合村庄规划的；
（三）不符合一户一宅规定的；
（四）原有住房出卖、出租、赠与或者改作生产经营用途的；
（五）所申请的宅基地存在权属争议的；
（六）其他依法不予批准的情形。
任一情形 · 「村民申请建房，有下列情形之一的，不予批准：」
-/
def check_d61771679628_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d61771679628_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d61771679628_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d61771679628_20, and_assoc]
example : (check_d61771679628_20 false false false false false false, check_d61771679628_20 false false false false false true, check_d61771679628_20 true false false false false false) =
    (false, true, true) := by decide

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文
第三十三条　市、县（市、区）人民政府有关部门和乡镇人民政府及其工作人员，有下列情形之一的，依照有关规定追究相关人员责任：
（一）未依法编制或修改村庄规划的；
（二）未依法办理规划许可和用地审批手续的；
（三）未按照规定免费提供放线服务的；
（四）未按照规定进行规划、用地核实的；
（五）未按照要求进行整治的；
（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「市、县（市、区）人民政府有关部门和乡镇人民政府及其工作人员，有下列情形之一的，依照有关规定追究相关人员责任：」
-/
def check_d61771679628_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d61771679628_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d61771679628_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d61771679628_33, and_assoc]
example : (check_d61771679628_33 false false false false false false, check_d61771679628_33 false false false false false true, check_d61771679628_33 true false false false false false) =
    (false, true, true) := by decide

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文
第三十五条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_d61771679628_35 := reached 20210601
theorem rule_d61771679628_35 (d : Nat) (h : check_d61771679628_35 d) (later : Nat) (le : d ≤ later) :
    check_d61771679628_35 later := reached_later h le
example : ¬ check_d61771679628_35 20210531 ∧ check_d61771679628_35 20210601 := by
  unfold check_d61771679628_35 reached
  decide

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文
第四十六条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_35b2af2797c6_46 := reached 20220301
theorem rule_35b2af2797c6_46 (d : Nat) (h : check_35b2af2797c6_46 d) (later : Nat) (le : d ≤ later) :
    check_35b2af2797c6_46 later := reached_later h le
example : ¬ check_35b2af2797c6_46 20220228 ∧ check_35b2af2797c6_46 20220301 := by
  unfold check_35b2af2797c6_46 reached
  decide

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文
第七条　邵水流域县级以上人民政府及其有关部门应当组织、引导、支持、鼓励企事业单位、社会组织、志愿者等社会力量参与邵水保护。
任何单位和个人均有保护邵水的义务，有权对妨害邵水保护的行为进行投诉、举报。邵水流域县级以上人民政府应当公布投诉、举报方式，负责投诉、举报处理的责任部门或者单位应当在三个工作日内向投诉、举报人反馈受理情况，一个月内向投诉、举报人反馈调查处理情况。
对邵水保护工作成绩显著的单位和个人，由县级以上人民政府给予表彰和奖励。
工作日数余量 · 「三个工作日内」
-/
def check_324d4842daa0_7 := remaining .workday 3
theorem rule_324d4842daa0_7 (used : Nat) :
    (∃ r : Int, check_324d4842daa0_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_324d4842daa0_7 .workday 2, check_324d4842daa0_7 .workday 3, check_324d4842daa0_7 .workday 4, check_324d4842daa0_7 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文
第二十二条　在邵水河道管理范围内，禁止下列行为：
（一）未经批准或者不按照河道主管机关的规定在河道管理范围内采砂；
（二）围垦河流，以填埋、挤占、覆盖等方式侵占河道、滩地；
（三）倾倒垃圾、渣土、废弃物；
（四）利用河道、洲岛、滩地从事种植等影响行洪或者破坏生态环境的活动；
（五）从事网箱养殖等可能造成水污染的养殖活动；
（六）从事水上餐饮等可能造成水污染的经营活动；
（七）其他危害河道的行为。
禁止行为 · 「在邵水河道管理范围内，禁止下列行为：」
-/
def check_324d4842daa0_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_324d4842daa0_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_324d4842daa0_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_324d4842daa0_22, and_assoc]
example : (check_324d4842daa0_22 false false false false false false false, check_324d4842daa0_22 false false false false false false true, check_324d4842daa0_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文
第二十八条　违反本条例第二十二条第一项规定，未经批准或者不按照河道主管机关的规定在河道管理范围内采砂的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得和非法采砂机具，吊销河道采砂许可证，可以并处十万元以上三十万元以下的罚款。
违反本条例第二十二条第二项规定，围垦河道，以填埋、挤占、覆盖等方式侵占河道、滩地的，由县级以上人民政府水行政主管部门或者城市管理部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处五百元以上五万元以下的罚款；既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
违反本条例第二十二条第三项规定，在河道管理范围内倾倒垃圾、渣土、废弃物的，由县级以上人民政府水行政主管部门或者城市管理部门责令停止违法行为并限期改正，没收违法所得，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款；工程施工单位在河道管理范围内倾倒、抛撒或者堆放工程施工过程中产生建筑垃圾的，责令停止违法行为并限期改正，没收违法所得，处十万元以上一百万元以下的罚款。
"违反本条例第二十二条第四项规定，利用河道、洲岛、滩地从事种植等影响行洪或者破坏生态环境的活动的，由县级以上人民政府水行政主管部门或者城市管理部门责令停止违法行为，排除阻碍或者采取其他补救措施，可以并处警告、五百元以上五万元以下的罚款、没收违法所得。
违反本条例第二十二条第五项规定，在饮用水水源保护区内从事网箱养殖的，由县级以上人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款；在邵水流域其他区域从事网箱养殖的，由县级以上人民政府渔业主管部门责令限期拆除养殖设施，可以并处五百元以上一万元以下的罚款。
违反本条例第二十二条第六项规定，从事水上餐饮等可能造成水污染的经营活动的，由县级以上人民政府生态环境主管部门责令停业；拒不停业的，由县级以上人民政府组织生态环境、水行政等主管部门没收专门用于经营餐饮业的设施、工具等财物，可以并处二万元以上十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_324d4842daa0_28 := inBand 10000000 30000000
theorem rule_324d4842daa0_28 (fen : Nat) :
    check_324d4842daa0_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_324d4842daa0_28 9999999, check_324d4842daa0_28 10000000, check_324d4842daa0_28 30000000, check_324d4842daa0_28 30000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
