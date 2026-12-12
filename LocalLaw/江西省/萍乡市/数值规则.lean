import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文
第三十七条　违反本条例第十六条规定的，由市容环境卫生主管部门责令限期改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5ba6a291d8f016b0170b50c14ad := inBand 10000 50000
theorem rule_2c90e5ba6a291d8f016b0170b50c14ad (fen : Nat) :
    fine_2c90e5ba6a291d8f016b0170b50c14ad fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016b0170b50c14ad 9999, fine_2c90e5ba6a291d8f016b0170b50c14ad 10000, fine_2c90e5ba6a291d8f016b0170b50c14ad 50000, fine_2c90e5ba6a291d8f016b0170b50c14ad 50001) =
    (false, true, true, false) := by decide

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文
第二十六条　违反本条例第十五条规定，在山口岩水库内准保护区和二级保护区游泳的，由县级以上人民政府生态环境主管部门责令停止违法行为，可以处五十元以上二百元以下罚款；在一级保护区游泳的，由县级以上人民政府生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181927f09310192e55635136ed0 := inBand 5000 20000
theorem rule_ff808181927f09310192e55635136ed0 (fen : Nat) :
    fine_ff808181927f09310192e55635136ed0 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181927f09310192e55635136ed0 4999, fine_ff808181927f09310192e55635136ed0 5000, fine_ff808181927f09310192e55635136ed0 20000, fine_ff808181927f09310192e55635136ed0 20001) =
    (false, true, true, false) := by decide

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文
第二十八条　违反本条例第十六条的规定，由相关行政管理部门依照下列规定处理：
（一）违反第一项至第三项规定的，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《江西省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规的相关规定予以处罚。
（二）违反第四项规定的，由交通运输主管部门依照《中华人民共和国道路运输条例》《江西省道路运输条例》的相关规定予以处罚。
（三）违反第五项、第六项、第九项、第十二项规定的，由市容环境卫生主管部门依照《萍乡市城市市容和环境卫生管理条例》的相关规定予以处罚。
（四）违反第十项规定，在具有火灾、爆炸危险的场所吸烟的，依照《中华人民共和国消防法》《江西省消防条例》的相关规定予以处罚；在其他禁止吸烟的场所吸烟的，由有关主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808081736ba74201740e9048695480 := inBand 5000 20000
theorem rule_ff808081736ba74201740e9048695480 (fen : Nat) :
    fine_ff808081736ba74201740e9048695480 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808081736ba74201740e9048695480 4999, fine_ff808081736ba74201740e9048695480 5000, fine_ff808081736ba74201740e9048695480 20000, fine_ff808081736ba74201740e9048695480 20001) =
    (false, true, true, false) := by decide

/- 《萍乡市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150
原文
第十四条　违反本条例规定，在禁止燃放烟花爆竹的时间、区域、场所燃放烟花爆竹，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081817ddb1774017ddbd1c3220150 := inBand 10000 50000
theorem rule_ff8081817ddb1774017ddbd1c3220150 (fen : Nat) :
    fine_ff8081817ddb1774017ddbd1c3220150 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817ddb1774017ddbd1c3220150 9999, fine_ff8081817ddb1774017ddbd1c3220150 10000, fine_ff8081817ddb1774017ddbd1c3220150 50000, fine_ff8081817ddb1774017ddbd1c3220150 50001) =
    (false, true, true, false) := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文
第十三条　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，未经验收或者验收不合格的，不得交付使用。不得将不合格的燃气设施建设工程按照合格工程验收。
燃气设施建设工程自竣工验收合格之日起十五日内，建设单位应当将竣工验收情况报燃气主管部门备案，并在三个月内向城建档案管理机构移交建设项目档案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081817b2f490f017b32bec1a30413 := remaining .day 15
theorem rule_ff8081817b2f490f017b32bec1a30413 (used : Nat) :
    (∃ r : Int, left_ff8081817b2f490f017b32bec1a30413 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817b2f490f017b32bec1a30413 .day 14, left_ff8081817b2f490f017b32bec1a30413 .day 15, left_ff8081817b2f490f017b32bec1a30413 .day 16, left_ff8081817b2f490f017b32bec1a30413 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文
第十八条　违反本条例第十六条规定，从事病媒生物预防控制服务的专业机构开展病媒生物预防控制，不符合操作规程的，由市、县（区）人民政府卫生健康主管部门责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081818f19d612018f577e52ec09a1 := inBand 100000 500000
theorem rule_ff8081818f19d612018f577e52ec09a1 (fen : Nat) :
    fine_ff8081818f19d612018f577e52ec09a1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818f19d612018f577e52ec09a1 99999, fine_ff8081818f19d612018f577e52ec09a1 100000, fine_ff8081818f19d612018f577e52ec09a1 500000, fine_ff8081818f19d612018f577e52ec09a1 500001) =
    (false, true, true, false) := by decide

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文
第十条　电动车号牌、临时通行标志、登记证丢失或者损毁的，车辆所有人应当在三十日内，向公安机关交通管理部门申请补领或者换领。
电动车所有权发生转移的，当事人应当自电动车交付之日起三十日内，向公安机关交通管理部门申请转移登记。
期限余量 · 「自电动车交付之日起三十日内」
-/
def left_ff808181864a5e45018653ff6cd6450b := remaining .day 30
theorem rule_ff808181864a5e45018653ff6cd6450b (used : Nat) :
    (∃ r : Int, left_ff808181864a5e45018653ff6cd6450b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181864a5e45018653ff6cd6450b .day 29, left_ff808181864a5e45018653ff6cd6450b .day 30, left_ff808181864a5e45018653ff6cd6450b .day 31, left_ff808181864a5e45018653ff6cd6450b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文
第四十九条　市人民代表大会及其常务委员会表决通过的地方性法规，应当由常务委员会自通过之日起十五日内向省人民代表大会常务委员会提出报请批准的报告和法规文本，并附有关说明及参阅资料。修正法规的，还应当提交修改前后的对照文本。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff80818199e72d6e019a4dbbe0660b36 := remaining .day 15
theorem rule_ff80818199e72d6e019a4dbbe0660b36 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a4dbbe0660b36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818199e72d6e019a4dbbe0660b36 .day 14, left_ff80818199e72d6e019a4dbbe0660b36 .day 15, left_ff80818199e72d6e019a4dbbe0660b36 .day 16, left_ff80818199e72d6e019a4dbbe0660b36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文
第二十七条　违反本条例第十六条规定，雷电防护装置应当接受定期检测的单位拒绝接受法定检测机构检测的，由县级以上气象主管机构或者其他有关部门按照权限责令改正，给予警告；拒不改正的，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818b288414018b38aa2686391c := inBand 100000 1000000
theorem rule_ff8081818b288414018b38aa2686391c (fen : Nat) :
    fine_ff8081818b288414018b38aa2686391c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818b288414018b38aa2686391c 99999, fine_ff8081818b288414018b38aa2686391c 100000, fine_ff8081818b288414018b38aa2686391c 1000000, fine_ff8081818b288414018b38aa2686391c 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
