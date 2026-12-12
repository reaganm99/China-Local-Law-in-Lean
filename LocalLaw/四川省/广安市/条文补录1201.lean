import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第二十七条（节选）　市、县级卫生行政、食品安全监督管理部门应当按照有关规定建立公共餐具饮具清洗消毒后的抽样检验制度，
依指定依据办理
-/
def check_b074ccfd5f01_27 : Rule := ⟨.basis, "市、县级卫生行政、食品安全监督管理部门", "按照有关规定", "建立公共餐具饮具清洗消毒后的抽样检验制度"⟩
theorem rule_b074ccfd5f01_27 (e : Evidence) :
    review check_b074ccfd5f01_27 e = .complete ↔ fulfilled check_b074ccfd5f01_27 e :=
  complete_iff check_b074ccfd5f01_27 e
example : tests check_b074ccfd5f01_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第二十七条（节选）　污水集中处理设施运营维护单位在出现设备故障、重大水质污染、严重超负荷运行、有毒有害气体（氯气、沼气、硫化氢）等泄漏、自然灾害等突发情况时，应当立即启动应急预案，
立即办理
-/
def check_7a56283a42de_27 : Rule := ⟨.time, "污水集中处理设施运营维护单位在出现设备故障、重大水质污染、严重超负荷运行、有毒有害气体（氯气、沼气、硫化氢）等泄漏、自然灾害等突发情况时，", "立即", "启动应急预案"⟩
theorem rule_7a56283a42de_27 (e : Evidence) :
    review check_7a56283a42de_27 e = .complete ↔ fulfilled check_7a56283a42de_27 e :=
  complete_iff check_7a56283a42de_27 e
example : tests check_7a56283a42de_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第二十九条（节选）　污水处理主管部门和财政部门应当每年向社会公布污水处理费的收取、使用情况。
逐年办理
-/
def check_7a56283a42de_29 : Rule := ⟨.period, "污水处理主管部门和财政部门", "每年", "向社会公布污水处理费的收取、使用情况"⟩
theorem rule_7a56283a42de_29 (e : Evidence) :
    review check_7a56283a42de_29 e = .complete ↔ fulfilled check_7a56283a42de_29 e :=
  complete_iff check_7a56283a42de_29 e
example : tests check_7a56283a42de_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当定期向本级人民代表大会或者其常务委员会报告城乡污水处理工作情况。
周期办理
-/
def check_7a56283a42de_36 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "向本级人民代表大会或者其常务委员会报告城乡污水处理工作情况"⟩
theorem rule_7a56283a42de_36 (e : Evidence) :
    review check_7a56283a42de_36 e = .complete ↔ fulfilled check_7a56283a42de_36 e :=
  complete_iff check_7a56283a42de_36 e
example : tests check_7a56283a42de_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第七条（节选）　市、县级人民政府应当定期向本级人民代表大会常务委员会报告文明行为促进工作情况，
周期办理
-/
def check_f7999c9f8478_7 : Rule := ⟨.period, "市、县级人民政府", "定期", "向本级人民代表大会常务委员会报告文明行为促进工作情况"⟩
theorem rule_f7999c9f8478_7 (e : Evidence) :
    review check_f7999c9f8478_7 e = .complete ↔ fulfilled check_f7999c9f8478_7 e :=
  complete_iff check_f7999c9f8478_7 e
example : tests check_f7999c9f8478_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第七条（节选）　接受投诉举报的部门应当及时按照规定处理，
及时办理
-/
def check_5e4999fb96d6_7 : Rule := ⟨.time, "接受投诉举报的部门", "及时", "按照规定处理"⟩
theorem rule_5e4999fb96d6_7 (e : Evidence) :
    review check_5e4999fb96d6_7 e = .complete ↔ fulfilled check_5e4999fb96d6_7 e :=
  complete_iff check_5e4999fb96d6_7 e
example : tests check_5e4999fb96d6_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第二十七条（节选）　市、县级人民政府住房城乡建设主管部门应当会同相关部门建立海绵城市设施数据库、信息共享制度，
会同办理
-/
def check_5e4999fb96d6_27 : Rule := ⟨.joint, "市、县级人民政府住房城乡建设主管部门", "会同相关部门", "建立海绵城市设施数据库、信息共享制度"⟩
theorem rule_5e4999fb96d6_27 (e : Evidence) :
    review check_5e4999fb96d6_27 e = .complete ↔ fulfilled check_5e4999fb96d6_27 e :=
  complete_iff check_5e4999fb96d6_27 e
example : tests check_5e4999fb96d6_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第二十九条（节选）　供水企业应当定期对供水管网的盲端及用水量较小的管道进行更新式放水，
周期办理
-/
def check_6d672fd32cbf_29 : Rule := ⟨.period, "供水企业", "定期", "对供水管网的盲端及用水量较小的管道进行更新式放水"⟩
theorem rule_6d672fd32cbf_29 (e : Evidence) :
    review check_6d672fd32cbf_29 e = .complete ↔ fulfilled check_6d672fd32cbf_29 e :=
  complete_iff check_6d672fd32cbf_29 e
example : tests check_6d672fd32cbf_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
