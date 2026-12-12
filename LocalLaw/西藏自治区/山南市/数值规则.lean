import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《山南市发挥村规民约和居民公约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8ce74881fcf
原文
第四条　村（居）民委员会应当在村（居）民会议表决通过后十日内，将村规民约、居民公约报乡镇人民政府、街道办事处备案。
期限余量 · 「十日内」
-/
def left_ff808181927f0e7b0193c8ce74881fcf := remaining .day 10
theorem rule_ff808181927f0e7b0193c8ce74881fcf (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193c8ce74881fcf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f0e7b0193c8ce74881fcf .day 9, left_ff808181927f0e7b0193c8ce74881fcf .day 10, left_ff808181927f0e7b0193c8ce74881fcf .day 11, left_ff808181927f0e7b0193c8ce74881fcf .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文
第四十一条　违反本条例规定，有下列行为之一的，由县级以上人民政府城市管理主管部门给予警告或者责令停止违法行为、限期改正、赔偿损失，逾期不改正的，并处罚款：
（一）践踏绿地，损伤树木花草，在绿地内堆放杂物，焚烧物品，倾倒、排放垃圾、污水等废弃物的，处三百元以上五百元以下的罚款；
（二）在绿地内倾倒有毒有害物质的，处一千元以上三千元以下的罚款；
（三）损毁绿地设施的，处五百元以上一千元以下的罚款；
（四）在树木上设置广告牌、标语牌或者牵拉绳索、架设电线，以树承重的，处二百元以上五百元以下的罚款；
（五）擅自采挖树木的，处采挖树木价值一倍以上三倍以下的罚款；
（六）因损害绿化行为，造成树木死亡的，处树木基准价值五倍以上十倍以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff80808172b5fee80172d9cff9d00f88 := inBand 100000 300000
theorem rule_ff80808172b5fee80172d9cff9d00f88 (fen : Nat) :
    fine_ff80808172b5fee80172d9cff9d00f88 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff80808172b5fee80172d9cff9d00f88 99999, fine_ff80808172b5fee80172d9cff9d00f88 100000, fine_ff80808172b5fee80172d9cff9d00f88 300000, fine_ff80808172b5fee80172d9cff9d00f88 300001) =
    (false, true, true, false) := by decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文
第四十七条　违反本条例规定，在公共场所拴养犬只等宠物的，由市、县（区、市）人民政府城市管理主管部门责令改正；拒不改正的，可以处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181989c86500198a7b1175700bb := inBand 10000 50000
theorem rule_ff808181989c86500198a7b1175700bb (fen : Nat) :
    fine_ff808181989c86500198a7b1175700bb fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181989c86500198a7b1175700bb 9999, fine_ff808181989c86500198a7b1175700bb 10000, fine_ff808181989c86500198a7b1175700bb 50000, fine_ff808181989c86500198a7b1175700bb 50001) =
    (false, true, true, false) := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文
第十九条　市自然资源主管部门应当与砂石料采矿权竞得者签订出让合同。
竞得者应当按照出让合同的约定和本条例第十一条的规定申请办理砂石料采矿许可证。市自然资源主管部门应当在四十个工作日内作出准予许可或者不予许可的决定。
市自然资源主管部门应当将本行政区域内审批、颁发砂石料采矿许可证情况及时上报自治区自然资源主管部门备案。
期限余量 · 「四十个工作日内」
-/
def left_ff80808174bf92f101751fc21fed36cd := remaining .workday 40
theorem rule_ff80808174bf92f101751fc21fed36cd (used : Nat) :
    (∃ r : Int, left_ff80808174bf92f101751fc21fed36cd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .workday 40 used
example : (left_ff80808174bf92f101751fc21fed36cd .workday 39, left_ff80808174bf92f101751fc21fed36cd .workday 40, left_ff80808174bf92f101751fc21fed36cd .workday 41, left_ff80808174bf92f101751fc21fed36cd .day 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文
第三十五条　违反本条例第二十四条规定，在不可移动红色文化资源的保护范围内进行工程建设，其工程设计方案未获得批准，尚不构成犯罪的，由县级以上人民政府文化（文物）主管部门责令改正；造成严重后果的，处以五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081817b38ae12017b39a3bc6801ab := inBand 5000000 50000000
theorem rule_ff8081817b38ae12017b39a3bc6801ab (fen : Nat) :
    fine_ff8081817b38ae12017b39a3bc6801ab fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817b38ae12017b39a3bc6801ab 4999999, fine_ff8081817b38ae12017b39a3bc6801ab 5000000, fine_ff8081817b38ae12017b39a3bc6801ab 50000000, fine_ff8081817b38ae12017b39a3bc6801ab 50000001) =
    (false, true, true, false) := by decide

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文
第三十四条　违反本条例第二十二条规定的，由渔业行政主管部门责令停止违法行为，没收从事违法活动的工具、渔获物和违法所得，并处一万元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016cb84d0232432e := inBand 1000000 3000000
theorem rule_2c90e5ba6a291d8f016cb84d0232432e (fen : Nat) :
    fine_2c90e5ba6a291d8f016cb84d0232432e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016cb84d0232432e 999999, fine_2c90e5ba6a291d8f016cb84d0232432e 1000000, fine_2c90e5ba6a291d8f016cb84d0232432e 3000000, fine_2c90e5ba6a291d8f016cb84d0232432e 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
