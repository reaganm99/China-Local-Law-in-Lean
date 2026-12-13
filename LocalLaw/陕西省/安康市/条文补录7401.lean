import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第二条（节选）　市人民政府规章的制定、修改、废止和解释，依照有关法律法规以及本条例的有关规定执行。
明列依据与办理记录核对
-/
def check_3ecba978946f_2 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止和解释，", .record, .rule, "依照有关法律法规以及本条例的有关规定", "执行"⟩
theorem rule_3ecba978946f_2 (e : Evidence) :
    review check_3ecba978946f_2 e = .matched ↔ confirmed check_3ecba978946f_2 e :=
  matched_iff check_3ecba978946f_2 e
example : tests check_3ecba978946f_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第八条（节选）　气象主管机构按照相关规定确定暴雨预警信号级别，
明列依据与办理记录核对
-/
def check_4936727d4114_8 : Rule :=
  ⟨"气象主管机构", .record, .rule, "按照相关规定", "确定暴雨预警信号级别"⟩
theorem rule_4936727d4114_8 (e : Evidence) :
    review check_4936727d4114_8 e = .matched ↔ confirmed check_4936727d4114_8 e :=
  matched_iff check_4936727d4114_8 e
example : tests check_4936727d4114_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第六条（节选）　凤堰梯田管理机构依照有关规定承担凤堰梯田的日常保护、管理和利用工作。
明列依据与办理记录核对
-/
def check_f31e7a2909a0_6 : Rule :=
  ⟨"凤堰梯田管理机构", .record, .rule, "依照有关规定", "承担凤堰梯田的日常保护、管理和利用工作"⟩
theorem rule_f31e7a2909a0_6 (e : Evidence) :
    review check_f31e7a2909a0_6 e = .matched ↔ confirmed check_f31e7a2909a0_6 e :=
  matched_iff check_f31e7a2909a0_6 e
example : tests check_f31e7a2909a0_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第十条（节选）　市、汉阴县人民政府对在凤堰梯田保护利用工作中做出重要贡献的组织和个人，按照有关规定给予表扬奖励。
明列依据与办理记录核对
-/
def check_f31e7a2909a0_10 : Rule :=
  ⟨"市、汉阴县人民政府对在凤堰梯田保护利用工作中做出重要贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表扬奖励"⟩
theorem rule_f31e7a2909a0_10 (e : Evidence) :
    review check_f31e7a2909a0_10 e = .matched ↔ confirmed check_f31e7a2909a0_10 e :=
  matched_iff check_f31e7a2909a0_10 e
example : tests check_f31e7a2909a0_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第八十五条（节选）　街道办事处或者镇人民政府可以根据需要，设置专职机构，
明列依据与可选行为核对
-/
def check_653562bb8a03_85 : Rule :=
  ⟨"街道办事处或者镇人民政府", .option, .need, "根据需要", "设置专职机构"⟩
theorem rule_653562bb8a03_85 (e : Evidence) :
    review check_653562bb8a03_85 e = .matched ↔ confirmed check_653562bb8a03_85 e :=
  matched_iff check_653562bb8a03_85 e
example : tests check_653562bb8a03_85 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第九十六条（节选）　本市中心城区物业服务与管理的监管工作按照市人民政府职权划分相关规定执行。
明列依据与办理记录核对
-/
def check_653562bb8a03_96 : Rule :=
  ⟨"本市中心城区物业服务与管理的监管工作", .record, .rule, "按照市人民政府职权划分相关规定", "执行"⟩
theorem rule_653562bb8a03_96 (e : Evidence) :
    review check_653562bb8a03_96 e = .matched ↔ confirmed check_653562bb8a03_96 e :=
  matched_iff check_653562bb8a03_96 e
example : tests check_653562bb8a03_96 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第五十一条（节选）　市生态环境主管部门会同市、县（市、区）自然资源、住房和城乡建设、水利、农业农村、林业等行政主管部门按照各自职责，开展生态环境损害调查、鉴定评估、索赔磋商、申请司法确认、提起公益诉讼以及修复方案编制、修复效果评估等工作。
明列依据与办理记录核对
-/
def check_5d7e0c0b3893_51 : Rule :=
  ⟨"市生态环境主管部门会同市、县（市、区）自然资源、住房和城乡建设、水利、农业农村、林业等行政主管部门", .record, .division, "按照各自职责", "开展生态环境损害调查、鉴定评估、索赔磋商、申请司法确认、提起公益诉讼以及修复方案编制、修复效果评估等工作"⟩
theorem rule_5d7e0c0b3893_51 (e : Evidence) :
    review check_5d7e0c0b3893_51 e = .matched ↔ confirmed check_5d7e0c0b3893_51 e :=
  matched_iff check_5d7e0c0b3893_51 e
example : tests check_5d7e0c0b3893_51 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
