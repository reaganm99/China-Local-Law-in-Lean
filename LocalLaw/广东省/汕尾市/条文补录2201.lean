import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第二十一条（节选）　穿越镇、村的铁路，由辖区内的铁路主管部门负责；
办理管理主体
-/
def check_2e46446fe4ad_21 : Rule := ⟨"穿越镇、村的铁路，", "辖区内的铁路主管部门", .administer, "负责", false, false⟩
theorem rule_2e46446fe4ad_21 (e : Evidence) :
    review check_2e46446fe4ad_21 e = .missing ↔ gap check_2e46446fe4ad_21 e :=
  gap_iff check_2e46446fe4ad_21 e
example : tests check_2e46446fe4ad_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第六条（节选）　其他区域依法由有关部门实施。
组织实施主体
-/
def check_54e14f82404f_6 : Rule := ⟨"其他区域依法", "有关部门", .organize, "实施", false, false⟩
theorem rule_54e14f82404f_6 (e : Evidence) :
    review check_54e14f82404f_6 e = .missing ↔ gap check_54e14f82404f_6 e :=
  gap_iff check_54e14f82404f_6 e
example : tests check_54e14f82404f_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第十四条（节选）　跨县（市、区）的由市市容和环境卫生行政主管部门确定。
决定审批主体
-/
def check_54e14f82404f_14 : Rule := ⟨"跨县（市、区）的", "市市容和环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_54e14f82404f_14 (e : Evidence) :
    review check_54e14f82404f_14 e = .missing ↔ gap check_54e14f82404f_14 e :=
  gap_iff check_54e14f82404f_14 e
example : tests check_54e14f82404f_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第三十一条（节选）　家庭病床具体管理办法由市人民政府制定。
制定编制主体
-/
def check_e4d13a3da7b5_31 : Rule := ⟨"家庭病床具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e4d13a3da7b5_31 (e : Evidence) :
    review check_e4d13a3da7b5_31 e = .missing ↔ gap check_e4d13a3da7b5_31 e :=
  gap_iff check_e4d13a3da7b5_31 e
example : tests check_e4d13a3da7b5_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第二十三条（节选）　未能及时移交的，扬尘污染防治工作由建设单位负责实施。
办理管理主体
-/
def check_6f3808e8ec6e_23 : Rule := ⟨"未能及时移交的，扬尘污染防治工作", "建设单位", .administer, "负责实施", false, false⟩
theorem rule_6f3808e8ec6e_23 (e : Evidence) :
    review check_6f3808e8ec6e_23 e = .missing ↔ gap check_6f3808e8ec6e_23 e :=
  gap_iff check_6f3808e8ec6e_23 e
example : tests check_6f3808e8ec6e_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第四十一条（节选）　其他区域依法由有关部门实施。
组织实施主体
-/
def check_6f3808e8ec6e_41 : Rule := ⟨"其他区域依法", "有关部门", .organize, "实施", false, false⟩
theorem rule_6f3808e8ec6e_41 (e : Evidence) :
    review check_6f3808e8ec6e_41 e = .missing ↔ gap check_6f3808e8ec6e_41 e :=
  gap_iff check_6f3808e8ec6e_41 e
example : tests check_6f3808e8ec6e_41 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第七条（节选）　专家委员会的组成办法和议事规则，由市人民政府制定。
制定编制主体
-/
def check_af3e5da15d36_7 : Rule := ⟨"专家委员会的组成办法和议事规则，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_af3e5da15d36_7 (e : Evidence) :
    review check_af3e5da15d36_7 e = .missing ↔ gap check_af3e5da15d36_7 e :=
  gap_iff check_af3e5da15d36_7 e
example : tests check_af3e5da15d36_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
