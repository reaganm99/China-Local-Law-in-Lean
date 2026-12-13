import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第三十一条（节选）　青海湖流域发展旅游业应当以保护生态环境为前提，旅游景点和线路的确定，应当符合生态环境保护的要求。
义务和义务分句分别核对
-/
def check_4ca40e61779d_31 : Rule :=
  ⟨⟨"青海湖流域发展旅游业", .duty, "以保护生态环境为前提，旅游景点和线路的确定"⟩, ⟨"", .duty, "符合生态环境保护的要求"⟩⟩
theorem rule_4ca40e61779d_31 (a b : Evidence) :
    verified check_4ca40e61779d_31.first a (review check_4ca40e61779d_31 a b).1 ∧
    verified check_4ca40e61779d_31.second b (review check_4ca40e61779d_31 a b).2 :=
  verified_pair check_4ca40e61779d_31 a b
example : tests check_4ca40e61779d_31 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第十八条（节选）　劳动保障监察人员认为自己或者其近亲属与承办的案件有利害关系或者有其他关系，应当申请回避；当事人认为劳动保障监察人员与承办的案件有利害关系或者有其他关系，可能影响案件公正处理的，有权申请劳动保障监察人员回避。
义务和权利分句分别核对
-/
def check_8f6298c8bfef_18 : Rule :=
  ⟨⟨"劳动保障监察人员认为自己或者其近亲属与承办的案件有利害关系或者有其他关系，", .duty, "申请回避"⟩, ⟨"当事人认为劳动保障监察人员与承办的案件有利害关系或者有其他关系，可能影响案件公正处理的，", .right, "申请劳动保障监察人员回避"⟩⟩
theorem rule_8f6298c8bfef_18 (a b : Evidence) :
    verified check_8f6298c8bfef_18.first a (review check_8f6298c8bfef_18 a b).1 ∧
    verified check_8f6298c8bfef_18.second b (review check_8f6298c8bfef_18 a b).2 :=
  verified_pair check_8f6298c8bfef_18 a b
example : tests check_8f6298c8bfef_18 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第五十五条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_934efe060df5_55 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_934efe060df5_55 (a b : Evidence) :
    verified check_934efe060df5_55.first a (review check_934efe060df5_55 a b).1 ∧
    verified check_934efe060df5_55.second b (review check_934efe060df5_55 a b).2 :=
  verified_pair check_934efe060df5_55 a b
example : tests check_934efe060df5_55 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第九条（节选）　大气环境污染较严重的地区，应当限制建设向大气排放污染物的项目；人口集中区、文教科研区、风景名胜区、自然保护区、机场、大气本底观象台以及其他需要特别保护的区域内，不得新建、扩建、改建向大气排放污染物的项目。
义务和禁令分句分别核对
-/
def check_3bce4ed058a1_9 : Rule :=
  ⟨⟨"大气环境污染较严重的地区，", .duty, "限制建设向大气排放污染物的项目"⟩, ⟨"人口集中区、文教科研区、风景名胜区、自然保护区、机场、大气本底观象台以及其他需要特别保护的区域内，", .ban, "新建、扩建、改建向大气排放污染物的项目"⟩⟩
theorem rule_3bce4ed058a1_9 (a b : Evidence) :
    verified check_3bce4ed058a1_9.first a (review check_3bce4ed058a1_9 a b).1 ∧
    verified check_3bce4ed058a1_9.second b (review check_3bce4ed058a1_9 a b).2 :=
  verified_pair check_3bce4ed058a1_9 a b
example : tests check_3bce4ed058a1_9 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第二十条（节选）　出租车不得粘贴遮阳膜和安装窗帘；营运性客运机动车辆车窗不得粘贴深色和镜面反光遮阳膜。
禁令和禁令分句分别核对
-/
def check_066e86fbdc3a_20 : Rule :=
  ⟨⟨"出租车", .ban, "粘贴遮阳膜和安装窗帘"⟩, ⟨"营运性客运机动车辆车窗", .ban, "粘贴深色和镜面反光遮阳膜"⟩⟩
theorem rule_066e86fbdc3a_20 (a b : Evidence) :
    verified check_066e86fbdc3a_20.first a (review check_066e86fbdc3a_20 a b).1 ∧
    verified check_066e86fbdc3a_20.second b (review check_066e86fbdc3a_20 a b).2 :=
  verified_pair check_066e86fbdc3a_20 a b
