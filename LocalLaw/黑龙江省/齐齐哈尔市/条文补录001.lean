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

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文
第十一条　建设单位应当自住宅小区竣工验收合格之日起三十日内，与相关专业经营单位办理专业经营设施设备以及相关管线移交管理手续。专业经营单位应当接收并承担维护管理责任。
物业服务人应当配合专业经营单位依法做好物业管理区域内专业经营设施设备的维修、养护等工作。
日数余量 · 「自住宅小区竣工验收合格之日起三十日内」
-/
def check_03e880ae9453_11 := remaining .day 30
theorem rule_03e880ae9453_11 (used : Nat) :
    (∃ r : Int, check_03e880ae9453_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_03e880ae9453_11 .day 29, check_03e880ae9453_11 .day 30, check_03e880ae9453_11 .day 31, check_03e880ae9453_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文
第十四条　业主委员会任期届满前九十日，应当召开业主大会会议进行换届选举。
业主委员会应当在换届后五日内将印章、档案资料以及属于全体业主共有的财物等，移交给新一届业主委员会；不及时移交的，经新一届业主委员会提出，由街道办事处、乡镇人民政府协调督促移交。新一届业主委员会应当向业主通报上述交接情况，接受业主监督。
日数余量 · 「五日内」
-/
def check_03e880ae9453_14 := remaining .day 5
theorem rule_03e880ae9453_14 (used : Nat) :
    (∃ r : Int, check_03e880ae9453_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_03e880ae9453_14 .day 4, check_03e880ae9453_14 .day 5, check_03e880ae9453_14 .day 6, check_03e880ae9453_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文
第十八条　物业服务人应当自订立或者变更物业服务合同之日起十五日内，向县（市）区物业行政主管部门备案并在物业管理区域内公示，业主有权进行查阅和复制。
物业服务人应当按照物业服务合同约定的标准提供物业服务，不得减少服务内容、降低服务质量。
物业服务人可以聘请专业性服务组织或者其他第三人承担设施设备维修养护、清洁卫生、园林绿化、房屋修缮和秩序维护等专项服务。但不得将物业管理区域内的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人。
日数余量 · 「自订立或者变更物业服务合同之日起十五日内」
-/
def check_03e880ae9453_18 := remaining .day 15
theorem rule_03e880ae9453_18 (used : Nat) :
    (∃ r : Int, check_03e880ae9453_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_03e880ae9453_18 .day 14, check_03e880ae9453_18 .day 15, check_03e880ae9453_18 .day 16, check_03e880ae9453_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文
第二十八条　违反本条例规定，建设单位未通过招投标或者未经批准擅自采用协议方式选聘前期物业服务人的，由县（市）区物业行政主管部门责令限期改正，给予警告，可以并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_03e880ae9453_28 := inBand 3000000 10000000
theorem rule_03e880ae9453_28 (fen : Nat) :
    check_03e880ae9453_28 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_03e880ae9453_28 2999999, check_03e880ae9453_28 3000000, check_03e880ae9453_28 10000000, check_03e880ae9453_28 10000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文
第二十九条　违反本条例规定，建设单位未与相关专业经营单位办理移交管理手续的，由县（市）区物业行政主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_03e880ae9453_29 := inBand 1000000 3000000
theorem rule_03e880ae9453_29 (fen : Nat) :
    check_03e880ae9453_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_03e880ae9453_29 999999, check_03e880ae9453_29 1000000, check_03e880ae9453_29 3000000, check_03e880ae9453_29 3000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文
第三十条　违反本条例规定，物业服务人减少服务内容、降低服务质量的，由县（市）区物业行政主管部门责令限期改正；逾期未改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_03e880ae9453_30 := inBand 500000 2000000
theorem rule_03e880ae9453_30 (fen : Nat) :
    check_03e880ae9453_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_03e880ae9453_30 499999, check_03e880ae9453_30 500000, check_03e880ae9453_30 2000000, check_03e880ae9453_30 2000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文
第二十二条　建设再生资源综合利用项目应当按照规定经生态环境主管部门环境影响评价合格并且履行基本建设审批手续后，自批准之日起三十日内向所在地同级再生资源回收利用主管部门备案。
日数余量 · 「自批准之日起三十日内」
-/
def check_e06515dc428c_22 := remaining .day 30
theorem rule_e06515dc428c_22 (used : Nat) :
    (∃ r : Int, check_e06515dc428c_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e06515dc428c_22 .day 29, check_e06515dc428c_22 .day 30, check_e06515dc428c_22 .day 31, check_e06515dc428c_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文
第二十九条　违反本条例规定，有下列情形之一的，由再生资源回收利用主管部门按照下列规定予以处罚，但依法实行相对集中行政处罚权管理的行政区域，由实行相对集中行政处罚权管理确定的机构实施处罚：
（一）违反本条例第十三条第（三）项规定的，给予警告，责令限期改正；逾期未改正的，处五百元以上一千元以下罚款。
（二）违反本条例第十三条第（四）项规定的，责令限期改正；逾期未改正的，处一百元以上五百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_e06515dc428c_29 := inBand 50000 100000
theorem rule_e06515dc428c_29 (fen : Nat) :
    check_e06515dc428c_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_e06515dc428c_29 49999, check_e06515dc428c_29 50000, check_e06515dc428c_29 100000, check_e06515dc428c_29 100001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文
第三十九条　本条例自2012年12月1日起施行。
施行日 · 「本条例自2012年12月1日起施行。」
-/
def check_d819d76c342a_39 := reached 20121201
theorem rule_d819d76c342a_39 (d : Nat) (h : check_d819d76c342a_39 d) (later : Nat) (le : d ≤ later) :
    check_d819d76c342a_39 later := reached_later h le
example : ¬ check_d819d76c342a_39 20121130 ∧ check_d819d76c342a_39 20121201 := by
  unfold check_d819d76c342a_39 reached
  decide

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文
第三十条　对历史建筑应当实施原址保护。因公共利益需要进行建设活动，对历史建筑无法实施原址保护，必须迁移异地保护或者拆除的，应当经专家委员会评审通过，提交保护委员会审查同意后，由住建部门会同文广旅游行政主管部门报市人民政府批准。
经批准迁移或者拆除历史建筑的，建设单位应当自批准之日起三十个工作日内，按照规定形成历史建筑测绘、图像等资料，报市住建部门备案。
工作日数余量 · 「自批准之日起三十个工作日内」
-/
def check_7677cf8e5ebb_30 := remaining .workday 30
theorem rule_7677cf8e5ebb_30 (used : Nat) :
    (∃ r : Int, check_7677cf8e5ebb_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_7677cf8e5ebb_30 .workday 29, check_7677cf8e5ebb_30 .workday 30, check_7677cf8e5ebb_30 .workday 31, check_7677cf8e5ebb_30 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文
第三十五条　历史建筑保护责任人应当和住建部门签订历史建筑保护责任书。保护责任人变更时，应在十日内到住建部门办理保护责任移交手续。国有历史建筑使用人向第三人转用、转租的，应报其主管部门审批并到县（市）、区主管部门办理备案登记。
日数余量 · 「十日内」
-/
def check_7677cf8e5ebb_35 := remaining .day 10
theorem rule_7677cf8e5ebb_35 (used : Nat) :
    (∃ r : Int, check_7677cf8e5ebb_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7677cf8e5ebb_35 .day 9, check_7677cf8e5ebb_35 .day 10, check_7677cf8e5ebb_35 .day 11, check_7677cf8e5ebb_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文
第四十七条　违反本条例规定，有下列行为之一的，由市、县（市）住建部门依照权限给予处罚：
（一）在历史街区建设控制地带内，新建、改建、扩建建（构）筑物，其高度、距离违反建设控制要求的，责令停止违法行为、限期改正或者限期拆除，并处二十万元以上五十万元以下罚款。
（二）未经住建部门审核同意，改建、扩建历史建筑及其附属设施的，责令限期改正，对单位处十万元以上二十万元以下罚款，对个人处五万元以上十万元以下罚款。
（三）在历史建筑及其附属建筑设施内安装影响历史建筑使用寿命的设备的，责令限期拆除，对单位并处二万元以上五万元以下罚款，对个人处一万元以上二万元以下罚款。
（四）未经住建部门批准，擅自对历史建筑进行维护、修缮，或者未按照住建部门批准的维护、修缮方案进行维护、修缮的，责令限期改正，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款。
（五）擅自设置、移动、涂改或者损毁历史建筑保护标志的，由所在地住建部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上五千元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_7677cf8e5ebb_47 := inBand 20000000 50000000
theorem rule_7677cf8e5ebb_47 (fen : Nat) :
    check_7677cf8e5ebb_47 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_7677cf8e5ebb_47 19999999, check_7677cf8e5ebb_47 20000000, check_7677cf8e5ebb_47 50000000, check_7677cf8e5ebb_47 50000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文
第四十八条　违反本条例规定，有下列行为之一的，由集中行使行政处罚权的城市管理行政主管部门按照下列规定给予处罚：
（一）未经批准，在历史街区内属于非历史建筑上设置牌匾、户外广告的，责令限期拆除；逾期未拆除的，对单位并处二万元以上五万元以下罚款，对个人并处一万元以上二万元以下罚款。
（二）未经批准，在历史街区核心保护范围内设置临时商服用房的，责令限期拆除；逾期未拆除的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款。
（三）在历史建筑上刻划、涂污的，责令恢复原状或者采取其他补救措施，并处五十元罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_7677cf8e5ebb_48 := inBand 2000000 5000000
theorem rule_7677cf8e5ebb_48 (fen : Nat) :
    check_7677cf8e5ebb_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_7677cf8e5ebb_48 1999999, check_7677cf8e5ebb_48 2000000, check_7677cf8e5ebb_48 5000000, check_7677cf8e5ebb_48 5000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文
第五十一条　各级人民政府、各级城乡规划以及其他相关主管部门有下列行为之一的，由上级行政机关或者监察机关依法责令改正、通报批评，对有关人民政府负责人、直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法编制城乡规划，或者未按法定程序编制、审批、修改城乡规划，以及委托不具有相应资质等级的单位编制城乡规划的； 
（二）未依法对城乡规划进行批前公示和批后公布，或者同意修改修建性详细规划、建设工程设计方案总平面图前未依法听取利害关系人意见的；
（三）超越职权或者对不符合法定条件的申请人核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的；
（四）对未依法取得选址意见书的建设项目核发建设项目批准或者核准文件的；
（五）未依法在国有土地使用权出让合同中确定规划条件、改变国有土地使用权出让合同中依法确定的规划条件或者对未依法取得建设用地规划许可证的建设单位划拨国有土地使用权的；
（六）发现未依法取得规划许可或者违反规划许可进行建设的行为，而不予查处或者接到举报后不依法处理的；
（七）擅自改变规划用途或者规划许可证内容的。
任一情形 · 「各级人民政府、各级城乡规划以及其他相关主管部门有下列行为之一的，由上级行政机关或者监察机关依法责令改正、通报批评，对有关人民政府负责人、直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_50564963874a_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_50564963874a_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_50564963874a_51 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_50564963874a_51, and_assoc]
example : (check_50564963874a_51 false false false false false false false, check_50564963874a_51 false false false false false false true, check_50564963874a_51 true false false false false false false) =
    (false, true, true) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文
第五十七条　临时建设工程未取得临时建设用地规划许可证、临时建设工程规划许可证，未按照临时建设工程规划许可证内容进行建设或者超过批准期限未拆除的，由城乡规划行政主管部门责令限期拆除，可以并处该建设工程造价一倍以下的罚款。
违反批准文件规定改变临时建设用地性质或者临时建筑物、构筑物使用性质的，由城乡规划行政主管部门责令限期改正，没收违法收入，并处一万元以上三万元以下罚款；逾期未改正的，吊销临时建设用地规划许可证或者临时建设工程规划许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_50564963874a_57 := inBand 1000000 3000000
theorem rule_50564963874a_57 (fen : Nat) :
    check_50564963874a_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_50564963874a_57 999999, check_50564963874a_57 1000000, check_50564963874a_57 3000000, check_50564963874a_57 3000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文
第五十八条　委托无相应测绘资质的单位放线、未按照规划许可内容放线或者未经城乡规划行政主管部门验线擅自开工建设的，由城乡规划行政主管部门责令停止建设，限期改正，可以并处三万元罚款。
未按照许可内容建设配套设施的，由建设工程所在地市、县（市）城乡规划行政主管部门责令限期补建，在规定期限内未补建或者无法进行补建的，处应配建部分建设工程造价五倍以上十倍以下的罚款。
未经规划核实或者经核实不符合规划条件，建设单位组织竣工验收或者擅自投入使用的，由建设工程所在地市、县（市）城乡规划行政主管部门责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_50564963874a_58 := inBand 5000000 10000000
theorem rule_50564963874a_58 (fen : Nat) :
    check_50564963874a_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_50564963874a_58 4999999, check_50564963874a_58 5000000, check_50564963874a_58 10000000, check_50564963874a_58 10000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文
第三十二条　禁止盗用或者转供城市供水。任何单位和个人不得有下列行为：
（一）在城市供水管道及其附属设施上私接管道；
（二）跨越用水计量器具设旁通管道；
（三）伪造或擅自拆除、开启法定或授权的计量检定机构加封的用水计量器具封印；
（四）改装、损坏、倒装、拆除、回拨、封闭用水计量器具使其少计量或者不计量；
（五）对卡式用水计量器具非法充值；
（六）对智能用水计量器具屏蔽信号、损坏传输线路；
（七）非火警擅自启用城市公共消防供水设施；
（八）其他盗用城市供水的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_1245f874bc44_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1245f874bc44_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1245f874bc44_32 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1245f874bc44_32, and_assoc]
example : (check_1245f874bc44_32 false false false false false false false false, check_1245f874bc44_32 false false false false false false false true, check_1245f874bc44_32 true false false false false false false false) =
    (false, true, true) := by decide

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文
第三十七条　违反本条例第十三条第二款规定，城市供水设施建设使用的涉水产品无卫生许可批准文件的，由卫生健康行政主管部门责令限期改正；逾期未改正的，处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_1245f874bc44_37 := inBand 500000 3000000
theorem rule_1245f874bc44_37 (fen : Nat) :
    check_1245f874bc44_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_1245f874bc44_37 499999, check_1245f874bc44_37 500000, check_1245f874bc44_37 3000000, check_1245f874bc44_37 3000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文
第三十八条　违反本条例第十六条、第十七条规定，城市供水单位未按照规定检修城市供水设施或者在供水设施发生故障未及时抢修的，由城市供水行政主管部门责令改正，处以二万元以上五万元以下罚款；情节严重的，报经同级人民政府批准，可以责令停业整顿；对负有直接责任的主管人员和其他直接责任人员，有权机关可以依法给予行政处分。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_1245f874bc44_38 := inBand 2000000 5000000
theorem rule_1245f874bc44_38 (fen : Nat) :
    check_1245f874bc44_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_1245f874bc44_38 1999999, check_1245f874bc44_38 2000000, check_1245f874bc44_38 5000000, check_1245f874bc44_38 5000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文
第三十九条　违反本条例第二十条第二款第（三）项、第（四）项、第二十一条规定之一的，由城市供水行政主管部门责令限期改正；逾期未改正或者造成严重后果的，对单位处以一万元以上五万元以下罚款，对个人处以三千元以上三万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1245f874bc44_39 := inBand 1000000 5000000
theorem rule_1245f874bc44_39 (fen : Nat) :
    check_1245f874bc44_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1245f874bc44_39 999999, check_1245f874bc44_39 1000000, check_1245f874bc44_39 5000000, check_1245f874bc44_39 5000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文
第四十条　违反本条例第二十五条第二款规定，二次供水运行维护单位未定期清洗、消毒、检测的，由城市供水行政主管部门责令改正，处以三万元罚款；未将清洗、消毒情况和检测结果及时公示的，由城市供水行政主管部门责令改正，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_1245f874bc44_40 := inBand 500000 1000000
theorem rule_1245f874bc44_40 (fen : Nat) :
    check_1245f874bc44_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_1245f874bc44_40 499999, check_1245f874bc44_40 500000, check_1245f874bc44_40 1000000, check_1245f874bc44_40 1000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文
第十五条　实行分户供热的热用户申请停止供热的，应当于年度供热期开始30日前向供热单位提出申请，供热单位应于接到申请后10日内形成书面答复意见。对不同意停止供热的，应当说明理由。
申请停止供热的热用户应当向供热单位缴纳本户热费总额20%的供热设施运行基础费。
有下列情形之一的，不得申请停止用热：
(一)非分户供热的热用户；
(二)新建建筑供热设施保修期内；
(三)首层、顶层的房屋危害相邻热用户用热安全或者室内公共设施安全运行的；
(四)其他可能危害相邻热用户用热安全或者室内公共设施安全运行的。
任一情形 · 「有下列情形之一的，不得申请停止用热：」
-/
def check_8f69590cdc44_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8f69590cdc44_15 (x1 x2 x3 x4 : Bool) :
    check_8f69590cdc44_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8f69590cdc44_15, and_assoc]
example : (check_8f69590cdc44_15 false false false false, check_8f69590cdc44_15 false false false true, check_8f69590cdc44_15 true false false false) =
    (false, true, true) := by decide

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文
第十七条　因抢险救灾需要，有关部门或者单位可以先行占用绿地或者迁移、砍伐树木，但应当在二十四小时内将有关情况报告城市绿化行政主管部门和绿化管理责任单位，并在险情排除后五日内到城市绿化行政主管部门补办手续。
日数余量 · 「五日内」
-/
def check_cfa8b89b2fd6_17 := remaining .day 5
theorem rule_cfa8b89b2fd6_17 (used : Nat) :
    (∃ r : Int, check_cfa8b89b2fd6_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_cfa8b89b2fd6_17 .day 4, check_cfa8b89b2fd6_17 .day 5, check_cfa8b89b2fd6_17 .day 6, check_cfa8b89b2fd6_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文
第二十条　违反本条例第十二条第一款规定，未按照绿化施工及养护规范修剪树木影响树木生长、破坏绿化景观的，由城市绿化行政主管部门责令改正，可以处每株五百元以上一千元以下罚款；造成树木死亡的，应当负赔偿责任，可以并处树木赔偿费三倍以上五倍以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_cfa8b89b2fd6_20 := inBand 50000 100000
theorem rule_cfa8b89b2fd6_20 (fen : Nat) :
    check_cfa8b89b2fd6_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_cfa8b89b2fd6_20 49999, check_cfa8b89b2fd6_20 50000, check_cfa8b89b2fd6_20 100000, check_cfa8b89b2fd6_20 100001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文
第二十二条　违反本条例第十五条规定，损害城市绿化以及绿化设施的，由城市绿化行政主管部门责令停止侵害、限期改正；情节严重的，按照下列规定处以罚款：
（一）违反第一项、第二项、第三项规定的，处一百元以上五百元以下罚款；
（二）违反第四项、第五项规定的，处五百元以上一千元以下罚款；
（三）违反第六项规定的，处绿化设施实际造价一倍以上三倍以下罚款。
前款违法行为造成损失的，应当负赔偿责任。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_cfa8b89b2fd6_22 := inBand 10000 50000
theorem rule_cfa8b89b2fd6_22 (fen : Nat) :
    check_cfa8b89b2fd6_22 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_cfa8b89b2fd6_22 9999, check_cfa8b89b2fd6_22 10000, check_cfa8b89b2fd6_22 50000, check_cfa8b89b2fd6_22 50001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文
第二十一条　有下列情形之一的，不得批准临时占用城市道路：
（一）占用主、次干道和距主干道红线６米，距次干道红线４米以内非公益设施的；
（二）占用次干道以下道路，设置面积超过３平方米的经营性设施的；
（三）占压地下管线的；
（四）申请的临时占道设施距铺装的人行道侧石间距少于2.5米的；
（五）凸出道路红线搭建踏步、楼梯、门斗或者阳台的；
（六）建设永久性围挡设施的；
（七）占用国家机关、医院、学校、大型商场和宾馆门前两侧各30米以内路段的；
（八）可能对绿地、树木或者其他市政公用设施造成损坏的；
（九）遮挡交通信号、交通标志、覆盖交通标线或者妨碍交通视距的；
（十）其他影响道路使用功能、城市环境或者和周围景观不协调的。
任一情形 · 「有下列情形之一的，不得批准临时占用城市道路：」
-/
def check_a8236ae3b22d_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_a8236ae3b22d_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_a8236ae3b22d_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_a8236ae3b22d_21, and_assoc]
example : (check_a8236ae3b22d_21 false false false false false false false false false false, check_a8236ae3b22d_21 false false false false false false false false false true, check_a8236ae3b22d_21 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文
第二十八条　城市道路范围内禁止下列行为：
（一）拌和泥浆、打砸硬物、排放污水、倾倒垃圾以及其他污染腐蚀物；
（二）从事各类加工、生产、维修和冲洗活动；
（三）机动车和非机动车在未标明允许停放的道路上停放或者在人行道上行驶、停放；
（四）擅自修筑道路出入口，移动、损坏道路附属设施；
（五）其他损坏、侵占道路的行为。
禁止行为 · 「城市道路范围内禁止下列行为：」
-/
def check_a8236ae3b22d_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a8236ae3b22d_28 (x1 x2 x3 x4 x5 : Bool) :
    check_a8236ae3b22d_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a8236ae3b22d_28, and_assoc]
example : (check_a8236ae3b22d_28 false false false false false, check_a8236ae3b22d_28 false false false false true, check_a8236ae3b22d_28 true false false false false) =
    (false, true, true) := by decide

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文
第三十九条　违反本条例规定，有下列行为之一的，由市政设施管理部门按照下列规定处罚：
（一）未经批准占用城市道路设施的，责令限期自行拆除，并处1000元以上2000元以下罚款；逾期未拆除的，强制拆除。
（二）未经批准占用城市道路设置停车场或者设置摊点的，责令限期清除；逾期未清除的，强制清除占道物品，费用由当事人承担，并处500元以上3000元以下罚款。
（三）占用城市道路期满后，未按照规定清理占用现场、修复、铺装破损的城市道路的，责令限期改正，并处5000元以上10000元以下罚款。
（四）在城市道路上从事各类加工、生产、维修和冲洗活动、拌和泥浆、打砸硬物、排放污水、倾倒垃圾以及其他污染腐蚀物的，责令停止违法行为，限期改正，并处1000元以上5000元以下罚款。
（五）擅自修筑道路入口，移动、损坏道路附属设施的，责令限期改正，并处1000元以上5000元以下罚款。
（六）未经批准挖掘城市道路的，责令停止违法行为，限期按照城市道路标准进行修复，可以处20000元以下罚款（具有本条例第二十九条第二款的情况除外），并按照挖掘道路面积处每平方米200元以上500元以下罚款。
（七）未按照批准的位置、面积、时限占用或者挖掘城市道路的，紧急抢修埋设在城市道路下的管线未按照规定补办批准手续的，建筑施工占道现场未按照规定围挡，挖掘城市道路现场未设明显标志和安全防护设施、安全警示灯和公告牌的，责令限期改正，可以处20000元以下罚款，造成损失的，应当依法承担赔偿责任。
（八）埋设在城市道路下的各类管线，因故跑水、冒水、漏气未及时抢修，在路面形成的积水、积冰、异物未及时清除的，责令限期清除，并处1000元以上10000元以下罚款。
（九）未按照批准的位置单侧堆放挖掘道路施工材料的，未及时清运弃土的，责令限期改正，可以处1000元以上5000元以下罚款。造成损失的，应当依法承担赔偿责任。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def check_a8236ae3b22d_39 := inBand 100000 200000
theorem rule_a8236ae3b22d_39 (fen : Nat) :
    check_a8236ae3b22d_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_a8236ae3b22d_39 99999, check_a8236ae3b22d_39 100000, check_a8236ae3b22d_39 200000, check_a8236ae3b22d_39 200001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文
第五条　自然资源行政主管部门对燃气设施建设工程进行规划许可审查时，应当就燃气设施建设是否符合燃气发展规划征求燃气行政主管部门意见。
燃气经营企业应当指派专业人员对燃气设施建设工程的设计、施工进行技术指导。
燃气设施建设工程验收合格后，建设单位应当在十五日内，将验收报告向所在地燃气行政主管部门备案。
日数余量 · 「十五日内」
-/
def check_4cbf957d3e1e_5 := remaining .day 15
theorem rule_4cbf957d3e1e_5 (used : Nat) :
    (∃ r : Int, check_4cbf957d3e1e_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4cbf957d3e1e_5 .day 14, check_4cbf957d3e1e_5 .day 15, check_4cbf957d3e1e_5 .day 16, check_4cbf957d3e1e_5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文
第二十一条　违反本条例第十三条、第十四条规定，未在核定的经营场所、分销站点销售瓶装燃气或者未在规定期限内备案的，由燃气行政主管部门责令停止违法行为，处一万元以上三万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_4cbf957d3e1e_21 := inBand 1000000 3000000
theorem rule_4cbf957d3e1e_21 (fen : Nat) :
    check_4cbf957d3e1e_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4cbf957d3e1e_21 999999, check_4cbf957d3e1e_21 1000000, check_4cbf957d3e1e_21 3000000, check_4cbf957d3e1e_21 3000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文
第二十六条　本条例自2022年2月1日起施行。
施行日 · 「本条例自2022年2月1日起施行。」
-/
def check_4cbf957d3e1e_26 := reached 20220201
theorem rule_4cbf957d3e1e_26 (d : Nat) (h : check_4cbf957d3e1e_26 d) (later : Nat) (le : d ≤ later) :
    check_4cbf957d3e1e_26 later := reached_later h le
example : ¬ check_4cbf957d3e1e_26 20220131 ∧ check_4cbf957d3e1e_26 20220201 := by
  unfold check_4cbf957d3e1e_26 reached
  decide

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文
第三十六条　违反本条例第二十七条第一款规定，未在指定地点分类投放生活垃圾的，由市容环境卫生行政主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_6677b34f8a8a_36 := inBand 5000000 50000000
theorem rule_6677b34f8a8a_36 (fen : Nat) :
    check_6677b34f8a8a_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_6677b34f8a8a_36 4999999, check_6677b34f8a8a_36 5000000, check_6677b34f8a8a_36 50000000, check_6677b34f8a8a_36 50000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文
第二十一条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_5234542de907_21 := reached 20240601
theorem rule_5234542de907_21 (d : Nat) (h : check_5234542de907_21 d) (later : Nat) (le : d ≤ later) :
    check_5234542de907_21 later := reached_later h le
example : ¬ check_5234542de907_21 20240531 ∧ check_5234542de907_21 20240601 := by
  unfold check_5234542de907_21 reached
  decide

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文
第十九条　旅游者遇有下列情形之一的，可以双方协商解决，向旅游管理部门或者工商、物价等有关部门投诉，也可以向人民法院提起诉讼：
（一）旅游经营者提供的服务未达到国家标准或者行业标准的；
（二）旅游经营者提供的服务因其自身过错未达到书面合同约定的；
（三）旅游者的人身和财物等合法权益受到侵害的；
（四）旅游者的人格尊严、宗教信仰、民族风俗习惯受到侮辱和损害的；
（五）其他损害旅游者合法权益的行为。
任一情形 · 「旅游者遇有下列情形之一的，可以双方协商解决，向旅游管理部门或者工商、物价等有关部门投诉，也可以向人民法院提起诉讼：」
-/
def check_ce9593fa4c29_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ce9593fa4c29_19 (x1 x2 x3 x4 x5 : Bool) :
    check_ce9593fa4c29_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ce9593fa4c29_19, and_assoc]
example : (check_ce9593fa4c29_19 false false false false false, check_ce9593fa4c29_19 false false false false true, check_ce9593fa4c29_19 true false false false false) =
    (false, true, true) := by decide

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文
第二十一条　旅游管理部门和相关部门的执法人员，在履行职责中有下列情形之一的，依法给予行政处分：
（一）不履行法定职责,营私舞弊,侵害旅游者和旅游经营者合法权益的；
（二）违反法律、法规采取行政强制措施的；
（三）利用职务便利索取或者收受旅游经营者财物的；
（四）违反规定进行处罚的；
（五）其他应当依法给予行政处分的行为。
任一情形 · 「旅游管理部门和相关部门的执法人员，在履行职责中有下列情形之一的，依法给予行政处分：」
-/
def check_ce9593fa4c29_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ce9593fa4c29_21 (x1 x2 x3 x4 x5 : Bool) :
    check_ce9593fa4c29_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ce9593fa4c29_21, and_assoc]
example : (check_ce9593fa4c29_21 false false false false false, check_ce9593fa4c29_21 false false false false true, check_ce9593fa4c29_21 true false false false false) =
    (false, true, true) := by decide

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文
第十九条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_a537dee8cf8f_19 := reached 20260501
theorem rule_a537dee8cf8f_19 (d : Nat) (h : check_a537dee8cf8f_19 d) (later : Nat) (le : d ≤ later) :
    check_a537dee8cf8f_19 later := reached_later h le
example : ¬ check_a537dee8cf8f_19 20260430 ∧ check_a537dee8cf8f_19 20260501 := by
  unfold check_a537dee8cf8f_19 reached
  decide

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文
第四十四条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_c2108b97db0c_44 := reached 20200301
theorem rule_c2108b97db0c_44 (d : Nat) (h : check_c2108b97db0c_44 d) (later : Nat) (le : d ≤ later) :
    check_c2108b97db0c_44 later := reached_later h le
example : ¬ check_c2108b97db0c_44 20200229 ∧ check_c2108b97db0c_44 20200301 := by
  unfold check_c2108b97db0c_44 reached
  decide

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文
第二十三条　在公共场所停放遗体、搭设灵棚的，由县级以上民政部门责令停止违法行为，并处200元以上1000元以下罚款。对擅自经营遗体存放业务的单位，处5000元以上10000元以下罚款。
在火葬场以外的公共场所焚烧遗物和冥币、抛撒纸钱的，由县（市）、区城管部门予以制止。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_4c6156388635_23 := inBand 20000 100000
theorem rule_4c6156388635_23 (fen : Nat) :
    check_4c6156388635_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4c6156388635_23 19999, check_4c6156388635_23 20000, check_4c6156388635_23 100000, check_4c6156388635_23 100001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文
第二十六条　民政以及相关行政管理部门的执法人员，在履行职责中有下列情形之一的，依法给予行政处分：
（一）不履行法定职责，营私舞弊，侵害殡仪服务机构、殡葬品生产经营者、死亡者家属合法权益的；
（二）利用职务便利索取或者收受财物的；
（三）违反规定进行处罚的；
（四）其他应当依法给予行政处分的行为。
任一情形 · 「民政以及相关行政管理部门的执法人员，在履行职责中有下列情形之一的，依法给予行政处分：」
-/
def check_4c6156388635_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4c6156388635_26 (x1 x2 x3 x4 : Bool) :
    check_4c6156388635_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4c6156388635_26, and_assoc]
example : (check_4c6156388635_26 false false false false, check_4c6156388635_26 false false false true, check_4c6156388635_26 true false false false) =
    (false, true, true) := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文
第十六条　取水许可可能涉及第三方利益的，水行政主管部门应当在收到取水许可预申请或者申请之日起七日内向社会公告。第三方对取水申请有异议的，应当在公告后十日内向公告机关提出，逾期未提出异议的，不予受理。
日数余量 · 「七日内」
-/
def check_a63113e4cea6_16 := remaining .day 7
theorem rule_a63113e4cea6_16 (used : Nat) :
    (∃ r : Int, check_a63113e4cea6_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a63113e4cea6_16 .day 6, check_a63113e4cea6_16 .day 7, check_a63113e4cea6_16 .day 8, check_a63113e4cea6_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文
第二十三条　在城市规划区内严格控制疏干降水。建设单位在疏干降水施工前，应当及时报市、县（市）、区水行政主管部门备案。降水结束后七日内，疏干降水井应当在水行政主管部门的监督下按照技术标准回填。
因疏干降水导致地下水水位下降、枯竭或者地面塌陷的，建设单位应当采取补救措施；给他人的生活和生产造成损失的，应当依法予以赔偿。
日数余量 · 「七日内」
-/
def check_a63113e4cea6_23 := remaining .day 7
theorem rule_a63113e4cea6_23 (used : Nat) :
    (∃ r : Int, check_a63113e4cea6_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a63113e4cea6_23 .day 6, check_a63113e4cea6_23 .day 7, check_a63113e4cea6_23 .day 8, check_a63113e4cea6_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文
第二十四条　取水井停用或者报废，应当在十五日内报原批准的水行政主管部门核准，并且在水行政主管部门监督下进行查封或者报废填充、封闭处置。经核准后取水许可证自行失效。
日数余量 · 「十五日内」
-/
def check_a63113e4cea6_24 := remaining .day 15
theorem rule_a63113e4cea6_24 (used : Nat) :
    (∃ r : Int, check_a63113e4cea6_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a63113e4cea6_24 .day 14, check_a63113e4cea6_24 .day 15, check_a63113e4cea6_24 .day 16, check_a63113e4cea6_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文
第二十八条　取水单位和个人应当安装符合国家标准的取水计量装置，定期进行计量检定，保持正常运行，不得擅自拆除、更换。
取水计量装置发生故障不能正常运行的，应当在三日内向水行政主管部门报告。
日数余量 · 「三日内」
-/
def check_a63113e4cea6_28 := remaining .day 3
theorem rule_a63113e4cea6_28 (used : Nat) :
    (∃ r : Int, check_a63113e4cea6_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a63113e4cea6_28 .day 2, check_a63113e4cea6_28 .day 3, check_a63113e4cea6_28 .day 4, check_a63113e4cea6_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文
第三十一条　直接取用水资源的单位和个人不得有下列行为：
（一）擅自拆动用水计量装置；
（二）人为损毁用水计量装置；
（三）用水设施损坏未及时修复造成跑、冒、滴、漏；
（四）未及时关闭用水设施造成长流水；
（五）在用水计量装置前设旁管窃水；
（六）直接向水体排放污染的冷却、供热等用水。
禁止行为 · 「直接取用水资源的单位和个人不得有下列行为：」
-/
def check_a63113e4cea6_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a63113e4cea6_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a63113e4cea6_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a63113e4cea6_31, and_assoc]
example : (check_a63113e4cea6_31 false false false false false false, check_a63113e4cea6_31 false false false false false true, check_a63113e4cea6_31 true false false false false false) =
    (false, true, true) := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文
第三十二条　水行政主管部门或者有关部门以及水工程管理单位及其工作人员，有下列情形之一的，由有关部门按照管理权限对直接负责的主管人员和其他责任人员予以处分：
（一）对不符合法定条件的单位或者个人核发许可证、签署审查同意意见的，或者对符合法定条件的单位或者个人，未在规定期限内核发许可证、签署审查同意意见，故意拖延的；
（二）未按照国家有关规定收取水资源费的；
（三）批准在禁止开采区或者违反规定批准在限制开采区内新建地下水取水工程的；
（四）未履行监督检查职责或者发现违法行为未予查处，造成严重后果的；
（五）其他玩忽职守、滥用职权、徇私舞弊等行为。
任一情形 · 「水行政主管部门或者有关部门以及水工程管理单位及其工作人员，有下列情形之一的，由有关部门按照管理权限对直接负责的主管人员和其他责任人员予以处分：」
-/
def check_a63113e4cea6_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a63113e4cea6_32 (x1 x2 x3 x4 x5 : Bool) :
    check_a63113e4cea6_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a63113e4cea6_32, and_assoc]
example : (check_a63113e4cea6_32 false false false false false, check_a63113e4cea6_32 false false false false true, check_a63113e4cea6_32 true false false false false) =
    (false, true, true) := by decide

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文
第八条　任何单位和个人都有权对违法建设进行投诉、举报。违法建设治理机关发现违法建设或者收到投诉、举报后，应当在两个工作日内到达现场调查取证，七个工作日内向投诉、举报人反馈处理情况，并为其保密。正在进行建设的，应当立即到达现场。
工作日数余量 · 「两个工作日内」
-/
def check_8245e507c89a_8 := remaining .workday 2
theorem rule_8245e507c89a_8 (used : Nat) :
    (∃ r : Int, check_8245e507c89a_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_8245e507c89a_8 .workday 1, check_8245e507c89a_8 .workday 2, check_8245e507c89a_8 .workday 3, check_8245e507c89a_8 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文
第二十一条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_8245e507c89a_21 := reached 20240201
theorem rule_8245e507c89a_21 (d : Nat) (h : check_8245e507c89a_21 d) (later : Nat) (le : d ≤ later) :
    check_8245e507c89a_21 later := reached_later h le
example : ¬ check_8245e507c89a_21 20240131 ∧ check_8245e507c89a_21 20240201 := by
  unfold check_8245e507c89a_21 reached
  decide

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文
第十七条　擅自开办犬类养殖场、为养犬服务的商店和医院、举办犬类展览或未在指定地点养殖犬类、擅自销售犬类的，由限制养犬工作办公室和工商部门予以取缔，没收其犬和非法所得，并对责任单位处以3000元以上5000元以下罚款，对责任人处以500元以上1000元以下罚款。
罚款区间 · 「3000元以上5000元以下罚款」
-/
def check_4db21f02bdcc_17 := inBand 300000 500000
theorem rule_4db21f02bdcc_17 (fen : Nat) :
    check_4db21f02bdcc_17 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_4db21f02bdcc_17 299999, check_4db21f02bdcc_17 300000, check_4db21f02bdcc_17 500000, check_4db21f02bdcc_17 500001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文
第二十一条　转借、冒用、涂改养犬许可证、犬牌、犬类免疫证的，由限制养犬工作办公室和畜牧兽医部门分别吊销养犬许可证、犬类免疫证，并对责任人处以500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_4db21f02bdcc_21 := inBand 50000 100000
theorem rule_4db21f02bdcc_21 (fen : Nat) :
    check_4db21f02bdcc_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_4db21f02bdcc_21 49999, check_4db21f02bdcc_21 50000, check_4db21f02bdcc_21 100000, check_4db21f02bdcc_21 100001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文
第二十二条　伪造、倒卖养犬许可证、犬牌、纵犬伤人及拒绝、阻碍执法人员依法执行公务的，对责任人处以1000元以上2000元以下罚款，并由公安部门依照《中华人民共和国治安管理处罚条例》对其处以15日以下拘留，构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def check_4db21f02bdcc_22 := inBand 100000 200000
theorem rule_4db21f02bdcc_22 (fen : Nat) :
    check_4db21f02bdcc_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_4db21f02bdcc_22 99999, check_4db21f02bdcc_22 100000, check_4db21f02bdcc_22 200000, check_4db21f02bdcc_22 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
