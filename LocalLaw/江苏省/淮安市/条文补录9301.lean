import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第十四条（节选）　新建物业出售时，建设单位应当向物业买受人明示下列内容：（一）住宅物业管理区域的四至范围说明及附图；（二）公共场所、共有绿地的面积和位置；（三）地下室、底层架空层、天台的面积及权属；（四）物业服务用房的面积和位置；（五）其他需要明示的场所和设施设备。
按项核对办理要求
-/
def check_103ab5ba880e_14 : Rule :=
  ⟨"新建物业出售时，建设单位应当向物业买受人明示下列内容：", .duty, ["住宅物业管理区域的四至范围说明及附图", "公共场所、共有绿地的面积和位置", "地下室、底层架空层、天台的面积及权属", "物业服务用房的面积和位置", "其他需要明示的场所和设施设备"]⟩
theorem rule_103ab5ba880e_14 (i : Nat) (e : Evidence) :
    review check_103ab5ba880e_14 i e = positive check_103ab5ba880e_14.mode ↔
    e.scope check_103ab5ba880e_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_103ab5ba880e_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_103ab5ba880e_14 i e
example : tests check_103ab5ba880e_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第十五条（节选）　尚未依法办理不动产登记的下列主体，在物业管理活动中应当认定为业主：（一）因人民法院、仲裁委员会的生效法律文书取得房屋所有权的人；（二）因继承或者受遗赠取得房屋所有权的人；（三）因合法建造取得房屋所有权的人。
按项核对办理要求
-/
def check_103ab5ba880e_15 : Rule :=
  ⟨"尚未依法办理不动产登记的下列主体，在物业管理活动中应当认定为业主：", .duty, ["因人民法院、仲裁委员会的生效法律文书取得房屋所有权的人", "因继承或者受遗赠取得房屋所有权的人", "因合法建造取得房屋所有权的人"]⟩
theorem rule_103ab5ba880e_15 (i : Nat) (e : Evidence) :
    review check_103ab5ba880e_15 i e = positive check_103ab5ba880e_15.mode ↔
    e.scope check_103ab5ba880e_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_103ab5ba880e_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_103ab5ba880e_15 i e
example : tests check_103ab5ba880e_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第三十五条（节选）　换届期间，业主委员会不得召开业主大会对下列事项作出决定：（一）选聘、解聘物业服务企业；（二）调整物业服务收费标准；（三）除管理规约规定情形之外的物业维修、更新、改造。
按项核对明列禁止
-/
def check_103ab5ba880e_35 : Rule :=
  ⟨"换届期间，业主委员会不得召开业主大会对下列事项作出决定：", .ban, ["选聘、解聘物业服务企业", "调整物业服务收费标准", "除管理规约规定情形之外的物业维修、更新、改造"]⟩
theorem rule_103ab5ba880e_35 (i : Nat) (e : Evidence) :
    review check_103ab5ba880e_35 i e = positive check_103ab5ba880e_35.mode ↔
    e.scope check_103ab5ba880e_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_103ab5ba880e_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_103ab5ba880e_35 i e
example : tests check_103ab5ba880e_35 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第四十一条（节选）　文物行政部门应当加强文物行政执法工作，依法建立或者明确文物行政执法队伍，履行下列职责:（一）宣传贯彻文物保护法律、法规、规章，督促相关单位、个人履行文物保护义务；（二）监督、检查文物的保护、利用和管理；（三）协同有关部门监督、检查列入保护名录的农业遗产、工业遗产、商业老字号、传统村落、革命遗址、历史文化村镇、街区等的保护、利用和管理；（四）依法受理与文物保护相关的举报、投诉；（五）依法查处文物违法行为。
按项核对明列职责
-/
def check_0cf3cf18efbb_41 : Rule :=
  ⟨"文物行政部门应当加强文物行政执法工作，依法建立或者明确文物行政执法队伍，履行下列职责:", .role, ["宣传贯彻文物保护法律、法规、规章，督促相关单位、个人履行文物保护义务", "监督、检查文物的保护、利用和管理", "协同有关部门监督、检查列入保护名录的农业遗产、工业遗产、商业老字号、传统村落、革命遗址、历史文化村镇、街区等的保护、利用和管理", "依法受理与文物保护相关的举报、投诉", "依法查处文物违法行为"]⟩
theorem rule_0cf3cf18efbb_41 (i : Nat) (e : Evidence) :
    review check_0cf3cf18efbb_41 i e = positive check_0cf3cf18efbb_41.mode ↔
    e.scope check_0cf3cf18efbb_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0cf3cf18efbb_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0cf3cf18efbb_41 i e
example : tests check_0cf3cf18efbb_41 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
