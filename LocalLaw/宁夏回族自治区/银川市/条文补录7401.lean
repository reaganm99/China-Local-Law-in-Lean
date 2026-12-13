import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第十三条（节选）　市自然资源主管部门会同历史文化街区、历史建筑所在地县（市）区人民政府依据历史文化名城保护规划，编制历史文化街区保护规划、历史建筑保护和利用规划，
明列依据与办理记录核对
-/
def check_c0619fd4103b_13 : Rule :=
  ⟨"市自然资源主管部门会同历史文化街区、历史建筑所在地县（市）区人民政府", .record, .plan, "依据历史文化名城保护规划", "编制历史文化街区保护规划、历史建筑保护和利用规划"⟩
theorem rule_c0619fd4103b_13 (e : Evidence) :
    review check_c0619fd4103b_13 e = .matched ↔ confirmed check_c0619fd4103b_13 e :=
  matched_iff check_c0619fd4103b_13 e
example : tests check_c0619fd4103b_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第十二条（节选）　建设项目在投入生产或者使用之前，建设单位应当依照有关法律法规的规定，对配套建设的噪声污染防治设施进行验收，
明列依据与办理记录核对
-/
def check_7ce56fcc2d7c_12 : Rule :=
  ⟨"建设项目在投入生产或者使用之前，建设单位", .duty, .rule, "依照有关法律法规的规定", "对配套建设的噪声污染防治设施进行验收"⟩
theorem rule_7ce56fcc2d7c_12 (e : Evidence) :
    review check_7ce56fcc2d7c_12 e = .matched ↔ confirmed check_7ce56fcc2d7c_12 e :=
  matched_iff check_7ce56fcc2d7c_12 e
example : tests check_7ce56fcc2d7c_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第十五条（节选）　城市更新片区策划方案、年度实施计划确需调整的，按照程序报批。
明列依据与办理记录核对
-/
def check_919a965d6b6f_15 : Rule :=
  ⟨"城市更新片区策划方案、年度实施计划确需调整的，", .record, .process, "按照程序", "报批"⟩
theorem rule_919a965d6b6f_15 (e : Evidence) :
    review check_919a965d6b6f_15 e = .matched ↔ confirmed check_919a965d6b6f_15 e :=
  matched_iff check_919a965d6b6f_15 e
example : tests check_919a965d6b6f_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第三十六条（节选）　城市综合管廊的规划、建设、收费标准等，按照《宁夏回族自治区城镇地下管线管理条例》的规定执行。
明列依据与办理记录核对
-/
def check_bf4c1a855f11_36 : Rule :=
  ⟨"城市综合管廊的规划、建设、收费标准等，", .record, .rule, "按照《宁夏回族自治区城镇地下管线管理条例》的规定", "执行"⟩
theorem rule_bf4c1a855f11_36 (e : Evidence) :
    review check_bf4c1a855f11_36 e = .matched ↔ confirmed check_bf4c1a855f11_36 e :=
  matched_iff check_bf4c1a855f11_36 e
example : tests check_bf4c1a855f11_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第二十八条（节选）　对具备可再生能源利用条件的建筑工程，建设单位应当根据建筑项目所在地的实际情况，优先选择太阳能、浅层地能等可再生能源，
实际情况和需要核对
-/
def check_7a9044e63150_28 : Rule :=
  ⟨"对具备可再生能源利用条件的建筑工程，建设单位", .duty, .circumstance, "根据建筑项目所在地的实际情况", "优先选择太阳能、浅层地能等可再生能源"⟩
theorem rule_7a9044e63150_28 (e : Evidence) :
    review check_7a9044e63150_28 e = .matched ↔ confirmed check_7a9044e63150_28 e :=
  matched_iff check_7a9044e63150_28 e
example : tests check_7a9044e63150_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文节选
第二条（节选）　附带商业宣传内容的，按照户外广告设置管理有关规定执行。
明列依据与办理记录核对
-/
def check_246ce45bf2fa_2 : Rule :=
  ⟨"附带商业宣传内容的，", .record, .rule, "按照户外广告设置管理有关规定", "执行"⟩
theorem rule_246ce45bf2fa_2 (e : Evidence) :
    review check_246ce45bf2fa_2 e = .matched ↔ confirmed check_246ce45bf2fa_2 e :=
  matched_iff check_246ce45bf2fa_2 e
example : tests check_246ce45bf2fa_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第十二条（节选）　(六)按照国家有关规定开展国内外交流活动。
明列依据与办理记录核对
-/
def check_c05034812ede_12 : Rule :=
  ⟨"(六)", .record, .rule, "按照国家有关规定", "开展国内外交流活动"⟩
theorem rule_c05034812ede_12 (e : Evidence) :
    review check_c05034812ede_12 e = .matched ↔ confirmed check_c05034812ede_12 e :=
  matched_iff check_c05034812ede_12 e
example : tests check_c05034812ede_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
