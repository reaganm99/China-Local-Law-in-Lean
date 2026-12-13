import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第六十四条（节选）　企业违反法律、法规和本条例的规定，解除依法行使职权的职工代表、职工董事、职工监事和工会工作人员劳动合同的，由县级以上人民政府劳动和社会保障行政部门责令改正；
责令改正事项核对
-/
def check_441b8cf717e2_64 : Rule :=
  ⟨"企业违反法律、法规和本条例的规定，解除依法行使职权的职工代表、职工董事、职工监事和工会工作人员劳动合同的", "县级以上人民政府劳动和社会保障行政部门", "改正", .unspecified⟩
theorem rule_441b8cf717e2_64 (e : Evidence) :
    review check_441b8cf717e2_64 e = .matched ↔ confirmed check_441b8cf717e2_64 e :=
  matched_iff check_441b8cf717e2_64 e
example : tests check_441b8cf717e2_64 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第五十七条（节选）　违反本条例规定，城市市容维护责任人未履行维护管理责任的，由城市管理部门或者街道办事处、镇人民政府责令改正，
责令改正事项核对
-/
def check_62465ef20e47_57 : Rule :=
  ⟨"违反本条例规定，城市市容维护责任人未履行维护管理责任的", "城市管理部门或者街道办事处、镇人民政府", "改正", .unspecified⟩
theorem rule_62465ef20e47_57 (e : Evidence) :
    review check_62465ef20e47_57 e = .matched ↔ confirmed check_62465ef20e47_57 e :=
  matched_iff check_62465ef20e47_57 e
example : tests check_62465ef20e47_57 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
