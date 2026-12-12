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

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文
第四十八条　市人民代表大会及其常务委员会表决通过的地方性法规，由市人民代表大会常务委员会报请自治区人民代表大会常务委员会批准。
常务委员会有关工作机构应当在地方性法规表决通过后三十日内将报请批准的书面报告、地方性法规文本及其说明和有关资料，报送自治区人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_41f2a22450c3_48 := remaining .day 30
theorem rule_41f2a22450c3_48 (used : Nat) :
    (∃ r : Int, check_41f2a22450c3_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_41f2a22450c3_48 .day 29, check_41f2a22450c3_48 .day 30, check_41f2a22450c3_48 .day 31, check_41f2a22450c3_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文
第四十九条　公布地方性法规的常务委员会公告应当标明该地方性法规的制定机关、通过日期、批准机关、批准日期和施行日期。
市人民代表大会及其常务委员会通过的地方性法规，经自治区人民代表大会常务委员会批准之日起七日内，由市人民代表大会常务委员会发布公告，其文本以及草案的说明、审议结果报告等，应当及时在《乌海市人民代表大会常务委员会公报》和《乌海日报》以及乌海人大网上以规范汉字、蒙古文两种文字刊载。
在《乌海市人民代表大会常务委员会公报》上刊登的地方性法规文本为标准文本。
日数余量 · 「自治区人民代表大会常务委员会批准之日起七日内」
-/
def check_41f2a22450c3_49 := remaining .day 7
theorem rule_41f2a22450c3_49 (used : Nat) :
    (∃ r : Int, check_41f2a22450c3_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_41f2a22450c3_49 .day 6, check_41f2a22450c3_49 .day 7, check_41f2a22450c3_49 .day 8, check_41f2a22450c3_49 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第十三条　在承接新建物业前，物业服务人和建设单位应当在区住宅物业行政主管部门的指导监督下，按照有关规定和前期物业管理合同的约定，对物业管理区域内共用部位、共用设施设备进行承接查验，确认现场查验结果，形成查验记录，签订物业承接查验协议。承接查验协议应当对物业承接查验基本情况、存在问题、解决方法及时限、双方权利义务、违约责任等事项作出约定。对于承接查验发现的问题，建设单位应当在三十日内予以整改。
建设单位不得要求物业服务人承接不符合交付条件或者未经查验的物业。物业服务人不得承接未经查验的物业，物业服务人擅自承接未经查验的物业，因共用部位、共用设施设备缺陷给业主造成损害的，应当依法承担赔偿责任。
日数余量 · 「三十日内」
-/
def check_c3302dcfc62a_13 := remaining .day 30
theorem rule_c3302dcfc62a_13 (used : Nat) :
    (∃ r : Int, check_c3302dcfc62a_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c3302dcfc62a_13 .day 29, check_c3302dcfc62a_13 .day 30, check_c3302dcfc62a_13 .day 31, check_c3302dcfc62a_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第十四条　承接查验的物业，应当具备下列条件：
（一）取得建设工程竣工验收、消防验收等合格证明文件；
（二）供水、排水、供电、供暖、供气、通信、安防、公共照明、有线电视等设施设备已按照规划设计要求建成，专有部分和共有部分的供水、供电、供气、供暖已安装经检验合格的独立计量器具，且已依法办理手续；
（三）道路、绿地、安防和物业管理用房等公共配套设施和生活垃圾分类投放和收运等公共服务设施已按照规划设计要求建成，并满足使用功能要求；
（四）电梯、二次供水、高压供电、消防设施、压力容器、电子监控系统等设施设备取得使用合格证书；
（五）物业使用、维护保养、管理的相关技术资料完整齐全；
（六）法律、法规规定的其他条件。
全部条件 · 「承接查验的物业，应当具备下列条件：」
-/
def check_c3302dcfc62a_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_c3302dcfc62a_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c3302dcfc62a_14 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_c3302dcfc62a_14, and_assoc]
example : (check_c3302dcfc62a_14 true true true true true true, check_c3302dcfc62a_14 true true true true true false, check_c3302dcfc62a_14 false true true true true true) =
    (true, false, false) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第十六条　物业项目分期开发建设的，建设单位与物业服务人可以根据开发进度分期办理物业交接手续，在承接最后一期物业时，办理物业项目整体交接手续。
建设单位应当自物业交接后三十日内，持承接查验资料到属地镇人民政府、街道办事处备案。物业承接查验档案属于全体业主所有，业主有权免费查询。
日数余量 · 「三十日内」
-/
def check_c3302dcfc62a_16 := remaining .day 30
theorem rule_c3302dcfc62a_16 (used : Nat) :
    (∃ r : Int, check_c3302dcfc62a_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c3302dcfc62a_16 .day 29, check_c3302dcfc62a_16 .day 30, check_c3302dcfc62a_16 .day 31, check_c3302dcfc62a_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第二十三条　业主委员会成员有下列情形之一的，应当暂停履行职责，并由业主委员会或者社区提请业主大会终止其委员资格：
（一）不具备与业主委员会工作相适应的健康条件的；
（二）本人及其配偶、直系亲属与本物业管理区域内的物业服务人有利害关系的；
（三）违反约定拒交物业服务费，经人民法院、仲裁机构生效法律文书确认，拒不执行的；
（四）被人民法院列为失信被执行人的；
（五）发生其他不宜担任业主委员会成员情形的。
任一情形 · 「业主委员会成员有下列情形之一的，应当暂停履行职责，并由业主委员会或者社区提请业主大会终止其委员资格：」
-/
def check_c3302dcfc62a_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c3302dcfc62a_23 (x1 x2 x3 x4 x5 : Bool) :
    check_c3302dcfc62a_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c3302dcfc62a_23, and_assoc]
example : (check_c3302dcfc62a_23 false false false false false, check_c3302dcfc62a_23 false false false false true, check_c3302dcfc62a_23 true false false false false) =
    (false, true, true) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第三十四条　业主共同决定解聘物业服务人的，物业服务人应当自接到通知之日起六十日内履行下列交接义务，并退出物业管理区域：
（一）移交物业共有部分；
（二）移交本条例三十条规定的档案和资料；
（三）结清预收、代收的有关费用；
（四）物业服务合同约定的其他事项。
原物业服务人不得以业主欠交物业服务费为由拒绝办理交接，不得以任何理由阻挠新物业服务人进场服务。原物业服务人拒不移交有关资料或者财物的，或者拒不退出物业管理区域的，业主委员会或者物业管理委员会可以向镇人民政府、街道办事处报告，并依法向人民法院提起诉讼，要求原物业服务人退出物业管理区域。
物业所在地的镇人民政府、街道办事处应当加强对物业服务人交接工作的监管。原物业服务人应当在办理交接至退出物业管理区域期间，维持正常的物业管理秩序。
新物业服务人不得强行接管物业，按照约定承接物业时，应当对共用部位、共用设施设备进行查验。
日数余量 · 「自接到通知之日起六十日内」
-/
def check_c3302dcfc62a_34 := remaining .day 60
theorem rule_c3302dcfc62a_34 (used : Nat) :
    (∃ r : Int, check_c3302dcfc62a_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_c3302dcfc62a_34 .day 59, check_c3302dcfc62a_34 .day 60, check_c3302dcfc62a_34 .day 61, check_c3302dcfc62a_34 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第四十四条　违反本条例第十三条第二款规定，建设单位和物业服务人交接不符合交付条件或者未经查验的物业的，由市、区人民政府城市管理综合执法部门责令限期改正；逾期未改正的，对建设单位和物业服务人分别处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_c3302dcfc62a_44 := inBand 1000000 10000000
theorem rule_c3302dcfc62a_44 (fen : Nat) :
    check_c3302dcfc62a_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c3302dcfc62a_44 999999, check_c3302dcfc62a_44 1000000, check_c3302dcfc62a_44 10000000, check_c3302dcfc62a_44 10000001) =
    (false, true, true, false) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第四十五条　建设单位违反本条例第十六条第二款规定未到属地镇人民政府、街道办事处进行承接查验备案的，由市、区人民政府城市管理综合执法部门责令限期改正；逾期未改正的，对建设单位处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_c3302dcfc62a_45 := inBand 500000 1000000
theorem rule_c3302dcfc62a_45 (fen : Nat) :
    check_c3302dcfc62a_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c3302dcfc62a_45 499999, check_c3302dcfc62a_45 500000, check_c3302dcfc62a_45 1000000, check_c3302dcfc62a_45 1000001) =
    (false, true, true, false) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第四十六条　建设单位违反本条例第十七条第二款规定，将不符合交付条件的物业交付业主使用的，由市、区人民政府城市管理综合执法部门责令限期改正；逾期未改正的，对建设单位处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_c3302dcfc62a_46 := inBand 1000000 10000000
theorem rule_c3302dcfc62a_46 (fen : Nat) :
    check_c3302dcfc62a_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c3302dcfc62a_46 999999, check_c3302dcfc62a_46 1000000, check_c3302dcfc62a_46 10000000, check_c3302dcfc62a_46 10000001) =
    (false, true, true, false) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第四十七条　物业服务人违反本条例第二十七条第一款规定，因物业管理不当未能保障电梯等特种设备正常使用的，由市、区人民政府城市管理综合执法部门责令限期改正；逾期未改正的，处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_c3302dcfc62a_47 := inBand 500000 5000000
