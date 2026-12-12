import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第二十四条（节选）　城市管理、自然资源和规划、住房城乡建设、水行政等相关部门应当按各自职责，在建设项目的建设用地规划、土地出让、建设项目方案设计、施工图设计审查、建设项目施工、竣工验收备案、运行维护等环节，
明示办理依据核对
-/
def check_a9f786702985_24 : Rule :=
  ⟨"城市管理、自然资源和规划、住房城乡建设、水行政等相关部门应当", false, "按各自职责", "在建设项目的建设用地规划、土地出让、建设项目方案设计、施工图设计审查、建设项目施工、竣工验收备案、运行维护等环节", .division, false⟩
theorem rule_a9f786702985_24 (e : Evidence) :
    review check_a9f786702985_24 e = .met ↔ observed check_a9f786702985_24 e :=
  met_iff check_a9f786702985_24 e
example : tests check_a9f786702985_24 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第十五条（节选）　项目保护单位主体资格被注销、撤销的，代表性传承人死亡的，或者代表性传承人因年龄、健康等原因丧失传承能力、难以履行传承义务的，市、县（市、区）文化主管部门可以按照规定的程序重新认定。
可选办理依据核对
-/
def check_21ca395ce06e_15 : Rule :=
  ⟨"项目保护单位主体资格被注销、撤销的，代表性传承人死亡的，或者代表性传承人因年龄、健康等原因丧失传承能力、难以履行传承义务的，市、县（市、区）文化主管部门可以", true, "按照规定的程序", "重新认定", .process, false⟩
theorem rule_21ca395ce06e_15 (e : Evidence) :
    review check_21ca395ce06e_15 e = .met ↔ observed check_21ca395ce06e_15 e :=
  met_iff check_21ca395ce06e_15 e
example : tests check_21ca395ce06e_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
