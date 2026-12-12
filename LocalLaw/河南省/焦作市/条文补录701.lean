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

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内学校安全工作。
乡镇和街道职责
-/
def check_f3cca04da104_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内学校安全工作", false⟩
theorem rule_f3cca04da104_4 (xs : List Entry) :
    review check_f3cca04da104_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3cca04da104_4 x :=
  witness _ _
example : tests check_f3cca04da104_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第三十八条（节选）　任何单位和个人不得采取非法措施，扰乱安全事故调查处理和学校正常的教育教学秩序。
普遍禁止
-/
def check_f3cca04da104_38 : Rule := ⟨.publicActors, "任何单位和个人", "采取非法措施，扰乱安全事故调查处理和学校正常的教育教学秩序", true⟩
theorem rule_f3cca04da104_38 (xs : List Entry) :
    review check_f3cca04da104_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3cca04da104_38 x :=
  witness _ _
example : tests check_f3cca04da104_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第二十条（节选）　任何单位和个人不得侵占、截留或者挪用中小学校、幼儿园建设资金。
普遍禁止
-/
def check_ac034c418a84_20 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、截留或者挪用中小学校、幼儿园建设资金", true⟩
theorem rule_ac034c418a84_20 (xs : List Entry) :
    review check_ac034c418a84_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac034c418a84_20 x :=
  witness _ _
example : tests check_ac034c418a84_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当至少建设一所居家综合养老服务中心，提供全托、日托和上门服务等综合性养老服务。
乡镇和街道职责
-/
def check_fcbba564cc12_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "至少建设一所居家综合养老服务中心，提供全托、日托和上门服务等综合性养老服务", false⟩
theorem rule_fcbba564cc12_11 (xs : List Entry) :
    review check_fcbba564cc12_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fcbba564cc12_11 x :=
  witness _ _
example : tests check_fcbba564cc12_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第十七条（节选）　任何单位和个人不得在防伪溯源专用标识内伪造怀药的产地，伪造或者冒用其他生产经营者的名称、地址。
普遍禁止
-/
def check_5e700f32e097_17 : Rule := ⟨.publicActors, "任何单位和个人", "在防伪溯源专用标识内伪造怀药的产地，伪造或者冒用其他生产经营者的名称、地址", true⟩
theorem rule_5e700f32e097_17 (xs : List Entry) :
    review check_5e700f32e097_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5e700f32e097_17 x :=
  witness _ _
example : tests check_5e700f32e097_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第七条（节选）　任何组织和个人都应当遵守国土空间规划，服从规划管理。
普遍义务
-/
def check_ad3f4c51018f_7 : Rule := ⟨.publicActors, "任何组织和个人都", "遵守国土空间规划，服从规划管理", false⟩
theorem rule_ad3f4c51018f_7 (xs : List Entry) :
    review check_ad3f4c51018f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad3f4c51018f_7 x :=
  witness _ _
example : tests check_ad3f4c51018f_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第六条（节选）　村（居）民委员会应当以服务村（居）民为宗旨，发挥基层群众性自治组织作用，履行法定职责，依法协助人民政府及其派出机关做好与村（居）民利益相关的公共服务、公共管理、公共安全等工作。
村居委员会职责
-/
def check_0adaa575d7d1_6 : Rule := ⟨.committees, "村（居）民委员会", "以服务村（居）民为宗旨，发挥基层群众性自治组织作用，履行法定职责，依法协助人民政府及其派出机关做好与村（居）民利益相关的公共服务、公共管理、公共安全等工作", false⟩
theorem rule_0adaa575d7d1_6 (xs : List Entry) :
    review check_0adaa575d7d1_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0adaa575d7d1_6 x :=
  witness _ _
