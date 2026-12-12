import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第六十条（节选）　自治条例、单行条例、地方性法规公布后，其文本和草案的说明、审议结果报告等，应当及时在常务委员会公报和自治州人民代表大会网站以及本行政区域范围内发行的报纸上刊载。
及时办理
-/
def check_210033aa5c82_60 : Rule := ⟨.time, "自治条例、单行条例、地方性法规公布后，其文本和草案的说明、审议结果报告等，", "及时", "在常务委员会公报和自治州人民代表大会网站以及本行政区域范围内发行的报纸上刊载"⟩
theorem rule_210033aa5c82_60 (e : Evidence) :
    review check_210033aa5c82_60 e = .complete ↔ fulfilled check_210033aa5c82_60 e :=
  complete_iff check_210033aa5c82_60 e
example : tests check_210033aa5c82_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
