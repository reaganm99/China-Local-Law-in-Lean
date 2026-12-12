import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第六十条（节选）　自治州人民代表大会及其常务委员会通过的地方性法规、自治条例和单行条例，其文本以及草案说明、审议结果的报告等，应当及时在《昌吉日报》、自治州人民政府网站上全文刊载，
及时办理
-/
def check_5618bb46c001_60 : Rule := ⟨.time, "自治州人民代表大会及其常务委员会通过的地方性法规、自治条例和单行条例，其文本以及草案说明、审议结果的报告等，", "及时", "在《昌吉日报》、自治州人民政府网站上全文刊载"⟩
theorem rule_5618bb46c001_60 (e : Evidence) :
    review check_5618bb46c001_60 e = .complete ↔ fulfilled check_5618bb46c001_60 e :=
  complete_iff check_5618bb46c001_60 e
example : tests check_5618bb46c001_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第四十一条（节选）　代表提出的建议、批评和意见，有关机关和组织能够在会议期间办理的，应当及时办理答复。
及时办理
-/
def check_6c7a4130b23d_41 : Rule := ⟨.time, "代表提出的建议、批评和意见，有关机关和组织能够在会议期间办理的，", "及时", "办理答复"⟩
theorem rule_6c7a4130b23d_41 (e : Evidence) :
    review check_6c7a4130b23d_41 e = .complete ↔ fulfilled check_6c7a4130b23d_41 e :=
  complete_iff check_6c7a4130b23d_41 e
example : tests check_6c7a4130b23d_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第八十一条（节选）　自治州人民代表大会通过的工作报告、法规案、决议、议案和主席团发布的公告，应当及时在《昌吉日报》、广播、电视和各类网络等媒体上公布，
及时办理
-/
def check_6c7a4130b23d_81 : Rule := ⟨.time, "自治州人民代表大会通过的工作报告、法规案、决议、议案和主席团发布的公告，", "及时", "在《昌吉日报》、广播、电视和各类网络等媒体上公布"⟩
theorem rule_6c7a4130b23d_81 (e : Evidence) :
    review check_6c7a4130b23d_81 e = .complete ↔ fulfilled check_6c7a4130b23d_81 e :=
  complete_iff check_6c7a4130b23d_81 e
example : tests check_6c7a4130b23d_81 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第二十一条（节选）　城市、镇总体规划的组织编制机关，应当定期组织有关部门和专家对规划实施情况进行评估；
周期办理
-/
def check_da8b8b846083_21 : Rule := ⟨.period, "城市、镇总体规划的组织编制机关，", "定期", "组织有关部门和专家对规划实施情况进行评估"⟩
theorem rule_da8b8b846083_21 (e : Evidence) :
    review check_da8b8b846083_21 e = .complete ↔ fulfilled check_da8b8b846083_21 e :=
  complete_iff check_da8b8b846083_21 e
example : tests check_da8b8b846083_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第十三条（节选）　工程完工后，应当及时清理现场，
及时办理
-/
def check_0ca042374963_13 : Rule := ⟨.time, "工程完工后，", "及时", "清理现场"⟩
theorem rule_0ca042374963_13 (e : Evidence) :
    review check_0ca042374963_13 e = .complete ↔ fulfilled check_0ca042374963_13 e :=
  complete_iff check_0ca042374963_13 e
example : tests check_0ca042374963_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
