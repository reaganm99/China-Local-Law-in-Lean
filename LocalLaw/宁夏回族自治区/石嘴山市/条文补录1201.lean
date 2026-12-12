import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第五十七条（节选）　有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现法规存在与宪法、法律、行政法规和本自治区地方性法规相抵触，以及与本市其他法规不协调或者与改革发展不适应等情形的，应当及时提出修改或者废止有关法规的建议。
及时办理
-/
def check_0230585ca992_57 : Rule := ⟨.time, "有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现法规存在与宪法、法律、行政法规和本自治区地方性法规相抵触，以及与本市其他法规不协调或者与改革发展不适应等情形的，", "及时", "提出修改或者废止有关法规的建议"⟩
theorem rule_0230585ca992_57 (e : Evidence) :
    review check_0230585ca992_57 e = .complete ↔ fulfilled check_0230585ca992_57 e :=
  complete_iff check_0230585ca992_57 e
example : tests check_0230585ca992_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文节选
第二十条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_cd3283d9c163_20 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_cd3283d9c163_20 (e : Evidence) :
    review check_cd3283d9c163_20 e = .complete ↔ fulfilled check_cd3283d9c163_20 e :=
  complete_iff check_cd3283d9c163_20 e
example : tests check_cd3283d9c163_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第八条（节选）　市、县（区）人民政府确定的城市公园行政主管部门应当会同自然资源、水务等部门编制城市公园建设与保护专项规划，
会同办理
-/
def check_216f9cbd1eb5_8 : Rule := ⟨.joint, "市、县（区）人民政府确定的城市公园行政主管部门", "会同自然资源、水务等部门", "编制城市公园建设与保护专项规划"⟩
theorem rule_216f9cbd1eb5_8 (e : Evidence) :
    review check_216f9cbd1eb5_8 e = .complete ↔ fulfilled check_216f9cbd1eb5_8 e :=
  complete_iff check_216f9cbd1eb5_8 e
example : tests check_216f9cbd1eb5_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第二十一条（节选）　活动结束后，举办方应当及时清理现场，
及时办理
-/
def check_216f9cbd1eb5_21 : Rule := ⟨.time, "活动结束后，举办方", "及时", "清理现场"⟩
theorem rule_216f9cbd1eb5_21 (e : Evidence) :
    review check_216f9cbd1eb5_21 e = .complete ↔ fulfilled check_216f9cbd1eb5_21 e :=
  complete_iff check_216f9cbd1eb5_21 e
example : tests check_216f9cbd1eb5_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第十九条（节选）　市、县（区）城市管理主管部门应当会同有关部门制定餐厨垃圾收运和处置应急预案，
会同办理
-/
def check_abb49b143a3f_19 : Rule := ⟨.joint, "市、县（区）城市管理主管部门", "会同有关部门", "制定餐厨垃圾收运和处置应急预案"⟩
theorem rule_abb49b143a3f_19 (e : Evidence) :
    review check_abb49b143a3f_19 e = .complete ↔ fulfilled check_abb49b143a3f_19 e :=
  complete_iff check_abb49b143a3f_19 e
example : tests check_abb49b143a3f_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第十一条（节选）　被检查工业企业应当如实反映情况，
如实提供
-/
def check_cf4631e12b72_11 : Rule := ⟨.truthful, "被检查工业企业", "如实", "反映情况"⟩
theorem rule_cf4631e12b72_11 (e : Evidence) :
    review check_cf4631e12b72_11 e = .complete ↔ fulfilled check_cf4631e12b72_11 e :=
  complete_iff check_cf4631e12b72_11 e
