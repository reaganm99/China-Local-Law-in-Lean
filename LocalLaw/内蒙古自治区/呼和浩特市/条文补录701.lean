import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当指导协调、稳妥推进本辖区住宅小区召开业主大会、选举业主委员会，督促业主大会、业主委员会依法履行职责。
乡镇和街道职责
-/
def check_09efb66b2d87_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导协调、稳妥推进本辖区住宅小区召开业主大会、选举业主委员会，督促业主大会、业主委员会依法履行职责", false⟩
theorem rule_09efb66b2d87_10 (xs : List Entry) :
    review check_09efb66b2d87_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09efb66b2d87_10 x :=
  witness _ _
example : tests check_09efb66b2d87_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第六条（节选）　乡、镇人民政府、街道办事处应当成立绿化领导小组，组织实施上级绿化委员会下达的任务。
乡镇和街道职责
-/
def check_8b889ea7ac66_6 : Rule := ⟨.townAndStreet, "乡、镇人民政府、街道办事处", "成立绿化领导小组，组织实施上级绿化委员会下达的任务", false⟩
theorem rule_8b889ea7ac66_6 (xs : List Entry) :
    review check_8b889ea7ac66_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b889ea7ac66_6 x :=
  witness _ _
example : tests check_8b889ea7ac66_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当协助有关管理部门做好养犬管理工作。
乡镇和街道职责
-/
def check_56534298c201_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关管理部门做好养犬管理工作", false⟩
theorem rule_56534298c201_11 (xs : List Entry) :
    review check_56534298c201_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56534298c201_11 x :=
  witness _ _
example : tests check_56534298c201_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第十九条（节选）　任何单位和个人不得擅自移动或者破坏古树名木保护标志和保护设施。
普遍禁止
-/
def check_0f193815e908_19 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏古树名木保护标志和保护设施", true⟩
theorem rule_0f193815e908_19 (xs : List Entry) :
    review check_0f193815e908_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f193815e908_19 x :=
  witness _ _
example : tests check_0f193815e908_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第四条（节选）　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。
各级职责
-/
def check_24cb41f81f3e_4 : Rule := ⟨.localLevels, "各级人民政府", "将城乡规划的编制和管理经费纳入本级财政预算", false⟩
theorem rule_24cb41f81f3e_4 (xs : List Entry) :
    review check_24cb41f81f3e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24cb41f81f3e_4 x :=
  witness _ _
example : tests check_24cb41f81f3e_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第二十条（节选）　任何单位和个人不得生产、销售或者进口不符合大气污染物排放标准的机动车、非道路移动机械及其发动机。
普遍禁止
-/
def check_27e40f54ab2c_20 : Rule := ⟨.publicActors, "任何单位和个人", "生产、销售或者进口不符合大气污染物排放标准的机动车、非道路移动机械及其发动机", true⟩
theorem rule_27e40f54ab2c_20 (xs : List Entry) :
    review check_27e40f54ab2c_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27e40f54ab2c_20 x :=
  witness _ _
example : tests check_27e40f54ab2c_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第五条（节选）　任何组织和个人不得阻挠和限制。
普遍禁止
-/
def check_267bdf562330_5 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠和限制", true⟩
theorem rule_267bdf562330_5 (xs : List Entry) :
    review check_267bdf562330_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_267bdf562330_5 x :=
  witness _ _
example : tests check_267bdf562330_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当将文明行为促进工作纳入工作日程，按照各自职责推进本辖区文明行为促进工作的具体落实。
乡镇和街道职责
-/
def check_693b3424b1c4_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将文明行为促进工作纳入工作日程，按照各自职责推进本辖区文明行为促进工作的具体落实", false⟩
theorem rule_693b3424b1c4_5 (xs : List Entry) :
    review check_693b3424b1c4_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_693b3424b1c4_5 x :=
  witness _ _
