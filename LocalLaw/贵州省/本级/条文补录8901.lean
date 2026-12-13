import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第二十三条（节选）　违反本条例第十四条规定的，由价格主管部门按照管理权限责令改正；
责令改正事项核对
-/
def check_8eee5ecba6a4_23 : Rule :=
  ⟨"违反本条例第十四条规定的", "价格主管部门按照管理权限", "改正", .unspecified⟩
theorem rule_8eee5ecba6a4_23 (e : Evidence) :
    review check_8eee5ecba6a4_23 e = .matched ↔ confirmed check_8eee5ecba6a4_23 e :=
  matched_iff check_8eee5ecba6a4_23 e
example : tests check_8eee5ecba6a4_23 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第六十条（节选）　违反本条例第四十三条第二款规定，由上级主管部门责令改正，
责令改正事项核对
-/
def check_fe13ece2359a_60 : Rule :=
  ⟨"违反本条例第四十三条第二款规定", "上级主管部门", "改正", .unspecified⟩
theorem rule_fe13ece2359a_60 (e : Evidence) :
    review check_fe13ece2359a_60 e = .matched ↔ confirmed check_fe13ece2359a_60 e :=
  matched_iff check_fe13ece2359a_60 e
example : tests check_fe13ece2359a_60 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第十五条（节选）　违反本条例规定，在城市公共场所设置的设施、招牌和广告不使用规范汉字的，由县级以上人民政府语言文字工作部门或者其他有关行政部门责令限期改正；
责令限期改正事项核对
-/
def check_16e2b46b2076_15 : Rule :=
  ⟨"违反本条例规定，在城市公共场所设置的设施、招牌和广告不使用规范汉字的", "县级以上人民政府语言文字工作部门或者其他有关行政部门", "改正", .deadline⟩
theorem rule_16e2b46b2076_15 (e : Evidence) :
    review check_16e2b46b2076_15 e = .matched ↔ confirmed check_16e2b46b2076_15 e :=
  matched_iff check_16e2b46b2076_15 e
example : tests check_16e2b46b2076_15 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第三十九条（节选）　在水功能区从事不符合水功能区划要求的开发利用活动，对水量、水质及水生态造成严重影响的，由县级人民政府生态环境主管部门责令停止违法行为，
责令停止事项核对
-/
def check_1f2bc661ef49_39 : Rule :=
  ⟨"在水功能区从事不符合水功能区划要求的开发利用活动，对水量、水质及水生态造成严重影响的", "县级人民政府生态环境主管部门", "停止违法行为", .unspecified⟩
theorem rule_1f2bc661ef49_39 (e : Evidence) :
    review check_1f2bc661ef49_39 e = .matched ↔ confirmed check_1f2bc661ef49_39 e :=
  matched_iff check_1f2bc661ef49_39 e
example : tests check_1f2bc661ef49_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第三十三条（节选）　违反本条例第三十条第二款规定，情节轻微的，由有关部门责令限期改正；
责令限期改正事项核对
-/
def check_fe6b11dfd193_33 : Rule :=
  ⟨"违反本条例第三十条第二款规定，情节轻微的", "有关部门", "改正", .deadline⟩
theorem rule_fe6b11dfd193_33 (e : Evidence) :
    review check_fe6b11dfd193_33 e = .matched ↔ confirmed check_fe6b11dfd193_33 e :=
  matched_iff check_fe6b11dfd193_33 e
example : tests check_fe6b11dfd193_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第三十九条（节选）　国家机关工作人员违法失职，致使老年人合法权益受到损害的，由其所在单位或者上级机关责令改正，
责令改正事项核对
-/
def check_cf0eaed83d48_39 : Rule :=
  ⟨"国家机关工作人员违法失职，致使老年人合法权益受到损害的", "其所在单位或者上级机关", "改正", .unspecified⟩
theorem rule_cf0eaed83d48_39 (e : Evidence) :
    review check_cf0eaed83d48_39 e = .matched ↔ confirmed check_cf0eaed83d48_39 e :=
  matched_iff check_cf0eaed83d48_39 e
example : tests check_cf0eaed83d48_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第四十六条（节选）　违反本条例规定，挪用、克扣职业教育经费的，由上级机关责令改正；
责令改正事项核对
-/
def check_9955a6bf07c3_46 : Rule :=
  ⟨"违反本条例规定，挪用、克扣职业教育经费的", "上级机关", "改正", .unspecified⟩
theorem rule_9955a6bf07c3_46 (e : Evidence) :
    review check_9955a6bf07c3_46 e = .matched ↔ confirmed check_9955a6bf07c3_46 e :=
  matched_iff check_9955a6bf07c3_46 e
example : tests check_9955a6bf07c3_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第五十条（节选）　邮政企业违反本条例第十八条规定的，由邮政管理部门责令改正，
责令改正事项核对
-/
def check_9f258ebe6e1e_50 : Rule :=
  ⟨"邮政企业违反本条例第十八条规定的", "邮政管理部门", "改正", .unspecified⟩
theorem rule_9f258ebe6e1e_50 (e : Evidence) :
    review check_9f258ebe6e1e_50 e = .matched ↔ confirmed check_9f258ebe6e1e_50 e :=
  matched_iff check_9f258ebe6e1e_50 e
example : tests check_9f258ebe6e1e_50 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
