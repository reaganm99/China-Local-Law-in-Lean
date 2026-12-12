import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第二十三条（节选）　游客、徒步健身者和净月潭风景区内常驻单位工作人员、居民等应当遵守净月潭风景区管理规定，
规定要求核对
-/
def check_af72032b615f_23 : Rule := ⟨.provisions, "游客、徒步健身者和净月潭风景区内常驻单位工作人员、居民等", "遵守", "净月潭风景区管理规定", []⟩
theorem rule_af72032b615f_23 (e : Evidence) :
    review check_af72032b615f_23 e = .unmet ↔ gap check_af72032b615f_23 e :=
  gap_iff check_af72032b615f_23 e
example : tests check_af72032b615f_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第二十七条（节选）　市专利管理部门依法调解和处理专利纠纷，查处假冒他人专利和冒充专利等违法行为时，应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_d78400280e99_27 : Rule := ⟨.principles, "市专利管理部门依法调解和处理专利纠纷，查处假冒他人专利和冒充专利等违法行为时，", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_d78400280e99_27 (e : Evidence) :
    review check_d78400280e99_27 e = .unmet ↔ gap check_d78400280e99_27 e :=
  gap_iff check_d78400280e99_27 e
example : tests check_d78400280e99_27 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第三条（节选）　促进人才发展应当坚持党管人才、服务发展大局、突出市场导向、体现分类施策、扩大人才开放的原则，
并列原则核对
-/
def check_fd0676113048_3 : Rule := ⟨.principles, "促进人才发展", "坚持", "党管人才", ["服务发展大局", "突出市场导向", "体现分类施策", "扩大人才开放"]⟩
theorem rule_fd0676113048_3 (e : Evidence) :
    review check_fd0676113048_3 e = .unmet ↔ gap check_fd0676113048_3 e :=
  gap_iff check_fd0676113048_3 e
example : tests check_fd0676113048_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第十三条（节选）　伊通河城区段河道水质在正常情况下应当符合所在功能区水质标准。
标准规范核对
-/
def check_e9fe6c53d35b_13 : Rule := ⟨.technical, "伊通河城区段河道水质在正常情况下", "符合", "所在功能区水质标准", []⟩
theorem rule_e9fe6c53d35b_13 (e : Evidence) :
    review check_e9fe6c53d35b_13 e = .unmet ↔ gap check_e9fe6c53d35b_13 e :=
  gap_iff check_e9fe6c53d35b_13 e
example : tests check_e9fe6c53d35b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第三条（节选）　供水应当坚持安全卫生、节约用水、统筹兼顾、优先保障生活用水的原则。
并列原则核对
-/
def check_7b8391d0e3f8_3 : Rule := ⟨.principles, "供水", "坚持", "安全卫生", ["节约用水", "统筹兼顾", "优先保障生活用水"]⟩
theorem rule_7b8391d0e3f8_3 (e : Evidence) :
    review check_7b8391d0e3f8_3 e = .unmet ↔ gap check_7b8391d0e3f8_3 e :=
  gap_iff check_7b8391d0e3f8_3 e
example : tests check_7b8391d0e3f8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第十五条（节选）　新建二次供水贮水箱（池）、加压设施等应当符合国家、省相关规定。
规定要求核对
-/
def check_7b8391d0e3f8_15 : Rule := ⟨.provisions, "新建二次供水贮水箱（池）、加压设施等", "符合", "国家、省相关规定", []⟩
theorem rule_7b8391d0e3f8_15 (e : Evidence) :
    review check_7b8391d0e3f8_15 e = .unmet ↔ gap check_7b8391d0e3f8_15 e :=
  gap_iff check_7b8391d0e3f8_15 e
example : tests check_7b8391d0e3f8_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第十一条（节选）　社会力量捐资建设公共体育设施应当符合依法批准的公共体育设施建设专项规划，
规划方案核对
-/
def check_a12901c45cbf_11 : Rule := ⟨.planning, "社会力量捐资建设公共体育设施", "符合", "依法批准的公共体育设施建设专项规划", []⟩
theorem rule_a12901c45cbf_11 (e : Evidence) :
    review check_a12901c45cbf_11 e = .unmet ↔ gap check_a12901c45cbf_11 e :=
  gap_iff check_a12901c45cbf_11 e
example : tests check_a12901c45cbf_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
原文节选
第十二条（节选）　视频监控图像回放、保存时间应当符合国家和省有关规定。
规定要求核对
-/
def check_9f34d4ba9c4c_12 : Rule := ⟨.provisions, "视频监控图像回放、保存时间", "符合", "国家和省有关规定", []⟩
theorem rule_9f34d4ba9c4c_12 (e : Evidence) :
    review check_9f34d4ba9c4c_12 e = .unmet ↔ gap check_9f34d4ba9c4c_12 e :=
  gap_iff check_9f34d4ba9c4c_12 e
