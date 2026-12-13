import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第四十条（节选）　专利侵权纠纷的行政裁决生效后，侵权人再次侵犯同一专利权，扰乱专利管理秩序的，由专利工作部门责令改正，
明示承办与办理环节
-/
def check_eed0a35e25bf_40 : Rule :=
  ⟨"专利侵权纠纷的行政裁决生效后，侵权人再次侵犯同一专利权，扰乱专利管理秩序的，", false, .department, "专利工作部门", .order, "责令改正"⟩
theorem rule_eed0a35e25bf_40 (e : Evidence) :
    review check_eed0a35e25bf_40 e = .matched ↔ confirmed check_eed0a35e25bf_40 e :=
  matched_iff check_eed0a35e25bf_40 e
example : tests check_eed0a35e25bf_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第五条（节选）　本规定第四条所列的重大事项，法律法规规定应当由常务委员会决定，
明示承办与办理环节
-/
def check_0985764f5aa9_5 : Rule :=
  ⟨"本规定第四条所列的重大事项，法律法规规定应当", false, .standing, "常务委员会", .decision, "决定"⟩
theorem rule_0985764f5aa9_5 (e : Evidence) :
    review check_0985764f5aa9_5 e = .matched ↔ confirmed check_0985764f5aa9_5 e :=
  matched_iff check_0985764f5aa9_5 e
example : tests check_0985764f5aa9_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第五条（节选）　自治区人大常委会规范性文件备案审查工作由自治区人大常委会法制工作机构负责；
明示承办与办理环节
-/
def check_b10fe4d451d5_5 : Rule :=
  ⟨"自治区人大常委会规范性文件备案审查工作", false, .agency, "自治区人大常委会法制工作机构", .operation, "负责"⟩
theorem rule_b10fe4d451d5_5 (e : Evidence) :
    review check_b10fe4d451d5_5 e = .matched ↔ confirmed check_b10fe4d451d5_5 e :=
  matched_iff check_b10fe4d451d5_5 e
example : tests check_b10fe4d451d5_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第五十一条（节选）　被督察的人民政府违反土地管理法律法规，或者落实国家和自治区有关土地管理重大决策不力的，由自治区人民政府自然资源主管部门提出督察意见书，
明示承办与办理环节
-/
def check_07312b78c923_51 : Rule :=
  ⟨"被督察的人民政府违反土地管理法律法规，或者落实国家和自治区有关土地管理重大决策不力的，", false, .department, "自治区人民政府自然资源主管部门", .drafting, "提出督察意见书"⟩
theorem rule_07312b78c923_51 (e : Evidence) :
    review check_07312b78c923_51 e = .matched ↔ confirmed check_07312b78c923_51 e :=
  matched_iff check_07312b78c923_51 e
example : tests check_07312b78c923_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第十四条（节选）　城乡规划区以外的边境口岸、工矿农林牧场区等居民聚集的区域，经批准其设立的人民政府同意，由所在地的县级以上人民政府组织编制边境口岸、工矿农林牧场区总体规划、控制性详细规划。
明示承办与办理环节
-/
def check_751548831eca_14 : Rule :=
  ⟨"城乡规划区以外的边境口岸、工矿农林牧场区等居民聚集的区域，经批准其设立的人民政府同意，", false, .government, "所在地的县级以上人民政府", .operation, "组织编制边境口岸、工矿农林牧场区总体规划、控制性详细规划"⟩
theorem rule_751548831eca_14 (e : Evidence) :
    review check_751548831eca_14 e = .matched ↔ confirmed check_751548831eca_14 e :=
  matched_iff check_751548831eca_14 e
example : tests check_751548831eca_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第二十三条（节选）　上述费用的具体使用范围及用于居民委员会成员生活补贴的标准，由居民会议决定，
明示承办与办理环节
-/
def check_e7cb6bfaa6d1_23 : Rule :=
  ⟨"上述费用的具体使用范围及用于居民委员会成员生活补贴的标准，", false, .meeting, "居民会议", .decision, "决定"⟩
