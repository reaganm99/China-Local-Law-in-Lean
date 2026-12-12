import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第四条（节选）　市、县（市）区、乡镇人民政府应当加强废弃食用菌菌包污染防治和综合利用工作，
加强工作
-/
def check_afcd06292221_4 : Rule := ⟨"市、县（市）区、乡镇人民政府", .strengthen, "废弃食用菌菌包污染防治和综合利用工作"⟩
theorem rule_afcd06292221_4 (e : Evidence) :
    review check_afcd06292221_4 e = .missing ↔ gap check_afcd06292221_4 e :=
  gap_iff check_afcd06292221_4 e
example : tests check_afcd06292221_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第十三条（节选）　公安、城市管理、交通运输、文化旅游、消防救援等部门应当开展有关法律法规的宣传，
开展活动
-/
def check_dddb7f1c173c_13 : Rule := ⟨"公安、城市管理、交通运输、文化旅游、消防救援等部门", .conduct, "有关法律法规的宣传"⟩
theorem rule_dddb7f1c173c_13 (e : Evidence) :
    review check_dddb7f1c173c_13 e = .missing ↔ gap check_dddb7f1c173c_13 e :=
  gap_iff check_dddb7f1c173c_13 e
example : tests check_dddb7f1c173c_13 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第七条（节选）　市、县级人民政府及其有关部门应当加强对红色文化遗存保护利用的宣传教育，
加强工作
-/
def check_a2f0d393d55a_7 : Rule := ⟨"市、县级人民政府及其有关部门", .strengthen, "对红色文化遗存保护利用的宣传教育"⟩
theorem rule_a2f0d393d55a_7 (e : Evidence) :
    review check_a2f0d393d55a_7 e = .missing ↔ gap check_a2f0d393d55a_7 e :=
  gap_iff check_a2f0d393d55a_7 e
example : tests check_a2f0d393d55a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第二十五条（节选）　牡丹江市、宁安市人民政府及其有关部门应当加强镜泊湖及其集水区域的汛期水环境监管工作。
加强工作
-/
def check_7621443fc67e_25 : Rule := ⟨"牡丹江市、宁安市人民政府及其有关部门", .strengthen, "镜泊湖及其集水区域的汛期水环境监管工作"⟩
theorem rule_7621443fc67e_25 (e : Evidence) :
    review check_7621443fc67e_25 e = .missing ↔ gap check_7621443fc67e_25 e :=
  gap_iff check_7621443fc67e_25 e
example : tests check_7621443fc67e_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第二十八条（节选）　牡丹江市、宁安市人民政府应当加强镜泊湖及其集水区域的江河、湖泊、湿地保护与修复，
加强工作
-/
def check_7621443fc67e_28 : Rule := ⟨"牡丹江市、宁安市人民政府", .strengthen, "镜泊湖及其集水区域的江河、湖泊、湿地保护与修复"⟩
theorem rule_7621443fc67e_28 (e : Evidence) :
    review check_7621443fc67e_28 e = .missing ↔ gap check_7621443fc67e_28 e :=
  gap_iff check_7621443fc67e_28 e
example : tests check_7621443fc67e_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