example : tests check_0adaa575d7d1_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当建立分片定责、日常巡查、逐级报告等矛盾纠纷排查工作制度，加强信息互通、资源共享，组织协调辖区内人民法庭、派出所、司法所、人民调解委员会、村（居）民委员会及时开展矛盾纠纷预防排查化解工作。
乡镇和街道职责
-/
def check_0adaa575d7d1_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立分片定责、日常巡查、逐级报告等矛盾纠纷排查工作制度，加强信息互通、资源共享，组织协调辖区内人民法庭、派出所、司法所、人民调解委员会、村（居）民委员会及时开展矛盾纠纷预防排查化解工作", false⟩
theorem rule_0adaa575d7d1_19 (xs : List Entry) :
    review check_0adaa575d7d1_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0adaa575d7d1_19 x :=
  witness _ _
example : tests check_0adaa575d7d1_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当按照地域面积、人口分布、产业布局、社会发展等因素，科学划分网格，合理配置网格员，整合网格资源，推进网格化服务管理。
乡镇和街道职责
-/
def check_0adaa575d7d1_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照地域面积、人口分布、产业布局、社会发展等因素，科学划分网格，合理配置网格员，整合网格资源，推进网格化服务管理", false⟩
theorem rule_0adaa575d7d1_20 (xs : List Entry) :
    review check_0adaa575d7d1_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0adaa575d7d1_20 x :=
  witness _ _
example : tests check_0adaa575d7d1_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第二十七条（节选）　村（居）民委员会应当建立健全联系群众和主动帮扶机制，引导各方力量做好特殊人群和困难群体的服务工作。
村居委员会职责
-/
def check_0adaa575d7d1_27 : Rule := ⟨.committees, "村（居）民委员会", "建立健全联系群众和主动帮扶机制，引导各方力量做好特殊人群和困难群体的服务工作", false⟩
theorem rule_0adaa575d7d1_27 (xs : List Entry) :
    review check_0adaa575d7d1_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0adaa575d7d1_27 x :=
  witness _ _
example : tests check_0adaa575d7d1_27 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第三十五条（节选）　乡镇人民政府、街道办事处应当定期组织村（居）民开展社区服务满意度调查评估，建立社区服务评价激励制度。
乡镇和街道职责
-/
def check_0adaa575d7d1_35 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "定期组织村（居）民开展社区服务满意度调查评估，建立社区服务评价激励制度", false⟩
theorem rule_0adaa575d7d1_35 (xs : List Entry) :
    review check_0adaa575d7d1_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0adaa575d7d1_35 x :=
  witness _ _
example : tests check_0adaa575d7d1_35 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好本辖区内太极拳保护和发展工作。
乡镇和街道职责
-/
def check_39c6edf11b33_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好本辖区内太极拳保护和发展工作", false⟩
theorem rule_39c6edf11b33_5 (xs : List Entry) :
    review check_39c6edf11b33_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39c6edf11b33_5 x :=
  witness _ _
example : tests check_39c6edf11b33_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第十条（节选）　任何单位或者个人不得侵占、破坏与太极拳保护相关的建筑物、场所、设施、遗迹及其附属物等。
普遍禁止
-/
def check_39c6edf11b33_10 : Rule := ⟨.publicActors, "任何单位或者个人", "侵占、破坏与太极拳保护相关的建筑物、场所、设施、遗迹及其附属物等", true⟩
theorem rule_39c6edf11b33_10 (xs : List Entry) :
    review check_39c6edf11b33_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39c6edf11b33_10 x :=
  witness _ _
example : tests check_39c6edf11b33_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第十一条（节选）　任何单位和个人不得擅自拆除、迁移、改建、关闭、闲置生活垃圾收集、转运、处理设施或者改变其用途。
普遍禁止
-/
def check_a155eacb85eb_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、迁移、改建、关闭、闲置生活垃圾收集、转运、处理设施或者改变其用途", true⟩
theorem rule_a155eacb85eb_11 (xs : List Entry) :
    review check_a155eacb85eb_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a155eacb85eb_11 x :=
  witness _ _
example : tests check_a155eacb85eb_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
