import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上全面建设社会主义现代化大都市。
同一义务下的连续要求记录
-/
def check_2f5eb3d9452c_3 : Rule :=
  ⟨"制定地方性法规", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上全面建设社会主义现代化大都市"]⟩
theorem rule_2f5eb3d9452c_3 (e : Evidence) :
    complete check_2f5eb3d9452c_3 e = true ↔ e.sameCase = true ∧ e.context check_2f5eb3d9452c_3.subject = .yes ∧
      (∃ a ∈ check_2f5eb3d9452c_3.actions, documented check_2f5eb3d9452c_3 e a = true) ∧
      ∀ a ∈ check_2f5eb3d9452c_3.actions, e.applicable a = .no ∨ documented check_2f5eb3d9452c_3 e a = true :=
  complete_iff check_2f5eb3d9452c_3 e
set_option maxRecDepth 4096 in
example : tests check_2f5eb3d9452c_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第三条（节选）　工会必须遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照工会章程独立自主地开展工作。
同一义务下的连续要求记录
-/
def check_e3ecc4fc9aeb_3 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本的活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依照工会章程独立自主地开展工作"]⟩
theorem rule_e3ecc4fc9aeb_3 (e : Evidence) :
    complete check_e3ecc4fc9aeb_3 e = true ↔ e.sameCase = true ∧ e.context check_e3ecc4fc9aeb_3.subject = .yes ∧
      (∃ a ∈ check_e3ecc4fc9aeb_3.actions, documented check_e3ecc4fc9aeb_3 e a = true) ∧
      ∀ a ∈ check_e3ecc4fc9aeb_3.actions, e.applicable a = .no ∨ documented check_e3ecc4fc9aeb_3 e a = true :=
  complete_iff check_e3ecc4fc9aeb_3 e
set_option maxRecDepth 4096 in
example : tests check_e3ecc4fc9aeb_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第七条（节选）　全社会应当关怀、尊重抚恤优待对象，开展各种形式的拥军优属活动。
同一义务下的连续要求记录
-/
def check_aa359b6e4a3e_7 : Rule :=
  ⟨"全社会", ["关怀、尊重抚恤优待对象", "开展各种形式的拥军优属活动"]⟩
theorem rule_aa359b6e4a3e_7 (e : Evidence) :
    complete check_aa359b6e4a3e_7 e = true ↔ e.sameCase = true ∧ e.context check_aa359b6e4a3e_7.subject = .yes ∧
      (∃ a ∈ check_aa359b6e4a3e_7.actions, documented check_aa359b6e4a3e_7 e a = true) ∧
      ∀ a ∈ check_aa359b6e4a3e_7.actions, e.applicable a = .no ∨ documented check_aa359b6e4a3e_7 e a = true :=
  complete_iff check_aa359b6e4a3e_7 e
set_option maxRecDepth 4096 in
example : tests check_aa359b6e4a3e_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第五条（节选）　国家机关应当按照“谁执法谁普法”等普法责任制要求，组织和开展法治宣传教育。
同一义务下的连续要求记录
-/
def check_aac27703cae1_5 : Rule :=
  ⟨"国家机关", ["按照“谁执法谁普法”等普法责任制要求", "组织和开展法治宣传教育"]⟩
theorem rule_aac27703cae1_5 (e : Evidence) :
    complete check_aac27703cae1_5 e = true ↔ e.sameCase = true ∧ e.context check_aac27703cae1_5.subject = .yes ∧
      (∃ a ∈ check_aac27703cae1_5.actions, documented check_aac27703cae1_5 e a = true) ∧
      ∀ a ∈ check_aac27703cae1_5.actions, e.applicable a = .no ∨ documented check_aac27703cae1_5 e a = true :=
  complete_iff check_aac27703cae1_5 e
set_option maxRecDepth 4096 in
example : tests check_aac27703cae1_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第四十一条（节选）　规划资源、林业、水务、城市管理、生态环境、农业农村主管部门应当依照法律法规规定，按照职责分工对湿地的保护、修复、利用等活动进行监督检查，依法查处破坏湿地的违法行为。
同一义务下的连续要求记录
-/
def check_39ebd596ca3b_41 : Rule :=
  ⟨"规划资源、林业、水务、城市管理、生态环境、农业农村主管部门", ["依照法律法规规定", "按照职责分工对湿地的保护、修复、利用等活动进行监督检查", "依法查处破坏湿地的违法行为"]⟩
theorem rule_39ebd596ca3b_41 (e : Evidence) :
    complete check_39ebd596ca3b_41 e = true ↔ e.sameCase = true ∧ e.context check_39ebd596ca3b_41.subject = .yes ∧
      (∃ a ∈ check_39ebd596ca3b_41.actions, documented check_39ebd596ca3b_41 e a = true) ∧
      ∀ a ∈ check_39ebd596ca3b_41.actions, e.applicable a = .no ∨ documented check_39ebd596ca3b_41 e a = true :=
  complete_iff check_39ebd596ca3b_41 e
set_option maxRecDepth 4096 in
example : tests check_39ebd596ca3b_41 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
