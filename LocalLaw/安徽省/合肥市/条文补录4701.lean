import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第十八条（节选）　市、县（市）区人民政府应当确定具体部门和人员，为有关投资者或者企业提供全程代理、代办服务。
层级履行核对
-/
def check_ff2f8f34ec24_18 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "确定具体部门和人员，为有关投资者或者企业提供全程代理、代办服务"⟩
theorem rule_ff2f8f34ec24_18 (e : Evidence) :
    review check_ff2f8f34ec24_18 e = .differentLevel ↔
    (e check_ff2f8f34ec24_18).area = .yes ∧ ∃ k, (e check_ff2f8f34ec24_18).category = some k ∧
      k ∉ check_ff2f8f34ec24_18.named := other_level_iff check_ff2f8f34ec24_18 e
example : tests check_ff2f8f34ec24_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第十九条（节选）　市、县（市）区人民政府应当做好交通、水利、能源、通信、环保等基础设施的规划和建设，建设配套的公共服务设施，为投资者和企业的生产和生活提供保障。
层级履行核对
-/
def check_ff2f8f34ec24_19 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "做好交通、水利、能源、通信、环保等基础设施的规划和建设，建设配套的公共服务设施，为投资者和企业的生产和生活提供保障"⟩
theorem rule_ff2f8f34ec24_19 (e : Evidence) :
    review check_ff2f8f34ec24_19 e = .differentLevel ↔
    (e check_ff2f8f34ec24_19).area = .yes ∧ ∃ k, (e check_ff2f8f34ec24_19).category = some k ∧
      k ∉ check_ff2f8f34ec24_19.named := other_level_iff check_ff2f8f34ec24_19 e
example : tests check_ff2f8f34ec24_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第二十一条（节选）　市、县（市）区人民政府应当通过公开招标，确定为政府投资项目提供服务的中介机构。
层级履行核对
-/
def check_ff2f8f34ec24_21 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "通过公开招标，确定为政府投资项目提供服务的中介机构"⟩
theorem rule_ff2f8f34ec24_21 (e : Evidence) :
    review check_ff2f8f34ec24_21 e = .differentLevel ↔
    (e check_ff2f8f34ec24_21).area = .yes ∧ ∃ k, (e check_ff2f8f34ec24_21).category = some k ∧
      k ∉ check_ff2f8f34ec24_21.named := other_level_iff check_ff2f8f34ec24_21 e
example : tests check_ff2f8f34ec24_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第二十五条（节选）　市、县（市）区人民政府应当对行政审批项目实行目录管理并及时公布。
层级履行核对
-/
def check_ff2f8f34ec24_25 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对行政审批项目实行目录管理并及时公布"⟩
theorem rule_ff2f8f34ec24_25 (e : Evidence) :
    review check_ff2f8f34ec24_25 e = .differentLevel ↔
    (e check_ff2f8f34ec24_25).area = .yes ∧ ∃ k, (e check_ff2f8f34ec24_25).category = some k ∧
      k ∉ check_ff2f8f34ec24_25.named := other_level_iff check_ff2f8f34ec24_25 e
example : tests check_ff2f8f34ec24_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第五条（节选）　市、县（市）区人民政府应当加强与长三角区域相关城市优化营商环境工作的交流合作，推动市场规则衔接和政务服务协作，促进政务服务标准统一、资质互认、区域通办，推动建立统一的市场服务体系，协同建设长三角国际一流营商环境。
层级履行核对
-/
def check_b99e924cb398_5 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强与长三角区域相关城市优化营商环境工作的交流合作，推动市场规则衔接和政务服务协作，促进政务服务标准统一、资质互认、区域通办，推动建立统一的市场服务体系，协同建设长三角国际一流营商环境"⟩
theorem rule_b99e924cb398_5 (e : Evidence) :
    review check_b99e924cb398_5 e = .differentLevel ↔
    (e check_b99e924cb398_5).area = .yes ∧ ∃ k, (e check_b99e924cb398_5).category = some k ∧
      k ∉ check_b99e924cb398_5.named := other_level_iff check_b99e924cb398_5 e
