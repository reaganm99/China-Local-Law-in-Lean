import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第十八条（节选）　在自治区人民代表大会会议期间提出的代表建议，承办单位应当在交办之日起三个月内办结答复代表。
义务限定核对·时间地点或场合
-/
def check_2f7eb99c2b52_18 : Rule :=
  ⟨"在自治区人民代表大会会议期间提出的代表建议，承办单位应当", .occasion, "在交办之日起三个月内办结答复代表"⟩
theorem rule_2f7eb99c2b52_18 (e : Evidence) :
    (review check_2f7eb99c2b52_18 e = .matched ↔
      e.scope check_2f7eb99c2b52_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_2f7eb99c2b52_18.conduct = .yes ∧ e.qualification check_2f7eb99c2b52_18.aspect check_2f7eb99c2b52_18.conduct = .yes) ∧
    (review check_2f7eb99c2b52_18 e = .wrongQualification ↔
      e.scope check_2f7eb99c2b52_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_2f7eb99c2b52_18.conduct = .yes ∧ e.qualification check_2f7eb99c2b52_18.aspect check_2f7eb99c2b52_18.conduct = .no) :=
  outcomes check_2f7eb99c2b52_18 e
example : tests check_2f7eb99c2b52_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第十八条（节选）　勘察、设计分包单位应当按照合同约定对其承担的勘察、设计质量负责，勘察、设计的承包单位对分包的勘察、设计质量承担连带责任。
义务限定核对·依据或标准
-/
def check_296239ff5565_18 : Rule :=
  ⟨"勘察、设计分包单位应当", .basis, "按照合同约定对其承担的勘察、设计质量负责，勘察、设计的承包单位对分包的勘察、设计质量承担连带责任"⟩
theorem rule_296239ff5565_18 (e : Evidence) :
    (review check_296239ff5565_18 e = .matched ↔
      e.scope check_296239ff5565_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_296239ff5565_18.conduct = .yes ∧ e.qualification check_296239ff5565_18.aspect check_296239ff5565_18.conduct = .yes) ∧
    (review check_296239ff5565_18 e = .wrongQualification ↔
      e.scope check_296239ff5565_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_296239ff5565_18.conduct = .yes ∧ e.qualification check_296239ff5565_18.aspect check_296239ff5565_18.conduct = .no) :=
  outcomes check_296239ff5565_18 e
example : tests check_296239ff5565_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第三十七条（节选）　选举委员会应当向选民介绍代表候选人的情况。
义务限定核对·接收方
-/
def check_2661f2031802_37 : Rule :=
  ⟨"选举委员会应当", .recipient, "向选民介绍代表候选人的情况"⟩
theorem rule_2661f2031802_37 (e : Evidence) :
    (review check_2661f2031802_37 e = .matched ↔
      e.scope check_2661f2031802_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_2661f2031802_37.conduct = .yes ∧ e.qualification check_2661f2031802_37.aspect check_2661f2031802_37.conduct = .yes) ∧
    (review check_2661f2031802_37 e = .wrongQualification ↔
      e.scope check_2661f2031802_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_2661f2031802_37.conduct = .yes ∧ e.qualification check_2661f2031802_37.aspect check_2661f2031802_37.conduct = .no) :=
  outcomes check_2661f2031802_37 e
example : tests check_2661f2031802_37 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第三十一条（节选）　电子文件归档应当符合相关国家和行业数据标准要求，确保要素齐全。
义务限定核对·依据或标准
-/
def check_0a95932082e7_31 : Rule :=
  ⟨"电子文件归档应当", .basis, "符合相关国家和行业数据标准要求，确保要素齐全"⟩
theorem rule_0a95932082e7_31 (e : Evidence) :
    (review check_0a95932082e7_31 e = .matched ↔
      e.scope check_0a95932082e7_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_0a95932082e7_31.conduct = .yes ∧ e.qualification check_0a95932082e7_31.aspect check_0a95932082e7_31.conduct = .yes) ∧
    (review check_0a95932082e7_31 e = .wrongQualification ↔
      e.scope check_0a95932082e7_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_0a95932082e7_31.conduct = .yes ∧ e.qualification check_0a95932082e7_31.aspect check_0a95932082e7_31.conduct = .no) :=
  outcomes check_0a95932082e7_31 e
example : tests check_0a95932082e7_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第四十一条（节选）　县级以上档案主管部门接到投诉或者举报后应当及时依法处理，并将处理结果告知投诉人或者举报人。
义务限定核对·时机与频次
-/
def check_0a95932082e7_41 : Rule :=
  ⟨"县级以上档案主管部门接到投诉或者举报后应当", .timing, "及时依法处理，并将处理结果告知投诉人或者举报人"⟩
theorem rule_0a95932082e7_41 (e : Evidence) :
    (review check_0a95932082e7_41 e = .matched ↔
      e.scope check_0a95932082e7_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_0a95932082e7_41.conduct = .yes ∧ e.qualification check_0a95932082e7_41.aspect check_0a95932082e7_41.conduct = .yes) ∧
    (review check_0a95932082e7_41 e = .wrongQualification ↔
      e.scope check_0a95932082e7_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_0a95932082e7_41.conduct = .yes ∧ e.qualification check_0a95932082e7_41.aspect check_0a95932082e7_41.conduct = .no) :=
  outcomes check_0a95932082e7_41 e
example : tests check_0a95932082e7_41 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第九条（节选）　共同生活的具有完全民事行为能力的其他家庭成员应当协助和配合未成年人的父母或者其他监护人实施家庭教育。
义务限定核对·共同参与
-/
def check_fc88c3d63b66_9 : Rule :=
  ⟨"共同生活的具有完全民事行为能力的其他家庭成员应当", .joint, "协助和配合未成年人的父母或者其他监护人实施家庭教育"⟩
theorem rule_fc88c3d63b66_9 (e : Evidence) :
    (review check_fc88c3d63b66_9 e = .matched ↔
      e.scope check_fc88c3d63b66_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_fc88c3d63b66_9.conduct = .yes ∧ e.qualification check_fc88c3d63b66_9.aspect check_fc88c3d63b66_9.conduct = .yes) ∧
    (review check_fc88c3d63b66_9 e = .wrongQualification ↔
      e.scope check_fc88c3d63b66_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_fc88c3d63b66_9.conduct = .yes ∧ e.qualification check_fc88c3d63b66_9.aspect check_fc88c3d63b66_9.conduct = .no) :=
  outcomes check_fc88c3d63b66_9 e
example : tests check_fc88c3d63b66_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

end LocalLaw.Supplement
