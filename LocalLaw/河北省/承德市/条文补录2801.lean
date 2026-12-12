import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第八条（节选）　市、县级人民政府及其相关部门、新闻媒体、群团组织等应当加强对乡村旅游的宣传推介，
加强工作力度核对
-/
def check_3a90b009dca9_8 : Rule := ⟨"市、县级人民政府及其相关部门、新闻媒体、群团组织等", .strengthen, "加强", "对乡村旅游的宣传推介"⟩
theorem rule_3a90b009dca9_8 (e : Evidence) :
    review check_3a90b009dca9_8 e = .met ↔ fulfilled check_3a90b009dca9_8 e :=
  met_iff check_3a90b009dca9_8 e
example : tests check_3a90b009dca9_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第十九条（节选）　市、县级人民政府应当支持康养产业发展，
支持职责核对
-/
def check_3a90b009dca9_19 : Rule := ⟨"市、县级人民政府", .assistance, "支持", "康养产业发展"⟩
theorem rule_3a90b009dca9_19 (e : Evidence) :
    review check_3a90b009dca9_19 e = .met ↔ fulfilled check_3a90b009dca9_19 e :=
  met_iff check_3a90b009dca9_19 e
example : tests check_3a90b009dca9_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第二十二条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_76f97ed2bf2d_22 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_76f97ed2bf2d_22 (e : Evidence) :
    review check_76f97ed2bf2d_22 e = .met ↔ fulfilled check_76f97ed2bf2d_22 e :=
  met_iff check_76f97ed2bf2d_22 e
example : tests check_76f97ed2bf2d_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第三十三条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_76f97ed2bf2d_33 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_76f97ed2bf2d_33 (e : Evidence) :
    review check_76f97ed2bf2d_33 e = .met ↔ fulfilled check_76f97ed2bf2d_33 e :=
  met_iff check_76f97ed2bf2d_33 e
example : tests check_76f97ed2bf2d_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第三十四条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_76f97ed2bf2d_34 : Rule := ⟨"常务委员会会议审议法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_76f97ed2bf2d_34 (e : Evidence) :
    review check_76f97ed2bf2d_34 e = .met ↔ fulfilled check_76f97ed2bf2d_34 e :=
  met_iff check_76f97ed2bf2d_34 e
example : tests check_76f97ed2bf2d_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第六条（节选）　各级人民政府及其有关部门，村民委员会、居民委员会、新闻媒体、学校、幼儿园等，应当加强土壤污染防治宣传和教育，
加强工作力度核对
-/
def check_4d5eaad957ba_6 : Rule := ⟨"各级人民政府及其有关部门，村民委员会、居民委员会、新闻媒体、学校、幼儿园等，", .strengthen, "加强", "土壤污染防治宣传和教育"⟩
theorem rule_4d5eaad957ba_6 (e : Evidence) :
    review check_4d5eaad957ba_6 e = .met ↔ fulfilled check_4d5eaad957ba_6 e :=
  met_iff check_4d5eaad957ba_6 e
example : tests check_4d5eaad957ba_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第二十九条（节选）　被检查者应当配合检查工作，
配合职责核对
-/
def check_4d5eaad957ba_29 : Rule := ⟨"被检查者", .assistance, "配合", "检查工作"⟩
theorem rule_4d5eaad957ba_29 (e : Evidence) :
    review check_4d5eaad957ba_29 e = .met ↔ fulfilled check_4d5eaad957ba_29 e :=
  met_iff check_4d5eaad957ba_29 e
