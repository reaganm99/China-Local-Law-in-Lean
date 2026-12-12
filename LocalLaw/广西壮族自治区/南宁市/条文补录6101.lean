import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第三十二条（节选）　在道路内设置停车位应当遵守以下规定：（一）人行道上不得设置机动车停车位；（二）在人行道上设置非机动车停车位的，应当保证设置后的人行道通行宽度不小于1.5米；
列举前两项分别核对
-/
def check_22daafd5699d_32 : Rule :=
  ⟨"在道路内设置停车位应当遵守以下规定", .must, "人行道上不得设置机动车停车位", "在人行道上设置非机动车停车位的，应当保证设置后的人行道通行宽度不小于1.5米"⟩
theorem rule_22daafd5699d_32 (e : Evidence) (i : Position) :
    review check_22daafd5699d_32 e i = .fulfilled ↔
    e.applies check_22daafd5699d_32 i (words check_22daafd5699d_32 i) = .yes ∧
    e.fact check_22daafd5699d_32 i (words check_22daafd5699d_32 i) = .yes :=
  positive_iff check_22daafd5699d_32 e i
example : tests check_22daafd5699d_32 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第十二条（节选）　贮存、堆放易产生扬尘的煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂石、矿石等物料的场地，应当采取下列防尘措施：（一）场坪、路面进行硬化处理，并保持路面整洁；（二）采取密闭方式贮存、堆放；
列举前两项分别核对
-/
def check_24ad716a342c_12 : Rule :=
  ⟨"贮存、堆放易产生扬尘的煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂石、矿石等物料的场地，应当采取下列防尘措施", .must, "场坪、路面进行硬化处理，并保持路面整洁", "采取密闭方式贮存、堆放"⟩
theorem rule_24ad716a342c_12 (e : Evidence) (i : Position) :
    review check_24ad716a342c_12 e i = .fulfilled ↔
    e.applies check_24ad716a342c_12 i (words check_24ad716a342c_12 i) = .yes ∧
    e.fact check_24ad716a342c_12 i (words check_24ad716a342c_12 i) = .yes :=
  positive_iff check_24ad716a342c_12 e i
example : tests check_24ad716a342c_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第十四条（节选）　江河集中式供水水源保护区范围是：（一）取水口上游不小于1000米、下游不小于100米范围内的水域及沿岸纵深与河岸的水平距离不小于50米范围内的陆域为一级保护区；（二）一级保护区向上游延伸不小于2000米、向下游延伸不小于200米范围内的水域及沿岸纵深不小于1000米范围内的陆域为二级保护区。
列举前两项归类核对
-/
def check_0c6ee43ad832_14 : Rule :=
  ⟨"江河集中式供水水源保护区范围是", .member, "取水口上游不小于1000米、下游不小于100米范围内的水域及沿岸纵深与河岸的水平距离不小于50米范围内的陆域为一级保护区", "一级保护区向上游延伸不小于2000米、向下游延伸不小于200米范围内的水域及沿岸纵深不小于1000米范围内的陆域为二级保护区"⟩
theorem rule_0c6ee43ad832_14 (e : Evidence) (i : Position) :
    review check_0c6ee43ad832_14 e i = .listed ↔
    e.applies check_0c6ee43ad832_14 i (words check_0c6ee43ad832_14 i) = .yes ∧
    e.fact check_0c6ee43ad832_14 i (words check_0c6ee43ad832_14 i) = .yes :=
  positive_iff check_0c6ee43ad832_14 e i
example : tests check_0c6ee43ad832_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