theorem rule_c3302dcfc62a_47 (fen : Nat) :
    check_c3302dcfc62a_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c3302dcfc62a_47 499999, check_c3302dcfc62a_47 500000, check_c3302dcfc62a_47 5000000, check_c3302dcfc62a_47 5000001) =
    (false, true, true, false) := by decide

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文
第二十条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_e23b1d2ad508_20 := reached 20230901
theorem rule_e23b1d2ad508_20 (d : Nat) (h : check_e23b1d2ad508_20 d) (later : Nat) (le : d ≤ later) :
    check_e23b1d2ad508_20 later := reached_later h le
example : ¬ check_e23b1d2ad508_20 20230831 ∧ check_e23b1d2ad508_20 20230901 := by
  unfold check_e23b1d2ad508_20 reached
  decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第十一条　本市行政区域内实行养犬登记制度。
除有关法律、法规明确规定外，任何单位和个人不得在重点管理区内饲养禁养犬只。禁养犬只名录由市人民政府住房和城乡建设部门会同公安、农牧部门根据国家有关规定和实际情况确定，并向社会公布。
本条例实施前已经饲养的禁养犬只，养犬人应当在禁养犬只名录公布后九十日内迁出。
日数余量 · 「九十日内」
-/
def check_5e5821c84c33_11 := remaining .day 90
theorem rule_5e5821c84c33_11 (used : Nat) :
    (∃ r : Int, check_5e5821c84c33_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_5e5821c84c33_11 .day 89, check_5e5821c84c33_11 .day 90, check_5e5821c84c33_11 .day 91, check_5e5821c84c33_11 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第十二条　养犬人应当在获得犬只后三十日内依法办理登记手续。依法登记的涉犬行业协会、动物保护等社会组织，应当为其救助留养的犬只申请办理养犬登记。
任何组织和个人不得饲养未经免疫和登记的犬只。
日数余量 · 「三十日内」
-/
def check_5e5821c84c33_12 := remaining .day 30
theorem rule_5e5821c84c33_12 (used : Nat) :
    (∃ r : Int, check_5e5821c84c33_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5e5821c84c33_12 .day 29, check_5e5821c84c33_12 .day 30, check_5e5821c84c33_12 .day 31, check_5e5821c84c33_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第十四条　申请养犬应当符合下列条件：
（一）个人申请养犬的，申请人应当具有完全民事行为能力，有固定住所且独户居住；
（二）治安保卫重点单位申请养犬的，单位应当具备健全的养犬安全管理制度，设有安全牢固的犬笼、犬舍等设施，配备专职的管养人员。
全部条件 · 「申请养犬应当符合下列条件：」
-/
def check_5e5821c84c33_14 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_5e5821c84c33_14 (x1 x2 : Bool) :
    check_5e5821c84c33_14 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_5e5821c84c33_14]
example : (check_5e5821c84c33_14 true true, check_5e5821c84c33_14 true false, check_5e5821c84c33_14 false true) =
    (true, false, false) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第二十条　已登记注册的犬只，有下列情形之一的，养犬人应当在十日内向登记机关办理注销登记：
（一）犬只转让或者迁出本市的；
（二）犬只死亡或者失踪的；
（三）违规养犬的。
任一情形 · 「已登记注册的犬只，有下列情形之一的，养犬人应当在十日内向登记机关办理注销登记：」
-/
def check_5e5821c84c33_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5e5821c84c33_20 (x1 x2 x3 : Bool) :
    check_5e5821c84c33_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5e5821c84c33_20, and_assoc]
