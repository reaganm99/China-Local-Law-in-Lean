import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第二条（节选）　市人民政府制定、修改、废止和备案审查地方政府规章（以下简称规章），依照有关法律、法规和本条例有关规定执行。
明列依据与办理记录核对
-/
def check_832ca0ef4d41_2 : Rule :=
  ⟨"市人民政府制定、修改、废止和备案审查地方政府规章（以下简称规章），", .record, .rule, "依照有关法律、法规和本条例有关规定", "执行"⟩
theorem rule_832ca0ef4d41_2 (e : Evidence) :
    review check_832ca0ef4d41_2 e = .matched ↔ confirmed check_832ca0ef4d41_2 e :=
  matched_iff check_832ca0ef4d41_2 e
example : tests check_832ca0ef4d41_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第二十四条（节选）　市、县（市、区）人民政府、乡镇人民政府、街道办事处可以根据需要，招募志愿者或者委托社区工作者、物业服务人员作为引导员，
明列依据与可选行为核对
-/
def check_fd6de7a768f1_24 : Rule :=
  ⟨"市、县（市、区）人民政府、乡镇人民政府、街道办事处", .option, .need, "根据需要", "招募志愿者或者委托社区工作者、物业服务人员作为引导员"⟩
theorem rule_fd6de7a768f1_24 (e : Evidence) :
    review check_fd6de7a768f1_24 e = .matched ↔ confirmed check_fd6de7a768f1_24 e :=
  matched_iff check_fd6de7a768f1_24 e
example : tests check_fd6de7a768f1_24 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第十八条（节选）　市、县(市、区)人民政府根据非物质文化遗产保护、保存需要，建立非物质文化遗产展示馆、传习所等公共文化设施。
实际情况和需要核对
-/
def check_b15b918371c3_18 : Rule :=
  ⟨"市、县(市、区)人民政府", .record, .need, "根据非物质文化遗产保护、保存需要", "建立非物质文化遗产展示馆、传习所等公共文化设施"⟩
theorem rule_b15b918371c3_18 (e : Evidence) :
    review check_b15b918371c3_18 e = .matched ↔ confirmed check_b15b918371c3_18 e :=
  matched_iff check_b15b918371c3_18 e
example : tests check_b15b918371c3_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
