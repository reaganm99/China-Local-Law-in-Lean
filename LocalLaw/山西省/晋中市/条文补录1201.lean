import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第十条（节选）　市、县人民政府文化和旅游主管部门应当定期对传承人进行培训。
周期办理
-/
def check_bee3c3390662_10 : Rule := ⟨.period, "市、县人民政府文化和旅游主管部门", "定期", "对传承人进行培训"⟩
theorem rule_bee3c3390662_10 (e : Evidence) :
    review check_bee3c3390662_10 e = .complete ↔ fulfilled check_bee3c3390662_10 e :=
  complete_iff check_bee3c3390662_10 e
example : tests check_bee3c3390662_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第二十六条（节选）　犬只伤害他人的，养犬人、养犬单位应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_f11c667e11e8_26 : Rule := ⟨.time, "犬只伤害他人的，养犬人、养犬单位", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_f11c667e11e8_26 (e : Evidence) :
    review check_f11c667e11e8_26 e = .complete ↔ fulfilled check_f11c667e11e8_26 e :=
  complete_iff check_f11c667e11e8_26 e
example : tests check_f11c667e11e8_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文节选
第九条（节选）　新设立的医疗卫生机构应当及时履行医疗废物申报手续。
及时办理
-/
def check_d9b4fb1db304_9 : Rule := ⟨.time, "新设立的医疗卫生机构", "及时", "履行医疗废物申报手续"⟩
theorem rule_d9b4fb1db304_9 (e : Evidence) :
    review check_d9b4fb1db304_9 e = .complete ↔ fulfilled check_d9b4fb1db304_9 e :=
  complete_iff check_d9b4fb1db304_9 e
example : tests check_d9b4fb1db304_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第七十二条（节选）　市人民代表大会及其常务委员会制定、修改、废止的地方性法规和作出的地方性法规解释公布后，法规文本以及草案说明、审议结果的报告等，应当及时在市人民代表大会常务委员会公报、晋中人大网以及本市范围内普遍发行的报纸上刊载。
及时办理
-/
def check_f3155e3327e6_72 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定、修改、废止的地方性法规和作出的地方性法规解释公布后，法规文本以及草案说明、审议结果的报告等，", "及时", "在市人民代表大会常务委员会公报、晋中人大网以及本市范围内普遍发行的报纸上刊载"⟩
theorem rule_f3155e3327e6_72 (e : Evidence) :
    review check_f3155e3327e6_72 e = .complete ↔ fulfilled check_f3155e3327e6_72 e :=
  complete_iff check_f3155e3327e6_72 e
example : tests check_f3155e3327e6_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第十八条（节选）　极端天气影响减弱时，市、县（市、区）气象主管机构所属的气象台应当及时变更或者解除极端天气预警信号，
及时办理
-/
def check_1c19816269e7_18 : Rule := ⟨.time, "极端天气影响减弱时，市、县（市、区）气象主管机构所属的气象台", "及时", "变更或者解除极端天气预警信号"⟩
theorem rule_1c19816269e7_18 (e : Evidence) :
    review check_1c19816269e7_18 e = .complete ↔ fulfilled check_1c19816269e7_18 e :=
  complete_iff check_1c19816269e7_18 e
example : tests check_1c19816269e7_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第十八条（节选）　市人民政府能源主管部门应当向社会公布燃煤质量标准。
社会公开
-/
def check_dd849316cd96_18 : Rule := ⟨.publicNotice, "市人民政府能源主管部门", "向社会", "公布燃煤质量标准"⟩
theorem rule_dd849316cd96_18 (e : Evidence) :
    review check_dd849316cd96_18 e = .complete ↔ fulfilled check_dd849316cd96_18 e :=
  complete_iff check_dd849316cd96_18 e
example : tests check_dd849316cd96_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第二十六条（节选）　市、县（市、区）人民政府环境卫生主管部门、农村生活垃圾分类管理部门应当会同相关主管部门编制生活垃圾管理应急预案，
会同办理
-/
def check_9dc24a9dc065_26 : Rule := ⟨.joint, "市、县（市、区）人民政府环境卫生主管部门、农村生活垃圾分类管理部门", "会同相关主管部门", "编制生活垃圾管理应急预案"⟩
theorem rule_9dc24a9dc065_26 (e : Evidence) :
    review check_9dc24a9dc065_26 e = .complete ↔ fulfilled check_9dc24a9dc065_26 e :=
  complete_iff check_9dc24a9dc065_26 e
