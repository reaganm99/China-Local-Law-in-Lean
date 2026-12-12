import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第五十二条　违反第三十二第二款规定的，由城市管理部门责令改正；拒不改正的，处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016d3e1ef2da5b6a := inBand 10000 50000
theorem rule_2c90e5ba6a291d8f016d3e1ef2da5b6a (fen : Nat) :
    fine_2c90e5ba6a291d8f016d3e1ef2da5b6a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016d3e1ef2da5b6a 9999, fine_2c90e5ba6a291d8f016d3e1ef2da5b6a 10000, fine_2c90e5ba6a291d8f016d3e1ef2da5b6a 50000, fine_2c90e5ba6a291d8f016d3e1ef2da5b6a 50001) =
    (false, true, true, false) := by decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文
第七十一条　市人民政府制定的规章应当在公布后三十日内报国务院备案，同时报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
市人民政府应当按要求提交备案所需材料，并同时报送相关电子文本。
期限余量 · 「三十日内」
-/
def left_ff808181971b83ab01971ebad46b0c0d := remaining .day 30
theorem rule_ff808181971b83ab01971ebad46b0c0d (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab01971ebad46b0c0d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b83ab01971ebad46b0c0d .day 29, left_ff808181971b83ab01971ebad46b0c0d .day 30, left_ff808181971b83ab01971ebad46b0c0d .day 31, left_ff808181971b83ab01971ebad46b0c0d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文
第二十七条　业主自行管理本物业服务区域的，自行管理的执行机构、管理方案、收费标准、管理期限等应当经业主大会表决同意。业主委员会应当自业主大会决定自行管理之日起三十日内向镇人民政府、街道办事处备案。备案时应当提交业主大会表决结果、业主大会决定和自行管理方案。
业主大会、业主委员会应当依法实施管理和经营，承担安全生产、消防安全、经营管理等相关责任，接受乡镇人民政府、街道办事处和相关行政管理部门的指导和监督。
业主自行管理物业服务区域的具体办法，由市物业行政主管部门制定公布。
期限余量 · 「自业主大会决定自行管理之日起三十日内」
-/
def left_ff8081817bdd7fb7017be2cf84613831 := remaining .day 30
theorem rule_ff8081817bdd7fb7017be2cf84613831 (used : Nat) :
    (∃ r : Int, left_ff8081817bdd7fb7017be2cf84613831 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817bdd7fb7017be2cf84613831 .day 29, left_ff8081817bdd7fb7017be2cf84613831 .day 30, left_ff8081817bdd7fb7017be2cf84613831 .day 31, left_ff8081817bdd7fb7017be2cf84613831 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文
第十七条　违反本条例规定，畜禽养殖场、养殖小区用未经无害化处理的餐厨垃圾饲喂畜禽的，由环境卫生主管部门责令改正，没收违法所得，处十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff808181857bca5e0185852b664116a5 := inBand 10000000 100000000
theorem rule_ff808181857bca5e0185852b664116a5 (fen : Nat) :
    fine_ff808181857bca5e0185852b664116a5 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181857bca5e0185852b664116a5 9999999, fine_ff808181857bca5e0185852b664116a5 10000000, fine_ff808181857bca5e0185852b664116a5 100000000, fine_ff808181857bca5e0185852b664116a5 100000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
