import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第十五条（节选）　涉及特别重大事项的，由市人民政府办理。
办理管理主体
-/
def check_7c242b95790f_15 : Rule := ⟨"涉及特别重大事项的，", "市人民政府", .administer, "办理", false, false⟩
theorem rule_7c242b95790f_15 (e : Evidence) :
    review check_7c242b95790f_15 e = .missing ↔ gap check_7c242b95790f_15 e :=
  gap_iff check_7c242b95790f_15 e
example : tests check_7c242b95790f_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第三十五条（节选）　市人民代表大会常务委员会重点督办的代表建议、批评和意见，由市人民代表大会有关专门委员会负责重点督办，
办理管理主体
-/
def check_7c242b95790f_35 : Rule := ⟨"市人民代表大会常务委员会重点督办的代表建议、批评和意见，", "市人民代表大会有关专门委员会", .administer, "负责重点督办", false, false⟩
theorem rule_7c242b95790f_35 (e : Evidence) :
    review check_7c242b95790f_35 e = .missing ↔ gap check_7c242b95790f_35 e :=
  gap_iff check_7c242b95790f_35 e
example : tests check_7c242b95790f_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第二十二条（节选）　价格主管部门依法履行价格监督检查职责，具体价格监督检查工作由价格监督检查机构承担。
办理管理主体
-/
def check_236e3f1c5b66_22 : Rule := ⟨"价格主管部门依法履行价格监督检查职责，具体价格监督检查工作", "价格监督检查机构", .administer, "承担", false, false⟩
theorem rule_236e3f1c5b66_22 (e : Evidence) :
    review check_236e3f1c5b66_22 e = .missing ↔ gap check_236e3f1c5b66_22 e :=
  gap_iff check_236e3f1c5b66_22 e
example : tests check_236e3f1c5b66_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第九条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_9ebeece0cf03_9 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9ebeece0cf03_9 (e : Evidence) :
    review check_9ebeece0cf03_9 e = .missing ↔ gap check_9ebeece0cf03_9 e :=
  gap_iff check_9ebeece0cf03_9 e
example : tests check_9ebeece0cf03_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第五十条（节选）　供热温度测量的具体操作规范，由市供热行政主管部门和市计量行政主管部门规定。
制定编制主体
-/
def check_9ebeece0cf03_50 : Rule := ⟨"供热温度测量的具体操作规范，", "市供热行政主管部门和市计量行政主管部门", .prepare, "规定", false, false⟩
theorem rule_9ebeece0cf03_50 (e : Evidence) :
    review check_9ebeece0cf03_50 e = .missing ↔ gap check_9ebeece0cf03_50 e :=
  gap_iff check_9ebeece0cf03_50 e
example : tests check_9ebeece0cf03_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第二条（节选）　区（市）建成区的范围由区（市）人民政府公布。
公告发布主体
-/
def check_6c7afb5ef876_2 : Rule := ⟨"区（市）建成区的范围", "区（市）人民政府", .publish, "公布", false, false⟩
theorem rule_6c7afb5ef876_2 (e : Evidence) :
    review check_6c7afb5ef876_2 e = .missing ↔ gap check_6c7afb5ef876_2 e :=
  gap_iff check_6c7afb5ef876_2 e
example : tests check_6c7afb5ef876_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第十七条（节选）　市人民代表大会通过的地方性法规，由市人民代表大会常务委员会报省人民代表大会常务委员会批准。
决定审批主体
-/
def check_031b63057dbd_17 : Rule := ⟨"市人民代表大会通过的地方性法规，", "市人民代表大会常务委员会报省人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_031b63057dbd_17 (e : Evidence) :
    review check_031b63057dbd_17 e = .missing ↔ gap check_031b63057dbd_17 e :=
  gap_iff check_031b63057dbd_17 e
example : tests check_031b63057dbd_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第三十八条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_031b63057dbd_38 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_031b63057dbd_38 (e : Evidence) :
    review check_031b63057dbd_38 e = .missing ↔ gap check_031b63057dbd_38 e :=
  gap_iff check_031b63057dbd_38 e
