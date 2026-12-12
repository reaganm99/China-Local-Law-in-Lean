import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第十七条（节选）　历史建筑发生损毁危险的，保护责任人应当及时采取保护措施，
及时办理
-/
def check_7f35c026810a_17 : Rule := ⟨.time, "历史建筑发生损毁危险的，保护责任人", "及时", "采取保护措施"⟩
theorem rule_7f35c026810a_17 (e : Evidence) :
    review check_7f35c026810a_17 e = .complete ↔ fulfilled check_7f35c026810a_17 e :=
  complete_iff check_7f35c026810a_17 e
example : tests check_7f35c026810a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第二十条（节选）　历史建筑保护责任人应当及时收集、保护散落的历史建筑构件。
及时办理
-/
def check_7f35c026810a_20 : Rule := ⟨.time, "历史建筑保护责任人", "及时", "收集、保护散落的历史建筑构件"⟩
theorem rule_7f35c026810a_20 (e : Evidence) :
    review check_7f35c026810a_20 e = .complete ↔ fulfilled check_7f35c026810a_20 e :=
  complete_iff check_7f35c026810a_20 e
example : tests check_7f35c026810a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第八条（节选）　生态环境主管部门和其他负有固体废物污染环境防治监督管理职责的部门应当及时处理并对举报人的相关信息予以保密；
及时办理
-/
def check_d6def982a399_8 : Rule := ⟨.time, "生态环境主管部门和其他负有固体废物污染环境防治监督管理职责的部门", "及时", "处理并对举报人的相关信息予以保密"⟩
theorem rule_d6def982a399_8 (e : Evidence) :
    review check_d6def982a399_8 e = .complete ↔ fulfilled check_d6def982a399_8 e :=
  complete_iff check_d6def982a399_8 e
example : tests check_d6def982a399_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第十二条（节选）　生活垃圾收集、运输单位应当按照国家和省有关规定做好及时清运、分类处理等相关工作。
依指定依据办理
-/
def check_d6def982a399_12 : Rule := ⟨.basis, "生活垃圾收集、运输单位", "按照国家和省有关规定", "做好及时清运、分类处理等相关工作"⟩
theorem rule_d6def982a399_12 (e : Evidence) :
    review check_d6def982a399_12 e = .complete ↔ fulfilled check_d6def982a399_12 e :=
  complete_iff check_d6def982a399_12 e
example : tests check_d6def982a399_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第十四条（节选）　装修垃圾管理责任人应当按照国家和省有关规定做好装修垃圾的临时堆放、联系清运等管理工作。
依指定依据办理
-/
def check_d6def982a399_14 : Rule := ⟨.basis, "装修垃圾管理责任人", "按照国家和省有关规定", "做好装修垃圾的临时堆放、联系清运等管理工作"⟩
theorem rule_d6def982a399_14 (e : Evidence) :
    review check_d6def982a399_14 e = .complete ↔ fulfilled check_d6def982a399_14 e :=
  complete_iff check_d6def982a399_14 e
example : tests check_d6def982a399_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第二十条（节选）　从事畜禽规模养殖应当及时收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物。
及时办理
-/
def check_d6def982a399_20 : Rule := ⟨.time, "从事畜禽规模养殖", "及时", "收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物"⟩
theorem rule_d6def982a399_20 (e : Evidence) :
    review check_d6def982a399_20 e = .complete ↔ fulfilled check_d6def982a399_20 e :=
  complete_iff check_d6def982a399_20 e
example : tests check_d6def982a399_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第二十六条（节选）　现有设施设置不符合规范的，县级以上人民政府市政管理部门应当会同有关部门制定改造方案，
会同办理
-/
def check_61f000019b6e_26 : Rule := ⟨.joint, "现有设施设置不符合规范的，县级以上人民政府市政管理部门", "会同有关部门", "制定改造方案"⟩
theorem rule_61f000019b6e_26 (e : Evidence) :
    review check_61f000019b6e_26 e = .complete ↔ fulfilled check_61f000019b6e_26 e :=
  complete_iff check_61f000019b6e_26 e
