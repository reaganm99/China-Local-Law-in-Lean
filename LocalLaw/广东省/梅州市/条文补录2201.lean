import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第四条（节选）　亲清新型政商关系行为清单由市人民政府及其有关部门制定。
制定编制主体
-/
def check_0d0b2a2cfba9_4 : Rule := ⟨"亲清新型政商关系行为清单", "市人民政府及其有关部门", .prepare, "制定", false, false⟩
theorem rule_0d0b2a2cfba9_4 (e : Evidence) :
    review check_0d0b2a2cfba9_4 e = .missing ↔ gap check_0d0b2a2cfba9_4 e :=
  gap_iff check_0d0b2a2cfba9_4 e
example : tests check_0d0b2a2cfba9_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第十二条（节选）　跨行政区域管理责任人不明确的，由共同的上一级人民政府环境卫生主管部门确定。
决定审批主体
-/
def check_cf4c0f4f1741_12 : Rule := ⟨"跨行政区域管理责任人不明确的，", "共同的上一级人民政府环境卫生主管部门", .decide, "确定", false, false⟩
theorem rule_cf4c0f4f1741_12 (e : Evidence) :
    review check_cf4c0f4f1741_12 e = .missing ↔ gap check_cf4c0f4f1741_12 e :=
  gap_iff check_cf4c0f4f1741_12 e
example : tests check_cf4c0f4f1741_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第二十五条（节选）　村民委员会筹集的农村生活垃圾处理费由村民委员会统一管理，
办理管理主体
-/
def check_cf4c0f4f1741_25 : Rule := ⟨"村民委员会筹集的农村生活垃圾处理费", "村民委员会", .administer, "统一管理", false, false⟩
theorem rule_cf4c0f4f1741_25 (e : Evidence) :
    review check_cf4c0f4f1741_25 e = .missing ↔ gap check_cf4c0f4f1741_25 e :=
  gap_iff check_cf4c0f4f1741_25 e
example : tests check_cf4c0f4f1741_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第十六条（节选）　立法规划和年度立法计划需要进行调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_91a94061c1d1_16 : Rule := ⟨"立法规划和年度立法计划需要进行调整的，", "市人民代表大会常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_91a94061c1d1_16 (e : Evidence) :
    review check_91a94061c1d1_16 e = .missing ↔ gap check_91a94061c1d1_16 e :=
  gap_iff check_91a94061c1d1_16 e
example : tests check_91a94061c1d1_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第十三条（节选）　政府储备的土地，由自然资源主管部门负责。
办理管理主体
-/
def check_e4f9fb83b21e_13 : Rule := ⟨"政府储备的土地，", "自然资源主管部门", .administer, "负责", false, false⟩
theorem rule_e4f9fb83b21e_13 (e : Evidence) :
    review check_e4f9fb83b21e_13 e = .missing ↔ gap check_e4f9fb83b21e_13 e :=
  gap_iff check_e4f9fb83b21e_13 e
example : tests check_e4f9fb83b21e_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第五十八条（节选）　实施相对集中行政处罚的，依法由有关综合行政执法部门实施；
组织实施主体
-/
def check_e4f9fb83b21e_58 : Rule := ⟨"实施相对集中行政处罚的，依法", "有关综合行政执法部门", .organize, "实施", false, false⟩
theorem rule_e4f9fb83b21e_58 (e : Evidence) :
    review check_e4f9fb83b21e_58 e = .missing ↔ gap check_e4f9fb83b21e_58 e :=
  gap_iff check_e4f9fb83b21e_58 e
example : tests check_e4f9fb83b21e_58 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第十条（节选）　在省管河道、市管河道采砂的，由市人民政府水行政部门实施许可；
组织实施主体
-/
def check_bb723ed03acb_10 : Rule := ⟨"在省管河道、市管河道采砂的，", "市人民政府水行政部门", .organize, "实施许可", false, false⟩
theorem rule_bb723ed03acb_10 (e : Evidence) :
    review check_bb723ed03acb_10 e = .missing ↔ gap check_bb723ed03acb_10 e :=
  gap_iff check_bb723ed03acb_10 e
example : tests check_bb723ed03acb_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第十九条（节选）　海绵城市设施运营维护的管理办法，由市人民政府制定。
制定编制主体
-/
def check_28e0f18d3994_19 : Rule := ⟨"海绵城市设施运营维护的管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_28e0f18d3994_19 (e : Evidence) :
    review check_28e0f18d3994_19 e = .missing ↔ gap check_28e0f18d3994_19 e :=
  gap_iff check_28e0f18d3994_19 e
example : tests check_28e0f18d3994_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第八条（节选）　专家咨询委员会的组成办法和议事规则，由市人民政府制定。
制定编制主体
-/
def check_dc5c40e35aa3_8 : Rule := ⟨"专家咨询委员会的组成办法和议事规则，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_dc5c40e35aa3_8 (e : Evidence) :
    review check_dc5c40e35aa3_8 e = .missing ↔ gap check_dc5c40e35aa3_8 e :=
  gap_iff check_dc5c40e35aa3_8 e
example : tests check_dc5c40e35aa3_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
