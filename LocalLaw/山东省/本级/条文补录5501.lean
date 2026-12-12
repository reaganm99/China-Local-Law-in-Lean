import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第七十三条（节选）　对招用或者变相招用义务教育适龄儿童、少年的用人单位，由人力资源社会保障部门依法予以处罚，并责令用人单位将适龄儿童、少年送回原居住地交其父母或者其他法定监护人；
依法办理主体核对
-/
def check_98ff8c4e68c3_73 : Rule := ⟨"对招用或者变相招用义务教育适龄儿童、少年的用人单位，", "人力资源社会保障部门", .assigned, "予以处罚，并责令用人单位将适龄儿童、少年送回原居住地交其父母或者其他法定监护人"⟩
theorem rule_98ff8c4e68c3_73 (e : Evidence) :
    review check_98ff8c4e68c3_73 e = .confirmed ↔ verified check_98ff8c4e68c3_73 e :=
  verified_iff check_98ff8c4e68c3_73 e
example : tests check_98ff8c4e68c3_73 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第四十二条（节选）　对国家工作人员中的直接责任人员由体育行政部门依法给予行政处分。
依法办理主体核对
-/
def check_3c17d88d1e05_42 : Rule := ⟨"对国家工作人员中的直接责任人员", "体育行政部门", .assigned, "给予行政处分"⟩
theorem rule_3c17d88d1e05_42 (e : Evidence) :
    review check_3c17d88d1e05_42 e = .confirmed ↔ verified check_3c17d88d1e05_42 e :=
  verified_iff check_3c17d88d1e05_42 e
example : tests check_3c17d88d1e05_42 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第二十一条（节选）　干扰、阻挠审计决定执行的，由有关主管部门依法处罚。
依法办理主体核对
-/
def check_7333a7e5c99c_21 : Rule := ⟨"干扰、阻挠审计决定执行的，", "有关主管部门", .assigned, "处罚"⟩
theorem rule_7333a7e5c99c_21 (e : Evidence) :
    review check_7333a7e5c99c_21 e = .confirmed ↔ verified check_7333a7e5c99c_21 e :=
  verified_iff check_7333a7e5c99c_21 e
example : tests check_7333a7e5c99c_21 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第七条（节选）　省重点保护的野生动物名录，由省人民政府依法制定、公布和调整。
依法办理主体核对
-/
def check_4f44749c8740_7 : Rule := ⟨"省重点保护的野生动物名录，", "省人民政府", .assigned, "制定、公布和调整"⟩
theorem rule_4f44749c8740_7 (e : Evidence) :
    review check_4f44749c8740_7 e = .confirmed ↔ verified check_4f44749c8740_7 e :=
  verified_iff check_4f44749c8740_7 e
example : tests check_4f44749c8740_7 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第二十七条（节选）　承担国家和地方科技计划项目所完成的技术成果及其形成的知识产权，项目承担单位可以依法自主决定实施、许可他人实施、转让、作价入股，并取得相应的收益。
依法许可事项核对
-/
def check_65ecae6791f3_27 : Rule := ⟨"承担国家和地方科技计划项目所完成的技术成果及其形成的知识产权，", "项目承担单位", .permission, "自主决定实施、许可他人实施、转让、作价入股，并取得相应的收益"⟩
theorem rule_65ecae6791f3_27 (e : Evidence) :
    review check_65ecae6791f3_27 e = .confirmed ↔ verified check_65ecae6791f3_27 e :=
  verified_iff check_65ecae6791f3_27 e
example : tests check_65ecae6791f3_27 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第二十二条（节选）　对超过重点水污染物排放总量控制指标或者未完成水生态环境质量改善目标的地区，省人民政府生态环境主管部门应当依法暂停审批该地区新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。
依法履行事项核对
-/
def check_8979e7549857_22 : Rule := ⟨"对超过重点水污染物排放总量控制指标或者未完成水生态环境质量改善目标的地区，", "省人民政府生态环境主管部门", .duty, "暂停审批该地区新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表"⟩
theorem rule_8979e7549857_22 (e : Evidence) :
    review check_8979e7549857_22 e = .confirmed ↔ verified check_8979e7549857_22 e :=
  verified_iff check_8979e7549857_22 e
