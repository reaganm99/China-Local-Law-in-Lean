import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第四十二条（节选）　法律服务机构、法律服务人员在提供公共法律服务过程中存在违反法律法规规章、职业道德或者执业规范，牟取不正当利益、欺骗或者误导服务对象、损害服务对象合法权益等行为的，由有关部门或者行业协会按照规定予以处理。
机关承办候选逐项核对
-/
def check_27f7e175cdb4_42 : Rule :=
  ⟨"法律服务机构、法律服务人员在提供公共法律服务过程中存在违反法律法规规章、职业道德或者执业规范，牟取不正当利益、欺骗或者误导服务对象、损害服务对象合法权益等行为的，", "有关部门", "行业协会", "按照规定予以处理"⟩
theorem rule_27f7e175cdb4_42 (e : Evidence) :
    review check_27f7e175cdb4_42 e = .found ↔ (e check_27f7e175cdb4_42).applicable = .yes ∧
      (documented check_27f7e175cdb4_42 e check_27f7e175cdb4_42.first ∨ documented check_27f7e175cdb4_42 e check_27f7e175cdb4_42.second) :=
  found_iff check_27f7e175cdb4_42 e
example : tests check_27f7e175cdb4_42 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第十条（节选）　对有突出贡献的捐赠人，由县级以上人民政府或者有关部门按照规定予以表彰。
机关承办候选逐项核对
-/
def check_2e8ccd247d08_10 : Rule :=
  ⟨"对有突出贡献的捐赠人，", "县级以上人民政府", "有关部门", "按照规定予以表彰"⟩
theorem rule_2e8ccd247d08_10 (e : Evidence) :
    review check_2e8ccd247d08_10 e = .found ↔ (e check_2e8ccd247d08_10).applicable = .yes ∧
      (documented check_2e8ccd247d08_10 e check_2e8ccd247d08_10.first ∨ documented check_2e8ccd247d08_10 e check_2e8ccd247d08_10.second) :=
  found_iff check_2e8ccd247d08_10 e
example : tests check_2e8ccd247d08_10 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第六条（节选）　对举报土地违法行为、协助查处土地违法案件成绩显著的单位和个人，由人民政府或土地管理部门给予表彰或奖励。
机关承办候选逐项核对
-/
def check_148161758c79_6 : Rule :=
  ⟨"对举报土地违法行为、协助查处土地违法案件成绩显著的单位和个人，", "人民政府", "土地管理部门", "给予表彰或奖励"⟩
theorem rule_148161758c79_6 (e : Evidence) :
    review check_148161758c79_6 e = .found ↔ (e check_148161758c79_6).applicable = .yes ∧
      (documented check_148161758c79_6 e check_148161758c79_6.first ∨ documented check_148161758c79_6 e check_148161758c79_6.second) :=
  found_iff check_148161758c79_6 e
example : tests check_148161758c79_6 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第三十条（节选）　全省单项体育竞赛，由省体育行政部门或者该项运动的全省性协会管理。
机关承办候选逐项核对
-/
def check_f0cabe18ee21_30 : Rule :=
  ⟨"全省单项体育竞赛，", "省体育行政部门", "该项运动的全省性协会", "管理"⟩
theorem rule_f0cabe18ee21_30 (e : Evidence) :
    review check_f0cabe18ee21_30 e = .found ↔ (e check_f0cabe18ee21_30).applicable = .yes ∧
      (documented check_f0cabe18ee21_30 e check_f0cabe18ee21_30.first ∨ documented check_f0cabe18ee21_30 e check_f0cabe18ee21_30.second) :=
  found_iff check_f0cabe18ee21_30 e
example : tests check_f0cabe18ee21_30 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第三十二条（节选）　建设行政主管部门和其他有关部门的工作人员玩忽职守、滥用职权、徇私舞弊，不构成犯罪的，由其所在单位或者监察部门给予行政处分。
机关承办候选逐项核对
-/
def check_7de2d199d388_32 : Rule :=
  ⟨"建设行政主管部门和其他有关部门的工作人员玩忽职守、滥用职权、徇私舞弊，不构成犯罪的，", "其所在单位", "监察部门", "给予行政处分"⟩
