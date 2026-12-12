import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第二十三条　政府投资建设的绿化工程植物栽植完成后，建设单位应当组织相关部门办理完工验收，明确养护期起止时间，并做好建设期间的绿化管理养护工作。养护期满之日起十个工作日内，建设单位应当依法组织竣工验收，并自验收合格之日起十五日内，将验收材料报城市绿化行政主管部门备案。
期限余量 · 「自验收合格之日起十五日内」
-/
def left_ff80818187c296200187fa700e2d0d7b := remaining .day 15
theorem rule_ff80818187c296200187fa700e2d0d7b (used : Nat) :
    (∃ r : Int, left_ff80818187c296200187fa700e2d0d7b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818187c296200187fa700e2d0d7b .day 14, left_ff80818187c296200187fa700e2d0d7b .day 15, left_ff80818187c296200187fa700e2d0d7b .day 16, left_ff80818187c296200187fa700e2d0d7b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文
第二十九条　违反本条例第二十四条第一项规定，擅自设置或者撤除道路停车泊位的，由市容和环境卫生行政主管部门责令改正，处二百元以上二千元以下罚款。
违反本条例第二十四条第二项、第三项、第四项规定行为之一的，由市容和环境卫生行政主管部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
违反本条例第二十四条规定，属于《中华人民共和国行政强制法》第五十条、第五十二条规定情形的，市容和环境卫生行政主管部门可以依法实施代履行，予以清除或者拆除。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_2c90e5bb65c68cfd01665371ea1903f9 := inBand 20000 100000
theorem rule_2c90e5bb65c68cfd01665371ea1903f9 (fen : Nat) :
    fine_2c90e5bb65c68cfd01665371ea1903f9 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_2c90e5bb65c68cfd01665371ea1903f9 19999, fine_2c90e5bb65c68cfd01665371ea1903f9 20000, fine_2c90e5bb65c68cfd01665371ea1903f9 100000, fine_2c90e5bb65c68cfd01665371ea1903f9 100001) =
    (false, true, true, false) := by decide

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文
第三十五条　违反本条例规定，侵占、破坏列入六堡茶文化保护名录相关资料、实物的，依法承担民事责任，并由文化主管部门处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081817dfa1225017dfb105db0051f := inBand 2000000 10000000
theorem rule_ff8081817dfa1225017dfb105db0051f (fen : Nat) :
    fine_ff8081817dfa1225017dfb105db0051f fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081817dfa1225017dfb105db0051f 1999999, fine_ff8081817dfa1225017dfb105db0051f 2000000, fine_ff8081817dfa1225017dfb105db0051f 10000000, fine_ff8081817dfa1225017dfb105db0051f 10000001) =
    (false, true, true, false) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第十二条　重点管理区内实行犬只登记制度。养犬人应当自取得犬只免疫证明之日起二十日内，向公安机关申请办理养犬登记。
重点管理区内停留或者临时寄养犬只超过三十日的，应当办理养犬登记。
期限余量 · 「自取得犬只免疫证明之日起二十日内」
-/
def left_ff808181842c261c018552db11336710 := remaining .day 20
theorem rule_ff808181842c261c018552db11336710 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c018552db11336710 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181842c261c018552db11336710 .day 19, left_ff808181842c261c018552db11336710 .day 20, left_ff808181842c261c018552db11336710 .day 21, left_ff808181842c261c018552db11336710 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文
第二十八条　农贸市场开办者违反本条例第十三条第一款规定，新建、改建和扩建的农贸市场不符合农贸市场建设标准的，由市场监督管理部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff80818179b2b3250179ca485c740ee3 := inBand 500000 3000000
theorem rule_ff80818179b2b3250179ca485c740ee3 (fen : Nat) :
    fine_ff80818179b2b3250179ca485c740ee3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff80818179b2b3250179ca485c740ee3 499999, fine_ff80818179b2b3250179ca485c740ee3 500000, fine_ff80818179b2b3250179ca485c740ee3 3000000, fine_ff80818179b2b3250179ca485c740ee3 3000001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第五十三条　违反本条例第二十九条规定情形之一的，由市容和环境卫生行政主管部门责令改正，处十元以上一百元以下罚款。
