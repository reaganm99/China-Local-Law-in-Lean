import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第十条（节选）　对在自然保护区的建设、管理、生态保护、资源利用和科学研究中做出显著成绩的单位和个人，应当按照有关规定给予表彰或者奖励。
依指定依据办理
-/
def check_b63c04058019_10 : Rule := ⟨.basis, "对在自然保护区的建设、管理、生态保护、资源利用和科学研究中做出显著成绩的单位和个人，", "按照有关规定", "给予表彰或者奖励"⟩
theorem rule_b63c04058019_10 (e : Evidence) :
    review check_b63c04058019_10 e = .complete ↔ fulfilled check_b63c04058019_10 e :=
  complete_iff check_b63c04058019_10 e
example : tests check_b63c04058019_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第十一条（节选）　安宁河流域县级以上地方人民政府应当定期向本级人民代表大会或者其常务委员会报告本级人民政府安宁河流域保护工作情况。
周期办理
-/
def check_bfeb50896226_11 : Rule := ⟨.period, "安宁河流域县级以上地方人民政府", "定期", "向本级人民代表大会或者其常务委员会报告本级人民政府安宁河流域保护工作情况"⟩
theorem rule_bfeb50896226_11 (e : Evidence) :
    review check_bfeb50896226_11 e = .complete ↔ fulfilled check_bfeb50896226_11 e :=
  complete_iff check_bfeb50896226_11 e
example : tests check_bfeb50896226_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第十六条（节选）　安宁河流域县级以上地方人民政府农业农村主管部门应当会同生态环境、自然资源等主管部门对本行政区域内耕地环境污染状况进行监测和评估。
会同办理
-/
def check_bfeb50896226_16 : Rule := ⟨.joint, "安宁河流域县级以上地方人民政府农业农村主管部门", "会同生态环境、自然资源等主管部门", "对本行政区域内耕地环境污染状况进行监测和评估"⟩
theorem rule_bfeb50896226_16 (e : Evidence) :
    review check_bfeb50896226_16 e = .complete ↔ fulfilled check_bfeb50896226_16 e :=
  complete_iff check_bfeb50896226_16 e
example : tests check_bfeb50896226_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第三十七条（节选）　在接到投诉、举报后应当及时依法处理，
及时办理
-/
def check_541bb13ef9fa_37 : Rule := ⟨.time, "在接到投诉、举报后", "及时", "依法处理"⟩
theorem rule_541bb13ef9fa_37 (e : Evidence) :
    review check_541bb13ef9fa_37 e = .complete ↔ fulfilled check_541bb13ef9fa_37 e :=
  complete_iff check_541bb13ef9fa_37 e
example : tests check_541bb13ef9fa_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第十七条（节选）　市、县（区）人民政府林业和草原行政主管部门应当按照有关规定编制森林草原火灾应急预案，
依指定依据办理
-/
def check_c23d817f35af_17 : Rule := ⟨.basis, "市、县（区）人民政府林业和草原行政主管部门", "按照有关规定", "编制森林草原火灾应急预案"⟩
theorem rule_c23d817f35af_17 (e : Evidence) :
    review check_c23d817f35af_17 e = .complete ↔ fulfilled check_c23d817f35af_17 e :=
  complete_iff check_c23d817f35af_17 e
example : tests check_c23d817f35af_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第三十五条（节选）　当地人民政府或者森林草原防灭火指挥机构接到报警后，应当立即调查核实，
立即办理
-/
def check_c23d817f35af_35 : Rule := ⟨.time, "当地人民政府或者森林草原防灭火指挥机构接到报警后，", "立即", "调查核实"⟩
theorem rule_c23d817f35af_35 (e : Evidence) :
    review check_c23d817f35af_35 e = .complete ↔ fulfilled check_c23d817f35af_35 e :=
  complete_iff check_c23d817f35af_35 e
example : tests check_c23d817f35af_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第四十三条（节选）　森林草原火灾发生后，森林、林木、林地、草原的经营管理单位和个人应当及时采取更新造林、补播草籽和人工种草等措施，
及时办理
-/
def check_c23d817f35af_43 : Rule := ⟨.time, "森林草原火灾发生后，森林、林木、林地、草原的经营管理单位和个人", "及时", "采取更新造林、补播草籽和人工种草等措施"⟩
theorem rule_c23d817f35af_43 (e : Evidence) :
    review check_c23d817f35af_43 e = .complete ↔ fulfilled check_c23d817f35af_43 e :=
  complete_iff check_c23d817f35af_43 e
example : tests check_c23d817f35af_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第四十四条（节选）　对因参加扑救森林草原火灾受伤、致残或死亡的人员，县（区）人民政府应当按照国家有关规定给予医疗保障、抚恤；
依指定依据办理
-/
def check_c23d817f35af_44 : Rule := ⟨.basis, "对因参加扑救森林草原火灾受伤、致残或死亡的人员，县（区）人民政府", "按照国家有关规定", "给予医疗保障、抚恤"⟩
theorem rule_c23d817f35af_44 (e : Evidence) :
    review check_c23d817f35af_44 e = .complete ↔ fulfilled check_c23d817f35af_44 e :=
  complete_iff check_c23d817f35af_44 e
example : tests check_c23d817f35af_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
