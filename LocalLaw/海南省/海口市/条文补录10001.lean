import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第三十五条（节选）　对重要的不同意见应当在审议结果报告中予以说明。
义务限定核对·时间地点或场合
-/
def check_8857ef91bd5b_35 : Rule :=
  ⟨"对重要的不同意见应当", .occasion, "在审议结果报告中予以说明"⟩
theorem rule_8857ef91bd5b_35 (e : Evidence) :
    (review check_8857ef91bd5b_35 e = .matched ↔
      e.scope check_8857ef91bd5b_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_8857ef91bd5b_35.conduct = .yes ∧ e.qualification check_8857ef91bd5b_35.aspect check_8857ef91bd5b_35.conduct = .yes) ∧
    (review check_8857ef91bd5b_35 e = .wrongQualification ↔
      e.scope check_8857ef91bd5b_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_8857ef91bd5b_35.conduct = .yes ∧ e.qualification check_8857ef91bd5b_35.aspect check_8857ef91bd5b_35.conduct = .no) :=
  outcomes check_8857ef91bd5b_35 e
example : tests check_8857ef91bd5b_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第三十二条（节选）　驾驶员、乘务员应当按照价格主管部门核定的收费标准计收车费，并使用税务部门统一监制的车票。
义务限定核对·依据或标准
-/
def check_11d0d8697cc2_32 : Rule :=
  ⟨"驾驶员、乘务员应当", .basis, "按照价格主管部门核定的收费标准计收车费，并使用税务部门统一监制的车票"⟩
theorem rule_11d0d8697cc2_32 (e : Evidence) :
    (review check_11d0d8697cc2_32 e = .matched ↔
      e.scope check_11d0d8697cc2_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_11d0d8697cc2_32.conduct = .yes ∧ e.qualification check_11d0d8697cc2_32.aspect check_11d0d8697cc2_32.conduct = .yes) ∧
    (review check_11d0d8697cc2_32 e = .wrongQualification ↔
      e.scope check_11d0d8697cc2_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_11d0d8697cc2_32.conduct = .yes ∧ e.qualification check_11d0d8697cc2_32.aspect check_11d0d8697cc2_32.conduct = .no) :=
  outcomes check_11d0d8697cc2_32 e
example : tests check_11d0d8697cc2_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第十八条（节选）　志愿服务组织招募志愿者应当通过国务院民政部门指定的志愿服务信息系统或者其他适当方式，真实、准确、完整地公布志愿服务项目的相关信息，并告知志愿服务过程中可能出现的风险以及拟采取的保护措施。
义务限定核对·行为方式
-/
def check_fd2b0c6a2d57_18 : Rule :=
  ⟨"志愿服务组织招募志愿者应当", .means, "通过国务院民政部门指定的志愿服务信息系统或者其他适当方式，真实、准确、完整地公布志愿服务项目的相关信息，并告知志愿服务过程中可能出现的风险以及拟采取的保护措施"⟩
theorem rule_fd2b0c6a2d57_18 (e : Evidence) :
    (review check_fd2b0c6a2d57_18 e = .matched ↔
      e.scope check_fd2b0c6a2d57_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_fd2b0c6a2d57_18.conduct = .yes ∧ e.qualification check_fd2b0c6a2d57_18.aspect check_fd2b0c6a2d57_18.conduct = .yes) ∧
    (review check_fd2b0c6a2d57_18 e = .wrongQualification ↔
      e.scope check_fd2b0c6a2d57_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_fd2b0c6a2d57_18.conduct = .yes ∧ e.qualification check_fd2b0c6a2d57_18.aspect check_fd2b0c6a2d57_18.conduct = .no) :=
  outcomes check_fd2b0c6a2d57_18 e
example : tests check_fd2b0c6a2d57_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第三条（节选）　科普工作应当坚持政府推动、社会支持、全民参与的原则，针对不同对象，因地制宜，采取多种形式进行。
义务限定核对·原则要求
-/
def check_beea3571e9a6_3 : Rule :=
  ⟨"科普工作应当", .principle, "坚持政府推动、社会支持、全民参与的原则，针对不同对象，因地制宜，采取多种形式进行"⟩
theorem rule_beea3571e9a6_3 (e : Evidence) :
    (review check_beea3571e9a6_3 e = .matched ↔
      e.scope check_beea3571e9a6_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_beea3571e9a6_3.conduct = .yes ∧ e.qualification check_beea3571e9a6_3.aspect check_beea3571e9a6_3.conduct = .yes) ∧
    (review check_beea3571e9a6_3 e = .wrongQualification ↔
      e.scope check_beea3571e9a6_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_beea3571e9a6_3.conduct = .yes ∧ e.qualification check_beea3571e9a6_3.aspect check_beea3571e9a6_3.conduct = .no) :=
  outcomes check_beea3571e9a6_3 e
example : tests check_beea3571e9a6_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
