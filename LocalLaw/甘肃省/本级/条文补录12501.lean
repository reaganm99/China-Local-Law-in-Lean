import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第四十六条（节选）　乡镇人民代表大会主席、副主席的乡镇人民代表大会代表职务被罢免的，其主席、副主席的职务相应撤销；乡镇人民代表大会主席、副主席辞去代表职务的请求被接受或者因为其他情形被终止代表资格的，其主席、副主席的职务相应终止。
两处明示条件及对应事项核对
-/
def check_1c91a4cc3275_46 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席的乡镇人民代表大会代表职务被罢免的", "其主席、副主席的职务相应撤销", "乡镇人民代表大会主席、副主席辞去代表职务的请求被接受或者因为其他情形被终止代表资格的", "其主席、副主席的职务相应终止", .independent⟩
theorem rule_1c91a4cc3275_46 (e : Evidence) :
    ((review check_1c91a4cc3275_46 e).1 = .refer check_1c91a4cc3275_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1c91a4cc3275_46.first = .yes) ∧
    ((review check_1c91a4cc3275_46 e).2 = .refer check_1c91a4cc3275_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1c91a4cc3275_46.second = .yes ∧ additional check_1c91a4cc3275_46 e = .yes) :=
  review_iff check_1c91a4cc3275_46 e
set_option maxRecDepth 4096 in
example : tests check_1c91a4cc3275_46 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第十一条（节选）　凡学满当地规定的义务教育年限，经考试达到小学、初中或初级职业技术学校毕业程度的，由学校发给相应的毕业证书；学完教学计划规定的课程未达到相应学校毕业程度的，发给结业证书。
两处明示条件及对应事项核对
-/
def check_8ea3a0226edc_11 : Rule :=
  ⟨"凡学满当地规定的义务教育年限，经考试达到小学、初中或初级职业技术学校毕业程度的", "由学校发给相应的毕业证书", "学完教学计划规定的课程未达到相应学校毕业程度的", "发给结业证书", .independent⟩
theorem rule_8ea3a0226edc_11 (e : Evidence) :
    ((review check_8ea3a0226edc_11 e).1 = .refer check_8ea3a0226edc_11.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8ea3a0226edc_11.first = .yes) ∧
    ((review check_8ea3a0226edc_11 e).2 = .refer check_8ea3a0226edc_11.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8ea3a0226edc_11.second = .yes ∧ additional check_8ea3a0226edc_11 e = .yes) :=
  review_iff check_8ea3a0226edc_11 e
set_option maxRecDepth 4096 in
example : tests check_8ea3a0226edc_11 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第六十八条（节选）　质询案以口头答复的，由受质询机关的负责人到会答复；质询案以书面答复的，由受质询机关的负责人签署。
两处明示条件及对应事项核对
-/
def check_e774851a4655_68 : Rule :=
  ⟨"质询案以口头答复的", "由受质询机关的负责人到会答复", "质询案以书面答复的", "由受质询机关的负责人签署", .independent⟩
theorem rule_e774851a4655_68 (e : Evidence) :
    ((review check_e774851a4655_68 e).1 = .refer check_e774851a4655_68.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e774851a4655_68.first = .yes) ∧
    ((review check_e774851a4655_68 e).2 = .refer check_e774851a4655_68.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e774851a4655_68.second = .yes ∧ additional check_e774851a4655_68 e = .yes) :=
  review_iff check_e774851a4655_68 e
set_option maxRecDepth 4096 in
example : tests check_e774851a4655_68 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第三十四条（节选）　征收、征用或者使用草原超过七十公顷的，报国务院草原行政主管部门审核；征收、征用或者使用草原七十公顷及其以下的，报省人民政府草原行政主管部门审核。
两处明示条件及对应事项核对
-/
def check_5b8b8f54d7cc_34 : Rule :=
  ⟨"征收、征用或者使用草原超过七十公顷的", "报国务院草原行政主管部门审核", "征收、征用或者使用草原七十公顷及其以下的", "报省人民政府草原行政主管部门审核", .independent⟩
theorem rule_5b8b8f54d7cc_34 (e : Evidence) :
    ((review check_5b8b8f54d7cc_34 e).1 = .refer check_5b8b8f54d7cc_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5b8b8f54d7cc_34.first = .yes) ∧
    ((review check_5b8b8f54d7cc_34 e).2 = .refer check_5b8b8f54d7cc_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5b8b8f54d7cc_34.second = .yes ∧ additional check_5b8b8f54d7cc_34 e = .yes) :=
  review_iff check_5b8b8f54d7cc_34 e
set_option maxRecDepth 4096 in
example : tests check_5b8b8f54d7cc_34 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
