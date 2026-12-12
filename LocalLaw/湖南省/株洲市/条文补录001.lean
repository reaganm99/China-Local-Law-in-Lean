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

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文
第三十七条　市人民代表大会及其常务委员会通过的地方性法规，应当自表决通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由市人民代表大会常务委员会发布公告予以公布。
在报请省人民代表大会常务委员会批准过程中，市人民代表大会常务委员会可以授权主任会议根据省人民代表大会常务委员会和法制委员会的审查意见，对地方性法规个别条文进行修改。
日数余量 · 「自表决通过之日起十五日内」
-/
def check_ed2baa808c77_37 := remaining .day 15
theorem rule_ed2baa808c77_37 (used : Nat) :
    (∃ r : Int, check_ed2baa808c77_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ed2baa808c77_37 .day 14, check_ed2baa808c77_37 .day 15, check_ed2baa808c77_37 .day 16, check_ed2baa808c77_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文
第三十八条　公布地方性法规的公告，应当载明制定机关、批准机关和通过、批准、施行日期。
地方性法规文本以及草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报、株洲人大网上刊载，并自法规批准后三十日内将法规文本在《株洲日报》上刊载。
在市人民代表大会常务委员会公报上刊载的文本为标准文本。
日数余量 · 「三十日内」
-/
def check_ed2baa808c77_38 := remaining .day 30
theorem rule_ed2baa808c77_38 (used : Nat) :
    (∃ r : Int, check_ed2baa808c77_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ed2baa808c77_38 .day 29, check_ed2baa808c77_38 .day 30, check_ed2baa808c77_38 .day 31, check_ed2baa808c77_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文
第三十九条　常务委员会建立健全地方性法规贯彻实施机制，做好地方性法规的宣传、执法检查等工作。
新制定的地方性法规通过后，法规实施机关应当起草法规实施工作方案，保障法规全面、正确、有效实施。
新制定的地方性法规实施满二年的，法规实施机关应当自期满之日起六十日内向常务委员会报告法规实施情况。
日数余量 · 「自期满之日起六十日内」
-/
def check_ed2baa808c77_39 := remaining .day 60
theorem rule_ed2baa808c77_39 (used : Nat) :
    (∃ r : Int, check_ed2baa808c77_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_ed2baa808c77_39 .day 59, check_ed2baa808c77_39 .day 60, check_ed2baa808c77_39 .day 61, check_ed2baa808c77_39 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文
第十五条　任何单位和个人不得有下列行为：
（一）盗窃、损坏公共安全视频图像信息系统的设施、设备；
（二）非法侵入、破坏、擅自删改公共安全视频图像信息系统的运行程序和运行记录；
（三）擅自删除、修改存储期内公共安全视频图像信息系统采集的原始视频图像信息；
（四）买卖和非法使用、翻拍、复制、传播公共安全视频图像信息系统采集的视频图像信息；
（五）非法处理涉及国家安全、国家秘密的视频图像信息；
（六）无故中断、停用公共安全视频图像信息系统；
（七）遮挡公共安全视频图像采集设备或者擅自调整采集设备方向，妨碍已安装的公共安全视频图像信息系统正常使用；
（八）法律、法规规定的其他禁止行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_47f443314003_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_47f443314003_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_47f443314003_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_47f443314003_15, and_assoc]
example : (check_47f443314003_15 false false false false false false false false, check_47f443314003_15 false false false false false false false true, check_47f443314003_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文
第十九条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_47f443314003_19 := reached 20240301
theorem rule_47f443314003_19 (d : Nat) (h : check_47f443314003_19 d) (later : Nat) (le : d ≤ later) :
    check_47f443314003_19 later := reached_later h le
example : ¬ check_47f443314003_19 20240229 ∧ check_47f443314003_19 20240301 := by
  unfold check_47f443314003_19 reached
  decide

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文
第八条　村庄规划由乡（镇）人民政府组织编制和公示，经乡（镇）人民代表大会审查同意，报上级人民政府批准，由乡（镇）人民政府公布实施。公示的时间不得少于三十日。批准后二十日内公布。
村庄规划在报送审批前应当经村民代表会议讨论，并经到会人员的过半数同意。村民代表会议有三分之二以上的组成人员参加方可召开。村庄规划涉及村民小组的规划内容应当经村民小组讨论，并经本村民小组三分之二以上的户的代表同意。
村庄规划编制所需经费，市、县（市、区）人民政府应当予以保障。未通过本条第二款程序的村庄规划，财政部门不得拨付经费。
日数余量 · 「二十日内」
-/
def check_ae0edef0af31_8 := remaining .day 20
theorem rule_ae0edef0af31_8 (used : Nat) :
    (∃ r : Int, check_ae0edef0af31_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_ae0edef0af31_8 .day 19, check_ae0edef0af31_8 .day 20, check_ae0edef0af31_8 .day 21, check_ae0edef0af31_8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文
第十三条　农村村民在村庄规划区内申请宅基地时有下列情形之一的，不予批准：
（一）不符合乡（镇）土地利用总体规划和村庄规划的；
（二）将原有宅基地地上建筑物出卖、出租、赠与或者改为经营场所等非生活居住用途后，再申请宅基地建房的；
（三）原有宅基地面积能够解决分户需要的；
（四）已享受征地拆迁补偿或者安置的；
（五）所申请的宅基地存在权属争议的；
（六）其他依法不予批准的情形。
任一情形 · 「农村村民在村庄规划区内申请宅基地时有下列情形之一的，不予批准：」
-/
def check_ae0edef0af31_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ae0edef0af31_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ae0edef0af31_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ae0edef0af31_13, and_assoc]
example : (check_ae0edef0af31_13 false false false false false false, check_ae0edef0af31_13 false false false false false true, check_ae0edef0af31_13 true false false false false false) =
    (false, true, true) := by decide

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文
第二十一条　村庄规划区内禁止下列行为：
（一）损坏村庄的房屋、公共设施；
（二）擅自砍伐或者毁坏树木花草，破坏村容村貌和环境卫生；
（三）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾、建筑垃圾；
（四）损坏文物古迹、古树名木；
（五）破坏、损毁、侵占山体、水域；
（六）破坏、污染饮用水源，污染水环境和大气环境；
（七）恢复和建造宗族墓地，建造永固性墓穴、活人墓；
（八）其他严重破坏村庄规划和影响人居环境的。
禁止行为 · 「村庄规划区内禁止下列行为：」
-/
def check_ae0edef0af31_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ae0edef0af31_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ae0edef0af31_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ae0edef0af31_21, and_assoc]
example : (check_ae0edef0af31_21 false false false false false false false false, check_ae0edef0af31_21 false false false false false false false true, check_ae0edef0af31_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第十三条　设置户外招牌应当符合专项规划、技术规范和城市容貌标准。
有下列情形之一的，不得设置户外招牌：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（三）妨碍生产或者人民生活，损害市容市貌的；
（四）在国家机关、文物保护单位、风景名胜区等建筑控制地带，或者县级以上地方人民政府禁止设置户外招牌的区域设置的。
任一情形 · 「有下列情形之一的，不得设置户外招牌：」
-/
def check_28ac0bec9152_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_28ac0bec9152_13 (x1 x2 x3 x4 : Bool) :
    check_28ac0bec9152_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_28ac0bec9152_13, and_assoc]
example : (check_28ac0bec9152_13 false false false false, check_28ac0bec9152_13 false false false true, check_28ac0bec9152_13 true false false false) =
    (false, true, true) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第十八条　公民应当爱护公共卫生环境，不得有下列行为：
（一）随地吐痰、便溺；
（二）乱倒污水、粪便；
（三）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾；
（四）法律法规规定的其他影响城市环境卫生的行为。
禁止行为 · 「公民应当爱护公共卫生环境，不得有下列行为：」
-/
def check_28ac0bec9152_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_28ac0bec9152_18 (x1 x2 x3 x4 : Bool) :
    check_28ac0bec9152_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_28ac0bec9152_18, and_assoc]
example : (check_28ac0bec9152_18 false false false false, check_28ac0bec9152_18 false false false true, check_28ac0bec9152_18 true false false false) =
    (false, true, true) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第五十条　城市管理部门、城市管理相关部门有下列情形之一的，由市、县（市、区）人民政府责令改正，并视情节轻重，追究直接负责的主管人员和其他直接责任人员的责任：
（一）应当移送有权处理部门或者执法机关处理的案件而不及时移送的；
（二）继续行使已经交由城市管理部门集中行使的行政处罚权的；
（三）拒绝提供或者不按规定提供资料或者专业意见的；
（四）不履行或者不正确履行本条例规定的其他职责的。
任一情形 · 「城市管理部门、城市管理相关部门有下列情形之一的，由市、县（市、区）人民政府责令改正，并视情节轻重，追究直接负责的主管人员和其他直接责任人员的责任：」
-/
def check_28ac0bec9152_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_28ac0bec9152_50 (x1 x2 x3 x4 : Bool) :
    check_28ac0bec9152_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_28ac0bec9152_50, and_assoc]