example : (check_5e5821c84c33_20 false false false, check_5e5821c84c33_20 false false true, check_5e5821c84c33_20 true false false) =
    (false, true, true) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第二十三条　禁止下列养犬行为：
（一）干扰他人正常生活和工作；
（二）放任、驱使犬只恐吓和伤害他人；
（三）斗犬、虐犬和弃养犬只；
（四）法律、法规规定的其他行为。
禁止行为 · 「禁止下列养犬行为：」
-/
def check_5e5821c84c33_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5e5821c84c33_23 (x1 x2 x3 x4 : Bool) :
    check_5e5821c84c33_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5e5821c84c33_23, and_assoc]
example : (check_5e5821c84c33_23 false false false false, check_5e5821c84c33_23 false false false true, check_5e5821c84c33_23 true false false false) =
    (false, true, true) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第三十四条　违反本条例第十一条规定，在重点管理区内饲养禁养犬只或者未及时将禁养犬只迁出的，由城市管理综合执法部门责令限期改正，逾期不改的，强制收容犬只，并处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_5e5821c84c33_34 := inBand 20000 100000
theorem rule_5e5821c84c33_34 (fen : Nat) :
    check_5e5821c84c33_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_5e5821c84c33_34 19999, check_5e5821c84c33_34 20000, check_5e5821c84c33_34 100000, check_5e5821c84c33_34 100001) =
    (false, true, true, false) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第三十五条　违反本条例第十二条规定，饲养未经免疫和登记犬只的，分别由农牧部门和城市管理综合执法部门责令限期改正，逾期不改的，处200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_5e5821c84c33_35 := inBand 20000 50000
