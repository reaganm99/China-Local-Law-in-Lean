import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文
第十五条　养犬人居住地或者养犬单位住所地变更的，应当自变更之日起十五日内持养犬登记证到公安机关办理变更登记。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff8080817321d556017345ec43cb17fe := remaining .day 15
theorem rule_ff8080817321d556017345ec43cb17fe (used : Nat) :
    (∃ r : Int, left_ff8080817321d556017345ec43cb17fe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080817321d556017345ec43cb17fe .day 14, left_ff8080817321d556017345ec43cb17fe .day 15, left_ff8080817321d556017345ec43cb17fe .day 16, left_ff8080817321d556017345ec43cb17fe .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文
第四十一条　违反本条例规定，城市照明设施未经验收或者验收不合格投入使用的，由城市照明主管部门责令限期改正；逾期不改正的，处以二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80818179b2b3250179cab7c2dd1101 := inBand 2000000 10000000
theorem rule_ff80818179b2b3250179cab7c2dd1101 (fen : Nat) :
    fine_ff80818179b2b3250179cab7c2dd1101 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818179b2b3250179cab7c2dd1101 1999999, fine_ff80818179b2b3250179cab7c2dd1101 2000000, fine_ff80818179b2b3250179cab7c2dd1101 10000000, fine_ff80818179b2b3250179cab7c2dd1101 10000001) =
    (false, true, true, false) := by decide

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文
第四十三条　违反本条例规定，在城市建成区内露天烧烤食品或者为露天烧烤食品提供场地的，由县（区）人民政府确定的管理部门责令改正，没收烧烤工具和违法所得，处五百元以上二万元以下罚款。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def fine_ff80808172b5f24f017345e331db47cc := inBand 50000 2000000
theorem rule_ff80808172b5f24f017345e331db47cc (fen : Nat) :
    fine_ff80808172b5f24f017345e331db47cc fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (fine_ff80808172b5f24f017345e331db47cc 49999, fine_ff80808172b5f24f017345e331db47cc 50000, fine_ff80808172b5f24f017345e331db47cc 2000000, fine_ff80808172b5f24f017345e331db47cc 2000001) =
    (false, true, true, false) := by decide

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文
第四十八条　违反本条例规定，擅自在河湖保护范围内建设拦河、跨河建筑物、构筑物，铺设跨河管道、电缆的，由市、县（区）人民政府水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除违法建筑物、构筑物；逾期不拆除的，对违法建筑物、构筑物依法处理，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80818186024e9601860b075c3b2b8a := inBand 1000000 10000000
theorem rule_ff80818186024e9601860b075c3b2b8a (fen : Nat) :
    fine_ff80818186024e9601860b075c3b2b8a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818186024e9601860b075c3b2b8a 999999, fine_ff80818186024e9601860b075c3b2b8a 1000000, fine_ff80818186024e9601860b075c3b2b8a 10000000, fine_ff80818186024e9601860b075c3b2b8a 10000001) =
    (false, true, true, false) := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文
第五十九条　违反本条例规定，生活垃圾收集、运输、处理单位擅自停止收集、运输、处理活动的，由生活垃圾分类管理部门责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80808177e75f88017810aff4ce2c23 := inBand 2000000 10000000
theorem rule_ff80808177e75f88017810aff4ce2c23 (fen : Nat) :
    fine_ff80808177e75f88017810aff4ce2c23 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80808177e75f88017810aff4ce2c23 1999999, fine_ff80808177e75f88017810aff4ce2c23 2000000, fine_ff80808177e75f88017810aff4ce2c23 10000000, fine_ff80808177e75f88017810aff4ce2c23 10000001) =
    (false, true, true, false) := by decide

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文
第十八条　电动车经公安机关交通管理部门登记后，方可上道路行驶。
新购买的电动车，自购车之日起三十日内可以凭购车发票临时通行。
期限余量 · 「自购车之日起三十日内」
-/
def left_ff8081817f420ac8017f53b930c21dce := remaining .day 30
theorem rule_ff8081817f420ac8017f53b930c21dce (used : Nat) :
    (∃ r : Int, left_ff8081817f420ac8017f53b930c21dce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817f420ac8017f53b930c21dce .day 29, left_ff8081817f420ac8017f53b930c21dce .day 30, left_ff8081817f420ac8017f53b930c21dce .day 31, left_ff8081817f420ac8017f53b930c21dce .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文
第三十五条　违反本条例规定，电梯维护保养单位未经电梯使用单位同意，转包、分包维护保养业务或者以授权、委托、挂靠等方式变相转包、分包的，由市场监督管理部门责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f127601941b746ecf79a4 := inBand 1000000 10000000
theorem rule_ff808181927f127601941b746ecf79a4 (fen : Nat) :
    fine_ff808181927f127601941b746ecf79a4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f127601941b746ecf79a4 999999, fine_ff808181927f127601941b746ecf79a4 1000000, fine_ff808181927f127601941b746ecf79a4 10000000, fine_ff808181927f127601941b746ecf79a4 10000001) =
    (false, true, true, false) := by decide

/- 《长治市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752
原文
第十一条　违反本规定燃放烟花爆竹，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，由公安机关依法予以治安管理处罚；构成犯罪的，依法追究刑事责任。
违反本规定燃放烟花爆竹，造成被侵害人经济损失或者人身伤害的，应当依法承担损害赔偿责任。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8080817321d556017345d1359a1752 := inBand 10000 50000
theorem rule_ff8080817321d556017345d1359a1752 (fen : Nat) :
    fine_ff8080817321d556017345d1359a1752 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8080817321d556017345d1359a1752 9999, fine_ff8080817321d556017345d1359a1752 10000, fine_ff8080817321d556017345d1359a1752 50000, fine_ff8080817321d556017345d1359a1752 50001) =
    (false, true, true, false) := by decide

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文
第十五条　对不确认为见义勇为的，评定委员会应当作出不予确认的书面决定，并通知举荐人、申报人。举荐人、申报人对不予确认的书面决定有异议的，可以自收到书面决定之日起十个工作日内，向上一级评定委员会申请复核。上一级评定委员会应当自收到复核申请之日起二十个工作日内作出决定，情况复杂的，可以延长。
期限余量 · 「自收到书面决定之日起十个工作日内」
-/
def left_ff8081818d736dae018dd4eb066547d9 := remaining .workday 10
theorem rule_ff8081818d736dae018dd4eb066547d9 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018dd4eb066547d9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818d736dae018dd4eb066547d9 .workday 9, left_ff8081818d736dae018dd4eb066547d9 .workday 10, left_ff8081818d736dae018dd4eb066547d9 .workday 11, left_ff8081818d736dae018dd4eb066547d9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文
第三十九条　违反本条例规定，取用辛安泉岩溶地下水的单位或者个人未经批准擅自取水的，未依照取水许可规定条件取水的，由水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款；情节严重的，吊销其取水许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181927f0e7b01941b84ede7685d := inBand 2000000 10000000
theorem rule_ff808181927f0e7b01941b84ede7685d (fen : Nat) :
    fine_ff808181927f0e7b01941b84ede7685d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b01941b84ede7685d 1999999, fine_ff808181927f0e7b01941b84ede7685d 2000000, fine_ff808181927f0e7b01941b84ede7685d 10000000, fine_ff808181927f0e7b01941b84ede7685d 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
