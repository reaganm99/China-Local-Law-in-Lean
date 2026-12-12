import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第十三条（节选）　畜禽养殖户应当及时清理畜禽粪便并通过生态还田、生产沼气、生产有机肥等方式对所产生的畜禽养殖污染进行有效治理。
及时办理
-/
def check_a2992bc77491_13 : Rule := ⟨.time, "畜禽养殖户", "及时", "清理畜禽粪便并通过生态还田、生产沼气、生产有机肥等方式对所产生的畜禽养殖污染进行有效治理"⟩
theorem rule_a2992bc77491_13 (e : Evidence) :
    review check_a2992bc77491_13 e = .complete ↔ fulfilled check_a2992bc77491_13 e :=
  complete_iff check_a2992bc77491_13 e
example : tests check_a2992bc77491_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第九条（节选）　编制五年立法规划和年度立法计划，应当向社会公告并书面向市人民代表大会代表、县（市、区）人民代表大会常务委员会和有关单位征集立法项目建议。
社会公开
-/
def check_637dda4ef60e_9 : Rule := ⟨.publicNotice, "编制五年立法规划和年度立法计划，", "向社会", "公告并书面向市人民代表大会代表、县（市、区）人民代表大会常务委员会和有关单位征集立法项目建议"⟩
theorem rule_637dda4ef60e_9 (e : Evidence) :
    review check_637dda4ef60e_9 e = .complete ↔ fulfilled check_637dda4ef60e_9 e :=
  complete_iff check_637dda4ef60e_9 e
example : tests check_637dda4ef60e_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第五十五条（节选）　地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报、毕节市人民代表大会常务委员会网站、毕节市人民政府门户网站以及本行政区域范围内发行的报纸上刊载。
及时办理
-/
def check_637dda4ef60e_55 : Rule := ⟨.time, "地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报、毕节市人民代表大会常务委员会网站、毕节市人民政府门户网站以及本行政区域范围内发行的报纸上刊载"⟩
theorem rule_637dda4ef60e_55 (e : Evidence) :
    review check_637dda4ef60e_55 e = .complete ↔ fulfilled check_637dda4ef60e_55 e :=
  complete_iff check_637dda4ef60e_55 e
example : tests check_637dda4ef60e_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第四十三条（节选）　负有查处职责的主管部门或者镇、乡人民政府和街道办事处应当书面通知供水、供电等生产经营企业依法停止供水、供电服务。
书面方式
-/
def check_2022ca70e534_43 : Rule := ⟨.written, "负有查处职责的主管部门或者镇、乡人民政府和街道办事处", "书面", "通知供水、供电等生产经营企业依法停止供水、供电服务"⟩
theorem rule_2022ca70e534_43 (e : Evidence) :
    review check_2022ca70e534_43 e = .complete ↔ fulfilled check_2022ca70e534_43 e :=
  complete_iff check_2022ca70e534_43 e
example : tests check_2022ca70e534_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8
原文节选
第十二条（节选）　中心血站、中心血库应当免费按照国家规定的标准对献血者进行健康检查，
免费办理
-/
def check_05b12bb88ba2_12 : Rule := ⟨.free, "中心血站、中心血库", "免费", "按照国家规定的标准对献血者进行健康检查"⟩
theorem rule_05b12bb88ba2_12 (e : Evidence) :
    review check_05b12bb88ba2_12 e = .complete ↔ fulfilled check_05b12bb88ba2_12 e :=
  complete_iff check_05b12bb88ba2_12 e
example : tests check_05b12bb88ba2_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第三十条（节选）　织金县人民政府公安交通管理部门应当会同织金古城管理机构划定织金古城内机动车禁行区、限行区和单向交通区域，
会同办理
-/
def check_3ce9f09745cc_30 : Rule := ⟨.joint, "织金县人民政府公安交通管理部门", "会同织金古城管理机构", "划定织金古城内机动车禁行区、限行区和单向交通区域"⟩
theorem rule_3ce9f09745cc_30 (e : Evidence) :
    review check_3ce9f09745cc_30 e = .complete ↔ fulfilled check_3ce9f09745cc_30 e :=
  complete_iff check_3ce9f09745cc_30 e
example : tests check_3ce9f09745cc_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第十三条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_cf28c853c3ef_13 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_cf28c853c3ef_13 (e : Evidence) :
    review check_cf28c853c3ef_13 e = .complete ↔ fulfilled check_cf28c853c3ef_13 e :=
  complete_iff check_cf28c853c3ef_13 e
example : tests check_cf28c853c3ef_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文节选
第八条（节选）　餐厨垃圾收运、处置实行有偿服务，餐厨垃圾产生者应当按照有关规定缴纳垃圾处理费。
依指定依据办理
-/
def check_b7b60aeb3e06_8 : Rule := ⟨.basis, "餐厨垃圾收运、处置实行有偿服务，餐厨垃圾产生者", "按照有关规定", "缴纳垃圾处理费"⟩
theorem rule_b7b60aeb3e06_8 (e : Evidence) :
    review check_b7b60aeb3e06_8 e = .complete ↔ fulfilled check_b7b60aeb3e06_8 e :=
  complete_iff check_b7b60aeb3e06_8 e
example : tests check_b7b60aeb3e06_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第七条（节选）　受理单位应当及时调查处理，
及时办理
-/
def check_c65d18a93cf7_7 : Rule := ⟨.time, "受理单位", "及时", "调查处理"⟩
theorem rule_c65d18a93cf7_7 (e : Evidence) :
    review check_c65d18a93cf7_7 e = .complete ↔ fulfilled check_c65d18a93cf7_7 e :=
  complete_iff check_c65d18a93cf7_7 e
example : tests check_c65d18a93cf7_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第三十七条（节选）　因采矿及工程建设等行为造成饮用水水源枯竭、水位下降、水质污染等不利影响的，或者对饮用水水源工程造成损毁的，产权人应当立即采取有效补救措施。
立即办理
-/
def check_c65d18a93cf7_37 : Rule := ⟨.time, "因采矿及工程建设等行为造成饮用水水源枯竭、水位下降、水质污染等不利影响的，或者对饮用水水源工程造成损毁的，产权人", "立即", "采取有效补救措施"⟩
theorem rule_c65d18a93cf7_37 (e : Evidence) :
    review check_c65d18a93cf7_37 e = .complete ↔ fulfilled check_c65d18a93cf7_37 e :=
  complete_iff check_c65d18a93cf7_37 e
example : tests check_c65d18a93cf7_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