theorem rule_5e5821c84c33_35 (fen : Nat) :
    check_5e5821c84c33_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_5e5821c84c33_35 19999, check_5e5821c84c33_35 20000, check_5e5821c84c33_35 50000, check_5e5821c84c33_35 50001) =
    (false, true, true, false) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第三十六条　违反本条例第十七条规定，涂改、伪造、转让、买卖或者未及时补办犬牌的，由城市管理综合执法部门责令限期改正，逾期不改的，处200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_5e5821c84c33_36 := inBand 20000 50000
theorem rule_5e5821c84c33_36 (fen : Nat) :
    check_5e5821c84c33_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_5e5821c84c33_36 19999, check_5e5821c84c33_36 20000, check_5e5821c84c33_36 50000, check_5e5821c84c33_36 50001) =
    (false, true, true, false) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第三十七条　违反本条例第十九条、第二十条规定，未依法办理信息变更或者未依法办理注销登记的，由城市管理综合执法部门责令限期改正，逾期不改的，处100元以上300元以下罚款。
罚款区间 · 「100元以上300元以下罚款」
-/
def check_5e5821c84c33_37 := inBand 10000 30000
theorem rule_5e5821c84c33_37 (fen : Nat) :
    check_5e5821c84c33_37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_5e5821c84c33_37 9999, check_5e5821c84c33_37 10000, check_5e5821c84c33_37 30000, check_5e5821c84c33_37 30001) =
    (false, true, true, false) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第三十八条　违反本条例第二十二条第一项至第五项规定，有不文明养犬行为的，由城市管理综合执法部门责令限期改正，逾期不改的，处50元以上500元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_5e5821c84c33_38 := inBand 5000 50000
theorem rule_5e5821c84c33_38 (fen : Nat) :
    check_5e5821c84c33_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_5e5821c84c33_38 4999, check_5e5821c84c33_38 5000, check_5e5821c84c33_38 50000, check_5e5821c84c33_38 50001) =
    (false, true, true, false) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第三十九条　违反本条例第二十三条第三项规定，斗犬、虐犬和弃养犬只的，由公安机关给予警告，情节严重的，处500元以上3000元以下罚款。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_5e5821c84c33_39 := inBand 50000 300000
theorem rule_5e5821c84c33_39 (fen : Nat) :
    check_5e5821c84c33_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_5e5821c84c33_39 49999, check_5e5821c84c33_39 50000, check_5e5821c84c33_39 300000, check_5e5821c84c33_39 300001) =
    (false, true, true, false) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第四十条　违反本条例第二十九条第二项、第四项、第五项规定的，由城市管理综合执法部门限期改正，逾期不改的，处1000元以上3000元以下罚款。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def check_5e5821c84c33_40 := inBand 100000 300000
theorem rule_5e5821c84c33_40 (fen : Nat) :
    check_5e5821c84c33_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_5e5821c84c33_40 99999, check_5e5821c84c33_40 100000, check_5e5821c84c33_40 300000, check_5e5821c84c33_40 300001) =
    (false, true, true, false) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第四十二条　本条例自2025年4月1日起施行。
施行日 · 「本条例自2025年4月1日起施行。」
-/
def check_5e5821c84c33_42 := reached 20250401
theorem rule_5e5821c84c33_42 (d : Nat) (h : check_5e5821c84c33_42 d) (later : Nat) (le : d ≤ later) :
    check_5e5821c84c33_42 later := reached_later h le
example : ¬ check_5e5821c84c33_42 20250331 ∧ check_5e5821c84c33_42 20250401 := by
  unfold check_5e5821c84c33_42 reached
  decide

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文
第九条　地下水取用依法实行取水许可制度和有偿使用制度，有下列情形之一的，市、区人民政府水行政主管部门不予批准新增地下水取用许可：
（一）超采区或者超出地下水总量控制指标的非生活用水；
（二）非生活用水开采深层承压地下水；
（三）新建、改建、扩建高耗水工业项目；
（四）城市水景观取用地下水；
（五）园林绿化具备地表水资源或者再生水、疏干水等非常规水资源供水条件；
（六）不符合行业用水定额和节水要求；
（七）可能导致地下水污染或者引起地面沉降以及对地下水产生重大不利影响；
（八）法律、法规规定的其他情形。
任一情形 · 「地下水取用依法实行取水许可制度和有偿使用制度，有下列情形之一的，市、区人民政府水行政主管部门不予批准新增地下水取用许可：」
-/
def check_219fd1f3191a_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_219fd1f3191a_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_219fd1f3191a_9 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_219fd1f3191a_9, and_assoc]
example : (check_219fd1f3191a_9 false false false false false false false false, check_219fd1f3191a_9 false false false false false false false true, check_219fd1f3191a_9 true false false false false false false false) =
    (false, true, true) := by decide

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文
第二十一条　饮用水水源保护区内禁止下列行为：
（一）设置排污口；
（二）排放、倾倒工业废渣、城镇垃圾、粪便和其他废弃物；
（三）建设畜禽养殖场、养殖小区；
（四）未经处理直接排放居民生活污水；
（五）法律、法规禁止的其他行为。
禁止行为 · 「饮用水水源保护区内禁止下列行为：」
-/
def check_219fd1f3191a_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_219fd1f3191a_21 (x1 x2 x3 x4 x5 : Bool) :
    check_219fd1f3191a_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_219fd1f3191a_21, and_assoc]
