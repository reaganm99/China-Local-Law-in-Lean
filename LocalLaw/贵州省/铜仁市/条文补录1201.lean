import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第十一条（节选）　古城保护机构应当会同相关部门开展保护对象的普查和保护名录编制、修订工作，
会同办理
-/
def check_4e55d11009e5_11 : Rule := ⟨.joint, "古城保护机构", "会同相关部门", "开展保护对象的普查和保护名录编制、修订工作"⟩
theorem rule_4e55d11009e5_11 (e : Evidence) :
    review check_4e55d11009e5_11 e = .complete ↔ fulfilled check_4e55d11009e5_11 e :=
  complete_iff check_4e55d11009e5_11 e
example : tests check_4e55d11009e5_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第四十七条（节选）　地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报、铜仁人大信息网以及《铜仁日报》上刊载。
及时办理
-/
def check_dfa8fd5d6c45_47 : Rule := ⟨.time, "地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报、铜仁人大信息网以及《铜仁日报》上刊载"⟩
theorem rule_dfa8fd5d6c45_47 (e : Evidence) :
    review check_dfa8fd5d6c45_47 e = .complete ↔ fulfilled check_dfa8fd5d6c45_47 e :=
  complete_iff check_dfa8fd5d6c45_47 e
example : tests check_dfa8fd5d6c45_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第二十六条（节选）　不文明行为重点治理清单的制定或者调整应当向社会公开征求意见，
社会公开
-/
def check_3a95945bff37_26 : Rule := ⟨.publicNotice, "不文明行为重点治理清单的制定或者调整", "向社会", "公开征求意见"⟩
theorem rule_3a95945bff37_26 (e : Evidence) :
    review check_3a95945bff37_26 e = .complete ↔ fulfilled check_3a95945bff37_26 e :=
  complete_iff check_3a95945bff37_26 e
example : tests check_3a95945bff37_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第二十五条（节选）　纪念馆、展陈馆、博物馆、爱国主义教育基地等场馆应当按照有关规定向社会公众开放，
依指定依据办理
-/
def check_810167d00c5b_25 : Rule := ⟨.basis, "纪念馆、展陈馆、博物馆、爱国主义教育基地等场馆", "按照有关规定", "向社会公众开放"⟩
theorem rule_810167d00c5b_25 (e : Evidence) :
    review check_810167d00c5b_25 e = .complete ↔ fulfilled check_810167d00c5b_25 e :=
  complete_iff check_810167d00c5b_25 e
example : tests check_810167d00c5b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第七条（节选）　市、县级人民政府应当每年向同级人大常委会报告锦江流域保护工作情况。
逐年办理
-/
def check_93fc3bbf704f_7 : Rule := ⟨.period, "市、县级人民政府", "每年", "向同级人大常委会报告锦江流域保护工作情况"⟩
theorem rule_93fc3bbf704f_7 (e : Evidence) :
    review check_93fc3bbf704f_7 e = .complete ↔ fulfilled check_93fc3bbf704f_7 e :=
  complete_iff check_93fc3bbf704f_7 e
example : tests check_93fc3bbf704f_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
