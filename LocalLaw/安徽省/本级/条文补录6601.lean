import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第七条（节选）　省监察委员会副主任、委员需要撤销职务的，由省监察委员会或者省人民代表大会常务委员会主任会议提请省人民代表大会常务委员会决定。
机关承办候选逐项核对
-/
def check_71f958398023_7 : Rule :=
  ⟨"省监察委员会副主任、委员需要撤销职务的，", "省监察委员会", "省人民代表大会常务委员会主任会议", "提请省人民代表大会常务委员会决定"⟩
theorem rule_71f958398023_7 (e : Evidence) :
    review check_71f958398023_7 e = .found ↔ (e check_71f958398023_7).applicable = .yes ∧
      (documented check_71f958398023_7 e check_71f958398023_7.first ∨ documented check_71f958398023_7 e check_71f958398023_7.second) :=
  found_iff check_71f958398023_7 e
example : tests check_71f958398023_7 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第九条（节选）　省高级人民法院副院长、审判委员会委员、庭长、副庭长和审判员需要撤销职务的，由省高级人民法院或者省人民代表大会常务委员会主任会议提请省人民代表大会常务委员会决定。
机关承办候选逐项核对
-/
def check_71f958398023_9 : Rule :=
  ⟨"省高级人民法院副院长、审判委员会委员、庭长、副庭长和审判员需要撤销职务的，", "省高级人民法院", "省人民代表大会常务委员会主任会议", "提请省人民代表大会常务委员会决定"⟩
theorem rule_71f958398023_9 (e : Evidence) :
    review check_71f958398023_9 e = .found ↔ (e check_71f958398023_9).applicable = .yes ∧
      (documented check_71f958398023_9 e check_71f958398023_9.first ∨ documented check_71f958398023_9 e check_71f958398023_9.second) :=
  found_iff check_71f958398023_9 e
example : tests check_71f958398023_9 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第十三条（节选）　省人民检察院副检察长、检察委员会委员和检察员，省人民检察院依法设立的作为派出机构的人民检察院的检察长、副检察长、检察委员会委员和检察员，需要撤销职务的，由省人民检察院或者省人民代表大会常务委员会主任会议提请省人民代表大会常务委员会决定。
机关承办候选逐项核对
-/
def check_71f958398023_13 : Rule :=
  ⟨"省人民检察院副检察长、检察委员会委员和检察员，省人民检察院依法设立的作为派出机构的人民检察院的检察长、副检察长、检察委员会委员和检察员，需要撤销职务的，", "省人民检察院", "省人民代表大会常务委员会主任会议", "提请省人民代表大会常务委员会决定"⟩
theorem rule_71f958398023_13 (e : Evidence) :
    review check_71f958398023_13 e = .found ↔ (e check_71f958398023_13).applicable = .yes ∧
      (documented check_71f958398023_13 e check_71f958398023_13.first ∨ documented check_71f958398023_13 e check_71f958398023_13.second) :=
  found_iff check_71f958398023_13 e
example : tests check_71f958398023_13 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第六十二条（节选）　省人民代表大会常务委员会组成人员、专门委员会组成人员的代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会组成人员的职务相应撤销，由主席团或者省人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_718df954bca4_62 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会组成人员的代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会组成人员的职务相应撤销，", "主席团", "省人民代表大会常务委员会", "予以公告"⟩
theorem rule_718df954bca4_62 (e : Evidence) :
    review check_718df954bca4_62 e = .found ↔ (e check_718df954bca4_62).applicable = .yes ∧
      (documented check_718df954bca4_62 e check_718df954bca4_62.first ∨ documented check_718df954bca4_62 e check_718df954bca4_62.second) :=
  found_iff check_718df954bca4_62 e
example : tests check_718df954bca4_62 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第四十五条（节选）　当选代表名单由选举委员会或者人民代表大会主席团予以公布。
机关承办候选逐项核对
-/
def check_8238333422ae_45 : Rule :=
  ⟨"当选代表名单", "选举委员会", "人民代表大会主席团", "予以公布"⟩
theorem rule_8238333422ae_45 (e : Evidence) :
    review check_8238333422ae_45 e = .found ↔ (e check_8238333422ae_45).applicable = .yes ∧
      (documented check_8238333422ae_45 e check_8238333422ae_45.first ∨ documented check_8238333422ae_45 e check_8238333422ae_45.second) :=
  found_iff check_8238333422ae_45 e