example : tests check_9f34d4ba9c4c_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第十条（节选）　新建、改建、扩建公园，应当符合市公园建设与保护专项规划，
规划方案核对
-/
def check_5dd8178d2b35_10 : Rule := ⟨.planning, "新建、改建、扩建公园，", "符合", "市公园建设与保护专项规划", []⟩
theorem rule_5dd8178d2b35_10 (e : Evidence) :
    review check_5dd8178d2b35_10 e = .unmet ↔ gap check_5dd8178d2b35_10 e :=
  gap_iff check_5dd8178d2b35_10 e
example : tests check_5dd8178d2b35_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第二十条（节选）　公园内的文化、游乐及配套的服务设施应当符合公园建设与保护专项规划，
规划方案核对
-/
def check_5dd8178d2b35_20 : Rule := ⟨.planning, "公园内的文化、游乐及配套的服务设施", "符合", "公园建设与保护专项规划", []⟩
theorem rule_5dd8178d2b35_20 (e : Evidence) :
    review check_5dd8178d2b35_20 e = .unmet ↔ gap check_5dd8178d2b35_20 e :=
  gap_iff check_5dd8178d2b35_20 e
example : tests check_5dd8178d2b35_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第十三条（节选）　销售农业机械的单位和个人，应当执行价格管理规定，
规定要求核对
-/
def check_9a302beea501_13 : Rule := ⟨.provisions, "销售农业机械的单位和个人，", "执行", "价格管理规定", []⟩
theorem rule_9a302beea501_13 (e : Evidence) :
    review check_9a302beea501_13 e = .unmet ↔ gap check_9a302beea501_13 e :=
  gap_iff check_9a302beea501_13 e
example : tests check_9a302beea501_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第二十三条（节选）　农业机械拥有者为他人提供农业机械作业服务，其作业质量必须符合作业标准；
标准规范核对
-/
def check_9a302beea501_23 : Rule := ⟨.technical, "农业机械拥有者为他人提供农业机械作业服务，其作业质量", "符合", "作业标准", []⟩
theorem rule_9a302beea501_23 (e : Evidence) :
    review check_9a302beea501_23 e = .unmet ↔ gap check_9a302beea501_23 e :=
  gap_iff check_9a302beea501_23 e
example : tests check_9a302beea501_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第三十九条（节选）　农业机械的安全性能、技术状态，应当符合国家和省规定的技术标准，
标准规范核对
-/
def check_9a302beea501_39 : Rule := ⟨.technical, "农业机械的安全性能、技术状态，", "符合", "国家和省规定的技术标准", []⟩
theorem rule_9a302beea501_39 (e : Evidence) :
    review check_9a302beea501_39 e = .unmet ↔ gap check_9a302beea501_39 e :=
  gap_iff check_9a302beea501_39 e
example : tests check_9a302beea501_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第十条（节选）　农村供水规划应当符合国土空间总体规划，
规划方案核对
-/
def check_6c3174938729_10 : Rule := ⟨.planning, "农村供水规划", "符合", "国土空间总体规划", []⟩
theorem rule_6c3174938729_10 (e : Evidence) :
    review check_6c3174938729_10 e = .unmet ↔ gap check_6c3174938729_10 e :=
  gap_iff check_6c3174938729_10 e
example : tests check_6c3174938729_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第十二条（节选）　农村供水工程的勘察、设计、施工、监理应当符合国家和省有关规定，
规定要求核对
-/
def check_6c3174938729_12 : Rule := ⟨.provisions, "农村供水工程的勘察、设计、施工、监理", "符合", "国家和省有关规定", []⟩
theorem rule_6c3174938729_12 (e : Evidence) :
    review check_6c3174938729_12 e = .unmet ↔ gap check_6c3174938729_12 e :=
  gap_iff check_6c3174938729_12 e
example : tests check_6c3174938729_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第十四条（节选）　农村环境治理基础设施建设应当符合国家和省有关标准和技术规范。
标准规范核对
-/
def check_b66879de6dcf_14 : Rule := ⟨.technical, "农村环境治理基础设施建设", "符合", "国家和省有关标准和技术规范", []⟩
theorem rule_b66879de6dcf_14 (e : Evidence) :
    review check_b66879de6dcf_14 e = .unmet ↔ gap check_b66879de6dcf_14 e :=
  gap_iff check_b66879de6dcf_14 e
example : tests check_b66879de6dcf_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第三十四条（节选）　新建、改建、扩建的农村污水集中处理设施，应当符合国家和省有关规定，
规定要求核对
-/
def check_b66879de6dcf_34 : Rule := ⟨.provisions, "新建、改建、扩建的农村污水集中处理设施，", "符合", "国家和省有关规定", []⟩
theorem rule_b66879de6dcf_34 (e : Evidence) :
    review check_b66879de6dcf_34 e = .unmet ↔ gap check_b66879de6dcf_34 e :=
  gap_iff check_b66879de6dcf_34 e
