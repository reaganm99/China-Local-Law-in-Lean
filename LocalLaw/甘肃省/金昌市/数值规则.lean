import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文
第二十八条　违反本条例第二十六条第六项规定随意在公共区域堆放农家肥、秸秆、木柴等杂物，破坏村容村貌和环境卫生的，由乡（镇）人民政府责令限期改正；逾期拒不改正的，对单位处二百元以上三千元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上三千元以下罚款」
-/
def fine_ff8081819ff54a6401a03d36018b66c8 := inBand 20000 300000
theorem rule_ff8081819ff54a6401a03d36018b66c8 (fen : Nat) :
    fine_ff8081819ff54a6401a03d36018b66c8 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 280000 :=
  offset_iff 20000 300000 fen (by decide)
example : (fine_ff8081819ff54a6401a03d36018b66c8 19999, fine_ff8081819ff54a6401a03d36018b66c8 20000, fine_ff8081819ff54a6401a03d36018b66c8 300000, fine_ff8081819ff54a6401a03d36018b66c8 300001) =
    (false, true, true, false) := by decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文
第四十四条　经市人民代表大会或者常务委员会表决通过的地方性法规、法规修改、废止决定，常务委员会法制工作机构应当在该法规和法规修改、废止决定通过之日起三十日内，将常务委员会报请批准的报告连同该法规文本及其说明和必要的资料一并报省人民代表大会常务委员会。修改的法规，还应当附修改前后的对照文本。
期限余量 · 「三十日内」
-/
def left_ff808181971b89730197a5e46cac13c1 := remaining .day 30
theorem rule_ff808181971b89730197a5e46cac13c1 (used : Nat) :
    (∃ r : Int, left_ff808181971b89730197a5e46cac13c1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b89730197a5e46cac13c1 .day 29, left_ff808181971b89730197a5e46cac13c1 .day 30, left_ff808181971b89730197a5e46cac13c1 .day 31, left_ff808181971b89730197a5e46cac13c1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第十七条　严格管理区内未登记的犬只，自取得《动物免疫证》之日起十五日内，犬只饲养人、管理人应当携带犬只到城市管理部门指定地点办理养犬登记。
期限余量 · 「自取得《动物免疫证》之日起十五日内」
-/
def left_ff808181927f127601932edad6d4682d := remaining .day 15
theorem rule_ff808181927f127601932edad6d4682d (used : Nat) :
    (∃ r : Int, left_ff808181927f127601932edad6d4682d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f127601932edad6d4682d .day 14, left_ff808181927f127601932edad6d4682d .day 15, left_ff808181927f127601932edad6d4682d .day 16, left_ff808181927f127601932edad6d4682d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文
第四十六条　违反本条例第十六条第三款规定的，由县（区）人民政府市容环境卫生行政主管部门责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817fd9834101804eca0b176d2c := inBand 100000 500000
theorem rule_ff8081817fd9834101804eca0b176d2c (fen : Nat) :
    fine_ff8081817fd9834101804eca0b176d2c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817fd9834101804eca0b176d2c 99999, fine_ff8081817fd9834101804eca0b176d2c 100000, fine_ff8081817fd9834101804eca0b176d2c 500000, fine_ff8081817fd9834101804eca0b176d2c 500001) =
    (false, true, true, false) := by decide

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文
第三十五条　违反本条例第十七条第一款规定，将已分类投放的生活垃圾混合收集、运输的，由县（区）人民政府城市市容和环境卫生主管部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081819ff541ea01a03d36ddf54623 := inBand 500000 3000000
theorem rule_ff8081819ff541ea01a03d36ddf54623 (fen : Nat) :
    fine_ff8081819ff541ea01a03d36ddf54623 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff541ea01a03d36ddf54623 499999, fine_ff8081819ff541ea01a03d36ddf54623 500000, fine_ff8081819ff541ea01a03d36ddf54623 3000000, fine_ff8081819ff541ea01a03d36ddf54623 3000001) =
    (false, true, true, false) := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第四十八条　违反本条例第三十七条、第三十八条规定的，由市政公用设施行政主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处10万元以上30万元以下罚款。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def fine_ff80808171e9e1810171ed2a126b04cf := inBand 10000000 30000000
theorem rule_ff80808171e9e1810171ed2a126b04cf (fen : Nat) :
    fine_ff80808171e9e1810171ed2a126b04cf fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff80808171e9e1810171ed2a126b04cf 9999999, fine_ff80808171e9e1810171ed2a126b04cf 10000000, fine_ff80808171e9e1810171ed2a126b04cf 30000000, fine_ff80808171e9e1810171ed2a126b04cf 30000001) =
    (false, true, true, false) := by decide

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文
第三十七条　违反本条例第十条第（一）项规定的，由卫生健康委员会或者公安机关责令改正，并处一百元以上二百元以下罚款。
违反本条例第十条第（二）（三）（四）（七）项规定的，由城市管理部门责令改正，处一百元以上一千元以下罚款。
违反本条例第十条第（九）项规定的，由城市管理部门责令改正；拒不改正的，可以并处警告、五十元以上二百元以下罚款。
违反本条例第十条第（五）项规定的，由相应行政主管部门责令改正，可以并处五百元以上二千元以下罚款。
违反本条例第十条第（六）项规定的，由城市管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。
违反本条例第十条第（十）项规定的，由相应行政主管部门依照有关法律法规予以处罚。
违反本条例第十条第（十一）项规定的，由城市管理部门责令停止建设，限期拆除；拒不拆除的，由县（区）人民政府依法强制拆除，费用由违法行为人承担，并处二千元以上二万元以下罚款。
违反本条例第十条第（十二）项规定的，由公安部门责令停止燃放，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081819ff54a6401a03d34ce3566b8 := inBand 10000 100000
theorem rule_ff8081819ff54a6401a03d34ce3566b8 (fen : Nat) :
    fine_ff8081819ff54a6401a03d34ce3566b8 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a03d34ce3566b8 9999, fine_ff8081819ff54a6401a03d34ce3566b8 10000, fine_ff8081819ff54a6401a03d34ce3566b8 100000, fine_ff8081819ff54a6401a03d34ce3566b8 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
