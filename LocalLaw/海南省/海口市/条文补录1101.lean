import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第二十七条（节选）　市人大常委会应当运用现代信息技术，推动实现代表建议、批评和意见提出、交办、承办、督办、评价等环节数字化管理，提升办理工作质量和效率。
并列三项任务
-/
def check_d452c2f4128a_27 : Rule := ⟨"市人大常委会", "运用现代信息技术", "推动实现代表建议、批评和意见提出、交办、承办、督办、评价等环节数字化管理", ["提升办理工作质量和效率"]⟩
theorem rule_d452c2f4128a_27 (x : Record) :
    review check_d452c2f4128a_27 x = .missing ↔ gap check_d452c2f4128a_27 x :=
  missing_iff check_d452c2f4128a_27 x
example : tests check_d452c2f4128a_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第九条（节选）　市、区人民政府应当统筹安排建设用地指标，优先保障因传统村落保护发展规划实施的建设需要。
并列两项任务
-/
def check_4ad65a9a9418_9 : Rule := ⟨"市、区人民政府", "统筹安排建设用地指标", "优先保障因传统村落保护发展规划实施的建设需要", []⟩
theorem rule_4ad65a9a9418_9 (x : Record) :
    review check_4ad65a9a9418_9 x = .missing ↔ gap check_4ad65a9a9418_9 x :=
  missing_iff check_4ad65a9a9418_9 x
example : tests check_4ad65a9a9418_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第十四条（节选）　市、区人民政府应当采取措施，鼓励和引导金融资本和社会资本投入传统村落保护和发展。
并列两项任务
-/
def check_4ad65a9a9418_14 : Rule := ⟨"市、区人民政府", "采取措施", "鼓励和引导金融资本和社会资本投入传统村落保护和发展", []⟩
theorem rule_4ad65a9a9418_14 (x : Record) :
    review check_4ad65a9a9418_14 x = .missing ↔ gap check_4ad65a9a9418_14 x :=
  missing_iff check_4ad65a9a9418_14 x
example : tests check_4ad65a9a9418_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第十五条（节选）　市、区人民政府应当加快建设与传统村落整体风貌相协调的供水供电、通信、物流、消防、生活垃圾处理等基础设施，改造升级传统村落路网，修建乡村旅游公路，完善污水收集管网和处理设施，改善传统村落人居环境。
并列五项任务
-/
def check_4ad65a9a9418_15 : Rule := ⟨"市、区人民政府", "加快建设与传统村落整体风貌相协调的供水供电、通信、物流、消防、生活垃圾处理等基础设施", "改造升级传统村落路网", ["修建乡村旅游公路", "完善污水收集管网和处理设施", "改善传统村落人居环境"]⟩
theorem rule_4ad65a9a9418_15 (x : Record) :
    review check_4ad65a9a9418_15 x = .missing ↔ gap check_4ad65a9a9418_15 x :=
  missing_iff check_4ad65a9a9418_15 x
example : tests check_4ad65a9a9418_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第十八条（节选）　市、区人民政府及有关部门应当采取有效措施，鼓励、引导传统村落发展农业生态旅游、文化创意、民宿等产业。
并列两项任务
-/
def check_4ad65a9a9418_18 : Rule := ⟨"市、区人民政府及有关部门", "采取有效措施", "鼓励、引导传统村落发展农业生态旅游、文化创意、民宿等产业", []⟩
theorem rule_4ad65a9a9418_18 (x : Record) :
    review check_4ad65a9a9418_18 x = .missing ↔ gap check_4ad65a9a9418_18 x :=
  missing_iff check_4ad65a9a9418_18 x
example : tests check_4ad65a9a9418_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第十九条（节选）　市、区人民政府应当支持传统村落发展壮大集体经济，建立健全联农带农激励机制，促进传统村落产业振兴和村（居）民增收。
并列三项任务
-/
def check_4ad65a9a9418_19 : Rule := ⟨"市、区人民政府", "支持传统村落发展壮大集体经济", "建立健全联农带农激励机制", ["促进传统村落产业振兴和村（居）民增收"]⟩
theorem rule_4ad65a9a9418_19 (x : Record) :
    review check_4ad65a9a9418_19 x = .missing ↔ gap check_4ad65a9a9418_19 x :=
  missing_iff check_4ad65a9a9418_19 x
