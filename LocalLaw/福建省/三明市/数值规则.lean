import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文
第二十三条　违反本条例第十条第一款规定，擅自在万寿岩遗址保护范围内进行工程建设或者爆破、钻探、挖掘等作业的，由文物行政主管部门责令立即停止违法行为，并限期恢复原状；造成严重后果的，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_4028abcc6127779301612820be686263 := inBand 10000000 50000000
theorem rule_4028abcc6127779301612820be686263 (fen : Nat) :
    fine_4028abcc6127779301612820be686263 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_4028abcc6127779301612820be686263 9999999, fine_4028abcc6127779301612820be686263 10000000, fine_4028abcc6127779301612820be686263 50000000, fine_4028abcc6127779301612820be686263 50000001) =
    (false, true, true, false) := by decide

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文
第二十八条　违反本条例第十二条规定，擅自移动、损坏山体界桩和其他保护标识的，由自然资源主管部门责令限期恢复原状，给予警告；逾期未恢复的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181a1440cda01a1857c6f403375 := inBand 50000 200000
theorem rule_ff808181a1440cda01a1857c6f403375 (fen : Nat) :
    fine_ff808181a1440cda01a1857c6f403375 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181a1440cda01a1857c6f403375 49999, fine_ff808181a1440cda01a1857c6f403375 50000, fine_ff808181a1440cda01a1857c6f403375 200000, fine_ff808181a1440cda01a1857c6f403375 200001) =
    (false, true, true, false) := by decide

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文
第三十七条　有下列行为之一的，由生态环境主管部门按照以下规定处罚：
（一）违反本条例第十七条第一款第二项规定，从事网箱养殖、投饵类水产养殖的，责令停止违法行为，处二万元以上十万元以下罚款；
（二）违反本条例第十七条第一款第四项规定，个人放养畜禽的，责令停止违法行为，可以处二百元以上五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181a1440cda01a185786c693324 := inBand 2000000 10000000
theorem rule_ff808181a1440cda01a185786c693324 (fen : Nat) :
    fine_ff808181a1440cda01a185786c693324 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181a1440cda01a185786c693324 1999999, fine_ff808181a1440cda01a185786c693324 2000000, fine_ff808181a1440cda01a185786c693324 10000000, fine_ff808181a1440cda01a185786c693324 10000001) =
    (false, true, true, false) := by decide

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文
第二十九条　违反本条例第九条第五项规定，在禁止吸烟的公共场所吸烟的，由卫生健康主管部门或者市人民政府确定的主管部门责令改正，处五十元罚款。
前款规定的公共场所的经营管理单位未设置明显的禁烟标志，或者对违反规定的吸烟行为不予劝阻、制止的，由卫生健康主管部门或者市人民政府确定的主管部门责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff808181a1440cda01a1857b89423352 := inBand 20000 100000
theorem rule_ff808181a1440cda01a1857b89423352 (fen : Nat) :
    fine_ff808181a1440cda01a1857b89423352 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181a1440cda01a1857b89423352 19999, fine_ff808181a1440cda01a1857b89423352 20000, fine_ff808181a1440cda01a1857b89423352 100000, fine_ff808181a1440cda01a1857b89423352 100001) =
    (false, true, true, false) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文
