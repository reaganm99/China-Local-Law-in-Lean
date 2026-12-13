import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第四十三条（节选）　市政管线与市政道路工程应当按照规划要求同步设计、同步实施、同步验收。
义务限定核对·依据或标准
-/
def check_56aa018d56cd_43 : Rule :=
  ⟨"市政管线与市政道路工程应当", .basis, "按照规划要求同步设计、同步实施、同步验收"⟩
theorem rule_56aa018d56cd_43 (e : Evidence) :
    (review check_56aa018d56cd_43 e = .matched ↔
      e.scope check_56aa018d56cd_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_56aa018d56cd_43.conduct = .yes ∧ e.qualification check_56aa018d56cd_43.aspect check_56aa018d56cd_43.conduct = .yes) ∧
    (review check_56aa018d56cd_43 e = .wrongQualification ↔
      e.scope check_56aa018d56cd_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_56aa018d56cd_43.conduct = .yes ∧ e.qualification check_56aa018d56cd_43.aspect check_56aa018d56cd_43.conduct = .no) :=
  outcomes check_56aa018d56cd_43 e
example : tests check_56aa018d56cd_43 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第三十条（节选）　客运出租汽车应当在核准的区域内营运。
义务限定核对·时间地点或场合
-/
def check_b8e5cba23f30_30 : Rule :=
  ⟨"客运出租汽车应当", .occasion, "在核准的区域内营运"⟩
theorem rule_b8e5cba23f30_30 (e : Evidence) :
    (review check_b8e5cba23f30_30 e = .matched ↔
      e.scope check_b8e5cba23f30_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8e5cba23f30_30.conduct = .yes ∧ e.qualification check_b8e5cba23f30_30.aspect check_b8e5cba23f30_30.conduct = .yes) ∧
    (review check_b8e5cba23f30_30 e = .wrongQualification ↔
      e.scope check_b8e5cba23f30_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8e5cba23f30_30.conduct = .yes ∧ e.qualification check_b8e5cba23f30_30.aspect check_b8e5cba23f30_30.conduct = .no) :=
  outcomes check_b8e5cba23f30_30 e
example : tests check_b8e5cba23f30_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第六条（节选）　残疾人应当遵守法律、法规，遵守公共秩序和社会公德，诚实守信、自尊自强、自爱自立。
义务限定核对·依据或标准
-/
def check_dce70bc5af7f_6 : Rule :=
  ⟨"残疾人应当", .basis, "遵守法律、法规，遵守公共秩序和社会公德，诚实守信、自尊自强、自爱自立"⟩
theorem rule_dce70bc5af7f_6 (e : Evidence) :
    (review check_dce70bc5af7f_6 e = .matched ↔
      e.scope check_dce70bc5af7f_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_dce70bc5af7f_6.conduct = .yes ∧ e.qualification check_dce70bc5af7f_6.aspect check_dce70bc5af7f_6.conduct = .yes) ∧
    (review check_dce70bc5af7f_6 e = .wrongQualification ↔
      e.scope check_dce70bc5af7f_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_dce70bc5af7f_6.conduct = .yes ∧ e.qualification check_dce70bc5af7f_6.aspect check_dce70bc5af7f_6.conduct = .no) :=
  outcomes check_dce70bc5af7f_6 e
example : tests check_dce70bc5af7f_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第二十三条（节选）　物业服务用房的面积、位置应当在规划许可证、房屋买卖合同中载明。
义务限定核对·时间地点或场合
-/
def check_d9b6de488bcc_23 : Rule :=
  ⟨"物业服务用房的面积、位置应当", .occasion, "在规划许可证、房屋买卖合同中载明"⟩
theorem rule_d9b6de488bcc_23 (e : Evidence) :
    (review check_d9b6de488bcc_23 e = .matched ↔
      e.scope check_d9b6de488bcc_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_d9b6de488bcc_23.conduct = .yes ∧ e.qualification check_d9b6de488bcc_23.aspect check_d9b6de488bcc_23.conduct = .yes) ∧
    (review check_d9b6de488bcc_23 e = .wrongQualification ↔
      e.scope check_d9b6de488bcc_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_d9b6de488bcc_23.conduct = .yes ∧ e.qualification check_d9b6de488bcc_23.aspect check_d9b6de488bcc_23.conduct = .no) :=
  outcomes check_d9b6de488bcc_23 e
example : tests check_d9b6de488bcc_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第二十五条（节选）　机关、事业单位、国有企业等应当在生活垃圾分类工作中起示范带头作用，完善本单位生活垃圾分类制度，明确内部管理岗位和职责，建立垃圾分类督导员及志愿者队伍。
义务限定核对·时间地点或场合
-/
def check_8e05d4791ce3_25 : Rule :=
  ⟨"机关、事业单位、国有企业等应当", .occasion, "在生活垃圾分类工作中起示范带头作用，完善本单位生活垃圾分类制度，明确内部管理岗位和职责，建立垃圾分类督导员及志愿者队伍"⟩
theorem rule_8e05d4791ce3_25 (e : Evidence) :
    (review check_8e05d4791ce3_25 e = .matched ↔
      e.scope check_8e05d4791ce3_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_8e05d4791ce3_25.conduct = .yes ∧ e.qualification check_8e05d4791ce3_25.aspect check_8e05d4791ce3_25.conduct = .yes) ∧
    (review check_8e05d4791ce3_25 e = .wrongQualification ↔
      e.scope check_8e05d4791ce3_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_8e05d4791ce3_25.conduct = .yes ∧ e.qualification check_8e05d4791ce3_25.aspect check_8e05d4791ce3_25.conduct = .no) :=
  outcomes check_8e05d4791ce3_25 e
example : tests check_8e05d4791ce3_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第四条（节选）　石寨山大遗址保护利用应当坚持保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，维护石寨山大遗址真实性、完整性，实现石寨山大遗址保护与经济社会发展、环境保护相协调。
义务限定核对·原则要求
-/
def check_f78206499c73_4 : Rule :=
  ⟨"石寨山大遗址保护利用应当", .principle, "坚持保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，维护石寨山大遗址真实性、完整性，实现石寨山大遗址保护与经济社会发展、环境保护相协调"⟩
theorem rule_f78206499c73_4 (e : Evidence) :
    (review check_f78206499c73_4 e = .matched ↔
      e.scope check_f78206499c73_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_f78206499c73_4.conduct = .yes ∧ e.qualification check_f78206499c73_4.aspect check_f78206499c73_4.conduct = .yes) ∧
    (review check_f78206499c73_4 e = .wrongQualification ↔
      e.scope check_f78206499c73_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_f78206499c73_4.conduct = .yes ∧ e.qualification check_f78206499c73_4.aspect check_f78206499c73_4.conduct = .no) :=
  outcomes check_f78206499c73_4 e
example : tests check_f78206499c73_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