example : tests check_8238333422ae_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第二十六条（节选）　违反本条例第十六条规定的，对负有直接责任的主管领导和有关责任人，由其所在单位或者上级机关给予行政处分，
机关承办候选逐项核对
-/
def check_65c0a827f5db_26 : Rule :=
  ⟨"违反本条例第十六条规定的，对负有直接责任的主管领导和有关责任人，", "其所在单位", "上级机关", "给予行政处分"⟩
theorem rule_65c0a827f5db_26 (e : Evidence) :
    review check_65c0a827f5db_26 e = .found ↔ (e check_65c0a827f5db_26).applicable = .yes ∧
      (documented check_65c0a827f5db_26 e check_65c0a827f5db_26.first ∨ documented check_65c0a827f5db_26 e check_65c0a827f5db_26.second) :=
  found_iff check_65c0a827f5db_26 e
example : tests check_65c0a827f5db_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第二十八条（节选）　对负有直接责任的主管人员和其他直接责任人由其所在单位或上级机关给予行政处分；
机关承办候选逐项核对
-/
def check_65c0a827f5db_28 : Rule :=
  ⟨"对负有直接责任的主管人员和其他直接责任人", "其所在单位", "上级机关", "给予行政处分"⟩
theorem rule_65c0a827f5db_28 (e : Evidence) :
    review check_65c0a827f5db_28 e = .found ↔ (e check_65c0a827f5db_28).applicable = .yes ∧
      (documented check_65c0a827f5db_28 e check_65c0a827f5db_28.first ∨ documented check_65c0a827f5db_28 e check_65c0a827f5db_28.second) :=
  found_iff check_65c0a827f5db_28 e
example : tests check_65c0a827f5db_28 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第四十九条（节选）　有关国家机关、群团组织和基层群众性自治组织未履行本条例规定职责的，由有关主管机关或者监察机关责令限期改正；
机关承办候选逐项核对
-/
def check_45e59abc919f_49 : Rule :=
  ⟨"有关国家机关、群团组织和基层群众性自治组织未履行本条例规定职责的，", "有关主管机关", "监察机关", "责令限期改正"⟩
theorem rule_45e59abc919f_49 (e : Evidence) :
    review check_45e59abc919f_49 e = .found ↔ (e check_45e59abc919f_49).applicable = .yes ∧
      (documented check_45e59abc919f_49 e check_45e59abc919f_49.first ∨ documented check_45e59abc919f_49 e check_45e59abc919f_49.second) :=
  found_iff check_45e59abc919f_49 e
example : tests check_45e59abc919f_49 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第二十条（节选）　以普通话为工作语言的国家机关工作人员、教师、播音员、节目主持人和影视话剧演员，违反本办法有关规定的，由其所在单位或上级主管部门予以批评教育；
机关承办候选逐项核对
-/
def check_b5b9dd7015e2_20 : Rule :=
  ⟨"以普通话为工作语言的国家机关工作人员、教师、播音员、节目主持人和影视话剧演员，违反本办法有关规定的，", "其所在单位", "上级主管部门", "予以批评教育"⟩
theorem rule_b5b9dd7015e2_20 (e : Evidence) :
    review check_b5b9dd7015e2_20 e = .found ↔ (e check_b5b9dd7015e2_20).applicable = .yes ∧
      (documented check_b5b9dd7015e2_20 e check_b5b9dd7015e2_20.first ∨ documented check_b5b9dd7015e2_20 e check_b5b9dd7015e2_20.second) :=
  found_iff check_b5b9dd7015e2_20 e
example : tests check_b5b9dd7015e2_20 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第三十一条（节选）　对违反本办法第十条规定的，由其主管部门或当地人民政府责令纠正，
机关承办候选逐项核对
-/
def check_1c27c6e89571_31 : Rule :=
  ⟨"对违反本办法第十条规定的，", "其主管部门", "当地人民政府", "责令纠正"⟩
