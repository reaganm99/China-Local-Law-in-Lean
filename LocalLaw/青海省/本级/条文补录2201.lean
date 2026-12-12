import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第九条（节选）　青海湖国家级风景名胜区总体规划，由省人民政府林业草原主管部门组织编制，
组织实施主体
-/
def check_ca7e241896f9_9 : Rule := ⟨"青海湖国家级风景名胜区总体规划，", "省人民政府林业草原主管部门", .organize, "组织编制", false, false⟩
theorem rule_ca7e241896f9_9 (e : Evidence) :
    review check_ca7e241896f9_9 e = .missing ↔ gap check_ca7e241896f9_9 e :=
  gap_iff check_ca7e241896f9_9 e
example : tests check_ca7e241896f9_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第十条（节选）　协调机构的日常工作由省人民政府生态环境行政管理部门负责。
办理管理主体
-/
def check_4ca40e61779d_10 : Rule := ⟨"协调机构的日常工作", "省人民政府生态环境行政管理部门", .administer, "负责", false, false⟩
theorem rule_4ca40e61779d_10 (e : Evidence) :
    review check_4ca40e61779d_10 e = .missing ↔ gap check_4ca40e61779d_10 e :=
  gap_iff check_4ca40e61779d_10 e
example : tests check_4ca40e61779d_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第二十八条（节选）　对影响青海湖裸鲤洄游产卵的水利工程，影响普氏原羚种群交流的网围栏的处理办法，由省人民政府规定。
制定编制主体
-/
def check_4ca40e61779d_28 : Rule := ⟨"对影响青海湖裸鲤洄游产卵的水利工程，影响普氏原羚种群交流的网围栏的处理办法，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_4ca40e61779d_28 (e : Evidence) :
    review check_4ca40e61779d_28 e = .missing ↔ gap check_4ca40e61779d_28 e :=
  gap_iff check_4ca40e61779d_28 e
example : tests check_4ca40e61779d_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第十九条（节选）　选举办法由本级人民代表大会决定。
决定审批主体
-/
def check_9b97a36c3f65_19 : Rule := ⟨"选举办法", "本级人民代表大会", .decide, "决定", false, false⟩
theorem rule_9b97a36c3f65_19 (e : Evidence) :
    review check_9b97a36c3f65_19 e = .missing ↔ gap check_9b97a36c3f65_19 e :=
  gap_iff check_9b97a36c3f65_19 e
example : tests check_9b97a36c3f65_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第二十七条（节选）　省人民代表大会通过的地方性法规，由大会主席团发布公告予以公布。
公告发布主体
-/
def check_e847b4816944_27 : Rule := ⟨"省人民代表大会通过的地方性法规，", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_e847b4816944_27 (e : Evidence) :
    review check_e847b4816944_27 e = .missing ↔ gap check_e847b4816944_27 e :=
  gap_iff check_e847b4816944_27 e
example : tests check_e847b4816944_27 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第四十五条（节选）　常务委员会通过的地方性法规，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_e847b4816944_45 : Rule := ⟨"常务委员会通过的地方性法规，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_e847b4816944_45 (e : Evidence) :
    review check_e847b4816944_45 e = .missing ↔ gap check_e847b4816944_45 e :=
  gap_iff check_e847b4816944_45 e
example : tests check_e847b4816944_45 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第四十条（节选）　其代表资格被原选举单位罢免的，所担任省人大常委会和省人大专门委员会职务也相应撤销，由省人大常委会公告。
公告发布主体
-/
def check_68dd06430c95_40 : Rule := ⟨"其代表资格被原选举单位罢免的，所担任省人大常委会和省人大专门委员会职务也相应撤销，", "省人大常委会", .publish, "公告", false, false⟩
theorem rule_68dd06430c95_40 (e : Evidence) :
    review check_68dd06430c95_40 e = .missing ↔ gap check_68dd06430c95_40 e :=
  gap_iff check_68dd06430c95_40 e
example : tests check_68dd06430c95_40 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第六条（节选）　常务委员会会议召开的日期由主任会议决定。
决定审批主体
-/
def check_e2000a668a9f_6 : Rule := ⟨"常务委员会会议召开的日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_e2000a668a9f_6 (e : Evidence) :
    review check_e2000a668a9f_6 e = .missing ↔ gap check_e2000a668a9f_6 e :=
  gap_iff check_e2000a668a9f_6 e
