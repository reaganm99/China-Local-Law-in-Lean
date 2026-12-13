import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第六十五条（节选）　罢免本省选出的全国人民代表大会代表的决议，须报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_718df954bca4_65 : Rule :=
  ⟨"罢免本省选出的全国人民代表大会代表的决议，须报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_718df954bca4_65 (e : Evidence) :
    review check_718df954bca4_65 e = .matched ↔ confirmed check_718df954bca4_65 e :=
  matched_iff check_718df954bca4_65 e
example : tests check_718df954bca4_65 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第三十条（节选）　居民委员会成员辞职和职务自行终止，以及罢免、补选结果，由居民委员会在五日内向居民公告，并按程序报街道办事处备案。
备案报送路径与载明机关
-/
def check_3dc27f4d1066_30 : Rule :=
  ⟨"居民委员会成员辞职和职务自行终止，以及罢免、补选结果，由居民委员会在五日内向居民公告，并按程序报", "街道办事处", .office⟩
theorem rule_3dc27f4d1066_30 (e : Evidence) :
    review check_3dc27f4d1066_30 e = .matched ↔ confirmed check_3dc27f4d1066_30 e :=
  matched_iff check_3dc27f4d1066_30 e
example : tests check_3dc27f4d1066_30 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第三十一条（节选）　宗教教职人员应邀到本教务活动区域外的省内其他地方主持宗教活动，应当经其所在地相应宗教团体和邀请方县级以上宗教团体同意，并由邀请方相应宗教团体报所在地县级以上宗教事务主管部门备案。
备案报送路径与载明机关
-/
def check_761811f510b9_31 : Rule :=
  ⟨"宗教教职人员应邀到本教务活动区域外的省内其他地方主持宗教活动，应当经其所在地相应宗教团体和邀请方县级以上宗教团体同意，并由邀请方相应宗教团体报", "所在地县级以上宗教事务主管部门", .department⟩
theorem rule_761811f510b9_31 (e : Evidence) :
    review check_761811f510b9_31 e = .matched ↔ confirmed check_761811f510b9_31 e :=
  matched_iff check_761811f510b9_31 e
example : tests check_761811f510b9_31 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
