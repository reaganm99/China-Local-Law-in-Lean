import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第六十二条（节选）　罢免本省选举的全国人民代表大会代表，须报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_b8a7c30951b7_62 : Rule :=
  ⟨"罢免本省选举的全国人民代表大会代表，须报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_b8a7c30951b7_62 (e : Evidence) :
    review check_b8a7c30951b7_62 e = .matched ↔ confirmed check_b8a7c30951b7_62 e :=
  matched_iff check_b8a7c30951b7_62 e
example : tests check_b8a7c30951b7_62 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第二十五条（节选）　其他内部资料性出版物，由地（州、市）负责新闻出版工作的行政部门审批，并报省新闻出版行政部门备案。
备案报送路径与载明机关
-/
def check_2599469c35d0_25 : Rule :=
  ⟨"其他内部资料性出版物，由地（州、市）负责新闻出版工作的行政部门审批，并报", "省新闻出版行政部门", .department⟩
theorem rule_2599469c35d0_25 (e : Evidence) :
    review check_2599469c35d0_25 e = .matched ↔ confirmed check_2599469c35d0_25 e :=
  matched_iff check_2599469c35d0_25 e
example : tests check_2599469c35d0_25 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第二十八条（节选）　南传佛教教职人员僧阶的评定，由佛教团体依照南传佛教仪轨进行，报县级以上人民政府宗教事务部门备案。
备案报送路径与载明机关
-/
def check_e4e4c62831a2_28 : Rule :=
  ⟨"南传佛教教职人员僧阶的评定，由佛教团体依照南传佛教仪轨进行，报", "县级以上人民政府宗教事务部门", .department⟩
theorem rule_e4e4c62831a2_28 (e : Evidence) :
    review check_e4e4c62831a2_28 e = .matched ↔ confirmed check_e4e4c62831a2_28 e :=
  matched_iff check_e4e4c62831a2_28 e
example : tests check_e4e4c62831a2_28 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第三条（节选）　村民小组的设立、撤销、范围调整，报乡级人民政府备案。
备案报送路径与载明机关
-/
def check_338b9f9fd12f_3 : Rule :=
  ⟨"村民小组的设立、撤销、范围调整，报", "乡级人民政府", .government⟩
theorem rule_338b9f9fd12f_3 (e : Evidence) :
    review check_338b9f9fd12f_3 e = .matched ↔ confirmed check_338b9f9fd12f_3 e :=
  matched_iff check_338b9f9fd12f_3 e
example : tests check_338b9f9fd12f_3 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
