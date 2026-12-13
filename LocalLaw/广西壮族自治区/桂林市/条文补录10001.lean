import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第三条（节选）　喀斯特景观资源可持续利用应当坚持以人为本、保护优先、创新驱动、多元参与的原则。
义务限定核对·原则要求
-/
def check_1b515a7a18f3_3 : Rule :=
  ⟨"喀斯特景观资源可持续利用应当", .principle, "坚持以人为本、保护优先、创新驱动、多元参与的原则"⟩
theorem rule_1b515a7a18f3_3 (e : Evidence) :
    (review check_1b515a7a18f3_3 e = .matched ↔
      e.scope check_1b515a7a18f3_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_1b515a7a18f3_3.conduct = .yes ∧ e.qualification check_1b515a7a18f3_3.aspect check_1b515a7a18f3_3.conduct = .yes) ∧
    (review check_1b515a7a18f3_3 e = .wrongQualification ↔
      e.scope check_1b515a7a18f3_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_1b515a7a18f3_3.conduct = .yes ∧ e.qualification check_1b515a7a18f3_3.aspect check_1b515a7a18f3_3.conduct = .no) :=
  outcomes check_1b515a7a18f3_3 e
example : tests check_1b515a7a18f3_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第二十一条（节选）　市、县级人民政府市容环境卫生行政主管部门应当会同相关行政主管部门，根据本条例、城市总体规划和城市容貌标准的要求，编制户外广告设施设置专项规划和技术规范，经本级人民政府批准后公布实施。
义务限定核对·共同参与
-/
def check_ce749d8b58c7_21 : Rule :=
  ⟨"市、县级人民政府市容环境卫生行政主管部门应当", .joint, "会同相关行政主管部门，根据本条例、城市总体规划和城市容貌标准的要求，编制户外广告设施设置专项规划和技术规范，经本级人民政府批准后公布实施"⟩
theorem rule_ce749d8b58c7_21 (e : Evidence) :
    (review check_ce749d8b58c7_21 e = .matched ↔
      e.scope check_ce749d8b58c7_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_ce749d8b58c7_21.conduct = .yes ∧ e.qualification check_ce749d8b58c7_21.aspect check_ce749d8b58c7_21.conduct = .yes) ∧
    (review check_ce749d8b58c7_21 e = .wrongQualification ↔
      e.scope check_ce749d8b58c7_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_ce749d8b58c7_21.conduct = .yes ∧ e.qualification check_ce749d8b58c7_21.aspect check_ce749d8b58c7_21.conduct = .no) :=
  outcomes check_ce749d8b58c7_21 e
example : tests check_ce749d8b58c7_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第二十四条（节选）　红色旅游景区景点为旅游者提供展陈游览、景观游览、体验游览、游览解说等服务，其展陈内容和解说词应当依法经红色资源管理部门审查。
义务限定核对·依据或标准
-/
def check_21f5f5333ce7_24 : Rule :=
  ⟨"红色旅游景区景点为旅游者提供展陈游览、景观游览、体验游览、游览解说等服务，其展陈内容和解说词应当", .basis, "依法经红色资源管理部门审查"⟩
theorem rule_21f5f5333ce7_24 (e : Evidence) :
    (review check_21f5f5333ce7_24 e = .matched ↔
      e.scope check_21f5f5333ce7_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_21f5f5333ce7_24.conduct = .yes ∧ e.qualification check_21f5f5333ce7_24.aspect check_21f5f5333ce7_24.conduct = .yes) ∧
    (review check_21f5f5333ce7_24 e = .wrongQualification ↔
      e.scope check_21f5f5333ce7_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_21f5f5333ce7_24.conduct = .yes ∧ e.qualification check_21f5f5333ce7_24.aspect check_21f5f5333ce7_24.conduct = .no) :=
  outcomes check_21f5f5333ce7_24 e
example : tests check_21f5f5333ce7_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
