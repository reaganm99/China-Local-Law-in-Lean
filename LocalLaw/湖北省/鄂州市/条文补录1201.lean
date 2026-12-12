import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第十五条（节选）　市人民政府应当及时跟踪了解有关部门落实立法规划、立法计划任务的情况；
及时办理
-/
def check_0e62c40738f6_15 : Rule := ⟨.time, "市人民政府", "及时", "跟踪了解有关部门落实立法规划、立法计划任务的情况"⟩
theorem rule_0e62c40738f6_15 (e : Evidence) :
    review check_0e62c40738f6_15 e = .complete ↔ fulfilled check_0e62c40738f6_15 e :=
  complete_iff check_0e62c40738f6_15 e
example : tests check_0e62c40738f6_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第六十条（节选）　法规实施机关应当及时跟踪、评估法规实施情况。
及时办理
-/
def check_0e62c40738f6_60 : Rule := ⟨.time, "法规实施机关", "及时", "跟踪、评估法规实施情况"⟩
theorem rule_0e62c40738f6_60 (e : Evidence) :
    review check_0e62c40738f6_60 e = .complete ↔ fulfilled check_0e62c40738f6_60 e :=
  complete_iff check_0e62c40738f6_60 e
example : tests check_0e62c40738f6_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第六十七条（节选）　有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现法规存在与上位法相抵触，以及与本市其他法规不协调或者与改革发展不适应等情形的，应当及时提出修改或者废止的建议。
及时办理
-/
def check_0e62c40738f6_67 : Rule := ⟨.time, "有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现法规存在与上位法相抵触，以及与本市其他法规不协调或者与改革发展不适应等情形的，", "及时", "提出修改或者废止的建议"⟩
theorem rule_0e62c40738f6_67 (e : Evidence) :
    review check_0e62c40738f6_67 e = .complete ↔ fulfilled check_0e62c40738f6_67 e :=
  complete_iff check_0e62c40738f6_67 e
example : tests check_0e62c40738f6_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第十四条（节选）　养犬登记证、犬牌、免疫证明或者电子标识损毁、遗失的，养犬人应当及时补办或者补植。
及时办理
-/
def check_ed78a2cbabdc_14 : Rule := ⟨.time, "养犬登记证、犬牌、免疫证明或者电子标识损毁、遗失的，养犬人", "及时", "补办或者补植"⟩
theorem rule_ed78a2cbabdc_14 (e : Evidence) :
    review check_ed78a2cbabdc_14 e = .complete ↔ fulfilled check_ed78a2cbabdc_14 e :=
  complete_iff check_ed78a2cbabdc_14 e
example : tests check_ed78a2cbabdc_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第二十条（节选）　犬只死亡的，养犬人应当及时将犬只尸体按照国家有关规定进行无害化处理或者送动物无害化处理机构实施无害化处理。
及时办理
-/
def check_ed78a2cbabdc_20 : Rule := ⟨.time, "犬只死亡的，养犬人", "及时", "将犬只尸体按照国家有关规定进行无害化处理或者送动物无害化处理机构实施无害化处理"⟩
theorem rule_ed78a2cbabdc_20 (e : Evidence) :
    review check_ed78a2cbabdc_20 e = .complete ↔ fulfilled check_ed78a2cbabdc_20 e :=
  complete_iff check_ed78a2cbabdc_20 e
example : tests check_ed78a2cbabdc_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第七条（节选）　城市管理主管部门应当及时向社会公布取得处理建筑垃圾核准的单位。
及时办理
-/
def check_e953b6735b21_7 : Rule := ⟨.time, "城市管理主管部门", "及时", "向社会公布取得处理建筑垃圾核准的单位"⟩
theorem rule_e953b6735b21_7 (e : Evidence) :
    review check_e953b6735b21_7 e = .complete ↔ fulfilled check_e953b6735b21_7 e :=
  complete_iff check_e953b6735b21_7 e
example : tests check_e953b6735b21_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第二十四条（节选）　自然资源和城乡建设主管部门应当会同住房和城市更新等部门制定、发布建筑垃圾资源化利用再生产品应用工程部位指南。
会同办理
-/
def check_e953b6735b21_24 : Rule := ⟨.joint, "自然资源和城乡建设主管部门", "会同住房和城市更新等部门", "制定、发布建筑垃圾资源化利用再生产品应用工程部位指南"⟩
theorem rule_e953b6735b21_24 (e : Evidence) :
    review check_e953b6735b21_24 e = .complete ↔ fulfilled check_e953b6735b21_24 e :=
  complete_iff check_e953b6735b21_24 e