theorem rule_e7cb6bfaa6d1_23 (e : Evidence) :
    review check_e7cb6bfaa6d1_23 e = .matched ↔ confirmed check_e7cb6bfaa6d1_23 e :=
  matched_iff check_e7cb6bfaa6d1_23 e
example : tests check_e7cb6bfaa6d1_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第二十九条（节选）　棉花生产经营者采收棉花，所采摘籽棉的回潮率、含杂率、异性纤维等指标超过采收标准和技术规范，或者非紧急情况下雨天采、夜间采、露水采、喷水采的，由县级以上人民政府农业农村部门责令改正；
明示承办与办理环节
-/
def check_f236b964ad48_29 : Rule :=
  ⟨"棉花生产经营者采收棉花，所采摘籽棉的回潮率、含杂率、异性纤维等指标超过采收标准和技术规范，或者非紧急情况下雨天采、夜间采、露水采、喷水采的，", false, .department, "县级以上人民政府农业农村部门", .order, "责令改正"⟩
theorem rule_f236b964ad48_29 (e : Evidence) :
    review check_f236b964ad48_29 e = .matched ↔ confirmed check_f236b964ad48_29 e :=
  matched_iff check_f236b964ad48_29 e
example : tests check_f236b964ad48_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第三十九条（节选）　违反本条例规定，应当进行气候可行性论证而未论证或者进行气候可行性论证未使用符合国家气象技术标准的气象资料的，由县级以上气象主管机构责令限期改正；
明示承办与办理环节
-/
def check_23e9330b4222_39 : Rule :=
  ⟨"违反本条例规定，应当进行气候可行性论证而未论证或者进行气候可行性论证未使用符合国家气象技术标准的气象资料的，", false, .agency, "县级以上气象主管机构", .order, "责令限期改正"⟩
theorem rule_23e9330b4222_39 (e : Evidence) :
    review check_23e9330b4222_39 e = .matched ↔ confirmed check_23e9330b4222_39 e :=
  matched_iff check_23e9330b4222_39 e
example : tests check_23e9330b4222_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第三十七条（节选）　在法治宣传教育工作中弄虚作假、骗取荣誉称号和奖励的，由有关主管部门撤销其表彰奖励，
明示承办与办理环节
-/
def check_ac328a986f09_37 : Rule :=
  ⟨"在法治宣传教育工作中弄虚作假、骗取荣誉称号和奖励的，", false, .department, "有关主管部门", .response, "撤销其表彰奖励"⟩
theorem rule_ac328a986f09_37 (e : Evidence) :
    review check_ac328a986f09_37 e = .matched ↔ confirmed check_ac328a986f09_37 e :=
  matched_iff check_ac328a986f09_37 e
example : tests check_ac328a986f09_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第八十八条（节选）　物业服务人违反本条例规定，挪用、侵占、隐瞒业主共有资金，由县级以上人民政府住房城乡建设主管部门责令限期退还，
明示承办与办理环节
-/
def check_4ff48313a194_88 : Rule :=
  ⟨"物业服务人违反本条例规定，挪用、侵占、隐瞒业主共有资金，", false, .department, "县级以上人民政府住房城乡建设主管部门", .order, "责令限期退还"⟩
theorem rule_4ff48313a194_88 (e : Evidence) :
    review check_4ff48313a194_88 e = .matched ↔ confirmed check_4ff48313a194_88 e :=
  matched_iff check_4ff48313a194_88 e
example : tests check_4ff48313a194_88 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第四十二条（节选）　违反本条例第十三条第一款规定，食品小作坊、小餐饮店、小食杂店未取得登记证从事生产经营活动的，由县级以上人民政府市场监督管理部门责令限期补办，
明示承办与办理环节
-/
def check_60dd0b435128_42 : Rule :=
  ⟨"违反本条例第十三条第一款规定，食品小作坊、小餐饮店、小食杂店未取得登记证从事生产经营活动的，", false, .department, "县级以上人民政府市场监督管理部门", .order, "责令限期补办"⟩
theorem rule_60dd0b435128_42 (e : Evidence) :
    review check_60dd0b435128_42 e = .matched ↔ confirmed check_60dd0b435128_42 e :=
  matched_iff check_60dd0b435128_42 e
example : tests check_60dd0b435128_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
