import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第十七条（节选）　列入政府绿化工程范围的社会力量造林项目，经验收合格后，应当按照相关规定给予工程项目补贴；
依指定依据办理
-/
def check_9fe9c63433b4_17 : Rule := ⟨.basis, "列入政府绿化工程范围的社会力量造林项目，经验收合格后，", "按照相关规定", "给予工程项目补贴"⟩
theorem rule_9fe9c63433b4_17 (e : Evidence) :
    review check_9fe9c63433b4_17 e = .complete ↔ fulfilled check_9fe9c63433b4_17 e :=
  complete_iff check_9fe9c63433b4_17 e
example : tests check_9fe9c63433b4_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第十二条（节选）　业主应当依照法律、法规的规定履行义务。
依指定依据办理
-/
def check_704841aea4cf_12 : Rule := ⟨.basis, "业主", "依照法律、法规的规定", "履行义务"⟩
theorem rule_704841aea4cf_12 (e : Evidence) :
    review check_704841aea4cf_12 e = .complete ↔ fulfilled check_704841aea4cf_12 e :=
  complete_iff check_704841aea4cf_12 e
example : tests check_704841aea4cf_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第三十五条（节选）　实行政府指导价的，市人民政府发展和改革部门应当会同住房和城乡建设主管部门制定基准价和浮动幅度，
会同办理
-/
def check_704841aea4cf_35 : Rule := ⟨.joint, "实行政府指导价的，市人民政府发展和改革部门", "会同住房和城乡建设主管部门", "制定基准价和浮动幅度"⟩
theorem rule_704841aea4cf_35 (e : Evidence) :
    review check_704841aea4cf_35 e = .complete ↔ fulfilled check_704841aea4cf_35 e :=
  complete_iff check_704841aea4cf_35 e
example : tests check_704841aea4cf_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第二十条（节选）　对古树名木生长异常或者环境状况影响古树名木生长的，县（市、区）人民政府古树名木主管部门应当及时组织专业技术人员现场调查，
及时办理
-/
def check_b1187f136563_20 : Rule := ⟨.time, "对古树名木生长异常或者环境状况影响古树名木生长的，县（市、区）人民政府古树名木主管部门", "及时", "组织专业技术人员现场调查"⟩
theorem rule_b1187f136563_20 (e : Evidence) :
    review check_b1187f136563_20 e = .complete ↔ fulfilled check_b1187f136563_20 e :=
  complete_iff check_b1187f136563_20 e
example : tests check_b1187f136563_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第二十九条（节选）　因交通事故损坏城市绿化及设施的，公安机关交通管理部门应当及时通知城市绿化主管部门处理，
及时办理
-/
def check_a7dab256e405_29 : Rule := ⟨.time, "因交通事故损坏城市绿化及设施的，公安机关交通管理部门", "及时", "通知城市绿化主管部门处理"⟩
theorem rule_a7dab256e405_29 (e : Evidence) :
    review check_a7dab256e405_29 e = .complete ↔ fulfilled check_a7dab256e405_29 e :=
  complete_iff check_a7dab256e405_29 e
example : tests check_a7dab256e405_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文节选
第六条（节选）　管线单位应当及时向市政、规划管理部门报送工程竣工资料、变更图纸和技术资料备案。
及时办理
-/
def check_05e8330a2d58_6 : Rule := ⟨.time, "管线单位", "及时", "向市政、规划管理部门报送工程竣工资料、变更图纸和技术资料备案"⟩
theorem rule_05e8330a2d58_6 (e : Evidence) :
    review check_05e8330a2d58_6 e = .complete ↔ fulfilled check_05e8330a2d58_6 e :=
  complete_iff check_05e8330a2d58_6 e
example : tests check_05e8330a2d58_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第十三条（节选）　市、县（市、区）人民政府工业和信息化部门应当会同发展和改革、生态环境等部门组织开展工业固体废物综合利用评价，
会同办理
-/
def check_f4bb120028fc_13 : Rule := ⟨.joint, "市、县（市、区）人民政府工业和信息化部门", "会同发展和改革、生态环境等部门", "组织开展工业固体废物综合利用评价"⟩
theorem rule_f4bb120028fc_13 (e : Evidence) :
    review check_f4bb120028fc_13 e = .complete ↔ fulfilled check_f4bb120028fc_13 e :=
  complete_iff check_f4bb120028fc_13 e
example : tests check_f4bb120028fc_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第十五条（节选）　市、县（市、区）志愿服务管理机构应当会同有关部门对做出突出贡献的志愿者、志愿服务组织，
会同办理
-/
def check_7909668449e0_15 : Rule := ⟨.joint, "市、县（市、区）志愿服务管理机构", "会同有关部门", "对做出突出贡献的志愿者、志愿服务组织"⟩
theorem rule_7909668449e0_15 (e : Evidence) :
    review check_7909668449e0_15 e = .complete ↔ fulfilled check_7909668449e0_15 e :=
  complete_iff check_7909668449e0_15 e
