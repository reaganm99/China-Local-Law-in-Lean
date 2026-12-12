import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第十六条（节选）　市住房和城乡建设、城乡规划、文物等部门应当定期普查历史文化资源，
周期办理
-/
def check_be6abbd573cf_16 : Rule := ⟨.period, "市住房和城乡建设、城乡规划、文物等部门", "定期", "普查历史文化资源"⟩
theorem rule_be6abbd573cf_16 (e : Evidence) :
    review check_be6abbd573cf_16 e = .complete ↔ fulfilled check_be6abbd573cf_16 e :=
  complete_iff check_be6abbd573cf_16 e
example : tests check_be6abbd573cf_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第二十二条（节选）　机关、事业单位在加强安全管理的前提下，在国家法定节假日，应当免费向社会开放停车设施。
免费办理
-/
def check_e7e4a3396f0b_22 : Rule := ⟨.free, "机关、事业单位在加强安全管理的前提下，在国家法定节假日，", "免费", "向社会开放停车设施"⟩
theorem rule_e7e4a3396f0b_22 (e : Evidence) :
    review check_e7e4a3396f0b_22 e = .complete ↔ fulfilled check_e7e4a3396f0b_22 e :=
  complete_iff check_e7e4a3396f0b_22 e
example : tests check_e7e4a3396f0b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第六十五条（节选）　有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现地方性法规存在与宪法、法律、行政法规、省地方性法规相抵触，以及与本市其他地方性法规不协调或者与改革发展不适应等情形的，应当及时提出修改或者废止的建议。
及时办理
-/
def check_76a43f957cc2_65 : Rule := ⟨.time, "有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现地方性法规存在与宪法、法律、行政法规、省地方性法规相抵触，以及与本市其他地方性法规不协调或者与改革发展不适应等情形的，", "及时", "提出修改或者废止的建议"⟩
theorem rule_76a43f957cc2_65 (e : Evidence) :
    review check_76a43f957cc2_65 e = .complete ↔ fulfilled check_76a43f957cc2_65 e :=
  complete_iff check_76a43f957cc2_65 e
example : tests check_76a43f957cc2_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第二十二条（节选）　犬只伤人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_7050ce6b1e91_22 : Rule := ⟨.time, "犬只伤人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_7050ce6b1e91_22 (e : Evidence) :
    review check_7050ce6b1e91_22 e = .complete ↔ fulfilled check_7050ce6b1e91_22 e :=
  complete_iff check_7050ce6b1e91_22 e
example : tests check_7050ce6b1e91_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第二十二条（节选）　市、区人民政府生态环境主管部门应当会同有关部门对沮漳河流域入河排污口进行排查、溯源和监测，
会同办理
-/
def check_eec162da5149_22 : Rule := ⟨.joint, "市、区人民政府生态环境主管部门", "会同有关部门", "对沮漳河流域入河排污口进行排查、溯源和监测"⟩
theorem rule_eec162da5149_22 (e : Evidence) :
    review check_eec162da5149_22 e = .complete ↔ fulfilled check_eec162da5149_22 e :=
  complete_iff check_eec162da5149_22 e
example : tests check_eec162da5149_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第四十一条（节选）　市、区人民政府应当定期向本级人民代表大会常务委员会报告沮漳河流域保护工作情况，
周期办理
-/
def check_eec162da5149_41 : Rule := ⟨.period, "市、区人民政府", "定期", "向本级人民代表大会常务委员会报告沮漳河流域保护工作情况"⟩
theorem rule_eec162da5149_41 (e : Evidence) :
    review check_eec162da5149_41 e = .complete ↔ fulfilled check_eec162da5149_41 e :=
  complete_iff check_eec162da5149_41 e
example : tests check_eec162da5149_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第二十四条（节选）　市、县两级文化和旅游部门应当会同有关部门对革命遗存保护状况进行定期检查，
会同办理
-/
def check_cf7f1cc76ff7_24 : Rule := ⟨.joint, "市、县两级文化和旅游部门", "会同有关部门", "对革命遗存保护状况进行定期检查"⟩
theorem rule_cf7f1cc76ff7_24 (e : Evidence) :
    review check_cf7f1cc76ff7_24 e = .complete ↔ fulfilled check_cf7f1cc76ff7_24 e :=
  complete_iff check_cf7f1cc76ff7_24 e
example : tests check_cf7f1cc76ff7_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第十一条（节选）　市场监督管理部门应当向社会公开电动自行车获得强制性产品认证相关信息的查询途径。
社会公开
-/
def check_158a42322335_11 : Rule := ⟨.publicNotice, "市场监督管理部门", "向社会", "公开电动自行车获得强制性产品认证相关信息的查询途径"⟩
theorem rule_158a42322335_11 (e : Evidence) :
    review check_158a42322335_11 e = .complete ↔ fulfilled check_158a42322335_11 e :=
  complete_iff check_158a42322335_11 e
example : tests check_158a42322335_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第九条（节选）　对在长湖流域保护和发展工作中做出突出贡献的单位和个人，市、区人民政府和纪南生态文化旅游区管理委员会应当按照国家有关规定给予奖励。
依指定依据办理
-/
def check_da85bf6c716e_9 : Rule := ⟨.basis, "对在长湖流域保护和发展工作中做出突出贡献的单位和个人，市、区人民政府和纪南生态文化旅游区管理委员会", "按照国家有关规定", "给予奖励"⟩
theorem rule_da85bf6c716e_9 (e : Evidence) :
    review check_da85bf6c716e_9 e = .complete ↔ fulfilled check_da85bf6c716e_9 e :=
  complete_iff check_da85bf6c716e_9 e
example : tests check_da85bf6c716e_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第三十四条（节选）　市、区人民政府和纪南生态文化旅游区管理委员会应当定期开展长湖流域生物多样性本底调查和野生动植物资源调查，
周期办理
-/
def check_da85bf6c716e_34 : Rule := ⟨.period, "市、区人民政府和纪南生态文化旅游区管理委员会", "定期", "开展长湖流域生物多样性本底调查和野生动植物资源调查"⟩
theorem rule_da85bf6c716e_34 (e : Evidence) :
    review check_da85bf6c716e_34 e = .complete ↔ fulfilled check_da85bf6c716e_34 e :=
  complete_iff check_da85bf6c716e_34 e
example : tests check_da85bf6c716e_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
