import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第十五条（节选）　任何单位和个人发现城市供水水质安全隐患或者安全事故后，应当立即向有关城市供水单位，
立即办理
-/
def check_4b196dc35cd1_15 : Rule := ⟨.time, "任何单位和个人发现城市供水水质安全隐患或者安全事故后，", "立即", "向有关城市供水单位"⟩
theorem rule_4b196dc35cd1_15 (e : Evidence) :
    review check_4b196dc35cd1_15 e = .complete ↔ fulfilled check_4b196dc35cd1_15 e :=
  complete_iff check_4b196dc35cd1_15 e
example : tests check_4b196dc35cd1_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第二十九条（节选）　公共厕所应当免费对外开放，
免费办理
-/
def check_a49dbf7bc2f6_29 : Rule := ⟨.free, "公共厕所", "免费", "对外开放"⟩
theorem rule_a49dbf7bc2f6_29 (e : Evidence) :
    review check_a49dbf7bc2f6_29 e = .complete ↔ fulfilled check_a49dbf7bc2f6_29 e :=
  complete_iff check_a49dbf7bc2f6_29 e
example : tests check_a49dbf7bc2f6_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文节选
第八条（节选）　确实无法避让的，建设单位在施工前应当会同城市绿化主管部门确定施工方案和保护措施。
会同办理
-/
def check_d6cce980cd24_8 : Rule := ⟨.joint, "确实无法避让的，建设单位在施工前", "会同城市绿化主管部门", "确定施工方案和保护措施"⟩
theorem rule_d6cce980cd24_8 (e : Evidence) :
    review check_d6cce980cd24_8 e = .complete ↔ fulfilled check_d6cce980cd24_8 e :=
  complete_iff check_d6cce980cd24_8 e
example : tests check_d6cce980cd24_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第九条（节选）　嘎查村民委员会、居民委员会发现本辖区内有大气污染违法行为，应当及时向苏木乡镇人民政府、街道办事处报告。
及时办理
-/
def check_85a8039595e2_9 : Rule := ⟨.time, "嘎查村民委员会、居民委员会发现本辖区内有大气污染违法行为，", "及时", "向苏木乡镇人民政府、街道办事处报告"⟩
theorem rule_85a8039595e2_9 (e : Evidence) :
    review check_85a8039595e2_9 e = .complete ↔ fulfilled check_85a8039595e2_9 e :=
  complete_iff check_85a8039595e2_9 e
example : tests check_85a8039595e2_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第十五条（节选）　市、旗县级人民政府在气象主管机构发布极端天气预警信号后，应当立即决定极端天气应急响应级别，
立即办理
-/
def check_aaaf00b61ab1_15 : Rule := ⟨.time, "市、旗县级人民政府在气象主管机构发布极端天气预警信号后，", "立即", "决定极端天气应急响应级别"⟩
theorem rule_aaaf00b61ab1_15 (e : Evidence) :
    review check_aaaf00b61ab1_15 e = .complete ↔ fulfilled check_aaaf00b61ab1_15 e :=
  complete_iff check_aaaf00b61ab1_15 e
example : tests check_aaaf00b61ab1_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文节选
第十四条（节选）　有关部门接到举报后应当及时依法处理。
及时办理
-/
def check_93acefba464f_14 : Rule := ⟨.time, "有关部门接到举报后", "及时", "依法处理"⟩
theorem rule_93acefba464f_14 (e : Evidence) :
    review check_93acefba464f_14 e = .complete ↔ fulfilled check_93acefba464f_14 e :=
  complete_iff check_93acefba464f_14 e
example : tests check_93acefba464f_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
