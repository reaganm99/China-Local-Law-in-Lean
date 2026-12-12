import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文
第二十四条　法规经市人民代表大会或者常务委员会通过后，常务委员会法制工作委员会应当在通过后十五日内按照规定报送省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_4028abcc61277793016127d170251112 := remaining .day 15
theorem rule_4028abcc61277793016127d170251112 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d170251112 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127d170251112 .day 14, left_4028abcc61277793016127d170251112 .day 15, left_4028abcc61277793016127d170251112 .day 16, left_4028abcc61277793016127d170251112 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文
第十二条　传统村落保护发展规划应当报县（市、区）人民政府批准，国家或者省另有规定的从其规定。
传统村落保护发展规划报送审批前，应当经村民会议或者村民代表会议讨论同意，征求有关部门、专家的意见，报县（市、区）人民政府住房和城乡建设主管部门组织审查，并由乡（镇）人民政府将保护发展规划草案予以公告，公告期限不少于三十日。
传统村落保护发展规划经依法批准后，乡（镇）人民政府应当自批准之日起十五日内向社会公布。
传统村落保护发展规划批准前，应当妥善处理影响村落传统风貌的建设活动，暂停影响整体风貌和传统建筑的建设活动。
传统村落保护发展规划经依法批准后，不得擅自修改。确需修改的，应当按照原批准程序报送审批。
期限余量 · 「自批准之日起十五日内」
-/
def left_ff80808175265dd40176cc5b163244ef := remaining .day 15
theorem rule_ff80808175265dd40176cc5b163244ef (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176cc5b163244ef .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd40176cc5b163244ef .day 14, left_ff80808175265dd40176cc5b163244ef .day 15, left_ff80808175265dd40176cc5b163244ef .day 16, left_ff80808175265dd40176cc5b163244ef .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第十八条　业主委员会委员应当遵守法律法规和管理规约，不得有下列行为：
（一）故意诱导、唆使业主拒交物业费；
（二）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（三）侵占业主共用部位、共用设施设备或者挪用、侵占业主共有财产；
（四）擅自以业主大会或者业主委员会的名义作出决议，侵害业主共同利益或者扰乱正常物业管理秩序；
（五）其他侵害业主合法权益的行为。
业主委员会委员有前款行为之一的，由业主委员会三分之一以上委员或者持有百分之二十以上投票权数的业主提议，业主大会或者业主大会授权的业主委员会，可以决定终止其委员资格。
业主委员会委员资格终止的，应当自终止之日起三日内将其保管的档案资料、印章以及其他属于全体业主所有的财物移交业主委员会。
期限余量 · 「自终止之日起三日内」
-/
def left_2c90e5bb6a291f86016b554aad692151 := remaining .day 3
theorem rule_2c90e5bb6a291f86016b554aad692151 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016b554aad692151 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_2c90e5bb6a291f86016b554aad692151 .day 2, left_2c90e5bb6a291f86016b554aad692151 .day 3, left_2c90e5bb6a291f86016b554aad692151 .day 4, left_2c90e5bb6a291f86016b554aad692151 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文
第十四条　登记证、犬牌损毁、遗失的，养犬人应当及时补办。
养犬人、养犬人联系方式等变更的，养犬人应当自变更之日起三十日内办理变更登记手续。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081818c24df58018c8a35315953e7 := remaining .day 30
theorem rule_ff8081818c24df58018c8a35315953e7 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018c8a35315953e7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24df58018c8a35315953e7 .day 29, left_ff8081818c24df58018c8a35315953e7 .day 30, left_ff8081818c24df58018c8a35315953e7 .day 31, left_ff8081818c24df58018c8a35315953e7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第四十七条　相关管理部门应当按照下列要求对城市管理部门予以协助：
（一）城市管理部门查处违法行为需要相关管理部门提供专业意见或者作出技术鉴定的，相关管理部门应当自收到协助函件之日起五个工作日内出具书面意见；案情复杂，需要延期的，应当书面说明理由并明确答复期限；
（二）城市管理部门负责查处应取得而未取得相关行政许可的行为，许可机关负责对未按照相关行政许可规定实施的行为进行批后监管，作出认定后移送城市管理部门查处；
（三）公安机关在信息共享、调查取证、联合执法和案件移送等方面配合开展城市管理执法工作，对以暴力、威胁等方式阻碍、干涉城市管理工作人员依法履行职务的，应当及时依法处理。
期限余量 · 「自收到协助函件之日起五个工作日内」
-/
def left_ff8081819ff541ea01a08a3bda035ae6 := remaining .workday 5
theorem rule_ff8081819ff541ea01a08a3bda035ae6 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a08a3bda035ae6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819ff541ea01a08a3bda035ae6 .workday 4, left_ff8081819ff541ea01a08a3bda035ae6 .workday 5, left_ff8081819ff541ea01a08a3bda035ae6 .workday 6, left_ff8081819ff541ea01a08a3bda035ae6 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文
第三十一条　违反本条例第二十三条第二款的规定，在风景区内店外经营或者擅自摆摊设点的，由风景区管理机构责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5bb6200722a0164cf30b55f074b := inBand 10000 50000
theorem rule_2c90e5bb6200722a0164cf30b55f074b (fen : Nat) :
    fine_2c90e5bb6200722a0164cf30b55f074b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5bb6200722a0164cf30b55f074b 9999, fine_2c90e5bb6200722a0164cf30b55f074b 10000, fine_2c90e5bb6200722a0164cf30b55f074b 50000, fine_2c90e5bb6200722a0164cf30b55f074b 50001) =
    (false, true, true, false) := by decide

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文
第四十条　违反本条例第八条第四项规定，在建筑物、构筑物的外墙、楼道、电梯以及道路、树木、户外设施上乱涂乱画或者非法张贴、挂置宣传物品的，由城市管理部门责令限期清除，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_2c90e5ba65c68cf70166f620219c12d2 := inBand 20000 50000
theorem rule_2c90e5ba65c68cf70166f620219c12d2 (fen : Nat) :
    fine_2c90e5ba65c68cf70166f620219c12d2 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_2c90e5ba65c68cf70166f620219c12d2 19999, fine_2c90e5ba65c68cf70166f620219c12d2 20000, fine_2c90e5ba65c68cf70166f620219c12d2 50000, fine_2c90e5ba65c68cf70166f620219c12d2 50001) =
    (false, true, true, false) := by decide

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文
第二十六条　违反本条例第十三条第一款规定，在灌区饮用水水源保护区渠道内设置排污口的，责令限期拆除、恢复原状；逾期不拆除、不恢复原状的，强行拆除、恢复原状，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_4028abcc612777930161282180936347 := inBand 5000000 10000000
theorem rule_4028abcc612777930161282180936347 (fen : Nat) :
    fine_4028abcc612777930161282180936347 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc612777930161282180936347 4999999, fine_4028abcc612777930161282180936347 5000000, fine_4028abcc612777930161282180936347 10000000, fine_4028abcc612777930161282180936347 10000001) =
    (false, true, true, false) := by decide

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文
第四十条　违反本条例第十五条第三款规定，擅自移动、涂污、损坏、拆除宣纸文化生态保护区保护标志的，由泾县人民政府文化主管部门责令改正、恢复原状、赔偿损失，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5bb6200722a01632382915e41b8 := inBand 10000 50000
theorem rule_2c90e5bb6200722a01632382915e41b8 (fen : Nat) :
    fine_2c90e5bb6200722a01632382915e41b8 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5bb6200722a01632382915e41b8 9999, fine_2c90e5bb6200722a01632382915e41b8 10000, fine_2c90e5bb6200722a01632382915e41b8 50000, fine_2c90e5bb6200722a01632382915e41b8 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
