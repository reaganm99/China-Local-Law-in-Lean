import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第三十三条（节选）　保护区管理机构可以与高等学校、科研机构在森林生态系统监测、迁徙物种保护、外来物种入侵防控、自然资源发掘及可持续利用、科技成果转化等领域开展合作研究。
主体许可行为
-/
def check_af16bb8c4a13_33 : Rule := ⟨.may, none, some "保护区管理机构", "与高等学校、科研机构在森林生态系统监测、迁徙物种保护、外来物种入侵防控、自然资源发掘及可持续利用、科技成果转化等领域开展合作研究"⟩
theorem rule_af16bb8c4a13_33 (x : Request) :
    basis check_af16bb8c4a13_33 x = .allowed ↔ established check_af16bb8c4a13_33 x :=
  basis_iff check_af16bb8c4a13_33 x
example : tests check_af16bb8c4a13_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文节选
第十四条（节选）　任何单位和个人有权对违反烟花爆竹销售、燃放管理法律、法规的行为进行劝阻和举报。
主体权利行使
-/
def check_da7cffb11d15_14 : Rule := ⟨.right, none, some "任何单位和个人", "对违反烟花爆竹销售、燃放管理法律、法规的行为进行劝阻和举报"⟩
theorem rule_da7cffb11d15_14 (x : Request) :
    basis check_da7cffb11d15_14 x = .entitled ↔ established check_da7cffb11d15_14 x :=
  basis_iff check_da7cffb11d15_14 x
example : tests check_da7cffb11d15_14 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第九条（节选）　本市的国家机关、政党、企事业单位、社会团体、其他组织和公民可以向市人民代表大会及其常务委员会提出立法建议项目。
主体许可行为
-/
def check_ac889c8e4b5b_9 : Rule := ⟨.may, none, some "本市的国家机关、政党、企事业单位、社会团体、其他组织和公民", "向市人民代表大会及其常务委员会提出立法建议项目"⟩
theorem rule_ac889c8e4b5b_9 (x : Request) :
    basis check_ac889c8e4b5b_9 x = .allowed ↔ established check_ac889c8e4b5b_9 x :=
  basis_iff check_ac889c8e4b5b_9 x
example : tests check_ac889c8e4b5b_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第六十条（节选）　市人民代表大会及其常务委员会制定法规时，可以根据需要征求省人民代表大会有关的专门委员会和常务委员会工作机构的意见。
条件许可行为
-/
def check_ac889c8e4b5b_60 : Rule := ⟨.may, some "市人民代表大会及其常务委员会制定法规时", none, "根据需要征求省人民代表大会有关的专门委员会和常务委员会工作机构的意见"⟩
theorem rule_ac889c8e4b5b_60 (x : Request) :
    basis check_ac889c8e4b5b_60 x = .allowed ↔ established check_ac889c8e4b5b_60 x :=
  basis_iff check_ac889c8e4b5b_60 x
example : tests check_ac889c8e4b5b_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第六十三条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织对有关法规或者法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_ac889c8e4b5b_63 : Rule := ⟨.may, none, some "市人民代表大会专门委员会、常务委员会工作机构", "组织对有关法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_ac889c8e4b5b_63 (x : Request) :
    basis check_ac889c8e4b5b_63 x = .allowed ↔ established check_ac889c8e4b5b_63 x :=
  basis_iff check_ac889c8e4b5b_63 x
example : tests check_ac889c8e4b5b_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
