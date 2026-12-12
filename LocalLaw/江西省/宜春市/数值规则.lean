import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第二十条　开发建设单位应当在房屋销售前制定临时管理规约。临时管理规约由开发建设单位在售房时向买受人明示并经买受人书面确认。
开发建设单位制定的临时管理规约，不得损害买受人的合法权益。
开发建设单位应当自制定临时管理规约之日起十日内，向市、县（市、区）人民政府住房和城乡建设主管部门备案，市、县（市、区）人民政府住房和城乡建设主管部门应当在七日内将备案情况抄送物业所在地的街道办事处、乡镇人民政府。
期限余量 · 「自制定临时管理规约之日起十日内」
-/
def left_ff8081819ff54a6401a08a9b10cb3cdb := remaining .day 10
theorem rule_ff8081819ff54a6401a08a9b10cb3cdb (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a08a9b10cb3cdb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff54a6401a08a9b10cb3cdb .day 9, left_ff8081819ff54a6401a08a9b10cb3cdb .day 10, left_ff8081819ff54a6401a08a9b10cb3cdb .day 11, left_ff8081819ff54a6401a08a9b10cb3cdb .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文
第二十一条　违反本条例规定，在四方井水库饮用水水源保护区内使用农药的，由市人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款；农药使用者为个人的，处一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808181927f0e7b019556d0c3c7394f := inBand 5000000 10000000
theorem rule_ff808181927f0e7b019556d0c3c7394f (fen : Nat) :
    fine_ff808181927f0e7b019556d0c3c7394f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b019556d0c3c7394f 4999999, fine_ff808181927f0e7b019556d0c3c7394f 5000000, fine_ff808181927f0e7b019556d0c3c7394f 10000000, fine_ff808181927f0e7b019556d0c3c7394f 10000001) =
    (false, true, true, false) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第三十五条　违反本条例第十四条第二款规定的，由城市市容和环境卫生主管部门责令限期改正；逾期未改正的，依法拆除，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818c24e05b018ced671aa37586 := inBand 100000 1000000
theorem rule_ff8081818c24e05b018ced671aa37586 (fen : Nat) :
    fine_ff8081818c24e05b018ced671aa37586 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818c24e05b018ced671aa37586 99999, fine_ff8081818c24e05b018ced671aa37586 100000, fine_ff8081818c24e05b018ced671aa37586 1000000, fine_ff8081818c24e05b018ced671aa37586 1000001) =
    (false, true, true, false) := by decide

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文
第三十五条　违反本条例第十条第四项规定，携带犬只出户不使用牵引带等安全措施的，由公安机关处警告；警告后不改正的，或者放任犬只恐吓他人的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081817b149d62017b2e0979252c7c := inBand 20000 50000
theorem rule_ff8081817b149d62017b2e0979252c7c (fen : Nat) :
    fine_ff8081817b149d62017b2e0979252c7c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081817b149d62017b2e0979252c7c 19999, fine_ff8081817b149d62017b2e0979252c7c 20000, fine_ff8081817b149d62017b2e0979252c7c 50000, fine_ff8081817b149d62017b2e0979252c7c 50001) =
    (false, true, true, false) := by decide

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文
第三十条　拒不执行审批机关作出的取水量限制决定，或者未经批准擅自转让取水权的，由明月山管委会水行政主管部门责令停止违法行为，限期改正，处二万元以上十万元以下罚款；逾期拒不改正或者情节严重的，吊销取水许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_2c90e5ba64fa820601657a0ba44109a9 := inBand 2000000 10000000
theorem rule_2c90e5ba64fa820601657a0ba44109a9 (fen : Nat) :
    fine_2c90e5ba64fa820601657a0ba44109a9 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_2c90e5ba64fa820601657a0ba44109a9 1999999, fine_2c90e5ba64fa820601657a0ba44109a9 2000000, fine_2c90e5ba64fa820601657a0ba44109a9 10000000, fine_2c90e5ba64fa820601657a0ba44109a9 10000001) =
    (false, true, true, false) := by decide

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文
第四十三条　生活垃圾分类投放管理责任人违反本条例第二十五条规定的，由城市管理主管部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081818c24df58018ce868e9143ff9 := inBand 100000 500000
theorem rule_ff8081818c24df58018ce868e9143ff9 (fen : Nat) :
    fine_ff8081818c24df58018ce868e9143ff9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818c24df58018ce868e9143ff9 99999, fine_ff8081818c24df58018ce868e9143ff9 100000, fine_ff8081818c24df58018ce868e9143ff9 500000, fine_ff8081818c24df58018ce868e9143ff9 500001) =
    (false, true, true, false) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文
第四十一条　市人民代表大会及其常务委员会通过的法规，由市人民代表大会常务委员会自通过之日起三十日内向省人民代表大会常务委员会提出报请批准的报告和法规文本，并附送有关说明及参阅资料。
期限余量 · 「自通过之日起三十日内」
-/
def left_2c90e5b96214c50101630b6a558f28b7 := remaining .day 30
theorem rule_2c90e5b96214c50101630b6a558f28b7 (used : Nat) :
    (∃ r : Int, left_2c90e5b96214c50101630b6a558f28b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96214c50101630b6a558f28b7 .day 29, left_2c90e5b96214c50101630b6a558f28b7 .day 30, left_2c90e5b96214c50101630b6a558f28b7 .day 31, left_2c90e5b96214c50101630b6a558f28b7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文
第三十八条　违反本条例第十一条第二款规定，旅游者擅自进入非开放区、封闭轮休区或者临时性关闭的景区的，由宜春明月山管委会责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081817d4c44fc017d4fd3c9a7076c := inBand 20000 200000
theorem rule_ff8081817d4c44fc017d4fd3c9a7076c (fen : Nat) :
    fine_ff8081817d4c44fc017d4fd3c9a7076c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081817d4c44fc017d4fd3c9a7076c 19999, fine_ff8081817d4c44fc017d4fd3c9a7076c 20000, fine_ff8081817d4c44fc017d4fd3c9a7076c 200000, fine_ff8081817d4c44fc017d4fd3c9a7076c 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
