import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第三条（节选）　本条例所称农村集体财产，是指村集体经济组织成员集体所有的资金、资产、资源。
本法规术语与完整定义的双向比对
-/
def check_2af2d57af4c8_3 : Rule :=
  ⟨"农村集体财产", "村集体经济组织成员集体所有的资金、资产、资源"⟩
theorem rule_2af2d57af4c8_3 (e : Review) :
    assess check_2af2d57af4c8_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2af2d57af4c8_3.term = .yes ∧
      ((e.description check_2af2d57af4c8_3.meaning = .yes ∧ e.usage check_2af2d57af4c8_3.term = .no) ∨
       (e.description check_2af2d57af4c8_3.meaning = .no ∧ e.usage check_2af2d57af4c8_3.term = .yes)) :=
  conflict_iff check_2af2d57af4c8_3 e
example : tests check_2af2d57af4c8_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第三条（节选）　本条例所称农村饮用水，是指供农村居民的生活饮水和生活用水。
本法规术语与完整定义的双向比对
-/
def check_8a8a1fd97796_3 : Rule :=
  ⟨"农村饮用水", "供农村居民的生活饮水和生活用水"⟩
theorem rule_8a8a1fd97796_3 (e : Review) :
    assess check_8a8a1fd97796_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8a8a1fd97796_3.term = .yes ∧
      ((e.description check_8a8a1fd97796_3.meaning = .yes ∧ e.usage check_8a8a1fd97796_3.term = .no) ∨
       (e.description check_8a8a1fd97796_3.meaning = .no ∧ e.usage check_8a8a1fd97796_3.term = .yes)) :=
  conflict_iff check_8a8a1fd97796_3 e
example : tests check_8a8a1fd97796_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第三条（节选）　本条例所称国家通用语言文字是指普通话和规范汉字。
本法规术语与完整定义的双向比对
-/
def check_539e7d7ce588_3 : Rule :=
  ⟨"国家通用语言文字", "普通话和规范汉字"⟩
theorem rule_539e7d7ce588_3 (e : Review) :
    assess check_539e7d7ce588_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_539e7d7ce588_3.term = .yes ∧
      ((e.description check_539e7d7ce588_3.meaning = .yes ∧ e.usage check_539e7d7ce588_3.term = .no) ∨
       (e.description check_539e7d7ce588_3.meaning = .no ∧ e.usage check_539e7d7ce588_3.term = .yes)) :=
  conflict_iff check_539e7d7ce588_3 e
example : tests check_539e7d7ce588_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第五十三条（节选）　本条例所称的大型宗教活动是指跨省举行超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举行集体大型宗教活动。
本法规术语与完整定义的双向比对
-/
def check_4bc68c1b298e_53 : Rule :=
  ⟨"大型宗教活动", "跨省举行超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举行集体大型宗教活动"⟩
theorem rule_4bc68c1b298e_53 (e : Review) :
    assess check_4bc68c1b298e_53 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4bc68c1b298e_53.term = .yes ∧
      ((e.description check_4bc68c1b298e_53.meaning = .yes ∧ e.usage check_4bc68c1b298e_53.term = .no) ∨
       (e.description check_4bc68c1b298e_53.meaning = .no ∧ e.usage check_4bc68c1b298e_53.term = .yes)) :=
  conflict_iff check_4bc68c1b298e_53 e
example : tests check_4bc68c1b298e_53 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第四十二条（节选）　本条例所称羊单位是指一只体重四十五公斤、日消耗一点八公斤标准干草的成年绵羊，或者与此相当的其他家畜。
本法规术语与完整定义的双向比对
-/
def check_5b8b8f54d7cc_42 : Rule :=
  ⟨"羊单位", "一只体重四十五公斤、日消耗一点八公斤标准干草的成年绵羊，或者与此相当的其他家畜"⟩
theorem rule_5b8b8f54d7cc_42 (e : Review) :
    assess check_5b8b8f54d7cc_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5b8b8f54d7cc_42.term = .yes ∧
      ((e.description check_5b8b8f54d7cc_42.meaning = .yes ∧ e.usage check_5b8b8f54d7cc_42.term = .no) ∨
       (e.description check_5b8b8f54d7cc_42.meaning = .no ∧ e.usage check_5b8b8f54d7cc_42.term = .yes)) :=
  conflict_iff check_5b8b8f54d7cc_42 e
example : tests check_5b8b8f54d7cc_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第三条（节选）　本条例所称边境管理区是指肃北蒙古族自治县马鬃山镇行政区域内的长流水、音凹峡、红柳泉北相连之线以北地区。
本法规术语与完整定义的双向比对
-/
def check_1ee18854a5aa_3 : Rule :=
  ⟨"边境管理区", "肃北蒙古族自治县马鬃山镇行政区域内的长流水、音凹峡、红柳泉北相连之线以北地区"⟩
theorem rule_1ee18854a5aa_3 (e : Review) :
    assess check_1ee18854a5aa_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1ee18854a5aa_3.term = .yes ∧
      ((e.description check_1ee18854a5aa_3.meaning = .yes ∧ e.usage check_1ee18854a5aa_3.term = .no) ∨
       (e.description check_1ee18854a5aa_3.meaning = .no ∧ e.usage check_1ee18854a5aa_3.term = .yes)) :=
  conflict_iff check_1ee18854a5aa_3 e
example : tests check_1ee18854a5aa_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第二条（节选）　本条例所称长城，是指本省行政区域内由国务院文物主管部门认定并公布的长城本体、附属设施和相关遗存，包括墙体、城堡、关隘、烽火台、敌楼、壕堑等。
本法规术语与完整定义的双向比对
-/
def check_3652e865cf0c_2 : Rule :=
  ⟨"长城", "本省行政区域内由国务院文物主管部门认定并公布的长城本体、附属设施和相关遗存，包括墙体、城堡、关隘、烽火台、敌楼、壕堑等"⟩
theorem rule_3652e865cf0c_2 (e : Review) :
    assess check_3652e865cf0c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3652e865cf0c_2.term = .yes ∧
      ((e.description check_3652e865cf0c_2.meaning = .yes ∧ e.usage check_3652e865cf0c_2.term = .no) ∨
       (e.description check_3652e865cf0c_2.meaning = .no ∧ e.usage check_3652e865cf0c_2.term = .yes)) :=
  conflict_iff check_3652e865cf0c_2 e
example : tests check_3652e865cf0c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
