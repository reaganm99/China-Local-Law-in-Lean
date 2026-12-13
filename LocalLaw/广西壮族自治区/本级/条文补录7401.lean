import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第五条（节选）　县级以上人民政府发展改革、教育、财政、国土资源、环境保护、建设（规划）、交通运输、水利、农业、林业、卫生、新闻出版广电、水产畜牧兽医等有关行政主管部门依照各自职责做好乡村清洁相关工作。
明列依据与办理记录核对
-/
def check_72bb4eca39cd_5 : Rule :=
  ⟨"县级以上人民政府发展改革、教育、财政、国土资源、环境保护、建设（规划）、交通运输、水利、农业、林业、卫生、新闻出版广电、水产畜牧兽医等有关行政主管部门", .record, .division, "依照各自职责", "做好乡村清洁相关工作"⟩
theorem rule_72bb4eca39cd_5 (e : Evidence) :
    review check_72bb4eca39cd_5 e = .matched ↔ confirmed check_72bb4eca39cd_5 e :=
  matched_iff check_72bb4eca39cd_5 e
example : tests check_72bb4eca39cd_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第三十五条（节选）　列入会议议程的地方性法规议案，依照《广西壮族自治区立法条例》的规定办理。
明列依据与办理记录核对
-/
def check_b0c84ee8f95e_35 : Rule :=
  ⟨"列入会议议程的地方性法规议案，", .record, .rule, "依照《广西壮族自治区立法条例》的规定", "办理"⟩
theorem rule_b0c84ee8f95e_35 (e : Evidence) :
    review check_b0c84ee8f95e_35 e = .matched ↔ confirmed check_b0c84ee8f95e_35 e :=
  matched_iff check_b0c84ee8f95e_35 e
example : tests check_b0c84ee8f95e_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第六十八条（节选）　自治区人民代表大会会议期间，大会秘书处根据需要，为少数民族代表提供翻译。
实际情况和需要核对
-/
def check_b0c84ee8f95e_68 : Rule :=
  ⟨"自治区人民代表大会会议期间，大会秘书处", .record, .need, "根据需要", "为少数民族代表提供翻译"⟩
theorem rule_b0c84ee8f95e_68 (e : Evidence) :
    review check_b0c84ee8f95e_68 e = .matched ↔ confirmed check_b0c84ee8f95e_68 e :=
  matched_iff check_b0c84ee8f95e_68 e
example : tests check_b0c84ee8f95e_68 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第十一条（节选）　自治区人民政府可以根据水环境质量改善目标的需要，对环境容量小、生态环境脆弱、环境风险高的地区或者特定行业执行水污染物排放标准的特别排放限值。
明列依据与可选行为核对
-/
def check_3d2ad24e5d8b_11 : Rule :=
  ⟨"自治区人民政府", .option, .need, "根据水环境质量改善目标的需要", "对环境容量小、生态环境脆弱、环境风险高的地区或者特定行业执行水污染物排放标准的特别排放限值"⟩
theorem rule_3d2ad24e5d8b_11 (e : Evidence) :
    review check_3d2ad24e5d8b_11 e = .matched ↔ confirmed check_3d2ad24e5d8b_11 e :=
  matched_iff check_3d2ad24e5d8b_11 e
example : tests check_3d2ad24e5d8b_11 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第五条（节选）　县级以上人民政府其他有关部门，按照各自职责做好生态文明建设工作。
明列依据与办理记录核对
-/
def check_d8d4949f1a9a_5 : Rule :=
  ⟨"县级以上人民政府其他有关部门，", .record, .division, "按照各自职责", "做好生态文明建设工作"⟩
theorem rule_d8d4949f1a9a_5 (e : Evidence) :
    review check_d8d4949f1a9a_5 e = .matched ↔ confirmed check_d8d4949f1a9a_5 e :=
  matched_iff check_d8d4949f1a9a_5 e
example : tests check_d8d4949f1a9a_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第二十二条（节选）　本自治区的政府粮食储备总量规模按照国务院有关规定执行。
明列依据与办理记录核对
-/
def check_81ffe1dcd294_22 : Rule :=
  ⟨"本自治区的政府粮食储备总量规模", .record, .rule, "按照国务院有关规定", "执行"⟩
theorem rule_81ffe1dcd294_22 (e : Evidence) :
    review check_81ffe1dcd294_22 e = .matched ↔ confirmed check_81ffe1dcd294_22 e :=
  matched_iff check_81ffe1dcd294_22 e
example : tests check_81ffe1dcd294_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第四条（节选）　食品生产经营者应当依照法律、法规和食品安全标准从事生产经营活动，
明列依据与办理记录核对
-/
def check_17b6ffb4d880_4 : Rule :=
  ⟨"食品生产经营者", .duty, .standard, "依照法律、法规和食品安全标准", "从事生产经营活动"⟩
theorem rule_17b6ffb4d880_4 (e : Evidence) :
    review check_17b6ffb4d880_4 e = .matched ↔ confirmed check_17b6ffb4d880_4 e :=
  matched_iff check_17b6ffb4d880_4 e
example : tests check_17b6ffb4d880_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
