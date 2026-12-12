import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第十一条（节选）　城乡规划主管部门可以依照城市规划布局，逐步建立规划管理单元模式，加强规划管理单元的控制性详细规划编制。
许可条件与完整事项
-/
def check_751fefcb07a5_11 : Rule := ⟨.may, none, some "城乡规划主管部门", .none, "依照城市规划布局，逐步建立规划管理单元模式，加强规划管理单元的控制性详细规划编制"⟩
theorem rule_751fefcb07a5_11 (e : Evidence) :
    review check_751fefcb07a5_11 e = .allowed ↔ established check_751fefcb07a5_11 e :=
  established_iff check_751fefcb07a5_11 e
example : tests check_751fefcb07a5_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第二十八条（节选）　建设项目需要分期建设的，城乡规划主管部门可以根据建设单位的申请，分期核发建设工程规划许可证。
许可条件与完整事项
-/
def check_751fefcb07a5_28 : Rule := ⟨.may, some "建设项目需要分期建设的", some "城乡规划主管部门", .none, "根据建设单位的申请，分期核发建设工程规划许可证"⟩
theorem rule_751fefcb07a5_28 (e : Evidence) :
    review check_751fefcb07a5_28 e = .allowed ↔ established check_751fefcb07a5_28 e :=
  established_iff check_751fefcb07a5_28 e
example : tests check_751fefcb07a5_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第十三条（节选）　市市容环境卫生行政主管部门可以会同自然资源和规划、住房城乡建设、水利、卫生健康等有关部门，根据国家、省城市容貌标准，制定本行政区域的城市容貌标准，经市人民政府批准后公布实施。
许可条件与完整事项
-/
def check_9835f3a0e0aa_13 : Rule := ⟨.may, none, some "市市容环境卫生行政主管部门", .none, "会同自然资源和规划、住房城乡建设、水利、卫生健康等有关部门，根据国家、省城市容貌标准，制定本行政区域的城市容貌标准，经市人民政府批准后公布实施"⟩
theorem rule_9835f3a0e0aa_13 (e : Evidence) :
    review check_9835f3a0e0aa_13 e = .allowed ↔ established check_9835f3a0e0aa_13 e :=
  established_iff check_9835f3a0e0aa_13 e
example : tests check_9835f3a0e0aa_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第三十二条（节选）　单位和个人具备相应条件和能力的，可以兴办城市生活垃圾清扫、收集、运输、无害化处理专业性服务企业，实行有偿服务。
许可条件与完整事项
-/
def check_9835f3a0e0aa_32 : Rule := ⟨.may, some "单位和个人具备相应条件和能力的", none, .none, "兴办城市生活垃圾清扫、收集、运输、无害化处理专业性服务企业，实行有偿服务"⟩
theorem rule_9835f3a0e0aa_32 (e : Evidence) :
    review check_9835f3a0e0aa_32 e = .allowed ↔ established check_9835f3a0e0aa_32 e :=
  established_iff check_9835f3a0e0aa_32 e
example : tests check_9835f3a0e0aa_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