example : tests check_7909668449e0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第六条（节选）　相关部门应当及时向规划主管部门、乡（镇）人民政府提供涉及违法建设的用地、规划、施工、房屋租赁备案、市场主体登记、消防许可等信息，
及时办理
-/
def check_100b8614b602_6 : Rule := ⟨.time, "相关部门", "及时", "向规划主管部门、乡（镇）人民政府提供涉及违法建设的用地、规划、施工、房屋租赁备案、市场主体登记、消防许可等信息"⟩
theorem rule_100b8614b602_6 (e : Evidence) :
    review check_100b8614b602_6 e = .complete ↔ fulfilled check_100b8614b602_6 e :=
  complete_iff check_100b8614b602_6 e
example : tests check_100b8614b602_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第九条（节选）　市、县（市、区）人民政府、乡（镇）人民政府、街道办事处应当向社会公布投诉、举报方式。
社会公开
-/
def check_100b8614b602_9 : Rule := ⟨.publicNotice, "市、县（市、区）人民政府、乡（镇）人民政府、街道办事处", "向社会", "公布投诉、举报方式"⟩
theorem rule_100b8614b602_9 (e : Evidence) :
    review check_100b8614b602_9 e = .complete ↔ fulfilled check_100b8614b602_9 e :=
  complete_iff check_100b8614b602_9 e
example : tests check_100b8614b602_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第二十三条（节选）　市、县（市、区）人民政府环境保护主管部门应当会同相关部门对现场使用的非道路移动机械排气污染状况等进行监督检查和现场检测，
会同办理
-/
def check_5b4100ec8d2b_23 : Rule := ⟨.joint, "市、县（市、区）人民政府环境保护主管部门", "会同相关部门", "对现场使用的非道路移动机械排气污染状况等进行监督检查和现场检测"⟩
theorem rule_5b4100ec8d2b_23 (e : Evidence) :
    review check_5b4100ec8d2b_23 e = .complete ↔ fulfilled check_5b4100ec8d2b_23 e :=
  complete_iff check_5b4100ec8d2b_23 e
example : tests check_5b4100ec8d2b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第十七条（节选）　市、县（市、区）人民政府水行政主管部门应当定期监测河道淤积情况，
周期办理
-/
def check_18b4a453138b_17 : Rule := ⟨.period, "市、县（市、区）人民政府水行政主管部门", "定期", "监测河道淤积情况"⟩
theorem rule_18b4a453138b_17 (e : Evidence) :
    review check_18b4a453138b_17 e = .complete ↔ fulfilled check_18b4a453138b_17 e :=
  complete_iff check_18b4a453138b_17 e
example : tests check_18b4a453138b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第十九条（节选）　市、县（市、区）人民政府水行政主管部门在开展河道日常巡查监管中，发现有水污染物排放情况的，应当及时向同级生态环境主管部门通报，
及时办理
-/
def check_18b4a453138b_19 : Rule := ⟨.time, "市、县（市、区）人民政府水行政主管部门在开展河道日常巡查监管中，发现有水污染物排放情况的，", "及时", "向同级生态环境主管部门通报"⟩
theorem rule_18b4a453138b_19 (e : Evidence) :
    review check_18b4a453138b_19 e = .complete ↔ fulfilled check_18b4a453138b_19 e :=
  complete_iff check_18b4a453138b_19 e
example : tests check_18b4a453138b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第六条（节选）　市、县（市、区）人民政府应当按照有关规定对符合条件的重点优抚对象、享受最低生活保障待遇和其他特困家庭等给予热费补贴。
依指定依据办理
-/
def check_a3c4bd92e616_6 : Rule := ⟨.basis, "市、县（市、区）人民政府", "按照有关规定", "对符合条件的重点优抚对象、享受最低生活保障待遇和其他特困家庭等给予热费补贴"⟩
theorem rule_a3c4bd92e616_6 (e : Evidence) :
    review check_a3c4bd92e616_6 e = .complete ↔ fulfilled check_a3c4bd92e616_6 e :=
  complete_iff check_a3c4bd92e616_6 e
example : tests check_a3c4bd92e616_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第二十条（节选）　供热价格需要调整的，价格主管部门应当会同供热行政主管部门按照规定程序提出意见，
会同办理
-/
def check_a3c4bd92e616_20 : Rule := ⟨.joint, "供热价格需要调整的，价格主管部门", "会同供热行政主管部门", "按照规定程序提出意见"⟩
theorem rule_a3c4bd92e616_20 (e : Evidence) :
    review check_a3c4bd92e616_20 e = .complete ↔ fulfilled check_a3c4bd92e616_20 e :=
  complete_iff check_a3c4bd92e616_20 e
example : tests check_a3c4bd92e616_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第四十七条（节选）　热用户室内供热设施发生故障，对公共安全和其他热用户的利益造成严重影响时，供热单位应当立即采取应急措施，
立即办理
-/
def check_a3c4bd92e616_47 : Rule := ⟨.time, "热用户室内供热设施发生故障，对公共安全和其他热用户的利益造成严重影响时，供热单位", "立即", "采取应急措施"⟩
theorem rule_a3c4bd92e616_47 (e : Evidence) :
    review check_a3c4bd92e616_47 e = .complete ↔ fulfilled check_a3c4bd92e616_47 e :=
  complete_iff check_a3c4bd92e616_47 e
example : tests check_a3c4bd92e616_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