example : tests check_031b63057dbd_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第十四条（节选）　区（市）人民政府认定的历史建筑和传统风貌建筑，由区（市）保护主管部门报市保护主管部门备案。
办理管理主体
-/
def check_be1e75f810e4_14 : Rule := ⟨"区（市）人民政府认定的历史建筑和传统风貌建筑，", "区（市）保护主管部门报市保护主管部门", .administer, "备案", false, false⟩
theorem rule_be1e75f810e4_14 (e : Evidence) :
    review check_be1e75f810e4_14 e = .missing ↔ gap check_be1e75f810e4_14 e :=
  gap_iff check_be1e75f810e4_14 e
example : tests check_be1e75f810e4_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第八条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_a5073362bb07_8 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_a5073362bb07_8 (e : Evidence) :
    review check_a5073362bb07_8 e = .missing ↔ gap check_a5073362bb07_8 e :=
  gap_iff check_a5073362bb07_8 e
example : tests check_a5073362bb07_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第四十五条（节选）　房屋征收评估的具体办法，由市房屋征收部门依法制定。
制定编制主体
-/
def check_a5073362bb07_45 : Rule := ⟨"房屋征收评估的具体办法，", "市房屋征收部门", .prepare, "制定", true, false⟩
theorem rule_a5073362bb07_45 (e : Evidence) :
    review check_a5073362bb07_45 e = .missing ↔ gap check_a5073362bb07_45 e :=
  gap_iff check_a5073362bb07_45 e
example : tests check_a5073362bb07_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第五十条（节选）　本市市区的房屋搬迁补助费、临时过渡补助费、停产停业损失补偿金标准和奖励办法由市人民政府制定。
制定编制主体
-/
def check_a5073362bb07_50 : Rule := ⟨"本市市区的房屋搬迁补助费、临时过渡补助费、停产停业损失补偿金标准和奖励办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_a5073362bb07_50 (e : Evidence) :
    review check_a5073362bb07_50 e = .missing ↔ gap check_a5073362bb07_50 e :=
  gap_iff check_a5073362bb07_50 e
example : tests check_a5073362bb07_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第十五条（节选）　楼群、建筑物的命名和更名，由建设单位、产权所有人或有关主管部门提出意见，
制定编制主体
-/
def check_757790bf5f3e_15 : Rule := ⟨"楼群、建筑物的命名和更名，", "建设单位、产权所有人或有关主管部门", .prepare, "提出意见", false, false⟩
theorem rule_757790bf5f3e_15 (e : Evidence) :
    review check_757790bf5f3e_15 e = .missing ↔ gap check_757790bf5f3e_15 e :=
  gap_iff check_757790bf5f3e_15 e
example : tests check_757790bf5f3e_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第四条（节选）　城乡规划委员会和历史文化名城保护委员会的组织形式、职能和工作制度，由市人民政府规定。
制定编制主体
-/
def check_01de1bcc0d36_4 : Rule := ⟨"城乡规划委员会和历史文化名城保护委员会的组织形式、职能和工作制度，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_01de1bcc0d36_4 (e : Evidence) :
    review check_01de1bcc0d36_4 e = .missing ↔ gap check_01de1bcc0d36_4 e :=
  gap_iff check_01de1bcc0d36_4 e
example : tests check_01de1bcc0d36_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第九条（节选）　综合防灾、综合交通、基础设施、公共服务设施、绿地系统、河湖水系、地下空间等专项规划，由城乡规划主管部门、相关主管部门组织编制，
组织实施主体
-/
def check_01de1bcc0d36_9 : Rule := ⟨"综合防灾、综合交通、基础设施、公共服务设施、绿地系统、河湖水系、地下空间等专项规划，", "城乡规划主管部门、相关主管部门", .organize, "组织编制", false, false⟩
theorem rule_01de1bcc0d36_9 (e : Evidence) :
    review check_01de1bcc0d36_9 e = .missing ↔ gap check_01de1bcc0d36_9 e :=
  gap_iff check_01de1bcc0d36_9 e
