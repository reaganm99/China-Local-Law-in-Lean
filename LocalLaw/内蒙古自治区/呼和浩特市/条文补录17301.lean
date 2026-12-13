import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第二条（节选）　本条例所称房屋使用安全管理是指房屋使用过程中的检查、维护、安全鉴定、维修改造以及因使用不当、改变用途和结构等因素造成房屋安全隐患的治理。
地方用语在完整释义下的个案归类
-/
def check_c6254c05db57_2 : Rule :=
  ⟨"房屋使用安全管理", "房屋使用过程中的检查、维护、安全鉴定、维修改造以及因使用不当、改变用途和结构等因素造成房屋安全隐患的治理"⟩
theorem rule_c6254c05db57_2 (e : Review) :
    assess check_c6254c05db57_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c6254c05db57_2.term = .yes ∧
      ((e.description check_c6254c05db57_2.meaning = .yes ∧ e.usage check_c6254c05db57_2.term = .no) ∨
       (e.description check_c6254c05db57_2.meaning = .no ∧ e.usage check_c6254c05db57_2.term = .yes)) :=
  conflict_iff check_c6254c05db57_2 e
example : tests check_c6254c05db57_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第二条（节选）　本条例所称村庄是指农民居住和从事各种生产的聚居点。
地方用语在完整释义下的个案归类
-/
def check_5da3b8f500b4_2 : Rule :=
  ⟨"村庄", "农民居住和从事各种生产的聚居点"⟩
theorem rule_5da3b8f500b4_2 (e : Review) :
    assess check_5da3b8f500b4_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5da3b8f500b4_2.term = .yes ∧
      ((e.description check_5da3b8f500b4_2.meaning = .yes ∧ e.usage check_5da3b8f500b4_2.term = .no) ∨
       (e.description check_5da3b8f500b4_2.meaning = .no ∧ e.usage check_5da3b8f500b4_2.term = .yes)) :=
  conflict_iff check_5da3b8f500b4_2 e
example : tests check_5da3b8f500b4_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第二条（节选）　本条例所称燃气，是指供给城镇生产、生活使用的天然气、液化石油气、人工煤气等气体燃料的总称，不包括沼气、秸秆气、甲醇油等醇基燃料。
地方用语在完整释义下的个案归类
-/
def check_88d370355f8e_2 : Rule :=
  ⟨"燃气", "供给城镇生产、生活使用的天然气、液化石油气、人工煤气等气体燃料的总称，不包括沼气、秸秆气、甲醇油等醇基燃料"⟩
theorem rule_88d370355f8e_2 (e : Review) :
    assess check_88d370355f8e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_88d370355f8e_2.term = .yes ∧
      ((e.description check_88d370355f8e_2.meaning = .yes ∧ e.usage check_88d370355f8e_2.term = .no) ∨
       (e.description check_88d370355f8e_2.meaning = .no ∧ e.usage check_88d370355f8e_2.term = .yes)) :=
  conflict_iff check_88d370355f8e_2 e
example : tests check_88d370355f8e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
