import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文
第十六条　市、县（区）人民政府环境卫生主管部门按照第十三条第三款的规定责令改正仍拒不改正的，对个人处二十元以上二百元以下罚款，对单位按照相关法律、法规进行处罚。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff808181a144173201a1570360aa4b8a := inBand 2000 20000
theorem rule_ff808181a144173201a1570360aa4b8a (fen : Nat) :
    fine_ff808181a144173201a1570360aa4b8a fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff808181a144173201a1570360aa4b8a 1999, fine_ff808181a144173201a1570360aa4b8a 2000, fine_ff808181a144173201a1570360aa4b8a 20000, fine_ff808181a144173201a1570360aa4b8a 20001) =
    (false, true, true, false) := by decide

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文
第二十一条　违反本规定第二十条第一项至二项规定的，由公安机关交通管理部门责令限期改正；拒不改正的，对单位处五百元以上二千元以下罚款，对个人处五十元以上二百元以下罚款；有违法所得的，同时没收违法所得。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081818c24e05b018ca56c3102049a := inBand 5000 20000
theorem rule_ff8081818c24e05b018ca56c3102049a (fen : Nat) :
    fine_ff8081818c24e05b018ca56c3102049a fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081818c24e05b018ca56c3102049a 4999, fine_ff8081818c24e05b018ca56c3102049a 5000, fine_ff8081818c24e05b018ca56c3102049a 20000, fine_ff8081818c24e05b018ca56c3102049a 20001) =
    (false, true, true, false) := by decide

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文
第十一条　自主管理委员会应当自产生之日起三十日内向所在地的乡镇人民政府备案。
自主管理委员会持备案回执，依据有关规定向所在地公安机关申请刻制自主管理委员会印章。
自主管理委员会应当在选举完成后三日内将成立情况在新村聚居点范围内公告。
期限余量 · 「自主管理委员会应当自产生之日起三十日内」
-/
def left_4028abcc612777930161282e90f271f8 := remaining .day 30
theorem rule_4028abcc612777930161282e90f271f8 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282e90f271f8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282e90f271f8 .day 29, left_4028abcc612777930161282e90f271f8 .day 30, left_4028abcc612777930161282e90f271f8 .day 31, left_4028abcc612777930161282e90f271f8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文
第二十二条　县（区）人民政府相关主管部门、乡（镇）人民政府、街道办事处和乡级河长制办公室未按本条例规定履行职责的，县级河(湖）长可以约谈该单位负责人，也可以提请本级人民政府约谈该单位负责人。
约谈对象应当在五个工作日内向约谈人书面反馈整改落实情况。
期限余量 · 「五个工作日内」
-/
def left_2c90e5b96c128b4c016e01dca9d95393 := remaining .workday 5
theorem rule_2c90e5b96c128b4c016e01dca9d95393 (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016e01dca9d95393 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_2c90e5b96c128b4c016e01dca9d95393 .workday 4, left_2c90e5b96c128b4c016e01dca9d95393 .workday 5, left_2c90e5b96c128b4c016e01dca9d95393 .workday 6, left_2c90e5b96c128b4c016e01dca9d95393 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文
第二十八条　违反本条例规定，侵占、破坏列入蒙顶山茶文化资源保护名录的相关资料、史迹、建筑、实物的，由市、县（区）人民政府文化主管部门依照职权处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；有违法所得的，同时没收违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181927f127601940705f17a35ad := inBand 2000000 10000000
theorem rule_ff808181927f127601940705f17a35ad (fen : Nat) :
    fine_ff808181927f127601940705f17a35ad fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181927f127601940705f17a35ad 1999999, fine_ff808181927f127601940705f17a35ad 2000000, fine_ff808181927f127601940705f17a35ad 10000000, fine_ff808181927f127601940705f17a35ad 10000001) =
    (false, true, true, false) := by decide

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文
第六十条　违反本条例第四十二条第三款规定的，由市、县（区）人民政府生态环境主管部门依据职权责令停止违法行为，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff808181a1440cda01a1570325674324 := inBand 2000000 10000000
theorem rule_ff808181a1440cda01a1570325674324 (fen : Nat) :
    fine_ff808181a1440cda01a1570325674324 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181a1440cda01a1570325674324 1999999, fine_ff808181a1440cda01a1570325674324 2000000, fine_ff808181a1440cda01a1570325674324 10000000, fine_ff808181a1440cda01a1570325674324 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