example : tests check_4ad65a9a9418_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第十五条（节选）　市、区人民政府应当建立农药、化肥包装废弃物和不可降解农膜等农业废弃物回收利用体系，推进秸秆等有机废弃物资源化利用。
并列两项任务
-/
def check_11d69a996a9d_15 : Rule := ⟨"市、区人民政府", "建立农药、化肥包装废弃物和不可降解农膜等农业废弃物回收利用体系", "推进秸秆等有机废弃物资源化利用", []⟩
theorem rule_11d69a996a9d_15 (x : Record) :
    review check_11d69a996a9d_15 x = .missing ↔ gap check_11d69a996a9d_15 x :=
  missing_iff check_11d69a996a9d_15 x
example : tests check_11d69a996a9d_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第十八条（节选）　镇人民政府应当推进村组道路、田间机耕道与农村公路的衔接，做好村组道路、田间机耕道维护和路肩铺装、绿化美化。
并列两项任务
-/
def check_11d69a996a9d_18 : Rule := ⟨"镇人民政府", "推进村组道路、田间机耕道与农村公路的衔接", "做好村组道路、田间机耕道维护和路肩铺装、绿化美化", []⟩
theorem rule_11d69a996a9d_18 (x : Record) :
    review check_11d69a996a9d_18 x = .missing ↔ gap check_11d69a996a9d_18 x :=
  missing_iff check_11d69a996a9d_18 x
example : tests check_11d69a996a9d_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第五十九条（节选）　市人大常委会应当建立立法专家顾问制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制。
并列两项任务
-/
def check_8857ef91bd5b_59 : Rule := ⟨"市人大常委会", "建立立法专家顾问制度和基层立法联系点制度", "健全立法工作与社会公众的沟通机制", []⟩
theorem rule_8857ef91bd5b_59 (x : Record) :
    review check_8857ef91bd5b_59 x = .missing ↔ gap check_8857ef91bd5b_59 x :=
  missing_iff check_8857ef91bd5b_59 x
example : tests check_8857ef91bd5b_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第二十四条（节选）　市、区人民政府应当制定相关的优惠扶持政策，调整优化历史文化街区业态布局，鼓励开展具有地方特色的生产经营活动，引导老字号向历史文化街区聚集，促进历史文化街区保护与文化、旅游业融合发展。
并列五项任务
-/
def check_606fdc3be4c2_24 : Rule := ⟨"市、区人民政府", "制定相关的优惠扶持政策", "调整优化历史文化街区业态布局", ["鼓励开展具有地方特色的生产经营活动", "引导老字号向历史文化街区聚集", "促进历史文化街区保护与文化、旅游业融合发展"]⟩
theorem rule_606fdc3be4c2_24 (x : Record) :
    review check_606fdc3be4c2_24 x = .missing ↔ gap check_606fdc3be4c2_24 x :=
  missing_iff check_606fdc3be4c2_24 x
example : tests check_606fdc3be4c2_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第四十七条（节选）　旅游和文化、教育行政主管部门应当鼓励和支持教育、研究机构培养专业人才，支持名、老艺人传徒授艺。
并列两项任务
-/
def check_606fdc3be4c2_47 : Rule := ⟨"旅游和文化、教育行政主管部门", "鼓励和支持教育、研究机构培养专业人才", "支持名、老艺人传徒授艺", []⟩
theorem rule_606fdc3be4c2_47 (x : Record) :
    review check_606fdc3be4c2_47 x = .missing ↔ gap check_606fdc3be4c2_47 x :=
  missing_iff check_606fdc3be4c2_47 x
