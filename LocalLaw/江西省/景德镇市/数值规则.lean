import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文
第十二条　地下管线工程开工前，建设单位应当按照建设工程规划许可证的要求，进行建设工程放线，并提出验线书面申请。县级以上人民政府自然资源和规划主管部门应当自接到书面申请之日起三个工作日内，到现场进行验线。经验线合格的，出具验线单。
期限余量 · 「自然资源和规划主管部门应当自接到书面申请之日起三个工作日内」
-/
def left_ff8081817f3b9178017f404f37066644 := remaining .workday 3
theorem rule_ff8081817f3b9178017f404f37066644 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f404f37066644 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081817f3b9178017f404f37066644 .workday 2, left_ff8081817f3b9178017f404f37066644 .workday 3, left_ff8081817f3b9178017f404f37066644 .workday 4, left_ff8081817f3b9178017f404f37066644 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文
第四十八条　违反本条例第十五条规定的，由县级以上人民政府指定的部门责令限期改正，拒不改正的，处二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff808181915044450191791a9c0267d6 := inBand 2000 5000
theorem rule_ff808181915044450191791a9c0267d6 (fen : Nat) :
    fine_ff808181915044450191791a9c0267d6 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff808181915044450191791a9c0267d6 1999, fine_ff808181915044450191791a9c0267d6 2000, fine_ff808181915044450191791a9c0267d6 5000, fine_ff808181915044450191791a9c0267d6 5001) =
    (false, true, true, false) := by decide

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文
第三十四条　违反本条例第二十五条规定，在御窑厂遗址保护范围内擅自进行与遗址保护无关的建设工程或者爆破、钻探、挖掘等作业的，由市人民政府文物行政部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_2c90e5b96214c50101631e6e26e42a42 := inBand 5000000 50000000
theorem rule_2c90e5b96214c50101631e6e26e42a42 (fen : Nat) :
    fine_2c90e5b96214c50101631e6e26e42a42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_2c90e5b96214c50101631e6e26e42a42 4999999, fine_2c90e5b96214c50101631e6e26e42a42 5000000, fine_2c90e5b96214c50101631e6e26e42a42 50000000, fine_2c90e5b96214c50101631e6e26e42a42 50000001) =
    (false, true, true, false) := by decide

/- 《景德镇市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295
原文
第十一条　违反本条例规定，在禁止燃放烟花爆竹的区域、地点燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8080816e885374016e8b8e3e850295 := inBand 10000 50000
theorem rule_ff8080816e885374016e8b8e3e850295 (fen : Nat) :
    fine_ff8080816e885374016e8b8e3e850295 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8080816e885374016e8b8e3e850295 9999, fine_ff8080816e885374016e8b8e3e850295 10000, fine_ff8080816e885374016e8b8e3e850295 50000, fine_ff8080816e885374016e8b8e3e850295 50001) =
    (false, true, true, false) := by decide

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文
第三十九条　市人民代表大会及其常务委员会通过的法规，由市人民代表大会常务委员会自通过之日起三十日内向省人民代表大会常务委员会提出报请批准的报告和法规文本，并且附送有关说明及参阅资料。
期限余量 · 「自通过之日起三十日内」
-/
def left_4028abcc6127779301612813a9f6543e := remaining .day 30
theorem rule_4028abcc6127779301612813a9f6543e (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612813a9f6543e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612813a9f6543e .day 29, left_4028abcc6127779301612813a9f6543e .day 30, left_4028abcc6127779301612813a9f6543e .day 31, left_4028abcc6127779301612813a9f6543e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文
第五十条　在瑶里古镇内商业经营活动中使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客的，由浮梁县人民政府公安机关责令限期改正，可以并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_2c90e5b96c128b4c016df7c011584e99 := inBand 20000 50000
theorem rule_2c90e5b96c128b4c016df7c011584e99 (fen : Nat) :
    fine_2c90e5b96c128b4c016df7c011584e99 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_2c90e5b96c128b4c016df7c011584e99 19999, fine_2c90e5b96c128b4c016df7c011584e99 20000, fine_2c90e5b96c128b4c016df7c011584e99 50000, fine_2c90e5b96c128b4c016df7c011584e99 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