example : tests check_b99e924cb398_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第三十七条（节选）　市、县（市）区人民政府及其有关部门应当畅通企业诉求反映渠道，对企业反映的问题和诉求跟踪督办、限时办结、闭环办理。
层级履行核对
-/
def check_b99e924cb398_37 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "畅通企业诉求反映渠道，对企业反映的问题和诉求跟踪督办、限时办结、闭环办理"⟩
theorem rule_b99e924cb398_37 (e : Evidence) :
    review check_b99e924cb398_37 e = .differentLevel ↔
    (e check_b99e924cb398_37).area = .yes ∧ ∃ k, (e check_b99e924cb398_37).category = some k ∧
      k ∉ check_b99e924cb398_37.named := other_level_iff check_b99e924cb398_37 e
example : tests check_b99e924cb398_37 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第四十七条（节选）　市、县（市）区人民政府有关部门应当实行行政执法公示制度，及时向社会公开有关行政执法信息。
层级履行核对
-/
def check_b99e924cb398_47 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), false, .duty, "实行行政执法公示制度，及时向社会公开有关行政执法信息"⟩
theorem rule_b99e924cb398_47 (e : Evidence) :
    review check_b99e924cb398_47 e = .differentLevel ↔
    (e check_b99e924cb398_47).area = .yes ∧ ∃ k, (e check_b99e924cb398_47).category = some k ∧
      k ∉ check_b99e924cb398_47.named := other_level_iff check_b99e924cb398_47 e
example : tests check_b99e924cb398_47 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第四十九条（节选）　市、县（市）区人民政府有关部门应当依托市公共信用信息共享服务平台，按照国家有关规定建立本行业、本领域信用分级分类监督管理制度，对社会信用主体实行信用分级分类差异化监督管理。
层级履行核对
-/
def check_b99e924cb398_49 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), false, .duty, "依托市公共信用信息共享服务平台，按照国家有关规定建立本行业、本领域信用分级分类监督管理制度，对社会信用主体实行信用分级分类差异化监督管理"⟩
theorem rule_b99e924cb398_49 (e : Evidence) :
    review check_b99e924cb398_49 e = .differentLevel ↔
    (e check_b99e924cb398_49).area = .yes ∧ ∃ k, (e check_b99e924cb398_49).category = some k ∧
      k ∉ check_b99e924cb398_49.named := other_level_iff check_b99e924cb398_49 e
example : tests check_b99e924cb398_49 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第五条（节选）　市、县（市）区人民政府应当制定噪声污染防治计划或者实施方案，明确任务目标，细化工作措施。
层级履行核对
-/
def check_c18dfeedc321_5 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定噪声污染防治计划或者实施方案，明确任务目标，细化工作措施"⟩
theorem rule_c18dfeedc321_5 (e : Evidence) :
    review check_c18dfeedc321_5 e = .differentLevel ↔
    (e check_c18dfeedc321_5).area = .yes ∧ ∃ k, (e check_c18dfeedc321_5).category = some k ∧
      k ∉ check_c18dfeedc321_5.named := other_level_iff check_c18dfeedc321_5 e
example : tests check_c18dfeedc321_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第七条（节选）　市、县（市）人民政府应当根据国家声环境质量标准、国土空间规划以及用地现状，划定、及时调整本行政区域内各类声环境质量标准的适用区域。
层级履行核对
-/
def check_c18dfeedc321_7 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "根据国家声环境质量标准、国土空间规划以及用地现状，划定、及时调整本行政区域内各类声环境质量标准的适用区域"⟩
theorem rule_c18dfeedc321_7 (e : Evidence) :
    review check_c18dfeedc321_7 e = .differentLevel ↔
    (e check_c18dfeedc321_7).area = .yes ∧ ∃ k, (e check_c18dfeedc321_7).category = some k ∧
      k ∉ check_c18dfeedc321_7.named := other_level_iff check_c18dfeedc321_7 e
