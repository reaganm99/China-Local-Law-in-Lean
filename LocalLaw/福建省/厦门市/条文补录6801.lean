import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第十条（节选）　区农村审计机构承担本行政区域内的农村集体财务审计事项。
分工和明示地域核对
-/
def check_3e68379f5f17_10 : Rule :=
  ⟨"区农村审计机构", "", .undertake, (some "本行政区域内的"), "农村集体财务审计事项"⟩
theorem rule_3e68379f5f17_10 (e : Evidence) :
    review check_3e68379f5f17_10 e = .matched ↔ confirmed check_3e68379f5f17_10 e :=
  matched_iff check_3e68379f5f17_10 e
example : tests check_3e68379f5f17_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第四十四条（节选）　市政行政主管部门负责城市道路照明设施的建设、管理和维护，
分工和事项分别核对
-/
def check_18b1a9e58074_44 : Rule :=
  ⟨"市政行政主管部门", "", .responsible, none, "城市道路照明设施的建设、管理和维护"⟩
theorem rule_18b1a9e58074_44 (e : Evidence) :
    review check_18b1a9e58074_44 e = .matched ↔ confirmed check_18b1a9e58074_44 e :=
  matched_iff check_18b1a9e58074_44 e
example : tests check_18b1a9e58074_44 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第六条（节选）　市海洋与渔业行政主管部门负责全市无居民海岛保护和利用的综合管理与协调工作，
分工和明示地域核对
-/
def check_43da844c8fe7_6 : Rule :=
  ⟨"市海洋与渔业行政主管部门", "", .responsible, (some "全市"), "无居民海岛保护和利用的综合管理与协调工作"⟩
theorem rule_43da844c8fe7_6 (e : Evidence) :
    review check_43da844c8fe7_6 e = .matched ↔ confirmed check_43da844c8fe7_6 e :=
  matched_iff check_43da844c8fe7_6 e
example : tests check_43da844c8fe7_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第五条（节选）　市海洋行政主管部门负责全市海域使用的综合管理与协调工作，
分工和明示地域核对
-/
def check_f2cb1e6fbf80_5 : Rule :=
  ⟨"市海洋行政主管部门", "", .responsible, (some "全市"), "海域使用的综合管理与协调工作"⟩
theorem rule_f2cb1e6fbf80_5 (e : Evidence) :
    review check_f2cb1e6fbf80_5 e = .matched ↔ confirmed check_f2cb1e6fbf80_5 e :=
  matched_iff check_f2cb1e6fbf80_5 e
example : tests check_f2cb1e6fbf80_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第十四条（节选）　城市管理行政执法部门负责砂、石、土资源的巡护检查工作，
分工和事项分别核对
-/
def check_ec0c86a69adf_14 : Rule :=
  ⟨"城市管理行政执法部门", "", .responsible, none, "砂、石、土资源的巡护检查工作"⟩
theorem rule_ec0c86a69adf_14 (e : Evidence) :
    review check_ec0c86a69adf_14 e = .matched ↔ confirmed check_ec0c86a69adf_14 e :=
  matched_iff check_ec0c86a69adf_14 e
example : tests check_ec0c86a69adf_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
