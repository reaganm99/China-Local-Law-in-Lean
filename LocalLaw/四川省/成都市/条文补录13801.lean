import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第二十九条（节选）　各类游乐项目必须公示安全须知。
适用语境与履行义务
-/
def check_150ddaea0c1c_29 : Rule :=
  ⟨"各类游乐项目", "各类游乐项目", "", "公示安全须知", .duty⟩
theorem rule_150ddaea0c1c_29 (e : Evidence) :
    review check_150ddaea0c1c_29 e = outcome check_150ddaea0c1c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_150ddaea0c1c_29.context = .yes ∧ e.party check_150ddaea0c1c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_150ddaea0c1c_29.action = .yes ∧ qualification check_150ddaea0c1c_29 e = .yes :=
  review_iff check_150ddaea0c1c_29 e
example : tests check_150ddaea0c1c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第三十二条（节选）　城乡规划主管部门应当在规划条件中明确规划许可的管理要素以及管理要求。
适用语境与履行义务
-/
def check_e8fa2328d344_32 : Rule :=
  ⟨"城乡规划主管部门", "城乡规划主管部门", "", "在规划条件中明确规划许可的管理要素以及管理要求", .duty⟩
theorem rule_e8fa2328d344_32 (e : Evidence) :
    review check_e8fa2328d344_32 e = outcome check_e8fa2328d344_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8fa2328d344_32.context = .yes ∧ e.party check_e8fa2328d344_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8fa2328d344_32.action = .yes ∧ qualification check_e8fa2328d344_32 e = .yes :=
  review_iff check_e8fa2328d344_32 e
example : tests check_e8fa2328d344_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第十四条（节选）　有条件的城市公共汽车主要站点应当设置盲文站牌或者语音提示电子站牌。
适用语境与履行义务
-/
def check_dcffcea8d02f_14 : Rule :=
  ⟨"有条件的城市公共汽车主要站点", "有条件的城市公共汽车主要站点", "", "设置盲文站牌或者语音提示电子站牌", .duty⟩
theorem rule_dcffcea8d02f_14 (e : Evidence) :
    review check_dcffcea8d02f_14 e = outcome check_dcffcea8d02f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcffcea8d02f_14.context = .yes ∧ e.party check_dcffcea8d02f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcffcea8d02f_14.action = .yes ∧ qualification check_dcffcea8d02f_14 e = .yes :=
  review_iff check_dcffcea8d02f_14 e
example : tests check_dcffcea8d02f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第四十八条（节选）　在青羊宫、杜甫草堂、武侯祠、华西坝、望江、皇城、暑袜北等历史文化风貌片区的核心保护区范围内，新建、改建、扩建建筑的高度，不得超过其范围内被认定为文物保护单位的建筑和历史建筑等保护主体高度的最高值。
适用语境与禁止行为
-/
def check_9bd4cf5abcf3_48 : Rule :=
  ⟨"在青羊宫、杜甫草堂、武侯祠、华西坝、望江、皇城、暑袜北等历史文化风貌片区的核心保护区范围内，新建、改建、扩建建筑的高度", "在青羊宫、杜甫草堂、武侯祠、华西坝、望江、皇城、暑袜北等历史文化风貌片区的核心保护区范围内，新建、改建、扩建建筑的高度", "", "超过其范围内被认定为文物保护单位的建筑和历史建筑等保护主体高度的最高值", .ban⟩
theorem rule_9bd4cf5abcf3_48 (e : Evidence) :
    review check_9bd4cf5abcf3_48 e = outcome check_9bd4cf5abcf3_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bd4cf5abcf3_48.context = .yes ∧ e.party check_9bd4cf5abcf3_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bd4cf5abcf3_48.action = .yes ∧ qualification check_9bd4cf5abcf3_48 e = .yes :=
  review_iff check_9bd4cf5abcf3_48 e
example : tests check_9bd4cf5abcf3_48 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第二十三条（节选）　有轨电车专用车道应当设置相应的专用车道标志、标线，并在必要路段进行物理隔离。
适用语境与履行义务
-/
def check_41d7b33bcc53_23 : Rule :=
  ⟨"有轨电车专用车道", "有轨电车专用车道", "", "设置相应的专用车道标志、标线，并在必要路段进行物理隔离", .duty⟩
theorem rule_41d7b33bcc53_23 (e : Evidence) :
    review check_41d7b33bcc53_23 e = outcome check_41d7b33bcc53_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_41d7b33bcc53_23.context = .yes ∧ e.party check_41d7b33bcc53_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41d7b33bcc53_23.action = .yes ∧ qualification check_41d7b33bcc53_23 e = .yes :=
  review_iff check_41d7b33bcc53_23 e