example : tests check_4d5eaad957ba_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第三十条（节选）　市、县级人民政府生态环境主管部门应当会同农业农村、自然资源和规划、住房城乡建设、水务、卫生健康、林业和草原等主管部门利用土壤环境监测、农产品质量检测、耕地质量监测、污染源排放、土地利用现状等相关数据，
会同职责核对
-/
def check_4d5eaad957ba_30 : Rule := ⟨"市、县级人民政府生态环境主管部门", .coordination, "会同", "农业农村、自然资源和规划、住房城乡建设、水务、卫生健康、林业和草原等主管部门利用土壤环境监测、农产品质量检测、耕地质量监测、污染源排放、土地利用现状等相关数据"⟩
theorem rule_4d5eaad957ba_30 (e : Evidence) :
    review check_4d5eaad957ba_30 e = .met ↔ fulfilled check_4d5eaad957ba_30 e :=
  met_iff check_4d5eaad957ba_30 e
example : tests check_4d5eaad957ba_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第四十一条（节选）　街道办事处、乡镇人民政府应当协助配合政府各有关部门做好物业管理区域内的监督检查工作；
协助职责核对
-/
def check_cde8c0d8a177_41 : Rule := ⟨"街道办事处、乡镇人民政府", .assistance, "协助", "配合政府各有关部门做好物业管理区域内的监督检查工作"⟩
theorem rule_cde8c0d8a177_41 (e : Evidence) :
    review check_cde8c0d8a177_41 e = .met ↔ fulfilled check_cde8c0d8a177_41 e :=
  met_iff check_cde8c0d8a177_41 e
example : tests check_cde8c0d8a177_41 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第二十七条（节选）　司法行政部门应当指导乡镇人民政府、街道办事处、村民委员会、居民委员会加强人民调解组织建设，
指导职责核对
-/
def check_c6a337a87b6d_27 : Rule := ⟨"司法行政部门", .assistance, "指导", "乡镇人民政府、街道办事处、村民委员会、居民委员会加强人民调解组织建设"⟩
theorem rule_c6a337a87b6d_27 (e : Evidence) :
    review check_c6a337a87b6d_27 e = .met ↔ fulfilled check_c6a337a87b6d_27 e :=
  met_iff check_c6a337a87b6d_27 e
example : tests check_c6a337a87b6d_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第三十五条（节选）　市、县级人民政府及其相关部门、乡镇人民政府、街道办事处应当加强网格员队伍建设，
加强工作力度核对
-/
def check_c6a337a87b6d_35 : Rule := ⟨"市、县级人民政府及其相关部门、乡镇人民政府、街道办事处", .strengthen, "加强", "网格员队伍建设"⟩
theorem rule_c6a337a87b6d_35 (e : Evidence) :
    review check_c6a337a87b6d_35 e = .met ↔ fulfilled check_c6a337a87b6d_35 e :=
  met_iff check_c6a337a87b6d_35 e
example : tests check_c6a337a87b6d_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第十九条（节选）　市、县（市、区）人民政府应当鼓励推行清洁运输方式，
鼓励职责核对
-/
def check_6aecc2db863b_19 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "鼓励", "推行清洁运输方式"⟩
theorem rule_6aecc2db863b_19 (e : Evidence) :
    review check_6aecc2db863b_19 e = .met ↔ fulfilled check_6aecc2db863b_19 e :=
  met_iff check_6aecc2db863b_19 e
example : tests check_6aecc2db863b_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第九条（节选）　报刊、广播、电视、网络等媒体应当加强老年人权益保障法律、法规和养老服务政策公益宣传，
加强工作力度核对
-/
def check_20d0fb88607a_9 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "老年人权益保障法律、法规和养老服务政策公益宣传"⟩
theorem rule_20d0fb88607a_9 (e : Evidence) :
    review check_20d0fb88607a_9 e = .met ↔ fulfilled check_20d0fb88607a_9 e :=
  met_iff check_20d0fb88607a_9 e
