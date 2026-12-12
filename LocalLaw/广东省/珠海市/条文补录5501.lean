import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第二十六条（节选）　离婚时，男女双方应当依法妥善处理子女抚养问题。
依法履行事项核对
-/
def check_ccfc7a60feb6_26 : Rule := ⟨"离婚时，", "男女双方", .duty, "妥善处理子女抚养问题"⟩
theorem rule_ccfc7a60feb6_26 (e : Evidence) :
    review check_ccfc7a60feb6_26 e = .confirmed ↔ verified check_ccfc7a60feb6_26 e :=
  verified_iff check_ccfc7a60feb6_26 e
example : tests check_ccfc7a60feb6_26 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第三十九条（节选）　当事人伪造房地产权属证书的，由登记机构依法没收伪造的房地产权属证书，并将其移送司法机关处理。
依法办理主体核对
-/
def check_449cd5692bdf_39 : Rule := ⟨"当事人伪造房地产权属证书的，", "登记机构", .assigned, "没收伪造的房地产权属证书，并将其移送司法机关处理"⟩
theorem rule_449cd5692bdf_39 (e : Evidence) :
    review check_449cd5692bdf_39 e = .confirmed ↔ verified check_449cd5692bdf_39 e :=
  verified_iff check_449cd5692bdf_39 e
example : tests check_449cd5692bdf_39 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第六条（节选）　国有资产、国有资源有偿使用收入，按照国有资产、国有资源权属关系，由市、区人民政府依法设定和收取。
依法办理主体核对
-/
def check_020f70037f84_6 : Rule := ⟨"国有资产、国有资源有偿使用收入，按照国有资产、国有资源权属关系，", "市、区人民政府", .assigned, "设定和收取"⟩
theorem rule_020f70037f84_6 (e : Evidence) :
    review check_020f70037f84_6 e = .confirmed ↔ verified check_020f70037f84_6 e :=
  verified_iff check_020f70037f84_6 e
example : tests check_020f70037f84_6 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第三十四条（节选）　对档案进馆范围和技术要求有异议的，由档案行政管理部门依法作出决定，并书面通知当事人。
依法办理主体核对
-/
def check_fe9a5c343e04_34 : Rule := ⟨"对档案进馆范围和技术要求有异议的，", "档案行政管理部门", .assigned, "作出决定，并书面通知当事人"⟩
theorem rule_fe9a5c343e04_34 (e : Evidence) :
    review check_fe9a5c343e04_34 e = .confirmed ↔ verified check_fe9a5c343e04_34 e :=
  verified_iff check_fe9a5c343e04_34 e
example : tests check_fe9a5c343e04_34 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