example : tests check_c18dfeedc321_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第八条（节选）　市、县（市）人民政府应当确立水资源开发利用控制红线、用水效率控制红线和水功能区限制纳污红线。
层级履行核对
-/
def check_26073ceee461_8 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "确立水资源开发利用控制红线、用水效率控制红线和水功能区限制纳污红线"⟩
theorem rule_26073ceee461_8 (e : Evidence) :
    review check_26073ceee461_8 e = .differentLevel ↔
    (e check_26073ceee461_8).area = .yes ∧ ∃ k, (e check_26073ceee461_8).category = some k ∧
      k ∉ check_26073ceee461_8.named := other_level_iff check_26073ceee461_8 e
example : tests check_26073ceee461_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第二十三条（节选）　市、县（市）区人民政府应当结合城市更新，加强城市水网互联互通，维护河湖水系生态功能。
层级履行核对
-/
def check_efbf6f3cbffc_23 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合城市更新，加强城市水网互联互通，维护河湖水系生态功能"⟩
theorem rule_efbf6f3cbffc_23 (e : Evidence) :
    review check_efbf6f3cbffc_23 e = .differentLevel ↔
    (e check_efbf6f3cbffc_23).area = .yes ∧ ∃ k, (e check_efbf6f3cbffc_23).category = some k ∧
      k ∉ check_efbf6f3cbffc_23.named := other_level_iff check_efbf6f3cbffc_23 e
example : tests check_efbf6f3cbffc_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第二十七条（节选）　市、县（市）区人民政府应当结合城市更新，统筹商业、文旅、生态等资源，合理开发利用滨水空间，提升城市功能品质。
层级履行核对
-/
def check_efbf6f3cbffc_27 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合城市更新，统筹商业、文旅、生态等资源，合理开发利用滨水空间，提升城市功能品质"⟩
theorem rule_efbf6f3cbffc_27 (e : Evidence) :
    review check_efbf6f3cbffc_27 e = .differentLevel ↔
    (e check_efbf6f3cbffc_27).area = .yes ∧ ∃ k, (e check_efbf6f3cbffc_27).category = some k ∧
      k ∉ check_efbf6f3cbffc_27.named := other_level_iff check_efbf6f3cbffc_27 e
example : tests check_efbf6f3cbffc_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第三十条（节选）　市、县（市）区人民政府应当根据城市更新项目地块具体情况，依法采用招标、拍卖、挂牌、协议出让以及划拨等方式供应土地。
层级履行核对
-/
def check_efbf6f3cbffc_30 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据城市更新项目地块具体情况，依法采用招标、拍卖、挂牌、协议出让以及划拨等方式供应土地"⟩
theorem rule_efbf6f3cbffc_30 (e : Evidence) :
    review check_efbf6f3cbffc_30 e = .differentLevel ↔
    (e check_efbf6f3cbffc_30).area = .yes ∧ ∃ k, (e check_efbf6f3cbffc_30).category = some k ∧
      k ∉ check_efbf6f3cbffc_30.named := other_level_iff check_efbf6f3cbffc_30 e
example : tests check_efbf6f3cbffc_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第四十二条（节选）　市、县（市）区人民政府应当划定禁止吸烟的场所，并设有统一、醒目的标识。
层级履行核对
-/
def check_c30e87c6a164_42 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "划定禁止吸烟的场所，并设有统一、醒目的标识"⟩
theorem rule_c30e87c6a164_42 (e : Evidence) :
    review check_c30e87c6a164_42 e = .differentLevel ↔
    (e check_c30e87c6a164_42).area = .yes ∧ ∃ k, (e check_c30e87c6a164_42).category = some k ∧
      k ∉ check_c30e87c6a164_42.named := other_level_iff check_c30e87c6a164_42 e
example : tests check_c30e87c6a164_42 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第十一条（节选）　市人民政府应当确定城市轨道交通建设需要消纳工程渣土的场地。
层级履行核对
-/
def check_e1d4b77b5a38_11 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "确定城市轨道交通建设需要消纳工程渣土的场地"⟩
theorem rule_e1d4b77b5a38_11 (e : Evidence) :
    review check_e1d4b77b5a38_11 e = .differentLevel ↔
    (e check_e1d4b77b5a38_11).area = .yes ∧ ∃ k, (e check_e1d4b77b5a38_11).category = some k ∧
      k ∉ check_e1d4b77b5a38_11.named := other_level_iff check_e1d4b77b5a38_11 e
