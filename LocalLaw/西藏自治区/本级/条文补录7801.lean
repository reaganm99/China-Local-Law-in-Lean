import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第二十九条（节选）　取得宗教教职人员资格应当由本人自愿申请，经宗教团体认定，报县级以上宗教事务部门备案。
备案报送路径与载明机关
-/
def check_72b689561d53_29 : Rule :=
  ⟨"取得宗教教职人员资格应当由本人自愿申请，经宗教团体认定，报", "县级以上宗教事务部门", .department⟩
theorem rule_72b689561d53_29 (e : Evidence) :
    review check_72b689561d53_29 e = .matched ↔ confirmed check_72b689561d53_29 e :=
  matched_iff check_72b689561d53_29 e
example : tests check_72b689561d53_29 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第九条（节选）　(二)制定选举工作方案，并报上级人民政府备案；
备案报送路径与载明机关
-/
def check_86caae73d734_9 : Rule :=
  ⟨"(二)制定选举工作方案，并报", "上级人民政府", .government⟩
theorem rule_86caae73d734_9 (e : Evidence) :
    review check_86caae73d734_9 e = .matched ↔ confirmed check_86caae73d734_9 e :=
  matched_iff check_86caae73d734_9 e
example : tests check_86caae73d734_9 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第五十七条（节选）　探矿权人与采矿权人之间因矿区范围发生争议的，由当事人协商解决，并将协商结果报矿区所在地的县级人民政府地质矿产主管部门备案；
备案报送路径与载明机关
-/
def check_94352a7cabee_57 : Rule :=
  ⟨"探矿权人与采矿权人之间因矿区范围发生争议的，由当事人协商解决，并将协商结果报", "矿区所在地的县级人民政府地质矿产主管部门", .department⟩
theorem rule_94352a7cabee_57 (e : Evidence) :
    review check_94352a7cabee_57 e = .matched ↔ confirmed check_94352a7cabee_57 e :=
  matched_iff check_94352a7cabee_57 e
example : tests check_94352a7cabee_57 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
