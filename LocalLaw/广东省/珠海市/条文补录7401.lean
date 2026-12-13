import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第九条（节选）　从事档案管理、整理、评估、咨询、技术等服务的中介机构须经依法设立，依照有关法律、法规及档案行政管理部门的规定开展业务。
明列依据与办理记录核对
-/
def check_fe9a5c343e04_9 : Rule :=
  ⟨"从事档案管理、整理、评估、咨询、技术等服务的中介机构须经依法设立，", .record, .rule, "依照有关法律、法规及档案行政管理部门的规定", "开展业务"⟩
theorem rule_fe9a5c343e04_9 (e : Evidence) :
    review check_fe9a5c343e04_9 e = .matched ↔ confirmed check_fe9a5c343e04_9 e :=
  matched_iff check_fe9a5c343e04_9 e
example : tests check_fe9a5c343e04_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第三十九条（节选）　销毁档案按照档案管理的有关规定执行。
明列依据与办理记录核对
-/
def check_fe9a5c343e04_39 : Rule :=
  ⟨"销毁档案", .record, .rule, "按照档案管理的有关规定", "执行"⟩
theorem rule_fe9a5c343e04_39 (e : Evidence) :
    review check_fe9a5c343e04_39 e = .matched ↔ confirmed check_fe9a5c343e04_39 e :=
  matched_iff check_fe9a5c343e04_39 e
example : tests check_fe9a5c343e04_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第四十四条（节选）　公民、法人和其他组织利用档案的，档案机构按照物价管理部门核定的标准收取费用。
明列依据与办理记录核对
-/
def check_fe9a5c343e04_44 : Rule :=
  ⟨"公民、法人和其他组织利用档案的，档案机构", .record, .standard, "按照物价管理部门核定的标准", "收取费用"⟩
theorem rule_fe9a5c343e04_44 (e : Evidence) :
    review check_fe9a5c343e04_44 e = .matched ↔ confirmed check_fe9a5c343e04_44 e :=
  matched_iff check_fe9a5c343e04_44 e
example : tests check_fe9a5c343e04_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第二十三条（节选）　港口企业和其他从事港口业务的单位，应当按国家规定向港口主管部门报送统计报表。
明列依据与办理记录核对
-/
def check_4ad8bd349c7e_23 : Rule :=
  ⟨"港口企业和其他从事港口业务的单位，", .duty, .rule, "按国家规定", "向港口主管部门报送统计报表"⟩
theorem rule_4ad8bd349c7e_23 (e : Evidence) :
    review check_4ad8bd349c7e_23 e = .matched ↔ confirmed check_4ad8bd349c7e_23 e :=
  matched_iff check_4ad8bd349c7e_23 e
example : tests check_4ad8bd349c7e_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第二十二条（节选）　对伪造、变造、转移、隐匿、删改、毁弃与社会保险基金有关的会计凭证、会计帐簿、会计报表以及其他资料的行为，按照国家有关法律规定处理。
明列依据与办理记录核对
-/
def check_dca747e4086d_22 : Rule :=
  ⟨"对伪造、变造、转移、隐匿、删改、毁弃与社会保险基金有关的会计凭证、会计帐簿、会计报表以及其他资料的行为，", .record, .rule, "按照国家有关法律规定", "处理"⟩
theorem rule_dca747e4086d_22 (e : Evidence) :
    review check_dca747e4086d_22 e = .matched ↔ confirmed check_dca747e4086d_22 e :=
  matched_iff check_dca747e4086d_22 e
example : tests check_dca747e4086d_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