example : tests check_01de1bcc0d36_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第五十七条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_01de1bcc0d36_57 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_01de1bcc0d36_57 (e : Evidence) :
    review check_01de1bcc0d36_57 e = .missing ↔ gap check_01de1bcc0d36_57 e :=
  gap_iff check_01de1bcc0d36_57 e
example : tests check_01de1bcc0d36_57 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第十三条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_4b8f453a6c21_13 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_4b8f453a6c21_13 (e : Evidence) :
    review check_4b8f453a6c21_13 e = .missing ↔ gap check_4b8f453a6c21_13 e :=
  gap_iff check_4b8f453a6c21_13 e
example : tests check_4b8f453a6c21_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第二十七条（节选）　凡出租的公有房屋及其附属设备的自然损坏，由出租单位负责维修，
办理管理主体
-/
def check_4b8f453a6c21_27 : Rule := ⟨"凡出租的公有房屋及其附属设备的自然损坏，", "出租单位", .administer, "负责维修", false, false⟩
theorem rule_4b8f453a6c21_27 (e : Evidence) :
    review check_4b8f453a6c21_27 e = .missing ↔ gap check_4b8f453a6c21_27 e :=
  gap_iff check_4b8f453a6c21_27 e
example : tests check_4b8f453a6c21_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第三十八条（节选）　本暂行办法在具体应用中的问题，由青岛市房产管理局负责解释。
办理管理主体
-/
def check_4b8f453a6c21_38 : Rule := ⟨"本暂行办法在具体应用中的问题，", "青岛市房产管理局", .administer, "负责解释", false, false⟩
theorem rule_4b8f453a6c21_38 (e : Evidence) :
    review check_4b8f453a6c21_38 e = .missing ↔ gap check_4b8f453a6c21_38 e :=
  gap_iff check_4b8f453a6c21_38 e
example : tests check_4b8f453a6c21_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第二十六条（节选）　未实行物业管理的，由街道办事处负责；
办理管理主体
-/
def check_12abdb80a507_26 : Rule := ⟨"未实行物业管理的，", "街道办事处", .administer, "负责", false, false⟩
theorem rule_12abdb80a507_26 (e : Evidence) :
    review check_12abdb80a507_26 e = .missing ↔ gap check_12abdb80a507_26 e :=
  gap_iff check_12abdb80a507_26 e
example : tests check_12abdb80a507_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第七条（节选）　教师职务设置的标准,由教育行政部门制定。
制定编制主体
-/
def check_95d79d4d917f_7 : Rule := ⟨"教师职务设置的标准,", "教育行政部门", .prepare, "制定", false, false⟩
theorem rule_95d79d4d917f_7 (e : Evidence) :
    review check_95d79d4d917f_7 e = .missing ↔ gap check_95d79d4d917f_7 e :=
  gap_iff check_95d79d4d917f_7 e
example : tests check_95d79d4d917f_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第三条（节选）　崂山风景名胜区管理委员会的组织形式、职能和工作制度由市人民政府规定。
制定编制主体
-/
def check_2825c2053589_3 : Rule := ⟨"崂山风景名胜区管理委员会的组织形式、职能和工作制度", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_2825c2053589_3 (e : Evidence) :
    review check_2825c2053589_3 e = .missing ↔ gap check_2825c2053589_3 e :=
  gap_iff check_2825c2053589_3 e
example : tests check_2825c2053589_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第五条（节选）　同一法律、法规涉及人民政府所属两个以上工作部门，需要明确职责的，由人民政府依法确定。
决定审批主体
-/
def check_10df6be815cc_5 : Rule := ⟨"同一法律、法规涉及人民政府所属两个以上工作部门，需要明确职责的，", "人民政府", .decide, "确定", true, false⟩
theorem rule_10df6be815cc_5 (e : Evidence) :
    review check_10df6be815cc_5 e = .missing ↔ gap check_10df6be815cc_5 e :=
  gap_iff check_10df6be815cc_5 e
example : tests check_10df6be815cc_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第十条（节选）　执法责任制工作的考核办法，由人民政府、人民法院、人民检察院制定，
制定编制主体
-/
def check_10df6be815cc_10 : Rule := ⟨"执法责任制工作的考核办法，", "人民政府、人民法院、人民检察院", .prepare, "制定", false, false⟩
theorem rule_10df6be815cc_10 (e : Evidence) :
    review check_10df6be815cc_10 e = .missing ↔ gap check_10df6be815cc_10 e :=
  gap_iff check_10df6be815cc_10 e
