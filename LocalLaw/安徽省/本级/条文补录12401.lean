import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第二十六条（节选）　经常务委员会会议一次审议即可以交付表决的法规案，在全体会议上听取提案人的说明，印发或者听取有关专门委员会或者工作委员会的意见，由分组会议审议。
明列经办方与办理记录
-/
def check_f6f074ff7291_26 : Rule :=
  ⟨"经常务委员会会议一次审议即可以交付表决的法规案，在全体会议上听取提案人的说明，印发或者听取有关专门委员会或者工作委员会的意见，", "分组会议", .listed, "审议"⟩
theorem rule_f6f074ff7291_26 (e : Evidence) :
    recorded check_f6f074ff7291_26 e = true ↔ e.inScope check_f6f074ff7291_26.context = true ∧
      e.sameMatter = true ∧ required check_f6f074ff7291_26 e :=
  recorded_iff check_f6f074ff7291_26 e
example : tests check_f6f074ff7291_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第十八条（节选）　在省人民代表大会闭会期间，省人民代表大会常务委员会可以任免省人民代表大会专门委员会的个别副主任委员和部分委员，由常务委员会主任会议提名，常务委员会会议通过。
明列经办方与办理记录
-/
def check_71f958398023_18 : Rule :=
  ⟨"在省人民代表大会闭会期间，省人民代表大会常务委员会可以任免省人民代表大会专门委员会的个别副主任委员和部分委员，", "常务委员会主任会议", .listed, "提名，常务委员会会议通过"⟩
theorem rule_71f958398023_18 (e : Evidence) :
    recorded check_71f958398023_18 e = true ↔ e.inScope check_71f958398023_18.context = true ∧
      e.sameMatter = true ∧ required check_71f958398023_18 e :=
  recorded_iff check_71f958398023_18 e
example : tests check_71f958398023_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第七十八条（节选）　省人民代表大会选举产生的省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会组成人员，选举的本省出席全国人民代表大会的代表，由主席团发布省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_718df954bca4_78 : Rule :=
  ⟨"省人民代表大会选举产生的省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会组成人员，选举的本省出席全国人民代表大会的代表，", "主席团", .listed, "发布省人民代表大会公告予以公布"⟩
theorem rule_718df954bca4_78 (e : Evidence) :
    recorded check_718df954bca4_78 e = true ↔ e.inScope check_718df954bca4_78.context = true ∧
      e.sameMatter = true ∧ required check_718df954bca4_78 e :=
  recorded_iff check_718df954bca4_78 e
example : tests check_718df954bca4_78 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第二十九条（节选）　省、设区的市人民政府除拨付本条例第二十八条第一项规定的资金外，应当安排财政性资金用于农村公路养护工程的补助，具体办法由省人民政府另行制定。
明列经办方与办理记录
-/
def check_77511b143c63_29 : Rule :=
  ⟨"省、设区的市人民政府除拨付本条例第二十八条第一项规定的资金外，应当安排财政性资金用于农村公路养护工程的补助，具体办法", "省人民政府", .listed, "另行制定"⟩
theorem rule_77511b143c63_29 (e : Evidence) :
    recorded check_77511b143c63_29 e = true ↔ e.inScope check_77511b143c63_29.context = true ∧
      e.sameMatter = true ∧ required check_77511b143c63_29 e :=
  recorded_iff check_77511b143c63_29 e
example : tests check_77511b143c63_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第三十二条（节选）　在规范性文件审查中，认为规范性文件可能不符合宪法规定、宪法原则或者宪法精神的，由省人民代表大会常务委员会及时向全国人民代表大会常务委员会书面提出进行审查的要求。
明列经办方与办理记录
-/
def check_4c700194e7f5_32 : Rule :=
  ⟨"在规范性文件审查中，认为规范性文件可能不符合宪法规定、宪法原则或者宪法精神的，", "省人民代表大会常务委员会", .listed, "及时向全国人民代表大会常务委员会书面提出进行审查的要求"⟩
theorem rule_4c700194e7f5_32 (e : Evidence) :
    recorded check_4c700194e7f5_32 e = true ↔ e.inScope check_4c700194e7f5_32.context = true ∧
      e.sameMatter = true ∧ required check_4c700194e7f5_32 e :=
  recorded_iff check_4c700194e7f5_32 e
example : tests check_4c700194e7f5_32 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第二十四条（节选）　各级人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能不符合宪法规定、宪法原则或者宪法精神的，由省人民代表大会常务委员会及时向全国人民代表大会常务委员会书面提出合宪性审查请求。
明列经办方与办理记录
-/
def check_b59bc37483d7_24 : Rule :=
  ⟨"各级人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能不符合宪法规定、宪法原则或者宪法精神的，", "省人民代表大会常务委员会", .listed, "及时向全国人民代表大会常务委员会书面提出合宪性审查请求"⟩
theorem rule_b59bc37483d7_24 (e : Evidence) :
    recorded check_b59bc37483d7_24 e = true ↔ e.inScope check_b59bc37483d7_24.context = true ∧
      e.sameMatter = true ∧ required check_b59bc37483d7_24 e :=
  recorded_iff check_b59bc37483d7_24 e
example : tests check_b59bc37483d7_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第四十七条（节选）　对确认当选的代表，由本级人民代表大会常务委员会发给代表当选证书。
明列经办方与办理记录
-/
def check_8238333422ae_47 : Rule :=
  ⟨"对确认当选的代表，", "本级人民代表大会常务委员会", .listed, "发给代表当选证书"⟩
