import Std

/- 《广州市地方性法规制定办法》
广州市人民代表大会 · 索引公布日 2024-06-13，施行日 2024-06-13
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
-/

namespace LocalLaw.«广东省».«广州市».«广州市地方性法规制定办法»

/- 原文
第六条　地方性法规的规定应当明确、具体，对不规定不能操作的内容予以规定，对不规定清楚不利于操作的内容规定清楚；对不规定但不影响操作的内容，一般不作规定；对法律、行政法规、本省地方性法规已经明确规定的内容，一般不作重复性规定。
-/

/- 起草要求。将明确具体、可操作性所需内容和通常不重复规定的要求分开。 -/
def draftingContentRule (essential needsClarity alreadyClear : Bool) : Bool × Bool × Bool :=
  (essential, needsClarity, alreadyClear || (!essential && !needsClarity))

theorem requiredContentMustBeSpecified (needsClarity : Bool) :
    (draftingContentRule true needsClarity false).1 = true := rfl

example : draftingContentRule true false false = (true, false, false) := rfl
example : draftingContentRule false false true = (false, false, true) := rfl

end LocalLaw.«广东省».«广州市».«广州市地方性法规制定办法»
