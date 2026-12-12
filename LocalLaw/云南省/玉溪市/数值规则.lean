import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文
第四十条　市人民代表大会及其常务委员会通过的地方性法规，自通过之日起30日内，由常务委员会报请省人民代表大会常务委员会批准。报请批准时应当提交报请批准的书面报告、地方性法规文本以及草案的说明、审议意见报告、审议结果报告。
期限余量 · 「自通过之日起30日内」
-/
def left_ff808181927f12760196576f8b936581 := remaining .day 30
theorem rule_ff808181927f12760196576f8b936581 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196576f8b936581 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760196576f8b936581 .day 29, left_ff808181927f12760196576f8b936581 .day 30, left_ff808181927f12760196576f8b936581 .day 31, left_ff808181927f12760196576f8b936581 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文
第三十二条　有下列行为之一的，由城乡规划行政主管部门予以处罚：
（一）违反本条例第二十五条第一款规定，擅自改变已建成的绿地性质、用途，绿地率达不到本条例第十五条规定标准的，责令限期改正，并按照不足绿地面积处以每平方米1万元以上3万元以下的罚款；
（二）违反本条例第二十五条第二款规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，并处建设工程造价百分之五以上百分之十以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def fine_4028abcc612777930161281e82a95fdb := inBand 1000000 3000000
theorem rule_4028abcc612777930161281e82a95fdb (fen : Nat) :
    fine_4028abcc612777930161281e82a95fdb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161281e82a95fdb 999999, fine_4028abcc612777930161281e82a95fdb 1000000, fine_4028abcc612777930161281e82a95fdb 3000000, fine_4028abcc612777930161281e82a95fdb 3000001) =
    (false, true, true, false) := by decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文
第四十四条　违反本条例第二十条规定的，由县级以上人民政府森林防火主管部门责令停止违法行为，赔偿损失，对个人可以处500元以上2000元以下罚款，对单位并处1万元以上2万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def fine_2c90e5bb6200722a01634e4236fd43b6 := inBand 1000000 2000000
theorem rule_2c90e5bb6200722a01634e4236fd43b6 (fen : Nat) :
    fine_2c90e5bb6200722a01634e4236fd43b6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_2c90e5bb6200722a01634e4236fd43b6 999999, fine_2c90e5bb6200722a01634e4236fd43b6 1000000, fine_2c90e5bb6200722a01634e4236fd43b6 2000000, fine_2c90e5bb6200722a01634e4236fd43b6 2000001) =
    (false, true, true, false) := by decide

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文
第七条　县人民政府应当依法组织编制名城、历史文化街区、历史文化名镇保护规划（以下简称保护规划）。
保护规划编制应当保持传统格局、历史风貌，加强建筑高度、形态和景观视廊的管控，符合国土空间总体规划，并作为专项规划纳入国土空间规划体系。其他专项规划涉及名城保护内容的，应当与保护规划相衔接。
经依法批准的保护规划应当自批准之日起15日内向社会公布，不得擅自修改；确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后方可编制修改方案。修改后的保护规划，应当按照原审批程序报送审批。
期限余量 · 「自批准之日起15日内」
-/
def left_ff8081819aedd494019b06ee8d5a2ee5 := remaining .day 15
theorem rule_ff8081819aedd494019b06ee8d5a2ee5 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b06ee8d5a2ee5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819aedd494019b06ee8d5a2ee5 .day 14, left_ff8081819aedd494019b06ee8d5a2ee5 .day 15, left_ff8081819aedd494019b06ee8d5a2ee5 .day 16, left_ff8081819aedd494019b06ee8d5a2ee5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文
第三十条　违反本条例规定，有下列情形之一的，由生态环境主管部门予以处罚：
（一）损毁、改变或者擅自移动保护区地理界标、警示标志和隔离防护设施的，责令改正，恢复原状，可以处500元以上1000元以下的罚款；造成损失的，依法赔偿损失；
（二）在一级保护区内放养畜禽的，责令停止违法行为，可以处500元以下的罚款。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def fine_ff8081819ff54a6401a13417aaff0f8c := inBand 50000 100000
theorem rule_ff8081819ff54a6401a13417aaff0f8c (fen : Nat) :
    fine_ff8081819ff54a6401a13417aaff0f8c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a13417aaff0f8c 49999, fine_ff8081819ff54a6401a13417aaff0f8c 50000, fine_ff8081819ff54a6401a13417aaff0f8c 100000, fine_ff8081819ff54a6401a13417aaff0f8c 100001) =
    (false, true, true, false) := by decide

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文
第四十条　违反本条例规定，在革命遗址保护范围内有下列行为之一的，由市、县（市、区）人民政府文化和旅游行政部门或者退役军人事务行政部门责令改正，处5000元以上2万元以下的罚款；造成严重后果的，处5万元以上20万元以下的罚款：
（一）损坏革命遗址的；
（二）擅自拆除、迁移、改（扩）建革命遗址的；
（三）擅自进行建设工程或者爆破、钻探、挖掘等作业的；
（四）采矿、采石、取土的。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def fine_ff8081819ff54ab801a13416bbee7a89 := inBand 500000 2000000
theorem rule_ff8081819ff54ab801a13416bbee7a89 (fen : Nat) :
    fine_ff8081819ff54ab801a13416bbee7a89 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a13416bbee7a89 499999, fine_ff8081819ff54ab801a13416bbee7a89 500000, fine_ff8081819ff54ab801a13416bbee7a89 2000000, fine_ff8081819ff54ab801a13416bbee7a89 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