example : tests check_b66879de6dcf_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文节选
第十七条（节选）　产生、收集、贮存、运输、利用、处置危险废物的单位应当遵守安全操作规范，
标准规范核对
-/
def check_2f418fe841d4_17 : Rule := ⟨.technical, "产生、收集、贮存、运输、利用、处置危险废物的单位", "遵守", "安全操作规范", []⟩
theorem rule_2f418fe841d4_17 (e : Evidence) :
    review check_2f418fe841d4_17 e = .unmet ↔ gap check_2f418fe841d4_17 e :=
  gap_iff check_2f418fe841d4_17 e
example : tests check_2f418fe841d4_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、分类管理、严格保护、合理利用、共治共享、传承发展的原则。
并列原则核对
-/
def check_f7ea3c4dc2b8_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["分类管理", "严格保护", "合理利用", "共治共享", "传承发展"]⟩
theorem rule_f7ea3c4dc2b8_3 (e : Evidence) :
    review check_f7ea3c4dc2b8_3 e = .unmet ↔ gap check_f7ea3c4dc2b8_3 e :=
  gap_iff check_f7ea3c4dc2b8_3 e
example : tests check_f7ea3c4dc2b8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第二十八条（节选）　在历史文化名城、历史文化名镇、历史文化名村保护范围内从事建设活动，应当符合保护规划的要求，
规划方案核对
-/
def check_f7ea3c4dc2b8_28 : Rule := ⟨.planning, "在历史文化名城、历史文化名镇、历史文化名村保护范围内从事建设活动，", "符合", "保护规划的要求", []⟩
theorem rule_f7ea3c4dc2b8_28 (e : Evidence) :
    review check_f7ea3c4dc2b8_28 e = .unmet ↔ gap check_f7ea3c4dc2b8_28 e :=
  gap_iff check_f7ea3c4dc2b8_28 e
example : tests check_f7ea3c4dc2b8_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第三十一条（节选）　在历史文化名镇、历史文化名村、传统村落、历史文化街区建设控制地带内进行新建、改建、扩建活动，应当符合保护规划确定的建设控制要求。
规定要求核对
-/
def check_f7ea3c4dc2b8_31 : Rule := ⟨.provisions, "在历史文化名镇、历史文化名村、传统村落、历史文化街区建设控制地带内进行新建、改建、扩建活动，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_f7ea3c4dc2b8_31 (e : Evidence) :
    review check_f7ea3c4dc2b8_31 e = .unmet ↔ gap check_f7ea3c4dc2b8_31 e :=
  gap_iff check_f7ea3c4dc2b8_31 e
example : tests check_f7ea3c4dc2b8_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第三条（节选）　房屋征收与补偿应当遵循决策民主、程序正当、补偿公平、结果公开的原则。
并列原则核对
-/
def check_71d2fef7b361_3 : Rule := ⟨.principles, "房屋征收与补偿", "遵循", "决策民主", ["程序正当", "补偿公平", "结果公开"]⟩
theorem rule_71d2fef7b361_3 (e : Evidence) :
    review check_71d2fef7b361_3 e = .unmet ↔ gap check_71d2fef7b361_3 e :=
  gap_iff check_71d2fef7b361_3 e
example : tests check_71d2fef7b361_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第二十一条（节选）　地名标志的材质、规格、形式，应当符合国家相关标准，
标准规范核对
-/
def check_9a81fb0719e0_21 : Rule := ⟨.technical, "地名标志的材质、规格、形式，", "符合", "国家相关标准", []⟩
theorem rule_9a81fb0719e0_21 (e : Evidence) :
    review check_9a81fb0719e0_21 e = .unmet ↔ gap check_9a81fb0719e0_21 e :=
  gap_iff check_9a81fb0719e0_21 e
example : tests check_9a81fb0719e0_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第二十六条（节选）　地名档案管理应当遵守国家的保密规定。
规定要求核对
-/
def check_9a81fb0719e0_26 : Rule := ⟨.provisions, "地名档案管理", "遵守", "国家的保密规定", []⟩
theorem rule_9a81fb0719e0_26 (e : Evidence) :
    review check_9a81fb0719e0_26 e = .unmet ↔ gap check_9a81fb0719e0_26 e :=
  gap_iff check_9a81fb0719e0_26 e
example : tests check_9a81fb0719e0_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第十八条（节选）　修建性详细规划应当符合控制性详细规划。
规划方案核对
-/
def check_5152916e18a2_18 : Rule := ⟨.planning, "修建性详细规划", "符合", "控制性详细规划", []⟩
theorem rule_5152916e18a2_18 (e : Evidence) :
    review check_5152916e18a2_18 e = .unmet ↔ gap check_5152916e18a2_18 e :=
  gap_iff check_5152916e18a2_18 e
