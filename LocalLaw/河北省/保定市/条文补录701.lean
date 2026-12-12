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

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第十九条（节选）　任何单位和个人不得侵占、破坏中小学校、幼儿园建设用地。
普遍禁止
-/
def check_8fee1b776d0f_19 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、破坏中小学校、幼儿园建设用地", true⟩
theorem rule_8fee1b776d0f_19 (xs : List Entry) :
    review check_8fee1b776d0f_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8fee1b776d0f_19 x :=
  witness _ _
example : tests check_8fee1b776d0f_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第四条（节选）　本市各级人民政府应当依法保障公民平等参加全民健身活动。
各级职责
-/
def check_1191758c33a3_4 : Rule := ⟨.localLevels, "本市各级人民政府", "依法保障公民平等参加全民健身活动", false⟩
theorem rule_1191758c33a3_4 (xs : List Entry) :
    review check_1191758c33a3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1191758c33a3_4 x :=
  witness _ _
example : tests check_1191758c33a3_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好本行政区域的全民健身相关工作，指导、支持村（居）民委员会开展全民健身工作。
乡镇和街道职责
-/
def check_1191758c33a3_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本行政区域的全民健身相关工作，指导、支持村（居）民委员会开展全民健身工作", false⟩
theorem rule_1191758c33a3_5 (xs : List Entry) :
    review check_1191758c33a3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1191758c33a3_5 x :=
  witness _ _
example : tests check_1191758c33a3_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第十七条（节选）　任何组织或者个人不得利用健身活动从事宣扬封建迷信、违背社会公德、危害公共安全、扰乱公共秩序、损害公民身心健康的活动。
普遍禁止
-/
def check_1191758c33a3_17 : Rule := ⟨.publicActors, "任何组织或者个人", "利用健身活动从事宣扬封建迷信、违背社会公德、危害公共安全、扰乱公共秩序、损害公民身心健康的活动", true⟩
theorem rule_1191758c33a3_17 (xs : List Entry) :
    review check_1191758c33a3_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1191758c33a3_17 x :=
  witness _ _
example : tests check_1191758c33a3_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第十八条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_58cdca8ade8f_18 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_58cdca8ade8f_18 (xs : List Entry) :
    review check_58cdca8ade8f_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58cdca8ade8f_18 x :=
  witness _ _
example : tests check_58cdca8ade8f_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第二十七条（节选）　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_58cdca8ade8f_27 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_58cdca8ade8f_27 (xs : List Entry) :
    review check_58cdca8ade8f_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58cdca8ade8f_27 x :=
  witness _ _
example : tests check_58cdca8ade8f_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第四条（节选）　乡（镇）人民政府和街道办事处应当在县（市、区）人民政府指导下，根据本辖区的实际，组织开展大气污染防治工作。
乡镇和街道职责
-/
def check_a1c784951de7_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "在县（市、区）人民政府指导下，根据本辖区的实际，组织开展大气污染防治工作", false⟩
theorem rule_a1c784951de7_4 (xs : List Entry) :
    review check_a1c784951de7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1c784951de7_4 x :=
  witness _ _
example : tests check_a1c784951de7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第五条（节选）　任何单位和个人都应当依法保护工业遗产。
普遍义务
-/
def check_0f896e9abd33_5 : Rule := ⟨.publicActors, "任何单位和个人都", "依法保护工业遗产", false⟩
theorem rule_0f896e9abd33_5 (xs : List Entry) :
    review check_0f896e9abd33_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f896e9abd33_5 x :=
  witness _ _
example : tests check_0f896e9abd33_5 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第四十三条（节选）　任何单位或者个人不得扰乱快递正常生产秩序，违法封堵快递场所、扣押快件，妨碍经营快递业务的企业及人员执行快件寄递任务。
普遍禁止
-/
def check_21a3c99fbc5d_43 : Rule := ⟨.publicActors, "任何单位或者个人", "扰乱快递正常生产秩序，违法封堵快递场所、扣押快件，妨碍经营快递业务的企业及人员执行快件寄递任务", true⟩
theorem rule_21a3c99fbc5d_43 (xs : List Entry) :
    review check_21a3c99fbc5d_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21a3c99fbc5d_43 x :=
  witness _ _
example : tests check_21a3c99fbc5d_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照上级人民政府和有关部门的要求，做好本辖区的文明行为促进工作。
乡镇和街道职责
-/
def check_2d968b67fcb9_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照上级人民政府和有关部门的要求，做好本辖区的文明行为促进工作", false⟩
theorem rule_2d968b67fcb9_6 (xs : List Entry) :
    review check_2d968b67fcb9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d968b67fcb9_6 x :=
  witness _ _
example : tests check_2d968b67fcb9_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第五条（节选）　村（居）民委员会应当协助做好本区域内河道的管理和清洁工作。
村居委员会职责
-/
def check_75e68386fdae_5 : Rule := ⟨.committees, "村（居）民委员会", "协助做好本区域内河道的管理和清洁工作", false⟩
theorem rule_75e68386fdae_5 (xs : List Entry) :
    review check_75e68386fdae_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75e68386fdae_5 x :=
  witness _ _
example : tests check_75e68386fdae_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第十三条（节选）　任何单位或者个人不得损毁或者擅自移动陵区内设立的界桩及标志牌。
普遍禁止
-/
def check_4166e0b9b397_13 : Rule := ⟨.publicActors, "任何单位或者个人", "损毁或者擅自移动陵区内设立的界桩及标志牌", true⟩
theorem rule_4166e0b9b397_13 (xs : List Entry) :
    review check_4166e0b9b397_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4166e0b9b397_13 x :=
  witness _ _
example : tests check_4166e0b9b397_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
