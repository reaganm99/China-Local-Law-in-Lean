import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第七条（节选）　市、县（市）教育主管部门应当会同自然资源和规划、住房和城乡建设等部门编制中小学校、幼儿园布局规划，
会同办理
-/
def check_190ef75e96d2_7 : Rule := ⟨.joint, "市、县（市）教育主管部门", "会同自然资源和规划、住房和城乡建设等部门", "编制中小学校、幼儿园布局规划"⟩
theorem rule_190ef75e96d2_7 (e : Evidence) :
    review check_190ef75e96d2_7 e = .complete ↔ fulfilled check_190ef75e96d2_7 e :=
  complete_iff check_190ef75e96d2_7 e
example : tests check_190ef75e96d2_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第三十三条（节选）　市、县（市、区）人民政府指定的教育主管部门应当及时接收和管理。
及时办理
-/
def check_190ef75e96d2_33 : Rule := ⟨.time, "市、县（市、区）人民政府指定的教育主管部门", "及时", "接收和管理"⟩
theorem rule_190ef75e96d2_33 (e : Evidence) :
    review check_190ef75e96d2_33 e = .complete ↔ fulfilled check_190ef75e96d2_33 e :=
  complete_iff check_190ef75e96d2_33 e
example : tests check_190ef75e96d2_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第八条（节选）　市、县（市）水行政主管部门应当会同自然资源和规划、生态环境、交通运输等有关部门编制本行政区域内河湖保护与管理规划，
会同办理
-/
def check_3ecf2e2ebba4_8 : Rule := ⟨.joint, "市、县（市）水行政主管部门", "会同自然资源和规划、生态环境、交通运输等有关部门", "编制本行政区域内河湖保护与管理规划"⟩
theorem rule_3ecf2e2ebba4_8 (e : Evidence) :
    review check_3ecf2e2ebba4_8 e = .complete ↔ fulfilled check_3ecf2e2ebba4_8 e :=
  complete_iff check_3ecf2e2ebba4_8 e
example : tests check_3ecf2e2ebba4_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第十一条（节选）　市水行政主管部门应当会同有关部门编制河湖保护名录，
会同办理
-/
def check_3ecf2e2ebba4_11 : Rule := ⟨.joint, "市水行政主管部门", "会同有关部门", "编制河湖保护名录"⟩
theorem rule_3ecf2e2ebba4_11 (e : Evidence) :
    review check_3ecf2e2ebba4_11 e = .complete ↔ fulfilled check_3ecf2e2ebba4_11 e :=
  complete_iff check_3ecf2e2ebba4_11 e
example : tests check_3ecf2e2ebba4_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第二十二条（节选）　市、县（市）、区水行政主管部门应当定期监测河湖淤积情况，
周期办理
-/
def check_3ecf2e2ebba4_22 : Rule := ⟨.period, "市、县（市）、区水行政主管部门", "定期", "监测河湖淤积情况"⟩
theorem rule_3ecf2e2ebba4_22 (e : Evidence) :
    review check_3ecf2e2ebba4_22 e = .complete ↔ fulfilled check_3ecf2e2ebba4_22 e :=
  complete_iff check_3ecf2e2ebba4_22 e
example : tests check_3ecf2e2ebba4_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第三十五条（节选）　任何单位和个人发生事故或者事件，造成或者可能造成水污染的，应当立即采取应急措施，
立即办理
-/
def check_041fa2996583_35 : Rule := ⟨.time, "任何单位和个人发生事故或者事件，造成或者可能造成水污染的，", "立即", "采取应急措施"⟩
theorem rule_041fa2996583_35 (e : Evidence) :
    review check_041fa2996583_35 e = .complete ↔ fulfilled check_041fa2996583_35 e :=
  complete_iff check_041fa2996583_35 e
example : tests check_041fa2996583_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
