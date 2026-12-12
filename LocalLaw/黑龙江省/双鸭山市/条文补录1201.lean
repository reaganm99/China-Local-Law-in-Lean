import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第二十一条（节选）　市人民政府法制工作机构应当及时跟踪了解市人民政府各部门落实立法计划的情况，
及时办理
-/
def check_51f6c3c38542_21 : Rule := ⟨.time, "市人民政府法制工作机构", "及时", "跟踪了解市人民政府各部门落实立法计划的情况"⟩
theorem rule_51f6c3c38542_21 (e : Evidence) :
    review check_51f6c3c38542_21 e = .complete ↔ fulfilled check_51f6c3c38542_21 e :=
  complete_iff check_51f6c3c38542_21 e
example : tests check_51f6c3c38542_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第五十六条（节选）　地方性法规公布后，其文本及其有关草案的说明、审议结果报告等应当及时在《双鸭山市人民代表大会常务委员会公报》、双鸭山市人大常务委员会网站和《双鸭山日报》等媒体上刊载。
及时办理
-/
def check_51f6c3c38542_56 : Rule := ⟨.time, "地方性法规公布后，其文本及其有关草案的说明、审议结果报告等", "及时", "在《双鸭山市人民代表大会常务委员会公报》、双鸭山市人大常务委员会网站和《双鸭山日报》等媒体上刊载"⟩
theorem rule_51f6c3c38542_56 (e : Evidence) :
    review check_51f6c3c38542_56 e = .complete ↔ fulfilled check_51f6c3c38542_56 e :=
  complete_iff check_51f6c3c38542_56 e
example : tests check_51f6c3c38542_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
