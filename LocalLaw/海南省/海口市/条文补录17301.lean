import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第四十九条（节选）　本条例所称服务质量事件，是指出租汽车驾驶员在营运过程中，违反有关出租汽车服务国家标准中关于服务的规定，拒绝为特殊人群提供特殊服务，或者在机场、火车站等大型客流聚散地拒载、甩客、宰客、私揽他人同乘以及绕道多收费等行为，被曝光或者被投诉并经核实，社会影响较差的服务事件。
地方用语在完整释义下的个案归类
-/
def check_eb2336caf7cb_49 : Rule :=
  ⟨"服务质量事件", "出租汽车驾驶员在营运过程中，违反有关出租汽车服务国家标准中关于服务的规定，拒绝为特殊人群提供特殊服务，或者在机场、火车站等大型客流聚散地拒载、甩客、宰客、私揽他人同乘以及绕道多收费等行为，被曝光或者被投诉并经核实，社会影响较差的服务事件"⟩
theorem rule_eb2336caf7cb_49 (e : Review) :
    assess check_eb2336caf7cb_49 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eb2336caf7cb_49.term = .yes ∧
      ((e.description check_eb2336caf7cb_49.meaning = .yes ∧ e.usage check_eb2336caf7cb_49.term = .no) ∨
       (e.description check_eb2336caf7cb_49.meaning = .no ∧ e.usage check_eb2336caf7cb_49.term = .yes)) :=
  conflict_iff check_eb2336caf7cb_49 e
example : tests check_eb2336caf7cb_49 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第五十五条（节选）　本条例所称的公交客运服务设施，是指为城市公共汽车客运服务的停车场、保养场、首末站、途经站、换乘枢纽站、站务用房、候车亭、站台、站牌以及供配电等设施。
地方用语在完整释义下的个案归类
-/
def check_11d0d8697cc2_55 : Rule :=
  ⟨"公交客运服务设施", "为城市公共汽车客运服务的停车场、保养场、首末站、途经站、换乘枢纽站、站务用房、候车亭、站台、站牌以及供配电等设施"⟩
theorem rule_11d0d8697cc2_55 (e : Review) :
    assess check_11d0d8697cc2_55 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_11d0d8697cc2_55.term = .yes ∧
      ((e.description check_11d0d8697cc2_55.meaning = .yes ∧ e.usage check_11d0d8697cc2_55.term = .no) ∨
       (e.description check_11d0d8697cc2_55.meaning = .no ∧ e.usage check_11d0d8697cc2_55.term = .yes)) :=
  conflict_iff check_11d0d8697cc2_55 e
example : tests check_11d0d8697cc2_55 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第三条（节选）　本办法所称城市黄线，是指对城市发展全局有影响的、城市规划中确定的、必须控制的城市基础设施用地的控制界线。
地方用语在完整释义下的个案归类
-/
def check_4d59b310d134_3 : Rule :=
  ⟨"城市黄线", "对城市发展全局有影响的、城市规划中确定的、必须控制的城市基础设施用地的控制界线"⟩
theorem rule_4d59b310d134_3 (e : Review) :
    assess check_4d59b310d134_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4d59b310d134_3.term = .yes ∧
      ((e.description check_4d59b310d134_3.meaning = .yes ∧ e.usage check_4d59b310d134_3.term = .no) ∨
       (e.description check_4d59b310d134_3.meaning = .no ∧ e.usage check_4d59b310d134_3.term = .yes)) :=
  conflict_iff check_4d59b310d134_3 e
example : tests check_4d59b310d134_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第三条（节选）　本条例所称城镇园林绿化，是指为了改善生态环境，美化生活环境，在城镇规划区范围内植树、种草、栽花、育苗，兴建和保护、管理各类绿地及其设施等活动。
地方用语在完整释义下的个案归类
-/
def check_3b0caa63b752_3 : Rule :=
  ⟨"城镇园林绿化", "为了改善生态环境，美化生活环境，在城镇规划区范围内植树、种草、栽花、育苗，兴建和保护、管理各类绿地及其设施等活动"⟩
theorem rule_3b0caa63b752_3 (e : Review) :
    assess check_3b0caa63b752_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3b0caa63b752_3.term = .yes ∧
      ((e.description check_3b0caa63b752_3.meaning = .yes ∧ e.usage check_3b0caa63b752_3.term = .no) ∨
       (e.description check_3b0caa63b752_3.meaning = .no ∧ e.usage check_3b0caa63b752_3.term = .yes)) :=
  conflict_iff check_3b0caa63b752_3 e
example : tests check_3b0caa63b752_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第三条（节选）　本办法所称爱国卫生工作，是指为改善卫生环境，倡导健康行为和生活方式，消除危害健康因素，预防和控制疾病，提高全民健康水平而开展的社会性、群众性卫生活动,包括健康教育与健康促进、环境卫生治理和病媒生物预防控制等工作。
地方用语在完整释义下的个案归类
-/
def check_6b5b02c7cf71_3 : Rule :=
  ⟨"爱国卫生工作", "为改善卫生环境，倡导健康行为和生活方式，消除危害健康因素，预防和控制疾病，提高全民健康水平而开展的社会性、群众性卫生活动,包括健康教育与健康促进、环境卫生治理和病媒生物预防控制等工作"⟩
theorem rule_6b5b02c7cf71_3 (e : Review) :
    assess check_6b5b02c7cf71_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6b5b02c7cf71_3.term = .yes ∧
      ((e.description check_6b5b02c7cf71_3.meaning = .yes ∧ e.usage check_6b5b02c7cf71_3.term = .no) ∨
       (e.description check_6b5b02c7cf71_3.meaning = .no ∧ e.usage check_6b5b02c7cf71_3.term = .yes)) :=
  conflict_iff check_6b5b02c7cf71_3 e
example : tests check_6b5b02c7cf71_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第三条（节选）　本条例所称革命历史文化，是指近代以来中国人民抵御外来侵略、维护国家主权、捍卫民族独立、争取人民自由和中国共产党领导中国人民进行革命、建设、改革所形成的，具有重要历史价值、纪念意义、教育意义的物质文化和精神文化。
地方用语在完整释义下的个案归类
-/
def check_b695aa2c037e_3 : Rule :=
  ⟨"革命历史文化", "近代以来中国人民抵御外来侵略、维护国家主权、捍卫民族独立、争取人民自由和中国共产党领导中国人民进行革命、建设、改革所形成的，具有重要历史价值、纪念意义、教育意义的物质文化和精神文化"⟩
theorem rule_b695aa2c037e_3 (e : Review) :
    assess check_b695aa2c037e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b695aa2c037e_3.term = .yes ∧
      ((e.description check_b695aa2c037e_3.meaning = .yes ∧ e.usage check_b695aa2c037e_3.term = .no) ∨
       (e.description check_b695aa2c037e_3.meaning = .no ∧ e.usage check_b695aa2c037e_3.term = .yes)) :=
  conflict_iff check_b695aa2c037e_3 e
example : tests check_b695aa2c037e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
