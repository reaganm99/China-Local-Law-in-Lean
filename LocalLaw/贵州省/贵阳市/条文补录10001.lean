import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第十四条（节选）　人防工程应当按照国家规定的工程等级标准和建设程序修建，确保工程质量。
义务限定核对·依据或标准
-/
def check_c198bf5948d9_14 : Rule :=
  ⟨"人防工程应当", .basis, "按照国家规定的工程等级标准和建设程序修建，确保工程质量"⟩
theorem rule_c198bf5948d9_14 (e : Evidence) :
    (review check_c198bf5948d9_14 e = .matched ↔
      e.scope check_c198bf5948d9_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_c198bf5948d9_14.conduct = .yes ∧ e.qualification check_c198bf5948d9_14.aspect check_c198bf5948d9_14.conduct = .yes) ∧
    (review check_c198bf5948d9_14 e = .wrongQualification ↔
      e.scope check_c198bf5948d9_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_c198bf5948d9_14.conduct = .yes ∧ e.qualification check_c198bf5948d9_14.aspect check_c198bf5948d9_14.conduct = .no) :=
  outcomes check_c198bf5948d9_14 e
example : tests check_c198bf5948d9_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第二十一条（节选）　实时动态信息系统应当符合相关标准，并接入停车场信息管理系统。
义务限定核对·依据或标准
-/
def check_c803c10c221d_21 : Rule :=
  ⟨"实时动态信息系统应当", .basis, "符合相关标准，并接入停车场信息管理系统"⟩
theorem rule_c803c10c221d_21 (e : Evidence) :
    (review check_c803c10c221d_21 e = .matched ↔
      e.scope check_c803c10c221d_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_c803c10c221d_21.conduct = .yes ∧ e.qualification check_c803c10c221d_21.aspect check_c803c10c221d_21.conduct = .yes) ∧
    (review check_c803c10c221d_21 e = .wrongQualification ↔
      e.scope check_c803c10c221d_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_c803c10c221d_21.conduct = .yes ∧ e.qualification check_c803c10c221d_21.aspect check_c803c10c221d_21.conduct = .no) :=
  outcomes check_c803c10c221d_21 e
example : tests check_c803c10c221d_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第二十四条（节选）　超计划加价水费应当专项用于开展城市节约用水工作、自来水设施建设和城市节约用水管理。
义务限定核对·用途限定
-/
def check_09ed195d39de_24 : Rule :=
  ⟨"超计划加价水费应当", .purpose, "专项用于开展城市节约用水工作、自来水设施建设和城市节约用水管理"⟩
theorem rule_09ed195d39de_24 (e : Evidence) :
    (review check_09ed195d39de_24 e = .matched ↔
      e.scope check_09ed195d39de_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_09ed195d39de_24.conduct = .yes ∧ e.qualification check_09ed195d39de_24.aspect check_09ed195d39de_24.conduct = .yes) ∧
    (review check_09ed195d39de_24 e = .wrongQualification ↔
      e.scope check_09ed195d39de_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_09ed195d39de_24.conduct = .yes ∧ e.qualification check_09ed195d39de_24.aspect check_09ed195d39de_24.conduct = .no) :=
  outcomes check_09ed195d39de_24 e
example : tests check_09ed195d39de_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第三十条（节选）　机动车驾驶人应当遵照执行。
义务限定核对·原则要求
-/
def check_660c78b131a2_30 : Rule :=
  ⟨"机动车驾驶人应当", .principle, "遵照执行"⟩
theorem rule_660c78b131a2_30 (e : Evidence) :
    (review check_660c78b131a2_30 e = .matched ↔
      e.scope check_660c78b131a2_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_660c78b131a2_30.conduct = .yes ∧ e.qualification check_660c78b131a2_30.aspect check_660c78b131a2_30.conduct = .yes) ∧
    (review check_660c78b131a2_30 e = .wrongQualification ↔
      e.scope check_660c78b131a2_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_660c78b131a2_30.conduct = .yes ∧ e.qualification check_660c78b131a2_30.aspect check_660c78b131a2_30.conduct = .no) :=
  outcomes check_660c78b131a2_30 e
example : tests check_660c78b131a2_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第十二条（节选）　一般工业与民用建设工程应当按照建筑抗震设计规范，以及地震烈度区划图或者地震动参数区划图，确定抗震设防要求，进行抗震设防。
义务限定核对·依据或标准
-/
def check_d8e6ea65a6e3_12 : Rule :=
  ⟨"一般工业与民用建设工程应当", .basis, "按照建筑抗震设计规范，以及地震烈度区划图或者地震动参数区划图，确定抗震设防要求，进行抗震设防"⟩
theorem rule_d8e6ea65a6e3_12 (e : Evidence) :
    (review check_d8e6ea65a6e3_12 e = .matched ↔
      e.scope check_d8e6ea65a6e3_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_d8e6ea65a6e3_12.conduct = .yes ∧ e.qualification check_d8e6ea65a6e3_12.aspect check_d8e6ea65a6e3_12.conduct = .yes) ∧
    (review check_d8e6ea65a6e3_12 e = .wrongQualification ↔
      e.scope check_d8e6ea65a6e3_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_d8e6ea65a6e3_12.conduct = .yes ∧ e.qualification check_d8e6ea65a6e3_12.aspect check_d8e6ea65a6e3_12.conduct = .no) :=
  outcomes check_d8e6ea65a6e3_12 e
example : tests check_d8e6ea65a6e3_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第四条（节选）　科普工作应当坚持政府推动、社会支持、全民参与的原则，针对不同对象，因地制宜，采取多种形式进行。
义务限定核对·原则要求
-/
def check_c61c8de13d92_4 : Rule :=
  ⟨"科普工作应当", .principle, "坚持政府推动、社会支持、全民参与的原则，针对不同对象，因地制宜，采取多种形式进行"⟩
theorem rule_c61c8de13d92_4 (e : Evidence) :
    (review check_c61c8de13d92_4 e = .matched ↔
      e.scope check_c61c8de13d92_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_c61c8de13d92_4.conduct = .yes ∧ e.qualification check_c61c8de13d92_4.aspect check_c61c8de13d92_4.conduct = .yes) ∧
    (review check_c61c8de13d92_4 e = .wrongQualification ↔
      e.scope check_c61c8de13d92_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_c61c8de13d92_4.conduct = .yes ∧ e.qualification check_c61c8de13d92_4.aspect check_c61c8de13d92_4.conduct = .no) :=
  outcomes check_c61c8de13d92_4 e
example : tests check_c61c8de13d92_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
