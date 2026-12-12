import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第五十条（节选）　财政部门应当及时合并汇总本级人民政府综合财务报告和下级人民政府综合财务报告，
及时办理
-/
def check_1310e570443d_50 : Rule := ⟨.time, "财政部门", "及时", "合并汇总本级人民政府综合财务报告和下级人民政府综合财务报告"⟩
theorem rule_1310e570443d_50 (e : Evidence) :
    review check_1310e570443d_50 e = .complete ↔ fulfilled check_1310e570443d_50 e :=
  complete_iff check_1310e570443d_50 e
example : tests check_1310e570443d_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第二十六条（节选）　省、市、县人民政府农业农村主管部门（以下简称农业农村部门）、林业和草原主管部门应当会同同级生态环境、自然资源等部门制定食用农产品产地监测计划，
会同办理
-/
def check_7eb974fe22eb_26 : Rule := ⟨.joint, "省、市、县人民政府农业农村主管部门（以下简称农业农村部门）、林业和草原主管部门", "会同同级生态环境、自然资源等部门", "制定食用农产品产地监测计划"⟩
theorem rule_7eb974fe22eb_26 (e : Evidence) :
    review check_7eb974fe22eb_26 e = .complete ↔ fulfilled check_7eb974fe22eb_26 e :=
  complete_iff check_7eb974fe22eb_26 e
example : tests check_7eb974fe22eb_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第五十四条（节选）　食品摊贩发现食品或者食品原料有安全隐患，应当立即停止经营，
立即办理
-/
def check_7eb974fe22eb_54 : Rule := ⟨.time, "食品摊贩发现食品或者食品原料有安全隐患，", "立即", "停止经营"⟩
theorem rule_7eb974fe22eb_54 (e : Evidence) :
    review check_7eb974fe22eb_54 e = .complete ↔ fulfilled check_7eb974fe22eb_54 e :=
  complete_iff check_7eb974fe22eb_54 e
example : tests check_7eb974fe22eb_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第六十六条（节选）　被约谈的人民政府及其有关部门应当立即采取措施进行整改。
立即办理
-/
def check_7eb974fe22eb_66 : Rule := ⟨.time, "被约谈的人民政府及其有关部门", "立即", "采取措施进行整改"⟩
theorem rule_7eb974fe22eb_66 (e : Evidence) :
    review check_7eb974fe22eb_66 e = .complete ↔ fulfilled check_7eb974fe22eb_66 e :=
  complete_iff check_7eb974fe22eb_66 e
example : tests check_7eb974fe22eb_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第八条（节选）　设区的市以上人民政府交通运输主管部门应当及时调集抢修力量，
及时办理
-/
def check_8f1a263e830b_8 : Rule := ⟨.time, "设区的市以上人民政府交通运输主管部门", "及时", "调集抢修力量"⟩
theorem rule_8f1a263e830b_8 (e : Evidence) :
    review check_8f1a263e830b_8 e = .complete ↔ fulfilled check_8f1a263e830b_8 e :=
  complete_iff check_8f1a263e830b_8 e
example : tests check_8f1a263e830b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第六条（节选）　村民委员会、农村集体经济组织发现违反黑土地种植用途管控要求行为，应当及时向乡镇人民政府、街道办事处或者县农业农村部门报告。
及时办理
-/
def check_84b33b841b09_6 : Rule := ⟨.time, "村民委员会、农村集体经济组织发现违反黑土地种植用途管控要求行为，", "及时", "向乡镇人民政府、街道办事处或者县农业农村部门报告"⟩
theorem rule_84b33b841b09_6 (e : Evidence) :
    review check_84b33b841b09_6 e = .complete ↔ fulfilled check_84b33b841b09_6 e :=
  complete_iff check_84b33b841b09_6 e
example : tests check_84b33b841b09_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