example : (check_219fd1f3191a_21 false false false false false, check_219fd1f3191a_21 false false false false true, check_219fd1f3191a_21 true false false false false) =
    (false, true, true) := by decide

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文
第二十六条　违反本条例第十条、第十一条规定，未按要求及时封闭机电井的，由区级以上人民政府水行政主管部门责令封闭，并处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_219fd1f3191a_26 := inBand 2000000 10000000
theorem rule_219fd1f3191a_26 (fen : Nat) :
    check_219fd1f3191a_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_219fd1f3191a_26 1999999, check_219fd1f3191a_26 2000000, check_219fd1f3191a_26 10000000, check_219fd1f3191a_26 10000001) =
    (false, true, true, false) := by decide

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文
第二十七条　违反本条例第十一条第二款规定，新建的取用地下水工程未同步建设区域地下水水位监测设施的，由区级以上人民政府水行政主管部门责令限期改正；逾期不改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_219fd1f3191a_27 := inBand 1000000 3000000
theorem rule_219fd1f3191a_27 (fen : Nat) :
    check_219fd1f3191a_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_219fd1f3191a_27 999999, check_219fd1f3191a_27 1000000, check_219fd1f3191a_27 3000000, check_219fd1f3191a_27 3000001) =
    (false, true, true, false) := by decide

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文
第二十九条　违反本条例第二十二条规定，擅自改变、破坏饮用水水源保护区地理界标、警示标志、宣传牌和隔离防护设施的，由生态环境主管部门会同有关部门责令改正，并处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_219fd1f3191a_29 := inBand 100000 500000
theorem rule_219fd1f3191a_29 (fen : Nat) :
    check_219fd1f3191a_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_219fd1f3191a_29 99999, check_219fd1f3191a_29 100000, check_219fd1f3191a_29 500000, check_219fd1f3191a_29 500001) =
    (false, true, true, false) := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第三十九条　违反本条例第十七条规定，擅自改变停车场用途的，由自然资源部门依照《中华人民共和国城乡规划法》作出处罚。擅自停用停车场的，由城市管理综合执法部门责令改正，视情节轻重，处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_86381279d0c8_39 := inBand 2000000 10000000
theorem rule_86381279d0c8_39 (fen : Nat) :
    check_86381279d0c8_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_86381279d0c8_39 1999999, check_86381279d0c8_39 2000000, check_86381279d0c8_39 10000000, check_86381279d0c8_39 10000001) =
    (false, true, true, false) := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第四十条　违反本条例第十九条第二款第一项和第二项规定，在城市公用设施上刻画、涂写，擅自在城市公用设施中搭建、悬挂、张贴附外设施或者其他物品装置的，由城市管理综合执法部门责令限期改正，处100元以下罚款。
违反本条例第十九条第二款第三项和第四项规定，擅自设置、占用、拆除、改动、迁移城市公用设施，或者实施其他可能影响城市公用设施正常运行行为的，由城市管理综合执法部门责令限期改正，视情节轻重，对个人处以200元以上1000元以下罚款；对单位处以1000元以上1万元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_86381279d0c8_40 := inBand 20000 100000
theorem rule_86381279d0c8_40 (fen : Nat) :
    check_86381279d0c8_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_86381279d0c8_40 19999, check_86381279d0c8_40 20000, check_86381279d0c8_40 100000, check_86381279d0c8_40 100001) =
    (false, true, true, false) := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第四十一条　违反本条例第二十三条第三款规定，未经广场、公园管理单位同意，在城市公园广场、绿地内从事经营活动的，由城市管理综合执法部门责令停止违法行为，恢复原状，并处500元以上5000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_86381279d0c8_41 := inBand 50000 500000
theorem rule_86381279d0c8_41 (fen : Nat) :
    check_86381279d0c8_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_86381279d0c8_41 49999, check_86381279d0c8_41 50000, check_86381279d0c8_41 500000, check_86381279d0c8_41 500001) =
    (false, true, true, false) := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第四十二条　违反本条例第二十四条第一项、第四项规定，在店外进行经营活动、堆放物品，店内未设置垃圾容器、排水设施的，由城市管理综合执法部门责令改正，拒不改正的，处100元以上1000元以下罚款。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_86381279d0c8_42 := inBand 10000 100000
