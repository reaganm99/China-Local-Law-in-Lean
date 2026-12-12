import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文
第二十条　携带未在本市取得登记的犬只进入本市严格管理区的，应当持有效的犬只免疫、检疫证明；逗留时间拟超过三个月的，应当自进入本市严格管理区之日起十日内按照本条例的有关规定办理养犬登记。
期限余量 · 「自进入本市严格管理区之日起十日内」
-/
def left_ff808181798d809101799dcd62980c9b := remaining .day 10
theorem rule_ff808181798d809101799dcd62980c9b (used : Nat) :
    (∃ r : Int, left_ff808181798d809101799dcd62980c9b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181798d809101799dcd62980c9b .day 9, left_ff808181798d809101799dcd62980c9b .day 10, left_ff808181798d809101799dcd62980c9b .day 11, left_ff808181798d809101799dcd62980c9b .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文
第二十条　违反本条例规定，在禁止焚烧的区域和时段露天焚烧农作物秸秆的，由市生态环境主管部门或者其派出机构责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819ff541ea01a0426428225f9f := inBand 50000 200000
theorem rule_ff8081819ff541ea01a0426428225f9f (fen : Nat) :
    fine_ff8081819ff541ea01a0426428225f9f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a0426428225f9f 49999, fine_ff8081819ff541ea01a0426428225f9f 50000, fine_ff8081819ff541ea01a0426428225f9f 200000, fine_ff8081819ff541ea01a0426428225f9f 200001) =
    (false, true, true, false) := by decide

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文
第三十三条　违反本办法第二十三条规定，管线单位未履行相应职责的，由所在行政区域的建设行政管理部门责令限期改正；逾期未改正的，由所在行政区域的建设行政管理部门处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808081729d1efe0172a6878d3606c4 := inBand 5000000 10000000
theorem rule_ff808081729d1efe0172a6878d3606c4 (fen : Nat) :
    fine_ff808081729d1efe0172a6878d3606c4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808081729d1efe0172a6878d3606c4 4999999, fine_ff808081729d1efe0172a6878d3606c4 5000000, fine_ff808081729d1efe0172a6878d3606c4 10000000, fine_ff808081729d1efe0172a6878d3606c4 10000001) =
    (false, true, true, false) := by decide

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文
第三十一条　有下列情形之一的，城市管理综合执法部门可以书面请求有关部门协助：
（一）独立行使执法权不能完成具体执法任务的；
（二）不能通过自行调查取得所需资料的；
（三）需要的文书、资料、信息为其他部门掌握，自行收集难以取得的；
（四）应当进行技术认定的；
（五）其他可以请求执法协助的情形。
被请求协助的部门应当履行协助义务，不得推诿或者拒绝。需要有关部门提供相关文书、资料和信息的，有关部门应当在五日内提供；情况复杂需要延期的，应当以书面形式向城市管理综合执法部门予以说明，最长不得超过十五日。不能提供协助的，应当及时告知。
期限余量 · 「五日内」
-/
def left_ff80808171e9e18101726db9c91a7055 := remaining .day 5
theorem rule_ff80808171e9e18101726db9c91a7055 (used : Nat) :
    (∃ r : Int, left_ff80808171e9e18101726db9c91a7055 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80808171e9e18101726db9c91a7055 .day 4, left_ff80808171e9e18101726db9c91a7055 .day 5, left_ff80808171e9e18101726db9c91a7055 .day 6, left_ff80808171e9e18101726db9c91a7055 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文
第三十条　违反本条例第二十四条规定的，由县（区）人民政府城市管理综合执法部门责令停止侵害，情节轻微的，可以处五百元以下罚款；情节较重的，可以处五百元以上五千元以下罚款；情节严重的，可以处五千元以上二万元以下罚款；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081818ba41cb4018bd220154b5d2f := inBand 500000 2000000
theorem rule_ff8081818ba41cb4018bd220154b5d2f (fen : Nat) :
    fine_ff8081818ba41cb4018bd220154b5d2f fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081818ba41cb4018bd220154b5d2f 499999, fine_ff8081818ba41cb4018bd220154b5d2f 500000, fine_ff8081818ba41cb4018bd220154b5d2f 2000000, fine_ff8081818ba41cb4018bd220154b5d2f 2000001) =
    (false, true, true, false) := by decide

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文
第三十条　违反本条例第二十三条第二款规定，禁止吸烟场所的经营者或者禁止吸烟区域的管理者对吸烟行为未予以劝阻的，由城市综合管理执法部门给予警告，并可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff541ea01a04267581e5fc0 := inBand 50000 200000
theorem rule_ff8081819ff541ea01a04267581e5fc0 (fen : Nat) :
    fine_ff8081819ff541ea01a04267581e5fc0 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a04267581e5fc0 49999, fine_ff8081819ff541ea01a04267581e5fc0 50000, fine_ff8081819ff541ea01a04267581e5fc0 200000, fine_ff8081819ff541ea01a04267581e5fc0 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