theorem rule_1c27c6e89571_31 (e : Evidence) :
    review check_1c27c6e89571_31 e = .found ↔ (e check_1c27c6e89571_31).applicable = .yes ∧
      (documented check_1c27c6e89571_31 e check_1c27c6e89571_31.first ∨ documented check_1c27c6e89571_31 e check_1c27c6e89571_31.second) :=
  found_iff check_1c27c6e89571_31 e
example : tests check_1c27c6e89571_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第二十七条（节选）　违反本办法第十六条规定，无烟草专卖零售许可证经营烟草制品零售业务的，由工商行政管理部门或者烟草专卖行政主管部门责令改正，
机关承办候选逐项核对
-/
def check_88171c16cdfe_27 : Rule :=
  ⟨"违反本办法第十六条规定，无烟草专卖零售许可证经营烟草制品零售业务的，", "工商行政管理部门", "烟草专卖行政主管部门", "责令改正"⟩
theorem rule_88171c16cdfe_27 (e : Evidence) :
    review check_88171c16cdfe_27 e = .found ↔ (e check_88171c16cdfe_27).applicable = .yes ∧
      (documented check_88171c16cdfe_27 e check_88171c16cdfe_27.first ∨ documented check_88171c16cdfe_27 e check_88171c16cdfe_27.second) :=
  found_iff check_88171c16cdfe_27 e
example : tests check_88171c16cdfe_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第二十六条（节选）　技术市场管理人员滥用职权、玩忽职守、徇私舞弊的，由本单位或上级主管部门给予行政处分；
机关承办候选逐项核对
-/
def check_ddacd40fa304_26 : Rule :=
  ⟨"技术市场管理人员滥用职权、玩忽职守、徇私舞弊的，", "本单位", "上级主管部门", "给予行政处分"⟩
theorem rule_ddacd40fa304_26 (e : Evidence) :
    review check_ddacd40fa304_26 e = .found ↔ (e check_ddacd40fa304_26).applicable = .yes ∧
      (documented check_ddacd40fa304_26 e check_ddacd40fa304_26.first ∨ documented check_ddacd40fa304_26 e check_ddacd40fa304_26.second) :=
  found_iff check_ddacd40fa304_26 e
example : tests check_ddacd40fa304_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第三十九条（节选）　违反本条例第十六条第一款规定，执收单位未按照规定的范围、对象、标准、期限征收非税收入，多征、提前征收或者擅自减征、免征、缓征非税收入的，由县级以上人民政府财政部门或者有关部门责令改正，
机关承办候选逐项核对
-/
def check_375558b297a5_39 : Rule :=
  ⟨"违反本条例第十六条第一款规定，执收单位未按照规定的范围、对象、标准、期限征收非税收入，多征、提前征收或者擅自减征、免征、缓征非税收入的，", "县级以上人民政府财政部门", "有关部门", "责令改正"⟩
theorem rule_375558b297a5_39 (e : Evidence) :
    review check_375558b297a5_39 e = .found ↔ (e check_375558b297a5_39).applicable = .yes ∧
      (documented check_375558b297a5_39 e check_375558b297a5_39.first ∨ documented check_375558b297a5_39 e check_375558b297a5_39.second) :=
  found_iff check_375558b297a5_39 e
example : tests check_375558b297a5_39 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第四十条（节选）　违反本条例第十九条第二款规定，执收单位隐匿、转移、截留、坐支、挪用、私分非税收入款项，或者将非税收入款项存入非税收入汇缴结算账户以外的其他账户的，由县级以上人民政府财政部门或者有关部门责令改正，
机关承办候选逐项核对
-/
def check_375558b297a5_40 : Rule :=
  ⟨"违反本条例第十九条第二款规定，执收单位隐匿、转移、截留、坐支、挪用、私分非税收入款项，或者将非税收入款项存入非税收入汇缴结算账户以外的其他账户的，", "县级以上人民政府财政部门", "有关部门", "责令改正"⟩
theorem rule_375558b297a5_40 (e : Evidence) :
    review check_375558b297a5_40 e = .found ↔ (e check_375558b297a5_40).applicable = .yes ∧
      (documented check_375558b297a5_40 e check_375558b297a5_40.first ∨ documented check_375558b297a5_40 e check_375558b297a5_40.second) :=
  found_iff check_375558b297a5_40 e
example : tests check_375558b297a5_40 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
