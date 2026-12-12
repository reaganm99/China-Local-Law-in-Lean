import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第七十条（节选）　有关专门委员会、常务委员会工作机构、州人民政府法制机构和有关部门、单位发现法规存在与宪法、法律、行政法规和湖北省法规相抵触，以及与本州其他法规不协调或者与改革发展不适应等情形的，应当及时提出修改或者废止有关法规的建议。
及时办理
-/
def check_e974b325f56d_70 : Rule := ⟨.time, "有关专门委员会、常务委员会工作机构、州人民政府法制机构和有关部门、单位发现法规存在与宪法、法律、行政法规和湖北省法规相抵触，以及与本州其他法规不协调或者与改革发展不适应等情形的，", "及时", "提出修改或者废止有关法规的建议"⟩
theorem rule_e974b325f56d_70 (e : Evidence) :
    review check_e974b325f56d_70 e = .complete ↔ fulfilled check_e974b325f56d_70 e :=
  complete_iff check_e974b325f56d_70 e
example : tests check_e974b325f56d_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
