import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第十五条（节选）　开发区的项目用地土地使用权应当通过合法途径取得。
义务限定核对·行为方式
-/
def check_da0d7566ae59_15 : Rule :=
  ⟨"开发区的项目用地土地使用权应当", .means, "通过合法途径取得"⟩
theorem rule_da0d7566ae59_15 (e : Evidence) :
    (review check_da0d7566ae59_15 e = .matched ↔
      e.scope check_da0d7566ae59_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_da0d7566ae59_15.conduct = .yes ∧ e.qualification check_da0d7566ae59_15.aspect check_da0d7566ae59_15.conduct = .yes) ∧
    (review check_da0d7566ae59_15 e = .wrongQualification ↔
      e.scope check_da0d7566ae59_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_da0d7566ae59_15.conduct = .yes ∧ e.qualification check_da0d7566ae59_15.aspect check_da0d7566ae59_15.conduct = .no) :=
  outcomes check_da0d7566ae59_15 e
example : tests check_da0d7566ae59_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第六条（节选）　重点管理区范围应当根据城市发展适时调整。
义务限定核对·依据或标准
-/
def check_858182c09009_6 : Rule :=
  ⟨"重点管理区范围应当", .basis, "根据城市发展适时调整"⟩
theorem rule_858182c09009_6 (e : Evidence) :
    (review check_858182c09009_6 e = .matched ↔
      e.scope check_858182c09009_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_858182c09009_6.conduct = .yes ∧ e.qualification check_858182c09009_6.aspect check_858182c09009_6.conduct = .yes) ∧
    (review check_858182c09009_6 e = .wrongQualification ↔
      e.scope check_858182c09009_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_858182c09009_6.conduct = .yes ∧ e.qualification check_858182c09009_6.aspect check_858182c09009_6.conduct = .no) :=
  outcomes check_858182c09009_6 e
example : tests check_858182c09009_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第四十一条（节选）　法制委员会根据常务委员会组成人员的意见、专门委员会的审议意见和各方面意见，对法规案进行统一审议，提出修改情况的汇报或者审议结果报告和法规草案修改稿，对重要的不同意见应当在汇报或者审议结果报告中予以说明。
义务限定核对·时间地点或场合
-/
def check_1cf7b48db569_41 : Rule :=
  ⟨"法制委员会根据常务委员会组成人员的意见、专门委员会的审议意见和各方面意见，对法规案进行统一审议，提出修改情况的汇报或者审议结果报告和法规草案修改稿，对重要的不同意见应当", .occasion, "在汇报或者审议结果报告中予以说明"⟩
theorem rule_1cf7b48db569_41 (e : Evidence) :
    (review check_1cf7b48db569_41 e = .matched ↔
      e.scope check_1cf7b48db569_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_1cf7b48db569_41.conduct = .yes ∧ e.qualification check_1cf7b48db569_41.aspect check_1cf7b48db569_41.conduct = .yes) ∧
    (review check_1cf7b48db569_41 e = .wrongQualification ↔
      e.scope check_1cf7b48db569_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_1cf7b48db569_41.conduct = .yes ∧ e.qualification check_1cf7b48db569_41.aspect check_1cf7b48db569_41.conduct = .no) :=
  outcomes check_1cf7b48db569_41 e
example : tests check_1cf7b48db569_41 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第四条（节选）　昆仑关战役旧址和昆仑关战役博物馆应当对社会免费开放。
义务限定核对·所涉对象
-/
def check_7ffb79c0b015_4 : Rule :=
  ⟨"昆仑关战役旧址和昆仑关战役博物馆应当", .target, "对社会免费开放"⟩
theorem rule_7ffb79c0b015_4 (e : Evidence) :
    (review check_7ffb79c0b015_4 e = .matched ↔
      e.scope check_7ffb79c0b015_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_7ffb79c0b015_4.conduct = .yes ∧ e.qualification check_7ffb79c0b015_4.aspect check_7ffb79c0b015_4.conduct = .yes) ∧
    (review check_7ffb79c0b015_4 e = .wrongQualification ↔
      e.scope check_7ffb79c0b015_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_7ffb79c0b015_4.conduct = .yes ∧ e.qualification check_7ffb79c0b015_4.aspect check_7ffb79c0b015_4.conduct = .no) :=
  outcomes check_7ffb79c0b015_4 e
example : tests check_7ffb79c0b015_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第十三条（节选）　道路停车泊位应当向社会公众开放使用。
义务限定核对·接收方
-/
def check_c0ea741b3101_13 : Rule :=
  ⟨"道路停车泊位应当", .recipient, "向社会公众开放使用"⟩
theorem rule_c0ea741b3101_13 (e : Evidence) :
    (review check_c0ea741b3101_13 e = .matched ↔
      e.scope check_c0ea741b3101_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0ea741b3101_13.conduct = .yes ∧ e.qualification check_c0ea741b3101_13.aspect check_c0ea741b3101_13.conduct = .yes) ∧
    (review check_c0ea741b3101_13 e = .wrongQualification ↔
      e.scope check_c0ea741b3101_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0ea741b3101_13.conduct = .yes ∧ e.qualification check_c0ea741b3101_13.aspect check_c0ea741b3101_13.conduct = .no) :=
  outcomes check_c0ea741b3101_13 e
example : tests check_c0ea741b3101_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第十七条（节选）　在设置有公交专用车道的道路，公共汽车应当在公交专用车道内行驶。
义务限定核对·时间地点或场合
-/
def check_c0ea741b3101_17 : Rule :=
  ⟨"在设置有公交专用车道的道路，公共汽车应当", .occasion, "在公交专用车道内行驶"⟩
theorem rule_c0ea741b3101_17 (e : Evidence) :
    (review check_c0ea741b3101_17 e = .matched ↔
      e.scope check_c0ea741b3101_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0ea741b3101_17.conduct = .yes ∧ e.qualification check_c0ea741b3101_17.aspect check_c0ea741b3101_17.conduct = .yes) ∧
    (review check_c0ea741b3101_17 e = .wrongQualification ↔
      e.scope check_c0ea741b3101_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0ea741b3101_17.conduct = .yes ∧ e.qualification check_c0ea741b3101_17.aspect check_c0ea741b3101_17.conduct = .no) :=
  outcomes check_c0ea741b3101_17 e
example : tests check_c0ea741b3101_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
