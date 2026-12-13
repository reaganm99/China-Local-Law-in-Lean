import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_bf0f55f0c6b3_6 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_bf0f55f0c6b3_6 (e : Evidence) :
    (review check_bf0f55f0c6b3_6 e = present check_bf0f55f0c6b3_6.mode ↔ eligible check_bf0f55f0c6b3_6 e ∧
      e.confirms check_bf0f55f0c6b3_6.conduct = .yes ∧ e.refutes check_bf0f55f0c6b3_6.conduct = .no) ∧
    (review check_bf0f55f0c6b3_6 e = absent check_bf0f55f0c6b3_6.mode ↔ eligible check_bf0f55f0c6b3_6 e ∧
      e.confirms check_bf0f55f0c6b3_6.conduct = .no ∧ e.refutes check_bf0f55f0c6b3_6.conduct = .yes) ∧
    (review check_bf0f55f0c6b3_6 e = .conflict ↔ eligible check_bf0f55f0c6b3_6 e ∧
      e.confirms check_bf0f55f0c6b3_6.conduct = .yes ∧ e.refutes check_bf0f55f0c6b3_6.conduct = .yes) :=
  outcomes check_bf0f55f0c6b3_6 e
example : tests check_bf0f55f0c6b3_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第八条（节选）　地方立法应当坚持和完善党委领导、人大主导、政府依托、各方参与的工作格局。
应为事项正反记录核对
-/
def check_bf0f55f0c6b3_8 : Rule :=
  ⟨"地方立法", .duty, "坚持和完善党委领导、人大主导、政府依托、各方参与的工作格局"⟩
theorem rule_bf0f55f0c6b3_8 (e : Evidence) :
    (review check_bf0f55f0c6b3_8 e = present check_bf0f55f0c6b3_8.mode ↔ eligible check_bf0f55f0c6b3_8 e ∧
      e.confirms check_bf0f55f0c6b3_8.conduct = .yes ∧ e.refutes check_bf0f55f0c6b3_8.conduct = .no) ∧
    (review check_bf0f55f0c6b3_8 e = absent check_bf0f55f0c6b3_8.mode ↔ eligible check_bf0f55f0c6b3_8 e ∧
      e.confirms check_bf0f55f0c6b3_8.conduct = .no ∧ e.refutes check_bf0f55f0c6b3_8.conduct = .yes) ∧
    (review check_bf0f55f0c6b3_8 e = .conflict ↔ eligible check_bf0f55f0c6b3_8 e ∧
      e.confirms check_bf0f55f0c6b3_8.conduct = .yes ∧ e.refutes check_bf0f55f0c6b3_8.conduct = .yes) :=
  outcomes check_bf0f55f0c6b3_8 e
example : tests check_bf0f55f0c6b3_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第二十一条（节选）　有关的专门委员会、常务委员会工作机构负责起草或者组织起草地方性法规草案，市人民政府有关部门应当参与配合。
应为事项正反记录核对
-/
def check_bf0f55f0c6b3_21 : Rule :=
  ⟨"有关的专门委员会、常务委员会工作机构负责起草或者组织起草地方性法规草案，市人民政府有关部门", .duty, "参与配合"⟩
theorem rule_bf0f55f0c6b3_21 (e : Evidence) :
    (review check_bf0f55f0c6b3_21 e = present check_bf0f55f0c6b3_21.mode ↔ eligible check_bf0f55f0c6b3_21 e ∧
      e.confirms check_bf0f55f0c6b3_21.conduct = .yes ∧ e.refutes check_bf0f55f0c6b3_21.conduct = .no) ∧
    (review check_bf0f55f0c6b3_21 e = absent check_bf0f55f0c6b3_21.mode ↔ eligible check_bf0f55f0c6b3_21 e ∧
      e.confirms check_bf0f55f0c6b3_21.conduct = .no ∧ e.refutes check_bf0f55f0c6b3_21.conduct = .yes) ∧
    (review check_bf0f55f0c6b3_21 e = .conflict ↔ eligible check_bf0f55f0c6b3_21 e ∧
      e.confirms check_bf0f55f0c6b3_21.conduct = .yes ∧ e.refutes check_bf0f55f0c6b3_21.conduct = .yes) :=
  outcomes check_bf0f55f0c6b3_21 e
example : tests check_bf0f55f0c6b3_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第三十二条（节选）　实施分阶段办理施工许可证的工程，各阶段的施工主体单位应当为施工总承包单位。
应为事项正反记录核对
-/
def check_493a3e7989c6_32 : Rule :=
  ⟨"实施分阶段办理施工许可证的工程，各阶段的施工主体单位", .duty, "为施工总承包单位"⟩
theorem rule_493a3e7989c6_32 (e : Evidence) :
    (review check_493a3e7989c6_32 e = present check_493a3e7989c6_32.mode ↔ eligible check_493a3e7989c6_32 e ∧
      e.confirms check_493a3e7989c6_32.conduct = .yes ∧ e.refutes check_493a3e7989c6_32.conduct = .no) ∧
    (review check_493a3e7989c6_32 e = absent check_493a3e7989c6_32.mode ↔ eligible check_493a3e7989c6_32 e ∧
      e.confirms check_493a3e7989c6_32.conduct = .no ∧ e.refutes check_493a3e7989c6_32.conduct = .yes) ∧
    (review check_493a3e7989c6_32 e = .conflict ↔ eligible check_493a3e7989c6_32 e ∧
      e.confirms check_493a3e7989c6_32.conduct = .yes ∧ e.refutes check_493a3e7989c6_32.conduct = .yes) :=
  outcomes check_493a3e7989c6_32 e
example : tests check_493a3e7989c6_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第十三条（节选）　海绵城市设施应当与建设项目主体工程同步规划、同步设计、同步施工、同步竣工验收、同步投入使用。
应为事项正反记录核对
-/
def check_6807aac419f3_13 : Rule :=
  ⟨"海绵城市设施", .duty, "与建设项目主体工程同步规划、同步设计、同步施工、同步竣工验收、同步投入使用"⟩
theorem rule_6807aac419f3_13 (e : Evidence) :
    (review check_6807aac419f3_13 e = present check_6807aac419f3_13.mode ↔ eligible check_6807aac419f3_13 e ∧
      e.confirms check_6807aac419f3_13.conduct = .yes ∧ e.refutes check_6807aac419f3_13.conduct = .no) ∧
    (review check_6807aac419f3_13 e = absent check_6807aac419f3_13.mode ↔ eligible check_6807aac419f3_13 e ∧
      e.confirms check_6807aac419f3_13.conduct = .no ∧ e.refutes check_6807aac419f3_13.conduct = .yes) ∧
    (review check_6807aac419f3_13 e = .conflict ↔ eligible check_6807aac419f3_13 e ∧
      e.confirms check_6807aac419f3_13.conduct = .yes ∧ e.refutes check_6807aac419f3_13.conduct = .yes) :=
  outcomes check_6807aac419f3_13 e
example : tests check_6807aac419f3_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