theorem rule_86381279d0c8_42 (fen : Nat) :
    check_86381279d0c8_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_86381279d0c8_42 9999, check_86381279d0c8_42 10000, check_86381279d0c8_42 100000, check_86381279d0c8_42 100001) =
    (false, true, true, false) := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第四十五条　城市管理综合执法部门、相关单位及其工作人员违反本条例规定，有下列情形之一，由市、区人民政府责令限期改正，并视情节轻重，对直接负责的主管人员和直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任：
（一）不履行或者不正当履行法律、法规和本条例规定职责的；
（二）无法定依据或者违反法定程序，作出行政处罚决定的；
（三）不按规定行使行政裁量权，或者擅自改变已作出行政处罚决定的；
（四）对其他城市综合管理相关部门移送的案件应当受理而不受理，或者不及时依法处理、反馈的；
（五）拒绝提供或者不按规定提供证据、解释、意见、检测、鉴定、确认、认定的；
（六）不履行行政复议决定，不履行行政诉讼判决、裁决的；
（七）截留、私分或者变相私分查封、扣押的非法财物、违法所得或者罚款的；
（八）包庇、纵容违法行为的；
（九）泄露举报人情况、重大案件案情，造成恶劣影响和严重后果的；
（十）利用职务上的便利，故意损毁行政相对人财物或者索要、收受行政相对人财物的；
（十一）故意刁难、辱骂、殴打或者唆使他人殴打行政相对人的；
（十二）违反法律、法规规定的其他情形。
任一情形 · 「城市管理综合执法部门、相关单位及其工作人员违反本条例规定，有下列情形之一，由市、区人民政府责令限期改正，并视情节轻重，对直接负责的主管人员和直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任：」
-/
def check_86381279d0c8_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_86381279d0c8_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_86381279d0c8_45 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_86381279d0c8_45, and_assoc]
example : (check_86381279d0c8_45 false false false false false false false false false false false false, check_86381279d0c8_45 false false false false false false false false false false false true, check_86381279d0c8_45 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文
第十九条　工业用地有下列情形之一的，土地使用权人应当按照规定进行土壤污染状况调查，并编制土壤污染状况调查报告：
（一）土壤污染状况普查、详查、监测和现场检查表明有土壤污染风险；
（二）用途拟变更为居住、公共管理与公共服务用地；
（三）土壤污染重点监管单位生产经营用地的用途拟变更或者在其土地使用权拟收回、转让前；
（四）法律、法规规定的其他情形。
任一情形 · 「工业用地有下列情形之一的，土地使用权人应当按照规定进行土壤污染状况调查，并编制土壤污染状况调查报告：」
-/
def check_f521d3dd0251_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f521d3dd0251_19 (x1 x2 x3 x4 : Bool) :
    check_f521d3dd0251_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f521d3dd0251_19, and_assoc]
