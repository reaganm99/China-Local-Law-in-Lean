import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文
第十二条　代表在市人民代表大会会议期间提出的建议、批评和意见，由大会秘书处代表建议意见工作机构受理，并根据其内容和有关单位的职责，确定承办单位。
市人民代表大会会议结束后一个月内，由市人大常委会和市人民政府统一交办。市人大常委会人事代表工作委员会和市人民政府办公室负责代表建议、批评和意见交办的具体工作。
代表在市人民代表大会闭会期间提出的建议、批评和意见，由市人大常委会人事代表工作委员会自收到之日起七个工作日内交办。
期限余量 · 「自收到之日起七个工作日内」
-/
def left_ff80808174686e4f01747ae5fda309db := remaining .workday 7
theorem rule_ff80808174686e4f01747ae5fda309db (used : Nat) :
    (∃ r : Int, left_ff80808174686e4f01747ae5fda309db .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80808174686e4f01747ae5fda309db .workday 6, left_ff80808174686e4f01747ae5fda309db .workday 7, left_ff80808174686e4f01747ae5fda309db .workday 8, left_ff80808174686e4f01747ae5fda309db .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文
第二十七条　市人民政府、市监察委员会、市中级人民法院、市人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将报告送交常务委员会有关专门委员会或者常务委员会工作机构、办事机构征求意见，相关专门委员会或者常务委员会工作机构、办事机构应当在五个工作日内反馈意见。
市人民政府、市监察委员会、市中级人民法院、市人民检察院对报告修改后，在常务委员会举行会议的十日前送交常务委员会。
常务委员会办公室应当在常务委员会举行会议的七日前，将报告发给常务委员会组成人员。
期限余量 · 「五个工作日内」
-/
def left_ff8081819ff54a6401a1384c81ce2c04 := remaining .workday 5
theorem rule_ff8081819ff54a6401a1384c81ce2c04 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a1384c81ce2c04 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819ff54a6401a1384c81ce2c04 .workday 4, left_ff8081819ff54a6401a1384c81ce2c04 .workday 5, left_ff8081819ff54a6401a1384c81ce2c04 .workday 6, left_ff8081819ff54a6401a1384c81ce2c04 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第二十七条　业主委员会应当自选举产生之日起三十日内，向物业所在地的县（市、区）物业管理主管部门和街道办事处、乡（镇）人民政府办理备案手续。
业主委员会换届、委员资格终止或者变更，应当按照本条例的规定重新备案。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff8081818a22132f018a83910f6671aa := remaining .day 30
theorem rule_ff8081818a22132f018a83910f6671aa (used : Nat) :
    (∃ r : Int, left_ff8081818a22132f018a83910f6671aa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a22132f018a83910f6671aa .day 29, left_ff8081818a22132f018a83910f6671aa .day 30, left_ff8081818a22132f018a83910f6671aa .day 31, left_ff8081818a22132f018a83910f6671aa .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第十七条　养犬人的相关信息发生变更的，养犬人应当自变更之日起十五日内，到原登记机关办理变更登记。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff808181799df6140179acff5c182001 := remaining .day 15
theorem rule_ff808181799df6140179acff5c182001 (used : Nat) :
    (∃ r : Int, left_ff808181799df6140179acff5c182001 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181799df6140179acff5c182001 .day 14, left_ff808181799df6140179acff5c182001 .day 15, left_ff808181799df6140179acff5c182001 .day 16, left_ff808181799df6140179acff5c182001 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文
第六十三条　市人民代表大会及其常务委员会制定、修改、废止法规，应当在通过后十五日内，向省人民代表大会常务委员会提出报请批准的法规，并附法规的文本、说明以及有关立法资料。
期限余量 · 「十五日内」
-/
def left_ff808181927f0931019305a3e2707810 := remaining .day 15
theorem rule_ff808181927f0931019305a3e2707810 (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019305a3e2707810 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0931019305a3e2707810 .day 14, left_ff808181927f0931019305a3e2707810 .day 15, left_ff808181927f0931019305a3e2707810 .day 16, left_ff808181927f0931019305a3e2707810 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文
第四十一条　违反本条例第三十四条规定的，由生态环境主管部门责令改正，并处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff80808174681d4a01747ad8ed8b1278 := inBand 2000000 20000000
theorem rule_ff80808174681d4a01747ad8ed8b1278 (fen : Nat) :
    fine_ff80808174681d4a01747ad8ed8b1278 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff80808174681d4a01747ad8ed8b1278 1999999, fine_ff80808174681d4a01747ad8ed8b1278 2000000, fine_ff80808174681d4a01747ad8ed8b1278 20000000, fine_ff80808174681d4a01747ad8ed8b1278 20000001) =
    (false, true, true, false) := by decide

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文
第二十三条　违反第十一条第二款第一项规定的，由应县人民政府市容环境卫生行政部门或其委托的单位除责令其纠正违法行为、采取补救措施外，可以并处警告或者处以五十元以下的罚款。
违反第十一条第二款第二、三项规定的，由应急管理部门消防机构予以警告或者处五百元以下的罚款；情节严重的，依照有关法律、行政法规的规定处罚。
违反第十一条第二款第四、五项规定的，尚不严重的，由公安机关或者文物所在单位给予警告，可以并处二百元以下的罚款。
违反第十一条第二款第六项规定的，由文物行政部门给予警告；造成严重后果的，处二千元以上二万元以下的罚款；对负有责任的主管人员和其他直接责任人员依法给予行政处分。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff80808174681d4a01747209e8660e9c := inBand 200000 2000000
theorem rule_ff80808174681d4a01747209e8660e9c (fen : Nat) :
    fine_ff80808174681d4a01747209e8660e9c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80808174681d4a01747209e8660e9c 199999, fine_ff80808174681d4a01747209e8660e9c 200000, fine_ff80808174681d4a01747209e8660e9c 2000000, fine_ff80808174681d4a01747209e8660e9c 2000001) =
    (false, true, true, false) := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第三十条　违反本条例第十七条第一项规定，在公共场所便溺，乱丢烟头、口香糖、果皮、纸屑、塑料袋等废弃物的，由城市管理主管部门责令改正、采取补救措施，可以并处警告或者一百元以上二百元以下罚款。
违反本条例第十七条第二项规定的，由卫生健康行政主管部门处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff808181791b807701798cd88f166c50 := inBand 10000 20000
theorem rule_ff808181791b807701798cd88f166c50 (fen : Nat) :
    fine_ff808181791b807701798cd88f166c50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff808181791b807701798cd88f166c50 9999, fine_ff808181791b807701798cd88f166c50 10000, fine_ff808181791b807701798cd88f166c50 20000, fine_ff808181791b807701798cd88f166c50 20001) =
    (false, true, true, false) := by decide

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文
第四十九条　违反本条例规定，有下列行为之一的，由市、县（市、区）人民政府水行政主管部门责令停止违法行为，采取补救措施，并处一万元以上五万元以下的罚款，违反治安管理处罚法的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；给他人造成损失的，依法承担赔偿责任：
（一）在水工程保护范围内，从事影响水工程运行和危害水工程安全的爆破、打井、采石、取土等活动；
（二）侵占、毁坏水工程及堤防、护岸等有关设施和毁坏防汛、水文监测、水文地质监测设施。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818187c29b5001882ca856da3bc5 := inBand 1000000 5000000
theorem rule_ff80818187c29b5001882ca856da3bc5 (fen : Nat) :
    fine_ff80818187c29b5001882ca856da3bc5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818187c29b5001882ca856da3bc5 999999, fine_ff80818187c29b5001882ca856da3bc5 1000000, fine_ff80818187c29b5001882ca856da3bc5 5000000, fine_ff80818187c29b5001882ca856da3bc5 5000001) =
    (false, true, true, false) := by decide

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文
第三十六条　因涉及人身财产安全、扑救森林火灾、防洪抢险、重大林业有害生物灾害紧急处置等紧急情况需要采伐林地上林木的，可以根据有关规定或者应急处置方案先行采伐。
组织采伐的单位或者部门应当自紧急情况结束之日起三十日内，将采伐林木的情况报告所在地县（市、区）人民政府林业主管部门。
期限余量 · 「自紧急情况结束之日起三十日内」
-/
def left_ff8081818f19d3bc018f93adeb636d5e := remaining .day 30
theorem rule_ff8081818f19d3bc018f93adeb636d5e (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f93adeb636d5e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d3bc018f93adeb636d5e .day 29, left_ff8081818f19d3bc018f93adeb636d5e .day 30, left_ff8081818f19d3bc018f93adeb636d5e .day 31, left_ff8081818f19d3bc018f93adeb636d5e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文
第十四条　电动自行车车辆所有人应当自车辆购置之日起三十日内，向居住地所在辖区公安机关交通管理部门申请办理登记上牌手续，并提交以下证明、凭证：
（一）车辆所有人身份证明；
（二）购车发票或者车辆其他合法来源证明；
（三）车辆整车出厂合格证明。
期限余量 · 「自行车车辆所有人应当自车辆购置之日起三十日内」
-/
def left_ff80808177e757ac01781b0c8c8e35cf := remaining .day 30
theorem rule_ff80808177e757ac01781b0c8c8e35cf (used : Nat) :
    (∃ r : Int, left_ff80808177e757ac01781b0c8c8e35cf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808177e757ac01781b0c8c8e35cf .day 29, left_ff80808177e757ac01781b0c8c8e35cf .day 30, left_ff80808177e757ac01781b0c8c8e35cf .day 31, left_ff80808177e757ac01781b0c8c8e35cf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文
第三十六条　违反本条例规定，有下列行为之一的，由水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款；情节严重的，吊销其取水许可证。
（一）未经批准擅自取水的；
（二）超定额取水的；
（三）未经批准擅自改变取水用途的；
（四）其他未依照批准的取水许可规定条件取水的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80818199614c1a01997fdb1299598e := inBand 2000000 10000000
theorem rule_ff80818199614c1a01997fdb1299598e (fen : Nat) :
    fine_ff80818199614c1a01997fdb1299598e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818199614c1a01997fdb1299598e 1999999, fine_ff80818199614c1a01997fdb1299598e 2000000, fine_ff80818199614c1a01997fdb1299598e 10000000, fine_ff80818199614c1a01997fdb1299598e 10000001) =
    (false, true, true, false) := by decide

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文
第二十九条　违反本条例规定，在一级、二级保护区内倾倒、堆放、储存危险化学品和有毒有害废弃物的，由生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染物，并处二万元以上二十万元以下的罚款；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff80808174686e4f01747206ae5f047d := inBand 2000000 20000000
theorem rule_ff80808174686e4f01747206ae5f047d (fen : Nat) :
    fine_ff80808174686e4f01747206ae5f047d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff80808174686e4f01747206ae5f047d 1999999, fine_ff80808174686e4f01747206ae5f047d 2000000, fine_ff80808174686e4f01747206ae5f047d 20000000, fine_ff80808174686e4f01747206ae5f047d 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