example : tests check_e1d4b77b5a38_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第五条（节选）　市、县（市）区人民政府应当加强领导，将文明行为促进工作纳入国民经济和社会发展规划，依法提供公共财政保障；
层级履行核对
-/
def check_78a127bf9176_5 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强领导，将文明行为促进工作纳入国民经济和社会发展规划，依法提供公共财政保障"⟩
theorem rule_78a127bf9176_5 (e : Evidence) :
    review check_78a127bf9176_5 e = .differentLevel ↔
    (e check_78a127bf9176_5).area = .yes ∧ ∃ k, (e check_78a127bf9176_5).category = some k ∧
      k ∉ check_78a127bf9176_5.named := other_level_iff check_78a127bf9176_5 e
example : tests check_78a127bf9176_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第八条（节选）　市人民政府可以根据大气环境质量状况，对高排放机动车、拖拉机和变型拖拉机、低速汽车采取限制通行、禁止通行措施，划定禁止使用高排放非道路移动机械的区域。
层级权限核对
-/
def check_9fa3009e1518_8 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据大气环境质量状况，对高排放机动车、拖拉机和变型拖拉机、低速汽车采取限制通行、禁止通行措施，划定禁止使用高排放非道路移动机械的区域"⟩
theorem rule_9fa3009e1518_8 (e : Evidence) :
    review check_9fa3009e1518_8 e = .differentLevel ↔
    (e check_9fa3009e1518_8).area = .yes ∧ ∃ k, (e check_9fa3009e1518_8).category = some k ∧
      k ∉ check_9fa3009e1518_8.named := other_level_iff check_9fa3009e1518_8 e
example : tests check_9fa3009e1518_8 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第十一条（节选）　市、县（市）区人民政府应当结合本地区水资源的实际情况，按照优先开发利用地表水、合理开发地下水、鼓励污水处理再利用的原则，积极组织开发、利用水资源。
层级履行核对
-/
def check_c6737056e579_11 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合本地区水资源的实际情况，按照优先开发利用地表水、合理开发地下水、鼓励污水处理再利用的原则，积极组织开发、利用水资源"⟩
theorem rule_c6737056e579_11 (e : Evidence) :
    review check_c6737056e579_11 e = .differentLevel ↔
    (e check_c6737056e579_11).area = .yes ∧ ∃ k, (e check_c6737056e579_11).category = some k ∧
      k ∉ check_c6737056e579_11.named := other_level_iff check_c6737056e579_11 e
example : tests check_c6737056e579_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第二十条（节选）　市、县（市）区人民政府应当建立应急献血队伍，在需要应急用血或者血源不足时，组织、动员应急献血人员献血。
层级履行核对
-/
def check_4563cd8632d4_20 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立应急献血队伍，在需要应急用血或者血源不足时，组织、动员应急献血人员献血"⟩
theorem rule_4563cd8632d4_20 (e : Evidence) :
    review check_4563cd8632d4_20 e = .differentLevel ↔
    (e check_4563cd8632d4_20).area = .yes ∧ ∃ k, (e check_4563cd8632d4_20).category = some k ∧
      k ∉ check_4563cd8632d4_20.named := other_level_iff check_4563cd8632d4_20 e
example : tests check_4563cd8632d4_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第三十七条（节选）　市、县（市）区人民政府应当鼓励并积极组织有关单位参加国际、国内知识产权保护合作交流活动。
层级履行核对
-/
def check_f5d3abf38a96_37 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "鼓励并积极组织有关单位参加国际、国内知识产权保护合作交流活动"⟩
theorem rule_f5d3abf38a96_37 (e : Evidence) :
    review check_f5d3abf38a96_37 e = .differentLevel ↔
    (e check_f5d3abf38a96_37).area = .yes ∧ ∃ k, (e check_f5d3abf38a96_37).category = some k ∧
      k ∉ check_f5d3abf38a96_37.named := other_level_iff check_f5d3abf38a96_37 e