example : tests check_41d7b33bcc53_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第二十三条（节选）　在不影响正常通行、使用的情况下，生态环境主管部门及其他负有大气污染防治监督管理职责的部门根据各自职责范围，可以通过现场检查监测、遥感监测、摄像拍照等方式，对在用机动车和非道路移动机械的大气污染物排放状况进行监督抽测。
适用语境与选择办理
-/
def check_e5d34c41c2db_23 : Rule :=
  ⟨"在不影响正常通行、使用的情况下，生态环境主管部门及其他负有大气污染防治监督管理职责的部门根据各自职责范围", "在不影响正常通行、使用的情况下，生态环境主管部门及其他负有大气污染防治监督管理职责的部门根据各自职责范围", "", "通过现场检查监测、遥感监测、摄像拍照等方式，对在用机动车和非道路移动机械的大气污染物排放状况进行监督抽测", .choice⟩
theorem rule_e5d34c41c2db_23 (e : Evidence) :
    review check_e5d34c41c2db_23 e = outcome check_e5d34c41c2db_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5d34c41c2db_23.context = .yes ∧ e.party check_e5d34c41c2db_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5d34c41c2db_23.action = .yes ∧ qualification check_e5d34c41c2db_23 e = .yes :=
  review_iff check_e5d34c41c2db_23 e
example : tests check_e5d34c41c2db_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第二条（节选）　在本市行政区划范围内从事建筑垃圾排放、运输、消纳等处置活动的，应当遵守本条例。
适用语境与履行义务
-/
def check_56daf865b7ca_2 : Rule :=
  ⟨"在本市行政区划范围内从事建筑垃圾排放、运输、消纳等处置活动的", "在本市行政区划范围内从事建筑垃圾排放、运输、消纳等处置活动的", "", "遵守本条例", .duty⟩
theorem rule_56daf865b7ca_2 (e : Evidence) :
    review check_56daf865b7ca_2 e = outcome check_56daf865b7ca_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_56daf865b7ca_2.context = .yes ∧ e.party check_56daf865b7ca_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56daf865b7ca_2.action = .yes ∧ qualification check_56daf865b7ca_2 e = .yes :=
  review_iff check_56daf865b7ca_2 e
example : tests check_56daf865b7ca_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第十九条（节选）　新建房屋的结构安全管理档案应当包含《房屋使用安全信息说明书》。
适用语境与履行义务
-/
def check_fdf4e9e1e583_19 : Rule :=
  ⟨"新建房屋的结构安全管理档案", "新建房屋的结构安全管理档案", "", "包含《房屋使用安全信息说明书》", .duty⟩
theorem rule_fdf4e9e1e583_19 (e : Evidence) :
    review check_fdf4e9e1e583_19 e = outcome check_fdf4e9e1e583_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdf4e9e1e583_19.context = .yes ∧ e.party check_fdf4e9e1e583_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdf4e9e1e583_19.action = .yes ∧ qualification check_fdf4e9e1e583_19 e = .yes :=
  review_iff check_fdf4e9e1e583_19 e
example : tests check_fdf4e9e1e583_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
原文节选
第八条（节选）　驾驶摩托车应当持有准许驾驶该类型机动车驾驶证。
适用语境与履行义务
-/
def check_e4e65d7c4a9f_8 : Rule :=
  ⟨"驾驶摩托车", "驾驶摩托车", "", "持有准许驾驶该类型机动车驾驶证", .duty⟩
theorem rule_e4e65d7c4a9f_8 (e : Evidence) :
    review check_e4e65d7c4a9f_8 e = outcome check_e4e65d7c4a9f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4e65d7c4a9f_8.context = .yes ∧ e.party check_e4e65d7c4a9f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4e65d7c4a9f_8.action = .yes ∧ qualification check_e4e65d7c4a9f_8 e = .yes :=
  review_iff check_e4e65d7c4a9f_8 e
example : tests check_e4e65d7c4a9f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
原文节选
第十条（节选）　本规定第九条第一款规定以外的区域，所在地区（市）县人民政府可以根据本地实际情况，对摩托车的通行区域和时段进行规定并公布。
适用语境与选择办理
-/
def check_e4e65d7c4a9f_10 : Rule :=
  ⟨"本规定第九条第一款规定以外的区域", "所在地区（市）县人民政府", "", "根据本地实际情况，对摩托车的通行区域和时段进行规定并公布", .choice⟩
theorem rule_e4e65d7c4a9f_10 (e : Evidence) :
    review check_e4e65d7c4a9f_10 e = outcome check_e4e65d7c4a9f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4e65d7c4a9f_10.context = .yes ∧ e.party check_e4e65d7c4a9f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4e65d7c4a9f_10.action = .yes ∧ qualification check_e4e65d7c4a9f_10 e = .yes :=
  review_iff check_e4e65d7c4a9f_10 e
example : tests check_e4e65d7c4a9f_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第四条（节选）　对危害未成年人安全的行为，任何组织与个人都有权予以劝阻、制止或者向有关部门提出检举或控告。
适用语境与行使权利
-/
def check_999769ae7558_4 : Rule :=
  ⟨"对危害未成年人安全的行为", "任何组织与个人都", "", "予以劝阻、制止或者向有关部门提出检举或控告", .right⟩
theorem rule_999769ae7558_4 (e : Evidence) :
    review check_999769ae7558_4 e = outcome check_999769ae7558_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_4.context = .yes ∧ e.party check_999769ae7558_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_4.action = .yes ∧ qualification check_999769ae7558_4 e = .yes :=
  review_iff check_999769ae7558_4 e