example : tests check_e2000a668a9f_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第八条（节选）　常务委员会会议议程草案和日程草案由主任会议拟订，
制定编制主体
-/
def check_e2000a668a9f_8 : Rule := ⟨"常务委员会会议议程草案和日程草案", "主任会议", .prepare, "拟订", false, false⟩
theorem rule_e2000a668a9f_8 (e : Evidence) :
    review check_e2000a668a9f_8 e = .missing ↔ gap check_e2000a668a9f_8 e :=
  gap_iff check_e2000a668a9f_8 e
example : tests check_e2000a668a9f_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第五十一条（节选）　常务委员会通过的地方性法规和关于省人民代表大会代表选举、补选、辞职、罢免等事项，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_e2000a668a9f_51 : Rule := ⟨"常务委员会通过的地方性法规和关于省人民代表大会代表选举、补选、辞职、罢免等事项，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_e2000a668a9f_51 (e : Evidence) :
    review check_e2000a668a9f_51 e = .missing ↔ gap check_e2000a668a9f_51 e :=
  gap_iff check_e2000a668a9f_51 e
example : tests check_e2000a668a9f_51 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第六条（节选）　会议召开的日期和地点由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_b84ce2eb02a2_6 : Rule := ⟨"会议召开的日期和地点", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_b84ce2eb02a2_6 (e : Evidence) :
    review check_b84ce2eb02a2_6 e = .missing ↔ gap check_b84ce2eb02a2_6 e :=
  gap_iff check_b84ce2eb02a2_6 e
example : tests check_b84ce2eb02a2_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第四十五条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_b84ce2eb02a2_45 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_b84ce2eb02a2_45 (e : Evidence) :
    review check_b84ce2eb02a2_45 e = .missing ↔ gap check_b84ce2eb02a2_45 e :=
  gap_iff check_b84ce2eb02a2_45 e
example : tests check_b84ce2eb02a2_45 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第六十六条（节选）　省人民代表大会通过的地方性法规，由主席团发布省人民代表大会公告予以公布。
公告发布主体
-/
def check_b84ce2eb02a2_66 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团发布省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_b84ce2eb02a2_66 (e : Evidence) :
    review check_b84ce2eb02a2_66 e = .missing ↔ gap check_b84ce2eb02a2_66 e :=
  gap_iff check_b84ce2eb02a2_66 e
example : tests check_b84ce2eb02a2_66 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第二十五条（节选）　本实施办法施行过程中的具体问题，由省人大财政经济委员会负责协调和解释。
办理管理主体
-/
def check_cf03917619ca_25 : Rule := ⟨"本实施办法施行过程中的具体问题，", "省人大财政经济委员会", .administer, "负责协调和解释", false, false⟩
theorem rule_cf03917619ca_25 (e : Evidence) :
    review check_cf03917619ca_25 e = .missing ↔ gap check_cf03917619ca_25 e :=
  gap_iff check_cf03917619ca_25 e
example : tests check_cf03917619ca_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第二十条（节选）　职工代表大会所需经费由本企业承担。
办理管理主体
-/
def check_33061315807e_20 : Rule := ⟨"职工代表大会所需经费", "本企业", .administer, "承担", false, false⟩
theorem rule_33061315807e_20 (e : Evidence) :
    review check_33061315807e_20 e = .missing ↔ gap check_33061315807e_20 e :=
  gap_iff check_33061315807e_20 e
example : tests check_33061315807e_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第二十六条（节选）　捐赠的全民健身设施，由受捐赠单位负责管理和维护。
办理管理主体
-/
def check_525242599ec7_26 : Rule := ⟨"捐赠的全民健身设施，", "受捐赠单位", .administer, "负责管理和维护", false, false⟩
theorem rule_525242599ec7_26 (e : Evidence) :
    review check_525242599ec7_26 e = .missing ↔ gap check_525242599ec7_26 e :=
  gap_iff check_525242599ec7_26 e