example : (check_28ac0bec9152_50 false false false false, check_28ac0bec9152_50 false false false true, check_28ac0bec9152_50 true false false false) =
    (false, true, true) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第五十一条　违反第九条第一款第一项规定未保持环境卫生整洁的，由城市管理部门责令改正；拒不改正的，处两百元以上两千元以下的罚款。
罚款区间 · 「两百元以上两千元以下的罚款」
-/
def check_28ac0bec9152_51 := inBand 20000 200000
theorem rule_28ac0bec9152_51 (fen : Nat) :
    check_28ac0bec9152_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_28ac0bec9152_51 19999, check_28ac0bec9152_51 20000, check_28ac0bec9152_51 200000, check_28ac0bec9152_51 200001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第五十二条　违反第十条规定的，由城市管理部门责令改正，可以处一千元以上一万元以下的罚款；造成市政设施损害的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_28ac0bec9152_52 := inBand 100000 1000000
theorem rule_28ac0bec9152_52 (fen : Nat) :
    check_28ac0bec9152_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_28ac0bec9152_52 99999, check_28ac0bec9152_52 100000, check_28ac0bec9152_52 1000000, check_28ac0bec9152_52 1000001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第五十三条　违反第十二条第二款规定，未经城市管理部门同意，擅自设置大型户外广告，影响市容的，由城市管理部门责令改正，限期拆除，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_28ac0bec9152_53 := inBand 50000 500000