example : tests check_606fdc3be4c2_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第九条（节选）　市、区人民政府应当加强对古树名木及古树后续资源保护管理的科学研究，推广应用科研成果，宣传普及保护知识，提高保护管理水平。
并列四项任务
-/
def check_d1ddec3364b8_9 : Rule := ⟨"市、区人民政府", "加强对古树名木及古树后续资源保护管理的科学研究", "推广应用科研成果", ["宣传普及保护知识", "提高保护管理水平"]⟩
theorem rule_d1ddec3364b8_9 (x : Record) :
    review check_d1ddec3364b8_9 x = .missing ↔ gap check_d1ddec3364b8_9 x :=
  missing_iff check_d1ddec3364b8_9 x
example : tests check_d1ddec3364b8_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第七条（节选）　市人民政府及有关部门应当采取积极措施，鼓励、推广使用环保型公交客运车辆和洁净能源。
并列两项任务
-/
def check_11d0d8697cc2_7 : Rule := ⟨"市人民政府及有关部门", "采取积极措施", "鼓励、推广使用环保型公交客运车辆和洁净能源", []⟩
theorem rule_11d0d8697cc2_7 (x : Record) :
    review check_11d0d8697cc2_7 x = .missing ↔ gap check_11d0d8697cc2_7 x :=
  missing_iff check_11d0d8697cc2_7 x
example : tests check_11d0d8697cc2_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第二十九条（节选）　市、区人民政府应当建立健全综合执法协调机制，组织协调解决综合执法工作中的重大事项。
并列两项任务
-/
def check_d98fb19957b8_29 : Rule := ⟨"市、区人民政府", "建立健全综合执法协调机制", "组织协调解决综合执法工作中的重大事项", []⟩
theorem rule_d98fb19957b8_29 (x : Record) :
    review check_d98fb19957b8_29 x = .missing ↔ gap check_d98fb19957b8_29 x :=
  missing_iff check_d98fb19957b8_29 x
example : tests check_d98fb19957b8_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第十九条（节选）　市、区园林绿化行政主管部门应当加强对在建绿化工程的监督检查，及时纠正违反设计的建设行为。
并列两项任务
-/
def check_3b0caa63b752_19 : Rule := ⟨"市、区园林绿化行政主管部门", "加强对在建绿化工程的监督检查", "及时纠正违反设计的建设行为", []⟩
theorem rule_3b0caa63b752_19 (x : Record) :
    review check_3b0caa63b752_19 x = .missing ↔ gap check_3b0caa63b752_19 x :=
  missing_iff check_3b0caa63b752_19 x
example : tests check_3b0caa63b752_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第四条（节选）　市、区人民政府应当建立权责一致、分工明确、系统集成、信息共享、紧密衔接、便民高效的行政审批、监管、执法协同联动工作机制，推动形成集约统一、治理有效的市政设施管理体系。
并列两项任务
-/
def check_49e1a0e23cd7_4 : Rule := ⟨"市、区人民政府", "建立权责一致、分工明确、系统集成、信息共享、紧密衔接、便民高效的行政审批、监管、执法协同联动工作机制", "推动形成集约统一、治理有效的市政设施管理体系", []⟩
theorem rule_49e1a0e23cd7_4 (x : Record) :
    review check_49e1a0e23cd7_4 x = .missing ↔ gap check_49e1a0e23cd7_4 x :=
  missing_iff check_49e1a0e23cd7_4 x
example : tests check_49e1a0e23cd7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第五条（节选）　市、区人民政府应当加强对房屋租赁管理工作的组织领导和协调，促进房屋租赁市场的健康发展。
并列两项任务
-/
def check_817aa7a2d896_5 : Rule := ⟨"市、区人民政府", "加强对房屋租赁管理工作的组织领导和协调", "促进房屋租赁市场的健康发展", []⟩
theorem rule_817aa7a2d896_5 (x : Record) :
    review check_817aa7a2d896_5 x = .missing ↔ gap check_817aa7a2d896_5 x :=
  missing_iff check_817aa7a2d896_5 x
