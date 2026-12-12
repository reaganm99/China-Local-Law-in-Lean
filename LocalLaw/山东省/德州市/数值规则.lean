import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文
第三十八条　违反本条例第十一条第二款第一项至第四项规定行为之一的，由市、县（市、区）人民政府林业、城市绿化主管部门责令停止违法行为、采取补救措施，没收违法所得，并处1万元以上10万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处5万元以上20万元以下的罚款。
违反本条例第十一条第二款第五项至第七项规定行为之一的，由市、县（市、区）人民政府林业、城市绿化主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处1万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处1万元以上10万元以下的罚款。
违反本条例规定，损害古枣树及其生长环境，造成古枣树死亡的，依照《古树名木保护条例》有关规定予以处罚。
罚款区间 · 「5万元以上20万元以下的罚款」
-/
def fine_ff80818199e72aa4019a1049ffb82f00 := inBand 5000000 20000000
theorem rule_ff80818199e72aa4019a1049ffb82f00 (fen : Nat) :
    fine_ff80818199e72aa4019a1049ffb82f00 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff80818199e72aa4019a1049ffb82f00 4999999, fine_ff80818199e72aa4019a1049ffb82f00 5000000, fine_ff80818199e72aa4019a1049ffb82f00 20000000, fine_ff80818199e72aa4019a1049ffb82f00 20000001) =
    (false, true, true, false) := by decide

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文
第五十六条　违反本条例规定，供热企业未按规定进行充水试压或者预供热的，由供热主管部门责令限期改正，逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081818b6b80c1018b6f40118d0c5c := inBand 500000 1000000
theorem rule_ff8081818b6b80c1018b6f40118d0c5c (fen : Nat) :
    fine_ff8081818b6b80c1018b6f40118d0c5c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081818b6b80c1018b6f40118d0c5c 499999, fine_ff8081818b6b80c1018b6f40118d0c5c 500000, fine_ff8081818b6b80c1018b6f40118d0c5c 1000000, fine_ff8081818b6b80c1018b6f40118d0c5c 1000001) =
    (false, true, true, false) := by decide

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文
第十六条　全民健身场地设施应当符合国家体育设施建设标准、有关质量标准、安全标准等，符合无障碍环境建设要求，并充分考虑未成年人、老年人和残疾人的特殊需求。
公共体育场地设施的管理单位应当自竣工验收合格之日起三十日内，将该场地设施的名称、地址、服务项目、收费标准等内容报所在地县（市、区）体育主管部门备案。
期限余量 · 「自竣工验收合格之日起三十日内」
-/
def left_ff808181927f0e7b0193f788ab625d6e := remaining .day 30
theorem rule_ff808181927f0e7b0193f788ab625d6e (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193f788ab625d6e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0193f788ab625d6e .day 29, left_ff808181927f0e7b0193f788ab625d6e .day 30, left_ff808181927f0e7b0193f788ab625d6e .day 31, left_ff808181927f0e7b0193f788ab625d6e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文
第十三条　重点管理区内实行养犬登记制度。申请人应当自取得狂犬病免疫证明之日起十五日内，携带犬只到公安机关指定的地点办理养犬登记。
公安机关应当向社会公布养犬登记办理场所。
期限余量 · 「自取得狂犬病免疫证明之日起十五日内」
-/
def left_ff808081736bb19d01742dc86ccd786f := remaining .day 15
theorem rule_ff808081736bb19d01742dc86ccd786f (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01742dc86ccd786f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081736bb19d01742dc86ccd786f .day 14, left_ff808081736bb19d01742dc86ccd786f .day 15, left_ff808081736bb19d01742dc86ccd786f .day 16, left_ff808081736bb19d01742dc86ccd786f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文
第六十八条　违反本条例规定，擅自改变依法规划建设或者配置的养老服务设施使用性质的，由县级以上人民政府民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上三十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff808181927f0e7b0192bc6ef44127d1 := inBand 5000000 10000000
theorem rule_ff808181927f0e7b0192bc6ef44127d1 (fen : Nat) :
    fine_ff808181927f0e7b0192bc6ef44127d1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b0192bc6ef44127d1 4999999, fine_ff808181927f0e7b0192bc6ef44127d1 5000000, fine_ff808181927f0e7b0192bc6ef44127d1 10000000, fine_ff808181927f0e7b0192bc6ef44127d1 10000001) =
    (false, true, true, false) := by decide

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文
第十七条　违反本条例规定，餐饮服务经营者未主动对消费者进行防止餐饮浪费提示提醒的，由市场监督管理部门责令改正，给予警告。
违反本条例规定，餐饮服务经营者诱导、误导消费者超量点餐造成明显浪费的，由市场监督管理部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。
违反本条例规定，餐饮服务经营者设置最低消费额的，由市场监督管理部门责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808181862eda2a018635169a9b204b := inBand 100000 1000000
theorem rule_ff808181862eda2a018635169a9b204b (fen : Nat) :
    fine_ff808181862eda2a018635169a9b204b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181862eda2a018635169a9b204b 99999, fine_ff808181862eda2a018635169a9b204b 100000, fine_ff808181862eda2a018635169a9b204b 1000000, fine_ff808181862eda2a018635169a9b204b 1000001) =
    (false, true, true, false) := by decide

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文
第四十一条　违反本条例规定，饮用水供水单位供水水质不符合国家规定标准的，由市、县（市、区）人民政府城乡供水主管部门责令改正，可以处二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081818c24e05b018caf4821d62c6d := inBand 2000000 20000000
theorem rule_ff8081818c24e05b018caf4821d62c6d (fen : Nat) :
    fine_ff8081818c24e05b018caf4821d62c6d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081818c24e05b018caf4821d62c6d 1999999, fine_ff8081818c24e05b018caf4821d62c6d 2000000, fine_ff8081818c24e05b018caf4821d62c6d 20000000, fine_ff8081818c24e05b018caf4821d62c6d 20000001) =
    (false, true, true, false) := by decide

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文
第二十五条　违反本条例规定，养护管理责任单位去除树冠的，由城市绿化行政主管部门责令停止侵害，并处每株二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff808181862ee2eb0186351334732052 := inBand 20000 200000
theorem rule_ff808181862ee2eb0186351334732052 (fen : Nat) :
    fine_ff808181862ee2eb0186351334732052 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff808181862ee2eb0186351334732052 19999, fine_ff808181862ee2eb0186351334732052 20000, fine_ff808181862ee2eb0186351334732052 200000, fine_ff808181862ee2eb0186351334732052 200001) =
    (false, true, true, false) := by decide

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文
第二十一条　违反本条例规定，在引黄干渠保护范围内，打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全活动的，水行政主管部门除责令其纠正违法行为、赔偿损失、采取补救措施外，可以并处警告、对个人处三百元以上三千元以下的罚款；对单位处一千元以上一万元以下的罚款；应当给予治安管理处罚的，按照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181869cd6290186a11789705a6a := inBand 100000 1000000
theorem rule_ff808181869cd6290186a11789705a6a (fen : Nat) :
    fine_ff808181869cd6290186a11789705a6a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181869cd6290186a11789705a6a 99999, fine_ff808181869cd6290186a11789705a6a 100000, fine_ff808181869cd6290186a11789705a6a 1000000, fine_ff808181869cd6290186a11789705a6a 1000001) =
    (false, true, true, false) := by decide

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文
第四十一条　违反本条例第二十五条规定的，由生态环境主管部门责令改正；拒不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_2c90e5ba692e7f82016975cd98a15bef := inBand 500000 5000000
theorem rule_2c90e5ba692e7f82016975cd98a15bef (fen : Nat) :
    fine_2c90e5ba692e7f82016975cd98a15bef fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_2c90e5ba692e7f82016975cd98a15bef 499999, fine_2c90e5ba692e7f82016975cd98a15bef 500000, fine_2c90e5ba692e7f82016975cd98a15bef 5000000, fine_2c90e5ba692e7f82016975cd98a15bef 5000001) =
    (false, true, true, false) := by decide

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文
第三十九条　违反本条例规定，擅自改变不可移动文物建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰；损毁、擅自改建、添建或者拆除与不可移动文物相关的建筑物以及其他设施，明显改变文物原状，未造成严重后果的，由文物行政部门责令改正，处五千元以上五万元以下罚款；造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_2c90e5b9681cdbbd01686003a03612ff := inBand 5000000 50000000
theorem rule_2c90e5b9681cdbbd01686003a03612ff (fen : Nat) :
    fine_2c90e5b9681cdbbd01686003a03612ff fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_2c90e5b9681cdbbd01686003a03612ff 4999999, fine_2c90e5b9681cdbbd01686003a03612ff 5000000, fine_2c90e5b9681cdbbd01686003a03612ff 50000000, fine_2c90e5b9681cdbbd01686003a03612ff 50000001) =
    (false, true, true, false) := by decide

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文
第二十一条　违反本条例第十四条规定，酒店、宾馆或者从事庆典、婚庆、殡仪服务的单位和个人提供燃放烟花爆竹相关服务的，由公安机关责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80808175265dd40175787aafa0460d := inBand 100000 500000
theorem rule_ff80808175265dd40175787aafa0460d (fen : Nat) :
    fine_ff80808175265dd40175787aafa0460d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80808175265dd40175787aafa0460d 99999, fine_ff80808175265dd40175787aafa0460d 100000, fine_ff80808175265dd40175787aafa0460d 500000, fine_ff80808175265dd40175787aafa0460d 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
