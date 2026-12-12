import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当书面说明理由，
书面方式
-/
def check_2b25cd94db11_27 : Rule := ⟨.written, "列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "书面", "说明理由"⟩
theorem rule_2b25cd94db11_27 (e : Evidence) :
    review check_2b25cd94db11_27 e = .complete ↔ fulfilled check_2b25cd94db11_27 e :=
  complete_iff check_2b25cd94db11_27 e
example : tests check_2b25cd94db11_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第六十二条（节选）　市人民代表大会及其常务委员会制定的地方性法规公布后，其公告、地方性法规文本以及地方性法规草案的说明、审议结果报告等，应当及时在遂宁市人民代表大会常务委员会公报、遂宁人大网以及遂宁日报上刊载。
及时办理
-/
def check_2b25cd94db11_62 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定的地方性法规公布后，其公告、地方性法规文本以及地方性法规草案的说明、审议结果报告等，", "及时", "在遂宁市人民代表大会常务委员会公报、遂宁人大网以及遂宁日报上刊载"⟩
theorem rule_2b25cd94db11_62 (e : Evidence) :
    review check_2b25cd94db11_62 e = .complete ↔ fulfilled check_2b25cd94db11_62 e :=
  complete_iff check_2b25cd94db11_62 e
example : tests check_2b25cd94db11_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第五十八条（节选）　上述场所或者建（构）筑物和设施的管理者或者经营者，以及其他危险区域、危险源的管理者，应当按照国家有关规定制定具体的安全保障应急预案。
依指定依据办理
-/
def check_7a4e2b8569ae_58 : Rule := ⟨.basis, "上述场所或者建（构）筑物和设施的管理者或者经营者，以及其他危险区域、危险源的管理者，", "按照国家有关规定", "制定具体的安全保障应急预案"⟩
theorem rule_7a4e2b8569ae_58 (e : Evidence) :
    review check_7a4e2b8569ae_58 e = .complete ↔ fulfilled check_7a4e2b8569ae_58 e :=
  complete_iff check_7a4e2b8569ae_58 e
example : tests check_7a4e2b8569ae_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第二十七条（节选）　市住房城乡建设主管部门负责建立全市统一的物业服务从业人员名册，物业服务人应当如实报送执业信息。
如实提供
-/
def check_8fcc0df56b5b_27 : Rule := ⟨.truthful, "市住房城乡建设主管部门负责建立全市统一的物业服务从业人员名册，物业服务人", "如实", "报送执业信息"⟩
theorem rule_8fcc0df56b5b_27 (e : Evidence) :
    review check_8fcc0df56b5b_27 e = .complete ↔ fulfilled check_8fcc0df56b5b_27 e :=
  complete_iff check_8fcc0df56b5b_27 e
example : tests check_8fcc0df56b5b_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第九条（节选）　市生态环境主管部门应当会同水行政、农业农村、自然资源和规划等部门编制集中式饮用水水源保护专项规划。
会同办理
-/
def check_8b097fe53623_9 : Rule := ⟨.joint, "市生态环境主管部门", "会同水行政、农业农村、自然资源和规划等部门", "编制集中式饮用水水源保护专项规划"⟩
theorem rule_8b097fe53623_9 (e : Evidence) :
    review check_8b097fe53623_9 e = .complete ↔ fulfilled check_8b097fe53623_9 e :=
  complete_iff check_8b097fe53623_9 e
example : tests check_8b097fe53623_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
