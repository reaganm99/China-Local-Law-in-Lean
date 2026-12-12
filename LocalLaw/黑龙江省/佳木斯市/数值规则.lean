import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文
第五十五条　市人民代表大会常务委员会应当在地方性法规批准后七个工作日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「七个工作日内」
-/
def left_ff808181968021090196a34a240c497d := remaining .workday 7
theorem rule_ff808181968021090196a34a240c497d (used : Nat) :
    (∃ r : Int, left_ff808181968021090196a34a240c497d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181968021090196a34a240c497d .workday 6, left_ff808181968021090196a34a240c497d .workday 7, left_ff808181968021090196a34a240c497d .workday 8, left_ff808181968021090196a34a240c497d .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文
第三十五条　违反本条例第三十一条第一款规定，砍伐、擅自移植古树名木及古树后续资源的，由城市绿化行政主管部门责令停止违法行为，并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818180e0a5d00180f4010a032a33 := inBand 1000000 3000000
theorem rule_ff80818180e0a5d00180f4010a032a33 (fen : Nat) :
    fine_ff80818180e0a5d00180f4010a032a33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818180e0a5d00180f4010a032a33 999999, fine_ff80818180e0a5d00180f4010a032a33 1000000, fine_ff80818180e0a5d00180f4010a032a33 3000000, fine_ff80818180e0a5d00180f4010a032a33 3000001) =
    (false, true, true, false) := by decide

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文
第十三条　在禁止区域内焚烧祭祀用品的，由城市管理综合执法部门责令改正，可以处五百元以上二千元以下罚款。
在禁止区域内抛撒祭祀用品的，由城市管理综合执法部门责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081819ff54a6401a143985d3512e6 := inBand 10000 100000
theorem rule_ff8081819ff54a6401a143985d3512e6 (fen : Nat) :
    fine_ff8081819ff54a6401a143985d3512e6 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a143985d3512e6 9999, fine_ff8081819ff54a6401a143985d3512e6 10000, fine_ff8081819ff54a6401a143985d3512e6 100000, fine_ff8081819ff54a6401a143985d3512e6 100001) =
    (false, true, true, false) := by decide

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文
第二十八条　违反本条例规定，在街道、广场、公园等公共场所组织开展广场舞等娱乐健身、集会等活动使用音响器材，超出规定时段装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动，违反关于社会生活噪音污染防治的规定，制造噪声干扰他人正常生活的，由公安机关处警告；警告后拒不改正的，处200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def fine_ff8081817bdd7fb7017be30bd3123a01 := inBand 20000 50000
theorem rule_ff8081817bdd7fb7017be30bd3123a01 (fen : Nat) :
    fine_ff8081817bdd7fb7017be30bd3123a01 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081817bdd7fb7017be30bd3123a01 19999, fine_ff8081817bdd7fb7017be30bd3123a01 20000, fine_ff8081817bdd7fb7017be30bd3123a01 50000, fine_ff8081817bdd7fb7017be30bd3123a01 50001) =
    (false, true, true, false) := by decide

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文
第二十九条　建设单位与物业买受人签订的商品房买卖合同应当包括前期物业服务合同和临时管理规约。物业服务企业应当自前期物业服务合同签订之日起15日内，将前期物业服务合同报物业所在地县（市）区物业管理行政主管部门备案。
期限余量 · 「自前期物业服务合同签订之日起15日内」
-/
def left_ff808181907351a50190b93f8dc40c2f := remaining .day 15
theorem rule_ff808181907351a50190b93f8dc40c2f (used : Nat) :
    (∃ r : Int, left_ff808181907351a50190b93f8dc40c2f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181907351a50190b93f8dc40c2f .day 14, left_ff808181907351a50190b93f8dc40c2f .day 15, left_ff808181907351a50190b93f8dc40c2f .day 16, left_ff808181907351a50190b93f8dc40c2f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文
第二十一条　在用电梯定期检验周期为1年，超过检验有效期的电梯不得使用。
使用管理单位应当在定期检验周期届满前30日内申请检验，更换电梯使用标志。
电梯检验有效期内变更日常维护保养单位的，使用管理单位应当自维护保养合同生效之日起15日内到检验机构更换电梯使用标志。
期限余量 · 「自维护保养合同生效之日起15日内」
-/
def left_2c90e5bb681ce12801682742b283013c := remaining .day 15
theorem rule_2c90e5bb681ce12801682742b283013c (used : Nat) :
    (∃ r : Int, left_2c90e5bb681ce12801682742b283013c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5bb681ce12801682742b283013c .day 14, left_2c90e5bb681ce12801682742b283013c .day 15, left_2c90e5bb681ce12801682742b283013c .day 16, left_2c90e5bb681ce12801682742b283013c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文
第三十一条　违反本条例规定，损毁或者擅自移动、拆除红色文化资源保护标志及其他保护设施的，由市、县（市、区）红色文化资源管理部门责令限期改正，给予警告；逾期未改正的，处五百元以上二千元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081818cfd7b15018d0ac846e42731 := inBand 50000 200000
theorem rule_ff8081818cfd7b15018d0ac846e42731 (fen : Nat) :
    fine_ff8081818cfd7b15018d0ac846e42731 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818cfd7b15018d0ac846e42731 49999, fine_ff8081818cfd7b15018d0ac846e42731 50000, fine_ff8081818cfd7b15018d0ac846e42731 200000, fine_ff8081818cfd7b15018d0ac846e42731 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
