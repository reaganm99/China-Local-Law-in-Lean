import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第五十二条（节选）　省人民代表大会常务委员会组成人员、专门委员会成员的省人民代表大会代表资格被原选举单位罢免的，其省人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者省人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_c00bf9c04d49_52 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会成员的省人民代表大会代表资格被原选举单位罢免的，其省人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "省人民代表大会常务委员会", "予以公告"⟩
theorem rule_c00bf9c04d49_52 (e : Evidence) :
    review check_c00bf9c04d49_52 e = .found ↔ (e check_c00bf9c04d49_52).applicable = .yes ∧
      (documented check_c00bf9c04d49_52 e check_c00bf9c04d49_52.first ∨ documented check_c00bf9c04d49_52 e check_c00bf9c04d49_52.second) :=
  found_iff check_c00bf9c04d49_52 e
example : tests check_c00bf9c04d49_52 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第五十八条（节选）　违反本条例规定，造成农业生态环境污染的，由环境保护主管部门或者县级以上人民政府农业主管部门责令限期治理；
机关承办候选逐项核对
-/
def check_9daca2d18a89_58 : Rule :=
  ⟨"违反本条例规定，造成农业生态环境污染的，", "环境保护主管部门", "县级以上人民政府农业主管部门", "责令限期治理"⟩
theorem rule_9daca2d18a89_58 (e : Evidence) :
    review check_9daca2d18a89_58 e = .found ↔ (e check_9daca2d18a89_58).applicable = .yes ∧
      (documented check_9daca2d18a89_58 e check_9daca2d18a89_58.first ∨ documented check_9daca2d18a89_58 e check_9daca2d18a89_58.second) :=
  found_iff check_9daca2d18a89_58 e
example : tests check_9daca2d18a89_58 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第三十四条（节选）　各级人民政府及有关部门违法设置对个体工商户、私营企业行政审批事项的，其行为无效，并由其本级人民政府或者上级人民政府及有关部门责令改正；
机关承办候选逐项核对
-/
def check_68b5880eb965_34 : Rule :=
  ⟨"各级人民政府及有关部门违法设置对个体工商户、私营企业行政审批事项的，其行为无效，并", "其本级人民政府", "上级人民政府及有关部门", "责令改正"⟩
theorem rule_68b5880eb965_34 (e : Evidence) :
    review check_68b5880eb965_34 e = .found ↔ (e check_68b5880eb965_34).applicable = .yes ∧
      (documented check_68b5880eb965_34 e check_68b5880eb965_34.first ∨ documented check_68b5880eb965_34 e check_68b5880eb965_34.second) :=
  found_iff check_68b5880eb965_34 e
example : tests check_68b5880eb965_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第四十八条（节选）　当选代表名单由选举委员会或者人民代表大会主席团予以公布。
机关承办候选逐项核对
-/
def check_a29e12877af3_48 : Rule :=
  ⟨"当选代表名单", "选举委员会", "人民代表大会主席团", "予以公布"⟩
theorem rule_a29e12877af3_48 (e : Evidence) :
    review check_a29e12877af3_48 e = .found ↔ (e check_a29e12877af3_48).applicable = .yes ∧
      (documented check_a29e12877af3_48 e check_a29e12877af3_48.first ∨ documented check_a29e12877af3_48 e check_a29e12877af3_48.second) :=
  found_iff check_a29e12877af3_48 e
example : tests check_a29e12877af3_48 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第三十七条（节选）　情节严重的，由上级机关或者所在单位给予直接责任人员行政处分。
机关承办候选逐项核对
-/
def check_0a05f7f7fd9a_37 : Rule :=
  ⟨"情节严重的，", "上级机关", "所在单位", "给予直接责任人员行政处分"⟩
theorem rule_0a05f7f7fd9a_37 (e : Evidence) :
    review check_0a05f7f7fd9a_37 e = .found ↔ (e check_0a05f7f7fd9a_37).applicable = .yes ∧
      (documented check_0a05f7f7fd9a_37 e check_0a05f7f7fd9a_37.first ∨ documented check_0a05f7f7fd9a_37 e check_0a05f7f7fd9a_37.second) :=
  found_iff check_0a05f7f7fd9a_37 e
example : tests check_0a05f7f7fd9a_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第二十九条（节选）　地名用字违反本办法规定的，由主管地名工作的部门或者机构责令改正；
机关承办候选逐项核对
-/
def check_5347b250296c_29 : Rule :=
  ⟨"地名用字违反本办法规定的，", "主管地名工作的部门", "机构", "责令改正"⟩
