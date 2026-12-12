import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第五十八条（节选）　地方性法规通过并报经批准、公布后，法规文本以及草案的说明、审议结果报告等应当及时在市人民代表大会常务委员会公报、网站以及定西日报上刊载。
及时办理
-/
def check_fe4c05c628f2_58 : Rule := ⟨.time, "地方性法规通过并报经批准、公布后，法规文本以及草案的说明、审议结果报告等", "及时", "在市人民代表大会常务委员会公报、网站以及定西日报上刊载"⟩
theorem rule_fe4c05c628f2_58 (e : Evidence) :
    review check_fe4c05c628f2_58 e = .complete ↔ fulfilled check_fe4c05c628f2_58 e :=
  complete_iff check_fe4c05c628f2_58 e
example : tests check_fe4c05c628f2_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第七条（节选）　住房城乡建设主管部门应当会同有关单位编制城镇供热专项规划，
会同办理
-/
def check_f61ebcd47d51_7 : Rule := ⟨.joint, "住房城乡建设主管部门", "会同有关单位", "编制城镇供热专项规划"⟩
theorem rule_f61ebcd47d51_7 (e : Evidence) :
    review check_f61ebcd47d51_7 e = .complete ↔ fulfilled check_f61ebcd47d51_7 e :=
  complete_iff check_f61ebcd47d51_7 e
example : tests check_f61ebcd47d51_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第二十三条（节选）　热用户室内供热设施发生泄漏等紧急情况，热用户向物业服务人或者直接向供热经营企业报告，物业服务人、供热经营企业应当立即采取应急措施；
立即办理
-/
def check_f61ebcd47d51_23 : Rule := ⟨.time, "热用户室内供热设施发生泄漏等紧急情况，热用户向物业服务人或者直接向供热经营企业报告，物业服务人、供热经营企业", "立即", "采取应急措施"⟩
theorem rule_f61ebcd47d51_23 (e : Evidence) :
    review check_f61ebcd47d51_23 e = .complete ↔ fulfilled check_f61ebcd47d51_23 e :=
  complete_iff check_f61ebcd47d51_23 e
example : tests check_f61ebcd47d51_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第十四条（节选）　发展改革、教育、工信、公安、自然资源、生态环境、住建、交通运输、水务、农业农村、文体旅游、卫生健康、应急、林草等部门应当会同气象主管机构建立联合会商、联防联控工作机制，
会同办理
-/
def check_4ab5d237a6d7_14 : Rule := ⟨.joint, "发展改革、教育、工信、公安、自然资源、生态环境、住建、交通运输、水务、农业农村、文体旅游、卫生健康、应急、林草等部门", "会同气象主管机构", "建立联合会商、联防联控工作机制"⟩
theorem rule_4ab5d237a6d7_14 (e : Evidence) :
    review check_4ab5d237a6d7_14 e = .complete ↔ fulfilled check_4ab5d237a6d7_14 e :=
  complete_iff check_4ab5d237a6d7_14 e
example : tests check_4ab5d237a6d7_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