example : tests check_20d0fb88607a_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第二十一条（节选）　村民委员会、居民委员会应当协助对本区域内老年人的健康状况、家庭情况和服务需求等进行调查；
协助职责核对
-/
def check_20d0fb88607a_21 : Rule := ⟨"村民委员会、居民委员会", .assistance, "协助", "对本区域内老年人的健康状况、家庭情况和服务需求等进行调查"⟩
theorem rule_20d0fb88607a_21 (e : Evidence) :
    review check_20d0fb88607a_21 e = .met ↔ fulfilled check_20d0fb88607a_21 e :=
  met_iff check_20d0fb88607a_21 e
example : tests check_20d0fb88607a_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当统筹规划旅游景区、游客集散中心等场所停车场的建设和运营，
统筹职责核对
-/
def check_6c421be4ed2c_21 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "规划旅游景区、游客集散中心等场所停车场的建设和运营"⟩
theorem rule_6c421be4ed2c_21 (e : Evidence) :
    review check_6c421be4ed2c_21 e = .met ↔ fulfilled check_6c421be4ed2c_21 e :=
  met_iff check_6c421be4ed2c_21 e
example : tests check_6c421be4ed2c_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处、社区应当协助地方人民政府及有关部门做好本辖区内的停车场管理工作。
协助职责核对
-/
def check_7715a93d7ca0_6 : Rule := ⟨"乡（镇）人民政府、街道办事处、社区", .assistance, "协助", "地方人民政府及有关部门做好本辖区内的停车场管理工作"⟩
theorem rule_7715a93d7ca0_6 (e : Evidence) :
    review check_7715a93d7ca0_6 e = .met ↔ fulfilled check_7715a93d7ca0_6 e :=
  met_iff check_7715a93d7ca0_6 e
example : tests check_7715a93d7ca0_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第十一条（节选）　各级林长应当组织领导责任区域林草资源保护发展工作，
组织职责核对
-/
def check_b1d9a93b99b6_11 : Rule := ⟨"各级林长", .coordination, "组织", "领导责任区域林草资源保护发展工作"⟩
theorem rule_b1d9a93b99b6_11 (e : Evidence) :
    review check_b1d9a93b99b6_11 e = .met ↔ fulfilled check_b1d9a93b99b6_11 e :=
  met_iff check_b1d9a93b99b6_11 e
example : tests check_b1d9a93b99b6_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第二十一条（节选）　选矿业应当加强污水和尾矿的处理，
加强工作力度核对
-/
def check_29d50d881d55_21 : Rule := ⟨"选矿业", .strengthen, "加强", "污水和尾矿的处理"⟩
theorem rule_29d50d881d55_21 (e : Evidence) :
    review check_29d50d881d55_21 e = .met ↔ fulfilled check_29d50d881d55_21 e :=
  met_iff check_29d50d881d55_21 e
example : tests check_29d50d881d55_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第十四条（节选）　市、县（市、区）人民政府应当推进城市公厕、旅游景区（点）公厕改造升级和农村户用卫生厕所建设改造，
推进职责核对
-/
def check_aab4eb1745e5_14 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "城市公厕、旅游景区（点）公厕改造升级和农村户用卫生厕所建设改造"⟩
theorem rule_aab4eb1745e5_14 (e : Evidence) :
    review check_aab4eb1745e5_14 e = .met ↔ fulfilled check_aab4eb1745e5_14 e :=
  met_iff check_aab4eb1745e5_14 e
example : tests check_aab4eb1745e5_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第七条（节选）　市、县级人民政府及有关部门、乡镇人民政府、街道办事处应当组织开展多种形式的节水宣传教育和知识普及活动，
组织开展职责核对
-/
def check_3a026e843f07_7 : Rule := ⟨"市、县级人民政府及有关部门、乡镇人民政府、街道办事处", .combined, "组织开展", "多种形式的节水宣传教育和知识普及活动"⟩
theorem rule_3a026e843f07_7 (e : Evidence) :
    review check_3a026e843f07_7 e = .met ↔ fulfilled check_3a026e843f07_7 e :=
  met_iff check_3a026e843f07_7 e
example : tests check_3a026e843f07_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