罚款区间 · 「十元以上一百元以下罚款」
-/
def fine_ff8081818f19d3bc018f5cc601964443 := inBand 1000 10000
theorem rule_ff8081818f19d3bc018f5cc601964443 (fen : Nat) :
    fine_ff8081818f19d3bc018f5cc601964443 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 9000 :=
  offset_iff 1000 10000 fen (by decide)
example : (fine_ff8081818f19d3bc018f5cc601964443 999, fine_ff8081818f19d3bc018f5cc601964443 1000, fine_ff8081818f19d3bc018f5cc601964443 10000, fine_ff8081818f19d3bc018f5cc601964443 10001) =
    (false, true, true, false) := by decide

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文
第十八条　违反本条例第九条规定，在禁止燃放烟花爆竹的区域为他人提供烟花爆竹燃放服务的，由公安机关责令改正，对提供燃放服务者处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8080816eb1afb8016eb6df2fd24d18 := inBand 50000 200000
theorem rule_ff8080816eb1afb8016eb6df2fd24d18 (fen : Nat) :
    fine_ff8080816eb1afb8016eb6df2fd24d18 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8080816eb1afb8016eb6df2fd24d18 49999, fine_ff8080816eb1afb8016eb6df2fd24d18 50000, fine_ff8080816eb1afb8016eb6df2fd24d18 200000, fine_ff8080816eb1afb8016eb6df2fd24d18 200001) =
    (false, true, true, false) := by decide

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文
第十三条　违反本规定第八条规定，从事拼装、加装、改装电动自行车经营性活动的，由市场监督管理部门处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081818f19d70e018f5cd4a06b4147 := inBand 200000 2000000
theorem rule_ff8081818f19d70e018f5cd4a06b4147 (fen : Nat) :
    fine_ff8081818f19d70e018f5cd4a06b4147 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081818f19d70e018f5cd4a06b4147 199999, fine_ff8081818f19d70e018f5cd4a06b4147 200000, fine_ff8081818f19d70e018f5cd4a06b4147 2000000, fine_ff8081818f19d70e018f5cd4a06b4147 2000001) =
    (false, true, true, false) := by decide

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文
第三十三条　违反本条例第二十条第五项规定，擅自修缮不可移动红色文化遗存明显改变原状的，由市、县（市、区）文化和旅游、文物、退役军人事务等有关主管部门责令限期改正，恢复原状；造成严重后果的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff80818188d322d5018949a0c61574d5 := inBand 5000000 20000000
theorem rule_ff80818188d322d5018949a0c61574d5 (fen : Nat) :
    fine_ff80818188d322d5018949a0c61574d5 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff80818188d322d5018949a0c61574d5 4999999, fine_ff80818188d322d5018949a0c61574d5 5000000, fine_ff80818188d322d5018949a0c61574d5 20000000, fine_ff80818188d322d5018949a0c61574d5 20000001) =
    (false, true, true, false) := by decide

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文
第十五条　违反本规定第九条第二项规定，餐厨垃圾产生者未使用符合标准的餐厨垃圾全密闭专用收集容器，并保持容器完好、密闭、整洁的，由市容和环境卫生行政主管部门责令限期改正；逾期不改正的，对单位处一千元以上五千元以下的罚款，对其他生产经营者处二百元以上五百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808181927f12760196b2bd9a874f7a := inBand 100000 500000
theorem rule_ff808181927f12760196b2bd9a874f7a (fen : Nat) :
    fine_ff808181927f12760196b2bd9a874f7a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f12760196b2bd9a874f7a 99999, fine_ff808181927f12760196b2bd9a874f7a 100000, fine_ff808181927f12760196b2bd9a874f7a 500000, fine_ff808181927f12760196b2bd9a874f7a 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
