import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第十四条（节选）　出现污染、损毁、移位或者丢失，影响市容的，产权单位或者维护管理单位应当及时维修、更换、正位或者补设。
及时办理
-/
def check_36b59f62c8a6_14 : Rule := ⟨.time, "出现污染、损毁、移位或者丢失，影响市容的，产权单位或者维护管理单位", "及时", "维修、更换、正位或者补设"⟩
theorem rule_36b59f62c8a6_14 (e : Evidence) :
    review check_36b59f62c8a6_14 e = .complete ↔ fulfilled check_36b59f62c8a6_14 e :=
  complete_iff check_36b59f62c8a6_14 e
example : tests check_36b59f62c8a6_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第六条（节选）　城市中的单位和有劳动能力的公民应当依照国家和省、市有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_c638dae2c9b7_6 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民", "依照国家和省、市有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_c638dae2c9b7_6 (e : Evidence) :
    review check_c638dae2c9b7_6 e = .complete ↔ fulfilled check_c638dae2c9b7_6 e :=
  complete_iff check_c638dae2c9b7_6 e
example : tests check_c638dae2c9b7_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第三十四条（节选）　从事畜禽养殖活动和畜禽养殖废弃物处理活动，应当及时对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运和无害化处理，
及时办理
-/
def check_d287388a737c_34 : Rule := ⟨.time, "从事畜禽养殖活动和畜禽养殖废弃物处理活动，", "及时", "对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运和无害化处理"⟩
theorem rule_d287388a737c_34 (e : Evidence) :
    review check_d287388a737c_34 e = .complete ↔ fulfilled check_d287388a737c_34 e :=
  complete_iff check_d287388a737c_34 e
example : tests check_d287388a737c_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第三十五条（节选）　餐饮服务经营者、单位食堂应当定期清洗维护油烟和异味处理装置等污染物处理设施，
周期办理
-/
def check_d287388a737c_35 : Rule := ⟨.period, "餐饮服务经营者、单位食堂", "定期", "清洗维护油烟和异味处理装置等污染物处理设施"⟩
theorem rule_d287388a737c_35 (e : Evidence) :
    review check_d287388a737c_35 e = .complete ↔ fulfilled check_d287388a737c_35 e :=
  complete_iff check_d287388a737c_35 e
example : tests check_d287388a737c_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第八条（节选）　新建住宅区应当按照国家、本省规定的标准建设配套养老服务设施，
依指定依据办理
-/
def check_c46b76b7736f_8 : Rule := ⟨.basis, "新建住宅区", "按照国家、本省规定的标准", "建设配套养老服务设施"⟩
theorem rule_c46b76b7736f_8 (e : Evidence) :
    review check_c46b76b7736f_8 e = .complete ↔ fulfilled check_c46b76b7736f_8 e :=
  complete_iff check_c46b76b7736f_8 e
example : tests check_c46b76b7736f_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第三十二条（节选）　受理投诉、举报的有关部门应当向社会公开不文明行为投诉举报方式、受理程序和办结时限，
社会公开
-/
def check_eb4b1286092b_32 : Rule := ⟨.publicNotice, "受理投诉、举报的有关部门", "向社会", "公开不文明行为投诉举报方式、受理程序和办结时限"⟩
theorem rule_eb4b1286092b_32 (e : Evidence) :
    review check_eb4b1286092b_32 e = .complete ↔ fulfilled check_eb4b1286092b_32 e :=
  complete_iff check_eb4b1286092b_32 e
example : tests check_eb4b1286092b_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第三十五条（节选）　经营者应当及时清运经营活动产生的垃圾，
及时办理
-/
def check_9205a9b4e796_35 : Rule := ⟨.time, "经营者", "及时", "清运经营活动产生的垃圾"⟩
theorem rule_9205a9b4e796_35 (e : Evidence) :
    review check_9205a9b4e796_35 e = .complete ↔ fulfilled check_9205a9b4e796_35 e :=
  complete_iff check_9205a9b4e796_35 e
example : tests check_9205a9b4e796_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第二十三条（节选）　属于严重事故隐患的，应当立即书面告知电梯使用单位暂停使用电梯，
立即办理
-/
def check_088736a29cc9_23 : Rule := ⟨.time, "属于严重事故隐患的，", "立即", "书面告知电梯使用单位暂停使用电梯"⟩
theorem rule_088736a29cc9_23 (e : Evidence) :
    review check_088736a29cc9_23 e = .complete ↔ fulfilled check_088736a29cc9_23 e :=
  complete_iff check_088736a29cc9_23 e
example : tests check_088736a29cc9_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第三十二条（节选）　贾鲁河流域内经依法批准的建设工程项目，施工结束后，建设单位应当及时清理施工场地，
及时办理
-/
def check_d6b620e80e3c_32 : Rule := ⟨.time, "贾鲁河流域内经依法批准的建设工程项目，施工结束后，建设单位", "及时", "清理施工场地"⟩
theorem rule_d6b620e80e3c_32 (e : Evidence) :
    review check_d6b620e80e3c_32 e = .complete ↔ fulfilled check_d6b620e80e3c_32 e :=
  complete_iff check_d6b620e80e3c_32 e
example : tests check_d6b620e80e3c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
