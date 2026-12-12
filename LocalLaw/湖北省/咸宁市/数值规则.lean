import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文
第四十一条　违反本条例第十八条第二款规定，未将农村生活垃圾分类投放至指定的收集容器，且未交由保洁员、收集单位收集的，由环境卫生主管部门或者有行政处罚权的乡（镇）人民政府、街道办事处责令改正；拒不改正的，对单位处5万元以上50万元以下罚款，对个人处20元以上100元以下罚款。
罚款区间 · 「20元以上100元以下罚款」
-/
def fine_ff8081819ff54a6401a04745dd4931ea := inBand 2000 10000
theorem rule_ff8081819ff54a6401a04745dd4931ea (fen : Nat) :
    fine_ff8081819ff54a6401a04745dd4931ea fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (fine_ff8081819ff54a6401a04745dd4931ea 1999, fine_ff8081819ff54a6401a04745dd4931ea 2000, fine_ff8081819ff54a6401a04745dd4931ea 10000, fine_ff8081819ff54a6401a04745dd4931ea 10001) =
    (false, true, true, false) := by decide

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文
第三十条　违反本条例第十二条第三款规定，擅自处理未经确认死亡并注销档案的古桂花树的，由古桂花树主管部门责令停止违法行为，没收违法所得，每株处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181835fdaaf018363d9d353071c := inBand 200000 1000000
theorem rule_ff808181835fdaaf018363d9d353071c (fen : Nat) :
    fine_ff808181835fdaaf018363d9d353071c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181835fdaaf018363d9d353071c 199999, fine_ff808181835fdaaf018363d9d353071c 200000, fine_ff808181835fdaaf018363d9d353071c 1000000, fine_ff808181835fdaaf018363d9d353071c 1000001) =
    (false, true, true, false) := by decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文
第四十三条　违反本条例规定，在古民居上刻划、涂污的，由县（市、区）城市管理部门责令停止违法行为、限期恢复原状，并处200元以上1000元以下的罚款。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def fine_4028abcc61277793016128178d69581e := inBand 20000 100000
theorem rule_4028abcc61277793016128178d69581e (fen : Nat) :
    fine_4028abcc61277793016128178d69581e fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc61277793016128178d69581e 19999, fine_4028abcc61277793016128178d69581e 20000, fine_4028abcc61277793016128178d69581e 100000, fine_4028abcc61277793016128178d69581e 100001) =
    (false, true, true, false) := by decide

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文
第三十一条　违反本条例规定，采矿权人未及时封、填遗留的探矿井（孔）和报废的开采井，造成安全隐患的，由市、县（市、区）人民政府国土资源行政主管部门依据职权责令限期改正；逾期不改正的，处5万元以上20万元以下罚款。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def fine_4028abcc612777930161281788ff5819 := inBand 5000000 20000000
theorem rule_4028abcc612777930161281788ff5819 (fen : Nat) :
    fine_4028abcc612777930161281788ff5819 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_4028abcc612777930161281788ff5819 4999999, fine_4028abcc612777930161281788ff5819 5000000, fine_4028abcc612777930161281788ff5819 20000000, fine_4028abcc612777930161281788ff5819 20000001) =
    (false, true, true, false) := by decide

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文
第三十一条　违反本条例规定，擅自移动、损毁山体保护界桩和标志牌的，由林业主管部门责令限期恢复原状，处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def fine_2c90e5ba681ce0d4016874c3116915ed := inBand 20000 100000
theorem rule_2c90e5ba681ce0d4016874c3116915ed (fen : Nat) :
    fine_2c90e5ba681ce0d4016874c3116915ed fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_2c90e5ba681ce0d4016874c3116915ed 19999, fine_2c90e5ba681ce0d4016874c3116915ed 20000, fine_2c90e5ba681ce0d4016874c3116915ed 100000, fine_2c90e5ba681ce0d4016874c3116915ed 100001) =
    (false, true, true, false) := by decide

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文
第四十四条　城市管理相关单位查处违法行为时，应当依法实施证据先行登记保存或者扣押财物。对先行登记保存或者扣押的财物应当妥善保管，不得使用、截留、损毁或者擅自处置。
城市管理相关单位对鲜活易腐物品依法实施先行登记保存或者扣押时，应当通知当事人在规定期限内到指定地点接受处理；逾期不接受处理的，可以在登记后依法拍卖、变卖；无法拍卖、变卖的，可以留存证据后销毁。
城市管理相关单位解除先行登记保存或者扣押后，应当通知当事人在规定期限内认领；当事人逾期不认领或者难以查明的，应当在规定期限内发布认领公告，自公告发布之日起六十日内无人认领的，可以依法采取拍卖、变卖等方式处置，所得款项上缴国库。
期限余量 · 「自公告发布之日起六十日内」
-/
def left_ff808181809e22720180a7fcb9574a8f := remaining .day 60
theorem rule_ff808181809e22720180a7fcb9574a8f (used : Nat) :
    (∃ r : Int, left_ff808181809e22720180a7fcb9574a8f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181809e22720180a7fcb9574a8f .day 59, left_ff808181809e22720180a7fcb9574a8f .day 60, left_ff808181809e22720180a7fcb9574a8f .day 61, left_ff808181809e22720180a7fcb9574a8f .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文
第五十二条　违反本条例第二十条第一款规定，在禁止吸烟场所吸烟的，由卫生健康部门或者市人民政府确定的其他部门责令改正，可以处五十元罚款；拒不改正的，处五十元以上二百元以下罚款。
违反本条例第二十条第二款规定，禁止吸烟场所的管理者、经营者未设置醒目的禁止吸烟标识，或者未劝阻、制止吸烟行为的，由卫生健康部门或者市人民政府确定的其他部门责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181809e22720180a7f9f8d449e5 := inBand 5000 20000
theorem rule_ff808181809e22720180a7f9f8d449e5 (fen : Nat) :
    fine_ff808181809e22720180a7f9f8d449e5 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181809e22720180a7f9f8d449e5 4999, fine_ff808181809e22720180a7f9f8d449e5 5000, fine_ff808181809e22720180a7f9f8d449e5 20000, fine_ff808181809e22720180a7f9f8d449e5 20001) =
    (false, true, true, false) := by decide

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文
第三十二条　违反本条例第十三条第三款规定，在淦河流域排放不符合国家和省规定标准的水产养殖尾水的，由生态环境主管部门责令改正，处十万元以上一百万元以下罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff541ea01a047457b240167 := inBand 10000000 100000000
theorem rule_ff8081819ff541ea01a047457b240167 (fen : Nat) :
    fine_ff8081819ff541ea01a047457b240167 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff541ea01a047457b240167 9999999, fine_ff8081819ff541ea01a047457b240167 10000000, fine_ff8081819ff541ea01a047457b240167 100000000, fine_ff8081819ff541ea01a047457b240167 100000001) =
    (false, true, true, false) := by decide

