import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第三十九条（节选）　经营高危险性体育健身项目的，应当按照规定办理相关手续，
行动与明示依据核对
-/
def check_1191758c33a3_39 : Rule := ⟨"经营高危险性体育健身项目的，", .reference, "按照规定", "办理相关手续"⟩
theorem rule_1191758c33a3_39 (e : Evidence) :
    review check_1191758c33a3_39 e = .met ↔ fulfilled check_1191758c33a3_39 e :=
  met_iff check_1191758c33a3_39 e
example : tests check_1191758c33a3_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第十七条（节选）　在历史文化名城保护工作中应当积极运用数字化等新技术、新方法，
办理程度核对
-/
def check_58cdca8ade8f_17 : Rule := ⟨"在历史文化名城保护工作中", .quality, "积极", "运用数字化等新技术、新方法"⟩
theorem rule_58cdca8ade8f_17 (e : Evidence) :
    review check_58cdca8ade8f_17 e = .met ↔ fulfilled check_58cdca8ade8f_17 e :=
  met_iff check_58cdca8ade8f_17 e
example : tests check_58cdca8ade8f_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第三十四条（节选）　口袋公园应当充分利用闲置地、边角地、零星地和裸露土地整治等进行建设，
办理程度核对
-/
def check_c0c1300d0bb2_34 : Rule := ⟨"口袋公园", .quality, "充分", "利用闲置地、边角地、零星地和裸露土地整治等进行建设"⟩
theorem rule_c0c1300d0bb2_34 (e : Evidence) :
    review check_c0c1300d0bb2_34 e = .met ↔ fulfilled check_c0c1300d0bb2_34 e :=
  met_iff check_c0c1300d0bb2_34 e
example : tests check_c0c1300d0bb2_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第五十四条（节选）　市、县（市、区）园林绿化主管部门应当逐步建立和完善城市园林绿地智慧管理系统，
办理程度核对
-/
def check_c0c1300d0bb2_54 : Rule := ⟨"市、县（市、区）园林绿化主管部门", .quality, "逐步", "建立和完善城市园林绿地智慧管理系统"⟩
theorem rule_c0c1300d0bb2_54 (e : Evidence) :
    review check_c0c1300d0bb2_54 e = .met ↔ fulfilled check_c0c1300d0bb2_54 e :=
  met_iff check_c0c1300d0bb2_54 e
example : tests check_c0c1300d0bb2_54 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第十二条（节选）　市、县级人民政府相关部门应当根据职责分工对在库项目进行分类管理，
行动与明示依据核对
-/
def check_37a0abc9ece6_12 : Rule := ⟨"市、县级人民政府相关部门", .reference, "根据职责分工", "对在库项目进行分类管理"⟩
theorem rule_37a0abc9ece6_12 (e : Evidence) :
    review check_37a0abc9ece6_12 e = .met ↔ fulfilled check_37a0abc9ece6_12 e :=
  met_iff check_37a0abc9ece6_12 e
example : tests check_37a0abc9ece6_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第三十九条（节选）　市、县级人民政府应当严格审查城市更新项目实施方案，
办理程度核对
-/
def check_37a0abc9ece6_39 : Rule := ⟨"市、县级人民政府", .quality, "严格", "审查城市更新项目实施方案"⟩
theorem rule_37a0abc9ece6_39 (e : Evidence) :
    review check_37a0abc9ece6_39 e = .met ↔ fulfilled check_37a0abc9ece6_39 e :=
  met_iff check_37a0abc9ece6_39 e
example : tests check_37a0abc9ece6_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第九条（节选）　市、县级人民政府及其有关部门应当充分运用出版物、展览、广播、电视、互联网等多种媒体和渠道，
办理程度核对
-/
def check_0f896e9abd33_9 : Rule := ⟨"市、县级人民政府及其有关部门", .quality, "充分", "运用出版物、展览、广播、电视、互联网等多种媒体和渠道"⟩
theorem rule_0f896e9abd33_9 (e : Evidence) :
    review check_0f896e9abd33_9 e = .met ↔ fulfilled check_0f896e9abd33_9 e :=
  met_iff check_0f896e9abd33_9 e
example : tests check_0f896e9abd33_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第二十七条（节选）　市热线工作机构和承办单位应当按照档案管理要求建立接诉即办工作档案，
行动与明示依据核对
-/
def check_4ef4e43f5313_27 : Rule := ⟨"市热线工作机构和承办单位", .reference, "按照档案管理要求", "建立接诉即办工作档案"⟩
theorem rule_4ef4e43f5313_27 (e : Evidence) :
    review check_4ef4e43f5313_27 e = .met ↔ fulfilled check_4ef4e43f5313_27 e :=
  met_iff check_4ef4e43f5313_27 e
example : tests check_4ef4e43f5313_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第二十九条（节选）　国家机关、人民团体、企事业单位和社会组织应当积极开展文明单位创建活动，
办理程度核对
-/
def check_2d968b67fcb9_29 : Rule := ⟨"国家机关、人民团体、企事业单位和社会组织", .quality, "积极", "开展文明单位创建活动"⟩
theorem rule_2d968b67fcb9_29 (e : Evidence) :
    review check_2d968b67fcb9_29 e = .met ↔ fulfilled check_2d968b67fcb9_29 e :=
  met_iff check_2d968b67fcb9_29 e
example : tests check_2d968b67fcb9_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第三十六条（节选）　列入重点治理清单的违法不文明行为，执法机关应当依法予以处罚。
行动合法性核对
-/
def check_2d968b67fcb9_36 : Rule := ⟨"列入重点治理清单的违法不文明行为，执法机关", .lawful, "依法", "予以处罚"⟩
theorem rule_2d968b67fcb9_36 (e : Evidence) :
    review check_2d968b67fcb9_36 e = .met ↔ fulfilled check_2d968b67fcb9_36 e :=
  met_iff check_2d968b67fcb9_36 e
example : tests check_2d968b67fcb9_36 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
