import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第二十七条（节选）　县（市、区）人民政府应当科学确定农村厕所建设与改造标准，合理选择改厕模式，推广无害化卫生厕所。
层级履行核对
-/
def check_e42f7b6b9aee_27 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "科学确定农村厕所建设与改造标准，合理选择改厕模式，推广无害化卫生厕所"⟩
theorem rule_e42f7b6b9aee_27 (e : Evidence) :
    review check_e42f7b6b9aee_27 e = .differentLevel ↔
    (e check_e42f7b6b9aee_27).area = .yes ∧ ∃ k, (e check_e42f7b6b9aee_27).category = some k ∧
      k ∉ check_e42f7b6b9aee_27.named := other_level_iff check_e42f7b6b9aee_27 e
example : tests check_e42f7b6b9aee_27 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第二十八条（节选）　县（市、区）人民政府应当根据乡村人口密度、流量或者公共场所等特定区域的需要，合理规划、建设公共厕所。
层级履行核对
-/
def check_e42f7b6b9aee_28 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "根据乡村人口密度、流量或者公共场所等特定区域的需要，合理规划、建设公共厕所"⟩
theorem rule_e42f7b6b9aee_28 (e : Evidence) :
    review check_e42f7b6b9aee_28 e = .differentLevel ↔
    (e check_e42f7b6b9aee_28).area = .yes ∧ ∃ k, (e check_e42f7b6b9aee_28).category = some k ∧
      k ∉ check_e42f7b6b9aee_28.named := other_level_iff check_e42f7b6b9aee_28 e
example : tests check_e42f7b6b9aee_28 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第二十九条（节选）　县（市、区）人民政府应当划定畜禽禁养区域。
层级履行核对
-/
def check_e42f7b6b9aee_29 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "划定畜禽禁养区域"⟩
theorem rule_e42f7b6b9aee_29 (e : Evidence) :
    review check_e42f7b6b9aee_29 e = .differentLevel ↔
    (e check_e42f7b6b9aee_29).area = .yes ∧ ∃ k, (e check_e42f7b6b9aee_29).category = some k ∧
      k ∉ check_e42f7b6b9aee_29.named := other_level_iff check_e42f7b6b9aee_29 e
example : tests check_e42f7b6b9aee_29 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第七条（节选）　市、县（市、区）人民政府应当对在亚高山草甸保护、利用和管理等工作中做出显著成绩的单位和个人给予奖励。
层级履行核对
-/
def check_a749ce24d6e2_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在亚高山草甸保护、利用和管理等工作中做出显著成绩的单位和个人给予奖励"⟩
theorem rule_a749ce24d6e2_7 (e : Evidence) :
    review check_a749ce24d6e2_7 e = .differentLevel ↔
    (e check_a749ce24d6e2_7).area = .yes ∧ ∃ k, (e check_a749ce24d6e2_7).category = some k ∧
      k ∉ check_a749ce24d6e2_7.named := other_level_iff check_a749ce24d6e2_7 e
example : tests check_a749ce24d6e2_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第十三条（节选）　县（市、区）人民政府草原行政主管部门应当根据亚高山草甸载畜量，划定禁牧区、轮牧区、休牧区，科学设定禁牧、轮牧、休牧的范围、期限、畜种和放牧数量，防止超载过牧。
层级履行核对
-/
def check_a749ce24d6e2_13 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "草原行政主管部门"), false, .duty, "根据亚高山草甸载畜量，划定禁牧区、轮牧区、休牧区，科学设定禁牧、轮牧、休牧的范围、期限、畜种和放牧数量，防止超载过牧"⟩
theorem rule_a749ce24d6e2_13 (e : Evidence) :
    review check_a749ce24d6e2_13 e = .differentLevel ↔
    (e check_a749ce24d6e2_13).area = .yes ∧ ∃ k, (e check_a749ce24d6e2_13).category = some k ∧
      k ∉ check_a749ce24d6e2_13.named := other_level_iff check_a749ce24d6e2_13 e
example : tests check_a749ce24d6e2_13 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第十三条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当编制农村自建房屋设计通用图册，供建房人无偿选用。
层级履行核对
-/
def check_43854c23a3e5_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "住房和城乡建设主管部门"), false, .duty, "编制农村自建房屋设计通用图册，供建房人无偿选用"⟩
theorem rule_43854c23a3e5_13 (e : Evidence) :
    review check_43854c23a3e5_13 e = .differentLevel ↔
    (e check_43854c23a3e5_13).area = .yes ∧ ∃ k, (e check_43854c23a3e5_13).category = some k ∧
      k ∉ check_43854c23a3e5_13.named := other_level_iff check_43854c23a3e5_13 e
example : tests check_43854c23a3e5_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第十五条（节选）　市、县（市、区）人民政府水行政主管部门应当对本行政区域内的地热水取水工程登记造册，建立监督管理制度。
层级履行核对
-/
def check_dd9d1d476297_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "对本行政区域内的地热水取水工程登记造册，建立监督管理制度"⟩
theorem rule_dd9d1d476297_15 (e : Evidence) :
    review check_dd9d1d476297_15 e = .differentLevel ↔
    (e check_dd9d1d476297_15).area = .yes ∧ ∃ k, (e check_dd9d1d476297_15).category = some k ∧
      k ∉ check_dd9d1d476297_15.named := other_level_iff check_dd9d1d476297_15 e
