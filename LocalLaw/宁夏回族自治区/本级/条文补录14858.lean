import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0
原文节选
第八条（节选）　自治区人大常委会有关工作委员会在公示结束后应当及时制作公示报告。
义务限定核对·时机与频次
-/
def check_400a51e4ba9e_8 : Rule :=
  ⟨"自治区人大常委会有关工作委员会在公示结束后应当", .timing, "及时制作公示报告"⟩
theorem rule_400a51e4ba9e_8 (e : Evidence) :
    (review check_400a51e4ba9e_8 e = .matched ↔
      e.scope check_400a51e4ba9e_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_400a51e4ba9e_8.conduct = .yes ∧ e.qualification check_400a51e4ba9e_8.aspect check_400a51e4ba9e_8.conduct = .yes) ∧
    (review check_400a51e4ba9e_8 e = .wrongQualification ↔
      e.scope check_400a51e4ba9e_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_400a51e4ba9e_8.conduct = .yes ∧ e.qualification check_400a51e4ba9e_8.aspect check_400a51e4ba9e_8.conduct = .no) :=
  outcomes check_400a51e4ba9e_8 e
example : tests check_400a51e4ba9e_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第十九条（节选）　陈述人应当围绕听证内容客观陈述事实，如实提供情况和信息。
义务限定核对·所涉对象
-/
def check_56df9d197ce4_19 : Rule :=
  ⟨"陈述人应当", .target, "围绕听证内容客观陈述事实，如实提供情况和信息"⟩
theorem rule_56df9d197ce4_19 (e : Evidence) :
    (review check_56df9d197ce4_19 e = .matched ↔
      e.scope check_56df9d197ce4_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_56df9d197ce4_19.conduct = .yes ∧ e.qualification check_56df9d197ce4_19.aspect check_56df9d197ce4_19.conduct = .yes) ∧
    (review check_56df9d197ce4_19 e = .wrongQualification ↔
      e.scope check_56df9d197ce4_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_56df9d197ce4_19.conduct = .yes ∧ e.qualification check_56df9d197ce4_19.aspect check_56df9d197ce4_19.conduct = .no) :=
  outcomes check_56df9d197ce4_19 e
example : tests check_56df9d197ce4_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第十八条（节选）　产品标签、使用说明等标识的内容，必须符合法律、法规规定和强制性标准要求。
义务限定核对·依据或标准
-/
def check_f50ca03f939c_18 : Rule :=
  ⟨"产品标签、使用说明等标识的内容，必须", .basis, "符合法律、法规规定和强制性标准要求"⟩
theorem rule_f50ca03f939c_18 (e : Evidence) :
    (review check_f50ca03f939c_18 e = .matched ↔
      e.scope check_f50ca03f939c_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_f50ca03f939c_18.conduct = .yes ∧ e.qualification check_f50ca03f939c_18.aspect check_f50ca03f939c_18.conduct = .yes) ∧
    (review check_f50ca03f939c_18 e = .wrongQualification ↔
      e.scope check_f50ca03f939c_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_f50ca03f939c_18.conduct = .yes ∧ e.qualification check_f50ca03f939c_18.aspect check_f50ca03f939c_18.conduct = .no) :=
  outcomes check_f50ca03f939c_18 e
example : tests check_f50ca03f939c_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第二十二条（节选）　在公共场所设置的公共信息图形符号必须符合强制性标准的要求。
义务限定核对·依据或标准
-/
def check_f50ca03f939c_22 : Rule :=
  ⟨"在公共场所设置的公共信息图形符号必须", .basis, "符合强制性标准的要求"⟩
theorem rule_f50ca03f939c_22 (e : Evidence) :
    (review check_f50ca03f939c_22 e = .matched ↔
      e.scope check_f50ca03f939c_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_f50ca03f939c_22.conduct = .yes ∧ e.qualification check_f50ca03f939c_22.aspect check_f50ca03f939c_22.conduct = .yes) ∧
    (review check_f50ca03f939c_22 e = .wrongQualification ↔
      e.scope check_f50ca03f939c_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_f50ca03f939c_22.conduct = .yes ∧ e.qualification check_f50ca03f939c_22.aspect check_f50ca03f939c_22.conduct = .no) :=
  outcomes check_f50ca03f939c_22 e
example : tests check_f50ca03f939c_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第八条（节选）　大宗散装商品、易腐烂变质商品，收货人应当在到货15日内，持商检证单到宁夏商检机构办理备案手续。
义务限定核对·时间地点或场合
-/
def check_f48e19602511_8 : Rule :=
  ⟨"大宗散装商品、易腐烂变质商品，收货人应当", .occasion, "在到货15日内，持商检证单到宁夏商检机构办理备案手续"⟩
theorem rule_f48e19602511_8 (e : Evidence) :
    (review check_f48e19602511_8 e = .matched ↔
      e.scope check_f48e19602511_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_f48e19602511_8.conduct = .yes ∧ e.qualification check_f48e19602511_8.aspect check_f48e19602511_8.conduct = .yes) ∧
    (review check_f48e19602511_8 e = .wrongQualification ↔
      e.scope check_f48e19602511_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_f48e19602511_8.conduct = .yes ∧ e.qualification check_f48e19602511_8.aspect check_f48e19602511_8.conduct = .no) :=
  outcomes check_f48e19602511_8 e
example : tests check_f48e19602511_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