example : tests check_5152916e18a2_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第四十四条（节选）　新建、扩建、改建的建筑物之间，新建、扩建、改建的建筑物与原有建筑物之间的建筑间距，应当符合有关法律、法规的规定和国家标准、技术规范。
标准规范核对
-/
def check_5152916e18a2_44 : Rule := ⟨.technical, "新建、扩建、改建的建筑物之间，新建、扩建、改建的建筑物与原有建筑物之间的建筑间距，", "符合", "有关法律、法规的规定和国家标准、技术规范", []⟩
theorem rule_5152916e18a2_44 (e : Evidence) :
    review check_5152916e18a2_44 e = .unmet ↔ gap check_5152916e18a2_44 e :=
  gap_iff check_5152916e18a2_44 e
example : tests check_5152916e18a2_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第四十五条（节选）　沿用地界线布置的建筑物、构筑物退让地界的距离应当符合有关法律、法规的规定和国家标准、技术规范。
标准规范核对
-/
def check_5152916e18a2_45 : Rule := ⟨.technical, "沿用地界线布置的建筑物、构筑物退让地界的距离", "符合", "有关法律、法规的规定和国家标准、技术规范", []⟩
theorem rule_5152916e18a2_45 (e : Evidence) :
    review check_5152916e18a2_45 e = .unmet ↔ gap check_5152916e18a2_45 e :=
  gap_iff check_5152916e18a2_45 e
example : tests check_5152916e18a2_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第三条（节选）　城市供热应当遵循统一规划、分级负责、保障安全、节能环保的原则，
并列原则核对
-/
def check_50454684dd2d_3 : Rule := ⟨.principles, "城市供热", "遵循", "统一规划", ["分级负责", "保障安全", "节能环保"]⟩
theorem rule_50454684dd2d_3 (e : Evidence) :
    review check_50454684dd2d_3 e = .unmet ↔ gap check_50454684dd2d_3 e :=
  gap_iff check_50454684dd2d_3 e
example : tests check_50454684dd2d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第十六条（节选）　申请线路经营许可应当符合交通运输主管部门规定的线路运营方案要求，
规定要求核对
-/
def check_73c706626289_16 : Rule := ⟨.provisions, "申请线路经营许可", "符合", "交通运输主管部门规定的线路运营方案要求", []⟩
theorem rule_73c706626289_16 (e : Evidence) :
    review check_73c706626289_16 e = .unmet ↔ gap check_73c706626289_16 e :=
  gap_iff check_73c706626289_16 e
example : tests check_73c706626289_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第十七条（节选）　出租汽车停车场（站）的设置，应当符合城市规划和行业规范要求，
规定要求核对
-/
def check_8fad988accee_17 : Rule := ⟨.provisions, "出租汽车停车场（站）的设置，", "符合", "城市规划和行业规范要求", []⟩
theorem rule_8fad988accee_17 (e : Evidence) :
    review check_8fad988accee_17 e = .unmet ↔ gap check_8fad988accee_17 e :=
  gap_iff check_8fad988accee_17 e
example : tests check_8fad988accee_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第三条（节选）　城建档案管理工作应当遵循统一领导、规范标准、分级管理、分工负责、依法利用的原则，
并列原则核对
-/
def check_36271675561a_3 : Rule := ⟨.principles, "城建档案管理工作", "遵循", "统一领导", ["规范标准", "分级管理", "分工负责", "依法利用"]⟩
theorem rule_36271675561a_3 (e : Evidence) :
    review check_36271675561a_3 e = .unmet ↔ gap check_36271675561a_3 e :=
  gap_iff check_36271675561a_3 e
example : tests check_36271675561a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第十一条（节选）　声像档案应当符合国家、省有关规定和标准、规范要求。
规定要求核对
-/
def check_36271675561a_11 : Rule := ⟨.provisions, "声像档案", "符合", "国家、省有关规定和标准、规范要求", []⟩
theorem rule_36271675561a_11 (e : Evidence) :
    review check_36271675561a_11 e = .unmet ↔ gap check_36271675561a_11 e :=
  gap_iff check_36271675561a_11 e
example : tests check_36271675561a_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第十八条（节选）　房屋安全鉴定机构的鉴定程序、方法和鉴定报告应当符合国家、行业、地方相关标准和规范。
规定要求核对
-/
def check_f9676546c285_18 : Rule := ⟨.provisions, "房屋安全鉴定机构的鉴定程序、方法和鉴定报告", "符合", "国家、行业、地方相关标准和规范", []⟩
theorem rule_f9676546c285_18 (e : Evidence) :
    review check_f9676546c285_18 e = .unmet ↔ gap check_f9676546c285_18 e :=
  gap_iff check_f9676546c285_18 e
example : tests check_f9676546c285_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第二十三条（节选）　临时设摊区域内的经营者应当遵守相关管理规定。
规定要求核对
-/
def check_19bd959a2791_23 : Rule := ⟨.provisions, "临时设摊区域内的经营者", "遵守", "相关管理规定", []⟩
theorem rule_19bd959a2791_23 (e : Evidence) :
    review check_19bd959a2791_23 e = .unmet ↔ gap check_19bd959a2791_23 e :=
  gap_iff check_19bd959a2791_23 e