theorem rule_5347b250296c_29 (e : Evidence) :
    review check_5347b250296c_29 e = .found ↔ (e check_5347b250296c_29).applicable = .yes ∧
      (documented check_5347b250296c_29 e check_5347b250296c_29.first ∨ documented check_5347b250296c_29 e check_5347b250296c_29.second) :=
  found_iff check_5347b250296c_29 e
example : tests check_5347b250296c_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第五十七条（节选）　违反本条例规定，未落实促进就业政策、安排就业专项资金、建立公共就业服务体系、开展职业教育培训和就业援助工作的人民政府及其有关部门和单位，由有关人民政府或者主管部门按照管理权限责令限期改正，
机关承办候选逐项核对
-/
def check_57e3d3b5b0ff_57 : Rule :=
  ⟨"违反本条例规定，未落实促进就业政策、安排就业专项资金、建立公共就业服务体系、开展职业教育培训和就业援助工作的人民政府及其有关部门和单位，", "有关人民政府", "主管部门", "按照管理权限责令限期改正"⟩
theorem rule_57e3d3b5b0ff_57 (e : Evidence) :
    review check_57e3d3b5b0ff_57 e = .found ↔ (e check_57e3d3b5b0ff_57).applicable = .yes ∧
      (documented check_57e3d3b5b0ff_57 e check_57e3d3b5b0ff_57.first ∨ documented check_57e3d3b5b0ff_57 e check_57e3d3b5b0ff_57.second) :=
  found_iff check_57e3d3b5b0ff_57 e
example : tests check_57e3d3b5b0ff_57 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第四十七条（节选）　生源学校违反本条例规定，向民办学校收取或者变相收取生源组织费的，由教育行政部门或者劳动和社会保障行政部门责令限期改正；
机关承办候选逐项核对
-/
def check_f367c1328ca0_47 : Rule :=
  ⟨"生源学校违反本条例规定，向民办学校收取或者变相收取生源组织费的，", "教育行政部门", "劳动和社会保障行政部门", "责令限期改正"⟩
theorem rule_f367c1328ca0_47 (e : Evidence) :
    review check_f367c1328ca0_47 e = .found ↔ (e check_f367c1328ca0_47).applicable = .yes ∧
      (documented check_f367c1328ca0_47 e check_f367c1328ca0_47.first ∨ documented check_f367c1328ca0_47 e check_f367c1328ca0_47.second) :=
  found_iff check_f367c1328ca0_47 e
example : tests check_f367c1328ca0_47 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第五十条（节选）　违反本条例第四十一条规定，向民办学校收取费用高于同级同类公办学校标准的，由上级机关或者主管部门责令退还多收费用，
机关承办候选逐项核对
-/
def check_f367c1328ca0_50 : Rule :=
  ⟨"违反本条例第四十一条规定，向民办学校收取费用高于同级同类公办学校标准的，", "上级机关", "主管部门", "责令退还多收费用"⟩
theorem rule_f367c1328ca0_50 (e : Evidence) :
    review check_f367c1328ca0_50 e = .found ↔ (e check_f367c1328ca0_50).applicable = .yes ∧
      (documented check_f367c1328ca0_50 e check_f367c1328ca0_50.first ∨ documented check_f367c1328ca0_50 e check_f367c1328ca0_50.second) :=
  found_iff check_f367c1328ca0_50 e
example : tests check_f367c1328ca0_50 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第五十三条（节选）　违反本条例有关股份合作企业管理人员的产生、罢免程序规定，擅自委派或者选调企业管理人员的，由其主管机关或者行政监察机关责令纠正；
机关承办候选逐项核对
-/
def check_05dc7d1961b0_53 : Rule :=
  ⟨"违反本条例有关股份合作企业管理人员的产生、罢免程序规定，擅自委派或者选调企业管理人员的，", "其主管机关", "行政监察机关", "责令纠正"⟩
theorem rule_05dc7d1961b0_53 (e : Evidence) :
    review check_05dc7d1961b0_53 e = .found ↔ (e check_05dc7d1961b0_53).applicable = .yes ∧
      (documented check_05dc7d1961b0_53 e check_05dc7d1961b0_53.first ∨ documented check_05dc7d1961b0_53 e check_05dc7d1961b0_53.second) :=
  found_iff check_05dc7d1961b0_53 e
example : tests check_05dc7d1961b0_53 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
