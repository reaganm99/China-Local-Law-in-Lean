import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第五十九条（节选）　经常务委员会发布公告予以公布的法规，其文本以及草案说明、审议结果的报告等，应当及时在《克孜勒苏日报》上全文刊载。
及时办理
-/
def check_f8464127ec6a_59 : Rule := ⟨.time, "经常务委员会发布公告予以公布的法规，其文本以及草案说明、审议结果的报告等，", "及时", "在《克孜勒苏日报》上全文刊载"⟩
theorem rule_f8464127ec6a_59 (e : Evidence) :
    review check_f8464127ec6a_59 e = .complete ↔ fulfilled check_f8464127ec6a_59 e :=
  complete_iff check_f8464127ec6a_59 e
example : tests check_f8464127ec6a_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第六十条（节选）　自治州人民代表大会通过的决议、决定和发布的公告，应当及时在《克孜勒苏日报》等媒体上发布。
及时办理
-/
def check_073362df1073_60 : Rule := ⟨.time, "自治州人民代表大会通过的决议、决定和发布的公告，", "及时", "在《克孜勒苏日报》等媒体上发布"⟩
theorem rule_073362df1073_60 (e : Evidence) :
    review check_073362df1073_60 e = .complete ↔ fulfilled check_073362df1073_60 e :=
  complete_iff check_073362df1073_60 e
example : tests check_073362df1073_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