example : tests check_e953b6735b21_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第二十三条（节选）　户外广告的文字、图案显示不全或者出现破损、污渍、褪色、变形等情况时，设置人应当及时修复或者更换。
及时办理
-/
def check_4cf09c1a358b_23 : Rule := ⟨.time, "户外广告的文字、图案显示不全或者出现破损、污渍、褪色、变形等情况时，设置人", "及时", "修复或者更换"⟩
theorem rule_4cf09c1a358b_23 (e : Evidence) :
    review check_4cf09c1a358b_23 e = .complete ↔ fulfilled check_4cf09c1a358b_23 e :=
  complete_iff check_4cf09c1a358b_23 e
example : tests check_4cf09c1a358b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第二十九条（节选）　招牌残缺破损、污渍明显的，设置人应当及时修复或者更换。
及时办理
-/
def check_4cf09c1a358b_29 : Rule := ⟨.time, "招牌残缺破损、污渍明显的，设置人", "及时", "修复或者更换"⟩
theorem rule_4cf09c1a358b_29 (e : Evidence) :
    review check_4cf09c1a358b_29 e = .complete ↔ fulfilled check_4cf09c1a358b_29 e :=
  complete_iff check_4cf09c1a358b_29 e
example : tests check_4cf09c1a358b_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第二十二条（节选）　发生重污染天气的，市人民政府应当及时向社会发布预警信息、启动应急预案，
及时办理
-/
def check_07c1cb5ad336_22 : Rule := ⟨.time, "发生重污染天气的，市人民政府", "及时", "向社会发布预警信息、启动应急预案"⟩
theorem rule_07c1cb5ad336_22 (e : Evidence) :
    review check_07c1cb5ad336_22 e = .complete ↔ fulfilled check_07c1cb5ad336_22 e :=
  complete_iff check_07c1cb5ad336_22 e
example : tests check_07c1cb5ad336_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第十六条（节选）　市、区人民政府生态环境主管部门应当会同污染源所在地相关单位建立湖泊污染源防治档案，
会同办理
-/
def check_2def3514f422_16 : Rule := ⟨.joint, "市、区人民政府生态环境主管部门", "会同污染源所在地相关单位", "建立湖泊污染源防治档案"⟩
theorem rule_2def3514f422_16 (e : Evidence) :
    review check_2def3514f422_16 e = .complete ↔ fulfilled check_2def3514f422_16 e :=
  complete_iff check_2def3514f422_16 e
example : tests check_2def3514f422_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第三十五条（节选）　对巡查中发现的违法行为，应当及时移交相关职能部门依法处置。
及时办理
-/
def check_2def3514f422_35 : Rule := ⟨.time, "对巡查中发现的违法行为，", "及时", "移交相关职能部门依法处置"⟩
theorem rule_2def3514f422_35 (e : Evidence) :
    review check_2def3514f422_35 e = .complete ↔ fulfilled check_2def3514f422_35 e :=
  complete_iff check_2def3514f422_35 e
example : tests check_2def3514f422_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第四十三条（节选）　需要现场处理的投诉、举报，当地人民政府及其相关部门应当及时到现场进行处理。
及时办理
-/
def check_2def3514f422_43 : Rule := ⟨.time, "需要现场处理的投诉、举报，当地人民政府及其相关部门", "及时", "到现场进行处理"⟩
theorem rule_2def3514f422_43 (e : Evidence) :
    review check_2def3514f422_43 e = .complete ↔ fulfilled check_2def3514f422_43 e :=
  complete_iff check_2def3514f422_43 e
example : tests check_2def3514f422_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第十一条（节选）　城市管理主管部门应当定期公布违反餐饮服务业油烟污染防治规定的餐饮服务业经营者名单，
周期办理
-/
def check_641d34ee6e63_11 : Rule := ⟨.period, "城市管理主管部门", "定期", "公布违反餐饮服务业油烟污染防治规定的餐饮服务业经营者名单"⟩
theorem rule_641d34ee6e63_11 (e : Evidence) :
    review check_641d34ee6e63_11 e = .complete ↔ fulfilled check_641d34ee6e63_11 e :=
  complete_iff check_641d34ee6e63_11 e
example : tests check_641d34ee6e63_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