example : tests check_525242599ec7_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第二十条（节选）　公共信用信息查询服务规范由省人民政府发展改革部门制定。
制定编制主体
-/
def check_5798ff94b3e4_20 : Rule := ⟨"公共信用信息查询服务规范", "省人民政府发展改革部门", .prepare, "制定", false, false⟩
theorem rule_5798ff94b3e4_20 (e : Evidence) :
    review check_5798ff94b3e4_20 e = .missing ↔ gap check_5798ff94b3e4_20 e :=
  gap_iff check_5798ff94b3e4_20 e
example : tests check_5798ff94b3e4_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第二十一条（节选）　违禁出版物的认定，由省人民政府出版行政主管部门负责。
办理管理主体
-/
def check_4a241f85d914_21 : Rule := ⟨"违禁出版物的认定，", "省人民政府出版行政主管部门", .administer, "负责", false, false⟩
theorem rule_4a241f85d914_21 (e : Evidence) :
    review check_4a241f85d914_21 e = .missing ↔ gap check_4a241f85d914_21 e :=
  gap_iff check_4a241f85d914_21 e
example : tests check_4a241f85d914_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第二十二条（节选）　需要两个以上承办单位共同办理的代表建议，由交办机关确定主办单位和会办单位。
决定审批主体
-/
def check_19b73bc83fbb_22 : Rule := ⟨"需要两个以上承办单位共同办理的代表建议，", "交办机关", .decide, "确定主办单位和会办单位", false, false⟩
theorem rule_19b73bc83fbb_22 (e : Evidence) :
    review check_19b73bc83fbb_22 e = .missing ↔ gap check_19b73bc83fbb_22 e :=
  gap_iff check_19b73bc83fbb_22 e
example : tests check_19b73bc83fbb_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第十二条（节选）　两个以上制定机关联合制定的规范性文件，由牵头制定机关负责报送备案。
办理管理主体
-/
def check_b29b9a103b77_12 : Rule := ⟨"两个以上制定机关联合制定的规范性文件，", "牵头制定机关", .administer, "负责报送备案", false, false⟩
theorem rule_b29b9a103b77_12 (e : Evidence) :
    review check_b29b9a103b77_12 e = .missing ↔ gap check_b29b9a103b77_12 e :=
  gap_iff check_b29b9a103b77_12 e
example : tests check_b29b9a103b77_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第三十六条（节选）　具体补助办法由市、县级人民政府制定。
制定编制主体
-/
def check_4379b9a28128_36 : Rule := ⟨"具体补助办法", "市、县级人民政府", .prepare, "制定", false, false⟩
theorem rule_4379b9a28128_36 (e : Evidence) :
    review check_4379b9a28128_36 e = .missing ↔ gap check_4379b9a28128_36 e :=
  gap_iff check_4379b9a28128_36 e
example : tests check_4379b9a28128_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第十二条（节选）　城镇开发边界内的详细规划由设区的市、县（市）人民政府自然资源主管部门组织编制，
组织实施主体
-/
def check_97e01ac587f5_12 : Rule := ⟨"城镇开发边界内的详细规划", "设区的市、县（市）人民政府自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_97e01ac587f5_12 (e : Evidence) :
    review check_97e01ac587f5_12 e = .missing ↔ gap check_97e01ac587f5_12 e :=
  gap_iff check_97e01ac587f5_12 e
example : tests check_97e01ac587f5_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第二十一条（节选）　各地驻军选举出席地方县级以上人民代表大会代表的名额，由驻军所在地各该级人民代表大会常务委员会决定。
决定审批主体
-/
def check_3f133be2ef77_21 : Rule := ⟨"各地驻军选举出席地方县级以上人民代表大会代表的名额，", "驻军所在地各该级人民代表大会常务委员会", .decide, "决定", false, false⟩
theorem rule_3f133be2ef77_21 (e : Evidence) :
    review check_3f133be2ef77_21 e = .missing ↔ gap check_3f133be2ef77_21 e :=
  gap_iff check_3f133be2ef77_21 e
example : tests check_3f133be2ef77_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第四十条（节选）　本办法应用中的具体问题，由省人民政府农牧、林业行政主管部门负责解释。
办理管理主体
-/
def check_3f743455ffc4_40 : Rule := ⟨"本办法应用中的具体问题，", "省人民政府农牧、林业行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_3f743455ffc4_40 (e : Evidence) :
    review check_3f743455ffc4_40 e = .missing ↔ gap check_3f743455ffc4_40 e :=
  gap_iff check_3f743455ffc4_40 e
