import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第十八条（节选）　任何单位和个人不得虐待犬只。
普遍禁止
-/
def check_f5c7de060190_18 : Rule := ⟨.publicActors, "任何单位和个人", "虐待犬只", true⟩
theorem rule_f5c7de060190_18 (xs : List Entry) :
    review check_f5c7de060190_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5c7de060190_18 x :=
  witness _ _
example : tests check_f5c7de060190_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第六条（节选）　居民委员会、村民委员会应当发挥基层群众性自治组织的功能和优势，协助做好养老服务工作。
村居委员会职责
-/
def check_cb2e96c044b7_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "发挥基层群众性自治组织的功能和优势，协助做好养老服务工作", false⟩
theorem rule_cb2e96c044b7_6 (xs : List Entry) :
    review check_cb2e96c044b7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb2e96c044b7_6 x :=
  witness _ _
example : tests check_cb2e96c044b7_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第二十九条（节选）　居民委员会、村民委员会应当推广邻里互助的助餐模式，鼓励居民、村民积极参与养老助餐活动。
村居委员会职责
-/
def check_cb2e96c044b7_29 : Rule := ⟨.committees, "居民委员会、村民委员会", "推广邻里互助的助餐模式，鼓励居民、村民积极参与养老助餐活动", false⟩
theorem rule_cb2e96c044b7_29 (xs : List Entry) :
    review check_cb2e96c044b7_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb2e96c044b7_29 x :=
  witness _ _
example : tests check_cb2e96c044b7_29 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第四条（节选）　村（居）民委员会应当协助开展扬尘污染防治工作。
村居委员会职责
-/
def check_c1a3000fc9b2_4 : Rule := ⟨.committees, "村（居）民委员会", "协助开展扬尘污染防治工作", false⟩
theorem rule_c1a3000fc9b2_4 (xs : List Entry) :
    review check_c1a3000fc9b2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1a3000fc9b2_4 x :=
  witness _ _
example : tests check_c1a3000fc9b2_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第三条（节选）　村民委员会、居民委员会应当依法履行所辖区域内批发市场的消防工作职责，协助做好消防安全管理工作。
村居委员会职责
-/
def check_19ca93178b8b_3 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法履行所辖区域内批发市场的消防工作职责，协助做好消防安全管理工作", false⟩
theorem rule_19ca93178b8b_3 (xs : List Entry) :
    review check_19ca93178b8b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19ca93178b8b_3 x :=
  witness _ _
example : tests check_19ca93178b8b_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第二十六条（节选）　各级人民政府及有关部门、精神文明建设委员会办事机构应当指导村（居）民委员会、住宅小区业主委员会、行业协会和社会组织将文明行为规范纳入村规民约、居民公约、管理规约、行业规范、社会组织章程，推动全社会积极参与文明行为促进活动。
各级职责
-/
def check_8449a2a20fc1_26 : Rule := ⟨.localLevels, "各级人民政府及有关部门、精神文明建设委员会办事机构", "指导村（居）民委员会、住宅小区业主委员会、行业协会和社会组织将文明行为规范纳入村规民约、居民公约、管理规约、行业规范、社会组织章程，推动全社会积极参与文明行为促进活动", false⟩
theorem rule_8449a2a20fc1_26 (xs : List Entry) :
    review check_8449a2a20fc1_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8449a2a20fc1_26 x :=
  witness _ _
example : tests check_8449a2a20fc1_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第十九条（节选）　任何单位和个人不得破坏、损毁、盗窃河涌水质自动监测设施。
普遍禁止
-/
def check_a0cb29cc9591_19 : Rule := ⟨.publicActors, "任何单位和个人", "破坏、损毁、盗窃河涌水质自动监测设施", true⟩
theorem rule_a0cb29cc9591_19 (xs : List Entry) :
    review check_a0cb29cc9591_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0cb29cc9591_19 x :=
  witness _ _
example : tests check_a0cb29cc9591_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
