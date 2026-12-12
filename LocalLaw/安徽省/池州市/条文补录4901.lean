import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第十七条（节选）　市和县、区人民政府应当整合水、电、气过户等配套服务，实现一次受理、同步办理。不动产登记机构应当加强与有关部门协作，实现登记、交易、办税等一窗受理、并行办理、涉企登记当日办结，查封登记、异议登记即时办结，推行不动产登记费税一次收缴。
两项义务分句核对
-/
def check_61756dabb70e_17 : Rule :=
  ⟨⟨"市和县、区人民政府", .must, "整合水、电、气过户等配套服务，实现一次受理、同步办理"⟩, ⟨"不动产登记机构", .must, "加强与有关部门协作，实现登记、交易、办税等一窗受理、并行办理、涉企登记当日办结，查封登记、异议登记即时办结，推行不动产登记费税一次收缴"⟩⟩
theorem rule_61756dabb70e_17 (e : Evidence) :
    review check_61756dabb70e_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_61756dabb70e_17.first = .yes ∧ e.happened true check_61756dabb70e_17.first = desired .must) ∧
      (e.applies false check_61756dabb70e_17.second = .yes ∧ e.happened false check_61756dabb70e_17.second = desired .must) :=
  both_iff check_61756dabb70e_17 e
example : tests check_61756dabb70e_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第二十六条（节选）　建设单位应当在销售物业前通过政府公共资源交易平台或者其他公开招投标的方式，选聘物业服务企业实施前期物业管理。建设单位应当与选聘的物业服务企业签订书面的前期物业服务合同，对前期物业管理的内容予以约定。
两项义务分句核对
-/
def check_d5f2004d02a6_26 : Rule :=
  ⟨⟨"建设单位", .must, "在销售物业前通过政府公共资源交易平台或者其他公开招投标的方式，选聘物业服务企业实施前期物业管理"⟩, ⟨"建设单位", .must, "与选聘的物业服务企业签订书面的前期物业服务合同，对前期物业管理的内容予以约定"⟩⟩
theorem rule_d5f2004d02a6_26 (e : Evidence) :
    review check_d5f2004d02a6_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d5f2004d02a6_26.first = .yes ∧ e.happened true check_d5f2004d02a6_26.first = desired .must) ∧
      (e.applies false check_d5f2004d02a6_26.second = .yes ∧ e.happened false check_d5f2004d02a6_26.second = desired .must) :=
  both_iff check_d5f2004d02a6_26 e
example : tests check_d5f2004d02a6_26 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