example : tests check_f5d3abf38a96_37 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第二十二条（节选）　市、县（市）区人民政府应当建设科技成果转化示范基地和园区。
层级履行核对
-/
def check_9f4cb42d018c_22 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设科技成果转化示范基地和园区"⟩
theorem rule_9f4cb42d018c_22 (e : Evidence) :
    review check_9f4cb42d018c_22 e = .differentLevel ↔
    (e check_9f4cb42d018c_22).area = .yes ∧ ∃ k, (e check_9f4cb42d018c_22).category = some k ∧
      k ∉ check_9f4cb42d018c_22.named := other_level_iff check_9f4cb42d018c_22 e
example : tests check_9f4cb42d018c_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第二十三条（节选）　市、县（市）区人民政府应当围绕本市重点产业，建立各类科技型中小企业、高新技术企业、高成长企业、领军企业等企业创新主体的全过程培育链条。
层级履行核对
-/
def check_9f4cb42d018c_23 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "围绕本市重点产业，建立各类科技型中小企业、高新技术企业、高成长企业、领军企业等企业创新主体的全过程培育链条"⟩
theorem rule_9f4cb42d018c_23 (e : Evidence) :
    review check_9f4cb42d018c_23 e = .differentLevel ↔
    (e check_9f4cb42d018c_23).area = .yes ∧ ∃ k, (e check_9f4cb42d018c_23).category = some k ∧
      k ∉ check_9f4cb42d018c_23.named := other_level_iff check_9f4cb42d018c_23 e
example : tests check_9f4cb42d018c_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第四十三条（节选）　市、县（市）区人民政府应当建立科技创新激励制度，依法设置科技创新奖项，对在科学研究、科学普及、科技服务、科技管理等活动中取得重大成果或者作出突出贡献的单位和个人给予激励。
层级履行核对
-/
def check_9f4cb42d018c_43 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立科技创新激励制度，依法设置科技创新奖项，对在科学研究、科学普及、科技服务、科技管理等活动中取得重大成果或者作出突出贡献的单位和个人给予激励"⟩
theorem rule_9f4cb42d018c_43 (e : Evidence) :
    review check_9f4cb42d018c_43 e = .differentLevel ↔
    (e check_9f4cb42d018c_43).area = .yes ∧ ∃ k, (e check_9f4cb42d018c_43).category = some k ∧
      k ∉ check_9f4cb42d018c_43.named := other_level_iff check_9f4cb42d018c_43 e
example : tests check_9f4cb42d018c_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第二十五条（节选）　市、县（市）区人民政府应当对已建成的重大建设工程、可能发生严重次生灾害的建设工程和学校、幼儿园、医院、养老机构、大型商场、大型文体活动场馆、高层建筑、交通枢纽等人员密集场所进行震害预测，建立健全震害预测数据库和震害评估系统。
层级履行核对
-/
def check_4c977261ece8_25 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对已建成的重大建设工程、可能发生严重次生灾害的建设工程和学校、幼儿园、医院、养老机构、大型商场、大型文体活动场馆、高层建筑、交通枢纽等人员密集场所进行震害预测，建立健全震害预测数据库和震害评估系统"⟩
theorem rule_4c977261ece8_25 (e : Evidence) :
    review check_4c977261ece8_25 e = .differentLevel ↔
    (e check_4c977261ece8_25).area = .yes ∧ ∃ k, (e check_4c977261ece8_25).category = some k ∧
      k ∉ check_4c977261ece8_25.named := other_level_iff check_4c977261ece8_25 e
example : tests check_4c977261ece8_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第九条（节选）　市、县（区）人民政府应当坚持量入为出、收支平衡，先有预算，后有支出，严格按预算支出的原则，细化预算和提前编制预算。
层级履行核对
-/
def check_b0a200cd1d0b_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "坚持量入为出、收支平衡，先有预算，后有支出，严格按预算支出的原则，细化预算和提前编制预算"⟩
theorem rule_b0a200cd1d0b_9 (e : Evidence) :
    review check_b0a200cd1d0b_9 e = .differentLevel ↔
    (e check_b0a200cd1d0b_9).area = .yes ∧ ∃ k, (e check_b0a200cd1d0b_9).category = some k ∧
      k ∉ check_b0a200cd1d0b_9.named := other_level_iff check_b0a200cd1d0b_9 e
example : tests check_b0a200cd1d0b_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
