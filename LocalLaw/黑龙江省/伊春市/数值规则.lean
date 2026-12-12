import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文
第六十一条　地方性法规公布后，其文本以及草案的说明、修改情况的汇报、审议结果的报告等，应当及时在常务委员会公报、伊春市人大常委会网站上全文刊载。法规文本应当自通过之日起10个工作日内在伊春市人民政府网站、《伊春日报》等媒体上刊载。
法规规定的生效日期与公布日期的间隔至少为30日，但特殊情况除外。在常务委员会公报上刊登的文本为地方性法规的标准文本。
期限余量 · 「自通过之日起10个工作日内」
-/
def left_ff808181927f0931019467b64a8507d0 := remaining .workday 10
theorem rule_ff808181927f0931019467b64a8507d0 (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019467b64a8507d0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f0931019467b64a8507d0 .workday 9, left_ff808181927f0931019467b64a8507d0 .workday 10, left_ff808181927f0931019467b64a8507d0 .workday 11, left_ff808181927f0931019467b64a8507d0 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文
第五十条　城乡规划主管部门应当自建设工程规划许可证、临时建设工程规划许可证核发之日起三日内，将许可证件复印件以及核准的相关施工图纸抄送城管执法部门。
城管执法部门对建筑物使用性质是否被改变不能直接确认时，应当书面征询城乡规划主管部门意见，城乡规划主管部门应当依据原许可资料对建筑物使用性质是否被改变予以确认。
期限余量 · 「自建设工程规划许可证、临时建设工程规划许可证核发之日起三日内」
-/
def left_ff8080816e885374016e91cba713703d := remaining .day 3
theorem rule_ff8080816e885374016e91cba713703d (used : Nat) :
    (∃ r : Int, left_ff8080816e885374016e91cba713703d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8080816e885374016e91cba713703d .day 2, left_ff8080816e885374016e91cba713703d .day 3, left_ff8080816e885374016e91cba713703d .day 4, left_ff8080816e885374016e91cba713703d .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文
第三十九条　违反本条例第三十条规定，损坏城市绿化和绿化设施的，由城市绿化行政主管部门责令停止侵害，情节轻微、未造成危害后果的，给予警告；造成树木花草或者绿化设施轻微损坏的，责令赔偿损失，并处五十元以上二百元以下罚款；造成树木花草或者绿化设施严重损坏的，责令赔偿损失，并处二百元以上一千元以下罚款；造成树木花草死亡或者绿化设施损毁的，责令赔偿损失，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54ab801a143b23c3d6b85 := inBand 100000 500000
theorem rule_ff8081819ff54ab801a143b23c3d6b85 (fen : Nat) :
    fine_ff8081819ff54ab801a143b23c3d6b85 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a143b23c3d6b85 99999, fine_ff8081819ff54ab801a143b23c3d6b85 100000, fine_ff8081819ff54ab801a143b23c3d6b85 500000, fine_ff8081819ff54ab801a143b23c3d6b85 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