theorem rule_28ac0bec9152_53 (fen : Nat) :
    check_28ac0bec9152_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_28ac0bec9152_53 49999, check_28ac0bec9152_53 50000, check_28ac0bec9152_53 500000, check_28ac0bec9152_53 500001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第五十四条　违反第十三条规定设置户外招牌影响市容的，由城市管理部门责令改正，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_28ac0bec9152_54 := inBand 50000 500000
theorem rule_28ac0bec9152_54 (fen : Nat) :
    check_28ac0bec9152_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_28ac0bec9152_54 49999, check_28ac0bec9152_54 50000, check_28ac0bec9152_54 500000, check_28ac0bec9152_54 500001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第五十五条　违反第十四条第二款规定，未取得行政许可，从事城市生活垃圾经营性清扫、收集、运输、处理，厨余垃圾经营性收集、运输、无害化处理，城市建筑垃圾处置的，由城市管理部门责令改正，处三千元以上三万元以下的罚款。
违反第十五条第二款规定，产生厨余垃圾的单位和其他生产经营者未将厨余垃圾交由具备相应资质条件的单位进行运输的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
违反第十五条第三款规定，产生、收集厨余垃圾的单位和其他生产经营者未将厨余垃圾交由具备相应资质条件的单位进行无害化处理的，由城市管理部门责令改正，没收违法所得，并对单位处十万元以上一百万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_28ac0bec9152_55 := inBand 300000 3000000
theorem rule_28ac0bec9152_55 (fen : Nat) :
    check_28ac0bec9152_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_28ac0bec9152_55 299999, check_28ac0bec9152_55 300000, check_28ac0bec9152_55 3000000, check_28ac0bec9152_55 3000001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第五十六条　违反第十六条规定，不按照规定的方式、时间运输建筑垃圾的，由城市管理部门责令改正，处五百元以上五千元以下的罚款；未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由城市管理部门责令改正，处二千元以上二万元以下的罚款。拒不改正的，车辆不得上道路行驶。