example : (check_f521d3dd0251_19 false false false false, check_f521d3dd0251_19 false false false true, check_f521d3dd0251_19 true false false false) =
    (false, true, true) := by decide

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文
第三十条　违反本条例第十八条规定，土壤污染责任人或者土地使用权人未按照规定采取风险管控措施的，或者未按照规定实施修复的，由市人民政府生态环境主管部门责令改正，没收违法所得，并处10万元以上50万元以下的罚款；情节严重的，并处50万元以上100万元以下的罚款；对直接负责的主管人员和其他直接责任人员处5000元以上2万元以下的罚款。
罚款区间 · 「10万元以上50万元以下的罚款」
-/
def check_f521d3dd0251_30 := inBand 10000000 50000000
theorem rule_f521d3dd0251_30 (fen : Nat) :
    check_f521d3dd0251_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_f521d3dd0251_30 9999999, check_f521d3dd0251_30 10000000, check_f521d3dd0251_30 50000000, check_f521d3dd0251_30 50000001) =
    (false, true, true, false) := by decide

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文
第三十一条　违反本条例第二十三条规定，有下列行为之一的，由生态环境主管部门责令改正，处1万元以上5万元以下的罚款；情节严重的，处5万元以上50万元以下的罚款。
（一）未按照要求设置警示标识、围墙或者硬质围挡；
（二）未设立公告牌，未公开工程基本情况、环境影响及防范措施；
（三）因修复措施不当等原因，造成突发环境事件的，未及时采取应急措施，并按照规定向生态环境主管部门和其他有关部门报告；
（四）产生的污染物，未按照规定进行处理、处置，且未达到相关环境保护标准。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_f521d3dd0251_31 := inBand 1000000 5000000
theorem rule_f521d3dd0251_31 (fen : Nat) :
    check_f521d3dd0251_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f521d3dd0251_31 999999, check_f521d3dd0251_31 1000000, check_f521d3dd0251_31 5000000, check_f521d3dd0251_31 5000001) =
    (false, true, true, false) := by decide

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文
第二十条　海勃湾生态涵养区内，禁止下列行为：
（一）违反规划新建、改建、扩建各类建筑物、构筑物；
（二）引进高污染、高排放、高耗能等不利于海勃湾生态涵养区保护的产业和项目以及淘汰落后的生产技术和设备；
（三）擅自扩大林业、农业和生态旅游业附属设施和配套服务设施建设规模；
（四）擅自修建取水工程、开采地下水；
（五）擅自勘探、砍伐、挖沙、采石、取土；
（六）在蓄水工程内使用含有化学药剂的饵料进行垂钓；
（七）破坏各类建设设施和生态植被；
（八）破坏、擅自改变海勃湾生态涵养区边界标识和集中式饮用水水源保护区界标、警示标志、宣传牌和隔离防护设施；
（九）法律、法规禁止的其他行为。
禁止行为 · 「海勃湾生态涵养区内，禁止下列行为：」
-/
def check_c28a15f0abe8_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c28a15f0abe8_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c28a15f0abe8_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c28a15f0abe8_20, and_assoc]
example : (check_c28a15f0abe8_20 false false false false false false false false false, check_c28a15f0abe8_20 false false false false false false false false true, check_c28a15f0abe8_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文
第三十一条　违反本条例第二十条第一项、第二项规定，海勃湾生态涵养区内，集中式饮用水水源保护区外，有下列行为之一的，由发展改革、自然资源、水行政等部门按照职责分工责令恢复原状，没收违法所得，并处5万元以上50万元以下罚款：
（一）违反规划新建、改建、扩建各类建筑物、构筑物；
（二）引进高污染、高排放、高耗能等不利于海勃湾生态涵养区保护的产业和项目。
任一情形 · 「违反本条例第二十条第一项、第二项规定，海勃湾生态涵养区内，集中式饮用水水源保护区外，有下列行为之一的，由发展改革、自然资源、水行政等部门按照职责分工责令恢复原状，没收违法所得，并处5万元以上50万元以下罚款：」
-/
def check_c28a15f0abe8_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c28a15f0abe8_31 (x1 x2 : Bool) :
    check_c28a15f0abe8_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c28a15f0abe8_31]
