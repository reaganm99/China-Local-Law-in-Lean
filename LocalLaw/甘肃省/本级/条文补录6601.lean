import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第二十五条（节选）　继续教育机构违反本条例规定，教学质量达不到标准或者不如实出具专业技术人员继续教育情况证明的，由县级以上人民政府人力资源和社会保障部门或者有关行业主管部门责令改正，
机关承办候选逐项核对
-/
def check_01d800fe30f9_25 : Rule :=
  ⟨"继续教育机构违反本条例规定，教学质量达不到标准或者不如实出具专业技术人员继续教育情况证明的，", "县级以上人民政府人力资源和社会保障部门", "有关行业主管部门", "责令改正"⟩
theorem rule_01d800fe30f9_25 (e : Evidence) :
    review check_01d800fe30f9_25 e = .found ↔ (e check_01d800fe30f9_25).applicable = .yes ∧
      (documented check_01d800fe30f9_25 e check_01d800fe30f9_25.first ∨ documented check_01d800fe30f9_25 e check_01d800fe30f9_25.second) :=
  found_iff check_01d800fe30f9_25 e
example : tests check_01d800fe30f9_25 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第二十六条（节选）　用人单位违反本条例规定，不制定并组织实施本单位继续教育计划，不提供必要的经费和条件，不保障专业技术人员接受继续教育的时间和依法享有的其他权益的，由县级以上人民政府人力资源和社会保障部门或者有关行业主管部门责令改正；
机关承办候选逐项核对
-/
def check_01d800fe30f9_26 : Rule :=
  ⟨"用人单位违反本条例规定，不制定并组织实施本单位继续教育计划，不提供必要的经费和条件，不保障专业技术人员接受继续教育的时间和依法享有的其他权益的，", "县级以上人民政府人力资源和社会保障部门", "有关行业主管部门", "责令改正"⟩
theorem rule_01d800fe30f9_26 (e : Evidence) :
    review check_01d800fe30f9_26 e = .found ↔ (e check_01d800fe30f9_26).applicable = .yes ∧
      (documented check_01d800fe30f9_26 e check_01d800fe30f9_26.first ∨ documented check_01d800fe30f9_26 e check_01d800fe30f9_26.second) :=
  found_iff check_01d800fe30f9_26 e
example : tests check_01d800fe30f9_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第二十七条（节选）　县级以上人民政府人力资源和社会保障部门、有关行业主管部门及其工作人员，在继续教育管理工作中不认真履行职责或者滥用职权、玩忽职守、徇私舞弊的，由其上级主管部门或者监察机关责令改正，
机关承办候选逐项核对
-/
def check_01d800fe30f9_27 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障部门、有关行业主管部门及其工作人员，在继续教育管理工作中不认真履行职责或者滥用职权、玩忽职守、徇私舞弊的，", "其上级主管部门", "监察机关", "责令改正"⟩
theorem rule_01d800fe30f9_27 (e : Evidence) :
    review check_01d800fe30f9_27 e = .found ↔ (e check_01d800fe30f9_27).applicable = .yes ∧
      (documented check_01d800fe30f9_27 e check_01d800fe30f9_27.first ∨ documented check_01d800fe30f9_27 e check_01d800fe30f9_27.second) :=
  found_iff check_01d800fe30f9_27 e
example : tests check_01d800fe30f9_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第十七条（节选）　农村饮用水集中供水工程自来水入户部分，由建设单位或者供水单位组织建设，
机关承办候选逐项核对
-/
def check_8a8a1fd97796_17 : Rule :=
  ⟨"农村饮用水集中供水工程自来水入户部分，", "建设单位", "供水单位", "组织建设"⟩
theorem rule_8a8a1fd97796_17 (e : Evidence) :
    review check_8a8a1fd97796_17 e = .found ↔ (e check_8a8a1fd97796_17).applicable = .yes ∧
      (documented check_8a8a1fd97796_17 e check_8a8a1fd97796_17.first ∨ documented check_8a8a1fd97796_17 e check_8a8a1fd97796_17.second) :=
  found_iff check_8a8a1fd97796_17 e
example : tests check_8a8a1fd97796_17 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第五十四条（节选）　列入省人民代表大会或者常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议或者暂不付表决的，由代表大会主席团或者常务委员会主任会议决定。
机关承办候选逐项核对
-/
def check_32091514bb1a_54 : Rule :=
  ⟨"列入省人民代表大会或者常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议或者暂不付表决的，", "代表大会主席团", "常务委员会主任会议", "决定"⟩