example : tests check_3f743455ffc4_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第十条（节选）　西宁市总体规划由西宁市人民政府组织编制，
组织实施主体
-/
def check_06da40a84176_10 : Rule := ⟨"西宁市总体规划", "西宁市人民政府", .organize, "组织编制", false, false⟩
theorem rule_06da40a84176_10 (e : Evidence) :
    review check_06da40a84176_10 e = .missing ↔ gap check_06da40a84176_10 e :=
  gap_iff check_06da40a84176_10 e
example : tests check_06da40a84176_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第十一条（节选）　县人民政府所在地镇总体规划（包括西海镇总体规划）由县人民政府组织编制，
组织实施主体
-/
def check_06da40a84176_11 : Rule := ⟨"县人民政府所在地镇总体规划（包括西海镇总体规划）", "县人民政府", .organize, "组织编制", false, false⟩
theorem rule_06da40a84176_11 (e : Evidence) :
    review check_06da40a84176_11 e = .missing ↔ gap check_06da40a84176_11 e :=
  gap_iff check_06da40a84176_11 e
example : tests check_06da40a84176_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第十二条（节选）　其他镇的控制性详细规划，由镇人民政府报县（市）人民政府批准。
决定审批主体
-/
def check_06da40a84176_12 : Rule := ⟨"其他镇的控制性详细规划，", "镇人民政府报县（市）人民政府", .decide, "批准", false, false⟩
theorem rule_06da40a84176_12 (e : Evidence) :
    review check_06da40a84176_12 e = .missing ↔ gap check_06da40a84176_12 e :=
  gap_iff check_06da40a84176_12 e
example : tests check_06da40a84176_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第二十八条（节选）　建设项目选址意见书由建设项目所在地城市、县人民政府城乡规划主管部门核发。
办理管理主体
-/
def check_06da40a84176_28 : Rule := ⟨"建设项目选址意见书", "建设项目所在地城市、县人民政府城乡规划主管部门", .administer, "核发", false, false⟩
theorem rule_06da40a84176_28 (e : Evidence) :
    review check_06da40a84176_28 e = .missing ↔ gap check_06da40a84176_28 e :=
  gap_iff check_06da40a84176_28 e
example : tests check_06da40a84176_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第三十条（节选）　本办法应用中的具体问题，由省人民政府环境保护行政主管部门负责解释。
办理管理主体
-/
def check_3bce4ed058a1_30 : Rule := ⟨"本办法应用中的具体问题，", "省人民政府环境保护行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_3bce4ed058a1_30 (e : Evidence) :
    review check_3bce4ed058a1_30 e = .missing ↔ gap check_3bce4ed058a1_30 e :=
  gap_iff check_3bce4ed058a1_30 e
example : tests check_3bce4ed058a1_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第五十条（节选）　工会及其工作人员未依法处理职工诉求的，由上级工会责令改正；
责令改正主体
-/
def check_caa763980188_50 : Rule := ⟨"工会及其工作人员未依法处理职工诉求的，", "上级工会", .orderCorrection, "责令改正", false, false⟩
theorem rule_caa763980188_50 (e : Evidence) :
    review check_caa763980188_50 e = .missing ↔ gap check_caa763980188_50 e :=
  gap_iff check_caa763980188_50 e
example : tests check_caa763980188_50 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第四条（节选）　对经审核认定的归侨、侨眷，由县级以上人民政府侨务主管部门核发《归侨侨眷证》。
办理管理主体
-/
def check_34be0b939556_4 : Rule := ⟨"对经审核认定的归侨、侨眷，", "县级以上人民政府侨务主管部门", .administer, "核发《归侨侨眷证》", false, false⟩
theorem rule_34be0b939556_4 (e : Evidence) :
    review check_34be0b939556_4 e = .missing ↔ gap check_34be0b939556_4 e :=
  gap_iff check_34be0b939556_4 e
example : tests check_34be0b939556_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第二十三条（节选）　本办法的具体应用问题由青海省人民政府侨务行政管理部门负责解释。
办理管理主体
-/
def check_34be0b939556_23 : Rule := ⟨"本办法的具体应用问题", "青海省人民政府侨务行政管理部门", .administer, "负责解释", false, false⟩
theorem rule_34be0b939556_23 (e : Evidence) :
    review check_34be0b939556_23 e = .missing ↔ gap check_34be0b939556_23 e :=
  gap_iff check_34be0b939556_23 e