违反第十六条规定，在运输过程中沿途丢弃、抛撒、遗撒建筑垃圾的，由城市管理部门责令改正，依据《中华人民共和国生态环境法典》第一千一百六十九条的规定处罚。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_28ac0bec9152_56 := inBand 50000 500000
theorem rule_28ac0bec9152_56 (fen : Nat) :
    check_28ac0bec9152_56 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_28ac0bec9152_56 49999, check_28ac0bec9152_56 50000, check_28ac0bec9152_56 500000, check_28ac0bec9152_56 500001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第五十七条　违反第十八条第一项、第二项规定的，由城市管理部门责令改正，可以处警告或者一百元以下的罚款。
违反第十八条第三项规定的，由城市管理部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_28ac0bec9152_57 := inBand 10000 100000
theorem rule_28ac0bec9152_57 (fen : Nat) :
    check_28ac0bec9152_57 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_28ac0bec9152_57 9999, check_28ac0bec9152_57 10000, check_28ac0bec9152_57 100000, check_28ac0bec9152_57 100001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第五十九条　违反第二十一条第二款规定，擅自占用城市绿地的，由城市管理部门责令限期退还，恢复原状，赔偿损失，可以处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_28ac0bec9152_59 := inBand 300000 3000000
theorem rule_28ac0bec9152_59 (fen : Nat) :
    check_28ac0bec9152_59 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_28ac0bec9152_59 299999, check_28ac0bec9152_59 300000, check_28ac0bec9152_59 3000000, check_28ac0bec9152_59 3000001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第六十条　违反第二十二条规定，未制定古树名木保护方案或者未按照规定备案的，由古树名木主管部门责令限期改正；逾期未改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_28ac0bec9152_60 := inBand 50000 500000
theorem rule_28ac0bec9152_60 (fen : Nat) :
    check_28ac0bec9152_60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_28ac0bec9152_60 49999, check_28ac0bec9152_60 50000, check_28ac0bec9152_60 500000, check_28ac0bec9152_60 500001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第六十一条　违反第二十三条规定，擅自占用或者挖掘城市道路、占用或者破坏盲道等无障碍设施、占用城市桥梁下空间的，由城市管理部门责令改正；拒不改正的，由城市管理部门采取措施恢复原状，费用由违法者承担，可以处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_28ac0bec9152_61 := inBand 200000 2000000
theorem rule_28ac0bec9152_61 (fen : Nat) :
    check_28ac0bec9152_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_28ac0bec9152_61 199999, check_28ac0bec9152_61 200000, check_28ac0bec9152_61 2000000, check_28ac0bec9152_61 2000001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第六十二条　违反第二十四条第一项、第三项规定的，由城市管理部门责令改正，赔偿损失，对单位处一千元以上五千元以下的罚款，对个人处一百元以上五百元以下的罚款。