example : tests check_10df6be815cc_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第三条（节选）　市、区（市）爱国卫生运动委员会在本级人民政府领导下，组织、指导和协调本行政区域内的控制吸烟工作，日常工作由爱国卫生运动委员会办公室负责。
办理管理主体
-/
def check_21266bedeb7d_3 : Rule := ⟨"市、区（市）爱国卫生运动委员会在本级人民政府领导下，组织、指导和协调本行政区域内的控制吸烟工作，日常工作", "爱国卫生运动委员会办公室", .administer, "负责", false, false⟩
theorem rule_21266bedeb7d_3 (e : Evidence) :
    review check_21266bedeb7d_3 e = .missing ↔ gap check_21266bedeb7d_3 e :=
  gap_iff check_21266bedeb7d_3 e
example : tests check_21266bedeb7d_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第十条（节选）　综合档案馆的设置,由市或区(市)档案行政管理部门提出意见,报同级人民政府批准。
制定编制主体
-/
def check_51c366a4ef51_10 : Rule := ⟨"综合档案馆的设置,", "市或区(市)档案行政管理部门", .prepare, "提出意见,报同级人民政府批准", false, false⟩
theorem rule_51c366a4ef51_10 (e : Evidence) :
    review check_51c366a4ef51_10 e = .missing ↔ gap check_51c366a4ef51_10 e :=
  gap_iff check_51c366a4ef51_10 e
example : tests check_51c366a4ef51_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第二十四条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_f571ba7bf12b_24 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_f571ba7bf12b_24 (e : Evidence) :
    review check_f571ba7bf12b_24 e = .missing ↔ gap check_f571ba7bf12b_24 e :=
  gap_iff check_f571ba7bf12b_24 e
example : tests check_f571ba7bf12b_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第十一条（节选）　大沽河、小沽河河道整治，由市大沽河管理机构组织实施，
组织实施主体
-/
def check_a4849ce809c9_11 : Rule := ⟨"大沽河、小沽河河道整治，", "市大沽河管理机构", .organize, "组织实施", false, false⟩
theorem rule_a4849ce809c9_11 (e : Evidence) :
    review check_a4849ce809c9_11 e = .missing ↔ gap check_a4849ce809c9_11 e :=
  gap_iff check_a4849ce809c9_11 e
example : tests check_a4849ce809c9_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第十四条（节选）　河道整治需要新增建设用地的，由当地自然资源和规划主管部门依法办理用地手续。
办理管理主体
-/
def check_a4849ce809c9_14 : Rule := ⟨"河道整治需要新增建设用地的，", "当地自然资源和规划主管部门", .administer, "办理用地手续", true, false⟩
theorem rule_a4849ce809c9_14 (e : Evidence) :
    review check_a4849ce809c9_14 e = .missing ↔ gap check_a4849ce809c9_14 e :=
  gap_iff check_a4849ce809c9_14 e
example : tests check_a4849ce809c9_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第三十条（节选）　跨区（市）河道实行行政区界上下游水体断面水质交接责任制，纳入区（市）人民政府环境保护责任目标，具体由市生态环境主管部门组织实施。
组织实施主体
-/
def check_a4849ce809c9_30 : Rule := ⟨"跨区（市）河道实行行政区界上下游水体断面水质交接责任制，纳入区（市）人民政府环境保护责任目标，具体", "市生态环境主管部门", .organize, "组织实施", false, false⟩
theorem rule_a4849ce809c9_30 (e : Evidence) :
    review check_a4849ce809c9_30 e = .missing ↔ gap check_a4849ce809c9_30 e :=
  gap_iff check_a4849ce809c9_30 e
example : tests check_a4849ce809c9_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第十四条（节选）　补偿办法由市人民政府制定。
制定编制主体
-/
def check_0072a0012f50_14 : Rule := ⟨"补偿办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_0072a0012f50_14 (e : Evidence) :
    review check_0072a0012f50_14 e = .missing ↔ gap check_0072a0012f50_14 e :=
  gap_iff check_0072a0012f50_14 e