example : tests check_34be0b939556_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第十二条（节选）　州（市）级和县级文物保护单位由州（市）和县级人民政府核定公布，
决定审批主体
-/
def check_b050fcd417b2_12 : Rule := ⟨"州（市）级和县级文物保护单位", "州（市）和县级人民政府", .decide, "核定公布", false, false⟩
theorem rule_b050fcd417b2_12 (e : Evidence) :
    review check_b050fcd417b2_12 e = .missing ↔ gap check_b050fcd417b2_12 e :=
  gap_iff check_b050fcd417b2_12 e
example : tests check_b050fcd417b2_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第三十七条（节选）　本办法第十六条、第二十条、第二十二条、第二十五条规定的收费标准和减免办法由省人民政府制定。
制定编制主体
-/
def check_6fb228e6e27c_37 : Rule := ⟨"本办法第十六条、第二十条、第二十二条、第二十五条规定的收费标准和减免办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_6fb228e6e27c_37 (e : Evidence) :
    review check_6fb228e6e27c_37 e = .missing ↔ gap check_6fb228e6e27c_37 e :=
  gap_iff check_6fb228e6e27c_37 e
example : tests check_6fb228e6e27c_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第九条（节选）　长江、黄河、澜沧江干流青海段的流域综合规划由省人民政府水行政管理部门协同有管辖权的国家流域管理机构编制。
制定编制主体
-/
def check_df3cae04d503_9 : Rule := ⟨"长江、黄河、澜沧江干流青海段的流域综合规划", "省人民政府水行政管理部门协同有管辖权的国家流域管理机构", .prepare, "编制", false, false⟩
theorem rule_df3cae04d503_9 (e : Evidence) :
    review check_df3cae04d503_9 e = .missing ↔ gap check_df3cae04d503_9 e :=
  gap_iff check_df3cae04d503_9 e
example : tests check_df3cae04d503_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第三十一条（节选）　本省行政区域内重要的自然和人文地理实体的位置、高程、长度、深度、面积、数量等重要地理信息数据由省测绘行政主管部门审核，
决定审批主体
-/
def check_21a7bf31c675_31 : Rule := ⟨"本省行政区域内重要的自然和人文地理实体的位置、高程、长度、深度、面积、数量等重要地理信息数据", "省测绘行政主管部门", .decide, "审核", false, false⟩
theorem rule_21a7bf31c675_31 (e : Evidence) :
    review check_21a7bf31c675_31 e = .missing ↔ gap check_21a7bf31c675_31 e :=
  gap_iff check_21a7bf31c675_31 e
example : tests check_21a7bf31c675_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第五十一条（节选）　本办法应用中的具体问题，由省测绘行政主管部门负责解释。
办理管理主体
-/
def check_21a7bf31c675_51 : Rule := ⟨"本办法应用中的具体问题，", "省测绘行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_21a7bf31c675_51 (e : Evidence) :
    review check_21a7bf31c675_51 e = .missing ↔ gap check_21a7bf31c675_51 e :=
  gap_iff check_21a7bf31c675_51 e
example : tests check_21a7bf31c675_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第十九条（节选）　在其他水域从事捕捞生产的，由当地县以上渔业行政主管部门核发捕捞许可证。
办理管理主体
-/
def check_a0f29f0a6fec_19 : Rule := ⟨"在其他水域从事捕捞生产的，", "当地县以上渔业行政主管部门", .administer, "核发捕捞许可证", false, false⟩
theorem rule_a0f29f0a6fec_19 (e : Evidence) :
    review check_a0f29f0a6fec_19 e = .missing ↔ gap check_a0f29f0a6fec_19 e :=
  gap_iff check_a0f29f0a6fec_19 e
example : tests check_a0f29f0a6fec_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第八条（节选）　矿山建设工程安全设施竣工后，由矿山企业的主管部门组织验收，
组织实施主体
-/
def check_92ee84967417_8 : Rule := ⟨"矿山建设工程安全设施竣工后，", "矿山企业的主管部门", .organize, "组织验收", false, false⟩
theorem rule_92ee84967417_8 (e : Evidence) :
    review check_92ee84967417_8 e = .missing ↔ gap check_92ee84967417_8 e :=
  gap_iff check_92ee84967417_8 e