违反第二十四条第二项、第四项规定的，由城市管理部门责令改正，赔偿损失，对单位处一千元以上一万元以下的罚款，对个人处二百元以上一千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_28ac0bec9152_62 := inBand 100000 500000
theorem rule_28ac0bec9152_62 (fen : Nat) :
    check_28ac0bec9152_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_28ac0bec9152_62 99999, check_28ac0bec9152_62 100000, check_28ac0bec9152_62 500000, check_28ac0bec9152_62 500001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第六十三条　违反第二十五条第四款规定，由城市管理部门责令改正，对单位可以处二千元以上二万元以下的罚款；对个人可以处二百元以上二千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_28ac0bec9152_63 := inBand 200000 2000000
theorem rule_28ac0bec9152_63 (fen : Nat) :
    check_28ac0bec9152_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_28ac0bec9152_63 199999, check_28ac0bec9152_63 200000, check_28ac0bec9152_63 2000000, check_28ac0bec9152_63 2000001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第六十四条　违反第二十八条第一款第五项规定，建设单位、施工单位未按照规定取得证明，十二时至十四时在噪声敏感建筑物集中区域内从事产生噪声的建筑施工作业的，由城市管理部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，可以责令暂停施工。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_28ac0bec9152_64 := inBand 1000000 10000000
theorem rule_28ac0bec9152_64 (fen : Nat) :
    check_28ac0bec9152_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_28ac0bec9152_64 999999, check_28ac0bec9152_64 1000000, check_28ac0bec9152_64 10000000, check_28ac0bec9152_64 10000001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第六十五条　违反第二十九条第一款规定的，由城市管理部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反第二十九条第二款规定的，由城市管理部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款。
违反第二十九条第三款规定的，由城市管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_28ac0bec9152_65 := inBand 500000 5000000
theorem rule_28ac0bec9152_65 (fen : Nat) :
    check_28ac0bec9152_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_28ac0bec9152_65 499999, check_28ac0bec9152_65 500000, check_28ac0bec9152_65 5000000, check_28ac0bec9152_65 5000001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第六十六条　违反第三十一条第二款规定，燃放烟花爆竹后未及时清理燃放废弃物的，由城市管理部门责令改正，可以处一百元以上二千元以下的罚款。
罚款区间 · 「一百元以上二千元以下的罚款」
-/
def check_28ac0bec9152_66 := inBand 10000 200000
theorem rule_28ac0bec9152_66 (fen : Nat) :
    check_28ac0bec9152_66 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (check_28ac0bec9152_66 9999, check_28ac0bec9152_66 10000, check_28ac0bec9152_66 200000, check_28ac0bec9152_66 200001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第六十七条　违反第三十二条第一款规定，在人行道上违法停车，驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍行人通行的，由城市管理部门处二十元以上一百元以下的罚款，同时录入公安机关交通管理部门行政处罚信息系统。城市管理部门可以将车辆拖离现场，但应当及时告知当事人。
罚款区间 · 「二十元以上一百元以下的罚款」
-/
def check_28ac0bec9152_67 := inBand 2000 10000
theorem rule_28ac0bec9152_67 (fen : Nat) :
    check_28ac0bec9152_67 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_28ac0bec9152_67 1999, check_28ac0bec9152_67 2000, check_28ac0bec9152_67 10000, check_28ac0bec9152_67 10001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第六十八条　违反第三十三条第二款规定，故意毁损、移动、涂改道路停车泊位等交通设施的，由公安机关交通管理部门责令改正，赔偿损失，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_28ac0bec9152_68 := inBand 50000 200000
theorem rule_28ac0bec9152_68 (fen : Nat) :
    check_28ac0bec9152_68 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_28ac0bec9152_68 49999, check_28ac0bec9152_68 50000, check_28ac0bec9152_68 200000, check_28ac0bec9152_68 200001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第六十九条　违反第三十四条第二款规定，摩托车、电动摩托车、助力车加装伞具影响交通安全的，由公安机关交通管理部门责令改正；拒不改正的，处二十元以上二百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_28ac0bec9152_69 := inBand 2000 20000
theorem rule_28ac0bec9152_69 (fen : Nat) :
    check_28ac0bec9152_69 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_28ac0bec9152_69 1999, check_28ac0bec9152_69 2000, check_28ac0bec9152_69 20000, check_28ac0bec9152_69 20001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第七十条　违反第三十五条第二项规定影响市容环境卫生的，由城市管理部门责令改正，可以对单位处二千元以上二万元以下的罚款，对个人处二百元以上一千元以下的罚款。
违反第三十五条第三项规定影响市容环境卫生的，由城市管理部门责令改正，处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_28ac0bec9152_70 := inBand 20000 100000
theorem rule_28ac0bec9152_70 (fen : Nat) :
    check_28ac0bec9152_70 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_28ac0bec9152_70 19999, check_28ac0bec9152_70 20000, check_28ac0bec9152_70 100000, check_28ac0bec9152_70 100001) =
    (false, true, true, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第七十一条　违反第三十六条第二款规定的，由城市管理部门责令限期改正；逾期不改正的，对市场开办者处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_28ac0bec9152_71 := inBand 100000 1000000
theorem rule_28ac0bec9152_71 (fen : Nat) :
    check_28ac0bec9152_71 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_28ac0bec9152_71 99999, check_28ac0bec9152_71 100000, check_28ac0bec9152_71 1000000, check_28ac0bec9152_71 1000001) =
    (false, true, true, false) := by decide

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文
第二十条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_df2181ab4a52_20 := reached 20250301
theorem rule_df2181ab4a52_20 (d : Nat) (h : check_df2181ab4a52_20 d) (later : Nat) (le : d ≤ later) :
    check_df2181ab4a52_20 later := reached_later h le
