import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第四十六条（节选）　具体审批的程序和期限按照《中华人民共和国行政许可法》规定执行。
明列依据与办理记录核对
-/
def check_2b7615f24642_46 : Rule :=
  ⟨"具体审批的程序和期限", .record, .rule, "按照《中华人民共和国行政许可法》规定", "执行"⟩
theorem rule_2b7615f24642_46 (e : Evidence) :
    review check_2b7615f24642_46 e = .matched ↔ confirmed check_2b7615f24642_46 e :=
  matched_iff check_2b7615f24642_46 e
example : tests check_2b7615f24642_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第三十九条（节选）　综合考虑城市更新项目土地整理投入、移交的公益用地或者建筑面积、配建基础设施和公共服务设施以及多地块联动改造等成本，以市场评估价为基础按程序确定土地价款。
明列依据与办理记录核对
-/
def check_6e7ba13f4f1d_39 : Rule :=
  ⟨"综合考虑城市更新项目土地整理投入、移交的公益用地或者建筑面积、配建基础设施和公共服务设施以及多地块联动改造等成本，以市场评估价为基础", .record, .process, "按程序", "确定土地价款"⟩
theorem rule_6e7ba13f4f1d_39 (e : Evidence) :
    review check_6e7ba13f4f1d_39 e = .matched ↔ confirmed check_6e7ba13f4f1d_39 e :=
  matched_iff check_6e7ba13f4f1d_39 e
example : tests check_6e7ba13f4f1d_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第六条（节选）　按照发展社会主义市场经济的要求，建立稳定的、多元化的城市绿化建设筹资机制。
明列依据与办理记录核对
-/
def check_1639ddf492bc_6 : Rule :=
  ⟨"", .record, .requirement, "按照发展社会主义市场经济的要求", "建立稳定的、多元化的城市绿化建设筹资机制"⟩
theorem rule_1639ddf492bc_6 (e : Evidence) :
    review check_1639ddf492bc_6 e = .matched ↔ confirmed check_1639ddf492bc_6 e :=
  matched_iff check_1639ddf492bc_6 e
example : tests check_1639ddf492bc_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第二条（节选）　基本农田保护区，是指对基本农田实行特殊保护而依照法定程序划定的区域。
明列依据与办理记录核对
-/
def check_057d1334abd3_2 : Rule :=
  ⟨"基本农田保护区，是指对基本农田实行特殊保护而", .record, .process, "依照法定程序", "划定的区域"⟩
theorem rule_057d1334abd3_2 (e : Evidence) :
    review check_057d1334abd3_2 e = .matched ↔ confirmed check_057d1334abd3_2 e :=
  matched_iff check_057d1334abd3_2 e
example : tests check_057d1334abd3_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第二十一条（节选）　收费标准按国家及省有关规定执行。
明列依据与办理记录核对
-/
def check_57bc783eebab_21 : Rule :=
  ⟨"收费标准", .record, .rule, "按国家及省有关规定", "执行"⟩
theorem rule_57bc783eebab_21 (e : Evidence) :
    review check_57bc783eebab_21 e = .matched ↔ confirmed check_57bc783eebab_21 e :=
  matched_iff check_57bc783eebab_21 e
example : tests check_57bc783eebab_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第三十一条（节选）　市、县（市、区）人民政府环境保护行政主管部门根据水功能区划要求，核定排污单位的水污染物排放量。
明列依据与办理记录核对
-/
def check_f6018a5a9fe2_31 : Rule :=
  ⟨"市、县（市、区）人民政府环境保护行政主管部门", .record, .requirement, "根据水功能区划要求", "核定排污单位的水污染物排放量"⟩
theorem rule_f6018a5a9fe2_31 (e : Evidence) :
    review check_f6018a5a9fe2_31 e = .matched ↔ confirmed check_f6018a5a9fe2_31 e :=
  matched_iff check_f6018a5a9fe2_31 e
example : tests check_f6018a5a9fe2_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第三十四条（节选）　农业灌溉、工业工程等用水价格，按照省、市价格行政主管部门批准的水价标准执行。
明列依据与办理记录核对
-/
def check_f6018a5a9fe2_34 : Rule :=
  ⟨"农业灌溉、工业工程等用水价格，", .record, .standard, "按照省、市价格行政主管部门批准的水价标准", "执行"⟩
theorem rule_f6018a5a9fe2_34 (e : Evidence) :
    review check_f6018a5a9fe2_34 e = .matched ↔ confirmed check_f6018a5a9fe2_34 e :=
  matched_iff check_f6018a5a9fe2_34 e
example : tests check_f6018a5a9fe2_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第二十一条（节选）　见义勇为致残人员符合享受工伤保险待遇条件的，按照工伤保险相关规定执行。
明列依据与办理记录核对
-/
def check_4c1e339b97ca_21 : Rule :=
  ⟨"见义勇为致残人员符合享受工伤保险待遇条件的，", .record, .rule, "按照工伤保险相关规定", "执行"⟩
theorem rule_4c1e339b97ca_21 (e : Evidence) :
    review check_4c1e339b97ca_21 e = .matched ↔ confirmed check_4c1e339b97ca_21 e :=
  matched_iff check_4c1e339b97ca_21 e
example : tests check_4c1e339b97ca_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
