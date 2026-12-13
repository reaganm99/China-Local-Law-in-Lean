import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第十六条（节选）　城市轨道交通工程建设需要占用或者挖掘城市道路，迁改管线、设施，占用城市绿化用地，以及涉及文物管理的，依照有关法律、法规规定执行。
按明文援引核对办理
-/
def check_8bb90a4ad258_16 : Rule :=
  ⟨"城市轨道交通工程建设需要占用或者挖掘城市道路，迁改管线、设施，占用城市绿化用地，以及涉及文物管理的，", "依照", "有关法律、法规规定", "执行", .direct⟩
theorem rule_8bb90a4ad258_16 (e : Evidence) :
    review check_8bb90a4ad258_16 e = success check_8bb90a4ad258_16.mode ↔
    e.scope check_8bb90a4ad258_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8bb90a4ad258_16.authority = .yes ∧ e.version check_8bb90a4ad258_16.authority = .yes ∧
    route check_8bb90a4ad258_16 e = .yes ∧ e.performed check_8bb90a4ad258_16.act = .yes ∧
    e.conformity check_8bb90a4ad258_16.authority check_8bb90a4ad258_16.act = .yes :=
  success_iff check_8bb90a4ad258_16 e
example : tests check_8bb90a4ad258_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第十九条（节选）　因地质条件或者其他特殊情况，需要调整保护区具体范围的，按照本条前款规定划定、批准、公布。
按明文援引核对办理
-/
def check_8bb90a4ad258_19 : Rule :=
  ⟨"因地质条件或者其他特殊情况，需要调整保护区具体范围的，", "按照", "本条前款规定", "划定、批准、公布", .direct⟩
theorem rule_8bb90a4ad258_19 (e : Evidence) :
    review check_8bb90a4ad258_19 e = success check_8bb90a4ad258_19.mode ↔
    e.scope check_8bb90a4ad258_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8bb90a4ad258_19.authority = .yes ∧ e.version check_8bb90a4ad258_19.authority = .yes ∧
    route check_8bb90a4ad258_19 e = .yes ∧ e.performed check_8bb90a4ad258_19.act = .yes ∧
    e.conformity check_8bb90a4ad258_19.authority check_8bb90a4ad258_19.act = .yes :=
  success_iff check_8bb90a4ad258_19 e
example : tests check_8bb90a4ad258_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第三十五条（节选）　本规定中的行政审批事项，市人民政府规定进行联合审批的，按照市人民政府的规定执行。
按明文援引核对办理
-/
def check_8b7cb6ae18ec_35 : Rule :=
  ⟨"本规定中的行政审批事项，市人民政府规定进行联合审批的，", "按照", "市人民政府的规定", "执行", .direct⟩
theorem rule_8b7cb6ae18ec_35 (e : Evidence) :
    review check_8b7cb6ae18ec_35 e = success check_8b7cb6ae18ec_35.mode ↔
    e.scope check_8b7cb6ae18ec_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8b7cb6ae18ec_35.authority = .yes ∧ e.version check_8b7cb6ae18ec_35.authority = .yes ∧
    route check_8b7cb6ae18ec_35 e = .yes ∧ e.performed check_8b7cb6ae18ec_35.act = .yes ∧
    e.conformity check_8b7cb6ae18ec_35.authority check_8b7cb6ae18ec_35.act = .yes :=
  success_iff check_8b7cb6ae18ec_35 e
example : tests check_8b7cb6ae18ec_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第十三条（节选）　河道管理范围内的土地确权，由国土资源行政主管部门按照国家有关规定办理。
按明文援引核对办理
-/
def check_1011717703fe_13 : Rule :=
  ⟨"河道管理范围内的土地确权，由国土资源行政主管部门", "按照", "国家有关规定", "办理", .direct⟩
theorem rule_1011717703fe_13 (e : Evidence) :
    review check_1011717703fe_13 e = success check_1011717703fe_13.mode ↔
    e.scope check_1011717703fe_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1011717703fe_13.authority = .yes ∧ e.version check_1011717703fe_13.authority = .yes ∧
    route check_1011717703fe_13 e = .yes ∧ e.performed check_1011717703fe_13.act = .yes ∧
    e.conformity check_1011717703fe_13.authority check_1011717703fe_13.act = .yes :=
  success_iff check_1011717703fe_13 e
example : tests check_1011717703fe_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第三十六条（节选）　社会信用主体失信信息披露期限依照有关规定执行。
按明文援引核对办理
-/
def check_94544702489d_36 : Rule :=
  ⟨"社会信用主体失信信息披露期限", "依照", "有关规定", "执行", .direct⟩
theorem rule_94544702489d_36 (e : Evidence) :
    review check_94544702489d_36 e = success check_94544702489d_36.mode ↔
    e.scope check_94544702489d_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_94544702489d_36.authority = .yes ∧ e.version check_94544702489d_36.authority = .yes ∧
    route check_94544702489d_36 e = .yes ∧ e.performed check_94544702489d_36.act = .yes ∧
    e.conformity check_94544702489d_36.authority check_94544702489d_36.act = .yes :=
  success_iff check_94544702489d_36 e
example : tests check_94544702489d_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