example : ¬ check_df2181ab4a52_20 20250228 ∧ check_df2181ab4a52_20 20250301 := by
  unfold check_df2181ab4a52_20 reached
  decide

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文
第十三条　在城市改造、工业企业搬迁和改造等过程中发现有价值的工业遗存，公民、法人和其他组织应当向文物行政主管部门报告。
公民、法人和其他组织可以向文物行政主管部门推荐工业遗产，文物行政主管部门应当在三十日内作出答复。
日数余量 · 「三十日内」
-/
def check_3914d4ff0e53_13 := remaining .day 30
theorem rule_3914d4ff0e53_13 (used : Nat) :
    (∃ r : Int, check_3914d4ff0e53_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3914d4ff0e53_13 .day 29, check_3914d4ff0e53_13 .day 30, check_3914d4ff0e53_13 .day 31, check_3914d4ff0e53_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文
第十八条　市、县级工业遗产名录公布后，文物行政主管部门应当在六十日内明确保护责任人，指导其制定保护方案。
市、县（市、区）人民政府文物行政主管部门应当加强日常巡查，定期对工业遗产的保护情况进行检查、评估，及时查处和纠正工业遗产保护过程中的违法行为。
日数余量 · 「六十日内」
-/
def check_3914d4ff0e53_18 := remaining .day 60
theorem rule_3914d4ff0e53_18 (used : Nat) :
    (∃ r : Int, check_3914d4ff0e53_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_3914d4ff0e53_18 .day 59, check_3914d4ff0e53_18 .day 60, check_3914d4ff0e53_18 .day 61, check_3914d4ff0e53_18 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文
第二十四条　在不可移动物质工业遗产保护范围和建设控制地带内，不得有下列行为：
（一）擅自移动、拆除、损坏工业遗产保护标识、界桩和其他保护设施；
（二）在工业遗产或者保护设施上涂污、刻划、张贴、攀爬；
（三）违规倾倒、堆放垃圾或者排放污染物；
（四）违规采矿、采砂、采石、取土、打井、挖建沟渠池塘、深翻土地等改变地形地貌；
（五）新建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品设施；
（六）进行与工业遗产保护工作无关的建设工程或者爆破、钻探、挖掘等作业；
（七）其他有损于工业遗产保护的行为。
禁止行为 · 「在不可移动物质工业遗产保护范围和建设控制地带内，不得有下列行为：」
-/
def check_3914d4ff0e53_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3914d4ff0e53_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3914d4ff0e53_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3914d4ff0e53_24, and_assoc]
example : (check_3914d4ff0e53_24 false false false false false false false, check_3914d4ff0e53_24 false false false false false false true, check_3914d4ff0e53_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文
第三十五条　违反本条例第二十三条第一款规定，在不可移动物质工业遗产保护范围和建设控制地带内实施与工业遗产保护相关的作业不符合工业遗产保护专项规划，危害工业遗产安全、破坏历史风貌和环境风貌的，由文物行政主管部门责令改正；拒不改正并造成严重后果的，对单位处五千元以上五万元以下的罚款，对个人处五百元以上五千元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_3914d4ff0e53_35 := inBand 500000 5000000
theorem rule_3914d4ff0e53_35 (fen : Nat) :
    check_3914d4ff0e53_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3914d4ff0e53_35 499999, check_3914d4ff0e53_35 500000, check_3914d4ff0e53_35 5000000, check_3914d4ff0e53_35 5000001) =
    (false, true, true, false) := by decide

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文
第三十六条　违反本条例第二十四条第一项、第二项规定，由文物行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，可以处二百元以下的罚款；有违法所得的，没收违法所得。
违反本条例第二十四条第三项规定，由有关行政主管部门依照《中华人民共和国生态环境法典》等法律法规的规定处理。
违反本条例第二十四条第四项、第五项、第六项规定，由文物行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，可以对单位处五千元以上五万元以下的罚款，对个人处五百元以上五千元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_3914d4ff0e53_36 := inBand 500000 5000000
theorem rule_3914d4ff0e53_36 (fen : Nat) :
    check_3914d4ff0e53_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3914d4ff0e53_36 499999, check_3914d4ff0e53_36 500000, check_3914d4ff0e53_36 5000000, check_3914d4ff0e53_36 5000001) =
    (false, true, true, false) := by decide

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文
第十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_f4e8343e0238_15 := reached 20250101
theorem rule_f4e8343e0238_15 (d : Nat) (h : check_f4e8343e0238_15 d) (later : Nat) (le : d ≤ later) :
    check_f4e8343e0238_15 later := reached_later h le
