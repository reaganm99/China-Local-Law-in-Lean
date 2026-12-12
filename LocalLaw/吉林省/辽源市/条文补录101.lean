import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文
第三十六条　违反本条例规定，犬只伤人的，公安机关视情节可以扣押犬只，处以五百元以下罚款；犬只两次以上伤人、组织犬只争斗的，由公安机关没收犬只，注销养犬登记。
驱使犬只伤害他人的，按照《中华人民共和国治安管理处罚法》等有关法律规定执行，并没收犬只，注销养犬登记，不再予以办理养犬登记。
对于犬只的攻击行为，公安机关以及社会公众有权制止；犬只的攻击行为无法控制、有伤人危险的，公安机关以及社会公众有权击杀该犬只。
罚款上限 · 「五百元以下罚款」
-/
def check_3d12b3eb342e_36 := ceilingMet 50000
theorem rule_3d12b3eb342e_36 (actual : Nat) : check_3d12b3eb342e_36 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_3d12b3eb342e_36 49999, check_3d12b3eb342e_36 50000, check_3d12b3eb342e_36 50001) = (true, true, false) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第六十五条　违反本条例规定，供热经营企业擅自推迟供热或者提前停热的，由市城市供热主管部门处以应当供热而未供热期间热费总额二倍以上十倍以下罚款。
倍数罚款 · 「二倍以上十倍以下罚款」
-/
def check_8899824e13c3_65 := scaledBand 2 10
theorem rule_8899824e13c3_65 (base paid : Nat) :
    check_8899824e13c3_65 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_8899824e13c3_65 101 201, check_8899824e13c3_65 101 202, check_8899824e13c3_65 101 1010, check_8899824e13c3_65 101 1011, check_8899824e13c3_65 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文
第三十九条　违反本条例第二十六条规定损坏城市树木或者第二十九条规定擅自砍伐城市树木的，由城市绿化行政主管部门责令停止侵害，并处以树木总价格二倍以上五倍以下罚款；造成损失的，应当承担赔偿责任。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_d5bbabc1c327_39 := scaledBand 2 5
theorem rule_d5bbabc1c327_39 (base paid : Nat) :
    check_d5bbabc1c327_39 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_d5bbabc1c327_39 101 201, check_d5bbabc1c327_39 101 202, check_d5bbabc1c327_39 101 505, check_d5bbabc1c327_39 101 506, check_d5bbabc1c327_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文
第十四条　国有、集体林地，以及荒山和废弃蚕场具备下列条件的，可以开发新建蚕场：
（一）连片面积四十亩地以上；
（二）坡度在三十度以下；
（三）柞树林龄不得超过十年且柞树占百分之八十以上；
（四）符合蚕场建设环境条件的相关标准以及有关规划要求。
严格限制国有林地开发新建蚕场；不得占用生态区位重要和生态脆弱地区开发新建蚕场。
符合国家规定标准，利用林地开辟新蚕场的，应当经县（区）林业主管部门批准。连续三年不养蚕的蚕场，由林业主管部门收回，实行封山育林。
数量上限 · 「不得超过十年」
-/
def check_70e8aa592c56_14 := ceilingMet 10
theorem rule_70e8aa592c56_14 (actual : Nat) : check_70e8aa592c56_14 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_70e8aa592c56_14 9, check_70e8aa592c56_14 10, check_70e8aa592c56_14 11) = (true, true, false) := by decide

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文
第二十六条　市人民政府文化主管部门应当与煤矿文化遗产的保护责任人签订保护协议，明确保护责任人应当承担的具体保护责任。
煤矿文化遗产保护责任人变更的，应当提前十五日报市人民政府文化主管部门备案，并由变更后的保护责任人与市人民政府文化主管部门重新签订煤矿文化遗产保护协议。
提前量 · 「提前十五日」
-/
def check_734a06b70d45_26 := leadDifference 15
theorem rule_734a06b70d45_26 (actual : Nat) : check_734a06b70d45_26 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_734a06b70d45_26 14, check_734a06b70d45_26 15, check_734a06b70d45_26 16) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
