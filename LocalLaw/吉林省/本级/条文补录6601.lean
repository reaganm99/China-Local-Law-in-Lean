import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第五十三条（节选）　省人民代表大会常务委员会组成人员、专门委员会组成人员的省人民代表大会代表职务被原选举单位罢免的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，由主席团或者省人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_d63fdf5fb53d_53 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会组成人员的省人民代表大会代表职务被原选举单位罢免的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，", "主席团", "省人民代表大会常务委员会", "予以公告"⟩
theorem rule_d63fdf5fb53d_53 (e : Evidence) :
    review check_d63fdf5fb53d_53 e = .found ↔ (e check_d63fdf5fb53d_53).applicable = .yes ∧
      (documented check_d63fdf5fb53d_53 e check_d63fdf5fb53d_53.first ∨ documented check_d63fdf5fb53d_53 e check_d63fdf5fb53d_53.second) :=
  found_iff check_d63fdf5fb53d_53 e
example : tests check_d63fdf5fb53d_53 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第三十七条（节选）　农村集体资产监督人员玩忽职守、滥用职权、徇私舞弊的，由所在单位或上级业务主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_4837add5bd72_37 : Rule :=
  ⟨"农村集体资产监督人员玩忽职守、滥用职权、徇私舞弊的，", "所在单位", "上级业务主管部门", "给予行政处分"⟩
theorem rule_4837add5bd72_37 (e : Evidence) :
    review check_4837add5bd72_37 e = .found ↔ (e check_4837add5bd72_37).applicable = .yes ∧
      (documented check_4837add5bd72_37 e check_4837add5bd72_37.first ∨ documented check_4837add5bd72_37 e check_4837add5bd72_37.second) :=
  found_iff check_4837add5bd72_37 e
example : tests check_4837add5bd72_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第二十七条（节选）　违反本办法规定，侵占、平调、挪用农业技术推广机构财产和服务设施的，由上级政府或农业技术推广行政管理部门责令其限期退还并赔偿经济损失；
机关承办候选逐项核对
-/
def check_d713a09afa9a_27 : Rule :=
  ⟨"违反本办法规定，侵占、平调、挪用农业技术推广机构财产和服务设施的，", "上级政府", "农业技术推广行政管理部门", "责令其限期退还并赔偿经济损失"⟩
theorem rule_d713a09afa9a_27 (e : Evidence) :
    review check_d713a09afa9a_27 e = .found ↔ (e check_d713a09afa9a_27).applicable = .yes ∧
      (documented check_d713a09afa9a_27 e check_d713a09afa9a_27.first ∨ documented check_d713a09afa9a_27 e check_d713a09afa9a_27.second) :=
  found_iff check_d713a09afa9a_27 e
example : tests check_d713a09afa9a_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第十六条（节选）　人民政府、人民法院或者人民检察院关于审议意见的研究处理情况或者执行决议情况的报告，由有关专门委员会或者常务委员会工作机构提出建议，
机关承办候选逐项核对
-/
def check_8c311be551e7_16 : Rule :=
  ⟨"人民政府、人民法院或者人民检察院关于审议意见的研究处理情况或者执行决议情况的报告，", "有关专门委员会", "常务委员会工作机构", "提出建议"⟩
theorem rule_8c311be551e7_16 (e : Evidence) :
    review check_8c311be551e7_16 e = .found ↔ (e check_8c311be551e7_16).applicable = .yes ∧
      (documented check_8c311be551e7_16 e check_8c311be551e7_16.first ∨ documented check_8c311be551e7_16 e check_8c311be551e7_16.second) :=
  found_iff check_8c311be551e7_16 e
example : tests check_8c311be551e7_16 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第三十四条（节选）　常务委员会执法检查前应当制定执法检查方案，方案由有关专门委员会或者常务委员会工作机构拟定，
机关承办候选逐项核对
-/
def check_8c311be551e7_34 : Rule :=
  ⟨"常务委员会执法检查前应当制定执法检查方案，方案", "有关专门委员会", "常务委员会工作机构", "拟定"⟩
theorem rule_8c311be551e7_34 (e : Evidence) :
    review check_8c311be551e7_34 e = .found ↔ (e check_8c311be551e7_34).applicable = .yes ∧
      (documented check_8c311be551e7_34 e check_8c311be551e7_34.first ∨ documented check_8c311be551e7_34 e check_8c311be551e7_34.second) :=
  found_iff check_8c311be551e7_34 e