example : tests check_19bd959a2791_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第三十六条（节选）　城市环境卫生，应当符合国家和本市的环境卫生质量标准。
标准规范核对
-/
def check_19bd959a2791_36 : Rule := ⟨.technical, "城市环境卫生，", "符合", "国家和本市的环境卫生质量标准", []⟩
theorem rule_19bd959a2791_36 (e : Evidence) :
    review check_19bd959a2791_36 e = .unmet ↔ gap check_19bd959a2791_36 e :=
  gap_iff check_19bd959a2791_36 e
example : tests check_19bd959a2791_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第二十九条（节选）　各类城市地下管线的走向、位置、埋深应当符合相关技术规范。
标准规范核对
-/
def check_232aed0c9b24_29 : Rule := ⟨.technical, "各类城市地下管线的走向、位置、埋深", "符合", "相关技术规范", []⟩
theorem rule_232aed0c9b24_29 (e : Evidence) :
    review check_232aed0c9b24_29 e = .unmet ↔ gap check_232aed0c9b24_29 e :=
  gap_iff check_232aed0c9b24_29 e
example : tests check_232aed0c9b24_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第四十条（节选）　城市照明的规划、设计、建设和维修养护应当符合国家节能和环保的规定、规范，
规定要求核对
-/
def check_232aed0c9b24_40 : Rule := ⟨.provisions, "城市照明的规划、设计、建设和维修养护", "符合", "国家节能和环保的规定、规范", []⟩
theorem rule_232aed0c9b24_40 (e : Evidence) :
    review check_232aed0c9b24_40 e = .unmet ↔ gap check_232aed0c9b24_40 e :=
  gap_iff check_232aed0c9b24_40 e
example : tests check_232aed0c9b24_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第九条（节选）　散装水泥和预拌混凝土、预拌砂浆生产、经营、运输、使用单位和个人，应当执行国家和省有关计量规定。
规定要求核对
-/
def check_5123af847c24_9 : Rule := ⟨.provisions, "散装水泥和预拌混凝土、预拌砂浆生产、经营、运输、使用单位和个人，", "执行", "国家和省有关计量规定", []⟩
theorem rule_5123af847c24_9 (e : Evidence) :
    review check_5123af847c24_9 e = .unmet ↔ gap check_5123af847c24_9 e :=
  gap_iff check_5123af847c24_9 e
example : tests check_5123af847c24_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第十一条（节选）　新建、改建、扩建水泥和预拌混凝土、预拌砂浆生产项目，应当符合散装水泥和预拌混凝土、预拌砂浆发展规划。
规划方案核对
-/
def check_5123af847c24_11 : Rule := ⟨.planning, "新建、改建、扩建水泥和预拌混凝土、预拌砂浆生产项目，", "符合", "散装水泥和预拌混凝土、预拌砂浆发展规划", []⟩
theorem rule_5123af847c24_11 (e : Evidence) :
    review check_5123af847c24_11 e = .unmet ↔ gap check_5123af847c24_11 e :=
  gap_iff check_5123af847c24_11 e
example : tests check_5123af847c24_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第十二条（节选）　植树造林应当遵守造林技术规程，
标准规范核对
-/
def check_08b28a7c83e7_12 : Rule := ⟨.technical, "植树造林", "遵守", "造林技术规程", []⟩
theorem rule_08b28a7c83e7_12 (e : Evidence) :
    review check_08b28a7c83e7_12 e = .unmet ↔ gap check_08b28a7c83e7_12 e :=
  gap_iff check_08b28a7c83e7_12 e
example : tests check_08b28a7c83e7_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第二十五条（节选）　安装的雷电防护装置应当符合国家有关防雷标准和使用要求。
规定要求核对
-/
def check_496f77c7568f_25 : Rule := ⟨.provisions, "安装的雷电防护装置", "符合", "国家有关防雷标准和使用要求", []⟩
theorem rule_496f77c7568f_25 (e : Evidence) :
    review check_496f77c7568f_25 e = .unmet ↔ gap check_496f77c7568f_25 e :=
  gap_iff check_496f77c7568f_25 e
example : tests check_496f77c7568f_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第三十二条（节选）　水务、农业农村、规划和自然资源、林业和园林等部门根据防灾减灾需要设置气象监测设施的，应当符合相关技术标准，
标准规范核对
-/
def check_496f77c7568f_32 : Rule := ⟨.technical, "水务、农业农村、规划和自然资源、林业和园林等部门根据防灾减灾需要设置气象监测设施的，", "符合", "相关技术标准", []⟩
theorem rule_496f77c7568f_32 (e : Evidence) :
    review check_496f77c7568f_32 e = .unmet ↔ gap check_496f77c7568f_32 e :=
  gap_iff check_496f77c7568f_32 e