example : tests check_817aa7a2d896_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第十一条（节选）　参与工程建设的施工单位、运输单位应当建立扬尘污染防治责任制，制定施工、运输扬尘污染防治具体实施方案，落实扬尘污染防治措施。
并列三项任务
-/
def check_11e05a88ce23_11 : Rule := ⟨"参与工程建设的施工单位、运输单位", "建立扬尘污染防治责任制", "制定施工、运输扬尘污染防治具体实施方案", ["落实扬尘污染防治措施"]⟩
theorem rule_11e05a88ce23_11 (x : Record) :
    review check_11e05a88ce23_11 x = .missing ↔ gap check_11e05a88ce23_11 x :=
  missing_iff check_11e05a88ce23_11 x
example : tests check_11e05a88ce23_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第四条（节选）　市、区人民政府应当加强对智慧城市建设工作的统一领导，建立健全组织协调机制，研究部署智慧城市建设中的重大事项，统筹解决重大问题。
并列四项任务
-/
def check_43fca26123dc_4 : Rule := ⟨"市、区人民政府", "加强对智慧城市建设工作的统一领导", "建立健全组织协调机制", ["研究部署智慧城市建设中的重大事项", "统筹解决重大问题"]⟩
theorem rule_43fca26123dc_4 (x : Record) :
    review check_43fca26123dc_4 x = .missing ↔ gap check_43fca26123dc_4 x :=
  missing_iff check_43fca26123dc_4 x
example : tests check_43fca26123dc_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第七条（节选）　市、区人民政府应当推动城市数字化转型，实行新型基础设施与数字孪生城市同步规划建设，发展数字孪生应用服务；
并列三项任务
-/
def check_43fca26123dc_7 : Rule := ⟨"市、区人民政府", "推动城市数字化转型", "实行新型基础设施与数字孪生城市同步规划建设", ["发展数字孪生应用服务"]⟩
theorem rule_43fca26123dc_7 (x : Record) :
    review check_43fca26123dc_7 x = .missing ↔ gap check_43fca26123dc_7 x :=
  missing_iff check_43fca26123dc_7 x
example : tests check_43fca26123dc_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第十六条（节选）　市、区人民政府应当推动公共信息资源社会化开发利用，鼓励和支持自然人、法人和非法人组织利用公共信息资源创新产品、技术和服务。
并列两项任务
-/
def check_43fca26123dc_16 : Rule := ⟨"市、区人民政府", "推动公共信息资源社会化开发利用", "鼓励和支持自然人、法人和非法人组织利用公共信息资源创新产品、技术和服务", []⟩
theorem rule_43fca26123dc_16 (x : Record) :
    review check_43fca26123dc_16 x = .missing ↔ gap check_43fca26123dc_16 x :=
  missing_iff check_43fca26123dc_16 x
example : tests check_43fca26123dc_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第二十一条（节选）　市、区人民政府及其有关部门应当推动数字技术研究、开发和应用，加强产品研发和创新成果转化，支持数字经济领域的企业创新发展，支持为数字产业领域企业提供投资融资、产权交易、跨境合作等服务的第三方机构发展。
并列四项任务
-/
def check_43fca26123dc_21 : Rule := ⟨"市、区人民政府及其有关部门", "推动数字技术研究、开发和应用", "加强产品研发和创新成果转化", ["支持数字经济领域的企业创新发展", "支持为数字产业领域企业提供投资融资、产权交易、跨境合作等服务的第三方机构发展"]⟩
theorem rule_43fca26123dc_21 (x : Record) :
    review check_43fca26123dc_21 x = .missing ↔ gap check_43fca26123dc_21 x :=
  missing_iff check_43fca26123dc_21 x
example : tests check_43fca26123dc_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第二十三条（节选）　市、区人民政府及其有关部门应当培育互联网平台企业，支持利用互联网平台推进数据资源集成共享和优化配置，促进平台经济健康发展。
并列三项任务
-/
def check_43fca26123dc_23 : Rule := ⟨"市、区人民政府及其有关部门", "培育互联网平台企业", "支持利用互联网平台推进数据资源集成共享和优化配置", ["促进平台经济健康发展"]⟩
theorem rule_43fca26123dc_23 (x : Record) :
    review check_43fca26123dc_23 x = .missing ↔ gap check_43fca26123dc_23 x :=
  missing_iff check_43fca26123dc_23 x