example : tests check_999769ae7558_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第四十六条（节选）　受通知的居民委员会、村民委员会或者民政部门，应当协调其他部门或者个人妥善安置、照顾未成年人的日常生活。
适用语境与履行义务
-/
def check_999769ae7558_46 : Rule :=
  ⟨"受通知的居民委员会、村民委员会或者民政部门", "受通知的居民委员会、村民委员会或者民政部门", "", "协调其他部门或者个人妥善安置、照顾未成年人的日常生活", .duty⟩
theorem rule_999769ae7558_46 (e : Evidence) :
    review check_999769ae7558_46 e = outcome check_999769ae7558_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_46.context = .yes ∧ e.party check_999769ae7558_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_46.action = .yes ∧ qualification check_999769ae7558_46 e = .yes :=
  review_iff check_999769ae7558_46 e
example : tests check_999769ae7558_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第三十五条（节选）　城市建筑后退道路范围内一般不得设置临时停车场。
适用语境与禁止行为
-/
def check_7ec8d810156a_35 : Rule :=
  ⟨"城市建筑后退道路范围内一般", "城市建筑后退道路范围内一般", "", "设置临时停车场", .ban⟩
theorem rule_7ec8d810156a_35 (e : Evidence) :
    review check_7ec8d810156a_35 e = outcome check_7ec8d810156a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ec8d810156a_35.context = .yes ∧ e.party check_7ec8d810156a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ec8d810156a_35.action = .yes ∧ qualification check_7ec8d810156a_35 e = .yes :=
  review_iff check_7ec8d810156a_35 e
example : tests check_7ec8d810156a_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第九条（节选）　未明确统一管理人的，镇人民政府、街道办事处应当指导督促其予以明确。
适用语境与履行义务
-/
def check_1fe73089caaf_9 : Rule :=
  ⟨"未明确统一管理人的", "镇人民政府、街道办事处", "", "指导督促其予以明确", .duty⟩
theorem rule_1fe73089caaf_9 (e : Evidence) :
    review check_1fe73089caaf_9 e = outcome check_1fe73089caaf_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe73089caaf_9.context = .yes ∧ e.party check_1fe73089caaf_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe73089caaf_9.action = .yes ∧ qualification check_1fe73089caaf_9 e = .yes :=
  review_iff check_1fe73089caaf_9 e
example : tests check_1fe73089caaf_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第二十一条（节选）　不可移动文物、历史建筑、古树名木保护范围内的公园绿地不得进行地下空间商业开发。
适用语境与禁止行为
-/
def check_959632bbfd68_21 : Rule :=
  ⟨"不可移动文物、历史建筑、古树名木保护范围内的公园绿地", "不可移动文物、历史建筑、古树名木保护范围内的公园绿地", "", "进行地下空间商业开发", .ban⟩
theorem rule_959632bbfd68_21 (e : Evidence) :
    review check_959632bbfd68_21 e = outcome check_959632bbfd68_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_959632bbfd68_21.context = .yes ∧ e.party check_959632bbfd68_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_959632bbfd68_21.action = .yes ∧ qualification check_959632bbfd68_21 e = .yes :=
  review_iff check_959632bbfd68_21 e
example : tests check_959632bbfd68_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第九条（节选）　对经依法查处的违法建设，未经查处机关同意，任何单位和个人不得进场施工。
适用语境与禁止行为
-/
def check_f71d83d87f9e_9 : Rule :=
  ⟨"对经依法查处的违法建设，未经查处机关同意", "任何单位和个人", "", "进场施工", .ban⟩
theorem rule_f71d83d87f9e_9 (e : Evidence) :
    review check_f71d83d87f9e_9 e = outcome check_f71d83d87f9e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f71d83d87f9e_9.context = .yes ∧ e.party check_f71d83d87f9e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f71d83d87f9e_9.action = .yes ∧ qualification check_f71d83d87f9e_9 e = .yes :=
  review_iff check_f71d83d87f9e_9 e
example : tests check_f71d83d87f9e_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第二十条（节选）　灌区所在的区（市）县人民政府应当鼓励粮油、蔬菜规模化生产，划定、建设并保护好粮食生产功能区和重要农产品保护区，加强对路、渠、泵站等农业生产条件的管理和保护。
适用语境与履行义务
-/
def check_54ccddac04ca_20 : Rule :=
  ⟨"灌区所在的区（市）县人民政府", "灌区所在的区（市）县人民政府", "", "鼓励粮油、蔬菜规模化生产，划定、建设并保护好粮食生产功能区和重要农产品保护区，加强对路、渠、泵站等农业生产条件的管理和保护", .duty⟩
theorem rule_54ccddac04ca_20 (e : Evidence) :
    review check_54ccddac04ca_20 e = outcome check_54ccddac04ca_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_54ccddac04ca_20.context = .yes ∧ e.party check_54ccddac04ca_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54ccddac04ca_20.action = .yes ∧ qualification check_54ccddac04ca_20 e = .yes :=
  review_iff check_54ccddac04ca_20 e
example : tests check_54ccddac04ca_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
