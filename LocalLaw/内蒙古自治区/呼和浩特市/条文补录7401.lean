import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第十条（节选）　重大事项议案或者报告的提出、审议、表决程序，按照《呼和浩特市人民代表大会常务委员会议事规则》的有关规定执行。
明列依据与办理记录核对
-/
def check_ae071b282b93_10 : Rule :=
  ⟨"重大事项议案或者报告的提出、审议、表决程序，", .record, .rule, "按照《呼和浩特市人民代表大会常务委员会议事规则》的有关规定", "执行"⟩
theorem rule_ae071b282b93_10 (e : Evidence) :
    review check_ae071b282b93_10 e = .matched ↔ confirmed check_ae071b282b93_10 e :=
  matched_iff check_ae071b282b93_10 e
example : tests check_ae071b282b93_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第二十二条（节选）　大会秘书处根据工作需要，设立若干办事机构。
实际情况和需要核对
-/
def check_c55ad1cb84af_22 : Rule :=
  ⟨"大会秘书处", .record, .need, "根据工作需要", "设立若干办事机构"⟩
theorem rule_c55ad1cb84af_22 (e : Evidence) :
    review check_c55ad1cb84af_22 e = .matched ↔ confirmed check_c55ad1cb84af_22 e :=
  matched_iff check_c55ad1cb84af_22 e
example : tests check_c55ad1cb84af_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第二十三条（节选）　对在全国性大学生创业创新大赛中获奖并落地本市的创新项目，按照规定给予经费支持。
明列依据与办理记录核对
-/
def check_b867e2a67988_23 : Rule :=
  ⟨"对在全国性大学生创业创新大赛中获奖并落地本市的创新项目，", .record, .rule, "按照规定", "给予经费支持"⟩
theorem rule_b867e2a67988_23 (e : Evidence) :
    review check_b867e2a67988_23 e = .matched ↔ confirmed check_b867e2a67988_23 e :=
  matched_iff check_b867e2a67988_23 e
example : tests check_b867e2a67988_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第三十九条（节选）　人力资源和社会保障、农牧、商务等部门以及工会等组织结合技能人才队伍建设需要，组织开展职业技能竞赛活动，
实际情况和需要核对
-/
def check_b867e2a67988_39 : Rule :=
  ⟨"人力资源和社会保障、农牧、商务等部门以及工会等组织", .record, .need, "结合技能人才队伍建设需要", "组织开展职业技能竞赛活动"⟩
theorem rule_b867e2a67988_39 (e : Evidence) :
    review check_b867e2a67988_39 e = .matched ↔ confirmed check_b867e2a67988_39 e :=
  matched_iff check_b867e2a67988_39 e
example : tests check_b867e2a67988_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第八条（节选）　本市促进公共气象数据开放和应用，市气象主管机构按照安全可控、分类分级等要求，依法向社会开放公共气象数据。
明列依据与办理记录核对
-/
def check_0b71e1d3bd4a_8 : Rule :=
  ⟨"本市促进公共气象数据开放和应用，市气象主管机构", .record, .requirement, "按照安全可控、分类分级等要求", "依法向社会开放公共气象数据"⟩
theorem rule_0b71e1d3bd4a_8 (e : Evidence) :
    review check_0b71e1d3bd4a_8 e = .matched ↔ confirmed check_0b71e1d3bd4a_8 e :=
  matched_iff check_0b71e1d3bd4a_8 e
example : tests check_0b71e1d3bd4a_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第二十一条（节选）　网信部门应当根据法律、行政法规和国家有关规定，会同有关主管部门建立健全网络信息内容服务严重失信联合惩戒机制，
明列依据与办理记录核对
-/
def check_fd355c1b82ca_21 : Rule :=
  ⟨"网信部门", .duty, .rule, "根据法律、行政法规和国家有关规定", "会同有关主管部门建立健全网络信息内容服务严重失信联合惩戒机制"⟩
theorem rule_fd355c1b82ca_21 (e : Evidence) :
    review check_fd355c1b82ca_21 e = .matched ↔ confirmed check_fd355c1b82ca_21 e :=
  matched_iff check_fd355c1b82ca_21 e
example : tests check_fd355c1b82ca_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第十一条（节选）　市、旗县区人民政府农业农村主管部门应当按照国家有关规定，在本行政区域内组织建设或者整合应用耕地质量等级信息系统，
明列依据与办理记录核对
-/
def check_869544b9b7d2_11 : Rule :=
  ⟨"市、旗县区人民政府农业农村主管部门", .duty, .rule, "按照国家有关规定", "在本行政区域内组织建设或者整合应用耕地质量等级信息系统"⟩
theorem rule_869544b9b7d2_11 (e : Evidence) :
    review check_869544b9b7d2_11 e = .matched ↔ confirmed check_869544b9b7d2_11 e :=
  matched_iff check_869544b9b7d2_11 e
example : tests check_869544b9b7d2_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第十六条（节选）　街道办事处应当结合辖区实际，依据事权范围制定接诉即办制度规范，
实际情况和需要核对
-/
def check_f0d140b1bfe4_16 : Rule :=
  ⟨"街道办事处", .duty, .circumstance, "结合辖区实际", "依据事权范围制定接诉即办制度规范"⟩
theorem rule_f0d140b1bfe4_16 (e : Evidence) :
    review check_f0d140b1bfe4_16 e = .matched ↔ confirmed check_f0d140b1bfe4_16 e :=
  matched_iff check_f0d140b1bfe4_16 e
example : tests check_f0d140b1bfe4_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