example : tests check_43fca26123dc_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第二十四条（节选）　市、区人民政府及其有关部门应当推动海口国家高新技术产业开发区、海口江东新区、海口复兴城互联网信息产业园等重点园区建设智慧园区，构建园区智慧管理运行、经济分析调度新模式，加快优势产业数字化转型，引导智慧经济产业集聚发展。
并列四项任务
-/
def check_43fca26123dc_24 : Rule := ⟨"市、区人民政府及其有关部门", "推动海口国家高新技术产业开发区、海口江东新区、海口复兴城互联网信息产业园等重点园区建设智慧园区", "构建园区智慧管理运行、经济分析调度新模式", ["加快优势产业数字化转型", "引导智慧经济产业集聚发展"]⟩
theorem rule_43fca26123dc_24 (x : Record) :
    review check_43fca26123dc_24 x = .missing ↔ gap check_43fca26123dc_24 x :=
  missing_iff check_43fca26123dc_24 x
example : tests check_43fca26123dc_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第二十八条（节选）　市、区人民政府及各级政务部门应当推进数字政府建设，优化互联网+政务服务，完善政务服务平台，扩大政务服务场景应用，推进政务服务全流程网上办理、掌上办理；
并列五项任务
-/
def check_43fca26123dc_28 : Rule := ⟨"市、区人民政府及各级政务部门", "推进数字政府建设", "优化互联网+政务服务", ["完善政务服务平台", "扩大政务服务场景应用", "推进政务服务全流程网上办理、掌上办理"]⟩
theorem rule_43fca26123dc_28 (x : Record) :
    review check_43fca26123dc_28 x = .missing ↔ gap check_43fca26123dc_28 x :=
  missing_iff check_43fca26123dc_28 x
example : tests check_43fca26123dc_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第三十条（节选）　市、区人民政府及其有关部门应当推动生态环境监测、环境信息分析、环境质量管理智能化发展，开展生态环境全要素管理，保护海洋、河流、森林等重要生态资源。
并列三项任务
-/
def check_43fca26123dc_30 : Rule := ⟨"市、区人民政府及其有关部门", "推动生态环境监测、环境信息分析、环境质量管理智能化发展", "开展生态环境全要素管理", ["保护海洋、河流、森林等重要生态资源"]⟩
theorem rule_43fca26123dc_30 (x : Record) :
    review check_43fca26123dc_30 x = .missing ↔ gap check_43fca26123dc_30 x :=
  missing_iff check_43fca26123dc_30 x
example : tests check_43fca26123dc_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第三十三条（节选）　市、区人民政府应当探索政府和企业资本合作的智慧城市建设运营模式，采取多种资金支持方式，创新投融资机制，引导社会资金参与智慧城市建设。
并列四项任务
-/
def check_43fca26123dc_33 : Rule := ⟨"市、区人民政府", "探索政府和企业资本合作的智慧城市建设运营模式", "采取多种资金支持方式", ["创新投融资机制", "引导社会资金参与智慧城市建设"]⟩
theorem rule_43fca26123dc_33 (x : Record) :
    review check_43fca26123dc_33 x = .missing ↔ gap check_43fca26123dc_33 x :=
  missing_iff check_43fca26123dc_33 x
example : tests check_43fca26123dc_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第三十五条（节选）　市、区人民政府及有关单位应当制定人才引进计划、完善激励措施、拓展招揽渠道，加强智慧城市建设及相关管理领军人才、高端人才引进及本地人才培养。
并列两项任务
-/
def check_43fca26123dc_35 : Rule := ⟨"市、区人民政府及有关单位", "制定人才引进计划、完善激励措施、拓展招揽渠道", "加强智慧城市建设及相关管理领军人才、高端人才引进及本地人才培养", []⟩
theorem rule_43fca26123dc_35 (x : Record) :
    review check_43fca26123dc_35 x = .missing ↔ gap check_43fca26123dc_35 x :=
  missing_iff check_43fca26123dc_35 x