theorem rule_8238333422ae_47 (e : Evidence) :
    recorded check_8238333422ae_47 e = true ↔ e.inScope check_8238333422ae_47.context = true ∧
      e.sameMatter = true ∧ required check_8238333422ae_47 e :=
  recorded_iff check_8238333422ae_47 e
example : tests check_8238333422ae_47 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第四十八条（节选）　对确认当选的代表，由本级人民代表大会主席团发给代表当选证书。
明列经办方与办理记录
-/
def check_8238333422ae_48 : Rule :=
  ⟨"对确认当选的代表，", "本级人民代表大会主席团", .listed, "发给代表当选证书"⟩
theorem rule_8238333422ae_48 (e : Evidence) :
    recorded check_8238333422ae_48 e = true ↔ e.inScope check_8238333422ae_48.context = true ∧
      e.sameMatter = true ∧ required check_8238333422ae_48 e :=
  recorded_iff check_8238333422ae_48 e
example : tests check_8238333422ae_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第五十二条（节选）　违反本条例第十六条第三款规定，幼儿园违反国家和省有关规定收取费用的，由教育、价格等行政部门按照《中华人民共和国教育法》、《中华人民共和国价格法》等规定予以处理。
明列经办方与办理记录
-/
def check_4a2203e96636_52 : Rule :=
  ⟨"违反本条例第十六条第三款规定，幼儿园违反国家和省有关规定收取费用的，", "教育、价格等行政部门", .listed, "按照《中华人民共和国教育法》、《中华人民共和国价格法》等规定予以处理"⟩
theorem rule_4a2203e96636_52 (e : Evidence) :
    recorded check_4a2203e96636_52 e = true ↔ e.inScope check_4a2203e96636_52.context = true ∧
      e.sameMatter = true ∧ required check_4a2203e96636_52 e :=
  recorded_iff check_4a2203e96636_52 e
example : tests check_4a2203e96636_52 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第五十五条（节选）　违反本办法规定，未落实促进就业政策、安排就业专项资金和建立创业扶持专项资金，未建立公共就业服务体系、开展职业培训和就业援助工作的人民政府及其有关部门和单位，由有关的人民政府或者主管部门责令其限期改正，并给予通报批评。
备选经办方的同案记录
-/
def check_f70dffa541a2_55 : Rule :=
  ⟨"违反本办法规定，未落实促进就业政策、安排就业专项资金和建立创业扶持专项资金，未建立公共就业服务体系、开展职业培训和就业援助工作的人民政府及其有关部门和单位，", "有关的人民政府", .either "主管部门", "责令其限期改正，并给予通报批评"⟩
theorem rule_f70dffa541a2_55 (e : Evidence) :
    recorded check_f70dffa541a2_55 e = true ↔ e.inScope check_f70dffa541a2_55.context = true ∧
      e.sameMatter = true ∧ required check_f70dffa541a2_55 e :=
  recorded_iff check_f70dffa541a2_55 e
example : tests check_f70dffa541a2_55 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第二十六条（节选）　矿长必须接受安全专业知识培训，由市以上劳动行政主管部门会同矿山企业主管部门进行安全技术业务资格考核。
牵头方与会同方的同案记录
-/
def check_f641ea2e23fc_26 : Rule :=
  ⟨"矿长必须接受安全专业知识培训，", "市以上劳动行政主管部门", .joined "矿山企业主管部门", "进行安全技术业务资格考核"⟩
theorem rule_f641ea2e23fc_26 (e : Evidence) :
    recorded check_f641ea2e23fc_26 e = true ↔ e.inScope check_f641ea2e23fc_26.context = true ∧
      e.sameMatter = true ∧ required check_f641ea2e23fc_26 e :=
  recorded_iff check_f641ea2e23fc_26 e
example : tests check_f641ea2e23fc_26 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第二十九条（节选）　督学违反本条例第九条规定，应当回避而未回避的，由教育督导机构给予批评教育。
明列经办方与办理记录
-/
def check_96c7bb66ac1e_29 : Rule :=
  ⟨"督学违反本条例第九条规定，应当回避而未回避的，", "教育督导机构", .listed, "给予批评教育"⟩
theorem rule_96c7bb66ac1e_29 (e : Evidence) :
    recorded check_96c7bb66ac1e_29 e = true ↔ e.inScope check_96c7bb66ac1e_29.context = true ∧
      e.sameMatter = true ∧ required check_96c7bb66ac1e_29 e :=
  recorded_iff check_96c7bb66ac1e_29 e
example : tests check_96c7bb66ac1e_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第二十四条（节选）　行蓄洪区内安全撤退道路的管理和维护由省人民政府另行规定。
明列经办方与办理记录
-/
def check_8c4a1da34f05_24 : Rule :=
  ⟨"行蓄洪区内安全撤退道路的管理和维护", "省人民政府", .listed, "另行规定"⟩
theorem rule_8c4a1da34f05_24 (e : Evidence) :
    recorded check_8c4a1da34f05_24 e = true ↔ e.inScope check_8c4a1da34f05_24.context = true ∧
      e.sameMatter = true ∧ required check_8c4a1da34f05_24 e :=
  recorded_iff check_8c4a1da34f05_24 e
example : tests check_8c4a1da34f05_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
