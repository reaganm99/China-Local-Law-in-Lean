import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第十三条（节选）　主席团第一次会议由市人民代表大会常务委员会主任召集。
明列经办方与办理记录
-/
def check_04048ecbfdd0_13 : Rule :=
  ⟨"主席团第一次会议", "市人民代表大会常务委员会主任", .listed, "召集"⟩
theorem rule_04048ecbfdd0_13 (e : Evidence) :
    recorded check_04048ecbfdd0_13 e = true ↔ e.inScope check_04048ecbfdd0_13.context = true ∧
      e.sameMatter = true ∧ required check_04048ecbfdd0_13 e :=
  recorded_iff check_04048ecbfdd0_13 e
example : tests check_04048ecbfdd0_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第十八条（节选）　市人民代表大会举行会议的时候，市人民代表大会代表应当按时出席，因病或者其他特殊原因不能出席的，会前必须向市人民代表大会常务委员会提出书面请假报告，由主任会议批准。
明列经办方与办理记录
-/
def check_04048ecbfdd0_18 : Rule :=
  ⟨"市人民代表大会举行会议的时候，市人民代表大会代表应当按时出席，因病或者其他特殊原因不能出席的，会前必须向市人民代表大会常务委员会提出书面请假报告，", "主任会议", .listed, "批准"⟩
theorem rule_04048ecbfdd0_18 (e : Evidence) :
    recorded check_04048ecbfdd0_18 e = true ↔ e.inScope check_04048ecbfdd0_18.context = true ∧
      e.sameMatter = true ∧ required check_04048ecbfdd0_18 e :=
  recorded_iff check_04048ecbfdd0_18 e
example : tests check_04048ecbfdd0_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第三十四条（节选）　市人民代表大会每年举行会议的时候，市人民政府应当向会议提出关于全市国民经济和社会发展计划草案及上年度计划执行情况的报告，关于市本级总预算草案和上年度市本级总预算执行情况的报告，并将全市国民经济和社会发展计划草案主要指标和执行情况表、市本级总预算草案的收支表以及上年度市本级总预算的执行情况表一并印发会议，由各代表团进行审查。
明列经办方与办理记录
-/
def check_04048ecbfdd0_34 : Rule :=
  ⟨"市人民代表大会每年举行会议的时候，市人民政府应当向会议提出关于全市国民经济和社会发展计划草案及上年度计划执行情况的报告，关于市本级总预算草案和上年度市本级总预算执行情况的报告，并将全市国民经济和社会发展计划草案主要指标和执行情况表、市本级总预算草案的收支表以及上年度市本级总预算的执行情况表一并印发会议，", "各代表团", .listed, "进行审查"⟩
theorem rule_04048ecbfdd0_34 (e : Evidence) :
    recorded check_04048ecbfdd0_34 e = true ↔ e.inScope check_04048ecbfdd0_34.context = true ∧
      e.sameMatter = true ∧ required check_04048ecbfdd0_34 e :=
  recorded_iff check_04048ecbfdd0_34 e
example : tests check_04048ecbfdd0_34 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第三十七条（节选）　在经济运行过程中，市人民代表大会批准的全市年度国民经济和社会发展计划、五年规划必须作部分调整的，由市人民政府提请市人民代表大会常务委员会决定。
明列经办方与办理记录
-/
def check_04048ecbfdd0_37 : Rule :=
  ⟨"在经济运行过程中，市人民代表大会批准的全市年度国民经济和社会发展计划、五年规划必须作部分调整的，", "市人民政府", .listed, "提请市人民代表大会常务委员会决定"⟩
theorem rule_04048ecbfdd0_37 (e : Evidence) :
    recorded check_04048ecbfdd0_37 e = true ↔ e.inScope check_04048ecbfdd0_37.context = true ∧
      e.sameMatter = true ∧ required check_04048ecbfdd0_37 e :=
  recorded_iff check_04048ecbfdd0_37 e
example : tests check_04048ecbfdd0_37 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第四十五条（节选）　市人民代表大会补选市人民代表大会常务委员会组成人员，市长、副市长，市中级人民法院院长，市人民检察院检察长和省人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等，选举办法由市人民代表大会决定。
明列经办方与办理记录
-/
def check_04048ecbfdd0_45 : Rule :=
  ⟨"市人民代表大会补选市人民代表大会常务委员会组成人员，市长、副市长，市中级人民法院院长，市人民检察院检察长和省人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等，选举办法", "市人民代表大会", .listed, "决定"⟩