example : tests check_43fca26123dc_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第三十七条（节选）　市、区人民政府应当建立网络安全管理制度和安全责任制度，完善网络安全应急管理体系，提高信息系统安全防御能力和网络安全突发事件处置能力。
并列三项任务
-/
def check_43fca26123dc_37 : Rule := ⟨"市、区人民政府", "建立网络安全管理制度和安全责任制度", "完善网络安全应急管理体系", ["提高信息系统安全防御能力和网络安全突发事件处置能力"]⟩
theorem rule_43fca26123dc_37 (x : Record) :
    review check_43fca26123dc_37 x = .missing ↔ gap check_43fca26123dc_37 x :=
  missing_iff check_43fca26123dc_37 x
example : tests check_43fca26123dc_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第三十八条（节选）　市大数据发展部门应当建立政务数据共享和安全保障体系，及时更新、维护市级平台公共数据目录和接口服务，保障政务数据接口授权码的可用性和安全性。
并列三项任务
-/
def check_43fca26123dc_38 : Rule := ⟨"市大数据发展部门", "建立政务数据共享和安全保障体系", "及时更新、维护市级平台公共数据目录和接口服务", ["保障政务数据接口授权码的可用性和安全性"]⟩
theorem rule_43fca26123dc_38 (x : Record) :
    review check_43fca26123dc_38 x = .missing ↔ gap check_43fca26123dc_38 x :=
  missing_iff check_43fca26123dc_38 x
example : tests check_43fca26123dc_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第四十条（节选）　市、区人民政府应当定期开展智慧城市建设评估，建立目标考核管理体系，推动智慧城市建设目标落实。
并列三项任务
-/
def check_43fca26123dc_40 : Rule := ⟨"市、区人民政府", "定期开展智慧城市建设评估", "建立目标考核管理体系", ["推动智慧城市建设目标落实"]⟩
theorem rule_43fca26123dc_40 (x : Record) :
    review check_43fca26123dc_40 x = .missing ↔ gap check_43fca26123dc_40 x :=
  missing_iff check_43fca26123dc_40 x
example : tests check_43fca26123dc_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第十三条（节选）　市、区人民政府应当采取措施，推进民办学校教师与公办学校教师之间的双向交流。
并列两项任务
-/
def check_039f9bb9df6c_13 : Rule := ⟨"市、区人民政府", "采取措施", "推进民办学校教师与公办学校教师之间的双向交流", []⟩
theorem rule_039f9bb9df6c_13 (x : Record) :
    review check_039f9bb9df6c_13 x = .missing ↔ gap check_039f9bb9df6c_13 x :=
  missing_iff check_039f9bb9df6c_13 x
example : tests check_039f9bb9df6c_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第六条（节选）　市、区、镇人民政府应当建立消防安全责任制，确定消防工作责任目标，落实消防安全责任。
并列三项任务
-/
def check_bb1b3e249e94_6 : Rule := ⟨"市、区、镇人民政府", "建立消防安全责任制", "确定消防工作责任目标", ["落实消防安全责任"]⟩
theorem rule_bb1b3e249e94_6 (x : Record) :
    review check_bb1b3e249e94_6 x = .missing ↔ gap check_bb1b3e249e94_6 x :=
  missing_iff check_bb1b3e249e94_6 x
example : tests check_bb1b3e249e94_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文节选
第五条（节选）　居（村）民委员会、物业服务企业应当加强对居民、村民、业主的宣传教育，引导移风易俗。
并列两项任务
-/
def check_5e25d388b7e0_5 : Rule := ⟨"居（村）民委员会、物业服务企业", "加强对居民、村民、业主的宣传教育", "引导移风易俗", []⟩
theorem rule_5e25d388b7e0_5 (x : Record) :
    review check_5e25d388b7e0_5 x = .missing ↔ gap check_5e25d388b7e0_5 x :=
  missing_iff check_5e25d388b7e0_5 x