example : tests check_0072a0012f50_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第十五条（节选）　协商不成的,由市人民政府处理。
办理管理主体
-/
def check_0072a0012f50_15 : Rule := ⟨"协商不成的,", "市人民政府", .administer, "处理", false, false⟩
theorem rule_0072a0012f50_15 (e : Evidence) :
    review check_0072a0012f50_15 e = .missing ↔ gap check_0072a0012f50_15 e :=
  gap_iff check_0072a0012f50_15 e
example : tests check_0072a0012f50_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第三十条（节选）　具体管理办法由市人民政府规定。
制定编制主体
-/
def check_0072a0012f50_30 : Rule := ⟨"具体管理办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_0072a0012f50_30 (e : Evidence) :
    review check_0072a0012f50_30 e = .missing ↔ gap check_0072a0012f50_30 e :=
  gap_iff check_0072a0012f50_30 e
example : tests check_0072a0012f50_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第四十七条（节选）　燃气安全事故由市、区（市）人民政府组织相关部门进行调查处理。
组织实施主体
-/
def check_802428894222_47 : Rule := ⟨"燃气安全事故", "市、区（市）人民政府", .organize, "组织相关部门进行调查处理", false, false⟩
theorem rule_802428894222_47 (e : Evidence) :
    review check_802428894222_47 e = .missing ↔ gap check_802428894222_47 e :=
  gap_iff check_802428894222_47 e
example : tests check_802428894222_47 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第五十条（节选）　前期物业服务合同生效之日至出售房屋交付之日当月发生的物业费，由建设单位承担。
办理管理主体
-/
def check_8eaa158c8689_50 : Rule := ⟨"前期物业服务合同生效之日至出售房屋交付之日当月发生的物业费，", "建设单位", .administer, "承担", false, false⟩
theorem rule_8eaa158c8689_50 (e : Evidence) :
    review check_8eaa158c8689_50 e = .missing ↔ gap check_8eaa158c8689_50 e :=
  gap_iff check_8eaa158c8689_50 e
example : tests check_8eaa158c8689_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第八十条（节选）　业主大会成立前的物业管理，由居（村）民委员会组织实施。
组织实施主体
-/
def check_8eaa158c8689_80 : Rule := ⟨"业主大会成立前的物业管理，", "居（村）民委员会", .organize, "组织实施", false, false⟩
theorem rule_8eaa158c8689_80 (e : Evidence) :
    review check_8eaa158c8689_80 e = .missing ↔ gap check_8eaa158c8689_80 e :=
  gap_iff check_8eaa158c8689_80 e
example : tests check_8eaa158c8689_80 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第二十九条（节选）　具体办法由市、区（市）人民政府制定。
制定编制主体
-/
def check_7b4a8b7eb0a5_29 : Rule := ⟨"具体办法", "市、区（市）人民政府", .prepare, "制定", false, false⟩
theorem rule_7b4a8b7eb0a5_29 (e : Evidence) :
    review check_7b4a8b7eb0a5_29 e = .missing ↔ gap check_7b4a8b7eb0a5_29 e :=
  gap_iff check_7b4a8b7eb0a5_29 e
example : tests check_7b4a8b7eb0a5_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第十条（节选）　胶州湾保护委员会的组织形式、职能和工作制度，由市人民政府规定。
制定编制主体
-/
def check_d42550b1628a_10 : Rule := ⟨"胶州湾保护委员会的组织形式、职能和工作制度，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_d42550b1628a_10 (e : Evidence) :
    review check_d42550b1628a_10 e = .missing ↔ gap check_d42550b1628a_10 e :=
  gap_iff check_d42550b1628a_10 e
example : tests check_d42550b1628a_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第三十八条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_d42550b1628a_38 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_d42550b1628a_38 (e : Evidence) :
    review check_d42550b1628a_38 e = .missing ↔ gap check_d42550b1628a_38 e :=
  gap_iff check_d42550b1628a_38 e
example : tests check_d42550b1628a_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