example : tests check_066e86fbdc3a_20 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第三十条（节选）　剧本娱乐经营场所应当在经营场所和剧本脚本的显著位置标注娱乐活动内容、场景适龄提示；除国家法定节假日、休息日及寒暑假期外，不得向未成年人提供剧本娱乐服务。
义务和禁令分句分别核对
-/
def check_d6fcc620bbf9_30 : Rule :=
  ⟨⟨"剧本娱乐经营场所", .duty, "在经营场所和剧本脚本的显著位置标注娱乐活动内容、场景适龄提示"⟩, ⟨"除国家法定节假日、休息日及寒暑假期外，", .ban, "向未成年人提供剧本娱乐服务"⟩⟩
theorem rule_d6fcc620bbf9_30 (a b : Evidence) :
    verified check_d6fcc620bbf9_30.first a (review check_d6fcc620bbf9_30 a b).1 ∧
    verified check_d6fcc620bbf9_30.second b (review check_d6fcc620bbf9_30 a b).2 :=
  verified_pair check_d6fcc620bbf9_30 a b
example : tests check_d6fcc620bbf9_30 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第四十五条（节选）　地质矿产主管部门调查了解勘查工作情况或者对本辖区内矿山企业和个体采矿者开采矿产资源的情况依法进行监督检查时，矿业权人不得拒绝检查，应当如实报告情况，并按规定提供有关资料。
禁令和义务分句分别核对
-/
def check_06a1ef19c08b_45 : Rule :=
  ⟨⟨"地质矿产主管部门调查了解勘查工作情况或者对本辖区内矿山企业和个体采矿者开采矿产资源的情况依法进行监督检查时，矿业权人", .ban, "拒绝检查"⟩, ⟨"", .duty, "如实报告情况，并按规定提供有关资料"⟩⟩
theorem rule_06a1ef19c08b_45 (a b : Evidence) :
    verified check_06a1ef19c08b_45.first a (review check_06a1ef19c08b_45 a b).1 ∧
    verified check_06a1ef19c08b_45.second b (review check_06a1ef19c08b_45 a b).2 :=
  verified_pair check_06a1ef19c08b_45 a b
example : tests check_06a1ef19c08b_45 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第三十条（节选）　社会科学普及活动应当依法进行，任何组织和个人不得以社会科学普及为名从事危害国家安全、破坏民族团结、损害公共利益或者他人合法权益的活动。
义务和禁令分句分别核对
-/
def check_5d4de8d3b67a_30 : Rule :=
  ⟨⟨"社会科学普及活动", .duty, "依法进行"⟩, ⟨"任何组织和个人", .ban, "以社会科学普及为名从事危害国家安全、破坏民族团结、损害公共利益或者他人合法权益的活动"⟩⟩
theorem rule_5d4de8d3b67a_30 (a b : Evidence) :
    verified check_5d4de8d3b67a_30.first a (review check_5d4de8d3b67a_30 a b).1 ∧
    verified check_5d4de8d3b67a_30.second b (review check_5d4de8d3b67a_30 a b).2 :=
  verified_pair check_5d4de8d3b67a_30 a b
example : tests check_5d4de8d3b67a_30 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第十五条（节选）　食品小作坊许可证载明的事项需要变更的，食品小作坊生产经营者应当持变更申请书、食品小作坊许可证等材料，向原许可部门提出申请，许可部门应当依法办理。
义务和义务分句分别核对
-/
def check_356f829d330f_15 : Rule :=
  ⟨⟨"食品小作坊许可证载明的事项需要变更的，食品小作坊生产经营者", .duty, "持变更申请书、食品小作坊许可证等材料，向原许可部门提出申请"⟩, ⟨"许可部门", .duty, "依法办理"⟩⟩
theorem rule_356f829d330f_15 (a b : Evidence) :
    verified check_356f829d330f_15.first a (review check_356f829d330f_15 a b).1 ∧
    verified check_356f829d330f_15.second b (review check_356f829d330f_15 a b).2 :=
  verified_pair check_356f829d330f_15 a b
example : tests check_356f829d330f_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