example : tests check_5e25d388b7e0_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第十六条（节选）　市、区人民政府应当制定和实施健康教育与健康促进规划，加大财政投入，设立健康教育专业机构。
并列三项任务
-/
def check_6b5b02c7cf71_16 : Rule := ⟨"市、区人民政府", "制定和实施健康教育与健康促进规划", "加大财政投入", ["设立健康教育专业机构"]⟩
theorem rule_6b5b02c7cf71_16 (x : Record) :
    review check_6b5b02c7cf71_16 x = .missing ↔ gap check_6b5b02c7cf71_16 x :=
  missing_iff check_6b5b02c7cf71_16 x
example : tests check_6b5b02c7cf71_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第二十七条（节选）　市、区人民政府应当组织制定和实施城乡饮用水安全保障规划，健全水质卫生监管体系，加强城市供水管网的建设和更新，改善农村饮用水的卫生条件，保障城乡饮用水安全。
并列五项任务
-/
def check_6b5b02c7cf71_27 : Rule := ⟨"市、区人民政府", "组织制定和实施城乡饮用水安全保障规划", "健全水质卫生监管体系", ["加强城市供水管网的建设和更新", "改善农村饮用水的卫生条件", "保障城乡饮用水安全"]⟩
theorem rule_6b5b02c7cf71_27 (x : Record) :
    review check_6b5b02c7cf71_27 x = .missing ↔ gap check_6b5b02c7cf71_27 x :=
  missing_iff check_6b5b02c7cf71_27 x
example : tests check_6b5b02c7cf71_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第八条（节选）　物业管理、酒店、餐饮、再生资源等相关行业协会应当开展本行业生活垃圾分类的宣传、培训工作，引导、督促会员单位参与生活垃圾分类活动。
并列两项任务
-/
def check_3275fa3ccb9d_8 : Rule := ⟨"物业管理、酒店、餐饮、再生资源等相关行业协会", "开展本行业生活垃圾分类的宣传、培训工作", "引导、督促会员单位参与生活垃圾分类活动", []⟩
theorem rule_3275fa3ccb9d_8 (x : Record) :
    review check_3275fa3ccb9d_8 x = .missing ↔ gap check_3275fa3ccb9d_8 x :=
  missing_iff check_3275fa3ccb9d_8 x
example : tests check_3275fa3ccb9d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第十七条（节选）　环境卫生行政主管部门应当建立大件垃圾回收预约平台，提供便民回收服务。
并列两项任务
-/
def check_3275fa3ccb9d_17 : Rule := ⟨"环境卫生行政主管部门", "建立大件垃圾回收预约平台", "提供便民回收服务", []⟩
theorem rule_3275fa3ccb9d_17 (x : Record) :
    review check_3275fa3ccb9d_17 x = .missing ↔ gap check_3275fa3ccb9d_17 x :=
  missing_iff check_3275fa3ccb9d_17 x
example : tests check_3275fa3ccb9d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第三十条（节选）　市、区人民政府应当保护科普组织和科普工作者的合法权益，鼓励和扶持科普组织、科普工作者依法自主开展科普活动。
并列两项任务
-/
def check_beea3571e9a6_30 : Rule := ⟨"市、区人民政府", "保护科普组织和科普工作者的合法权益", "鼓励和扶持科普组织、科普工作者依法自主开展科普活动", []⟩
theorem rule_beea3571e9a6_30 (x : Record) :
    review check_beea3571e9a6_30 x = .missing ↔ gap check_beea3571e9a6_30 x :=
  missing_iff check_beea3571e9a6_30 x
example : tests check_beea3571e9a6_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第四条（节选）　市、区人民政府应当加强对科技创新工作的组织管理，统筹和引导科技创新发展规划布局、资源配置和政策制定，优化科技创新环境，推动解决科技创新的重大问题，防范化解科技领域重大风险。
并列五项任务
-/
def check_199af14e04bf_4 : Rule := ⟨"市、区人民政府", "加强对科技创新工作的组织管理", "统筹和引导科技创新发展规划布局、资源配置和政策制定", ["优化科技创新环境", "推动解决科技创新的重大问题", "防范化解科技领域重大风险"]⟩
theorem rule_199af14e04bf_4 (x : Record) :
    review check_199af14e04bf_4 x = .missing ↔ gap check_199af14e04bf_4 x :=
  missing_iff check_199af14e04bf_4 x