example : tests check_8c311be551e7_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第二十九条（节选）　各级国家机关违反本办法，不依法履行职责，由其上级主管机关或者监察机关责令改正。
机关承办候选逐项核对
-/
def check_a412bed22c86_29 : Rule :=
  ⟨"各级国家机关违反本办法，不依法履行职责，", "其上级主管机关", "监察机关", "责令改正"⟩
theorem rule_a412bed22c86_29 (e : Evidence) :
    review check_a412bed22c86_29 e = .found ↔ (e check_a412bed22c86_29).applicable = .yes ∧
      (documented check_a412bed22c86_29 e check_a412bed22c86_29.first ∨ documented check_a412bed22c86_29 e check_a412bed22c86_29.second) :=
  found_iff check_a412bed22c86_29 e
example : tests check_a412bed22c86_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第二十七条（节选）　违反本条例规定，执法机关及其执法人员对罚没或者扣押的财物在规定的期限内未予上缴的，由财政部门或者有关部门责令限期上缴。
机关承办候选逐项核对
-/
def check_f01f6b2c7517_27 : Rule :=
  ⟨"违反本条例规定，执法机关及其执法人员对罚没或者扣押的财物在规定的期限内未予上缴的，", "财政部门", "有关部门", "责令限期上缴"⟩
theorem rule_f01f6b2c7517_27 (e : Evidence) :
    review check_f01f6b2c7517_27 e = .found ↔ (e check_f01f6b2c7517_27).applicable = .yes ∧
      (documented check_f01f6b2c7517_27 e check_f01f6b2c7517_27.first ∨ documented check_f01f6b2c7517_27 e check_f01f6b2c7517_27.second) :=
  found_iff check_f01f6b2c7517_27 e
example : tests check_f01f6b2c7517_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第四十四条（节选）　辐射环境监督管理人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级行政主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_480a04fad682_44 : Rule :=
  ⟨"辐射环境监督管理人员滥用职权、玩忽职守、徇私舞弊的，", "其所在单位", "上级行政主管部门", "给予行政处分"⟩
theorem rule_480a04fad682_44 (e : Evidence) :
    review check_480a04fad682_44 e = .found ↔ (e check_480a04fad682_44).applicable = .yes ∧
      (documented check_480a04fad682_44 e check_480a04fad682_44.first ∨ documented check_480a04fad682_44 e check_480a04fad682_44.second) :=
  found_iff check_480a04fad682_44 e
example : tests check_480a04fad682_44 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第四十四条（节选）　违反本条例第二十三条规定，公共机构、公共设施、政府投资为主的建设项目的产权人、管理人或者使用人不向基站、机房等配套通信设施建设免费开放建设空间的，由其上级机关或者主管部门责令改正；
机关承办候选逐项核对
-/
def check_f9868d94c22d_44 : Rule :=
  ⟨"违反本条例第二十三条规定，公共机构、公共设施、政府投资为主的建设项目的产权人、管理人或者使用人不向基站、机房等配套通信设施建设免费开放建设空间的，", "其上级机关", "主管部门", "责令改正"⟩
theorem rule_f9868d94c22d_44 (e : Evidence) :
    review check_f9868d94c22d_44 e = .found ↔ (e check_f9868d94c22d_44).applicable = .yes ∧
      (documented check_f9868d94c22d_44 e check_f9868d94c22d_44.first ∨ documented check_f9868d94c22d_44 e check_f9868d94c22d_44.second) :=
  found_iff check_f9868d94c22d_44 e
example : tests check_f9868d94c22d_44 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第四十五条（节选）　违反本条例第十三条规定，在铁路线路安全保护区内实施危及铁路安全行为的，由铁路监督管理机构或者县级以上人民政府有关部门依法处罚。
机关承办候选逐项核对
-/
def check_72b5d14dd88c_45 : Rule :=
  ⟨"违反本条例第十三条规定，在铁路线路安全保护区内实施危及铁路安全行为的，", "铁路监督管理机构", "县级以上人民政府有关部门", "依法处罚"⟩
theorem rule_72b5d14dd88c_45 (e : Evidence) :
    review check_72b5d14dd88c_45 e = .found ↔ (e check_72b5d14dd88c_45).applicable = .yes ∧
      (documented check_72b5d14dd88c_45 e check_72b5d14dd88c_45.first ∨ documented check_72b5d14dd88c_45 e check_72b5d14dd88c_45.second) :=
  found_iff check_72b5d14dd88c_45 e
example : tests check_72b5d14dd88c_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
