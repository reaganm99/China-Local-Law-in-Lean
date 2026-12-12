import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文
第二十八条　市人民代表大会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff808181927f12760192d26bd9f20519 := remaining .day 15
theorem rule_ff808181927f12760192d26bd9f20519 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192d26bd9f20519 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f12760192d26bd9f20519 .day 14, left_ff808181927f12760192d26bd9f20519 .day 15, left_ff808181927f12760192d26bd9f20519 .day 16, left_ff808181927f12760192d26bd9f20519 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文
第四十条　违反本条例第二十八条第一款规定，未建设相应的污染防治配套设施，也未委托第三方治理单位对畜禽养殖废弃物进行综合利用和无害化处理，或者建设的污染防治配套设施未正常运行的，由市生态环境部门责令限期改正；逾期未改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff54a6401a04767f18f352a := inBand 500000 2000000
theorem rule_ff8081819ff54a6401a04767f18f352a (fen : Nat) :
    fine_ff8081819ff54a6401a04767f18f352a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a04767f18f352a 499999, fine_ff8081819ff54a6401a04767f18f352a 500000, fine_ff8081819ff54a6401a04767f18f352a 2000000, fine_ff8081819ff54a6401a04767f18f352a 2000001) =
    (false, true, true, false) := by decide

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文
第二十五条　违反本条例第十五条第二款规定，未按照要求报告或者报告严重失实的，由县级以上城市管理主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff541ea01a04767a83f0452 := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a04767a83f0452 (fen : Nat) :
    fine_ff8081819ff541ea01a04767a83f0452 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a04767a83f0452 199999, fine_ff8081819ff541ea01a04767a83f0452 200000, fine_ff8081819ff541ea01a04767a83f0452 1000000, fine_ff8081819ff541ea01a04767a83f0452 1000001) =
    (false, true, true, false) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文
第三十八条　城市新建、改建、扩建的建设项目，应当按照规划要求和建设标准配建停车场。
鼓励单位和个人建设停车场，鼓励有停车条件的单位向社会开放停车场地。
从事停车场经营的，应当自领取营业执照之日起十五日内向城市管理主管部门备案。
城市管理主管部门应当建立公共停车数字化信息平台，向社会公布停车信息。公共停车场经营管理者应当将停车信息纳入城市公共停车信息系统。
期限余量 · 「自领取营业执照之日起十五日内」
-/
def left_ff8081819ff54ab801a0476854dc761d := remaining .day 15
theorem rule_ff8081819ff54ab801a0476854dc761d (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0476854dc761d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54ab801a0476854dc761d .day 14, left_ff8081819ff54ab801a0476854dc761d .day 15, left_ff8081819ff54ab801a0476854dc761d .day 16, left_ff8081819ff54ab801a0476854dc761d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文
第二十七条　违反本条例第十二条第三款规定的，由文物主管部门责令改正，予以警告，并可以处一百元以上二百元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
违反本条例第十四条第二项规定的，由文物主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，并可以处一千元以上五千元以下罚款；造成严重后果的，处五千元以上三万元以下罚款。
违反本条例第十四条第三项规定的，由文物主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，并可以处五百元以上三千元以下罚款；造成严重后果的，处三千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181844232f7018497f2b15027cd := inBand 100000 500000
theorem rule_ff808181844232f7018497f2b15027cd (fen : Nat) :
    fine_ff808181844232f7018497f2b15027cd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181844232f7018497f2b15027cd 99999, fine_ff808181844232f7018497f2b15027cd 100000, fine_ff808181844232f7018497f2b15027cd 500000, fine_ff808181844232f7018497f2b15027cd 500001) =
    (false, true, true, false) := by decide

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文
第四十九条　违反本条例第十五条第四项规定，从建筑物中向外抛掷物品，情节较轻的，由公安机关给予警告，并可以处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081817cea66e8017d036c49e65bce := inBand 10000 50000
theorem rule_ff8081817cea66e8017d036c49e65bce (fen : Nat) :
    fine_ff8081817cea66e8017d036c49e65bce fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817cea66e8017d036c49e65bce 9999, fine_ff8081817cea66e8017d036c49e65bce 10000, fine_ff8081817cea66e8017d036c49e65bce 50000, fine_ff8081817cea66e8017d036c49e65bce 50001) =
    (false, true, true, false) := by decide

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文
第二十一条　电梯使用管理单位应当按照国家有关规定予以明确；未明确使用管理单位的，不得投入使用。
加装电梯投入使用前或者投入使用后三十日内，电梯使用管理单位应当向市场监督管理部门申请使用登记，取得使用登记证书。登记标志应当置于电梯的显著位置。
期限余量 · 「三十日内」
-/
def left_ff80818198a7ecd40198ca788c3d4ff6 := remaining .day 30
theorem rule_ff80818198a7ecd40198ca788c3d4ff6 (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198ca788c3d4ff6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7ecd40198ca788c3d4ff6 .day 29, left_ff80818198a7ecd40198ca788c3d4ff6 .day 30, left_ff80818198a7ecd40198ca788c3d4ff6 .day 31, left_ff80818198a7ecd40198ca788c3d4ff6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文
第二十八条　违反本条例第十一条规定，装饰装修人变动建筑主体和承重结构的，由城市管理主管部门责令改正，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081818bd2739d018bfebe28172326 := inBand 5000000 10000000
theorem rule_ff8081818bd2739d018bfebe28172326 (fen : Nat) :
    fine_ff8081818bd2739d018bfebe28172326 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818bd2739d018bfebe28172326 4999999, fine_ff8081818bd2739d018bfebe28172326 5000000, fine_ff8081818bd2739d018bfebe28172326 10000000, fine_ff8081818bd2739d018bfebe28172326 10000001) =
    (false, true, true, false) := by decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文
第六十一条　违反本条例第二十八条第二款规定，排放不符合标准的水产养殖尾水的，由生态环境主管部门责令改正，处十万元以上一百万元以下罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff54ab801a04768d8947626 := inBand 10000000 100000000
theorem rule_ff8081819ff54ab801a04768d8947626 (fen : Nat) :
    fine_ff8081819ff54ab801a04768d8947626 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a04768d8947626 9999999, fine_ff8081819ff54ab801a04768d8947626 10000000, fine_ff8081819ff54ab801a04768d8947626 100000000, fine_ff8081819ff54ab801a04768d8947626 100000001) =
    (false, true, true, false) := by decide

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文
第四十二条　违反本条例第十五条第一款的规定，由长湖管理机构按照下列规定予以处罚：
（一）从事餐饮、住宿经营的，责令停止违法行为，没收违法所得，并处一千元以上五千元以下罚款。
（二）从事摆摊、设点经营的，责令停止违法行为；拒不改正的，没收违法所得，可以并处五百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff541ea01a047689963045d := inBand 100000 500000
theorem rule_ff8081819ff541ea01a047689963045d (fen : Nat) :
    fine_ff8081819ff541ea01a047689963045d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a047689963045d 99999, fine_ff8081819ff541ea01a047689963045d 100000, fine_ff8081819ff541ea01a047689963045d 500000, fine_ff8081819ff541ea01a047689963045d 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
