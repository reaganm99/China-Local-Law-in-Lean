import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文
第四十二条　违反本条例第三十四条第一项、第二项规定，在道路外擅自设置、撤除公共停车场或者停车泊位，或者擅自设置地桩、地锁、锥筒、围栏立柱等障碍物占用公共停车泊位的，由城市管理主管部门责令改正，可以处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081818b288414018b41f101967e3b := inBand 50000 100000
theorem rule_ff8081818b288414018b41f101967e3b (fen : Nat) :
    fine_ff8081818b288414018b41f101967e3b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081818b288414018b41f101967e3b 49999, fine_ff8081818b288414018b41f101967e3b 50000, fine_ff8081818b288414018b41f101967e3b 100000, fine_ff8081818b288414018b41f101967e3b 100001) =
    (false, true, true, false) := by decide

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文
第五十三条　违反本条例第三十三条第三款规定，在再生资源市场或者废旧物品回收网点收储场所外堆放废旧物品或者其他废弃物的，责令改正，拒不改正的，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181a1440cda01a15dab723c7812 := inBand 50000 200000
theorem rule_ff808181a1440cda01a15dab723c7812 (fen : Nat) :
    fine_ff808181a1440cda01a15dab723c7812 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181a1440cda01a15dab723c7812 49999, fine_ff808181a1440cda01a15dab723c7812 50000, fine_ff808181a1440cda01a15dab723c7812 200000, fine_ff808181a1440cda01a15dab723c7812 200001) =
    (false, true, true, false) := by decide

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文
第四十五条　违反本条例第十七条第三项至第八项规定行为之一的，责令改正，拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_2c90e5b96c128b4c016e00a17b7c527e := inBand 5000 20000
theorem rule_2c90e5b96c128b4c016e00a17b7c527e (fen : Nat) :
    fine_2c90e5b96c128b4c016e00a17b7c527e fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5b96c128b4c016e00a17b7c527e 4999, fine_2c90e5b96c128b4c016e00a17b7c527e 5000, fine_2c90e5b96c128b4c016e00a17b7c527e 20000, fine_2c90e5b96c128b4c016e00a17b7c527e 20001) =
    (false, true, true, false) := by decide

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文
第四十条　村民建造住宅应当经村民委员会同意，持户籍证明、宅基地使用证明和住宅建设图件等材料，向乡镇人民政府申请办理乡村建设规划许可证。申请符合村庄规划的，乡镇人民政府自受理申请之日起十日内核发乡村建设规划许可证；不符合村庄规划的，不予核发，书面告知申请人并说明理由。
乡镇人民政府对村民建造住宅进行定位放线。
县级人民政府自然资源部门可以委托乡镇人民政府对村民建造住宅验线。
县级人民政府自然资源部门或者乡镇人民政府收到村民验线申请后五日内验线并出具验线确认手续。
期限余量 · 「自受理申请之日起十日内」
-/
def left_ff808081752b7d430176658024227a0e := remaining .day 10
theorem rule_ff808081752b7d430176658024227a0e (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176658024227a0e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081752b7d430176658024227a0e .day 9, left_ff808081752b7d430176658024227a0e .day 10, left_ff808081752b7d430176658024227a0e .day 11, left_ff808081752b7d430176658024227a0e .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文
第三十七条　违反本条例，有下列行为之一的，由县级人民政府文化行政主管部门责令整改，给予警告，并处五十元以上二百元以下罚款：
（一）在红色文化遗址及其附属设施上刻画、涂抹或者张贴广告的；
（二）污损、损坏或者擅自移动、拆除保护标志的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_4028abcc612777930161282c93516fb1 := inBand 5000 20000
theorem rule_4028abcc612777930161282c93516fb1 (fen : Nat) :
    fine_4028abcc612777930161282c93516fb1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc612777930161282c93516fb1 4999, fine_4028abcc612777930161282c93516fb1 5000, fine_4028abcc612777930161282c93516fb1 20000, fine_4028abcc612777930161282c93516fb1 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