example : ¬ check_f4e8343e0238_15 20241231 ∧ check_f4e8343e0238_15 20250101 := by
  unfold check_f4e8343e0238_15 reached
  decide

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文
第十九条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_7d8ce92a3769_19 := reached 20251001
theorem rule_7d8ce92a3769_19 (d : Nat) (h : check_7d8ce92a3769_19 d) (later : Nat) (le : d ≤ later) :
    check_7d8ce92a3769_19 later := reached_later h le
example : ¬ check_7d8ce92a3769_19 20250930 ∧ check_7d8ce92a3769_19 20251001 := by
  unfold check_7d8ce92a3769_19 reached
  decide

/- 《株洲市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b
原文
第七条　禁止烟花爆竹生产企业实施下列行为：
（一）具有多个生产经营场所的企业未实行安全、生产和资产统一管理的，或者多股东各自独立进行生产活动的；
（二）出租、出借、转让安全生产许可证进行生产经营的；
（三）违规出租生产经营场所、生产线、设施设备和工（库）房的；
（四）超定员、超药量、超许可范围、超设计生产能力、改变工房设计用途、擅自改变生产工艺流程的；
（五）使用按照国家标准规定禁止使用或者禁忌配伍的物质生产的；
（六）其他违反法律法规规章的生产行为。
禁止行为 · 「禁止烟花爆竹生产企业实施下列行为：」
-/
def check_41bd9f400a26_7 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_41bd9f400a26_7 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_41bd9f400a26_7 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_41bd9f400a26_7, and_assoc]
example : (check_41bd9f400a26_7 false false false false false false, check_41bd9f400a26_7 false false false false false true, check_41bd9f400a26_7 true false false false false false) =
    (false, true, true) := by decide