theorem rule_04048ecbfdd0_45 (e : Evidence) :
    recorded check_04048ecbfdd0_45 e = true ↔ e.inScope check_04048ecbfdd0_45.context = true ∧
      e.sameMatter = true ∧ required check_04048ecbfdd0_45 e :=
  recorded_iff check_04048ecbfdd0_45 e
example : tests check_04048ecbfdd0_45 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第六十一条（节选）　主席团或者十分之一以上的代表书面联名，可以提议组织关于特定问题的调查委员会，由主席团提请大会全体会议决定。
明列经办方与办理记录
-/
def check_04048ecbfdd0_61 : Rule :=
  ⟨"主席团或者十分之一以上的代表书面联名，可以提议组织关于特定问题的调查委员会，", "主席团", .listed, "提请大会全体会议决定"⟩
theorem rule_04048ecbfdd0_61 (e : Evidence) :
    recorded check_04048ecbfdd0_61 e = true ↔ e.inScope check_04048ecbfdd0_61.context = true ∧
      e.sameMatter = true ∧ required check_04048ecbfdd0_61 e :=
  recorded_iff check_04048ecbfdd0_61 e
example : tests check_04048ecbfdd0_61 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第六十五条（节选）　市人民代表大会代表要求在大会全体会议上发言的，应当在会前向秘书处报名，由大会执行主席安排，发言时间不超过15分钟。
明列经办方与办理记录
-/
def check_04048ecbfdd0_65 : Rule :=
  ⟨"市人民代表大会代表要求在大会全体会议上发言的，应当在会前向秘书处报名，", "大会", .listed, "执行主席安排，发言时间不超过15分钟"⟩
theorem rule_04048ecbfdd0_65 (e : Evidence) :
    recorded check_04048ecbfdd0_65 e = true ↔ e.inScope check_04048ecbfdd0_65.context = true ∧
      e.sameMatter = true ∧ required check_04048ecbfdd0_65 e :=
  recorded_iff check_04048ecbfdd0_65 e
example : tests check_04048ecbfdd0_65 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第六十八条（节选）　市人民代表大会会议表决议案可以采用投票方式、举手方式或者其他方式，由主席团决定。
明列经办方与办理记录
-/
def check_04048ecbfdd0_68 : Rule :=
  ⟨"市人民代表大会会议表决议案可以采用投票方式、举手方式或者其他方式，", "主席团", .listed, "决定"⟩
theorem rule_04048ecbfdd0_68 (e : Evidence) :
    recorded check_04048ecbfdd0_68 e = true ↔ e.inScope check_04048ecbfdd0_68.context = true ∧
      e.sameMatter = true ∧ required check_04048ecbfdd0_68 e :=
  recorded_iff check_04048ecbfdd0_68 e
example : tests check_04048ecbfdd0_68 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第十八条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，由市人民代表大会会议审议。
明列经办方与办理记录
-/
def check_3147a4f1ca12_18 : Rule :=
  ⟨"市人民代表大会主席团可以向市人民代表大会提出法规案，", "市人民代表大会会议", .listed, "审议"⟩
theorem rule_3147a4f1ca12_18 (e : Evidence) :
    recorded check_3147a4f1ca12_18 e = true ↔ e.inScope check_3147a4f1ca12_18.context = true ∧
      e.sameMatter = true ∧ required check_3147a4f1ca12_18 e :=
  recorded_iff check_3147a4f1ca12_18 e
example : tests check_3147a4f1ca12_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案，在各代表团审议法规案的同时，由有关的专门委员会进行审议，向主席团提出法规草案审议意见，并印发会议。
明列经办方与办理记录
-/
def check_3147a4f1ca12_23 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案，在各代表团审议法规案的同时，", "有关的专门委员会", .listed, "进行审议，向主席团提出法规草案审议意见，并印发会议"⟩
theorem rule_3147a4f1ca12_23 (e : Evidence) :
    recorded check_3147a4f1ca12_23 e = true ↔ e.inScope check_3147a4f1ca12_23.context = true ∧
      e.sameMatter = true ∧ required check_3147a4f1ca12_23 e :=
  recorded_iff check_3147a4f1ca12_23 e
example : tests check_3147a4f1ca12_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第二十九条（节选）　常务委员会主任会议可以向市人民代表大会常务委员会提出法规案，由常务委员会会议审议。
明列经办方与办理记录
-/
def check_3147a4f1ca12_29 : Rule :=
  ⟨"常务委员会主任会议可以向市人民代表大会常务委员会提出法规案，", "常务委员会会议", .listed, "审议"⟩