example : tests check_cf4631e12b72_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第十二条（节选）　被检查单位应当如实提供工业固体废物种类、产生量、流向、贮存、运输、利用、处置等资料，
如实提供
-/
def check_5a84f254ab96_12 : Rule := ⟨.truthful, "被检查单位", "如实", "提供工业固体废物种类、产生量、流向、贮存、运输、利用、处置等资料"⟩
theorem rule_5a84f254ab96_12 (e : Evidence) :
    review check_5a84f254ab96_12 e = .complete ↔ fulfilled check_5a84f254ab96_12 e :=
  complete_iff check_5a84f254ab96_12 e
example : tests check_5a84f254ab96_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第二十六条（节选）　生态环境主管部门发现监测数据异常，应当及时进行调查。
及时办理
-/
def check_5a84f254ab96_26 : Rule := ⟨.time, "生态环境主管部门发现监测数据异常，", "及时", "进行调查"⟩
theorem rule_5a84f254ab96_26 (e : Evidence) :
    review check_5a84f254ab96_26 e = .complete ↔ fulfilled check_5a84f254ab96_26 e :=
  complete_iff check_5a84f254ab96_26 e
example : tests check_5a84f254ab96_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第十条（节选）　市容和环境卫生主管部门应当向社会公开投诉举报方式，
社会公开
-/
def check_049b5ff1637b_10 : Rule := ⟨.publicNotice, "市容和环境卫生主管部门", "向社会", "公开投诉举报方式"⟩
theorem rule_049b5ff1637b_10 (e : Evidence) :
    review check_049b5ff1637b_10 e = .complete ↔ fulfilled check_049b5ff1637b_10 e :=
  complete_iff check_049b5ff1637b_10 e
example : tests check_049b5ff1637b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第二十四条（节选）　工程竣工后，应当及时清理现场，
及时办理
-/
def check_049b5ff1637b_24 : Rule := ⟨.time, "工程竣工后，", "及时", "清理现场"⟩
theorem rule_049b5ff1637b_24 (e : Evidence) :
    review check_049b5ff1637b_24 e = .complete ↔ fulfilled check_049b5ff1637b_24 e :=
  complete_iff check_049b5ff1637b_24 e
example : tests check_049b5ff1637b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第八条（节选）　物业服务人对物业服务区域内违反有关治安、环保、消防等法律法规的行为，应当及时采取合理措施制止、向有关行政主管部门报告并协助处理，
及时办理
-/
def check_e18d872fbe8c_8 : Rule := ⟨.time, "物业服务人对物业服务区域内违反有关治安、环保、消防等法律法规的行为，", "及时", "采取合理措施制止、向有关行政主管部门报告并协助处理"⟩
theorem rule_e18d872fbe8c_8 (e : Evidence) :
    review check_e18d872fbe8c_8 e = .complete ↔ fulfilled check_e18d872fbe8c_8 e :=
  complete_iff check_e18d872fbe8c_8 e
example : tests check_e18d872fbe8c_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第三十四条（节选）　业主委员会应当定期向业主公布办公经费的收支情况。
周期办理
-/
def check_e18d872fbe8c_34 : Rule := ⟨.period, "业主委员会", "定期", "向业主公布办公经费的收支情况"⟩
theorem rule_e18d872fbe8c_34 (e : Evidence) :
    review check_e18d872fbe8c_34 e = .complete ↔ fulfilled check_e18d872fbe8c_34 e :=
  complete_iff check_e18d872fbe8c_34 e
example : tests check_e18d872fbe8c_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第五十五条（节选）　公共收益收入及使用情况，业主委员会或者物业服务人应当定期在物业管理区域内醒目位置公布，
周期办理
-/
def check_e18d872fbe8c_55 : Rule := ⟨.period, "公共收益收入及使用情况，业主委员会或者物业服务人", "定期", "在物业管理区域内醒目位置公布"⟩
theorem rule_e18d872fbe8c_55 (e : Evidence) :
    review check_e18d872fbe8c_55 e = .complete ↔ fulfilled check_e18d872fbe8c_55 e :=
  complete_iff check_e18d872fbe8c_55 e
example : tests check_e18d872fbe8c_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