example : tests check_496f77c7568f_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第八条（节选）　修建取水工程，必须遵守国家规定的基本建设程序和其他有关规定。
规定要求核对
-/
def check_16ca5008cc00_8 : Rule := ⟨.provisions, "修建取水工程，", "遵守", "国家规定的基本建设程序和其他有关规定", []⟩
theorem rule_16ca5008cc00_8 (e : Evidence) :
    review check_16ca5008cc00_8 e = .unmet ↔ gap check_16ca5008cc00_8 e :=
  gap_iff check_16ca5008cc00_8 e
example : tests check_16ca5008cc00_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第十二条（节选）　建设项目的初步设计、施工图设计文件应当符合海绵城市专项规划、规划条件和相关技术标准。
标准规范核对
-/
def check_8538a111b5d9_12 : Rule := ⟨.technical, "建设项目的初步设计、施工图设计文件", "符合", "海绵城市专项规划、规划条件和相关技术标准", []⟩
theorem rule_8538a111b5d9_12 (e : Evidence) :
    review check_8538a111b5d9_12 e = .unmet ↔ gap check_8538a111b5d9_12 e :=
  gap_iff check_8538a111b5d9_12 e
example : tests check_8538a111b5d9_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第三条（节选）　燃气工作应当遵循统筹规划、分级负责、属地管理、保障安全、确保供应、规范服务、节能高效的原则。
并列原则核对
-/
def check_efdbfeede6b7_3 : Rule := ⟨.principles, "燃气工作", "遵循", "统筹规划", ["分级负责", "属地管理", "保障安全", "确保供应", "规范服务", "节能高效"]⟩
theorem rule_efdbfeede6b7_3 (e : Evidence) :
    review check_efdbfeede6b7_3 e = .unmet ↔ gap check_efdbfeede6b7_3 e :=
  gap_iff check_efdbfeede6b7_3 e
example : tests check_efdbfeede6b7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第十四条（节选）　新建、扩建、改建燃气设施建设工程，应当符合国家规范和行业技术标准要求。
规定要求核对
-/
def check_efdbfeede6b7_14 : Rule := ⟨.provisions, "新建、扩建、改建燃气设施建设工程，", "符合", "国家规范和行业技术标准要求", []⟩
theorem rule_efdbfeede6b7_14 (e : Evidence) :
    review check_efdbfeede6b7_14 e = .unmet ↔ gap check_efdbfeede6b7_14 e :=
  gap_iff check_efdbfeede6b7_14 e
example : tests check_efdbfeede6b7_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第十八条（节选）　管道燃气特许经营应当遵循公开、公平、公正和公共利益优先的原则。
并列原则核对
-/
def check_efdbfeede6b7_18 : Rule := ⟨.principles, "管道燃气特许经营", "遵循", "公开", ["公平", "公正和公共利益优先"]⟩
theorem rule_efdbfeede6b7_18 (e : Evidence) :
    review check_efdbfeede6b7_18 e = .unmet ↔ gap check_efdbfeede6b7_18 e :=
  gap_iff check_efdbfeede6b7_18 e
example : tests check_efdbfeede6b7_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第四十二条（节选）　燃气燃烧器具安装、维修，应当符合国家有关标准。
标准规范核对
-/
def check_efdbfeede6b7_42 : Rule := ⟨.technical, "燃气燃烧器具安装、维修，", "符合", "国家有关标准", []⟩
theorem rule_efdbfeede6b7_42 (e : Evidence) :
    review check_efdbfeede6b7_42 e = .unmet ↔ gap check_efdbfeede6b7_42 e :=
  gap_iff check_efdbfeede6b7_42 e
example : tests check_efdbfeede6b7_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第五十四条（节选）　建设、勘察、设计、施工和监理单位及其他与燃气设施建设工程安全生产有关的单位，应当遵守安全生产法律、法规的规定，
规定要求核对
-/
def check_efdbfeede6b7_54 : Rule := ⟨.provisions, "建设、勘察、设计、施工和监理单位及其他与燃气设施建设工程安全生产有关的单位，", "遵守", "安全生产法律、法规的规定", []⟩
theorem rule_efdbfeede6b7_54 (e : Evidence) :
    review check_efdbfeede6b7_54 e = .unmet ↔ gap check_efdbfeede6b7_54 e :=
  gap_iff check_efdbfeede6b7_54 e
example : tests check_efdbfeede6b7_54 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第十六条（节选）　生活垃圾分类设施的建设应当符合国家、省、市有关标准、技术规范。
标准规范核对
-/
def check_37a5d2476fb6_16 : Rule := ⟨.technical, "生活垃圾分类设施的建设", "符合", "国家、省、市有关标准、技术规范", []⟩
theorem rule_37a5d2476fb6_16 (e : Evidence) :
    review check_37a5d2476fb6_16 e = .unmet ↔ gap check_37a5d2476fb6_16 e :=
  gap_iff check_37a5d2476fb6_16 e
