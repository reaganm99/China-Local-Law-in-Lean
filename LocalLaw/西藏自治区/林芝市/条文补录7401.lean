import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第六十一条（节选）　市人民政府规章的制定、修改、废止，依照《中华人民共和国立法法》和国务院的有关规定执行。
明列依据与办理记录核对
-/
def check_50e926db5f3d_61 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止，", .record, .rule, "依照《中华人民共和国立法法》和国务院的有关规定", "执行"⟩
theorem rule_50e926db5f3d_61 (e : Evidence) :
    review check_50e926db5f3d_61 e = .matched ↔ confirmed check_50e926db5f3d_61 e :=
  matched_iff check_50e926db5f3d_61 e
example : tests check_50e926db5f3d_61 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第十一条（节选）　地方重点公益林的保护和管理按照有关规定执行。
明列依据与办理记录核对
-/
def check_f5e18b26812c_11 : Rule :=
  ⟨"地方重点公益林的保护和管理", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_f5e18b26812c_11 (e : Evidence) :
    review check_f5e18b26812c_11 e = .matched ↔ confirmed check_f5e18b26812c_11 e :=
  matched_iff check_f5e18b26812c_11 e
example : tests check_f5e18b26812c_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第十五条（节选）　生态公益林的造林、抚育和林分改造等工程项目的设计、施工由林业和草原主管部门按有关规定实行招标投标，
明列依据与办理记录核对
-/
def check_f5e18b26812c_15 : Rule :=
  ⟨"生态公益林的造林、抚育和林分改造等工程项目的设计、施工由林业和草原主管部门", .record, .rule, "按有关规定", "实行招标投标"⟩
theorem rule_f5e18b26812c_15 (e : Evidence) :
    review check_f5e18b26812c_15 e = .matched ↔ confirmed check_f5e18b26812c_15 e :=
  matched_iff check_f5e18b26812c_15 e
example : tests check_f5e18b26812c_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第十六条（节选）　市、雅鲁藏布江流域县（区）人民政府对雅鲁藏布江重要支流源头实行严格保护，依照有关规定建立国家公园、自然保护区、自然公园等自然保护地，
明列依据与办理记录核对
-/
def check_bca12989c8dc_16 : Rule :=
  ⟨"市、雅鲁藏布江流域县（区）人民政府对雅鲁藏布江重要支流源头实行严格保护，", .record, .rule, "依照有关规定", "建立国家公园、自然保护区、自然公园等自然保护地"⟩
theorem rule_bca12989c8dc_16 (e : Evidence) :
    review check_bca12989c8dc_16 e = .matched ↔ confirmed check_bca12989c8dc_16 e :=
  matched_iff check_bca12989c8dc_16 e
example : tests check_bca12989c8dc_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第四十七条（节选）　市人民政府与拉萨市、日喀则市、山南市人民政府依据国家、自治区关于流域生态保护补偿有关规定，采取签订协议等方式建立生态保护补偿长效机制，
明列依据与办理记录核对
-/
def check_bca12989c8dc_47 : Rule :=
  ⟨"市人民政府与拉萨市、日喀则市、山南市人民政府", .record, .rule, "依据国家、自治区关于流域生态保护补偿有关规定", "采取签订协议等方式建立生态保护补偿长效机制"⟩
theorem rule_bca12989c8dc_47 (e : Evidence) :
    review check_bca12989c8dc_47 e = .matched ↔ confirmed check_bca12989c8dc_47 e :=
  matched_iff check_bca12989c8dc_47 e
example : tests check_bca12989c8dc_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
