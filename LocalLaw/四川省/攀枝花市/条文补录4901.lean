import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第十七条（节选）　临街商业性场所的经营者应当履行城乡环境综合治理责任人责任，在规定的经营场所内经营，不得占道经营或者超出门窗、外墙摆放影响市容市貌的物品。
先义务后禁止分句核对
-/
def check_f6dbdcda5567_17 : Rule :=
  ⟨⟨"临街商业性场所的经营者", .must, "履行城乡环境综合治理责任人责任，在规定的经营场所内经营"⟩, ⟨"临街商业性场所的经营者", .mustNot, "占道经营或者超出门窗、外墙摆放影响市容市貌的物品"⟩⟩
theorem rule_f6dbdcda5567_17 (e : Evidence) :
    review check_f6dbdcda5567_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f6dbdcda5567_17.first = .yes ∧ e.happened true check_f6dbdcda5567_17.first = desired .must) ∧
      (e.applies false check_f6dbdcda5567_17.second = .yes ∧ e.happened false check_f6dbdcda5567_17.second = desired .mustNot) :=
  both_iff check_f6dbdcda5567_17 e
example : tests check_f6dbdcda5567_17 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第六十三条（节选）　安宁河流域县级以上地方人民政府及其有关部门应当与相邻同级人民政府及其有关部门建立信息通报机制，健全安宁河流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，加强水质、水量等监测，提高特征污染物等监测能力，实现信息共享，开展安宁河流域保护和治理情况联合巡查，适时召开联席会议，协调推进安宁河流域保护相关重点工作。安宁河流域县级以上地方人民政府及其自然资源、生态环境、水行政等主管部门应当加强与相邻同级人民政府及其有关部门在安宁河流域自然资源破坏、生态环境污染、生态系统损害等方面的行政执法联动响应与协作，建立联合执法机制，对跨行政区域、生态敏感区域以及重大违法案件，依法开展联合执法，统一执法程序、裁量基准、处罚标准，协同做好安宁河流域水污染、土壤污染、固体废物污染、大气污染等的防治。
两项义务分句核对
-/
def check_bfeb50896226_63 : Rule :=
  ⟨⟨"安宁河流域县级以上地方人民政府及其有关部门", .must, "与相邻同级人民政府及其有关部门建立信息通报机制，健全安宁河流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，加强水质、水量等监测，提高特征污染物等监测能力，实现信息共享，开展安宁河流域保护和治理情况联合巡查，适时召开联席会议，协调推进安宁河流域保护相关重点工作"⟩, ⟨"安宁河流域县级以上地方人民政府及其自然资源、生态环境、水行政等主管部门", .must, "加强与相邻同级人民政府及其有关部门在安宁河流域自然资源破坏、生态环境污染、生态系统损害等方面的行政执法联动响应与协作，建立联合执法机制，对跨行政区域、生态敏感区域以及重大违法案件，依法开展联合执法，统一执法程序、裁量基准、处罚标准，协同做好安宁河流域水污染、土壤污染、固体废物污染、大气污染等的防治"⟩⟩
theorem rule_bfeb50896226_63 (e : Evidence) :
    review check_bfeb50896226_63 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bfeb50896226_63.first = .yes ∧ e.happened true check_bfeb50896226_63.first = desired .must) ∧
      (e.applies false check_bfeb50896226_63.second = .yes ∧ e.happened false check_bfeb50896226_63.second = desired .must) :=
  both_iff check_bfeb50896226_63 e
example : tests check_bfeb50896226_63 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