theorem rule_7de2d199d388_32 (e : Evidence) :
    review check_7de2d199d388_32 e = .found ↔ (e check_7de2d199d388_32).applicable = .yes ∧
      (documented check_7de2d199d388_32 e check_7de2d199d388_32.first ∨ documented check_7de2d199d388_32 e check_7de2d199d388_32.second) :=
  found_iff check_7de2d199d388_32 e
example : tests check_7de2d199d388_32 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第三十四条（节选）　对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织和其他组织、个人，由县级以上人民政府或者有关部门按照法律、法规和国家有关规定予以表彰、奖励。
机关承办候选逐项核对
-/
def check_9333a2f21fd9_34 : Rule :=
  ⟨"对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织和其他组织、个人，", "县级以上人民政府", "有关部门", "按照法律、法规和国家有关规定予以表彰、奖励"⟩
theorem rule_9333a2f21fd9_34 (e : Evidence) :
    review check_9333a2f21fd9_34 e = .found ↔ (e check_9333a2f21fd9_34).applicable = .yes ∧
      (documented check_9333a2f21fd9_34 e check_9333a2f21fd9_34.first ∨ documented check_9333a2f21fd9_34 e check_9333a2f21fd9_34.second) :=
  found_iff check_9333a2f21fd9_34 e
example : tests check_9333a2f21fd9_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第十九条（节选）　督学开展教育督导，应当出示由县级以上人民政府或者教育督导机构颁发的督学证，
机关承办候选逐项核对
-/
def check_2c00c8acf75e_19 : Rule :=
  ⟨"督学开展教育督导，应当出示", "县级以上人民政府", "教育督导机构", "颁发的督学证"⟩
theorem rule_2c00c8acf75e_19 (e : Evidence) :
    review check_2c00c8acf75e_19 e = .found ↔ (e check_2c00c8acf75e_19).applicable = .yes ∧
      (documented check_2c00c8acf75e_19 e check_2c00c8acf75e_19.first ∨ documented check_2c00c8acf75e_19 e check_2c00c8acf75e_19.second) :=
  found_iff check_2c00c8acf75e_19 e
example : tests check_2c00c8acf75e_19 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第三十七条（节选）　村民委员会成员罢免、补选的具体办法，由村民会议或者村民代表会议讨论通过。
会议承办候选逐项核对
-/
def check_0a37f9b61e1a_37 : Rule :=
  ⟨"村民委员会成员罢免、补选的具体办法，", "村民会议", "村民代表会议", "讨论通过"⟩
theorem rule_0a37f9b61e1a_37 (e : Evidence) :
    review check_0a37f9b61e1a_37 e = .found ↔ (e check_0a37f9b61e1a_37).applicable = .yes ∧
      (documented check_0a37f9b61e1a_37 e check_0a37f9b61e1a_37.first ∨ documented check_0a37f9b61e1a_37 e check_0a37f9b61e1a_37.second) :=
  found_iff check_0a37f9b61e1a_37 e
example : tests check_0a37f9b61e1a_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第四十六条（节选）　协商不成的，由其共同的上级人民政府或者相关主管部门协调解决。
机关承办候选逐项核对
-/
def check_f995474ca4e9_46 : Rule :=
  ⟨"协商不成的，", "其共同的上级人民政府", "相关主管部门", "协调解决"⟩
theorem rule_f995474ca4e9_46 (e : Evidence) :
    review check_f995474ca4e9_46 e = .found ↔ (e check_f995474ca4e9_46).applicable = .yes ∧
      (documented check_f995474ca4e9_46 e check_f995474ca4e9_46.first ∨ documented check_f995474ca4e9_46 e check_f995474ca4e9_46.second) :=
  found_iff check_f995474ca4e9_46 e
example : tests check_f995474ca4e9_46 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