第十四条　禁止伪造、变造或者买卖养犬登记证、犬牌、犬只电子标识，禁止买卖或者使用伪造、变造的养犬登记证、犬牌、犬只电子标识。
养犬登记证、犬牌、犬只电子标识损毁或者遗失的，养犬人应当自损毁或者遗失之日起十日内向原登记机关申请补发、补植。
期限余量 · 「自损毁或者遗失之日起十日内」
-/
def left_ff8081818793dad60187bcc2a83211b5 := remaining .day 10
theorem rule_ff8081818793dad60187bcc2a83211b5 (used : Nat) :
    (∃ r : Int, left_ff8081818793dad60187bcc2a83211b5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818793dad60187bcc2a83211b5 .day 9, left_ff8081818793dad60187bcc2a83211b5 .day 10, left_ff8081818793dad60187bcc2a83211b5 .day 11, left_ff8081818793dad60187bcc2a83211b5 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文
第三十五条　违反本条例第二十三条规定之一的，由城市管理部门责令停止损害行为，并处一百元以上五百元以下罚款；造成损失的，应当负赔偿责任。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181a144173201a1857980996c0f := inBand 10000 50000
theorem rule_ff808181a144173201a1857980996c0f (fen : Nat) :
    fine_ff808181a144173201a1857980996c0f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181a144173201a1857980996c0f 9999, fine_ff808181a144173201a1857980996c0f 10000, fine_ff808181a144173201a1857980996c0f 50000, fine_ff808181a144173201a1857980996c0f 50001) =
    (false, true, true, false) := by decide

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文
第四十三条　违反本条例环境卫生管理规定的，按照下列规定予以处罚：
（一）违反本条例第二十九条第（一）项规定的，责令清理；拒不清理的，处五十元以上二百元以下罚款；
（二）违反本条例第二十九条第（二）项规定的，责令清理，处一百元以上五百元以下罚款；
（三）违反本条例第三十七条第一款规定的，责令改正，处五百元以上二千元以下罚款；
（四）违反本条例第三十三条规定的，责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181a1440cda01a18576fc1732fc := inBand 5000 20000
theorem rule_ff808181a1440cda01a18576fc1732fc (fen : Nat) :
    fine_ff808181a1440cda01a18576fc1732fc fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181a1440cda01a18576fc1732fc 4999, fine_ff808181a1440cda01a18576fc1732fc 5000, fine_ff808181a1440cda01a18576fc1732fc 20000, fine_ff808181a1440cda01a18576fc1732fc 20001) =
    (false, true, true, false) := by decide

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文
第三十条　违反本条例第十八条规定的，由城市管理主管部门责令绿化养护作业单位改正；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181a144173201a1857aa70a6c24 := inBand 500000 2000000
theorem rule_ff808181a144173201a1857aa70a6c24 (fen : Nat) :
    fine_ff808181a144173201a1857aa70a6c24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181a144173201a1857aa70a6c24 499999, fine_ff808181a144173201a1857aa70a6c24 500000, fine_ff808181a144173201a1857aa70a6c24 2000000, fine_ff808181a144173201a1857aa70a6c24 2000001) =
    (false, true, true, false) := by decide

/- 《三明市杂交水稻种子生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
原文
第十三条　违反本规定规定的行为，法律法规已有法律责任规定的，从其规定。有下列行为之一的，由农业农村部门予以处罚：
（一）违反本规定第七条第一款规定的，责令限期改正、没收违法所得；逾期未改正的，处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
（二）违反本规定第七条第二款规定的，没收抢购套购的种子和违法所得，并处抢购套购的种子货值一倍以内罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081818c24e05b018c67d89260467e := inBand 2000000 10000000
theorem rule_ff8081818c24e05b018c67d89260467e (fen : Nat) :
    fine_ff8081818c24e05b018c67d89260467e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818c24e05b018c67d89260467e 1999999, fine_ff8081818c24e05b018c67d89260467e 2000000, fine_ff8081818c24e05b018c67d89260467e 10000000, fine_ff8081818c24e05b018c67d89260467e 10000001) =
    (false, true, true, false) := by decide

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文
第四十条　违反本条例第十七条第五项规定，在公共场所和建筑物共有部分内饲养犬只的，由县城市管理主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181971b89730197a068ef637a4e := inBand 100000 500000
theorem rule_ff808181971b89730197a068ef637a4e (fen : Nat) :
    fine_ff808181971b89730197a068ef637a4e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181971b89730197a068ef637a4e 99999, fine_ff808181971b89730197a068ef637a4e 100000, fine_ff808181971b89730197a068ef637a4e 500000, fine_ff808181971b89730197a068ef637a4e 500001) =
    (false, true, true, false) := by decide

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文
第二十六条　海绵城市设施运行维护责任人违反本条例第十九条规定，造成海绵城市设施损坏或者无法发挥正常功能的，由城市管理主管部门或者相关主管部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819014ec3f01902594aeb23e09 := inBand 1000000 5000000
theorem rule_ff8081819014ec3f01902594aeb23e09 (fen : Nat) :
    fine_ff8081819014ec3f01902594aeb23e09 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819014ec3f01902594aeb23e09 999999, fine_ff8081819014ec3f01902594aeb23e09 1000000, fine_ff8081819014ec3f01902594aeb23e09 5000000, fine_ff8081819014ec3f01902594aeb23e09 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