example : tests check_92ee84967417_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第三十二条（节选）　一次死亡5人以上的事故，由各州（地、市）人民政府、省属企业主管部门、中央驻青矿山企业报省人民政府批准结案。
决定审批主体
-/
def check_92ee84967417_32 : Rule := ⟨"一次死亡5人以上的事故，", "各州（地、市）人民政府、省属企业主管部门、中央驻青矿山企业报省人民政府", .decide, "批准结案", false, false⟩
theorem rule_92ee84967417_32 (e : Evidence) :
    review check_92ee84967417_32 e = .missing ↔ gap check_92ee84967417_32 e :=
  gap_iff check_92ee84967417_32 e
example : tests check_92ee84967417_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第四十三条（节选）　本办法的具体应用问题由省安全生产监督管理部门负责解释。
办理管理主体
-/
def check_92ee84967417_43 : Rule := ⟨"本办法的具体应用问题", "省安全生产监督管理部门", .administer, "负责解释", false, false⟩
theorem rule_92ee84967417_43 (e : Evidence) :
    review check_92ee84967417_43 e = .missing ↔ gap check_92ee84967417_43 e :=
  gap_iff check_92ee84967417_43 e
example : tests check_92ee84967417_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第二十条（节选）　重点用能单位名单由省节能主管部门确定，
决定审批主体
-/
def check_c7cf16e358ea_20 : Rule := ⟨"重点用能单位名单", "省节能主管部门", .decide, "确定", false, false⟩
theorem rule_c7cf16e358ea_20 (e : Evidence) :
    review check_c7cf16e358ea_20 e = .missing ↔ gap check_c7cf16e358ea_20 e :=
  gap_iff check_c7cf16e358ea_20 e
example : tests check_c7cf16e358ea_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第九条（节选）　省级重点保护野生动物名录的制定及调整，由省人民政府公布。
公告发布主体
-/
def check_af9bf155eacf_9 : Rule := ⟨"省级重点保护野生动物名录的制定及调整，", "省人民政府", .publish, "公布", false, false⟩
theorem rule_af9bf155eacf_9 (e : Evidence) :
    review check_af9bf155eacf_9 e = .missing ↔ gap check_af9bf155eacf_9 e :=
  gap_iff check_af9bf155eacf_9 e
example : tests check_af9bf155eacf_9 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第二十一条（节选）　涉及国家二级和省级保护动物的，由省野生动物行政主管部门审批。
决定审批主体
-/
def check_af9bf155eacf_21 : Rule := ⟨"涉及国家二级和省级保护动物的，", "省野生动物行政主管部门", .decide, "审批", false, false⟩
theorem rule_af9bf155eacf_21 (e : Evidence) :
    review check_af9bf155eacf_21 e = .missing ↔ gap check_af9bf155eacf_21 e :=
  gap_iff check_af9bf155eacf_21 e
example : tests check_af9bf155eacf_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实行国家工作人员宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f3bfd587919
原文节选
第四条（节选）　宣誓仪式由大会主席团组织，
组织实施主体
-/
def check_5b031be392b9_4 : Rule := ⟨"宣誓仪式", "大会主席团", .organize, "组织", false, false⟩
theorem rule_5b031be392b9_4 (e : Evidence) :
    review check_5b031be392b9_4 e = .missing ↔ gap check_5b031be392b9_4 e :=
  gap_iff check_5b031be392b9_4 e
example : tests check_5b031be392b9_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省实行国家工作人员宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f3bfd587919
原文节选
第五条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织，
组织实施主体
-/
def check_5b031be392b9_5 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_5b031be392b9_5 (e : Evidence) :
    review check_5b031be392b9_5 e = .missing ↔ gap check_5b031be392b9_5 e :=
  gap_iff check_5b031be392b9_5 e