example : tests check_693b3424b1c4_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第十五条（节选）　任何单位和个人不得违反国家有关规定，泄露死者及其亲属个人信息。
普遍禁止
-/
def check_8804e5c6d0ff_15 : Rule := ⟨.publicActors, "任何单位和个人", "违反国家有关规定，泄露死者及其亲属个人信息", true⟩
theorem rule_8804e5c6d0ff_15 (xs : List Entry) :
    review check_8804e5c6d0ff_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8804e5c6d0ff_15 x :=
  witness _ _
example : tests check_8804e5c6d0ff_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第十一条（节选）　任何组织和个人不得破坏气象探测环境。
普遍禁止
-/
def check_0b71e1d3bd4a_11 : Rule := ⟨.publicActors, "任何组织和个人", "破坏气象探测环境", true⟩
theorem rule_0b71e1d3bd4a_11 (xs : List Entry) :
    review check_0b71e1d3bd4a_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b71e1d3bd4a_11 x :=
  witness _ _
example : tests check_0b71e1d3bd4a_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第二十四条（节选）　任何单位和个人不得使用无《升放气球资质证》的单位升放气球。
普遍禁止
-/
def check_0b71e1d3bd4a_24 : Rule := ⟨.publicActors, "任何单位和个人", "使用无《升放气球资质证》的单位升放气球", true⟩
theorem rule_0b71e1d3bd4a_24 (xs : List Entry) :
    review check_0b71e1d3bd4a_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b71e1d3bd4a_24 x :=
  witness _ _
example : tests check_0b71e1d3bd4a_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第三十六条（节选）　任何单位和个人不得侵占、损毁、擅自移动用水计量设施。
普遍禁止
-/
def check_254c8a2a0995_36 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁、擅自移动用水计量设施", true⟩
theorem rule_254c8a2a0995_36 (xs : List Entry) :
    review check_254c8a2a0995_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_254c8a2a0995_36 x :=
  witness _ _
example : tests check_254c8a2a0995_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第九条（节选）　任何单位和个人不得擅自移动或者破坏湿地保护标志。
普遍禁止
-/
def check_73999f8dd6fe_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏湿地保护标志", true⟩
theorem rule_73999f8dd6fe_9 (xs : List Entry) :
    review check_73999f8dd6fe_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73999f8dd6fe_9 x :=
  witness _ _
example : tests check_73999f8dd6fe_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第五条（节选）　乡镇人民政府和街道办事处应当将烟花爆竹安全管理纳入基层社会治理工作，协助做好公共安全相关工作。
乡镇和街道职责
-/
def check_f589ed6a6f43_5 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "将烟花爆竹安全管理纳入基层社会治理工作，协助做好公共安全相关工作", false⟩
theorem rule_f589ed6a6f43_5 (xs : List Entry) :
    review check_f589ed6a6f43_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f589ed6a6f43_5 x :=
  witness _ _
example : tests check_f589ed6a6f43_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当配备专兼职爱国卫生工作人员，在旗县区爱国卫生工作机构的指导下组织落实爱国卫生工作。
乡镇和街道职责
-/
def check_0efe65f382f1_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配备专兼职爱国卫生工作人员，在旗县区爱国卫生工作机构的指导下组织落实爱国卫生工作", false⟩
theorem rule_0efe65f382f1_7 (xs : List Entry) :
    review check_0efe65f382f1_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0efe65f382f1_7 x :=
  witness _ _
example : tests check_0efe65f382f1_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当组织辖区内居民和单位定期开展消杀活动，消除病媒生物孳生地，将本辖区内病媒生物侵害情况向旗县区爱国卫生工作机构报告。
乡镇和街道职责
-/
def check_0efe65f382f1_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织辖区内居民和单位定期开展消杀活动，消除病媒生物孳生地，将本辖区内病媒生物侵害情况向旗县区爱国卫生工作机构报告", false⟩
theorem rule_0efe65f382f1_25 (xs : List Entry) :
    review check_0efe65f382f1_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0efe65f382f1_25 x :=
  witness _ _