example : tests check_61f000019b6e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第二十八条（节选）　经批准临时占用人行道举办文化、商业等活动的，活动结束，应当及时清除临时设施、清理场地。
及时办理
-/
def check_61f000019b6e_28 : Rule := ⟨.time, "经批准临时占用人行道举办文化、商业等活动的，活动结束，", "及时", "清除临时设施、清理场地"⟩
theorem rule_61f000019b6e_28 (e : Evidence) :
    review check_61f000019b6e_28 e = .complete ↔ fulfilled check_61f000019b6e_28 e :=
  complete_iff check_61f000019b6e_28 e
example : tests check_61f000019b6e_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第三十八条（节选）　建设工程竣工后，应当及时拆除工地围挡等临时设施，
及时办理
-/
def check_61f000019b6e_38 : Rule := ⟨.time, "建设工程竣工后，", "及时", "拆除工地围挡等临时设施"⟩
theorem rule_61f000019b6e_38 (e : Evidence) :
    review check_61f000019b6e_38 e = .complete ↔ fulfilled check_61f000019b6e_38 e :=
  complete_iff check_61f000019b6e_38 e
example : tests check_61f000019b6e_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第十五条（节选）　相关责任单位应当及时对城市湖泊中的漂浮物进行清理。
及时办理
-/
def check_a29c84314523_15 : Rule := ⟨.time, "相关责任单位", "及时", "对城市湖泊中的漂浮物进行清理"⟩
theorem rule_a29c84314523_15 (e : Evidence) :
    review check_a29c84314523_15 e = .complete ↔ fulfilled check_a29c84314523_15 e :=
  complete_iff check_a29c84314523_15 e
example : tests check_a29c84314523_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第二十三条（节选）　施工结束后应当及时清理场地、恢复原状。
及时办理
-/
def check_a29c84314523_23 : Rule := ⟨.time, "施工结束后", "及时", "清理场地、恢复原状"⟩
theorem rule_a29c84314523_23 (e : Evidence) :
    review check_a29c84314523_23 e = .complete ↔ fulfilled check_a29c84314523_23 e :=
  complete_iff check_a29c84314523_23 e
example : tests check_a29c84314523_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第六条（节选）　城市中的单位和有劳动能力的公民，应当依照国家、省有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_f39c8fc309c3_6 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民，", "依照国家、省有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_f39c8fc309c3_6 (e : Evidence) :
    review check_f39c8fc309c3_6 e = .complete ↔ fulfilled check_f39c8fc309c3_6 e :=
  complete_iff check_f39c8fc309c3_6 e
example : tests check_f39c8fc309c3_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第二十一条（节选）　确实无法避让的，在设计或者施工前，管线管理单位应当会同城市绿化主管部门确定并采取保护措施。
会同办理
-/
def check_f39c8fc309c3_21 : Rule := ⟨.joint, "确实无法避让的，在设计或者施工前，管线管理单位", "会同城市绿化主管部门", "确定并采取保护措施"⟩
theorem rule_f39c8fc309c3_21 (e : Evidence) :
    review check_f39c8fc309c3_21 e = .complete ↔ fulfilled check_f39c8fc309c3_21 e :=
  complete_iff check_f39c8fc309c3_21 e
example : tests check_f39c8fc309c3_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第五条（节选）　报刊、广播电视、网络媒体等应当及时无偿发布公安机关交通管理、气象等部门提供的城市道路通行管理措施、实时路况、气象预警等交通信息。
及时办理
-/
def check_b8255bb92e67_5 : Rule := ⟨.time, "报刊、广播电视、网络媒体等", "及时", "无偿发布公安机关交通管理、气象等部门提供的城市道路通行管理措施、实时路况、气象预警等交通信息"⟩
theorem rule_b8255bb92e67_5 (e : Evidence) :
    review check_b8255bb92e67_5 e = .complete ↔ fulfilled check_b8255bb92e67_5 e :=
  complete_iff check_b8255bb92e67_5 e
example : tests check_b8255bb92e67_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