example : tests check_37a5d2476fb6_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第五条（节选）　电梯生产、经营、使用管理单位应当遵守有关法律、法规、安全技术规范及相关标准的规定，
规定要求核对
-/
def check_e17ad2032e30_5 : Rule := ⟨.provisions, "电梯生产、经营、使用管理单位", "遵守", "有关法律、法规、安全技术规范及相关标准的规定", []⟩
theorem rule_e17ad2032e30_5 (e : Evidence) :
    review check_e17ad2032e30_5 e = .unmet ↔ gap check_e17ad2032e30_5 e :=
  gap_iff check_e17ad2032e30_5 e
example : tests check_e17ad2032e30_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第二十六条（节选）　既有住宅加装电梯应当遵循业主自愿、充分协商、依法合规、保障安全的原则。
并列原则核对
-/
def check_e17ad2032e30_26 : Rule := ⟨.principles, "既有住宅加装电梯", "遵循", "业主自愿", ["充分协商", "依法合规", "保障安全"]⟩
theorem rule_e17ad2032e30_26 (e : Evidence) :
    review check_e17ad2032e30_26 e = .unmet ↔ gap check_e17ad2032e30_26 e :=
  gap_iff check_e17ad2032e30_26 e
example : tests check_e17ad2032e30_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第三条（节选）　知识产权保护与促进工作应当遵循激励创造、有效运用、依法保护、科学管理、优化服务的原则。
并列原则核对
-/
def check_1aab154be14b_3 : Rule := ⟨.principles, "知识产权保护与促进工作", "遵循", "激励创造", ["有效运用", "依法保护", "科学管理", "优化服务"]⟩
theorem rule_1aab154be14b_3 (e : Evidence) :
    review check_1aab154be14b_3 e = .unmet ↔ gap check_1aab154be14b_3 e :=
  gap_iff check_1aab154be14b_3 e
example : tests check_1aab154be14b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第四条（节选）　社会公众急救应当坚持生命第一、科学合理、量力而行、依法施救的原则。
并列原则核对
-/
def check_ce4d30c74586_4 : Rule := ⟨.principles, "社会公众急救", "坚持", "生命第一", ["科学合理", "量力而行", "依法施救"]⟩
theorem rule_ce4d30c74586_4 (e : Evidence) :
    review check_ce4d30c74586_4 e = .unmet ↔ gap check_ce4d30c74586_4 e :=
  gap_iff check_ce4d30c74586_4 e
example : tests check_ce4d30c74586_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第三十条（节选）　精神障碍的诊断、治疗，应当遵循维护患者合法权益、尊重患者人格尊严的原则，
并列原则核对
-/
def check_8107e6000256_30 : Rule := ⟨.principles, "精神障碍的诊断、治疗，", "遵循", "维护患者合法权益", ["尊重患者人格尊严"]⟩
theorem rule_8107e6000256_30 (e : Evidence) :
    review check_8107e6000256_30 e = .unmet ↔ gap check_8107e6000256_30 e :=
  gap_iff check_8107e6000256_30 e
example : tests check_8107e6000256_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第四十一条（节选）　新建、改建和扩建道路、公共交通设施、建筑物、居民区等，应当符合国家无障碍设施工程建设标准。
标准规范核对
-/
def check_9463d9cc8fa7_41 : Rule := ⟨.technical, "新建、改建和扩建道路、公共交通设施、建筑物、居民区等，", "符合", "国家无障碍设施工程建设标准", []⟩
theorem rule_9463d9cc8fa7_41 (e : Evidence) :
    review check_9463d9cc8fa7_41 e = .unmet ↔ gap check_9463d9cc8fa7_41 e :=
  gap_iff check_9463d9cc8fa7_41 e
example : tests check_9463d9cc8fa7_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第四条（节选）　节约用水工作应当遵循统一规划、综合利用、提高效率的原则，
并列原则核对
-/
def check_3cc866b87cd9_4 : Rule := ⟨.principles, "节约用水工作", "遵循", "统一规划", ["综合利用", "提高效率"]⟩
theorem rule_3cc866b87cd9_4 (e : Evidence) :
    review check_3cc866b87cd9_4 e = .unmet ↔ gap check_3cc866b87cd9_4 e :=
  gap_iff check_3cc866b87cd9_4 e
example : tests check_3cc866b87cd9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第三条（节选）　节能工作应当遵循依法管理、政策调控、市场导向、普及教育、降耗增效的原则。
并列原则核对
-/
def check_a3affde58831_3 : Rule := ⟨.principles, "节能工作", "遵循", "依法管理", ["政策调控", "市场导向", "普及教育", "降耗增效"]⟩
theorem rule_a3affde58831_3 (e : Evidence) :
    review check_a3affde58831_3 e = .unmet ↔ gap check_a3affde58831_3 e :=
  gap_iff check_a3affde58831_3 e
