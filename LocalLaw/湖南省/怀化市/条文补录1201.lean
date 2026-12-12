import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第七条（节选）　市发展和改革主管部门应当会同陆港经开区管委会组织编制怀化国际陆港总体发展规划。
会同办理
-/
def check_c32f4876f2f3_7 : Rule := ⟨.joint, "市发展和改革主管部门", "会同陆港经开区管委会组织", "编制怀化国际陆港总体发展规划"⟩
theorem rule_c32f4876f2f3_7 (e : Evidence) :
    review check_c32f4876f2f3_7 e = .complete ↔ fulfilled check_c32f4876f2f3_7 e :=
  complete_iff check_c32f4876f2f3_7 e
example : tests check_c32f4876f2f3_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第二十一条（节选）　陆港经开区管委会应当按照有关规定建立完善市场主体及其从业人员信用记录制度，
依指定依据办理
-/
def check_c32f4876f2f3_21 : Rule := ⟨.basis, "陆港经开区管委会", "按照有关规定", "建立完善市场主体及其从业人员信用记录制度"⟩
theorem rule_c32f4876f2f3_21 (e : Evidence) :
    review check_c32f4876f2f3_21 e = .complete ↔ fulfilled check_c32f4876f2f3_21 e :=
  complete_iff check_c32f4876f2f3_21 e
example : tests check_c32f4876f2f3_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第六条（节选）　市、县（市、区）住房和城乡建设主管部门应当会同有关主管部门根据机动车停车设施专项规划，
会同办理
-/
def check_30470bf9a6cb_6 : Rule := ⟨.joint, "市、县（市、区）住房和城乡建设主管部门", "会同有关主管部门", "根据机动车停车设施专项规划"⟩
theorem rule_30470bf9a6cb_6 (e : Evidence) :
    review check_30470bf9a6cb_6 e = .complete ↔ fulfilled check_30470bf9a6cb_6 e :=
  complete_iff check_30470bf9a6cb_6 e
example : tests check_30470bf9a6cb_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《怀化市殡葬管理服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8
原文节选
第四条（节选）　殡葬服务机构应当向社会公布并在服务场所醒目位置公示服务项目、服务规范、收费标准、政策依据、惠民措施、监督机关、监督电话等内容，
社会公开
-/
def check_433680f31ddc_4 : Rule := ⟨.publicNotice, "殡葬服务机构", "向社会", "公布并在服务场所醒目位置公示服务项目、服务规范、收费标准、政策依据、惠民措施、监督机关、监督电话等内容"⟩
theorem rule_433680f31ddc_4 (e : Evidence) :
    review check_433680f31ddc_4 e = .complete ↔ fulfilled check_433680f31ddc_4 e :=
  complete_iff check_433680f31ddc_4 e
example : tests check_433680f31ddc_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