example : (check_c28a15f0abe8_31 false false, check_c28a15f0abe8_31 false true, check_c28a15f0abe8_31 true false) =
    (false, true, true) := by decide

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文
第三十二条　违反本条例第二十条第三项规定，海勃湾生态涵养区内，集中式饮用水水源保护区外，擅自扩大林业、农业和生态旅游业附属设施和配套服务设施建设规模的，由自然资源、农牧、文旅等部门按照职责分工责令限期改正；逾期不改的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_c28a15f0abe8_32 := inBand 1000000 5000000
theorem rule_c28a15f0abe8_32 (fen : Nat) :
    check_c28a15f0abe8_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c28a15f0abe8_32 999999, check_c28a15f0abe8_32 1000000, check_c28a15f0abe8_32 5000000, check_c28a15f0abe8_32 5000001) =
    (false, true, true, false) := by decide

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文
第三十三条　违反本条例第二十条第八项规定，破坏或者擅自改变海勃湾生态涵养区边界标识、警示标志、隔离防护设施的，由市人民政府生态环境主管部门责令改正，处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_c28a15f0abe8_33 := inBand 100000 500000
theorem rule_c28a15f0abe8_33 (fen : Nat) :
    check_c28a15f0abe8_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c28a15f0abe8_33 99999, check_c28a15f0abe8_33 100000, check_c28a15f0abe8_33 500000, check_c28a15f0abe8_33 500001) =
    (false, true, true, false) := by decide

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文
第三十二条　矿山企业及其他工矿企业实施非道路移动机械信息编码登记制度。矿山企业及其他工矿企业购置或者转入的非道路移动机械，应当在三十日内进行污染物排放检验，按照规定向生态环境主管部门报送有关编码信息。生态环境主管部门应当在十个工作日内完成编码登记，并纳入日常监管。矿山企业及其他工矿企业委托生产车队开采的，应当在招标文件或者委托合同中明确要求非道路移动机械所有人进行信息编码登记且使用符合排放标准的非道路移动机械。
鼓励矿山企业优先采购和使用新能源非道路移动机械，逐步淘汰高排放燃油非道路移动机械；支持在矿区内建设新能源非道路移动机械充电、换电设施，保障新能源设备常态化运行。
日数余量 · 「三十日内」
-/
def check_57ba10c74ad3_32 := remaining .day 30
theorem rule_57ba10c74ad3_32 (used : Nat) :
    (∃ r : Int, check_57ba10c74ad3_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_57ba10c74ad3_32 .day 29, check_57ba10c74ad3_32 .day 30, check_57ba10c74ad3_32 .day 31, check_57ba10c74ad3_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文
第三十八条　违反本条例第二十五条规定，矿山企业、采空区灾害治理项目和无主矿山治理项目等各类矿山治理项目、煤炭洗选企业及其他工矿企业未及时开展矸石自燃、煤层自燃等火点治理工作，经能源、自然资源、生态环境等相关部门按照职责分工责令限期治理后，仍不及时治理的，由生态环境主管部门责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_57ba10c74ad3_38 := inBand 1000000 10000000
theorem rule_57ba10c74ad3_38 (fen : Nat) :
    check_57ba10c74ad3_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_57ba10c74ad3_38 999999, check_57ba10c74ad3_38 1000000, check_57ba10c74ad3_38 10000000, check_57ba10c74ad3_38 10000001) =
    (false, true, true, false) := by decide

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文
第三十四条　违反本条例规定，有下列情形之一的，由市、区人民政府水行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款：
（一）生态绿化有条件应用而未应用滴灌、微灌等高效节水灌溉方式的；
（二）工业生产、生态绿化、生态景观等用水，有条件使用非常规水源而未使用的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8e3948ef8961_34 := inBand 1000000 10000000
theorem rule_8e3948ef8961_34 (fen : Nat) :
    check_8e3948ef8961_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8e3948ef8961_34 999999, check_8e3948ef8961_34 1000000, check_8e3948ef8961_34 10000000, check_8e3948ef8961_34 10000001) =
    (false, true, true, false) := by decide

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文
第三十五条　违反本条例第二十二条的规定，城市公共供水单位和自建供水设施的单位有下列行为之一的，由市、区人民政府水行政主管部门责令限期改正，并处一万元以上十万元以下罚款：
（一）未及时维修供水、输水、用水设施，出现重大漏水事故浪费水资源的；
（二）向未取得用水计划指标的非生活用水户供水的。
任一情形 · 「违反本条例第二十二条的规定，城市公共供水单位和自建供水设施的单位有下列行为之一的，由市、区人民政府水行政主管部门责令限期改正，并处一万元以上十万元以下罚款：」
-/
def check_8e3948ef8961_35 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8e3948ef8961_35 (x1 x2 : Bool) :
    check_8e3948ef8961_35 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8e3948ef8961_35]
example : (check_8e3948ef8961_35 false false, check_8e3948ef8961_35 false true, check_8e3948ef8961_35 true false) =
    (false, true, true) := by decide

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文
第三十九条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_8e3948ef8961_39 := reached 20230501
theorem rule_8e3948ef8961_39 (d : Nat) (h : check_8e3948ef8961_39 d) (later : Nat) (le : d ≤ later) :
    check_8e3948ef8961_39 later := reached_later h le
example : ¬ check_8e3948ef8961_39 20230430 ∧ check_8e3948ef8961_39 20230501 := by
  unfold check_8e3948ef8961_39 reached
  decide

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文
第三十条　违反本条例规定，未经批准从事河道采砂活动的，由市、区人民政府水行政主管部门责令停止违法行为，限期采取修复补救措施，没收违法所得，处违法开采的砂石货值金额二倍以上二十倍以下罚款；货值金额不足10万元的，处20万元以上200万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例规定，未及时回填采砂坑道的，由市、区人民政府水行政主管部门责令改正，处1万元以上10万元以下的罚款；拒不改正的，处10万元以上50万元以下的罚款。
违反本条例规定，在禁采区、禁采期进行采砂活动的，由市、区人民政府水行政主管部门责令停止违法行为，没收开采的砂石和违法所得，并处货值金额二倍以上二十倍以下的罚款；货值金额不足10万元的，并处20万元以上200万元以下的罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「20万元以上200万元以下罚款」
-/
def check_913cf19ad073_30 := inBand 20000000 200000000
theorem rule_913cf19ad073_30 (fen : Nat) :
    check_913cf19ad073_30 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_913cf19ad073_30 19999999, check_913cf19ad073_30 20000000, check_913cf19ad073_30 200000000, check_913cf19ad073_30 200000001) =
    (false, true, true, false) := by decide

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文
第三十二条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_913cf19ad073_32 := reached 20250801
theorem rule_913cf19ad073_32 (d : Nat) (h : check_913cf19ad073_32 d) (later : Nat) (le : d ≤ later) :
    check_913cf19ad073_32 later := reached_later h le
example : ¬ check_913cf19ad073_32 20250731 ∧ check_913cf19ad073_32 20250801 := by
  unfold check_913cf19ad073_32 reached
  decide

end LocalLaw.Supplement