theorem rule_3147a4f1ca12_29 (e : Evidence) :
    recorded check_3147a4f1ca12_29 e = true ↔ e.inScope check_3147a4f1ca12_29.context = true ∧
      e.sameMatter = true ∧ required check_3147a4f1ca12_29 e :=
  recorded_iff check_3147a4f1ca12_29 e
example : tests check_3147a4f1ca12_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第五十六条（节选）　法规解释草案表决稿由常务委员会全体会议表决。
明列经办方与办理记录
-/
def check_3147a4f1ca12_56 : Rule :=
  ⟨"法规解释草案表决稿", "常务委员会全体会议", .listed, "表决"⟩
theorem rule_3147a4f1ca12_56 (e : Evidence) :
    recorded check_3147a4f1ca12_56 e = true ↔ e.inScope check_3147a4f1ca12_56.context = true ∧
      e.sameMatter = true ∧ required check_3147a4f1ca12_56 e :=
  recorded_iff check_3147a4f1ca12_56 e
example : tests check_3147a4f1ca12_56 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第十七条（节选）　中标者或者获批准的申请人应当与市交通运输主管部门订立线路经营协议，并由市人民政府发给《线路经营权证书》。
明列经办方与办理记录
-/
def check_abe2e8cb0423_17 : Rule :=
  ⟨"中标者或者获批准的申请人应当与市交通运输主管部门订立线路经营协议，并", "市人民政府", .listed, "发给《线路经营权证书》"⟩
theorem rule_abe2e8cb0423_17 (e : Evidence) :
    recorded check_abe2e8cb0423_17 e = true ↔ e.inScope check_abe2e8cb0423_17.context = true ∧
      e.sameMatter = true ∧ required check_abe2e8cb0423_17 e :=
  recorded_iff check_abe2e8cb0423_17 e
example : tests check_abe2e8cb0423_17 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第二十二条（节选）　堤防工程、水闸、泵站管理范围和保护范围的划定，由堤防工程、水闸、泵站管理机构上一级行政主管部门按照管理权限报县级以上人民政府批准，并依据批准的范围，设置明显的标志。
明列经办方与办理记录
-/
def check_0baf3510cd0c_22 : Rule :=
  ⟨"堤防工程、水闸、泵站管理范围和保护范围的划定，", "堤防工程、水闸、泵站管理机构上一级行政主管部门", .listed, "按照管理权限报县级以上人民政府批准，并依据批准的范围，设置明显的标志"⟩
theorem rule_0baf3510cd0c_22 (e : Evidence) :
    recorded check_0baf3510cd0c_22 e = true ↔ e.inScope check_0baf3510cd0c_22.context = true ∧
      e.sameMatter = true ∧ required check_0baf3510cd0c_22 e :=
  recorded_iff check_0baf3510cd0c_22 e
example : tests check_0baf3510cd0c_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第四十条（节选）　违反本条例规定，生前预先建造坟墓的，由民政主管部门责令限期拆除。
明列经办方与办理记录
-/
def check_0929beb286f5_40 : Rule :=
  ⟨"违反本条例规定，生前预先建造坟墓的，", "民政主管部门", .listed, "责令限期拆除"⟩
theorem rule_0929beb286f5_40 (e : Evidence) :
    recorded check_0929beb286f5_40 e = true ↔ e.inScope check_0929beb286f5_40.context = true ∧
      e.sameMatter = true ∧ required check_0929beb286f5_40 e :=
  recorded_iff check_0929beb286f5_40 e
example : tests check_0929beb286f5_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第四十九条（节选）　在高新区规划范围内新建、扩建、改建各类建筑物、构筑物，必须符合高新区规划，并由高新区管理机构按照权限审批或者审核报批。
明列经办方与办理记录
-/
def check_047e107cf487_49 : Rule :=
  ⟨"在高新区规划范围内新建、扩建、改建各类建筑物、构筑物，必须符合高新区规划，并", "高新区管理机构", .listed, "按照权限审批或者审核报批"⟩
theorem rule_047e107cf487_49 (e : Evidence) :
    recorded check_047e107cf487_49 e = true ↔ e.inScope check_047e107cf487_49.context = true ∧
      e.sameMatter = true ∧ required check_047e107cf487_49 e :=
  recorded_iff check_047e107cf487_49 e
example : tests check_047e107cf487_49 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