/- 《咸宁市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f0d88727b
原文
第十二条　在禁止燃放烟花爆竹的区域，从事婚庆、宴席、殡仪等服务的经营者，为服务对象提供燃放烟花爆竹服务的，由公安部门没收违法所得，并处500元以上2000元以下罚款，对单位负责人或者直接责任人处500元罚款；对服务对象燃放烟花爆竹行为未及时报告的，由公安部门责令改正，处500元罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_4028abcc612777930161282f0d88727b := inBand 50000 200000
theorem rule_4028abcc612777930161282f0d88727b (fen : Nat) :
    fine_4028abcc612777930161282f0d88727b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc612777930161282f0d88727b 49999, fine_4028abcc612777930161282f0d88727b 50000, fine_4028abcc612777930161282f0d88727b 200000, fine_4028abcc612777930161282f0d88727b 200001) =
    (false, true, true, false) := by decide

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文
第二十二条　违反本条例第十五条第一款规定，擅自采捞、收购、运输西凉湖保护区内有重要生态价值的水生植物的，由西凉湖综合管理执法机构没收实物及违法所得，并处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff8081818c24e05b018cae41deb62444 := inBand 50000 500000
theorem rule_ff8081818c24e05b018cae41deb62444 (fen : Nat) :
    fine_ff8081818c24e05b018cae41deb62444 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818c24e05b018cae41deb62444 49999, fine_ff8081818c24e05b018cae41deb62444 50000, fine_ff8081818c24e05b018cae41deb62444 500000, fine_ff8081818c24e05b018cae41deb62444 500001) =
    (false, true, true, false) := by decide

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文
第五十五条　违反本条例第四十一条第三款规定，在陆水流域开放水域养殖、投放外来物种或者其他非本地物种种质资源的，由农业农村主管部门责令限期捕回，处10万元以下罚款；造成严重后果的，处10万元以上100万元以下罚款；逾期不捕回的，由农业农村主管部门代为捕回或者采取降低负面影响的措施，所需费用由违法者承担。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def fine_ff808181798d3c3b01798da31ceb0036 := inBand 10000000 100000000
theorem rule_ff808181798d3c3b01798da31ceb0036 (fen : Nat) :
    fine_ff808181798d3c3b01798da31ceb0036 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181798d3c3b01798da31ceb0036 9999999, fine_ff808181798d3c3b01798da31ceb0036 10000000, fine_ff808181798d3c3b01798da31ceb0036 100000000, fine_ff808181798d3c3b01798da31ceb0036 100000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