example : tests check_a3affde58831_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第三条（节选）　轨道交通应当遵循政府主导、统筹规划、优先发展、多元投资、安全便捷、规范运营的原则。
并列原则核对
-/
def check_2ed894ca30c5_3 : Rule := ⟨.principles, "轨道交通", "遵循", "政府主导", ["统筹规划", "优先发展", "多元投资", "安全便捷", "规范运营"]⟩
theorem rule_2ed894ca30c5_3 (e : Evidence) :
    review check_2ed894ca30c5_3 e = .unmet ↔ gap check_2ed894ca30c5_3 e :=
  gap_iff check_2ed894ca30c5_3 e
example : tests check_2ed894ca30c5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第十六条（节选）　轨道交通建设应当遵守国家基本建设项目管理规定，
规定要求核对
-/
def check_2ed894ca30c5_16 : Rule := ⟨.provisions, "轨道交通建设", "遵守", "国家基本建设项目管理规定", []⟩
theorem rule_2ed894ca30c5_16 (e : Evidence) :
    review check_2ed894ca30c5_16 e = .unmet ↔ gap check_2ed894ca30c5_16 e :=
  gap_iff check_2ed894ca30c5_16 e
example : tests check_2ed894ca30c5_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第七条（节选）　邮政设施的设置应当符合国家标准，
标准规范核对
-/
def check_ecc38452e79c_7 : Rule := ⟨.technical, "邮政设施的设置", "符合", "国家标准", []⟩
theorem rule_ecc38452e79c_7 (e : Evidence) :
    review check_ecc38452e79c_7 e = .unmet ↔ gap check_ecc38452e79c_7 e :=
  gap_iff check_ecc38452e79c_7 e
example : tests check_ecc38452e79c_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第三十条（节选）　野生动物及其制品作为药品经营和利用的，还应当遵守有关药品管理的法律法规。
规定要求核对
-/
def check_0c94c44f86b9_30 : Rule := ⟨.provisions, "野生动物及其制品作为药品经营和利用的，还", "遵守", "有关药品管理的法律法规", []⟩
theorem rule_0c94c44f86b9_30 (e : Evidence) :
    review check_0c94c44f86b9_30 e = .unmet ↔ gap check_0c94c44f86b9_30 e :=
  gap_iff check_0c94c44f86b9_30 e
example : tests check_0c94c44f86b9_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第二十条（节选）　政府采购应当遵循公开、公平、公正和诚信的原则，
并列原则核对
-/
def check_977e3322a93b_20 : Rule := ⟨.principles, "政府采购", "遵循", "公开", ["公平", "公正和诚信"]⟩
theorem rule_977e3322a93b_20 (e : Evidence) :
    review check_977e3322a93b_20 e = .unmet ↔ gap check_977e3322a93b_20 e :=
  gap_iff check_977e3322a93b_20 e
example : tests check_977e3322a93b_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第四条（节选）　饮用水水源保护应当遵循统一规划、保护优先、综合防治、保障安全的原则。
并列原则核对
-/
def check_5c11ad1a5271_4 : Rule := ⟨.principles, "饮用水水源保护", "遵循", "统一规划", ["保护优先", "综合防治", "保障安全"]⟩
theorem rule_5c11ad1a5271_4 (e : Evidence) :
    review check_5c11ad1a5271_4 e = .unmet ↔ gap check_5c11ad1a5271_4 e :=
  gap_iff check_5c11ad1a5271_4 e
example : tests check_5c11ad1a5271_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第十一条（节选）　汽开区管委会应当遵循公开、公平、公正的原则，
并列原则核对
-/
def check_9a4f77c01dfc_11 : Rule := ⟨.principles, "汽开区管委会", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_9a4f77c01dfc_11 (e : Evidence) :
    review check_9a4f77c01dfc_11 e = .unmet ↔ gap check_9a4f77c01dfc_11 e :=
  gap_iff check_9a4f77c01dfc_11 e
example : tests check_9a4f77c01dfc_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第十六条（节选）　高新区内行政性、事业性收费的项目、范围、标准和手续，应当符合法律、法规规定，
规定要求核对
-/
def check_4604e8b75234_16 : Rule := ⟨.provisions, "高新区内行政性、事业性收费的项目、范围、标准和手续，", "符合", "法律、法规规定", []⟩
theorem rule_4604e8b75234_16 (e : Evidence) :
    review check_4604e8b75234_16 e = .unmet ↔ gap check_4604e8b75234_16 e :=
  gap_iff check_4604e8b75234_16 e
example : tests check_4604e8b75234_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第四十八条（节选）　高新区的信息化建设应当符合本市总体规划，
规划方案核对
-/
def check_4604e8b75234_48 : Rule := ⟨.planning, "高新区的信息化建设", "符合", "本市总体规划", []⟩
theorem rule_4604e8b75234_48 (e : Evidence) :
    review check_4604e8b75234_48 e = .unmet ↔ gap check_4604e8b75234_48 e :=
  gap_iff check_4604e8b75234_48 e
example : tests check_4604e8b75234_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