theorem rule_32091514bb1a_54 (e : Evidence) :
    review check_32091514bb1a_54 e = .found ↔ (e check_32091514bb1a_54).applicable = .yes ∧
      (documented check_32091514bb1a_54 e check_32091514bb1a_54.first ∨ documented check_32091514bb1a_54 e check_32091514bb1a_54.second) :=
  found_iff check_32091514bb1a_54 e
example : tests check_32091514bb1a_54 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第四十一条（节选）　对弄虚作假给不合格教师发放资格证书的人员，由所在单位或者上级主管部门给予行政处分，
机关承办候选逐项核对
-/
def check_8ea3a0226edc_41 : Rule :=
  ⟨"对弄虚作假给不合格教师发放资格证书的人员，", "所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_8ea3a0226edc_41 (e : Evidence) :
    review check_8ea3a0226edc_41 e = .found ↔ (e check_8ea3a0226edc_41).applicable = .yes ∧
      (documented check_8ea3a0226edc_41 e check_8ea3a0226edc_41.first ∨ documented check_8ea3a0226edc_41 e check_8ea3a0226edc_41.second) :=
  found_iff check_8ea3a0226edc_41 e
example : tests check_8ea3a0226edc_41 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第十条（节选）　对在体育事业中做出突出贡献的组织和个人，由各级人民政府或者体育行政等有关部门按照规定予以表彰和奖励。
机关承办候选逐项核对
-/
def check_a6347e270ec6_10 : Rule :=
  ⟨"对在体育事业中做出突出贡献的组织和个人，", "各级人民政府", "体育行政等有关部门", "按照规定予以表彰和奖励"⟩
theorem rule_a6347e270ec6_10 (e : Evidence) :
    review check_a6347e270ec6_10 e = .found ↔ (e check_a6347e270ec6_10).applicable = .yes ∧
      (documented check_a6347e270ec6_10 e check_a6347e270ec6_10.first ∨ documented check_a6347e270ec6_10 e check_a6347e270ec6_10.second) :=
  found_iff check_a6347e270ec6_10 e
example : tests check_a6347e270ec6_10 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第四十五条（节选）　当选代表名单由选举委员会或者人民代表大会主席团予以公布。
机关承办候选逐项核对
-/
def check_c41837ddbaee_45 : Rule :=
  ⟨"当选代表名单", "选举委员会", "人民代表大会主席团", "予以公布"⟩
theorem rule_c41837ddbaee_45 (e : Evidence) :
    review check_c41837ddbaee_45 e = .found ↔ (e check_c41837ddbaee_45).applicable = .yes ∧
      (documented check_c41837ddbaee_45 e check_c41837ddbaee_45.first ∨ documented check_c41837ddbaee_45 e check_c41837ddbaee_45.second) :=
  found_iff check_c41837ddbaee_45 e
example : tests check_c41837ddbaee_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第五十七条（节选）　对于破坏选举的违法行为，任何公民、代表或者单位都有权向各级选举委员会和有关单位提出控告和检举，由被指控人所在单位或者选举委员会受理。
机关承办候选逐项核对
-/
def check_c41837ddbaee_57 : Rule :=
  ⟨"对于破坏选举的违法行为，任何公民、代表或者单位都有权向各级选举委员会和有关单位提出控告和检举，", "被指控人所在单位", "选举委员会", "受理"⟩
theorem rule_c41837ddbaee_57 (e : Evidence) :
    review check_c41837ddbaee_57 e = .found ↔ (e check_c41837ddbaee_57).applicable = .yes ∧
      (documented check_c41837ddbaee_57 e check_c41837ddbaee_57.first ∨ documented check_c41837ddbaee_57 e check_c41837ddbaee_57.second) :=
  found_iff check_c41837ddbaee_57 e
example : tests check_c41837ddbaee_57 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第二十八条（节选）　根据我省实际情况和归侨、侨眷的特点，对归侨、侨眷给予适当照顾，具体办法由省人民政府或者省人民政府有关主管部门制定。
机关承办候选逐项核对
-/
def check_0bada2df6129_28 : Rule :=
  ⟨"根据我省实际情况和归侨、侨眷的特点，对归侨、侨眷给予适当照顾，具体办法", "省人民政府", "省人民政府有关主管部门", "制定"⟩
theorem rule_0bada2df6129_28 (e : Evidence) :
    review check_0bada2df6129_28 e = .found ↔ (e check_0bada2df6129_28).applicable = .yes ∧
      (documented check_0bada2df6129_28 e check_0bada2df6129_28.first ∨ documented check_0bada2df6129_28 e check_0bada2df6129_28.second) :=
  found_iff check_0bada2df6129_28 e
example : tests check_0bada2df6129_28 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