example : tests check_5b031be392b9_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第四十五条（节选）　村民委员会成员的罢免、辞职、职务终止和补选结果，由村民委员会报乡（镇）人民政府和县级人民政府民政部门备案。
办理管理主体
-/
def check_a93a589f7836_45 : Rule := ⟨"村民委员会成员的罢免、辞职、职务终止和补选结果，", "村民委员会报乡（镇）人民政府和县级人民政府民政部门", .administer, "备案", false, false⟩
theorem rule_a93a589f7836_45 (e : Evidence) :
    review check_a93a589f7836_45 e = .missing ↔ gap check_a93a589f7836_45 e :=
  gap_iff check_a93a589f7836_45 e
example : tests check_a93a589f7836_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第十一条（节选）　因工程建设造成的迁建费用，由建设单位承担；
办理管理主体
-/
def check_88d50fc3e043_11 : Rule := ⟨"因工程建设造成的迁建费用，", "建设单位", .administer, "承担", false, false⟩
theorem rule_88d50fc3e043_11 (e : Evidence) :
    review check_88d50fc3e043_11 e = .missing ↔ gap check_88d50fc3e043_11 e :=
  gap_iff check_88d50fc3e043_11 e
example : tests check_88d50fc3e043_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第十九条（节选）　公益性水利工程和准公益性水利工程公益性功能部分的运行、维修、养护等经费，按照水利工程管辖关系，由同级财政承担。
办理管理主体
-/
def check_a5ccae2ed23d_19 : Rule := ⟨"公益性水利工程和准公益性水利工程公益性功能部分的运行、维修、养护等经费，按照水利工程管辖关系，", "同级财政", .administer, "承担", false, false⟩
theorem rule_a5ccae2ed23d_19 (e : Evidence) :
    review check_a5ccae2ed23d_19 e = .missing ↔ gap check_a5ccae2ed23d_19 e :=
  gap_iff check_a5ccae2ed23d_19 e
example : tests check_a5ccae2ed23d_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第十五条（节选）　所需费用依照国家和省住房城乡建设行政主管部门制定的有关工程计价规定确定，由建设单位承担。
办理管理主体
-/
def check_e5747f0801cf_15 : Rule := ⟨"所需费用依照国家和省住房城乡建设行政主管部门制定的有关工程计价规定确定，", "建设单位", .administer, "承担", false, false⟩
theorem rule_e5747f0801cf_15 (e : Evidence) :
    review check_e5747f0801cf_15 e = .missing ↔ gap check_e5747f0801cf_15 e :=
  gap_iff check_e5747f0801cf_15 e
example : tests check_e5747f0801cf_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第四十九条（节选）　一个物业管理区域由一个物业服务企业提供物业管理服务。
办理管理主体
-/
def check_e5747f0801cf_49 : Rule := ⟨"一个物业管理区域", "一个物业服务企业", .administer, "提供物业管理服务", false, false⟩
theorem rule_e5747f0801cf_49 (e : Evidence) :
    review check_e5747f0801cf_49 e = .missing ↔ gap check_e5747f0801cf_49 e :=
  gap_iff check_e5747f0801cf_49 e
example : tests check_e5747f0801cf_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第五十条（节选）　业主大会决定采用协议方式选聘物业服务企业的，由业主委员会拟订选聘方案，
制定编制主体
-/
def check_e5747f0801cf_50 : Rule := ⟨"业主大会决定采用协议方式选聘物业服务企业的，", "业主委员会", .prepare, "拟订选聘方案", false, false⟩
theorem rule_e5747f0801cf_50 (e : Evidence) :
    review check_e5747f0801cf_50 e = .missing ↔ gap check_e5747f0801cf_50 e :=
  gap_iff check_e5747f0801cf_50 e
example : tests check_e5747f0801cf_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第七条（节选）　具体优惠办法由省人民政府另行制定。
制定编制主体
-/
def check_06a1ef19c08b_7 : Rule := ⟨"具体优惠办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_06a1ef19c08b_7 (e : Evidence) :
    review check_06a1ef19c08b_7 e = .missing ↔ gap check_06a1ef19c08b_7 e :=
  gap_iff check_06a1ef19c08b_7 e
example : tests check_06a1ef19c08b_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第八条（节选）　科普工作联席会议的日常事务由本级人民政府科学技术行政部门负责。
办理管理主体
-/
def check_1c0ae4883950_8 : Rule := ⟨"科普工作联席会议的日常事务", "本级人民政府科学技术行政部门", .administer, "负责", false, false⟩
theorem rule_1c0ae4883950_8 (e : Evidence) :
    review check_1c0ae4883950_8 e = .missing ↔ gap check_1c0ae4883950_8 e :=
  gap_iff check_1c0ae4883950_8 e