example : tests check_199af14e04bf_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第二十七条（节选）　市、区人民政府应当加强知识产权运营服务体系建设，建立知识产权交易评估评价、质押融资风险补偿等机制，支持知识产权运营服务机构发展，促进知识产权转移转化。
并列四项任务
-/
def check_199af14e04bf_27 : Rule := ⟨"市、区人民政府", "加强知识产权运营服务体系建设", "建立知识产权交易评估评价、质押融资风险补偿等机制", ["支持知识产权运营服务机构发展", "促进知识产权转移转化"]⟩
theorem rule_199af14e04bf_27 (x : Record) :
    review check_199af14e04bf_27 x = .missing ↔ gap check_199af14e04bf_27 x :=
  missing_iff check_199af14e04bf_27 x
example : tests check_199af14e04bf_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第二十九条（节选）　市、区科技行政主管部门应当加强科研诚信和科技伦理管理，强化科技创新活动全流程诚信管理和伦理审查，完善失信行为调查核实、公开公示和惩戒处理等制度。
并列三项任务
-/
def check_199af14e04bf_29 : Rule := ⟨"市、区科技行政主管部门", "加强科研诚信和科技伦理管理", "强化科技创新活动全流程诚信管理和伦理审查", ["完善失信行为调查核实、公开公示和惩戒处理等制度"]⟩
theorem rule_199af14e04bf_29 (x : Record) :
    review check_199af14e04bf_29 x = .missing ↔ gap check_199af14e04bf_29 x :=
  missing_iff check_199af14e04bf_29 x
example : tests check_199af14e04bf_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第七条（节选）　市、区人民政府应当统筹城乡规划和建设，采取有效措施解决居（村）民基于生活的合理住房需求。
并列两项任务
-/
def check_8ed4966f512e_7 : Rule := ⟨"市、区人民政府", "统筹城乡规划和建设", "采取有效措施解决居（村）民基于生活的合理住房需求", []⟩
theorem rule_8ed4966f512e_7 (x : Record) :
    review check_8ed4966f512e_7 x = .missing ↔ gap check_8ed4966f512e_7 x :=
  missing_iff check_8ed4966f512e_7 x
example : tests check_8ed4966f512e_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第二十条（节选）　市、区人民政府应当制定基础性保障和产业融合发展支持措施，引导、促进非物质文化遗产代表性项目转化为文化产品和文化服务，推动文化产业高质量发展。
并列三项任务
-/
def check_52658ddc8f99_20 : Rule := ⟨"市、区人民政府", "制定基础性保障和产业融合发展支持措施", "引导、促进非物质文化遗产代表性项目转化为文化产品和文化服务", ["推动文化产业高质量发展"]⟩
theorem rule_52658ddc8f99_20 (x : Record) :
    review check_52658ddc8f99_20 x = .missing ↔ gap check_52658ddc8f99_20 x :=
  missing_iff check_52658ddc8f99_20 x
example : tests check_52658ddc8f99_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第二十二条（节选）　市、区林业行政主管部门应当组织对龙塘饮用水水源保护区、准保护区及周边区域林业、花卉苗木种植等进行监督管理，加强龙塘饮用水水源保护区、准保护区及周边区域水源涵养林、生态公益林、自然植被、湿地的建设、保护和管理。
并列两项任务
-/
def check_c3860c10e9f3_22 : Rule := ⟨"市、区林业行政主管部门", "组织对龙塘饮用水水源保护区、准保护区及周边区域林业、花卉苗木种植等进行监督管理", "加强龙塘饮用水水源保护区、准保护区及周边区域水源涵养林、生态公益林、自然植被、湿地的建设、保护和管理", []⟩
theorem rule_c3860c10e9f3_22 (x : Record) :
    review check_c3860c10e9f3_22 x = .missing ↔ gap check_c3860c10e9f3_22 x :=
  missing_iff check_c3860c10e9f3_22 x
example : tests check_c3860c10e9f3_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
