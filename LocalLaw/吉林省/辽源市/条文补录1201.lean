import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第二十九条（节选）　犬只留检场所接收到经过养犬登记的走失犬只，应当立即通知养犬人在七日内领回。
立即办理
-/
def check_3d12b3eb342e_29 : Rule := ⟨.time, "犬只留检场所接收到经过养犬登记的走失犬只，", "立即", "通知养犬人在七日内领回"⟩
theorem rule_3d12b3eb342e_29 (e : Evidence) :
    review check_3d12b3eb342e_29 e = .complete ↔ fulfilled check_3d12b3eb342e_29 e :=
  complete_iff check_3d12b3eb342e_29 e
example : tests check_3d12b3eb342e_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第四十七条（节选）　供热经营企业对其运营管理的供热设施，应当及时做好检查、养护、维修、更新改造，
及时办理
-/
def check_8899824e13c3_47 : Rule := ⟨.time, "供热经营企业对其运营管理的供热设施，", "及时", "做好检查、养护、维修、更新改造"⟩
theorem rule_8899824e13c3_47 (e : Evidence) :
    review check_8899824e13c3_47 e = .complete ↔ fulfilled check_8899824e13c3_47 e :=
  complete_iff check_8899824e13c3_47 e
example : tests check_8899824e13c3_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第九条（节选）　市、县（区）人民政府环境卫生主管部门应当会同有关部门根据生活垃圾分类专项规划，
会同办理
-/
def check_1b2583f55ed4_9 : Rule := ⟨.joint, "市、县（区）人民政府环境卫生主管部门", "会同有关部门", "根据生活垃圾分类专项规划"⟩
theorem rule_1b2583f55ed4_9 (e : Evidence) :
    review check_1b2583f55ed4_9 e = .complete ↔ fulfilled check_1b2583f55ed4_9 e :=
  complete_iff check_1b2583f55ed4_9 e
example : tests check_1b2583f55ed4_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第十九条（节选）　厨余垃圾、其他垃圾实行每日定时定点收集、运输，因特殊情况确需及时收集、运输的，应当及时收集、运输。
及时办理
-/
def check_1b2583f55ed4_19 : Rule := ⟨.time, "厨余垃圾、其他垃圾实行每日定时定点收集、运输，因特殊情况确需及时收集、运输的，", "及时", "收集、运输"⟩
theorem rule_1b2583f55ed4_19 (e : Evidence) :
    review check_1b2583f55ed4_19 e = .complete ↔ fulfilled check_1b2583f55ed4_19 e :=
  complete_iff check_1b2583f55ed4_19 e
example : tests check_1b2583f55ed4_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第二十五条（节选）　市、县（区）人民政府环境卫生主管部门应当向社会公布违反生活垃圾管理行为的投诉举报方式、处理流程和时限，
社会公开
-/
def check_1b2583f55ed4_25 : Rule := ⟨.publicNotice, "市、县（区）人民政府环境卫生主管部门", "向社会", "公布违反生活垃圾管理行为的投诉举报方式、处理流程和时限"⟩
theorem rule_1b2583f55ed4_25 (e : Evidence) :
    review check_1b2583f55ed4_25 e = .complete ↔ fulfilled check_1b2583f55ed4_25 e :=
  complete_iff check_1b2583f55ed4_25 e
example : tests check_1b2583f55ed4_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第二十二条（节选）　市、县（区）人民政府及有关行政主管部门应当按照有关规定建立文明行为表彰奖励制度，
依指定依据办理
-/
def check_4bd7faafca9d_22 : Rule := ⟨.basis, "市、县（区）人民政府及有关行政主管部门", "按照有关规定", "建立文明行为表彰奖励制度"⟩
theorem rule_4bd7faafca9d_22 (e : Evidence) :
    review check_4bd7faafca9d_22 e = .complete ↔ fulfilled check_4bd7faafca9d_22 e :=
  complete_iff check_4bd7faafca9d_22 e
example : tests check_4bd7faafca9d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第三十三条（节选）　有关企业发生突发事件，造成或者可能造成水源污染事故的，应当立即启动应急处置方案，
立即办理
-/
def check_84ac870ae1df_33 : Rule := ⟨.time, "有关企业发生突发事件，造成或者可能造成水源污染事故的，", "立即", "启动应急处置方案"⟩
theorem rule_84ac870ae1df_33 (e : Evidence) :
    review check_84ac870ae1df_33 e = .complete ↔ fulfilled check_84ac870ae1df_33 e :=
  complete_iff check_84ac870ae1df_33 e
example : tests check_84ac870ae1df_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第三十五条（节选）　市、县人民政府接到水源污染事故报告后，应当立即启动水源污染事故应急处置预案，
立即办理
-/
def check_84ac870ae1df_35 : Rule := ⟨.time, "市、县人民政府接到水源污染事故报告后，", "立即", "启动水源污染事故应急处置预案"⟩
theorem rule_84ac870ae1df_35 (e : Evidence) :
    review check_84ac870ae1df_35 e = .complete ↔ fulfilled check_84ac870ae1df_35 e :=
  complete_iff check_84ac870ae1df_35 e
example : tests check_84ac870ae1df_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第二十八条（节选）　煤矿文化遗产存在损毁危险，保护责任人未修缮的，市人民政府文化主管部门应当及时通知保护责任人履行修缮义务。
及时办理
-/
def check_734a06b70d45_28 : Rule := ⟨.time, "煤矿文化遗产存在损毁危险，保护责任人未修缮的，市人民政府文化主管部门", "及时", "通知保护责任人履行修缮义务"⟩
theorem rule_734a06b70d45_28 (e : Evidence) :
    review check_734a06b70d45_28 e = .complete ↔ fulfilled check_734a06b70d45_28 e :=
  complete_iff check_734a06b70d45_28 e
example : tests check_734a06b70d45_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
