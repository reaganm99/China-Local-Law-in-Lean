import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第五条（节选）　城市绿化主管部门应当向社会公布公园绿地管理机构及其地址、电话等相关信息。
社会公开
-/
def check_556298360920_5 : Rule := ⟨.publicNotice, "城市绿化主管部门", "向社会", "公布公园绿地管理机构及其地址、电话等相关信息"⟩
theorem rule_556298360920_5 (e : Evidence) :
    review check_556298360920_5 e = .complete ↔ fulfilled check_556298360920_5 e :=
  complete_iff check_556298360920_5 e
example : tests check_556298360920_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第十五条（节选）　公园绿地应当免费向公众开放，
免费办理
-/
def check_556298360920_15 : Rule := ⟨.free, "公园绿地", "免费", "向公众开放"⟩
theorem rule_556298360920_15 (e : Evidence) :
    review check_556298360920_15 e = .complete ↔ fulfilled check_556298360920_15 e :=
  complete_iff check_556298360920_15 e
example : tests check_556298360920_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第九条（节选）　公众野餐、露营等活动结束后应当及时清理生活垃圾并分类投放。
及时办理
-/
def check_adb7afb56c52_9 : Rule := ⟨.time, "公众野餐、露营等活动结束后", "及时", "清理生活垃圾并分类投放"⟩
theorem rule_adb7afb56c52_9 (e : Evidence) :
    review check_adb7afb56c52_9 e = .complete ↔ fulfilled check_adb7afb56c52_9 e :=
  complete_iff check_adb7afb56c52_9 e
example : tests check_adb7afb56c52_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第二十七条（节选）　城市环境卫生主管部门和其他负有城市生活垃圾分类监督管理职责的部门应当向社会公布统一的投诉举报电话。
社会公开
-/
def check_adb7afb56c52_27 : Rule := ⟨.publicNotice, "城市环境卫生主管部门和其他负有城市生活垃圾分类监督管理职责的部门", "向社会", "公布统一的投诉举报电话"⟩
theorem rule_adb7afb56c52_27 (e : Evidence) :
    review check_adb7afb56c52_27 e = .complete ↔ fulfilled check_adb7afb56c52_27 e :=
  complete_iff check_adb7afb56c52_27 e
example : tests check_adb7afb56c52_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第九条（节选）　水产养殖生产者应当按照国家和省的规定设置和管理排污口，
依指定依据办理
-/
def check_9c88f3b46281_9 : Rule := ⟨.basis, "水产养殖生产者", "按照国家和省的规定", "设置和管理排污口"⟩
theorem rule_9c88f3b46281_9 (e : Evidence) :
    review check_9c88f3b46281_9 e = .complete ↔ fulfilled check_9c88f3b46281_9 e :=
  complete_iff check_9c88f3b46281_9 e
example : tests check_9c88f3b46281_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第十条（节选）　畜禽养殖场应当按照国家有关规定确定生产设施用地和污染防治等附属设施用地。
依指定依据办理
-/
def check_7819ce498627_10 : Rule := ⟨.basis, "畜禽养殖场", "按照国家有关规定", "确定生产设施用地和污染防治等附属设施用地"⟩
theorem rule_7819ce498627_10 (e : Evidence) :
    review check_7819ce498627_10 e = .complete ↔ fulfilled check_7819ce498627_10 e :=
  complete_iff check_7819ce498627_10 e
example : tests check_7819ce498627_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第二十四条（节选）　畜禽养殖场应当定期将畜禽养殖品种、规模以及畜禽养殖废弃物的产生、排放和综合利用等情况，
周期办理
-/
def check_7819ce498627_24 : Rule := ⟨.period, "畜禽养殖场", "定期", "将畜禽养殖品种、规模以及畜禽养殖废弃物的产生、排放和综合利用等情况"⟩
theorem rule_7819ce498627_24 (e : Evidence) :
    review check_7819ce498627_24 e = .complete ↔ fulfilled check_7819ce498627_24 e :=
  complete_iff check_7819ce498627_24 e
example : tests check_7819ce498627_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第十五条（节选）　石望铸钱遗址保护经费应当按照国家、省、市有关规定实施管理，
依指定依据办理
-/
def check_e518e128b07e_15 : Rule := ⟨.basis, "石望铸钱遗址保护经费", "按照国家、省、市有关规定", "实施管理"⟩
theorem rule_e518e128b07e_15 (e : Evidence) :
    review check_e518e128b07e_15 e = .complete ↔ fulfilled check_e518e128b07e_15 e :=
  complete_iff check_e518e128b07e_15 e
example : tests check_e518e128b07e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
