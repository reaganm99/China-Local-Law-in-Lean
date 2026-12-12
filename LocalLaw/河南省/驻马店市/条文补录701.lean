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

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好中小学校幼儿园餐饮管理工作。
乡镇和街道职责
-/
def check_1074fba9df06_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好中小学校幼儿园餐饮管理工作", false⟩
theorem rule_1074fba9df06_5 (xs : List Entry) :
    review check_1074fba9df06_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1074fba9df06_5 x :=
  witness _ _
example : tests check_1074fba9df06_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第十三条（节选）　任何单位和个人不得克扣、截留、挤占和挪用营养膳食补助资金。
普遍禁止
-/
def check_1074fba9df06_13 : Rule := ⟨.publicActors, "任何单位和个人", "克扣、截留、挤占和挪用营养膳食补助资金", true⟩
theorem rule_1074fba9df06_13 (xs : List Entry) :
    review check_1074fba9df06_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1074fba9df06_13 x :=
  witness _ _
example : tests check_1074fba9df06_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第十五条（节选）　乡镇人民政府、街道办事处应当建立农村生活垃圾治理日常巡查机制，发现问题及时处理，督促有关单位和个人依法履行环境卫生保洁义务。
乡镇和街道职责
-/
def check_31768060d934_15 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立农村生活垃圾治理日常巡查机制，发现问题及时处理，督促有关单位和个人依法履行环境卫生保洁义务", false⟩
theorem rule_31768060d934_15 (xs : List Entry) :
    review check_31768060d934_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31768060d934_15 x :=
  witness _ _
example : tests check_31768060d934_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第十六条（节选）　任何单位和个人不得擅自更换行道树种。
普遍禁止
-/
def check_7b62e7946981_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自更换行道树种", true⟩
theorem rule_7b62e7946981_16 (xs : List Entry) :
    review check_7b62e7946981_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b62e7946981_16 x :=
  witness _ _
example : tests check_7b62e7946981_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当加强专职消防救援队和消防安全服务中心建设，落实消防安全网格化管理措施，指导、支持和帮助村（居）民委员会开展群众性消防工作，做好居民住宅区防火巡查、宣传教育、督促隐患整改等工作。
乡镇和街道职责
-/
def check_3a3abd587f2f_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强专职消防救援队和消防安全服务中心建设，落实消防安全网格化管理措施，指导、支持和帮助村（居）民委员会开展群众性消防工作，做好居民住宅区防火巡查、宣传教育、督促隐患整改等工作", false⟩
theorem rule_3a3abd587f2f_3 (xs : List Entry) :
    review check_3a3abd587f2f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a3abd587f2f_3 x :=
  witness _ _
example : tests check_3a3abd587f2f_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当配合相关部门做好辖区内的燃气管理工作。
乡镇和街道职责
-/
def check_7a125f218c58_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合相关部门做好辖区内的燃气管理工作", false⟩
theorem rule_7a125f218c58_4 (xs : List Entry) :
    review check_7a125f218c58_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a125f218c58_4 x :=
  witness _ _
example : tests check_7a125f218c58_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第十一条（节选）　任何单位和个人不得在建设成本之外收取燃气初装费、开口费、点火费等费用。
普遍禁止
-/
def check_7a125f218c58_11 : Rule := ⟨.publicActors, "任何单位和个人", "在建设成本之外收取燃气初装费、开口费、点火费等费用", true⟩
theorem rule_7a125f218c58_11 (xs : List Entry) :
    review check_7a125f218c58_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a125f218c58_11 x :=
  witness _ _
example : tests check_7a125f218c58_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当督促电梯使用单位排查电梯使用安全隐患，协助有关部门做好电梯安全事故调查处理、隐患整改、日常监督检查等电梯安全监督管理工作。
乡镇和街道职责
-/
def check_a070b3695fb3_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "督促电梯使用单位排查电梯使用安全隐患，协助有关部门做好电梯安全事故调查处理、隐患整改、日常监督检查等电梯安全监督管理工作", false⟩
theorem rule_a070b3695fb3_4 (xs : List Entry) :
    review check_a070b3695fb3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a070b3695fb3_4 x :=
  witness _ _
example : tests check_a070b3695fb3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