/- 《株洲市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b
原文
第二十七条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_41bd9f400a26_27 := reached 20211101
theorem rule_41bd9f400a26_27 (d : Nat) (h : check_41bd9f400a26_27 d) (later : Nat) (le : d ≤ later) :
    check_41bd9f400a26_27 later := reached_later h le
example : ¬ check_41bd9f400a26_27 20211031 ∧ check_41bd9f400a26_27 20211101 := by
  unfold check_41bd9f400a26_27 reached
  decide

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文
第十一条　任何单位和个人不得擅自在电力杆塔等电力设施上附挂电力线、通信线、广播电视线，以及宣传条幅、广告牌等物件。擅自附挂的，电力设施所有人或者管理人有权要求附挂人拆除；造成损失的，附挂人应当承担赔偿责任。
因路径等原因确需附挂的，附挂人应当向电力设施所有人或者管理人提出书面申请，电力设施所有人或者管理人自接到申请后十个工作日内依据相关技术标准予以书面答复。符合技术标准的，双方应当签订附挂协议并落实安全保护措施。
禁止在电力电缆专用管道内敷设其他管线。
市、县（市、区）人民政府应当统筹相关部门、单位，对违规附挂、敷设且存在安全隐患的物件或者管线予以整治。
工作日数余量 · 「十个工作日内」
-/
def check_c4140f9d5dbf_11 := remaining .workday 10
theorem rule_c4140f9d5dbf_11 (used : Nat) :
    (∃ r : Int, check_c4140f9d5dbf_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c4140f9d5dbf_11 .workday 9, check_c4140f9d5dbf_11 .workday 10, check_c4140f9d5dbf_11 .workday 11, check_c4140f9d5dbf_11 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文
第十六条　有下列危害电力设施安全的紧急情况之一的，电力设施所有人或者管理人可以依法对树木、竹子、藤蔓等植物采取修剪、砍伐或者其他处理措施，排除妨碍，消除危险：
（一）生产作业、交通事故或者突发事件等致使树木、竹子倾斜或者倒伏危及电力设施安全；
（二）树木、竹子生长即将或者已经造成放电、碰线等安全事故；
（三）藤蔓攀附危及电力线路或者变电站、开关站、储能站等厂（站）内电力设施安全；
（四）冰灾等自然灾害造成树木、竹子危及电力设施安全；
（五）法律法规规定的危及电力设施安全的其他紧急情况。
依照前款规定采取处理措施的，电力设施所有人或者管理人应当规范组织、保障安全，并自紧急情况结束之日起七个工作日内告知植物所有人或者管理人。对树木进行砍伐的，还应当自紧急情况结束之日起三十日内将砍伐情况报告所在地林业、城市管理等主管部门。
涉及古树名木和其他濒危、稀有植物的，应当按照法律、法规的有关规定执行。
工作日数余量 · 「自紧急情况结束之日起七个工作日内」
-/
def check_c4140f9d5dbf_16 := remaining .workday 7
theorem rule_c4140f9d5dbf_16 (used : Nat) :
    (∃ r : Int, check_c4140f9d5dbf_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_c4140f9d5dbf_16 .workday 6, check_c4140f9d5dbf_16 .workday 7, check_c4140f9d5dbf_16 .workday 8, check_c4140f9d5dbf_16 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文
第十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_2f6d0f1aee5e_16 := reached 20240101
theorem rule_2f6d0f1aee5e_16 (d : Nat) (h : check_2f6d0f1aee5e_16 d) (later : Nat) (le : d ≤ later) :
    check_2f6d0f1aee5e_16 later := reached_later h le
example : ¬ check_2f6d0f1aee5e_16 20231231 ∧ check_2f6d0f1aee5e_16 20240101 := by
  unfold check_2f6d0f1aee5e_16 reached
  decide

end LocalLaw.Supplement
