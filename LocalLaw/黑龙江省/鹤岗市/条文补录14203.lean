import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第三条（节选）　本办法所称公厕，是指供社会公众使用的厕所，包括道路沿线、公园、广场、旅游景区等对外开放区域独立建设的公共厕所和车站、文化体育场所、商业网点、加油（气）站等公共建筑附设的公共厕所。
本法规术语与完整定义的双向比对
-/
def check_1f9db7944e8a_3 : Rule :=
  ⟨"公厕", "供社会公众使用的厕所，包括道路沿线、公园、广场、旅游景区等对外开放区域独立建设的公共厕所和车站、文化体育场所、商业网点、加油（气）站等公共建筑附设的公共厕所"⟩
theorem rule_1f9db7944e8a_3 (e : Review) :
    assess check_1f9db7944e8a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1f9db7944e8a_3.term = .yes ∧
      ((e.description check_1f9db7944e8a_3.meaning = .yes ∧ e.usage check_1f9db7944e8a_3.term = .no) ∨
       (e.description check_1f9db7944e8a_3.meaning = .no ∧ e.usage check_1f9db7944e8a_3.term = .yes)) :=
  conflict_iff check_1f9db7944e8a_3 e
example : tests check_1f9db7944e8a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第十五条（节选）　本条例所称祭祀是指对逝者进行的追悼、安葬、葬后祭奠和悼念等活动。
本法规术语与完整定义的双向比对
-/
def check_c876273e193c_15 : Rule :=
  ⟨"祭祀", "对逝者进行的追悼、安葬、葬后祭奠和悼念等活动"⟩
theorem rule_c876273e193c_15 (e : Review) :
    assess check_c876273e193c_15 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c876273e193c_15.term = .yes ∧
      ((e.description check_c876273e193c_15.meaning = .yes ∧ e.usage check_c876273e193c_15.term = .no) ∨
       (e.description check_c876273e193c_15.meaning = .no ∧ e.usage check_c876273e193c_15.term = .yes)) :=
  conflict_iff check_c876273e193c_15 e
example : tests check_c876273e193c_15 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