example : tests check_9dc24a9dc065_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第七条（节选）　市、县（市、区）人民政府市场监督管理部门应当向社会公示电梯制造、安装、使用、维护保养等信息。
社会公开
-/
def check_8d97717d95e4_7 : Rule := ⟨.publicNotice, "市、县（市、区）人民政府市场监督管理部门", "向社会", "公示电梯制造、安装、使用、维护保养等信息"⟩
theorem rule_8d97717d95e4_7 (e : Evidence) :
    review check_8d97717d95e4_7 e = .complete ↔ fulfilled check_8d97717d95e4_7 e :=
  complete_iff check_8d97717d95e4_7 e
example : tests check_8d97717d95e4_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第二十八条（节选）　经自行检测发现不符合检测规范项目要求的，使用单位应当及时进行整改，
及时办理
-/
def check_8d97717d95e4_28 : Rule := ⟨.time, "经自行检测发现不符合检测规范项目要求的，使用单位", "及时", "进行整改"⟩
theorem rule_8d97717d95e4_28 (e : Evidence) :
    review check_8d97717d95e4_28 e = .complete ↔ fulfilled check_8d97717d95e4_28 e :=
  complete_iff check_8d97717d95e4_28 e
example : tests check_8d97717d95e4_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第三十三条（节选）　市、县（市、区）人民政府市场监督管理部门应当按照有关规定建立电梯安全服务信用评价体系，
依指定依据办理
-/
def check_8d97717d95e4_33 : Rule := ⟨.basis, "市、县（市、区）人民政府市场监督管理部门", "按照有关规定", "建立电梯安全服务信用评价体系"⟩
theorem rule_8d97717d95e4_33 (e : Evidence) :
    review check_8d97717d95e4_33 e = .complete ↔ fulfilled check_8d97717d95e4_33 e :=
  complete_iff check_8d97717d95e4_33 e
example : tests check_8d97717d95e4_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第三十四条（节选）　市场监督管理部门及其他相关部门在接到电梯事故报告后，应当立即赶赴现场组织救援，
立即办理
-/
def check_8d97717d95e4_34 : Rule := ⟨.time, "市场监督管理部门及其他相关部门在接到电梯事故报告后，", "立即", "赶赴现场组织救援"⟩
theorem rule_8d97717d95e4_34 (e : Evidence) :
    review check_8d97717d95e4_34 e = .complete ↔ fulfilled check_8d97717d95e4_34 e :=
  complete_iff check_8d97717d95e4_34 e
example : tests check_8d97717d95e4_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
原文节选
第六条（节选）　市人民政府应当及时向社会发布重污染天气预警信息。
及时办理
-/
def check_e9fe932e6b89_6 : Rule := ⟨.time, "市人民政府", "及时", "向社会发布重污染天气预警信息"⟩
theorem rule_e9fe932e6b89_6 (e : Evidence) :
    review check_e9fe932e6b89_6 e = .complete ↔ fulfilled check_e9fe932e6b89_6 e :=
  complete_iff check_e9fe932e6b89_6 e
example : tests check_e9fe932e6b89_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第二十五条（节选）　集中式饮用水水源发生水污染事故或者其他可能影响饮用水安全的突发性环境事件，集中式饮用水水源地管理单位应当立即启动应急预案，
立即办理
-/
def check_a0f77e9bab36_25 : Rule := ⟨.time, "集中式饮用水水源发生水污染事故或者其他可能影响饮用水安全的突发性环境事件，集中式饮用水水源地管理单位", "立即", "启动应急预案"⟩
theorem rule_a0f77e9bab36_25 (e : Evidence) :
    review check_a0f77e9bab36_25 e = .complete ↔ fulfilled check_a0f77e9bab36_25 e :=
  complete_iff check_a0f77e9bab36_25 e
example : tests check_a0f77e9bab36_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第二十二条（节选）　主管部门接到投诉、举报后应当及时办理并予以答复。
及时办理
-/
def check_ec05bfbecb8b_22 : Rule := ⟨.time, "主管部门接到投诉、举报后", "及时", "办理并予以答复"⟩
theorem rule_ec05bfbecb8b_22 (e : Evidence) :
    review check_ec05bfbecb8b_22 e = .complete ↔ fulfilled check_ec05bfbecb8b_22 e :=
  complete_iff check_ec05bfbecb8b_22 e
example : tests check_ec05bfbecb8b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
