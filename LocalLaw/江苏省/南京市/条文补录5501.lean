import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《南京市关于禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
原文节选
第十二条（节选）　违反本规定，无民事行为能力人或者限制民事行为能力人给他人造成损害的，由其监护人依法承担损害赔偿责任。
依法办理主体核对
-/
def check_25494bda036b_12 : Rule := ⟨"违反本规定，无民事行为能力人或者限制民事行为能力人给他人造成损害的，", "其监护人", .assigned, "承担损害赔偿责任"⟩
theorem rule_25494bda036b_12 (e : Evidence) :
    review check_25494bda036b_12 e = .confirmed ↔ verified check_25494bda036b_12 e :=
  verified_iff check_25494bda036b_12 e
example : tests check_25494bda036b_12 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第五十八条（节选）　固体废物污染环境、破坏生态，损害国家利益、社会公共利益的，人民检察院等国家规定的机关或者法律规定的组织可以依法向人民法院提起环境公益诉讼。
依法许可事项核对
-/
def check_121b064c85d5_58 : Rule := ⟨"固体废物污染环境、破坏生态，损害国家利益、社会公共利益的，", "人民检察院等国家规定的机关或者法律规定的组织", .permission, "向人民法院提起环境公益诉讼"⟩
theorem rule_121b064c85d5_58 (e : Evidence) :
    review check_121b064c85d5_58 e = .confirmed ↔ verified check_121b064c85d5_58 e :=
  verified_iff check_121b064c85d5_58 e
example : tests check_121b064c85d5_58 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第九条（节选）　财政、审计、监察部门应当依法审计和监督最低生活保障资金的管理和使用情况。
依法履行事项核对
-/
def check_70a9780dd790_9 : Rule := ⟨"", "财政、审计、监察部门", .duty, "审计和监督最低生活保障资金的管理和使用情况"⟩
theorem rule_70a9780dd790_9 (e : Evidence) :
    review check_70a9780dd790_9 e = .confirmed ↔ verified check_70a9780dd790_9 e :=
  verified_iff check_70a9780dd790_9 e
example : tests check_70a9780dd790_9 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第六十二条（节选）　旅游不文明行为记录形成后，实行动态管理，并由旅游行政主管部门依法向社会公布。
依法办理主体核对
-/
def check_f4392cc579cb_62 : Rule := ⟨"旅游不文明行为记录形成后，实行动态管理，并", "旅游行政主管部门", .assigned, "向社会公布"⟩
theorem rule_f4392cc579cb_62 (e : Evidence) :
    review check_f4392cc579cb_62 e = .confirmed ↔ verified check_f4392cc579cb_62 e :=
  verified_iff check_f4392cc579cb_62 e
example : tests check_f4392cc579cb_62 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第二十一条（节选）　居住证持有人有权依法参加居住地人民代表大会、基层群众性自治组织和企业职工大会选举等，参与居住地经济社会事务的管理。
依法行权事项核对
-/
def check_7554387f4172_21 : Rule := ⟨"", "居住证持有人", .right, "参加居住地人民代表大会、基层群众性自治组织和企业职工大会选举等，参与居住地经济社会事务的管理"⟩
theorem rule_7554387f4172_21 (e : Evidence) :
    review check_7554387f4172_21 e = .confirmed ↔ verified check_7554387f4172_21 e :=
  verified_iff check_7554387f4172_21 e
example : tests check_7554387f4172_21 =
    [.confirmed, .deviation, .pending, .unexercisedRight, .unexercisedRight, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第四十五条（节选）　因污染湿地、破坏湿地生态造成他人损害的，侵权人应当依法承担侵权责任。
依法履行事项核对
-/
def check_917950f65257_45 : Rule := ⟨"因污染湿地、破坏湿地生态造成他人损害的，", "侵权人", .duty, "承担侵权责任"⟩
theorem rule_917950f65257_45 (e : Evidence) :
    review check_917950f65257_45 e = .confirmed ↔ verified check_917950f65257_45 e :=
  verified_iff check_917950f65257_45 e
example : tests check_917950f65257_45 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
