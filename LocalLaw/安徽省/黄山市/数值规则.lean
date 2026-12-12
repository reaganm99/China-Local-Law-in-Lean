import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文
第三十八条　违反本条例第二十七条第（一）项规定的，由歙县城管执法机构责令停止违法行为，恢复原状，可以并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_4028abcc61277793016127d9196117fb := inBand 50000 200000
theorem rule_4028abcc61277793016127d9196117fb (fen : Nat) :
    fine_4028abcc61277793016127d9196117fb fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc61277793016127d9196117fb 49999, fine_4028abcc61277793016127d9196117fb 50000, fine_4028abcc61277793016127d9196117fb 200000, fine_4028abcc61277793016127d9196117fb 200001) =
    (false, true, true, false) := by decide

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文
第二十六条　法规经市人民代表大会或者常务委员会通过后，常务委员会法制工作委员会应当在通过后十五日内按照规定报请省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_4028abcc612777930161282a34026d18 := remaining .day 15
theorem rule_4028abcc612777930161282a34026d18 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282a34026d18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161282a34026d18 .day 14, left_4028abcc612777930161282a34026d18 .day 15, left_4028abcc612777930161282a34026d18 .day 16, left_4028abcc612777930161282a34026d18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文
第十三条　实行登记、交易、缴税以及水、电、气过户等事项“一网通办”。不动产登记机构应当推进全业务类型“互联网+不动产登记”，对申请材料符合法定要求的常见登记类型，应当在一个工作日内办结。
不动产登记主管部门应当确定具体常见登记类型，并向社会公布。
期限余量 · 「一个工作日内」
-/
def left_ff8081818b6b80c1018b849b30484182 := remaining .workday 1
theorem rule_ff8081818b6b80c1018b849b30484182 (used : Nat) :
    (∃ r : Int, left_ff8081818b6b80c1018b849b30484182 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081818b6b80c1018b849b30484182 .workday 0, left_ff8081818b6b80c1018b849b30484182 .workday 1, left_ff8081818b6b80c1018b849b30484182 .workday 2, left_ff8081818b6b80c1018b849b30484182 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文
第二十五条　收容的犬只自被收容之日起十五个工作日内无人领养的，由犬只收容场所按照有关规定处理。
期限余量 · 「自被收容之日起十五个工作日内」
-/
def left_ff808181844230ec01844fcc8d1432c1 := remaining .workday 15
theorem rule_ff808181844230ec01844fcc8d1432c1 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec01844fcc8d1432c1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181844230ec01844fcc8d1432c1 .workday 14, left_ff808181844230ec01844fcc8d1432c1 .workday 15, left_ff808181844230ec01844fcc8d1432c1 .workday 16, left_ff808181844230ec01844fcc8d1432c1 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文
第二十二条　违反本条例第十五条规定的，由市、县（区）人民政府农业行政主管部门责令改正；拒不改正或者情节严重的，处二千元以上二万元以下罚款，并由发证机关吊销农药经营许可证。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff541ea01a08a6d07235dbb := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a08a6d07235dbb (fen : Nat) :
    fine_ff8081819ff541ea01a08a6d07235dbb fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08a6d07235dbb 199999, fine_ff8081819ff541ea01a08a6d07235dbb 200000, fine_ff8081819ff541ea01a08a6d07235dbb 2000000, fine_ff8081819ff541ea01a08a6d07235dbb 2000001) =
    (false, true, true, false) := by decide

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文
第二十一条　违反本条例第八条规定的，由管委会责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54ab801a08a6c6c3b5123 := inBand 50000000 100000000
theorem rule_ff8081819ff54ab801a08a6c6c3b5123 (fen : Nat) :
    fine_ff8081819ff54ab801a08a6c6c3b5123 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08a6c6c3b5123 49999999, fine_ff8081819ff54ab801a08a6c6c3b5123 50000000, fine_ff8081819ff54ab801a08a6c6c3b5123 100000000, fine_ff8081819ff54ab801a08a6c6c3b5123 100000001) =
    (false, true, true, false) := by decide

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文
第十一条　公民、法人和其他组织可以向市、县（区）文化和旅游主管部门提出列入代表性项目名录、认定代表性传承人的申请或者建议。
市、县（区）文化和旅游主管部门对收到的申请或者建议应当及时处理，并在二十个工作日内将处理情况回复申请人或者建议人。
期限余量 · 「二十个工作日内」
-/
def left_ff808181844230ec018560e91151727d := remaining .workday 20
theorem rule_ff808181844230ec018560e91151727d (used : Nat) :
    (∃ r : Int, left_ff808181844230ec018560e91151727d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808181844230ec018560e91151727d .workday 19, left_ff808181844230ec018560e91151727d .workday 20, left_ff808181844230ec018560e91151727d .workday 21, left_ff808181844230ec018560e91151727d .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文
第二十二条　违反本条例第八条第二款规定的，由古建筑所在地文物主管部门责令改正；造成严重后果的，处一万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_2c90e5bb613c838d0161462eff8f0031 := inBand 1000000 10000000
theorem rule_2c90e5bb613c838d0161462eff8f0031 (fen : Nat) :
    fine_2c90e5bb613c838d0161462eff8f0031 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5bb613c838d0161462eff8f0031 999999, fine_2c90e5bb613c838d0161462eff8f0031 1000000, fine_2c90e5bb613c838d0161462eff8f0031 10000000, fine_2c90e5bb613c838d0161462eff8f0031 10000001) =
    (false, true, true, false) := by decide

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文
第二十六条　违反本条例第二十条第一款规定，非法出卖、赠送徽州文书档案给外国人或者外国组织的，由市、县（区）档案主管部门给予警告，没收违法所得，对单位处一万元以上十万元以下的罚款，对个人处五百元以上五千元以下的罚款，并可以依法征购。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081817d283644017d2b68ade8046c := inBand 1000000 10000000
theorem rule_ff8081817d283644017d2b68ade8046c (fen : Nat) :
    fine_ff8081817d283644017d2b68ade8046c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817d283644017d2b68ade8046c 999999, fine_ff8081817d283644017d2b68ade8046c 1000000, fine_ff8081817d283644017d2b68ade8046c 10000000, fine_ff8081817d283644017d2b68ade8046c 10000001) =
    (false, true, true, false) := by decide

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文
第三十条　违反本条例第十六条规定，在室内公共场所和其他有禁烟标志的场所吸烟的，由卫生健康行政主管部门责令改正，拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808081752b7d4301761ce0398f47d6 := inBand 5000 20000
theorem rule_ff808081752b7d4301761ce0398f47d6 (fen : Nat) :
    fine_ff808081752b7d4301761ce0398f47d6 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808081752b7d4301761ce0398f47d6 4999, fine_ff808081752b7d4301761ce0398f47d6 5000, fine_ff808081752b7d4301761ce0398f47d6 20000, fine_ff808081752b7d4301761ce0398f47d6 20001) =
    (false, true, true, false) := by decide

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文
第二十条　违反本条例第十四条规定的，由县级以上林业行政主管部门封存、没收、销毁，或者责令停止调运、改变用途，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_2c90e5b96214c5010164cf5968606f91 := inBand 500000 2000000
theorem rule_2c90e5b96214c5010164cf5968606f91 (fen : Nat) :
    fine_2c90e5b96214c5010164cf5968606f91 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_2c90e5b96214c5010164cf5968606f91 499999, fine_2c90e5b96214c5010164cf5968606f91 500000, fine_2c90e5b96214c5010164cf5968606f91 2000000, fine_2c90e5b96214c5010164cf5968606f91 2000001) =
    (false, true, true, false) := by decide

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文
第二十三条　违反本条例第十七条第二款规定的，由管委会责令停止违法行为；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54a6401a08a6cc4bf3a59 := inBand 5000 20000
theorem rule_ff8081819ff54a6401a08a6cc4bf3a59 (fen : Nat) :
    fine_ff8081819ff54a6401a08a6cc4bf3a59 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a08a6cc4bf3a59 4999, fine_ff8081819ff54a6401a08a6cc4bf3a59 5000, fine_ff8081819ff54a6401a08a6cc4bf3a59 20000, fine_ff8081819ff54a6401a08a6cc4bf3a59 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
