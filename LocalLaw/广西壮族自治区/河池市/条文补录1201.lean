import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文节选
第十二条（节选）　犬只伤人的，养犬人应当立即将伤者送医疗机构诊治，
立即办理
-/
def check_02590ca1111b_12 : Rule := ⟨.time, "犬只伤人的，养犬人", "立即", "将伤者送医疗机构诊治"⟩
theorem rule_02590ca1111b_12 (e : Evidence) :
    review check_02590ca1111b_12 e = .complete ↔ fulfilled check_02590ca1111b_12 e :=
  complete_iff check_02590ca1111b_12 e
example : tests check_02590ca1111b_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第十四条（节选）　因工程建设等需要，在公共场地临时堆放物料、搭建临时建（构）筑物或者其他设施的，应当按照有关规定办理审批手续，
依指定依据办理
-/
def check_95c5dd905a4d_14 : Rule := ⟨.basis, "因工程建设等需要，在公共场地临时堆放物料、搭建临时建（构）筑物或者其他设施的，", "按照有关规定", "办理审批手续"⟩
theorem rule_95c5dd905a4d_14 (e : Evidence) :
    review check_95c5dd905a4d_14 e = .complete ↔ fulfilled check_95c5dd905a4d_14 e :=
  complete_iff check_95c5dd905a4d_14 e
example : tests check_95c5dd905a4d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第二十二条（节选）　建筑垃圾消纳场的选址，应当向社会公开征求意见。
社会公开
-/
def check_409349986b61_22 : Rule := ⟨.publicNotice, "建筑垃圾消纳场的选址，", "向社会", "公开征求意见"⟩
theorem rule_409349986b61_22 (e : Evidence) :
    review check_409349986b61_22 e = .complete ↔ fulfilled check_409349986b61_22 e :=
  complete_iff check_409349986b61_22 e
example : tests check_409349986b61_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第九条（节选）　通过普查、调查或者其他途径发现濒危的具有重要价值的非物质文化遗产，市、县（区）人民政府文化主管部门应当及时采取抢救性保护措施，
及时办理
-/
def check_7554250bfca3_9 : Rule := ⟨.time, "通过普查、调查或者其他途径发现濒危的具有重要价值的非物质文化遗产，市、县（区）人民政府文化主管部门", "及时", "采取抢救性保护措施"⟩
theorem rule_7554250bfca3_9 (e : Evidence) :
    review check_7554250bfca3_9 e = .complete ↔ fulfilled check_7554250bfca3_9 e :=
  complete_iff check_7554250bfca3_9 e
example : tests check_7554250bfca3_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
