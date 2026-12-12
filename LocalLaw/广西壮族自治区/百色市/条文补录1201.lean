import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第十九条（节选）　农业投入品生产者、销售者和使用者应当及时回收农业投入品包装废弃物，
及时办理
-/
def check_61ffad8d2e7d_19 : Rule := ⟨.time, "农业投入品生产者、销售者和使用者", "及时", "回收农业投入品包装废弃物"⟩
theorem rule_61ffad8d2e7d_19 (e : Evidence) :
    review check_61ffad8d2e7d_19 e = .complete ↔ fulfilled check_61ffad8d2e7d_19 e :=
  complete_iff check_61ffad8d2e7d_19 e
example : tests check_61ffad8d2e7d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第二十六条（节选）　餐饮经营者应当按照有关规定处置餐厨废弃物，
依指定依据办理
-/
def check_61ffad8d2e7d_26 : Rule := ⟨.basis, "餐饮经营者", "按照有关规定", "处置餐厨废弃物"⟩
theorem rule_61ffad8d2e7d_26 (e : Evidence) :
    review check_61ffad8d2e7d_26 e = .complete ↔ fulfilled check_61ffad8d2e7d_26 e :=
  complete_iff check_61ffad8d2e7d_26 e
example : tests check_61ffad8d2e7d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第二十一条（节选）　任何单位和个人在工程建设或者农业生产中，发现旧石器时代遗址的，应当立即局部或者全部停止施工，
立即办理
-/
def check_751e73347d25_21 : Rule := ⟨.time, "任何单位和个人在工程建设或者农业生产中，发现旧石器时代遗址的，", "立即", "局部或者全部停止施工"⟩
theorem rule_751e73347d25_21 (e : Evidence) :
    review check_751e73347d25_21 e = .complete ↔ fulfilled check_751e73347d25_21 e :=
  complete_iff check_751e73347d25_21 e
example : tests check_751e73347d25_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第十五条（节选）　市、县（市、区）人民政府商务主管部门应当会同有关部门推进芒果市场体系建设工作，
会同办理
-/
def check_ce0ed6dd129c_15 : Rule := ⟨.joint, "市、县（市、区）人民政府商务主管部门", "会同有关部门", "推进芒果市场体系建设工作"⟩
theorem rule_ce0ed6dd129c_15 (e : Evidence) :
    review check_ce0ed6dd129c_15 e = .complete ↔ fulfilled check_ce0ed6dd129c_15 e :=
  complete_iff check_ce0ed6dd129c_15 e
example : tests check_ce0ed6dd129c_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第十五条（节选）　市、县（市、区）人民政府教育主管部门应当会同文化和旅游、民族宗教等部门指导中小学校将非物质文化遗产内容融入相关课程，
会同办理
-/
def check_7c6bd195432b_15 : Rule := ⟨.joint, "市、县（市、区）人民政府教育主管部门", "会同文化和旅游、民族宗教等部门", "指导中小学校将非物质文化遗产内容融入相关课程"⟩
theorem rule_7c6bd195432b_15 (e : Evidence) :
    review check_7c6bd195432b_15 e = .complete ↔ fulfilled check_7c6bd195432b_15 e :=
  complete_iff check_7c6bd195432b_15 e
example : tests check_7c6bd195432b_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第十七条（节选）　市、县（市、区）人民政府文化和旅游主管部门对濒临消失、活态传承较为困难的非物质文化遗产代表性项目，应当会同相关部门制定抢救保护方案，
会同办理
-/
def check_7c6bd195432b_17 : Rule := ⟨.joint, "市、县（市、区）人民政府文化和旅游主管部门对濒临消失、活态传承较为困难的非物质文化遗产代表性项目，", "会同相关部门", "制定抢救保护方案"⟩
theorem rule_7c6bd195432b_17 (e : Evidence) :
    review check_7c6bd195432b_17 e = .complete ↔ fulfilled check_7c6bd195432b_17 e :=
  complete_iff check_7c6bd195432b_17 e
example : tests check_7c6bd195432b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
