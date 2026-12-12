import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第五条（节选）　县级以上人民政府对促进一流旅游城市建设作出突出贡献的单位和个人，应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_285f6b16bec4_5 : Rule := ⟨.basis, "县级以上人民政府对促进一流旅游城市建设作出突出贡献的单位和个人，", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_285f6b16bec4_5 (e : Evidence) :
    review check_285f6b16bec4_5 e = .complete ↔ fulfilled check_285f6b16bec4_5 e :=
  complete_iff check_285f6b16bec4_5 e
example : tests check_285f6b16bec4_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第八条（节选）　县级以上人民政府对在城市节约用水工作中，作出突出贡献的单位和个人，应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_6a007f76af87_8 : Rule := ⟨.basis, "县级以上人民政府对在城市节约用水工作中，作出突出贡献的单位和个人，", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_6a007f76af87_8 (e : Evidence) :
    review check_6a007f76af87_8 e = .complete ↔ fulfilled check_6a007f76af87_8 e :=
  complete_iff check_6a007f76af87_8 e
example : tests check_6a007f76af87_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第八条（节选）　县级以上人民政府对在城镇绿化工作中作出显著成绩的单位和个人，应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_f5f96acfdd47_8 : Rule := ⟨.basis, "县级以上人民政府对在城镇绿化工作中作出显著成绩的单位和个人，", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_f5f96acfdd47_8 (e : Evidence) :
    review check_f5f96acfdd47_8 e = .complete ↔ fulfilled check_f5f96acfdd47_8 e :=
  complete_iff check_f5f96acfdd47_8 e
example : tests check_f5f96acfdd47_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第八条（节选）　县级以上人民政府对在文明行为促进工作中作出突出贡献的单位和个人，应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_edc6d03ca419_8 : Rule := ⟨.basis, "县级以上人民政府对在文明行为促进工作中作出突出贡献的单位和个人，", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_edc6d03ca419_8 (e : Evidence) :
    review check_edc6d03ca419_8 e = .complete ↔ fulfilled check_edc6d03ca419_8 e :=
  complete_iff check_edc6d03ca419_8 e
example : tests check_edc6d03ca419_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第八条（节选）　市、区人民政府应当定期向同级人民代表大会或者其常务委员会报告虹山湖公园保护和管理工作情况。
周期办理
-/
def check_5948e66cd92b_8 : Rule := ⟨.period, "市、区人民政府", "定期", "向同级人民代表大会或者其常务委员会报告虹山湖公园保护和管理工作情况"⟩
theorem rule_5948e66cd92b_8 (e : Evidence) :
    review check_5948e66cd92b_8 e = .complete ↔ fulfilled check_5948e66cd92b_8 e :=
  complete_iff check_5948e66cd92b_8 e
example : tests check_5948e66cd92b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
