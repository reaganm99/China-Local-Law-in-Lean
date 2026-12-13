import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第三十六条（节选）　专项规划、区域规划的中期评估报告通过战略和规划数字化应用平台报送同级发展改革主管部门备案。
备案报送路径与载明机关
-/
def check_df5b44209454_36 : Rule :=
  ⟨"专项规划、区域规划的中期评估报告通过战略和规划数字化应用平台报送", "同级发展改革主管部门", .department⟩
theorem rule_df5b44209454_36 (e : Evidence) :
    review check_df5b44209454_36 e = .matched ↔ confirmed check_df5b44209454_36 e :=
  matched_iff check_df5b44209454_36 e
example : tests check_df5b44209454_36 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第八条（节选）　其中省可再生能源开发利用规划，应当报国家能源主管部门备案。
备案报送路径与载明机关
-/
def check_b1a3141355f3_8 : Rule :=
  ⟨"其中省可再生能源开发利用规划，应当报", "国家能源主管部门", .department⟩
theorem rule_b1a3141355f3_8 (e : Evidence) :
    review check_b1a3141355f3_8 e = .matched ↔ confirmed check_b1a3141355f3_8 e :=
  matched_iff check_b1a3141355f3_8 e
example : tests check_b1a3141355f3_8 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第四十八条（节选）　设区的市、县（市、区）人民政府综合考虑土地原用途、土地资源条件、产值、区位、供求关系、人口以及当地经济社会发展水平等因素，制定本行政区域区片综合地价，并报省人民政府备案。
备案报送路径与载明机关
-/
def check_e17812b3f9ad_48 : Rule :=
  ⟨"设区的市、县（市、区）人民政府综合考虑土地原用途、土地资源条件、产值、区位、供求关系、人口以及当地经济社会发展水平等因素，制定本行政区域区片综合地价，并报", "省人民政府", .government⟩
theorem rule_e17812b3f9ad_48 (e : Evidence) :
    review check_e17812b3f9ad_48 e = .matched ↔ confirmed check_e17812b3f9ad_48 e :=
  matched_iff check_e17812b3f9ad_48 e
example : tests check_e17812b3f9ad_48 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第六条（节选）　市、县人民政府组织渔业、发展改革等行政主管部门及渔港所在地的乡镇人民政府，根据渔港布局规划编制渔港建设规划，按照规定程序报上一级渔业行政主管部门备案。
备案报送路径与载明机关
-/
def check_2b02537c1054_6 : Rule :=
  ⟨"市、县人民政府组织渔业、发展改革等行政主管部门及渔港所在地的乡镇人民政府，根据渔港布局规划编制渔港建设规划，按照规定程序报", "上一级渔业行政主管部门", .department⟩
theorem rule_2b02537c1054_6 (e : Evidence) :
    review check_2b02537c1054_6 e = .matched ↔ confirmed check_2b02537c1054_6 e :=
  matched_iff check_2b02537c1054_6 e
example : tests check_2b02537c1054_6 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
