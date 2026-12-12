import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第四十五条（节选）　市、县级人才工作综合主管部门以及相关部门，应当加强对人才政策实施情况的监督检查，并组织社会相关方面代表进行社会监督，
并列行为核对
-/
def check_39923fbda589_45 : Rule := ⟨"市、县级人才工作综合主管部门以及相关部门，", "加强对人才政策实施情况的监督检查", .none, "组织社会相关方面代表进行社会监督"⟩
theorem rule_39923fbda589_45 (e : Evidence) :
    review check_39923fbda589_45 e = .met ↔ fulfilled check_39923fbda589_45 e :=
  met_iff check_39923fbda589_45 e
example : tests check_39923fbda589_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第三十条（节选）　申请人申请办理实行容缺受理的行政许可事项,主要申请材料齐全且符合法定形式的,行政审批部门应当先予受理,并当场一次性告知申请人需要补齐的材料、时限等。
并列时效核对
-/
def check_cc0a9c3d7703_30 : Rule := ⟨"申请人申请办理实行容缺受理的行政许可事项,主要申请材料齐全且符合法定形式的,行政审批部门", "先予受理,", .timing "当场", "一次性告知申请人需要补齐的材料、时限等"⟩
theorem rule_cc0a9c3d7703_30 (e : Evidence) :
    review check_cc0a9c3d7703_30 e = .met ↔ fulfilled check_cc0a9c3d7703_30 e :=
  met_iff check_cc0a9c3d7703_30 e
example : tests check_cc0a9c3d7703_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第三十四条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_9c707c404940_34 : Rule := ⟨"列入市人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_9c707c404940_34 (e : Evidence) :
    review check_9c707c404940_34 e = .met ↔ fulfilled check_9c707c404940_34 e :=
  met_iff check_9c707c404940_34 e
example : tests check_9c707c404940_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第七十一条（节选）　法规生效施行后，相关上位法发生变更的，法规的原起草责任单位应当在新的上位法生效施行前，完成相关法规的清理工作，并向常务委员会法制工作机构提交清理结果的报告。
并列行为核对
-/
def check_9c707c404940_71 : Rule := ⟨"法规生效施行后，相关上位法发生变更的，法规的原起草责任单位", "在新的上位法生效施行前，完成相关法规的清理工作", .none, "向常务委员会法制工作机构提交清理结果的报告"⟩
theorem rule_9c707c404940_71 (e : Evidence) :
    review check_9c707c404940_71 e = .met ↔ fulfilled check_9c707c404940_71 e :=
  met_iff check_9c707c404940_71 e
example : tests check_9c707c404940_71 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第十七条（节选）　城市管理综合行政执法部门收到其他行政主管部门移送的有关材料后，应当予以登记、复核，并对违法事实调查核实，
并列行为核对
-/
def check_9a37abb5fb9a_17 : Rule := ⟨"城市管理综合行政执法部门收到其他行政主管部门移送的有关材料后，", "予以登记、复核", .none, "对违法事实调查核实"⟩
theorem rule_9a37abb5fb9a_17 (e : Evidence) :
    review check_9a37abb5fb9a_17 e = .met ↔ fulfilled check_9a37abb5fb9a_17 e :=
  met_iff check_9a37abb5fb9a_17 e
example : tests check_9a37abb5fb9a_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第五十条（节选）　储油（气）库、加油（气）站及油（气）罐车应当安装油气回收设施，并保证油气回收设施正常运行。
并列行为核对
-/
def check_685506ab50f3_50 : Rule := ⟨"储油（气）库、加油（气）站及油（气）罐车", "安装油气回收设施", .none, "保证油气回收设施正常运行"⟩
theorem rule_685506ab50f3_50 (e : Evidence) :
    review check_685506ab50f3_50 e = .met ↔ fulfilled check_685506ab50f3_50 e :=
  met_iff check_685506ab50f3_50 e
example : tests check_685506ab50f3_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第三十条（节选）　因建设需要临时开挖或截断学校、幼儿园门前道路的，建设单位办理审批手续前应当通报有关学校、幼儿园，并采取相应措施，
并列行为核对
-/
def check_cf6832bcf45d_30 : Rule := ⟨"因建设需要临时开挖或截断学校、幼儿园门前道路的，建设单位办理审批手续前", "通报有关学校、幼儿园", .none, "采取相应措施"⟩
theorem rule_cf6832bcf45d_30 (e : Evidence) :
    review check_cf6832bcf45d_30 e = .met ↔ fulfilled check_cf6832bcf45d_30 e :=
  met_iff check_cf6832bcf45d_30 e
example : tests check_cf6832bcf45d_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第十三条（节选）　窨井盖行业主管部门和机构应当督促相关窨井盖维护管理责任主体建立完善窨井盖电子档案，统计窨井盖位置信息、产权归属、设备编码、运行状态等信息，并将相关数据汇集至市级公共数据平台，
并列行为核对
-/
def check_3ebe4c897f91_13 : Rule := ⟨"窨井盖行业主管部门和机构", "督促相关窨井盖维护管理责任主体建立完善窨井盖电子档案，统计窨井盖位置信息、产权归属、设备编码、运行状态等信息", .none, "将相关数据汇集至市级公共数据平台"⟩
theorem rule_3ebe4c897f91_13 (e : Evidence) :
    review check_3ebe4c897f91_13 e = .met ↔ fulfilled check_3ebe4c897f91_13 e :=
  met_iff check_3ebe4c897f91_13 e
example : tests check_3ebe4c897f91_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第二十五条（节选）　本市推进建筑绿色化拆除，拆除施工单位应当采取扬尘控制等绿色施工措施，并做好建筑垃圾的综合利用。
并列行为核对
-/
def check_28825b784aff_25 : Rule := ⟨"本市推进建筑绿色化拆除，拆除施工单位", "采取扬尘控制等绿色施工措施", .none, "做好建筑垃圾的综合利用"⟩
theorem rule_28825b784aff_25 (e : Evidence) :
    review check_28825b784aff_25 e = .met ↔ fulfilled check_28825b784aff_25 e :=
  met_iff check_28825b784aff_25 e
example : tests check_28825b784aff_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第九条（节选）　依法控制西柏坡红色旅游区内居（村）民住宅建设，确需新建、修缮的，应当在国土空间规划确定的住宅用地内，按照统一规划进行建设，并严格控制建设规模、建筑风貌、建筑高度和容积率。
并列行为核对
-/
def check_529e4f948d9e_9 : Rule := ⟨"依法控制西柏坡红色旅游区内居（村）民住宅建设，确需新建、修缮的，", "在国土空间规划确定的住宅用地内，按照统一规划进行建设", .none, "严格控制建设规模、建筑风貌、建筑高度和容积率"⟩
theorem rule_529e4f948d9e_9 (e : Evidence) :
    review check_529e4f948d9e_9 e = .met ↔ fulfilled check_529e4f948d9e_9 e :=
  met_iff check_529e4f948d9e_9 e
example : tests check_529e4f948d9e_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
