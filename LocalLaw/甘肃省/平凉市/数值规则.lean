import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文
第二十六条　养犬人的相关信息发生变更的，养犬人应当自变更之日起十五日内，到原登记机关办理变更登记。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff808181842c261c01852d7b4c993111 := remaining .day 15
theorem rule_ff808181842c261c01852d7b4c993111 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01852d7b4c993111 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181842c261c01852d7b4c993111 .day 14, left_ff808181842c261c01852d7b4c993111 .day 15, left_ff808181842c261c01852d7b4c993111 .day 16, left_ff808181842c261c01852d7b4c993111 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文
第三十一条　古树名木死亡的，日常养护责任人应当及时报告县（市、区）古树名木行政主管部门，古树名木行政主管部门应当自接到报告之日起十个工作日内组织专业技术人员进行核实、鉴定，查明原因和责任。确系死亡的，按古树名木等级报相应古树名木行政主管部门注销档案。
死亡的古树名木仍具有重要历史、文化、观赏、科学等价值或者重要纪念意义的，经相应古树名木行政主管部门确认后，由县（市、区）人民政府采取措施消除安全隐患后予以保留，并将处理结果报相应古树名木行政主管部门备案。
期限余量 · 「自接到报告之日起十个工作日内」
-/
def left_ff80818182cee92a0182d305a1230b0c := remaining .workday 10
theorem rule_ff80818182cee92a0182d305a1230b0c (used : Nat) :
    (∃ r : Int, left_ff80818182cee92a0182d305a1230b0c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818182cee92a0182d305a1230b0c .workday 9, left_ff80818182cee92a0182d305a1230b0c .workday 10, left_ff80818182cee92a0182d305a1230b0c .workday 11, left_ff80818182cee92a0182d305a1230b0c .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文
第三十三条　违反本条例第二十条规定，物料堆场未采取扬尘污染防治措施的，由生态环境等主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817b63b895017b7c9526073db6 := inBand 1000000 10000000
theorem rule_ff8081817b63b895017b7c9526073db6 (fen : Nat) :
    fine_ff8081817b63b895017b7c9526073db6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817b63b895017b7c9526073db6 999999, fine_ff8081817b63b895017b7c9526073db6 1000000, fine_ff8081817b63b895017b7c9526073db6 10000000, fine_ff8081817b63b895017b7c9526073db6 10000001) =
    (false, true, true, false) := by decide

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文
第三十条　违反本条例第二十四条第一款规定，由市、县（市、区）人民政府相关主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，逾期未改正的对单位处一万元以上五万元以下罚款，对个人处二百元以上二千元以下罚款；造成严重后果的，对单位处五万元以上十万元以下罚款，对个人处二千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818bd27b26018bd61fa0e41666 := inBand 1000000 5000000
theorem rule_ff8081818bd27b26018bd61fa0e41666 (fen : Nat) :
    fine_ff8081818bd27b26018bd61fa0e41666 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818bd27b26018bd61fa0e41666 999999, fine_ff8081818bd27b26018bd61fa0e41666 1000000, fine_ff8081818bd27b26018bd61fa0e41666 5000000, fine_ff8081818bd27b26018bd61fa0e41666 5000001) =
    (false, true, true, false) := by decide

/- 《平凉市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57
原文
第十五条　违反第八条规定，未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安机关责令停止燃放，对责任单位处以一万元以上五万元以下罚款。
有下列情形之一的，由公安机关责令停止燃放，处以一百元以上五百元以下罚款：
（一）在限制燃放区域以外，违反第九条规定，在禁止区域（场所）或者时间燃放烟花爆竹的；
（二）违反第十三条规定，以不安全文明方式燃放烟花爆竹的。
有下列情形之一的，由城市管理执法部门责令停止燃放，处以一百元以上五百元以下罚款：
（一）在限制燃放区域以内，违反第九条规定，在禁止区域（场所）或者时间燃放烟花爆竹的；
（二）违反第十二条第一款规定，在禁止时段燃放烟花爆竹的。
违反本规定的行为，有关法律、法规已有处罚规定的，从其规定。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5b9681cdbbd0168598177d50e57 := inBand 1000000 5000000
theorem rule_2c90e5b9681cdbbd0168598177d50e57 (fen : Nat) :
    fine_2c90e5b9681cdbbd0168598177d50e57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5b9681cdbbd0168598177d50e57 999999, fine_2c90e5b9681cdbbd0168598177d50e57 1000000, fine_2c90e5b9681cdbbd0168598177d50e57 5000000, fine_2c90e5b9681cdbbd0168598177d50e57 5000001) =
    (false, true, true, false) := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第十五条　业主委员会应当自选举产生之日起三十日内，将业主大会议事规则、管理规约、业主委员会成员基本情况及选举情况等资料，向物业所在地的县（市、区）物业管理行政主管部门备案。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff8081818a1cb546018ad969d2973a25 := remaining .day 30
theorem rule_ff8081818a1cb546018ad969d2973a25 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018ad969d2973a25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a1cb546018ad969d2973a25 .day 29, left_ff8081818a1cb546018ad969d2973a25 .day 30, left_ff8081818a1cb546018ad969d2973a25 .day 31, left_ff8081818a1cb546018ad969d2973a25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第二十九条　违反本条例第十七条第四项规定，畜禽养殖散养户未采取适当的污染防治措施，直接向水体排放畜禽粪便、废水的，由市人民政府生态环境主管部门及其派出机构责令改正，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff808181806420f301806a06e4a12244 := inBand 50000 500000
theorem rule_ff808181806420f301806a06e4a12244 (fen : Nat) :
    fine_ff808181806420f301806a06e4a12244 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181806420f301806a06e4a12244 49999, fine_ff808181806420f301806a06e4a12244 50000, fine_ff808181806420f301806a06e4a12244 500000, fine_ff808181806420f301806a06e4a12244 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