example : tests check_1c0ae4883950_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第十三条（节选）　机关、团体、企业事业单位、部队营区、车站、机场、工矿区、工业园区、学校用地，农场、牧场、渔场经营地区的绿化，由各该单位负责。
办理管理主体
-/
def check_485e4db4bdc5_13 : Rule := ⟨"机关、团体、企业事业单位、部队营区、车站、机场、工矿区、工业园区、学校用地，农场、牧场、渔场经营地区的绿化，", "各该单位", .administer, "负责", false, false⟩
theorem rule_485e4db4bdc5_13 (e : Evidence) :
    review check_485e4db4bdc5_13 e = .missing ↔ gap check_485e4db4bdc5_13 e :=
  gap_iff check_485e4db4bdc5_13 e
example : tests check_485e4db4bdc5_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第九条（节选）　省、自治州、西宁市人民政府，海东地区行政公署行政机构的设立、撤销、合并方案，由省机构编制工作部门组织拟定。
制定编制主体
-/
def check_889904a46535_9 : Rule := ⟨"省、自治州、西宁市人民政府，海东地区行政公署行政机构的设立、撤销、合并方案，", "省机构", .prepare, "编制工作部门组织拟定", false, false⟩
theorem rule_889904a46535_9 (e : Evidence) :
    review check_889904a46535_9 e = .missing ↔ gap check_889904a46535_9 e :=
  gap_iff check_889904a46535_9 e
example : tests check_889904a46535_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第十八条（节选）　省、自治州、西宁市人民政府和海东地区行政公署的行政机构编制分配方案，在国家下达给本省的行政编制总额内，由省机构编制工作部门提出，
制定编制主体
-/
def check_889904a46535_18 : Rule := ⟨"省、自治州、西宁市人民政府和海东地区行政公署的行政机构编制分配方案，在国家下达给本省的行政编制总额内，", "省机构", .prepare, "编制工作部门提出", false, false⟩
theorem rule_889904a46535_18 (e : Evidence) :
    review check_889904a46535_18 e = .missing ↔ gap check_889904a46535_18 e :=
  gap_iff check_889904a46535_18 e
example : tests check_889904a46535_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第二十条（节选）　省人民政府行政机构之间的编制调整，由省机构编制工作部门提出方案后报省人民政府批准；
制定编制主体
-/
def check_889904a46535_20 : Rule := ⟨"省人民政府行政机构之间的编制调整，", "省机构", .prepare, "编制工作部门提出方案后报省人民政府批准", false, false⟩
theorem rule_889904a46535_20 (e : Evidence) :
    review check_889904a46535_20 e = .missing ↔ gap check_889904a46535_20 e :=
  gap_iff check_889904a46535_20 e
example : tests check_889904a46535_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第五条（节选）　设立人民代表大会常务委员会预算工作委员会的，由预算工作委员会协助财政经济委员会承担审查预算草案、预算调整方案、决算草案和监督预算执行、审计工作及审计查出问题整改情况等方面的具体工作。
办理管理主体
-/
def check_0da8de37db15_5 : Rule := ⟨"设立人民代表大会常务委员会预算工作委员会的，", "预算工作委员会协助财政经济委员会", .administer, "承担审查预算草案、预算调整方案、决算草案和监督预算执行、审计工作及审计查出问题整改情况等方面的具体工作", false, false⟩
theorem rule_0da8de37db15_5 (e : Evidence) :
    review check_0da8de37db15_5 e = .missing ↔ gap check_0da8de37db15_5 e :=
  gap_iff check_0da8de37db15_5 e
example : tests check_0da8de37db15_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第十二条（节选）　饮用水水源保护区的划定和调整，由有关市、县人民政府提出划定方案，
制定编制主体
-/
def check_138ffd036f79_12 : Rule := ⟨"饮用水水源保护区的划定和调整，", "有关市、县人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_138ffd036f79_12 (e : Evidence) :
    review check_138ffd036f79_12 e = .missing ↔ gap check_138ffd036f79_12 e :=
  gap_iff check_138ffd036f79_12 e
example : tests check_138ffd036f79_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
