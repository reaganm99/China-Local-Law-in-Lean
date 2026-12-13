import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第二十条（节选）　区县（自治县）人民政府按国家的要求和条件设置考点，每个考点设若干考场，报市教育考试机构备案。
备案报送路径与载明机关
-/
def check_dcc49163d979_20 : Rule :=
  ⟨"区县（自治县）人民政府按国家的要求和条件设置考点，每个考点设若干考场，报", "市教育考试机构", .agency⟩
theorem rule_dcc49163d979_20 (e : Evidence) :
    review check_dcc49163d979_20 e = .matched ↔ confirmed check_dcc49163d979_20 e :=
  matched_iff check_dcc49163d979_20 e
example : tests check_dcc49163d979_20 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第二十九条（节选）　市人民政府及市财政部门、市价格主管部门应将设定行政事业性收费的有关文件报送市人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_c7cd60342733_29 : Rule :=
  ⟨"市人民政府及市财政部门、市价格主管部门应将设定行政事业性收费的有关文件报送", "市人民代表大会常务委员会", .standing⟩
theorem rule_c7cd60342733_29 (e : Evidence) :
    review check_c7cd60342733_29 e = .matched ↔ confirmed check_c7cd60342733_29 e :=
  matched_iff check_c7cd60342733_29 e
example : tests check_c7cd60342733_29 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第三十九条（节选）　市红十字会应当将遗体和人体器官捐献的登记信息、完成捐献的信息和相关工作情况，定期报送市卫生健康部门备案。
备案报送路径与载明机关
-/
def check_68808a260b78_39 : Rule :=
  ⟨"市红十字会应当将遗体和人体器官捐献的登记信息、完成捐献的信息和相关工作情况，定期报送", "市卫生健康部门", .department⟩
theorem rule_68808a260b78_39 (e : Evidence) :
    review check_68808a260b78_39 e = .matched ↔ confirmed check_68808a260b78_39 e :=
  matched_iff check_68808a260b78_39 e
example : tests check_68808a260b78_39 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
