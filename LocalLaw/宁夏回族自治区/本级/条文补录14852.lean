import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第三十六条（节选）　当事人对行政机关做出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_c16c85cf3155_36 : Rule := ⟨.may, some "当事人对行政机关做出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c16c85cf3155_36 (x : Request) :
    basis check_c16c85cf3155_36 x = .allowed ↔ established check_c16c85cf3155_36 x :=
  basis_iff check_c16c85cf3155_36 x
example : tests check_c16c85cf3155_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第四十七条（节选）　当事人对市容环境卫生行政主管部门作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_788d88d6087e_47 : Rule := ⟨.may, some "当事人对市容环境卫生行政主管部门作出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_788d88d6087e_47 (x : Request) :
    basis check_788d88d6087e_47 x = .allowed ↔ established check_788d88d6087e_47 x :=
  basis_iff check_788d88d6087e_47 x
example : tests check_788d88d6087e_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第四十一条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_6ee58cbdb214_41 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_6ee58cbdb214_41 (x : Request) :
    basis check_6ee58cbdb214_41 x = .allowed ↔ established check_6ee58cbdb214_41 x :=
  basis_iff check_6ee58cbdb214_41 x
example : tests check_6ee58cbdb214_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第二十八条（节选）　当事人对行政处罚决定不服的，有权依法申请行政复议或者提起诉讼。
条件权利行使
-/
def check_3a00ab540ea8_28 : Rule := ⟨.right, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起诉讼"⟩
theorem rule_3a00ab540ea8_28 (x : Request) :
    basis check_3a00ab540ea8_28 x = .entitled ↔ established check_3a00ab540ea8_28 x :=
  basis_iff check_3a00ab540ea8_28 x
example : tests check_3a00ab540ea8_28 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第二十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_08ed4e88bc27_27 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_08ed4e88bc27_27 (x : Request) :
    basis check_08ed4e88bc27_27 x = .allowed ↔ established check_08ed4e88bc27_27 x :=
  basis_iff check_08ed4e88bc27_27 x
example : tests check_08ed4e88bc27_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