example : tests check_8979e7549857_22 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第十条（节选）　对不符合原规划要求建设的管道，管道企业应当依法履行改建、搬迁或者增加防护设施的义务。
依法履行事项核对
-/
def check_f8adb0b432aa_10 : Rule := ⟨"对不符合原规划要求建设的管道，", "管道企业", .duty, "履行改建、搬迁或者增加防护设施的义务"⟩
theorem rule_f8adb0b432aa_10 (e : Evidence) :
    review check_f8adb0b432aa_10 e = .confirmed ↔ verified check_f8adb0b432aa_10 e :=
  verified_iff check_f8adb0b432aa_10 e
example : tests check_f8adb0b432aa_10 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第七条（节选）　统计报表由各级人民政府统计机构依法实行统一管理。
依法办理主体核对
-/
def check_4a8782d81a4a_7 : Rule := ⟨"统计报表", "各级人民政府统计机构", .assigned, "实行统一管理"⟩
theorem rule_4a8782d81a4a_7 (e : Evidence) :
    review check_4a8782d81a4a_7 e = .confirmed ↔ verified check_4a8782d81a4a_7 e :=
  verified_iff check_4a8782d81a4a_7 e
example : tests check_4a8782d81a4a_7 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第三十九条（节选）　擅自改变用途的，由国土资源主管部门依法收回建设用地使用权。
依法办理主体核对
-/
def check_e3e16226b9ab_39 : Rule := ⟨"擅自改变用途的，", "国土资源主管部门", .assigned, "收回建设用地使用权"⟩
theorem rule_e3e16226b9ab_39 (e : Evidence) :
    review check_e3e16226b9ab_39 e = .confirmed ↔ verified check_e3e16226b9ab_39 e :=
  verified_iff check_e3e16226b9ab_39 e
example : tests check_e3e16226b9ab_39 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第二十七条（节选）　政府、学校、未成年人的父母或者其他监护人应当依法履行职责，保证适龄未成年人完成义务教育，合理满足初中毕业学生继续就学需求。
依法履行事项核对
-/
def check_0384efc776c0_27 : Rule := ⟨"", "政府、学校、未成年人的父母或者其他监护人", .duty, "履行职责，保证适龄未成年人完成义务教育，合理满足初中毕业学生继续就学需求"⟩
theorem rule_0384efc776c0_27 (e : Evidence) :
    review check_0384efc776c0_27 e = .confirmed ↔ verified check_0384efc776c0_27 e :=
  verified_iff check_0384efc776c0_27 e
example : tests check_0384efc776c0_27 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第三十二条（节选）　出现省际或者重要控制断面流量降至预警流量、水库运行故障以及重大水污染事故等情形，省人民政府及其水行政、生态环境、应急管理部门和黄河河务部门以及有关单位应当依法采取处置措施。
依法履行事项核对
-/
def check_74cfe4940d55_32 : Rule := ⟨"出现省际或者重要控制断面流量降至预警流量、水库运行故障以及重大水污染事故等情形，", "省人民政府及其水行政、生态环境、应急管理部门和黄河河务部门以及有关单位", .duty, "采取处置措施"⟩
theorem rule_74cfe4940d55_32 (e : Evidence) :
    review check_74cfe4940d55_32 e = .confirmed ↔ verified check_74cfe4940d55_32 e :=
  verified_iff check_74cfe4940d55_32 e
example : tests check_74cfe4940d55_32 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第八十二条（节选）　单位和个人有权依法获取黄河保护工作相关信息，举报和控告违法行为。
依法行权事项核对
-/
def check_74cfe4940d55_82 : Rule := ⟨"", "单位和个人", .right, "获取黄河保护工作相关信息，举报和控告违法行为"⟩
theorem rule_74cfe4940d55_82 (e : Evidence) :
    review check_74cfe4940d55_82 e = .confirmed ↔ verified check_74cfe4940d55_82 e :=
  verified_iff check_74cfe4940d55_82 e
example : tests check_74cfe4940d55_82 =
    [.confirmed, .deviation, .pending, .unexercisedRight, .unexercisedRight, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