example : tests check_dd9d1d476297_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第十八条（节选）　市、县（市、区）人民政府应当合理布局地热水资源产业，保持采补平衡，推动地热水资源集约开发和可持续利用。
层级履行核对
-/
def check_dd9d1d476297_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "合理布局地热水资源产业，保持采补平衡，推动地热水资源集约开发和可持续利用"⟩
theorem rule_dd9d1d476297_18 (e : Evidence) :
    review check_dd9d1d476297_18 e = .differentLevel ↔
    (e check_dd9d1d476297_18).area = .yes ∧ ∃ k, (e check_dd9d1d476297_18).category = some k ∧
      k ∉ check_dd9d1d476297_18.named := other_level_iff check_dd9d1d476297_18 e
example : tests check_dd9d1d476297_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第十九条（节选）　市、县（市、区）人民政府应当根据地热资源的地质条件和开发利用现状，组织有关部门划定地热水资源保护范围，制定和实施地热水资源保护措施。
层级履行核对
-/
def check_dd9d1d476297_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据地热资源的地质条件和开发利用现状，组织有关部门划定地热水资源保护范围，制定和实施地热水资源保护措施"⟩
theorem rule_dd9d1d476297_19 (e : Evidence) :
    review check_dd9d1d476297_19 e = .differentLevel ↔
    (e check_dd9d1d476297_19).area = .yes ∧ ∃ k, (e check_dd9d1d476297_19).category = some k ∧
      k ∉ check_dd9d1d476297_19.named := other_level_iff check_dd9d1d476297_19 e
example : tests check_dd9d1d476297_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第二十三条（节选）　市、县（市、区）人民政府水行政主管部门应当对计量设施和节能节水设施的安装使用情况进行监督、检查。
层级履行核对
-/
def check_dd9d1d476297_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "对计量设施和节能节水设施的安装使用情况进行监督、检查"⟩
theorem rule_dd9d1d476297_23 (e : Evidence) :
    review check_dd9d1d476297_23 e = .differentLevel ↔
    (e check_dd9d1d476297_23).area = .yes ∧ ∃ k, (e check_dd9d1d476297_23).category = some k ∧
      k ∉ check_dd9d1d476297_23.named := other_level_iff check_dd9d1d476297_23 e
example : tests check_dd9d1d476297_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第五条（节选）　市、县（市、区）人民政府负责本行政区域内的机动车停车管理工作，将停车管理纳入城市综合交通体系，建立停车管理协调机制，解决机动车停车工作中的重大问题。
层级职责核对
-/
def check_e15bc0ea569d_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的机动车停车管理工作，将停车管理纳入城市综合交通体系，建立停车管理协调机制，解决机动车停车工作中的重大问题"⟩
theorem rule_e15bc0ea569d_5 (e : Evidence) :
    review check_e15bc0ea569d_5 e = .differentLevel ↔
    (e check_e15bc0ea569d_5).area = .yes ∧ ∃ k, (e check_e15bc0ea569d_5).category = some k ∧
      k ∉ check_e15bc0ea569d_5.named := other_level_iff check_e15bc0ea569d_5 e
example : tests check_e15bc0ea569d_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建设智能停车信息系统，依法确定相关机构或企业对机动车公共停车场进行专业化管理。
层级履行核对
-/
def check_e15bc0ea569d_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设智能停车信息系统，依法确定相关机构或企业对机动车公共停车场进行专业化管理"⟩
theorem rule_e15bc0ea569d_16 (e : Evidence) :
    review check_e15bc0ea569d_16 e = .differentLevel ↔
    (e check_e15bc0ea569d_16).area = .yes ∧ ∃ k, (e check_e15bc0ea569d_16).category = some k ∧
      k ∉ check_e15bc0ea569d_16.named := other_level_iff check_e15bc0ea569d_16 e
example : tests check_e15bc0ea569d_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当将与长城精神和长城文化有关的长城博物馆、长城文物展览室、长城文化资料馆作为本市长城精神和文化传承教育实践基地，统筹开展宣传、展示、教育活动。
层级履行核对
-/
def check_b2f38f12b7e2_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将与长城精神和长城文化有关的长城博物馆、长城文物展览室、长城文化资料馆作为本市长城精神和文化传承教育实践基地，统筹开展宣传、展示、教育活动"⟩
theorem rule_b2f38f12b7e2_28 (e : Evidence) :
    review check_b2f38f12b7e2_28 e = .differentLevel ↔
    (e check_b2f38f12b7e2_28).area = .yes ∧ ∃ k, (e check_b2f38f12b7e2_28).category = some k ∧
      k ∉ check_b2f38f12b7e2_28.named := other_level_iff check_b2f38f12b7e2_28 e
example : tests check_b2f38f12b7e2_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
