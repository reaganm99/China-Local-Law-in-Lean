import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第十一条（节选）　除法律、行政法规另有规定外，涉企经营许可事项不得作为企业登记的前置条件。
另有规定例外核对
-/
def check_e58a39aaac9d_11 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，涉企经营许可事项不得作为企业登记的前置条件", .law, [.administrative], false⟩
theorem rule_e58a39aaac9d_11 (e : Evidence) :
    review check_e58a39aaac9d_11 e = branch check_e58a39aaac9d_11 ↔ matched check_e58a39aaac9d_11 e :=
  branch_iff check_e58a39aaac9d_11 e
example : tests check_e58a39aaac9d_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第十八条（节选）　除法律、法规另有规定外，同级公共管理和服务机构以及上下级机构之间应当共享公共数据，公共数据共享权限和流程按照国家和省有关规定执行。
另有规定例外核对
-/
def check_e58a39aaac9d_18 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，同级公共管理和服务机构以及上下级机构之间应当共享公共数据，公共数据共享权限和流程按照国家和省有关规定执行", .law, [.regulation], false⟩
theorem rule_e58a39aaac9d_18 (e : Evidence) :
    review check_e58a39aaac9d_18 e = branch check_e58a39aaac9d_18 ↔ matched check_e58a39aaac9d_18 e :=
  branch_iff check_e58a39aaac9d_18 e
example : tests check_e58a39aaac9d_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第三十一条（节选）　除法律、法规另有规定外，本市各级人民政府和有关部门签发的电子证照应当向电子证照库实时归集。
另有规定例外核对
-/
def check_e58a39aaac9d_31 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，本市各级人民政府和有关部门签发的电子证照应当向电子证照库实时归集", .law, [.regulation], false⟩
theorem rule_e58a39aaac9d_31 (e : Evidence) :
    review check_e58a39aaac9d_31 e = branch check_e58a39aaac9d_31 ↔ matched check_e58a39aaac9d_31 e :=
  branch_iff check_e58a39aaac9d_31 e
example : tests check_e58a39aaac9d_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第三十三条（节选）　除法律、法规另有规定外，已经实施区域评估的，不再对市场主体提出单独评估要求。
另有规定例外核对
-/
def check_e58a39aaac9d_33 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，已经实施区域评估的，不再对市场主体提出单独评估要求", .law, [.regulation], false⟩
theorem rule_e58a39aaac9d_33 (e : Evidence) :
    review check_e58a39aaac9d_33 e = branch check_e58a39aaac9d_33 ↔ matched check_e58a39aaac9d_33 e :=
  branch_iff check_e58a39aaac9d_33 e
example : tests check_e58a39aaac9d_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第二条（节选）　湖泊、水库、航道的管理和水污染防治，法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_dbd6dfd775c8_2 : Rule :=
  ⟨"湖泊、水库、航道的管理和水污染防治，", "法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_dbd6dfd775c8_2 (e : Evidence) :
    review check_dbd6dfd775c8_2 e = branch check_dbd6dfd775c8_2 ↔ matched check_dbd6dfd775c8_2 e :=
  branch_iff check_dbd6dfd775c8_2 e
example : tests check_dbd6dfd775c8_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
