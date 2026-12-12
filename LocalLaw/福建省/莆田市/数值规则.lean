import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文
第四十五条　违反本条例第十七条第二款、第三款规定，未设置预处理设施或者未采取水污染防治措施的，由生态环境主管部门或者其派出机构责令限期改正，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a05581c8ac26f1 := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a05581c8ac26f1 (fen : Nat) :
    fine_ff8081819ff54ab801a05581c8ac26f1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05581c8ac26f1 1999999, fine_ff8081819ff54ab801a05581c8ac26f1 2000000, fine_ff8081819ff54ab801a05581c8ac26f1 10000000, fine_ff8081819ff54ab801a05581c8ac26f1 10000001) =
    (false, true, true, false) := by decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文
第四十一条　违反本条例第三十一条第二款规定，侵占、损坏各类环境卫生设施的，责令恢复原状或者赔偿损失，处五百元以上二千元以下罚款。盗窃、损坏各类环境卫生设施，构成违反治安管理行为的，依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff541ea01a05583652f349e := inBand 50000 200000
theorem rule_ff8081819ff541ea01a05583652f349e (fen : Nat) :
    fine_ff8081819ff541ea01a05583652f349e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a05583652f349e 49999, fine_ff8081819ff541ea01a05583652f349e 50000, fine_ff8081819ff541ea01a05583652f349e 200000, fine_ff8081819ff541ea01a05583652f349e 200001) =
    (false, true, true, false) := by decide

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文
第三十条　违反本条例第十九条第二款规定，管护责任单位（人）未履行管理养护责任的，由城市管理主管部门责令限期改正；逾期未改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff54ab801a05588f89e2764 := inBand 200000 1000000
theorem rule_ff8081819ff54ab801a05588f89e2764 (fen : Nat) :
    fine_ff8081819ff54ab801a05588f89e2764 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05588f89e2764 199999, fine_ff8081819ff54ab801a05588f89e2764 200000, fine_ff8081819ff54ab801a05588f89e2764 1000000, fine_ff8081819ff54ab801a05588f89e2764 1000001) =
    (false, true, true, false) := by decide

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文
第二十九条　违反本条例第二十四条第二款规定，从事网箱养殖、围栏养殖、投饵养殖和施肥养殖等水产养殖活动的，由海洋与渔业主管部门责令限期拆除养殖设施；妨碍航运、行洪的，可以处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a05584cde834b7 := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a05584cde834b7 (fen : Nat) :
    fine_ff8081819ff541ea01a05584cde834b7 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05584cde834b7 199999, fine_ff8081819ff541ea01a05584cde834b7 200000, fine_ff8081819ff541ea01a05584cde834b7 1000000, fine_ff8081819ff541ea01a05584cde834b7 1000001) =
    (false, true, true, false) := by decide

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文
第二十九条　违反本条例第十九条第一款规定，生产建设单位对被破坏的山体未进行修复治理的，由自然资源主管部门责令限期修复治理；逾期不修复治理或者未完成修复治理的，处五万元以上二十万元以下的罚款，并由所在地县（区）人民政府代为组织修复治理，修复费用由责任人承担。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0558751c72748 := inBand 5000000 20000000
theorem rule_ff8081819ff54ab801a0558751c72748 (fen : Nat) :
    fine_ff8081819ff54ab801a0558751c72748 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0558751c72748 4999999, fine_ff8081819ff54ab801a0558751c72748 5000000, fine_ff8081819ff54ab801a0558751c72748 20000000, fine_ff8081819ff54ab801a0558751c72748 20000001) =
    (false, true, true, false) := by decide

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文
第四十三条　携犬出户时未采取束犬链牵引、未为大型犬佩戴嘴套的，由公安机关责令改正；拒不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081819ff54ab801a0558686d02745 := inBand 5000 20000
theorem rule_ff8081819ff54ab801a0558686d02745 (fen : Nat) :
    fine_ff8081819ff54ab801a0558686d02745 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a0558686d02745 4999, fine_ff8081819ff54ab801a0558686d02745 5000, fine_ff8081819ff54ab801a0558686d02745 20000, fine_ff8081819ff54ab801a0558686d02745 20001) =
    (false, true, true, false) := by decide

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文
第四十八条　违反本条例第二十九条第二款规定，在流域河道内采砂的，由水行政主管部门责令停止违法行为，没收违法所得，处十万元以上三十万元以下的罚款；情节严重的，并处没收作业设施设备。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a055881f36350f := inBand 10000000 30000000
theorem rule_ff8081819ff541ea01a055881f36350f (fen : Nat) :
    fine_ff8081819ff541ea01a055881f36350f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff8081819ff541ea01a055881f36350f 9999999, fine_ff8081819ff541ea01a055881f36350f 10000000, fine_ff8081819ff541ea01a055881f36350f 30000000, fine_ff8081819ff541ea01a055881f36350f 30000001) =
    (false, true, true, false) := by decide

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文
第二十九条　违反本条例第十三条第二款规定，零星饲养畜禽的，责令限期处理；逾期不处理的，予以没收，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5b96c128b4c016c73d9948907e4 := inBand 10000 50000
theorem rule_2c90e5b96c128b4c016c73d9948907e4 (fen : Nat) :
    fine_2c90e5b96c128b4c016c73d9948907e4 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5b96c128b4c016c73d9948907e4 9999, fine_2c90e5b96c128b4c016c73d9948907e4 10000, fine_2c90e5b96c128b4c016c73d9948907e4 50000, fine_2c90e5b96c128b4c016c73d9948907e4 50001) =
    (false, true, true, false) := by decide

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文
第十九条　违反本条例规定，侵占、破坏莆仙戏相关资料、实物、场所的，依法承担民事责任，并由文化和旅游主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818a1cb546018a21bfbb410f03 := inBand 1000000 5000000
theorem rule_ff8081818a1cb546018a21bfbb410f03 (fen : Nat) :
    fine_ff8081818a1cb546018a21bfbb410f03 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818a1cb546018a21bfbb410f03 999999, fine_ff8081818a1cb546018a21bfbb410f03 1000000, fine_ff8081818a1cb546018a21bfbb410f03 5000000, fine_ff8081818a1cb546018a21bfbb410f03 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