example : tests check_0efe65f382f1_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当加强本辖区电动自行车消防安全综合治理，开展电动自行车火灾防范群众性教育，督促辖区内单位、物业服务人、住户等落实电动自行车消防安全管理主体责任。
乡镇和街道职责
-/
def check_fd4f3347fa18_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强本辖区电动自行车消防安全综合治理，开展电动自行车火灾防范群众性教育，督促辖区内单位、物业服务人、住户等落实电动自行车消防安全管理主体责任", false⟩
theorem rule_fd4f3347fa18_7 (xs : List Entry) :
    review check_fd4f3347fa18_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd4f3347fa18_7 x :=
  witness _ _
example : tests check_fd4f3347fa18_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当对易引发突发事件的风险隐患组织排查，发现异常情况采取必要处置措施，并向公安机关或者有关部门报告。
乡镇和街道职责
-/
def check_926fa9078f70_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对易引发突发事件的风险隐患组织排查，发现异常情况采取必要处置措施，并向公安机关或者有关部门报告", false⟩
theorem rule_926fa9078f70_32 (xs : List Entry) :
    review check_926fa9078f70_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_926fa9078f70_32 x :=
  witness _ _
example : tests check_926fa9078f70_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第三十五条（节选）　乡镇人民政府、街道办事处应当建立消防安全组织，开展消防安全宣传、防火巡查、隐患查改等工作，重点对电动自行车、彩钢板、易燃保温材料等突出风险开展火灾隐患排查整治，加强人员密集场所、村（社区）、城乡结合部的消防管理。
乡镇和街道职责
-/
def check_926fa9078f70_35 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立消防安全组织，开展消防安全宣传、防火巡查、隐患查改等工作，重点对电动自行车、彩钢板、易燃保温材料等突出风险开展火灾隐患排查整治，加强人员密集场所、村（社区）、城乡结合部的消防管理", false⟩
theorem rule_926fa9078f70_35 (xs : List Entry) :
    review check_926fa9078f70_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_926fa9078f70_35 x :=
  witness _ _
example : tests check_926fa9078f70_35 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第四十六条（节选）　乡镇人民政府、街道办事处应当统筹辖区资源，协调落实本辖区内的基层社会治理工作。
乡镇和街道职责
-/
def check_926fa9078f70_46 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "统筹辖区资源，协调落实本辖区内的基层社会治理工作", false⟩
theorem rule_926fa9078f70_46 (xs : List Entry) :
    review check_926fa9078f70_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_926fa9078f70_46 x :=
  witness _ _
example : tests check_926fa9078f70_46 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第五十条（节选）　乡镇人民政府、街道办事处应当建立网格员管理工作机制，加强网格员的日常管理，实行绩效考核。
乡镇和街道职责
-/
def check_926fa9078f70_50 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立网格员管理工作机制，加强网格员的日常管理，实行绩效考核", false⟩
theorem rule_926fa9078f70_50 (xs : List Entry) :
    review check_926fa9078f70_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_926fa9078f70_50 x :=
  witness _ _
example : tests check_926fa9078f70_50 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第五十五条（节选）　乡镇人民政府、街道办事处应当鼓励和支持社会组织在村（社区）开展服务，支持党组织健全、公益性质明确、管理规范的社会组织参与村（社区）公益服务，优先承接村（社区）公共服务项目。
乡镇和街道职责
-/
def check_926fa9078f70_55 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "鼓励和支持社会组织在村（社区）开展服务，支持党组织健全、公益性质明确、管理规范的社会组织参与村（社区）公益服务，优先承接村（社区）公共服务项目", false⟩
theorem rule_926fa9078f70_55 (xs : List Entry) :
    review check_926fa9078f70_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_926fa9078f70_55 x :=
  witness _ _
example : tests check_926fa9078f70_55 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第三十二条（节选）　任何单位和个人不得截留、挤占、挪用农业节水灌溉建设资金。
普遍禁止
-/
def check_f1a076bad943_32 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挤占、挪用农业节水灌溉建设资金", true⟩
theorem rule_f1a076bad943_32 (xs : List Entry) :
    review check_f1a076bad943_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1a076bad943_32 x :=
  witness _ _
example : tests check_f1a076bad943_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
