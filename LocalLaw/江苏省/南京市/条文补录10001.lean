import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第三十一条（节选）　长江岸线保护利用应当坚持生态优先，统筹城市发展、沿江开发、港口建设、生态环境保护等方面对岸线的利用需求，科学布局生产岸线、生态岸线、生活岸线空间，恢复自然岸线，依法严格管控长江岸线各类项目建设。
义务限定核对·原则要求
-/
def check_569a40208a01_31 : Rule :=
  ⟨"长江岸线保护利用应当", .principle, "坚持生态优先，统筹城市发展、沿江开发、港口建设、生态环境保护等方面对岸线的利用需求，科学布局生产岸线、生态岸线、生活岸线空间，恢复自然岸线，依法严格管控长江岸线各类项目建设"⟩
theorem rule_569a40208a01_31 (e : Evidence) :
    (review check_569a40208a01_31 e = .matched ↔
      e.scope check_569a40208a01_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_569a40208a01_31.conduct = .yes ∧ e.qualification check_569a40208a01_31.aspect check_569a40208a01_31.conduct = .yes) ∧
    (review check_569a40208a01_31 e = .wrongQualification ↔
      e.scope check_569a40208a01_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_569a40208a01_31.conduct = .yes ∧ e.qualification check_569a40208a01_31.aspect check_569a40208a01_31.conduct = .no) :=
  outcomes check_569a40208a01_31 e
example : tests check_569a40208a01_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第二十三条（节选）　政府投资建设的城市绿地应当通过招标等方式，确定绿化养护企业实施专业化养护管理。
义务限定核对·行为方式
-/
def check_6b6011b9f5ed_23 : Rule :=
  ⟨"政府投资建设的城市绿地应当", .means, "通过招标等方式，确定绿化养护企业实施专业化养护管理"⟩
theorem rule_6b6011b9f5ed_23 (e : Evidence) :
    (review check_6b6011b9f5ed_23 e = .matched ↔
      e.scope check_6b6011b9f5ed_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_6b6011b9f5ed_23.conduct = .yes ∧ e.qualification check_6b6011b9f5ed_23.aspect check_6b6011b9f5ed_23.conduct = .yes) ∧
    (review check_6b6011b9f5ed_23 e = .wrongQualification ↔
      e.scope check_6b6011b9f5ed_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_6b6011b9f5ed_23.conduct = .yes ∧ e.qualification check_6b6011b9f5ed_23.aspect check_6b6011b9f5ed_23.conduct = .no) :=
  outcomes check_6b6011b9f5ed_23 e
example : tests check_6b6011b9f5ed_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第四十六条（节选）　行政机关、法律法规授权具有管理公共事务职能的组织等应当通过信用信息共享，为社会信用主体提供便利、高效的政务服务。
义务限定核对·行为方式
-/
def check_515e0fb155dc_46 : Rule :=
  ⟨"行政机关、法律法规授权具有管理公共事务职能的组织等应当", .means, "通过信用信息共享，为社会信用主体提供便利、高效的政务服务"⟩
theorem rule_515e0fb155dc_46 (e : Evidence) :
    (review check_515e0fb155dc_46 e = .matched ↔
      e.scope check_515e0fb155dc_46.context = .yes ∧ e.linked = .yes ∧
      e.action check_515e0fb155dc_46.conduct = .yes ∧ e.qualification check_515e0fb155dc_46.aspect check_515e0fb155dc_46.conduct = .yes) ∧
    (review check_515e0fb155dc_46 e = .wrongQualification ↔
      e.scope check_515e0fb155dc_46.context = .yes ∧ e.linked = .yes ∧
      e.action check_515e0fb155dc_46.conduct = .yes ∧ e.qualification check_515e0fb155dc_46.aspect check_515e0fb155dc_46.conduct = .no) :=
  outcomes check_515e0fb155dc_46 e
example : tests check_515e0fb155dc_46 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第四条（节选）　科普工作应当坚持政府推动、社会支持、全民参与的原则，针对不同对象，因地制宜，采取多种形式进行。
义务限定核对·原则要求
-/
def check_f49981c16bb1_4 : Rule :=
  ⟨"科普工作应当", .principle, "坚持政府推动、社会支持、全民参与的原则，针对不同对象，因地制宜，采取多种形式进行"⟩
theorem rule_f49981c16bb1_4 (e : Evidence) :
    (review check_f49981c16bb1_4 e = .matched ↔
      e.scope check_f49981c16bb1_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_f49981c16bb1_4.conduct = .yes ∧ e.qualification check_f49981c16bb1_4.aspect check_f49981c16bb1_4.conduct = .yes) ∧
    (review check_f49981c16bb1_4 e = .wrongQualification ↔
      e.scope check_f49981c16bb1_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_f49981c16bb1_4.conduct = .yes ∧ e.qualification check_f49981c16bb1_4.aspect check_f49981c16bb1_4.conduct = .no) :=
  outcomes check_f49981c16bb1_4 e
example : tests check_f49981c16bb1_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第十五条（节选）　全国科技活动周、全国科普日和市科普宣传周期间，社会各界应当根据活动主题开展科普活动。
义务限定核对·依据或标准
-/
def check_f49981c16bb1_15 : Rule :=
  ⟨"全国科技活动周、全国科普日和市科普宣传周期间，社会各界应当", .basis, "根据活动主题开展科普活动"⟩
theorem rule_f49981c16bb1_15 (e : Evidence) :
    (review check_f49981c16bb1_15 e = .matched ↔
      e.scope check_f49981c16bb1_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_f49981c16bb1_15.conduct = .yes ∧ e.qualification check_f49981c16bb1_15.aspect check_f49981c16bb1_15.conduct = .yes) ∧
    (review check_f49981c16bb1_15 e = .wrongQualification ↔
      e.scope check_f49981c16bb1_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_f49981c16bb1_15.conduct = .yes ∧ e.qualification check_f49981c16bb1_15.aspect check_f49981c16bb1_15.conduct = .no) :=
  outcomes check_f49981c16bb1_15 e
example : tests check_f49981c16bb1_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
